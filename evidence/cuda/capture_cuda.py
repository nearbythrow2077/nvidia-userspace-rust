#!/usr/bin/env python3
"""Reproduce the pinned CUDA error table and CPU-only original-library probes.

Requires pyelftools only for offline ELF address translation. No cuInit or
device enumeration/context API is called. Offsets belong to the pinned file
whose SHA-256 is saved in capture.json; this is not a universal NVIDIA parser.
"""
import ctypes
import hashlib
import json
from pathlib import Path
import random
import re
import struct
import subprocess
from elftools.elf.elffile import ELFFile

ROOT = Path(__file__).resolve().parent
LIBRARY = Path('/usr/lib/x86_64-linux-gnu/libcuda.so.595.99.02')
TABLE = 0x560D8E0
COUNT = 102


def main():
    digest = hashlib.file_digest(LIBRARY.open('rb'), 'sha256').hexdigest()
    entries = []
    with LIBRARY.open('rb') as file:
        elf = ELFFile(file)
        segments = [dict(s.header) for s in elf.iter_segments() if s['p_type'] == 'PT_LOAD']

        def locate(address, length):
            for segment in segments:
                delta = address - segment['p_vaddr']
                if delta >= 0 and delta + length <= segment['p_filesz']:
                    return segment['p_offset'] + delta
            raise ValueError(f'Unmapped ELF address {address:#x}')

        def read(address, length):
            file.seek(locate(address, length))
            return file.read(length)

        def string(address):
            value = bytearray()
            for i in range(4096):
                b = read(address + i, 1)
                if b == b'\0':
                    return value.decode('ascii')
                value += b
            raise ValueError('Unterminated bounded string')

        for i in range(COUNT):
            address = TABLE + i * 24
            code, padding, name, message = struct.unpack('<IIQQ', read(address, 24))
            entries.append({'code': code, 'name': string(name), 'message': string(message),
                            'record_virtual_address': address, 'record_file_offset': locate(address, 24),
                            'name_virtual_address': name, 'message_virtual_address': message,
                            'padding': padding})
    codes = [r['code'] for r in entries]
    assert codes == sorted(set(codes))

    library = ctypes.CDLL(str(LIBRARY))
    functions = [library.cuGetErrorName, library.cuGetErrorString]
    for function in functions:
        function.argtypes = [ctypes.c_int, ctypes.POINTER(ctypes.c_char_p)]
        function.restype = ctypes.c_int
    known = {r['code']: r for r in entries}
    header = Path('/usr/include/cuda.h')
    header_codes = sorted({int(x) for x in re.findall(r'CUDA_(?:SUCCESS|ERROR_[A-Z0-9_]+)\s*=\s*(\d+)', header.read_text())})
    random_generator = random.Random(0x5959902)
    probes = set(range(-4096, 65536)) | set(header_codes)
    probes.update([-2147483648, 2147483647])
    probes.update(random_generator.randint(-2147483648, 2147483647) for _ in range(10000))
    observed_success_codes = set()
    comparisons = 0
    for code in sorted(probes):
        for function, field in zip(functions, ['name', 'message']):
            output = ctypes.c_char_p(b'sentinel value')
            result = function(code, ctypes.byref(output))
            expected = known.get(code)
            assert result == (0 if expected else 1), (function.__name__, code, result)
            assert output.value == (expected[field].encode('ascii') if expected else None), (function.__name__, code, output.value)
            if result == 0:
                observed_success_codes.add(code)
            comparisons += 1
    null_probes = sorted(set(codes) | {-2147483648, -1, 1000, 65536, 2147483647})
    for code in null_probes:
        for function in functions:
            assert function(code, None) == 1
            comparisons += 1
    version = library.cuDriverGetVersion
    version.argtypes = [ctypes.POINTER(ctypes.c_int)]
    version.restype = ctypes.c_int
    output = ctypes.c_int(-98765)
    assert version(ctypes.byref(output)) == 0 and output.value == 13020
    assert version(None) == 1
    report = {
        'source_library': str(LIBRARY), 'source_sha256': digest,
        'source_header': str(header), 'source_header_sha256': hashlib.sha256(header.read_bytes()).hexdigest(),
        'table_virtual_address': TABLE, 'record_stride': 24, 'record_count': COUNT,
        'bound_provenance': 'Unhooked internal error functions load inclusive high index 0x65=101; the table has 102 records.',
        'declared_header_error_codes': header_codes,
        'table_codes_absent_from_header': sorted(set(codes) - set(header_codes)),
        'queried_distinct_codes': len(probes), 'error_api_comparisons': comparisons,
        'runtime_success_codes': sorted(observed_success_codes),
        'driver_version': {'result': 0, 'value': output.value, 'null_result': 1},
        'entries': entries,
        'limitations': [
            'Default process state only: CUDA initialization, teardown and external interception/instrumentation were not exercised.',
            'The wrapper teardown guard can return 4; its process-global lifecycle is not reconstructed.',
            'Invalid non-null pointers violate the C ABI caller contract and were not passed.',
            'All data came from CPU-only metadata APIs; no cuInit, device enumeration or GPU operation was invoked.'
        ]
    }
    (ROOT / 'capture.json').write_text(json.dumps(report, indent=2) + '\n')
    ranges = [('error-name-internal', 0x3114B0, 0x311770),
              ('error-string-internal', 0x2F9620, 0x2F98E0),
              ('driver-version-internal', 0x311770, 0x311970)]
    for name, start, end in ranges:
        result = subprocess.check_output(['objdump', '-d', f'--start-address={start}', f'--stop-address={end}', str(LIBRARY)], text=True)
        (ROOT / f'{name}.asm').write_text(result)
    print(json.dumps({k: report[k] for k in ['source_sha256', 'record_count', 'queried_distinct_codes', 'error_api_comparisons', 'table_codes_absent_from_header', 'driver_version']}, indent=2))


if __name__ == '__main__':
    main()
