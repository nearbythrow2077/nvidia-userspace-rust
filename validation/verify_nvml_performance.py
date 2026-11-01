#!/usr/bin/env python3
"""Compare physical-GPU performance state ABI, live samples and synthetic RM replies."""
import argparse
import ctypes as C
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
ORIGINAL = Path('/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02')
EXPECTED = '770e9de75c14b07cce9718b214700b10e6d6866f7383101d6fe530352543b1de'
FUNCTIONS = ['nvmlDeviceGetPerformanceState', 'nvmlDeviceGetPowerState']


def bind(path):
    lib = C.CDLL(str(path))
    for name in ['nvmlInit_v2', 'nvmlShutdown']:
        f = getattr(lib, name); f.argtypes = []; f.restype = C.c_int
    lib.nvmlDeviceGetHandleByIndex_v2.argtypes = [C.c_uint, C.POINTER(C.c_void_p)]
    lib.nvmlDeviceGetHandleByIndex_v2.restype = C.c_int
    for name in FUNCTIONS:
        f = getattr(lib, name); f.argtypes = [C.c_void_p, C.c_void_p]; f.restype = C.c_int
    return lib


def observe(lib, name, handle, null=False):
    data = (C.c_ubyte * 36)(*([0xa5] * 36)); before = bytes(data)
    status = getattr(lib, name)(handle, None if null else C.byref(data, 16))
    after = bytes(data)
    assert after[:16] == before[:16] and after[20:] == before[20:], 'write exceeds four-byte ABI'
    if status:
        assert after == before, 'tested error changed output'
    return {'status': status, 'output_hex': after.hex(),
            'state': int.from_bytes(after[16:20], 'little') if status == 0 else None}


def handle(lib):
    h = C.c_void_p()
    assert lib.nvmlDeviceGetHandleByIndex_v2(0, C.byref(h)) == 0
    return h


def fixture_child(path):
    shim = C.CDLL(None)
    shim.nvrs_pstate_reply.argtypes = [C.c_uint32] * 3
    shim.nvrs_pstate_reply.restype = None
    shim.nvrs_pstate_transient.argtypes = [C.c_uint32]; shim.nvrs_pstate_transient.restype = None
    shim.nvrs_pstate_virtual_ns.argtypes = []; shim.nvrs_pstate_virtual_ns.restype = C.c_uint64
    for name in ['nvrs_pstate_calls', 'nvrs_pstate_bad_request']:
        getattr(shim, name).argtypes = []; getattr(shim, name).restype = C.c_uint32
    lib = bind(path)
    assert lib.nvmlInit_v2() == 0
    rows = []
    try:
        h = handle(lib)
        masks = [0] + [1 << bit for bit in range(32)] + [0xffffffff]
        masks += [(1 << a) | (1 << b) for a in range(16) for b in range(a + 1, 16)]
        cases = [(0, mask, 0xffffffff) for mask in masks]
        cases += [(status, 0xdeadbeef, 0xffffffff) for status in range(1, 104)]
        cases += [(0xffffffff, 0xdeadbeef, 0xffffffff)]
        cases += [(3, 256, count) for count in [1, 2, 45, 100]]
        cases += [(102, 256, count) for count in [1, 2, 3]]
        for name in FUNCTIONS:
            for status, mask, fail_count in cases:
                if os.environ.get('NVRS_PSTATE_PROGRESS'):
                    print(f'{name} raw={status} mask={mask:#x}', file=sys.stderr, flush=True)
                shim.nvrs_pstate_reply(1, status, mask)
                shim.nvrs_pstate_transient(fail_count)
                result = observe(lib, name, h)
                rows.append({'function': name, 'raw_status': status, 'mask': mask,
                             'fail_count': fail_count,
                             'result': result, 'requests': shim.nvrs_pstate_calls(),
                             'virtual_delay_ns': shim.nvrs_pstate_virtual_ns(),
                             'bad_request': shim.nvrs_pstate_bad_request()})
                assert rows[-1]['requests'] >= 1 and rows[-1]['bad_request'] == 0
    finally:
        shim.nvrs_pstate_reply(0, 0, 0)
        assert lib.nvmlShutdown() == 0
    print(json.dumps(rows))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--library', type=Path, required=True)
    parser.add_argument('--out', type=Path)
    parser.add_argument('--fixture-child', action='store_true')
    args = parser.parse_args()
    if args.fixture_child:
        fixture_child(args.library); return
    if args.out is None or args.out.exists():
        parser.error('--out must be a new report file')
    assert hashlib.sha256(ORIGINAL.read_bytes()).hexdigest() == EXPECTED
    path = args.library.resolve(strict=True)
    old, new = bind(ORIGINAL), bind(path)
    exact, samples, failures, inconclusive = [], [], [], []
    def same(name, case, ho, hn, null, expected):
        a, b = observe(old, name, ho, null), observe(new, name, hn, null)
        row = {'function': name, 'case': case, 'original': a, 'rust': b}; exact.append(row)
        if a != b or a['status'] != expected: failures.append(row)
    for name in FUNCTIONS:
        for h in [None, C.c_void_p(1)]:
            for null in [False, True]:
                same(name, 'preinit', h, h, null, 1)
    assert old.nvmlInit_v2() == 0, 'actual NVIDIA device access is required'
    initialized = False
    try:
        assert new.nvmlInit_v2() == 0; initialized = True
        ho, hn = handle(old), handle(new)
        for name in FUNCTIONS:
            same(name, 'null-handle', None, None, False, 2)
            same(name, 'null-output', ho, hn, True, 2)
            same(name, 'null-both', None, None, True, 2)
            for sample in range(10):
                attempts = []
                for attempt in range(8):
                    a, b, c = observe(old, name, ho), observe(new, name, hn), observe(old, name, ho)
                    row = {'original_before': a, 'rust': b, 'original_after': c}
                    attempts.append(row)
                    if any(x['status'] != 0 for x in [a, b, c]):
                        failures.append(row); break
                    # P-states are discrete; a differing transient state between
                    # observations is inconclusive, not an equivalence claim.
                    if a['state'] == b['state'] == c['state']: break
                else:
                    inconclusive.append({'function': name, 'sample': sample})
                samples.append({'function': name, 'sample': sample, 'attempts': attempts})
    finally:
        if initialized: assert new.nvmlShutdown() == 0
        assert old.nvmlShutdown() == 0
    for name in FUNCTIONS:
        same(name, 'after-shutdown', ho, hn, False, 1)
    source = ROOT / 'validation/pstate_reply_fixture.c'
    synthetic = {}
    with tempfile.TemporaryDirectory(prefix='nvrs-pstate-') as temporary:
        shim = Path(temporary) / 'fixture.so'
        subprocess.run(['cc', '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror', '-shared',
                        '-fPIC', str(source), '-o', str(shim)], check=True)
        env = {k: v for k, v in os.environ.items() if k not in ['LD_PRELOAD', 'LD_LIBRARY_PATH']}
        env['LD_PRELOAD'] = str(shim)
        for label, library in [('original', ORIGINAL), ('rust', path)]:
            result = subprocess.run([sys.executable, str(Path(__file__).resolve()), '--fixture-child',
                                     '--library', str(library)], env=env, capture_output=True, text=True, timeout=30)
            assert result.returncode == 0, (label, result.stderr, result.returncode)
            synthetic[label] = json.loads(result.stdout)
    assert len(synthetic['original']) == len(synthetic['rust'])
    for a, b in zip(synthetic['original'], synthetic['rust']):
        if a != b: failures.append({'original': a, 'rust': b})
    report = {'status': 'failed' if failures else 'inconclusive' if inconclusive else 'passed',
              'exact_case_count': len(exact), 'live_sample_count': len(samples),
              'synthetic_case_count': len(synthetic['original']), 'failure_count': len(failures),
              'inconclusive_count': len(inconclusive), 'failures': failures, 'inconclusive': inconclusive,
              'exact_cases': exact, 'live_samples': samples, 'synthetic_cases': synthetic,
              'original_sha256': EXPECTED, 'library_sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
              'fixture_sha256': hashlib.sha256(source.read_bytes()).hexdigest(),
              'limits': ['One physical GTX1650Ti, ordinary RM path; platform-specific P0 adjustment and alternate backends unimplemented',
                         'Synthetic replies and virtual time test userspace branches, not real GPU loss/recovery; no GPU settings or workloads changed',
                         'Discrete sequential samples do not prove all-state or simultaneous equality']}
    with args.out.open('x') as out: out.write(json.dumps(report, indent=2) + '\n')
    print(json.dumps({k: report[k] for k in ['status', 'exact_case_count', 'live_sample_count',
                                         'synthetic_case_count', 'failure_count', 'inconclusive_count']}, indent=2))
    if failures: raise SystemExit(1)
    if inconclusive: raise SystemExit(2)


if __name__ == '__main__': main()
