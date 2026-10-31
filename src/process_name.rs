//! Recovered initialized-body logic of NVML's process-name query, release595.99.02.
//!
//! The parent NVML wrapper owns initialization/lifecycle validation. This module
//! intentionally performs no initialization check and never calls NVIDIA code.
//! It reproduces the original `fopen`/`fread` behavior through system libc.
//! This means raw NUL-separated argv bytes can remain after the first C string.
use std::ffi::{c_char, c_int, c_void};

pub const SUCCESS: i32 = 0;
pub const INVALID_ARGUMENT: i32 = 2;
pub const NOT_FOUND: i32 = 6;
pub const NO_DATA: i32 = 21;
pub const UNKNOWN: i32 = 999;

unsafe extern "C" {
    fn fopen(path: *const c_char, mode: *const c_char) -> *mut c_void;
    fn fread(data: *mut c_void, size: usize, count: usize, stream: *mut c_void) -> usize;
    fn ferror(stream: *mut c_void) -> c_int;
    fn fclose(stream: *mut c_void) -> c_int;
    fn __errno_location() -> *mut c_int;
}

/// The original uses snprintf("/proc/%u/cmdline", pid) into128bytes. This emits
/// the same unsigned decimal path into a bounded stack array, including NUL.
fn process_path(pid: u32) -> [u8; 32] {
    let mut path = [0u8; 32];
    path[..6].copy_from_slice(b"/proc/");
    let mut digits = [0u8; 10];
    let mut index = digits.len();
    let mut remaining = pid;
    loop {
        index -= 1;
        digits[index] = b'0' + (remaining % 10) as u8;
        remaining /= 10;
        if remaining == 0 {
            break;
        }
    }
    let n = digits.len() - index;
    path[6..6 + n].copy_from_slice(&digits[index..]);
    path[6 + n..14 + n].copy_from_slice(b"/cmdline");
    path
}

/// Complete the original file-reader's successful-read branches.
/// `read_count` bytes have already been written by fread into `buffer`.
fn finish_read(buffer: &mut [u8], read_count: usize) -> i32 {
    if read_count == 0 {
        return NO_DATA;
    }
    if read_count == buffer.len() {
        // Truncation is success, never INSUFFICIENT_SIZE. Do not append beyond
        // the caller's region or erase raw argv bytes before this final byte.
        buffer[read_count - 1] = 0;
    } else {
        buffer[read_count] = 0;
        if buffer[read_count - 1] == b'\n' {
            buffer[read_count - 1] = 0;
        }
    }
    SUCCESS
}

/// Query `/proc/<pid>/cmdline` with the byte behavior observed in the original.
///
/// Preconditions relating to NVML initialization are checked by the parent
/// wrapper, before this body is called. Null output or zero length returns2.
/// ENOENT returns6; other fopen errors and fread errors return999. An empty read
/// returns21 and leaves the buffer unchanged. Short reads append one NUL, while
/// full reads overwrite the final byte with NUL and still return success.
///
/// # Safety
/// For non-null `name` and positive `length`, `name` must provide `length`
/// writable bytes, with no concurrent access to those bytes. A read error can
/// leave partially read bytes in the output, matching fread. The buffer is not
/// assumed to be a Rust string and may contain interior NULs or non-UTF-8 bytes.
pub unsafe fn get_process_name(pid: u32, name: *mut c_char, length: u32) -> i32 {
    if name.is_null() || length == 0 {
        return INVALID_ARGUMENT;
    }
    let path = process_path(pid);
    // SAFETY: path/mode are valid immutable NUL-terminated stack/static bytes.
    let stream = unsafe { fopen(path.as_ptr().cast(), c"r".as_ptr()) };
    if stream.is_null() {
        // SAFETY: on this Linux/glibc target errno is a valid per-thread int.
        return if unsafe { *__errno_location() } == 2 {
            NOT_FOUND
        } else {
            UNKNOWN
        };
    }
    // SAFETY: caller supplies length writable bytes; stream is a live FILE.
    let count = unsafe { fread(name.cast(), 1, length as usize, stream) };
    // SAFETY: stream remains open until fclose. Close failure is ignored, as in
    // the original. Do not append a NUL if fread recorded an error.
    let failed = unsafe { ferror(stream) } != 0;
    unsafe { fclose(stream) };
    if failed {
        return UNKNOWN;
    }
    // SAFETY: same caller extent as fread; count cannot exceed its requested n.
    let buffer = unsafe { std::slice::from_raw_parts_mut(name.cast::<u8>(), length as usize) };
    finish_read(buffer, count)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn unsigned_pid_path_boundaries() {
        for (pid, expected) in [
            (0, "/proc/0/cmdline"),
            (1, "/proc/1/cmdline"),
            (u32::MAX, "/proc/4294967295/cmdline"),
        ] {
            let p = process_path(pid);
            let n = p.iter().position(|b| *b == 0).unwrap();
            assert_eq!(&p[..n], expected.as_bytes());
        }
    }

    #[test]
    fn preserves_argv_nuls_and_extra_terminator() {
        let mut b = *b"prog\0arg\0XXXXXXXX";
        assert_eq!(finish_read(&mut b, 9), SUCCESS);
        assert_eq!(&b[..11], b"prog\0arg\0\0X");
    }

    #[test]
    fn full_read_is_success_with_last_byte_overwritten() {
        let mut one = *b"x";
        assert_eq!(finish_read(&mut one, 1), SUCCESS);
        assert_eq!(one, [0]);
        let mut b = *b"abcd";
        assert_eq!(finish_read(&mut b, 4), SUCCESS);
        assert_eq!(&b, b"abc\0");
    }

    #[test]
    fn short_read_trims_only_final_newline() {
        let mut b = *b"a\nb\nXXXX";
        assert_eq!(finish_read(&mut b, 4), SUCCESS);
        assert_eq!(&b, b"a\nb\0\0XXX");
        let mut b = *b"a\nb\n";
        assert_eq!(finish_read(&mut b, 4), SUCCESS);
        assert_eq!(&b, b"a\nb\0");
    }

    #[test]
    fn empty_and_invalid_inputs_do_not_write() {
        let mut b = [0xa5u8; 8];
        assert_eq!(finish_read(&mut b, 0), NO_DATA);
        assert!(b.iter().all(|x| *x == 0xa5));
        // SAFETY: null/zero-length paths return before dereferencing.
        assert_eq!(
            unsafe { get_process_name(0, std::ptr::null_mut(), 16) },
            INVALID_ARGUMENT
        );
        assert_eq!(
            unsafe { get_process_name(0, b.as_mut_ptr().cast(), 0) },
            INVALID_ARGUMENT
        );
        assert!(b.iter().all(|x| *x == 0xa5));
    }

    #[test]
    fn actual_missing_pid_leaves_buffer_intact() {
        let mut b = [0xa5u8; 32];
        assert_eq!(
            unsafe { get_process_name(u32::MAX, b.as_mut_ptr().cast(), b.len() as u32) },
            NOT_FOUND
        );
        assert!(b.iter().all(|x| *x == 0xa5));
    }
}
