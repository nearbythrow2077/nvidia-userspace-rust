#!/usr/bin/env python3
"""Read-only, process-isolated NVML lifecycle/device ABI differential probes.

No power/clock/configuration setter or workload is used. Live probes perform
NVML initialization and read device identity. Original and reconstructed
libraries run in separate child processes; opaque handle addresses are normalized.
"""
import argparse
import ctypes as C
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys

ORIGINAL = '/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02'
ROOT = Path(__file__).resolve().parents[1]
U32 = C.c_uint
PTR = C.c_void_p


def probe(path, phase):
    lib = C.CDLL(str(Path(path).resolve()))
    records, missing = [], []

    def function(name, types):
        try:
            f = getattr(lib, name)
        except AttributeError:
            if name not in missing:
                missing.append(name)
            return None
        f.argtypes, f.restype = types, C.c_int
        return f

    def call(name, types, args, case, output=None):
        f = function(name, types)
        record = {'case': case, 'function': name}
        if f is None:
            record['missing'] = True
        else:
            record['status'] = f(*args)
            if output is not None:
                record['output'] = output()
        records.append(record)
        return record

    count = U32(0xA5A5A5A5)
    call('nvmlShutdown', [], [], 'initial_shutdown')
    if phase == 'live':
        initialized = call('nvmlInit_v2', [], [], 'initialize')
        if initialized.get('status') != 0:
            return {'phase': phase, 'records': records, 'missing': missing,
                    'unavailable': 'Original NVML initialization requires working NVIDIA device access.'}
        counter = function('nvmlDeviceGetCount_v2', [C.POINTER(U32)])
        if counter and counter(C.byref(count)) == 0:
            total = count.value
        else:
            total = 0
        handle = PTR()
        get = function('nvmlDeviceGetHandleByIndex_v2', [U32, C.POINTER(PTR)])
        if total and get:
            get(0, C.byref(handle))
    else:
        total, handle = 1, PTR()

    # Device identity discovery is recorded separately and reused for matching.
    identity = {}
    if phase == 'live' and handle.value:
        for name, key in [('nvmlDeviceGetName', 'name'), ('nvmlDeviceGetUUID', 'uuid'),
                          ('nvmlDeviceGetVbiosVersion', 'vbios')]:
            f = function(name, [PTR, PTR, U32])
            b = C.create_string_buffer(256)
            if f and f(handle, b, 256) == 0:
                identity[key] = b.value.decode('ascii')
        f = function('nvmlDeviceGetPciInfo_v3', [PTR, PTR])
        b = C.create_string_buffer(68)
        if f and f(handle, b) == 0:
            raw = b.raw
            identity['pci_bus_id'] = raw[36:68].split(b'\0')[0].decode('ascii')
            identity['pci_bus_id_legacy'] = raw[:16].split(b'\0')[0].decode('ascii')
            identity['pci_raw'] = raw.hex()
    for name in ['nvmlDeviceGetCount', 'nvmlDeviceGetCount_v2']:
        for null in [False, True]:
            output = U32(0xA5A5A5A5)
            call(name, [C.POINTER(U32)], [None if null else C.byref(output)],
                 f'{name}/null={null}', None if null else lambda: output.value)

    for name in ['nvmlDeviceGetHandleByIndex', 'nvmlDeviceGetHandleByIndex_v2']:
        for index in sorted({0, 1, total, total + 1, 0xFFFFFFFF}):
            for null in [False, True]:
                output = PTR(0x11223344)
                call(name, [U32, C.POINTER(PTR)], [index, None if null else C.byref(output)],
                     f'{name}/index={index}/null={null}', None if null else
                     lambda: {'written': output.value != 0x11223344,
                              'nonnull': output.value is not None})

    actual_uuid = identity.get('uuid', 'GPU-00000000-0000-0000-0000-000000000000')
    uuid_inputs = [None, b'', b'invalid', b'GPU-00000000-0000-0000-0000-000000000000',
                   actual_uuid.encode(), actual_uuid.lower().encode(), actual_uuid.upper().encode(),
                   actual_uuid[4:].encode(), actual_uuid[:12].encode()]
    for index, value in enumerate(uuid_inputs):
        for null in [False, True]:
            output = PTR(0x11223344)
            call('nvmlDeviceGetHandleByUUID', [C.c_char_p, C.POINTER(PTR)],
                 [value, None if null else C.byref(output)],
                 f'uuid/input={index}/null={null}', None if null else
                 lambda: {'written': output.value != 0x11223344, 'nonnull': output.value is not None})

    actual_pci = identity.get('pci_bus_id', '00000000:01:00.0')
    legacy_pci = identity.get('pci_bus_id_legacy', '0000:01:00.0')
    pci_inputs = [None, b'', b'invalid', b'00000000:FF:00.0', actual_pci.encode(),
                  legacy_pci.encode(), actual_pci.lower().encode(), actual_pci.upper().encode(),
                  actual_pci.split(':', 1)[1].encode(), b'1:0.0',
                  b'0:1:0.0', b'0:1:0', b'1:0', b'1:0.0 ', b'1:0.0junk',
                  b' 1:0.0', b'+1:+0.+0', b'-0:+1:-0.-0', b'-1:0.0',
                  b'0x0:0x1:0x0.0x0', b'0:10001:10000.0', b'0:101:0.0',
                  b'0:100000001:100000000.0', b'100000000:1:0.0',
                  b'10000000000000000:1:0.0', b'0:1:0.1',
                  b'0:1:0.100000000', b'0:1:0.0\n', b'0: 1: 0. 0',
                  b'0 :1:0.0', b'0:1:0.', b'0:1:0..0', b'1:0.0:0']
    for name in ['nvmlDeviceGetHandleByPciBusId', 'nvmlDeviceGetHandleByPciBusId_v2']:
        for index, value in enumerate(pci_inputs):
            for null in [False, True]:
                output = PTR(0x11223344)
                call(name, [C.c_char_p, C.POINTER(PTR)],
                     [value, None if null else C.byref(output)],
                     f'{name}/input={index}/null={null}', None if null else
                     lambda: {'written': output.value != 0x11223344, 'nonnull': output.value is not None})

    for name, key in [('nvmlDeviceGetName', 'name'), ('nvmlDeviceGetUUID', 'uuid'),
                      ('nvmlDeviceGetVbiosVersion', 'vbios')]:
        needed = len(identity.get(key, '').encode()) + 1
        lengths = sorted({0, 1, 2, 8, 12, 16, 31, 32, 40, 41, 63, 64, 80, 96, 128, needed - 1, needed})
        for valid_device in [False, True]:
            for null in [False, True]:
                for length in lengths:
                    output = C.create_string_buffer(b'\xa5' * 128, 128)
                    call(name, [PTR, PTR, U32],
                         [handle if valid_device else None, None if null else output, length],
                         f'{name}/device={valid_device}/null={null}/length={length}',
                         None if null else lambda: output.raw.hex())

    for name in ['nvmlDeviceGetPciInfo', 'nvmlDeviceGetPciInfo_v2', 'nvmlDeviceGetPciInfo_v3']:
        for valid_device in [False, True]:
            for null in [False, True]:
                output = C.create_string_buffer(b'\xa5' * 80, 80)
                call(name, [PTR, PTR], [handle if valid_device else None, None if null else output],
                     f'{name}/device={valid_device}/null={null}', None if null else lambda: output.raw.hex())
    for name in ['nvmlDeviceGetIndex', 'nvmlDeviceGetMinorNumber']:
        for valid_device in [False, True]:
            for null in [False, True]:
                output = U32(0xA5A5A5A5)
                call(name, [PTR, C.POINTER(U32)],
                     [handle if valid_device else None, None if null else C.byref(output)],
                     f'{name}/device={valid_device}/null={null}', None if null else lambda: output.value)
    for null in [False, True]:
        for length in [0, 1, 2, 8, 9, 10, 11, 12, 16, 32, 80, 128]:
            output = C.create_string_buffer(b'\xa5' * 128, 128)
            call('nvmlSystemGetDriverVersion', [PTR, U32], [None if null else output, length],
                 f'driver/null={null}/length={length}', None if null else lambda: output.raw.hex())
    if phase == 'preinit':
        for null in [False, True]:
            for length in [0, 1, 32]:
                output = C.create_string_buffer(b'\xa5' * 64, 64)
                call('nvmlSystemGetProcessName', [U32, PTR, U32],
                     [0, None if null else output, length],
                     f'process_preinit/null={null}/length={length}',
                     None if null else lambda: output.raw.hex())
    if phase == 'live':
        call('nvmlShutdown', [], [], 'final_shutdown')
        output = U32(0xA5A5A5A5)
        call('nvmlDeviceGetCount_v2', [C.POINTER(U32)], [C.byref(output)],
             'count_after_shutdown', lambda: output.value)
    return {'phase': phase, 'identity': identity, 'records': records, 'missing': missing}


def lifecycle(path, flags):
    lib = C.CDLL(str(Path(path).resolve()))
    records = []

    def call(name, *args):
        f = getattr(lib, name)
        f.restype = C.c_int
        f.argtypes = [U32] if name == 'nvmlInitWithFlags' else []
        r = {'function': name, 'args': list(args), 'status': f(*args)}
        records.append(r)
        return r['status']

    call('nvmlShutdown')
    call('nvmlInitWithFlags', flags)
    for name in ['nvmlDeviceGetHandleByIndex', 'nvmlDeviceGetHandleByIndex_v2']:
        for index in [0, 1]:
            f = getattr(lib, name)
            f.argtypes, f.restype = [U32, C.POINTER(PTR)], C.c_int
            output = PTR(0x11223344)
            status = f(index, C.byref(output))
            records.append({'function': name, 'index': index, 'status': status,
                            'output': {'written': output.value != 0x11223344,
                                       'nonnull': output.value is not None}})
    for name in ['nvmlInit', 'nvmlInit_v2']:
        call(name)
    call('nvmlInitWithFlags', 0xFFFFFFFF)
    for _ in range(6):
        call('nvmlShutdown')
        count = U32(0xA5A5A5A5)
        f = lib.nvmlDeviceGetCount_v2
        f.argtypes, f.restype = [C.POINTER(U32)], C.c_int
        status = f(C.byref(count))
        records.append({'function': 'nvmlDeviceGetCount_v2', 'status': status,
                        'output': count.value})
    return {'flags': flags, 'records': records}


def lifecycle_matrix(path):
    records = []
    for flags in [0, 1, 2, 3, 4, 7, 0x80000000, 0xFFFFFFFF]:
        for step, record in enumerate(lifecycle(path, flags)['records']):
            records.append({'case': f'flags={flags}/step={step}', **record})
    return {'phase': 'lifecycle', 'records': records}


def run_child(library, phase):
    command = [sys.executable, str(Path(__file__).resolve()), '--child', str(library), '--phase', phase]
    p = subprocess.run(command, capture_output=True, text=True, timeout=120)
    if p.returncode:
        return {'child_failed': p.returncode, 'stderr': p.stderr, 'stdout': p.stdout}
    return json.loads(p.stdout)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--library', type=Path)
    p.add_argument('--original', type=Path, default=Path(ORIGINAL))
    p.add_argument('--phase', choices=['preinit', 'live', 'lifecycle'], default='preinit')
    p.add_argument('--out', type=Path)
    p.add_argument('--child', type=Path, help=argparse.SUPPRESS)
    p.add_argument('--capture-original', action='store_true')
    p.add_argument('--lifecycle-flags', type=lambda x: int(x, 0))
    args = p.parse_args()
    if args.lifecycle_flags is not None:
        print(json.dumps(lifecycle(args.child or args.original, args.lifecycle_flags)))
        return
    if args.child:
        print(json.dumps(lifecycle_matrix(args.child) if args.phase == 'lifecycle'
                         else probe(args.child, args.phase)))
        return
    original = run_child(args.original, args.phase)
    if args.capture_original:
        report = {'library': str(args.original.resolve()), 'sha256': hashlib.file_digest(args.original.open('rb'), 'sha256').hexdigest(),
                  'probe': original}
    else:
        if args.library is None:
            p.error('--library is required unless --capture-original is selected')
        rust = run_child(args.library, args.phase)
        differences = []
        if 'child_failed' in original or 'unavailable' in original:
            differences.append({'unavailable_original': original})
        if 'child_failed' in rust or 'unavailable' in rust:
            differences.append({'unavailable_rust': rust})
        aa = {r['case']: r for r in original.get('records', [])}
        bb = {r['case']: r for r in rust.get('records', [])}
        for case in sorted(set(aa) | set(bb)):
            if aa.get(case) != bb.get(case):
                differences.append({'case': case, 'original': aa.get(case), 'rust': bb.get(case)})
        if original.get('identity') != rust.get('identity'):
            differences.append({'identity': {'original': original.get('identity'), 'rust': rust.get('identity')}})
        report = {'phase': args.phase, 'original_library': str(args.original.resolve()),
                  'original_sha256': hashlib.file_digest(args.original.open('rb'), 'sha256').hexdigest(),
                  'rust_library': str(args.library.resolve()),
                  'rust_sha256': hashlib.file_digest(args.library.open('rb'), 'sha256').hexdigest(),
                  'case_count': len(aa), 'failure_count': len(differences), 'failures': differences,
                  'original': original, 'rust': rust,
                  'limitations': ['Opaque device handle addresses are normalized to written/nonnull states.',
                                  'Only initialization, shutdown and read-only identity queries are exercised.',
                                  'Results describe this installed driver and GPU; other hardware and MIG configurations remain unverified.']}
    text = json.dumps(report, indent=2) + '\n'
    if args.out:
        # New paths protect prior evidence and failed comparisons from replacement.
        with args.out.open('x') as f:
            f.write(text)
    if args.out:
        print(json.dumps({'output': str(args.out), 'phase': args.phase,
                          'failure_count': report.get('failure_count'),
                          'case_count': report.get('case_count', len(original.get('records', []))),
                          'identity': original.get('identity')}, indent=2))
    else:
        print(text)
    if report.get('failure_count'):
        raise SystemExit(1)


if __name__ == '__main__':
    main()
