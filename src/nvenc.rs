//! Recovered stateless NVENC logic from libnvidia-encode.so.595.99.02.
//!
//! This module implements version negotiation only. It does not provide an
//! encoder, an API function table, sessions, device discovery, or NVENC hardware
//! support. See evidence/nvenc/NOTES.md for addresses, source identity, and tests.

pub const NV_ENC_SUCCESS: i32 = 0;
pub const NV_ENC_ERR_INVALID_PTR: i32 = 6;
pub const NV_ENC_ERR_INVALID_VERSION: i32 = 15;
/// The original 595.99.02 implementation returns NVENC API 13.0: (13 << 4) | 0.
pub const MAX_SUPPORTED_VERSION: u32 = 0xD0;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct DecodedApiVersion {
    /// The value returned in eax by the pure helper at ELF VA 0x1c7b0.
    pub value: u32,
    /// This helper accepts the version *encoding*. This is not proof that an
    /// API version, structure layout, device, or encode configuration is usable.
    pub encoding_accepted: bool,
}

/// Exact integer translation of the 89-byte helper at ELF VA 0x1c7b0.
/// All arithmetic is 32-bit. Bit 31 is ignored by the three-bit tag extraction.
pub const fn decode_api_version(packed: u32) -> DecodedApiVersion {
    let minor = (packed >> 24) & 0xF;
    let tag = (packed >> 28) & 7;
    let (major_bits, encoding_accepted) = match tag {
        0 | 6 => (0xFFFF_FFF0, false),
        1..=5 => (tag << 4, true),
        _ => ((packed << 4) & 0x000F_FFF0, true),
    };
    DecodedApiVersion {
        value: major_bits | minor,
        encoding_accepted,
    }
}

/// NVENC public ABI version query for the analyzed 595.99.02 release.
///
/// # Safety
/// `version` must be null or point to at least four writable bytes, with no
/// concurrent access to those bytes. Unaligned writable addresses are supported
/// to match the analyzed x86-64 implementation. Non-null invalid pointers cannot
/// be detected safely by either implementation.
///
/// Optional original NvTool instrumentation is outside this reconstruction.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn NvEncodeAPIGetMaxSupportedVersion(version: *mut u32) -> i32 {
    if version.is_null() {
        return NV_ENC_ERR_INVALID_PTR;
    }
    // SAFETY: the caller supplies the writable region described above.
    unsafe { version.write_unaligned(MAX_SUPPORTED_VERSION) };
    NV_ENC_SUCCESS
}

/// Project-specific verification ABI for the recovered internal decoder. This
/// symbol is deliberately namespaced: it is not an NVIDIA public entry point.
///
/// # Safety
/// `encoding_accepted` must be null or point to at least four writable bytes,
/// with no concurrent access. Unaligned writable addresses are permitted.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn nvrsNvencDecodeApiVersion(
    packed: u32,
    encoding_accepted: *mut u32,
) -> u32 {
    let decoded = decode_api_version(packed);
    if !encoding_accepted.is_null() {
        // SAFETY: caller contract above; do not impose x86-incompatible alignment.
        unsafe { encoding_accepted.write_unaligned(decoded.encoding_accepted as u32) };
    }
    decoded.value
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn exact_encoding_branches_and_ignored_bits() {
        for minor in 0..16 {
            for tag in 0..8 {
                for low in [0, 1, 13, 0xFFFF, 0x00FF_FFFF] {
                    let packed = (tag << 28) | (minor << 24) | low;
                    let decoded = decode_api_version(packed);
                    assert_eq!(decoded, decode_api_version(packed | 0x8000_0000));
                    assert_eq!(decoded.encoding_accepted, !matches!(tag, 0 | 6));
                    if matches!(tag, 0 | 6) {
                        assert_eq!(decoded.value, 0xFFFF_FFF0 | minor);
                    } else if tag <= 5 {
                        assert_eq!(decoded.value, (tag << 4) | minor);
                    } else {
                        assert_eq!(decoded.value, ((low << 4) & 0xFFFF0) | minor);
                    }
                }
            }
        }
        assert_eq!(decode_api_version(0x7002_000D).value, MAX_SUPPORTED_VERSION);
    }

    #[test]
    fn null_and_exact_four_byte_store() {
        // SAFETY: the null path does not dereference its argument.
        assert_eq!(
            unsafe { NvEncodeAPIGetMaxSupportedVersion(core::ptr::null_mut()) },
            6
        );
        for offset in 1..8 {
            let mut bytes = [0xA5u8; 16];
            // SAFETY: offset 1..8 leaves at least four writable bytes.
            let status =
                unsafe { NvEncodeAPIGetMaxSupportedVersion(bytes.as_mut_ptr().add(offset).cast()) };
            assert_eq!(status, 0);
            assert_eq!(
                &bytes[offset..offset + 4],
                &MAX_SUPPORTED_VERSION.to_ne_bytes()
            );
            assert!(
                bytes[..offset]
                    .iter()
                    .chain(bytes[offset + 4..].iter())
                    .all(|b| *b == 0xA5)
            );
        }
    }
}
