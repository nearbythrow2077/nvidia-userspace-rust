#!/usr/bin/env python3
"""Record original-only preinitialization probes; no Rust replacement is claimed.

Only nvmlSystemGetProcessName is called, without nvmlInit. Do not interpret the
observed uninitialized results as the function's initialized process-name behavior.
"""
import argparse
import ctypes
import hashlib
import json
import os
from pathlib import Path

PROJECT = Path(__file__).resolve().parent.parent
EXPECTED = '770e9de75c14b07cce9718b214700b10e6d6866f7383101d6fe530352543b1de'


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--original', type=Path, default=Path('/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02'))
    parser.add_argument('--output', type=Path, default=PROJECT / 'evidence/nvml/process-name-preinit-probes.json')
    args = parser.parse_args()
    digest = hashlib.sha256(args.original.read_bytes()).hexdigest()
    if digest != EXPECTED:
        raise ValueError('Original library identity differs from analyzed build')
    lib = ctypes.CDLL(str(args.original.resolve()))
    function = lib.nvmlSystemGetProcessName
    function.argtypes = [ctypes.c_uint, ctypes.c_void_p, ctypes.c_uint]
    function.restype = ctypes.c_int
    rows = []
    pid_cases = [('self', os.getpid()), ('parent', os.getppid()), ('zero', 0), ('init', 1), ('u32_max', 4294967295), ('i32_max', 2147483647)]
    for role, pid in pid_cases:
        for length in [0, 1, 2, 12, 13, 64, 4096, 4294967295]:
            storage = ctypes.create_string_buffer(b'Z' * 128, 128)
            result = function(pid, storage, length)
            unchanged = storage.raw == b'Z' * 128
            assert result == 1 and unchanged, (role, length, result, unchanged)
            rows.append({'pid_role': role, 'pid': pid, 'length': length, 'buffer': '128 bytes of 0x5a', 'status': result, 'buffer_unchanged': unchanged})
            result = function(pid, None, length)
            assert result == 1, (role, length, result)
            rows.append({'pid_role': role, 'pid': pid, 'length': length, 'buffer': None, 'status': result})
    report = {
        'status': 'observed_preinitialization_guard',
        'original_sha256': digest,
        'initialized': False,
        'target': 'nvmlSystemGetProcessName',
        'total_probes': len(rows),
        'tests': rows,
        'conclusion': 'All tested preinitialization calls return NVML_ERROR_UNINITIALIZED (1) before destination validation or dispatch to the process-name backend. No Rust implementation added.',
        'limitations': ['Initialized basename/cmdline choice, filesystem reads, status mapping and buffer semantics remain unresolved.', 'No initialization was attempted and no backend was invoked directly.', 'These are original-library probes, not differential equivalence tests.']
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps({k: v for k, v in report.items() if k != 'tests'}, indent=2))


if __name__ == '__main__':
    main()
