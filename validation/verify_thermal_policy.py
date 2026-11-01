#!/usr/bin/env python3
"""Differential thermal policy tests with synthetic replies in owned children.

Only thermal read-query responses are replaced in the test process. All other
ioctls are forwarded unchanged; no fake replies reach the kernel or production
library. This tests userspace policy, not kernel fault recovery.
"""
import argparse
import ctypes as C
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import time

ROOT = Path(__file__).resolve().parents[1]
ORIGINAL = Path('/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02')
EXPECTED = '770e9de75c14b07cce9718b214700b10e6d6866f7383101d6fe530352543b1de'
MODES = ['normal', 'empty', 'gpu_second', 'no_gpu', 'unknown_type', 'discovery_error',
         'zero', 'negative', 'high', 'max', 'retry_then_ok', 'raw15', 'raw86',
         'unexecuted', 'instruction86', 'instruction15']


def child(path):
    from verify_nvml_temperature import bind, observe
    lib = bind(path)
    assert lib.nvmlInit_v2() == 0
    rows = []
    try:
        handle = C.c_void_p()
        assert lib.nvmlDeviceGetHandleByIndex_v2(0, C.byref(handle)) == 0
        for _ in range(2):
            start = time.monotonic_ns()
            row = observe(lib, handle)
            row['duration_ns'] = time.monotonic_ns() - start
            rows.append(row)
    finally:
        assert lib.nvmlShutdown() == 0
    print(json.dumps(rows))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--library', required=True, type=Path)
    parser.add_argument('--out', type=Path)
    parser.add_argument('--child', action='store_true')
    args = parser.parse_args()
    if args.child:
        child(args.library)
        return
    if args.out is None or args.out.exists():
        parser.error('--out must be a new file')
    assert hashlib.sha256(ORIGINAL.read_bytes()).hexdigest() == EXPECTED
    library = args.library.resolve(strict=True)
    source = ROOT / 'validation/thermal_reply_fixture.c'
    cases, failures = [], []
    with tempfile.TemporaryDirectory(prefix='nvrs-thermal-policy-') as temporary:
        shim = Path(temporary) / 'fixture.so'
        subprocess.run(['cc', '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror',
                        '-shared', '-fPIC', str(source), '-o', str(shim)], check=True)
        for mode in MODES:
            env = {k: v for k, v in os.environ.items() if k not in {'LD_PRELOAD', 'LD_LIBRARY_PATH'}}
            env.update(LD_PRELOAD=str(shim), THERMAL_FIXTURE=mode)
            row = {'mode': mode}
            for name, path in [('original', ORIGINAL), ('rust', library)]:
                result = subprocess.run([sys.executable, str(Path(__file__).resolve()), '--child',
                                         '--library', str(path)], env=env, capture_output=True,
                                        text=True, timeout=15)
                assert result.returncode == 0, (mode, name, result.returncode, result.stderr)
                row[name] = {'calls': json.loads(result.stdout),
                             'trace': [line for line in result.stderr.splitlines() if line.startswith('THERMAL_FIXTURE')]}
                assert row[name]['trace'], 'fixture did not intercept thermal controls'
            def comparable(observation):
                return {'calls': [{k: v for k, v in call.items() if k != 'duration_ns'}
                                  for call in observation['calls']], 'trace': observation['trace']}
            row['matched'] = comparable(row['original']) == comparable(row['rust'])
            if not row['matched']:
                failures.append(mode)
            cases.append(row)
    report = {'status': 'failed' if failures else 'passed', 'case_count': len(cases),
              'failure_count': len(failures), 'failures': failures, 'cases': cases,
              'original_sha256': EXPECTED, 'library_sha256': hashlib.sha256(library.read_bytes()).hexdigest(),
              'fixture_sha256': hashlib.sha256(source.read_bytes()).hexdigest(),
              'scope': 'Two calls per mode in fresh owned processes; compare exact output buffers/status and thermal opcode/index/retry trace; elapsed times are recorded but not compared',
              'limits': ['Synthetic responses test userspace branches, not actual kernel faults or recovery',
                         'Only ordinary physical-GPU thermal dispatch; alternate backends remain unproved']}
    with args.out.open('x') as out:
        out.write(json.dumps(report, indent=2) + '\n')
    print(json.dumps({k: report[k] for k in ['status', 'case_count', 'failure_count', 'failures']}, indent=2))
    if failures:
        raise SystemExit(1)


if __name__ == '__main__':
    main()
