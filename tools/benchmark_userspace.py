#!/usr/bin/env python3
"""Save and compare native NVML API latency benchmarks for explicitly selected libraries."""
import argparse
from datetime import datetime, timezone
import hashlib
import json
import math
import os
from pathlib import Path
import platform
import shutil
import statistics
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[1]
INSTALLED = Path('/usr/lib/x86_64-linux-gnu/nvidia-userspace-re/libnvidia_userspace_re.so')
PROTOCOL = 'nvrs-nvml-latency-v1'


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read_optional(path):
    try:
        return Path(path).read_text().strip()
    except OSError:
        return None


def save_new(path, data):
    with path.expanduser().open('x') as out:
        out.write(json.dumps(data, indent=2, allow_nan=False) + '\n')


def helper():
    compiler = shutil.which('cc')
    if not compiler:
        raise RuntimeError('A C compiler is required once to build the native timer (install build-essential).')
    source = ROOT / 'tools/nvml_bench.c'
    header = ROOT / 'include/nvidia_userspace_re.h'
    compiler_version = subprocess.run([compiler, '--version'], check=True, capture_output=True, text=True).stdout.splitlines()[0]
    key = hashlib.sha256(source.read_bytes() + header.read_bytes() + compiler_version.encode()).hexdigest()[:20]
    directory = ROOT / 'target/benchmark' / key
    directory.mkdir(parents=True, exist_ok=True)
    binary = directory / 'nvrs-bench'
    if not binary.exists():
        temporary = directory / f'nvrs-bench-{os.getpid()}.tmp'
        command = [compiler, '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror',
                   str(source), '-I', str(header.parent), '-ldl', '-o', str(temporary)]
        result = subprocess.run(command, capture_output=True, text=True)
        if result.returncode:
            raise RuntimeError('Native timer compilation failed:\n' + result.stderr)
        temporary.replace(binary)
    return binary, {'compiler': compiler_version, 'source_sha256': digest(source),
                    'header_sha256': digest(header), 'binary_sha256': digest(binary)}


def summarize(values):
    if len(values) < 3 or any(not isinstance(v, (int, float)) or not math.isfinite(v) or v <= 0 for v in values):
        raise ValueError('invalid timing samples')
    median = statistics.median(values)
    ordered = sorted(values)
    return {'median': median, 'p95': ordered[math.ceil(len(values) * 0.95) - 1],
            'min': min(values), 'max': max(values),
            'mad': statistics.median(abs(value - median) for value in values)}


def host_info(cpu):
    cpuinfo = read_optional('/proc/cpuinfo') or ''
    model = next((line.split(':', 1)[1].strip() for line in cpuinfo.splitlines() if line.startswith('model name')), None)
    affinity = [cpu] if cpu is not None else sorted(os.sched_getaffinity(0))
    policy_cpu = affinity[0]
    prefix = Path(f'/sys/devices/system/cpu/cpu{policy_cpu}/cpufreq')
    return {'architecture': platform.machine(), 'kernel': platform.release(), 'cpu_model': model,
            'cpu_affinity': affinity, 'os_release': read_optional('/etc/os-release'),
            'cpu_governor': read_optional(prefix / 'scaling_governor'),
            'cpu_frequency_khz_observation': read_optional(prefix / 'scaling_cur_freq'),
            'load_average_observation': list(os.getloadavg()),
            'on_ac_power_observation': {str(p): read_optional(p) for p in Path('/sys/class/power_supply').glob('*/online')}}


def run_benchmark(args):
    if args.output.expanduser().exists():
        raise ValueError(f'refusing to overwrite {args.output}')
    if args.cpu is None:
        args.cpu = min(os.sched_getaffinity(0))
    if args.cpu not in os.sched_getaffinity(0):
        raise ValueError('--cpu must be in this process\'s permitted CPU affinity')
    backend = args.backend or 'system'
    if args.library:
        requested = str(args.library.expanduser().resolve(strict=True))
        backend = 'custom'
    elif backend == 'rust':
        if not INSTALLED.is_file():
            raise RuntimeError(f'Rust library is not installed at {INSTALLED}. Install the .deb first, or use --library PATH for an explicit local build.')
        requested = str(INSTALLED)
    else:
        requested = 'libnvidia-ml.so.1'
    binary, build = helper()
    environment = {k: v for k, v in os.environ.items() if k not in {'LD_LIBRARY_PATH', 'LD_PRELOAD'}}
    host = host_info(args.cpu)
    # Stable cmdline data keeps process-name work equal between the two runs.
    fixture = subprocess.Popen(['nvrs-bench-fixture', '3600'], executable='/bin/sleep', env=environment)
    try:
        expected = b'nvrs-bench-fixture\x003600\x00'
        for _ in range(100):
            if read_optional(f'/proc/{fixture.pid}/cmdline') == expected.decode():
                break
            time.sleep(0.01)
        else:
            raise RuntimeError('controlled process fixture did not become ready')
        command = [str(binary), requested, str(args.samples), str(args.sample_ms),
                   str(args.warmup_ms), str(args.gpu_index), str(fixture.pid)]
        print(f'Benchmarking {backend}: {requested}\nPinned to CPU {args.cpu}. 15 cases; usually about 20–30 seconds with defaults.', file=sys.stderr)
        preexec = (lambda: os.sched_setaffinity(0, {args.cpu})) if args.cpu is not None else None
        completed = subprocess.run(command, capture_output=True, text=True, env=environment,
                                   preexec_fn=preexec, timeout=args.timeout)
        if completed.returncode:
            raise RuntimeError(f'Native benchmark failed ({completed.returncode}):\n{completed.stderr.strip()}\nRun with real NVIDIA device access; a sandbox may hide /dev/nvidiactl.')
        data = json.loads(completed.stdout)
    finally:
        fixture.terminate()
        fixture.wait(timeout=5)
    actual = Path(data['library']).resolve(strict=True)
    if backend == 'rust' and actual != INSTALLED.resolve():
        raise RuntimeError(f'loaded unexpected Rust backend: {actual}')
    if backend == 'system' and actual.name.startswith('libnvidia_userspace_re'):
        raise RuntimeError('system selection unexpectedly loaded the Rust reconstruction')
    for entry in data['benchmarks']:
        entry['statistics'] = summarize(entry['samples_ns_per_operation'])
    report = {'schema_version': 1, 'protocol': PROTOCOL, 'label': args.label,
              'created_utc': datetime.now(timezone.utc).isoformat(),
              'backend': backend, 'requested_library': requested,
              'library_path': str(actual), 'library_sha256': digest(actual),
              'host': host, 'harness': build,
              'config': {'samples': args.samples, 'sample_ms': args.sample_ms,
                         'warmup_ms': args.warmup_ms, 'gpu_index': args.gpu_index,
                         'fixture_cmdline_hex': expected.hex(), 'timer': 'CLOCK_MONOTONIC_RAW'},
              'identity': data['identity'], 'initial_init_ns_single_observation': data['initial_init_ns'],
              'benchmarks': data['benchmarks'],
              'method': 'Native serial C loops; adaptive iteration count; warm API latency; each sample is a batch mean. Includes identical harness dispatch/status checks. No overhead subtraction.',
              'limits': ['NVML API latency only; no rendering, CUDA throughput, FPS, encoding or telemetry workload.',
                         'Rust implements a smaller independent backend; lower latency is not proof of full driver equivalence.',
                         'Lifecycle timing is a warm-library init/shutdown pair, starting uninitialized each cycle; initial init is a separate single observation.',
                         'p95 is the percentile of batch means, not per-call tail latency.',
                         'Scheduler load, power policy, frequency and caches influence measurements.']}
    save_new(args.output, report)
    print(f'Loaded: {actual}\nSHA256: {report["library_sha256"]}\nGPU: {data["identity"]["name"]} ({data["identity"]["uuid"]})')
    print(f'{"API":40} {"median ns/op":>14} {"batch p95":>14}')
    for entry in report['benchmarks']:
        stats = entry['statistics']
        print(f'{entry["name"]:40} {stats["median"]:14.2f} {stats["p95"]:14.2f}')
    print(f'Saved {args.output.expanduser()}')


def compare_reports(before, after):
    if before.get('protocol') != PROTOCOL or after.get('protocol') != PROTOCOL:
        raise ValueError('unsupported or mismatched benchmark protocols')
    if before.get('schema_version') != 1 or after.get('schema_version') != 1:
        raise ValueError('unsupported report schema')
    for report in [before, after]:
        if not report['benchmarks']:
            raise ValueError('empty benchmark report')
        for entry in report['benchmarks']:
            if len(entry['samples_ns_per_operation']) != report['config']['samples']:
                raise ValueError('sample count does not match report configuration')
            if entry['iterations_per_sample'] < 1:
                raise ValueError('invalid iteration count')
    blockers, warnings = [], []
    if before['config'] != after['config']:
        blockers.append('benchmark settings differ')
    for key in ['source_sha256', 'header_sha256', 'binary_sha256']:
        if before['harness'][key] != after['harness'][key]:
            blockers.append(f'native harness {key} differs')
    for key in ['uuid', 'pci_bus_id', 'gpu_count', 'gpu_index']:
        if before['identity'][key] != after['identity'][key]:
            blockers.append(f'GPU {key} differs')
    for key in ['architecture', 'cpu_model', 'cpu_affinity']:
        if before['host'][key] != after['host'][key]:
            blockers.append(f'host {key} differs')
    for key in ['kernel', 'cpu_governor', 'os_release', 'on_ac_power_observation']:
        if before['host'][key] != after['host'][key]:
            warnings.append(f'host {key} changed')
    if before['library_sha256'] == after['library_sha256']:
        warnings.append('Both runs loaded the SAME library bytes; this is a repeatability check, not an implementation comparison.')
    if before['identity']['driver_version'] != after['identity']['driver_version']:
        warnings.append('kernel driver version changed')
    old = {entry['name']: entry for entry in before['benchmarks']}
    new = {entry['name']: entry for entry in after['benchmarks']}
    if len(old) != len(before['benchmarks']) or len(new) != len(after['benchmarks']):
        raise ValueError('duplicate benchmark names')
    rows = []
    for name in sorted(set(old) | set(new)):
        a, b = old.get(name), new.get(name)
        reason = '; '.join(blockers)
        if a is None or b is None:
            rows.append({'name': name, 'comparable': False, 'reason': 'case missing from one run'})
            continue
        sa, sb = summarize(a['samples_ns_per_operation']), summarize(b['samples_ns_per_operation'])
        if max(sa['mad'] / sa['median'], sb['mad'] / sb['median']) > 0.1:
            warnings.append(f'{name}: batch dispersion exceeds 10% of median; rerun with less background activity')
        if a['unit'] != b['unit'] or a['result'] != b['result']:
            reason = '; '.join(filter(None, [reason, 'query outputs or units differ']))
        row = {'name': name, 'unit': a['unit'], 'before_median': sa['median'], 'after_median': sb['median'],
               'before_mad': sa['mad'], 'after_mad': sb['mad'], 'comparable': not reason,
               'before_result': a['result'], 'after_result': b['result']}
        if reason:
            row['reason'] = reason
        else:
            row['speedup'] = sa['median'] / sb['median']
            row['latency_change_percent'] = 100 * (sb['median'] / sa['median'] - 1)
        rows.append(row)
    return {'schema_version': 1, 'protocol': PROTOCOL, 'before_label': before['label'], 'after_label': after['label'],
            'before_library': before['library_path'], 'after_library': after['library_path'],
            'warnings': warnings, 'blockers': blockers, 'comparisons': rows,
            'interpretation': 'Negative latency change means faster. These are NVML API timings, not FPS or GPU throughput. The Rust backend has a smaller scope; no full-driver speedup, aggregate score or statistical significance is claimed.'}


def compare(args):
    before = json.loads(args.before.expanduser().read_text())
    after = json.loads(args.after.expanduser().read_text())
    result = compare_reports(before, after)
    print(f'Before: {result["before_library"]}\nAfter:  {result["after_library"]}')
    for message in result['warnings'] + result['blockers']:
        print('Note: ' + message)
    print(f'{"API":40} {"before ns/op":>13} {"after ns/op":>13} {"change":>10} {"speedup":>9}')
    for row in result['comparisons']:
        if row['comparable']:
            print(f'{row["name"]:40} {row["before_median"]:13.2f} {row["after_median"]:13.2f} {row["latency_change_percent"]:+9.1f}% {row["speedup"]:8.2f}x')
        else:
            print(f'{row["name"]:40} not comparable: {row["reason"]}')
    print(result['interpretation'])
    if args.output:
        save_new(args.output, result)
        print(f'Saved {args.output.expanduser()}')
    if result['blockers'] or any(not row['comparable'] for row in result['comparisons']):
        return 2
    return 0


def bounded(low, high):
    def parse(text):
        value = int(text)
        if not low <= value <= high:
            raise argparse.ArgumentTypeError(f'must be between {low} and {high}')
        return value
    return parse


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    subs = parser.add_subparsers(dest='command', required=True)
    bench = subs.add_parser('run', help='Measure an explicitly selected NVML library and save a new JSON file')
    selection = bench.add_mutually_exclusive_group()
    selection.add_argument('--backend', choices=['system', 'rust'], help='Default: system; rust selects the installed private .deb library')
    selection.add_argument('--library', type=Path, help='Explicit library path for a local/custom build')
    bench.add_argument('--output', type=Path, required=True)
    bench.add_argument('--label', default='benchmark')
    bench.add_argument('--samples', type=bounded(3, 1000), default=21)
    bench.add_argument('--sample-ms', type=bounded(1, 5000), default=50)
    bench.add_argument('--warmup-ms', type=bounded(0, 5000), default=20)
    bench.add_argument('--gpu-index', type=bounded(0, 2**32 - 1), default=0)
    bench.add_argument('--cpu', type=bounded(0, 65535), help='Pin benchmark child to this permitted CPU; default: first permitted CPU. Use the same CPU for both runs.')
    bench.add_argument('--timeout', type=bounded(10, 86400), default=600)
    diff = subs.add_parser('compare', help='Compare two saved runs, refusing incompatible settings and hardware')
    diff.add_argument('before', type=Path)
    diff.add_argument('after', type=Path)
    diff.add_argument('--output', type=Path)
    args = parser.parse_args()
    try:
        return run_benchmark(args) if args.command == 'run' else compare(args)
    except (OSError, ValueError, RuntimeError, subprocess.SubprocessError, KeyError) as error:
        print(f'error: {error}', file=sys.stderr)
        return 1


if __name__ == '__main__':
    raise SystemExit(main())
