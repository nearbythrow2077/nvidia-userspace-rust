//! Exact stateless 22-byte helper at ELF virtual address 0x5280.
//! Source: libnvidia-opticalflow.so.595.99.02, REA disassembly retained in evidence.

/// Recovered packed API version. The observed constant is 0x50.
pub const MAX_SUPPORTED_API_VERSION: u32 = 0x50;

/// Query the maximum supported NVIDIA optical flow API version.
///
/// # Safety
/// `version` must be null, or writable for exactly one `u32`.
/// Unaligned output addresses match the analyzed x86-64 store.
/// A nonnull pointer receives 0x50 and returns success (0). Null returns 4.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn NvOFGetMaxSupportedApiVersion(version: *mut u32) -> i32 {
    if version.is_null() {
        return 4;
    }
    // SAFETY: the caller provides the writable, aligned output per the C API.
    unsafe {
        version.write_unaligned(MAX_SUPPORTED_API_VERSION);
    }
    0
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn null_and_exact_word_write() {
        assert_eq!(
            unsafe { NvOFGetMaxSupportedApiVersion(std::ptr::null_mut()) },
            4
        );
        let mut words = [0xdeadbeefu32; 3];
        assert_eq!(unsafe { NvOFGetMaxSupportedApiVersion(&mut words[1]) }, 0);
        assert_eq!(words, [0xdeadbeef, 0x50, 0xdeadbeef]);
    }
}
