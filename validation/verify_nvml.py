#!/usr/bin/env python3
"""Differential-test only two stateless NVML exports; never call nvmlInit.

The default compiles src/nvml.rs alone as a temporary Rust cdylib. Use
--rust-library PATH to verify the parent project's compiled shared library.
No third-party Python dependencies are required.
"""
import argparse
import ctypes
import hashlib
import json
from pathlib import Path
import subprocess
import tempfile

PROJECT = Path(__file__).resolve().parent.parent
ORIGINAL = Path('/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02')
EXPECTED_SHA256 = '770e9de75c14b07cce9718b214700b10e6d6866f7383101d6fe530352543b1de'
EXPECTED_BUILD_ID = '905d309fa6cea50f6607203c9843f5cea72efa77'


def configure(lib):
    lib.nvmlErrorString.argtypes = [ctypes.c_int]
    lib.nvmlErrorString.restype = ctypes.c_void_p
    lib.nvmlSystemGetNVMLVersion.argtypes = [ctypes.c_void_p, ctypes.c_uint]
    lib.nvmlSystemGetNVMLVersion.restype = ctypes.c_int
    return lib


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--original', type=Path, default=ORIGINAL)
    parser.add_argument('--rust-library', type=Path)
    parser.add_argument('--output', type=Path, default=PROJECT / 'evidence/nvml/differential-validation.json')
    args = parser.parse_args()
    original_digest = digest(args.original)
    if original_digest != EXPECTED_SHA256:
        raise ValueError('Original NVML binary differs from the recovered 595.99.02 build')
    original = configure(ctypes.CDLL(str(args.original.resolve())))
    source_digest = digest(PROJECT / 'src/nvml.rs')
    with tempfile.TemporaryDirectory(prefix='nvml-rust-verify-') as tmp:
        rust_path = args.rust_library
        if rust_path is None:
            rust_path = Path(tmp) / 'libnvml_stateless.so'
            subprocess.run(['rustc', '--edition', '2024', '--crate-type', 'cdylib', str(PROJECT / 'src/nvml.rs'), '-o', str(rust_path)], check=True)
        rust = configure(ctypes.CDLL(str(rust_path.resolve())))
        rust_digest = digest(rust_path)
        error_codes = list(range(-100, 10001)) + [-2147483648, -2147483647, -65536, -101, 10001, 65535, 2147483646, 2147483647]
        error_count = 0
        unknown_original = original.nvmlErrorString(999)
        unknown_rust = rust.nvmlErrorString(999)
        for code in error_codes:
            p_original = original.nvmlErrorString(code)
            p_rust = rust.nvmlErrorString(code)
            assert p_original and p_rust, ('null error string', code)
            left, right = ctypes.string_at(p_original), ctypes.string_at(p_rust)
            assert left == right, (code, left, right)
            assert original.nvmlErrorString(code) == p_original
            assert rust.nvmlErrorString(code) == p_rust
            if code < 0 or code > 30:
                assert p_original == unknown_original, ('original unknown alias', code)
                assert p_rust == unknown_rust, ('Rust unknown alias', code)
            error_count += 1
        version_count = 0
        null_count = 0
        version = b'13.595.99.02\x00'
        lengths = list(range(129)) + [255, 256, 65535, 65536, 2147483647, 2147483648, 4294967294, 4294967295]
        for length in lengths:
            for misalignment in range(16):
                for fill in [0, 0xA5, 0xFF]:
                    before = bytes([fill]) * 192
                    left = ctypes.create_string_buffer(before, len(before))
                    right = ctypes.create_string_buffer(before, len(before))
                    offset = 16 + misalignment
                    a = original.nvmlSystemGetNVMLVersion(ctypes.addressof(left) + offset, length)
                    b = rust.nvmlSystemGetNVMLVersion(ctypes.addressof(right) + offset, length)
                    assert a == b, ('version result', length, a, b)
                    assert left.raw == right.raw, ('version bytes', length, offset)
                    if length < 13:
                        assert a == 7 and left.raw == before
                    else:
                        assert a == 0 and left.raw == before[:offset] + version + before[offset + len(version):]
                    version_count += 1
            a = original.nvmlSystemGetNVMLVersion(None, length)
            b = rust.nvmlSystemGetNVMLVersion(None, length)
            assert a == b == 2, ('null result', length, a, b)
            null_count += 1
        if digest(args.original) != original_digest:
            raise AssertionError('Original binary changed during validation')
        report = {
            'status': 'passed',
            'original': str(args.original),
            'original_sha256': original_digest,
            'original_build_id': EXPECTED_BUILD_ID,
            'rust_source_sha256': source_digest,
            'rust_library_sha256': rust_digest,
            'rust_library_mode': 'supplied compiled library' if args.rust_library else 'standalone src/nvml.rs cdylib',
            'rustc': subprocess.check_output(['rustc', '--version'], text=True).strip(),
            'comparison': 'Direct calls to original and Rust C ABI exports through Python ctypes',
            'tests': {'error_strings': error_count, 'nonnull_version_buffers': version_count, 'null_version_buffers': null_count},
            'total_cases': error_count + version_count + null_count,
            'error_code_range': [-100, 10000],
            'additional_error_codes': error_codes[10101:],
            'version_lengths': lengths,
            'buffer_pointer_offsets': '16..31 within 192-byte sentinel-filled storage',
            'buffer_fill_bytes': [0, 165, 255],
            'observed_version_hex': version.hex(),
            'nvml_initialization_called': False,
            'limitations': [
                'Only two stateless exports are reconstructed; no general NVML compatibility is claimed.',
                'Invalid nonnull pointers are excluded; the caller must provide writable storage on successful version calls.',
                'Returned string contents and same-library stable-pointer aliases are compared; pointer addresses across libraries differ.',
                'No GPU, handle, driver initialization, concurrency, or device-dependent behavior was tested.',
                'Behavior is tied to the exact original binary digest; another NVML build requires new analysis.'
            ]
        }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
