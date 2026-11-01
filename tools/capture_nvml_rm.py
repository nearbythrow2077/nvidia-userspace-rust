#!/usr/bin/env python3
"""Trace only an owned NVML query process. No setters or GPU workloads."""
import argparse
import ctypes as C
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
ORIGINAL = Path('/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02')


def child(library, skip_temperature, with_performance):
    marker = C.CDLL(None).nvrs_trace_mark
    marker.argtypes = [C.c_char_p]
    lib = C.CDLL(str(library))
    lib.nvmlInit_v2.argtypes = []; lib.nvmlInit_v2.restype = C.c_int
    lib.nvmlShutdown.argtypes = []; lib.nvmlShutdown.restype = C.c_int
    lib.nvmlDeviceGetCount_v2.argtypes = [C.POINTER(C.c_uint)]
    lib.nvmlDeviceGetHandleByIndex_v2.argtypes = [C.c_uint, C.POINTER(C.c_void_p)]
    rows = []
    def call(stage, fn, *args):
        marker(stage.encode()); status = fn(*args)
        rows.append({'stage': stage, 'status': status})
        if status: raise RuntimeError(f'{stage} failed: {status}')
    call('init', lib.nvmlInit_v2)
    try:
        count = C.c_uint(); call('count', lib.nvmlDeviceGetCount_v2, C.byref(count))
        device = C.c_void_p(); call('handle', lib.nvmlDeviceGetHandleByIndex_v2, 0, C.byref(device))
        for name, size in [('nvmlDeviceGetMemoryInfo', 24), ('nvmlDeviceGetMemoryInfo_v2', 40), ('nvmlDeviceGetBAR1MemoryInfo', 24)]:
            function = getattr(lib, name); function.argtypes = [C.c_void_p, C.c_void_p]
            data = C.create_string_buffer(size)
            if name.endswith('_v2'): C.cast(data, C.POINTER(C.c_uint))[0] = 0x02000028
            call(name, function, device, data)
            rows[-1]['output_hex'] = data.raw.hex()
        if not skip_temperature:
            lib.nvmlDeviceGetTemperature.argtypes = [C.c_void_p, C.c_uint, C.POINTER(C.c_uint)]
            value = C.c_uint(); call('temperature', lib.nvmlDeviceGetTemperature, device, 0, C.byref(value))
            rows[-1]['celsius'] = value.value
        if with_performance:
            for name in ['nvmlDeviceGetPerformanceState', 'nvmlDeviceGetPowerState']:
                function = getattr(lib, name)
                function.argtypes = [C.c_void_p, C.POINTER(C.c_uint)]
                value = C.c_uint()
                call(name, function, device, C.byref(value))
                rows[-1]['state'] = value.value
    finally:
        call('shutdown', lib.nvmlShutdown)
    print(json.dumps(rows))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--outdir', type=Path)
    parser.add_argument('--child', action='store_true')
    parser.add_argument('--library', type=Path, default=ORIGINAL)
    parser.add_argument('--skip-temperature', action='store_true', help='Only trace the implemented memory subset; no temperature call')
    parser.add_argument('--with-performance', action='store_true', help='Also trace performance-state and legacy power-state queries')
    args = parser.parse_args()
    if args.child: child(args.library, args.skip_temperature, args.with_performance); return
    if args.outdir is None: parser.error('--outdir is required')
    args.outdir.mkdir()
    directory = args.outdir.resolve()
    source = ROOT / 'tools/trace_nvml_ioctl.c'
    shim = directory / 'trace.so'
    subprocess.run(['cc', '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror', '-shared', '-fPIC', str(source), '-o', str(shim)], check=True)
    trace = directory / 'ioctl.jsonl'; trace.touch()
    env = {k: v for k, v in os.environ.items() if k not in {'LD_PRELOAD', 'LD_LIBRARY_PATH'}}
    env.update(LD_PRELOAD=str(shim), NVRS_IOCTL_TRACE=str(trace))
    command = [sys.executable, str(Path(__file__).resolve()), '--child', '--library', str(args.library.resolve(strict=True))]
    if args.skip_temperature: command.append('--skip-temperature')
    if args.with_performance: command.append('--with-performance')
    result = subprocess.run(command, env=env, capture_output=True, text=True, timeout=60)
    (directory / 'stdout.json').write_text(result.stdout)
    (directory / 'stderr.txt').write_text(result.stderr)
    report = {'library': str(args.library.resolve()), 'library_sha256': hashlib.sha256(args.library.read_bytes()).hexdigest(),
              'shim_source_sha256': hashlib.sha256(source.read_bytes()).hexdigest(), 'exit_code': result.returncode,
              'temperature_queried': not args.skip_temperature,
              'performance_queried': args.with_performance,
              'scope': 'Single newly launched owned process; selected library initialization/count/handle/memory/BAR1/shutdown and optional temperature/performance queries; unchanged forwarded ioctls; payload capture capped at4096bytes; no settings or workloads',
              'record_count': len(trace.read_text().splitlines())}
    (directory / 'capture.json').write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps(report, indent=2))
    if result.returncode: raise SystemExit(result.returncode)


if __name__ == '__main__': main()
