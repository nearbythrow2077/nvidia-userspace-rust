#!/usr/bin/env python3
"""Compare temperature guards/output extent and bracket real read-only samples."""
import argparse
import ctypes as C
import hashlib
import json
from pathlib import Path

ORIGINAL = Path('/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02')
EXPECTED = '770e9de75c14b07cce9718b214700b10e6d6866f7383101d6fe530352543b1de'
SENSORS = [0, 1, 2, 7, 0x7fffffff, 0x80000000, 0xffffffff]


def bind(path):
    lib = C.CDLL(str(path))
    for name in ['nvmlInit_v2', 'nvmlShutdown']:
        fn = getattr(lib, name)
        fn.argtypes = []
        fn.restype = C.c_int
    lib.nvmlDeviceGetHandleByIndex_v2.argtypes = [C.c_uint, C.POINTER(C.c_void_p)]
    lib.nvmlDeviceGetHandleByIndex_v2.restype = C.c_int
    lib.nvmlDeviceGetTemperature.argtypes = [C.c_void_p, C.c_uint, C.c_void_p]
    lib.nvmlDeviceGetTemperature.restype = C.c_int
    return lib


def observe(lib, handle, sensor=0, null=False):
    data = (C.c_ubyte * 36)(*([0xa5] * 36))
    before = bytes(data)
    status = lib.nvmlDeviceGetTemperature(handle, sensor, None if null else C.byref(data, 16))
    after = bytes(data)
    assert after[:16] == before[:16] and after[20:] == before[20:], 'output extent exceeded'
    if status:
        assert after == before, 'error changed caller output'
    return {'status': status, 'output_hex': after.hex(),
            'celsius': int.from_bytes(after[16:20], 'little') if status == 0 else None}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--library', type=Path, required=True)
    parser.add_argument('--out', type=Path, required=True)
    args = parser.parse_args()
    if args.out.exists():
        parser.error('report already exists')
    assert hashlib.sha256(ORIGINAL.read_bytes()).hexdigest() == EXPECTED
    path = args.library.resolve(strict=True)
    old, new = bind(ORIGINAL), bind(path)
    exact, dynamic, failures, inconclusive = [], [], [], []

    def same(case, h_old, h_new, sensor, null, expected):
        a, b = observe(old, h_old, sensor, null), observe(new, h_new, sensor, null)
        row = {'case': case, 'sensor': sensor, 'null_output': null, 'original': a, 'rust': b}
        exact.append(row)
        if a != b or a['status'] != expected:
            failures.append(row)

    for sensor in SENSORS:
        for handle in [None, C.c_void_p(1)]:
            for null in [False, True]:
                same('uninitialized', handle, handle, sensor, null, 1)
    assert old.nvmlInit_v2() == 0, 'original init requires real device access'
    initialized = False
    try:
        assert new.nvmlInit_v2() == 0, 'Rust init requires real device access'
        initialized = True
        ho, hn = C.c_void_p(), C.c_void_p()
        assert old.nvmlDeviceGetHandleByIndex_v2(0, C.byref(ho)) == 0
        assert new.nvmlDeviceGetHandleByIndex_v2(0, C.byref(hn)) == 0
        for sensor in SENSORS:
            same('null-handle', None, None, sensor, False, 2)
            same('null-handle-and-output', None, None, sensor, True, 2)
            same('null-output', ho, hn, sensor, True, 2)
            if sensor:
                same('invalid-sensor', ho, hn, sensor, False, 2)
        for sample in range(10):
            attempts = []
            for attempt in range(8):
                a, b, c = observe(old, ho), observe(new, hn), observe(old, ho)
                row = {'attempt': attempt, 'original_before': a, 'rust': b, 'original_after': c}
                attempts.append(row)
                if any(x['status'] != 0 for x in [a, b, c]):
                    failures.append(row)
                    break
                if not all(0 < x['celsius'] <= 250 for x in [a, b, c]):
                    failures.append(row)
                    break
                if min(a['celsius'], c['celsius']) <= b['celsius'] <= max(a['celsius'], c['celsius']):
                    row['classification'] = 'within sequential original bracket'
                    break
            else:
                inconclusive.append({'sample': sample, 'reason': 'non-simultaneous temperature readings remained outside brackets'})
            dynamic.append({'sample': sample, 'attempts': attempts})
    finally:
        if initialized:
            assert new.nvmlShutdown() == 0
        assert old.nvmlShutdown() == 0
    for sensor in SENSORS:
        same('after-shutdown', ho, hn, sensor, False, 1)
    report = {'status': 'failed' if failures else 'inconclusive' if inconclusive else 'passed',
              'original_path': str(ORIGINAL), 'original_sha256': EXPECTED,
              'rebuilt_path': str(path), 'rebuilt_sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
              'case_count': len(exact) + len(dynamic), 'exact_abi_case_count': len(exact),
              'dynamic_sample_count': len(dynamic), 'failure_count': len(failures),
              'inconclusive_count': len(inconclusive), 'failures': failures,
              'inconclusive': inconclusive, 'exact_cases': exact, 'dynamic_samples': dynamic,
              'limits': ['One physical GTX 1650 Ti; read-only queries without GPU workload or setting changes',
                         'Sequential bracketing does not prove simultaneous equivalence or all workload states',
                         'Retry and discovery failure branches use static evidence and injected Rust policy tests, not live kernel faults',
                         'Alternate thermal backends, MIG, hotplug and GPU-loss behavior remain unproved']}
    with args.out.open('x') as output:
        output.write(json.dumps(report, indent=2) + '\n')
    print(json.dumps({k: report[k] for k in ['status', 'case_count', 'exact_abi_case_count',
                                         'dynamic_sample_count', 'failure_count', 'inconclusive_count']}, indent=2))
    if failures:
        raise SystemExit(1)
    if inconclusive:
        raise SystemExit(2)


if __name__ == '__main__':
    main()
