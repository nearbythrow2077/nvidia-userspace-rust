//! Three independent scalar exports recovered from libnvidia-tls.so.595.99.02.
//!
//! This is not the vendor TLS ABI: seven exported ELF TLS data symbols, actual
//! loader-relative TLS offsets, callbacks, and dispatch/lifetime operations are
//! absent. See evidence/tls/NOTES.md. No ordinary globals stand in for TLS data.
use core::ffi::c_char;
use core::sync::atomic::{AtomicU32, Ordering};

pub const DRIVER_VERSION_WITH_NUL: &[u8; 10] = b"595.99.02\0";
static PROCESS_FLAG: AtomicU32 = AtomicU32::new(0);

/// Value of the independent process-wide flag at original ELF VA 0x5094.
/// Relaxed atomics make the Rust representation data-race free; the original
/// uses plain loads/stores and supplies no synchronization guarantee here.
pub fn process_flag() -> u32 {
    PROCESS_FLAG.load(Ordering::Relaxed)
}

/// The recovered setter has no reset argument: it always stores one.
pub fn set_process_flag() {
    PROCESS_FLAG.store(1, Ordering::Relaxed);
}

/// Pure safe form of the byte-string version predicate.
pub fn supplied_version_matches(version: &core::ffi::CStr) -> bool {
    version.to_bytes_with_nul() == DRIVER_VERSION_WITH_NUL
}

/// Original scalar getter at ELF VA 0x2af0. This is a process flag, not TLS data.
#[unsafe(no_mangle)]
pub extern "C" fn _nv028tls() -> u32 {
    process_flag()
}

/// Original scalar setter at ELF VA 0x2b00.
#[unsafe(no_mangle)]
pub extern "C" fn _nv021tls() {
    set_process_flag();
}

/// Original version handshake at ELF VA 0x2b60.
///
/// Returns the static driver-version pointer on null input or the first byte
/// mismatch. Returns null if the ten bytes including the NUL all match.
/// Bytes following that NUL are irrelevant. Pointer identity between original
/// and replacement libraries naturally differs; pointer lifetime and bytes match.
///
/// # Safety
/// A non-null pointer must permit reading up to the first byte that differs
/// from `595.99.02\0`, or all ten bytes if they match. No concurrent mutation of
/// those bytes is permitted. The returned non-null pointer is read-only and has
/// static lifetime.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn _nv023tls(supplied: *const c_char) -> *const c_char {
    let version = DRIVER_VERSION_WITH_NUL.as_ptr().cast::<c_char>();
    if supplied.is_null() {
        return version;
    }
    for (index, &expected) in DRIVER_VERSION_WITH_NUL.iter().enumerate() {
        // SAFETY: caller supplies readable bytes until mismatch or ten bytes.
        let actual = unsafe { supplied.cast::<u8>().add(index).read() };
        if actual != expected {
            return version;
        }
    }
    core::ptr::null()
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn scalar_flag_is_monotonic_zero_to_one() {
        assert_eq!(process_flag(), 0);
        _nv021tls();
        assert_eq!(_nv028tls(), 1);
        _nv021tls();
        assert_eq!(_nv028tls(), 1);
    }
    #[test]
    fn version_bytes_and_first_mismatch() {
        // SAFETY: null doesn't dereference; supplied cases have readable bytes.
        let p = unsafe { _nv023tls(core::ptr::null()) };
        assert!(!p.is_null());
        assert_eq!(
            unsafe { core::ffi::CStr::from_ptr(p) }.to_bytes_with_nul(),
            DRIVER_VERSION_WITH_NUL
        );
        assert!(unsafe { _nv023tls(DRIVER_VERSION_WITH_NUL.as_ptr().cast()) }.is_null());
        for i in 0..10 {
            for replacement in 0u8..=255 {
                if replacement == DRIVER_VERSION_WITH_NUL[i] {
                    continue;
                }
                let mut bytes = *DRIVER_VERSION_WITH_NUL;
                bytes[i] = replacement;
                assert_eq!(unsafe { _nv023tls(bytes.as_ptr().cast()) }, p);
            }
        }
        let input = b"595.99.02\0trailing bytes";
        assert!(unsafe { _nv023tls(input.as_ptr().cast()) }.is_null());
    }
    #[test]
    fn safe_version_predicate() {
        assert!(supplied_version_matches(c"595.99.02"));
        assert!(!supplied_version_matches(c"595.99.03"));
        assert!(!supplied_version_matches(c""));
    }
}
