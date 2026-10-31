#!/usr/bin/env python3
"""Compare physical NVML memory ABI and bracket real dynamic telemetry.

No settings/workloads are changed. Exact ABI/error comparisons are separate
from live values: memory readings are sequential, so an out-of-bracket sample
is inconclusive rather than falsely asserting a semantic mismatch.
"""
import argparse
import ctypes as C
import hashlib
import json
from pathlib import Path
import struct

ORIGINAL = Path('/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02')
EXPECTED = '770e9de75c14b07cce9718b214700b10e6d6866f7383101d6fe530352543b1de'
FUNCTIONS = ['nvmlDeviceGetMemoryInfo', 'nvmlDeviceGetMemoryInfo_v2', 'nvmlDeviceGetBAR1MemoryInfo']
VERSION = 0x02000028


def bind(path):
    lib = C.CDLL(str(path))
    for name in ['nvmlInit_v2', 'nvmlShutdown']:
        f = getattr(lib, name); f.argtypes = []; f.restype = C.c_int
    lib.nvmlDeviceGetHandleByIndex_v2.argtypes = [C.c_uint32, C.POINTER(C.c_void_p)]
    lib.nvmlDeviceGetHandleByIndex_v2.restype = C.c_int
    for name in FUNCTIONS:
        f = getattr(lib, name); f.argtypes = [C.c_void_p, C.c_void_p]; f.restype = C.c_int
    return lib


def observe(lib, name, handle, null=False, version=VERSION):
    data = (C.c_ubyte * 96)(*([0xA5] * 96))
    if name.endswith('_v2'):
        C.memmove(C.byref(data, 16), struct.pack('<I', version), 4)
    before = bytes(data)
    status = getattr(lib, name)(handle, None if null else C.byref(data, 16))
    after = bytes(data)
    assert after[:16] == before[:16] and after[80:] == before[80:], 'outer sentinels corrupted'
    if status != 0:
        assert after == before, 'tested error output was modified'
    else:
        size = 40 if name.endswith('_v2') else 24
        assert after[16+size:] == before[16+size:], 'ABI output extent exceeded'
        if size == 40:
            assert after[16:24] == before[16:24], 'version/padding changed'
    result = {'status': status, 'output_hex': after[16:80].hex()}
    if status == 0:
        b = after[16:]
        if name.endswith('_v2'):
            total, reserved, free, used = struct.unpack_from('<4Q', b, 8)
            result['values'] = {'total': total, 'reserved': reserved, 'free': free, 'used': used}
            assert total == reserved + free + used, 'v2 accounting invariant failed'
        else:
            total, free, used = struct.unpack_from('<3Q', b)
            result['values'] = {'total': total, 'free': free, 'used': used}
            assert total == free + used, 'legacy/BAR1 accounting invariant failed'
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--library', required=True, type=Path)
    parser.add_argument('--out', required=True, type=Path, help='New report file; refuses overwrite')
    args = parser.parse_args()
    if args.out.exists(): parser.error('report already exists')
    original_digest = hashlib.sha256(ORIGINAL.read_bytes()).hexdigest()
    assert original_digest == EXPECTED, 'original changed; repeat static analysis'
    path = args.library.resolve(strict=True)
    original, rust = bind(ORIGINAL), bind(path)
    exact, telemetry, failures, inconclusive = [], [], [], []

    def same(name, case, old_handle=None, new_handle=None, null=False, version=VERSION, expected=None):
        old = observe(original, name, old_handle, null, version)
        new = observe(rust, name, new_handle, null, version)
        row = {'function': name, 'case': case, 'original': old, 'rust': new}
        exact.append(row)
        if old != new or (expected is not None and old['status'] != expected): failures.append(row)

    for name in FUNCTIONS:
        for handle in [None, C.c_void_p(1)]:
            for null in [False, True]:
                same(name, f'preinit/handle={handle is not None}/null={null}', handle, handle, null, expected=1)
    old_init = original.nvmlInit_v2()
    assert old_init == 0, f'original initialization returned{old_init}; real device access required'
    rust_initialized = False
    safe_divergence = None
    try:
        new_init = rust.nvmlInit_v2()
        assert new_init == 0, f'Rust initialization returned{new_init}; real device access required'
        rust_initialized = True
        old_handle, new_handle = C.c_void_p(), C.c_void_p()
        assert original.nvmlDeviceGetHandleByIndex_v2(0, C.byref(old_handle)) == 0
        assert rust.nvmlDeviceGetHandleByIndex_v2(0, C.byref(new_handle)) == 0
        for name in FUNCTIONS:
            same(name, 'initialized/null-output', old_handle, new_handle, True, expected=2)
            if name != 'nvmlDeviceGetBAR1MemoryInfo':
                same(name, 'initialized/null-handle', expected=2)
                same(name, 'initialized/null-both', null=True, expected=2)
        # Original null-BAR1 is a recorded SIGSEGV, so do not call it in this
        # validation process. Rust intentionally rejects the invalid handle.
        safe_divergence = observe(rust, 'nvmlDeviceGetBAR1MemoryInfo', None)
        assert safe_divergence['status'] == 2
        for version in [0, 40, 0x01000028, 0x02000018, 0x02000020, 0x02000030, 0x03000028, 0xFFFFFFFF]:
            same('nvmlDeviceGetMemoryInfo_v2', f'version={version:#x}', old_handle, new_handle,
                 version=version, expected=13)
        for name in FUNCTIONS:
            for sample in range(5):
                attempts = []
                for attempt in range(8):
                    before = observe(original, name, old_handle)
                    current = observe(rust, name, new_handle)
                    after = observe(original, name, old_handle)
                    row = {'function': name, 'sample': sample, 'attempt': attempt,
                           'original_before': before, 'rust': current, 'original_after': after}
                    attempts.append(row)
                    if any(value['status'] != 0 for value in [before, current, after]):
                        failures.append(row); break
                    a, b, c = before['values'], current['values'], after['values']
                    if not a['total'] == b['total'] == c['total']:
                        failures.append(row); break
                    bracketed = all(min(a[k], c[k]) <= b[k] <= max(a[k], c[k]) for k in a)
                    if bracketed:
                        row['classification'] = 'within sequential original bracket'; break
                else:
                    inconclusive.append({'function': name, 'sample': sample,
                                         'reason': 'dynamic readings remained outside sequential brackets; cannot infer mismatch from non-simultaneous reads'})
                telemetry.append({'function': name, 'sample': sample, 'attempts': attempts})
    finally:
        if rust_initialized:
            assert rust.nvmlShutdown() == 0
        assert original.nvmlShutdown() == 0
    for name in FUNCTIONS:
        same(name, 'after-final-shutdown', old_handle, new_handle, expected=1)
    result = {'status': 'failed' if failures else ('inconclusive' if inconclusive else 'passed'),
              'original_path': str(ORIGINAL), 'original_sha256': original_digest,
              'rebuilt_path': str(path), 'rebuilt_sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
              'exact_abi_case_count': len(exact), 'dynamic_sample_count': len(telemetry),
              'case_count': len(exact)+len(telemetry), 'failure_count': len(failures),
              'inconclusive_count': len(inconclusive), 'failures': failures, 'inconclusive': inconclusive,
              'exact_abi_cases': exact, 'dynamic_samples': telemetry,
              'safe_invalid_handle_divergence': {'original': 'initialized null BAR1 SIGSEGV recorded separately', 'rust': safe_divergence},
              'limits': ['Actual RM driver queries, no telemetry constants or forwarding to original library',
                         'Sequential bracketing and arithmetic invariants do not prove simultaneity or all workload states',
                         'One physical GTX1650Ti; no MIG, protected-memory, GPU-loss or fault injection',
                         'Zero-total partial-write branches have static evidence and Rust unit tests, not live hardware fault injection']}
    with args.out.open('x') as out: out.write(json.dumps(result, indent=2)+'\n')
    print(json.dumps({key: result[key] for key in ['status', 'case_count', 'exact_abi_case_count', 'dynamic_sample_count', 'failure_count', 'inconclusive_count']}, indent=2))
    if failures: raise SystemExit(1)
    if inconclusive: raise SystemExit(2)


if __name__ == '__main__': main()
