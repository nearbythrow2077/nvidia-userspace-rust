//! Exact stateless NVML behaviors recovered from the installed 595.99.02 userspace library.
//!
//! Only two exports are implemented. No device access, GPU initialization, handle
//! state, or other NVML operations are supplied. See evidence/nvml for original
//! disassembly, binary identity, and differential verification.
use std::ffi::{c_char, c_int};

pub const NVML_SUCCESS: c_int = 0;
pub const NVML_ERROR_INVALID_ARGUMENT: c_int = 2;
pub const NVML_ERROR_INSUFFICIENT_SIZE: c_int = 7;
pub const NVML_VERSION: &[u8; 13] = b"13.595.99.02\0";

static ERROR_STRINGS: [&[u8]; 31] = [
    b"Success\0",
    b"Uninitialized\0",
    b"Invalid Argument\0",
    b"Not Supported\0",
    b"Insufficient Permissions\0",
    b"Already Initialized\0",
    b"Not Found\0",
    b"Insufficient Size\0",
    b"Insufficient External Power\0",
    b"Driver Not Loaded\0",
    b"Timeout\0",
    b"Interrupt Request Issue\0",
    b"NVML Shared Library Not Found\0",
    b"Function Not Found\0",
    b"Corrupted infoROM\0",
    b"GPU is lost\0",
    b"GPU requires reset\0",
    b"GPU access blocked by the operating system\0",
    b"Driver/library version mismatch\0",
    b"In use by another client\0",
    b"Insufficient Memory\0",
    b"No data\0",
    b"vGPU ECC not supported\0",
    b"Insufficient Resources\0",
    b"Invalid Frequency\0",
    b"Argument version mismatch\0",
    b"Requested functionality has been deprecated\0",
    b"System is not in ready state\0",
    b"No supported GPUs were found\0",
    b"Resource not in correct state to perform requested operation\0",
    b"Reset type is not supported for given device\0",
];
static UNKNOWN_ERROR: &[u8] = b"Unknown Error\0";

/// Returns a permanent NUL-terminated error description from this exact build.
/// Unrecognized values, including negative C enum values, return `Unknown Error`.
#[allow(non_snake_case)]
#[unsafe(no_mangle)]
pub extern "C" fn nvmlErrorString(code: c_int) -> *const c_char {
    let bytes = if (code as u32) < ERROR_STRINGS.len() as u32 {
        ERROR_STRINGS[code as usize]
    } else {
        UNKNOWN_ERROR
    };
    bytes.as_ptr().cast()
}

/// Writes exactly `13.595.99.02\0`, or returns the original argument/size error.
/// Null is checked before length. Errors do not modify the destination buffer.
///
/// # Safety
/// For nonnull `buffer` and `length >= 13`, the destination must be writable for
/// at least 13 bytes and may not overlap this library's static version storage.
/// A nonnull buffer with `length < 13` is not dereferenced.
#[allow(non_snake_case)]
#[unsafe(no_mangle)]
pub unsafe extern "C" fn nvmlSystemGetNVMLVersion(buffer: *mut c_char, length: u32) -> c_int {
    if buffer.is_null() {
        return NVML_ERROR_INVALID_ARGUMENT;
    }
    if length < NVML_VERSION.len() as u32 {
        return NVML_ERROR_INSUFFICIENT_SIZE;
    }
    // SAFETY: the caller guarantees the writable extent and no overlap above.
    unsafe {
        std::ptr::copy_nonoverlapping(
            NVML_VERSION.as_ptr(),
            buffer.cast::<u8>(),
            NVML_VERSION.len(),
        );
    }
    NVML_SUCCESS
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::ffi::CStr;

    #[test]
    fn known_and_out_of_range_error_strings() {
        for (code, expected) in [
            (0, "Success"),
            (2, "Invalid Argument"),
            (30, "Reset type is not supported for given device"),
            (31, "Unknown Error"),
            (-1, "Unknown Error"),
            (999, "Unknown Error"),
            (i32::MIN, "Unknown Error"),
        ] {
            let bytes = unsafe { CStr::from_ptr(nvmlErrorString(code)) };
            assert_eq!(bytes.to_str().unwrap(), expected);
        }
        assert_eq!(nvmlErrorString(-1), nvmlErrorString(999));
    }

    #[test]
    fn null_is_rejected_before_length() {
        for length in [0, 12, 13, u32::MAX] {
            assert_eq!(
                unsafe { nvmlSystemGetNVMLVersion(std::ptr::null_mut(), length) },
                2
            );
        }
    }

    #[test]
    fn small_buffer_is_untouched_and_success_writes_only_thirteen_bytes() {
        for length in 0..=12 {
            let mut bytes = [0xa5u8; 32];
            assert_eq!(
                unsafe { nvmlSystemGetNVMLVersion(bytes.as_mut_ptr().cast(), length) },
                7
            );
            assert_eq!(bytes, [0xa5; 32]);
        }
        for length in [13, 14, 32, u32::MAX] {
            let mut bytes = [0xa5u8; 32];
            assert_eq!(
                unsafe { nvmlSystemGetNVMLVersion(bytes.as_mut_ptr().cast(), length) },
                0
            );
            assert_eq!(&bytes[..13], NVML_VERSION);
            assert_eq!(&bytes[13..], &[0xa5; 19]);
        }
    }
}
