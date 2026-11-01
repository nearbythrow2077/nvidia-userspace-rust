//! Ordinary physical-GPU performance state path, pinned to 595.99.02.
//! The legacy power-state query uses the same original validator and RM method.
//! Alternate capability paths and the original platform-specific P0 adjustment
//! remain outside this scope; see evidence/performance/NOTES.md.
#![allow(non_snake_case)]
use crate::nvml_device::{NvmlDevice, resolve, with_initialized};

/// Original table at ELF VA 0x2245a0 matches exact masks, not a bit scan of
/// arbitrary values. Zero, multi-bit masks and bits above P15 return UNKNOWN.
pub(crate) fn decode_pstate(mask: u32) -> u32 {
    if mask.is_power_of_two() && mask <= (1 << 15) {
        mask.trailing_zeros()
    } else {
        32
    }
}

unsafe fn query(handle: NvmlDevice, output: *mut u32) -> i32 {
    with_initialized(|session| {
        let Ok((_, device)) = resolve(session, handle) else {
            return 2;
        };
        if output.is_null() {
            return 2;
        }
        match session.performance_state(device) {
            Ok(state) => {
                // SAFETY: caller supplies four writable bytes. Only success
                // changes output on the recovered ordinary physical-GPU path.
                unsafe { output.write_unaligned(state) };
                0
            }
            Err(status) => status,
        }
    })
}

/// Read the current performance state P0..P15, or UNKNOWN (32).
///
/// # Safety
/// `output` must be null or writable for four bytes; handle belongs to this
/// library. Unknown handles are rejected without dereferencing them.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn nvmlDeviceGetPerformanceState(
    handle: NvmlDevice,
    output: *mut u32,
) -> i32 {
    // SAFETY: forwards the caller's contract.
    unsafe { query(handle, output) }
}

/// Legacy query for the same performance-state value.
///
/// # Safety
/// Same caller contract as `nvmlDeviceGetPerformanceState`.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn nvmlDeviceGetPowerState(handle: NvmlDevice, output: *mut u32) -> i32 {
    // SAFETY: forwards the caller's contract.
    unsafe { query(handle, output) }
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn exact_masks_and_unknown_values() {
        for bit in 0..32 {
            assert_eq!(decode_pstate(1 << bit), if bit < 16 { bit } else { 32 });
        }
        assert_eq!(decode_pstate(0), 32);
        assert_eq!(decode_pstate(u32::MAX), 32);
        for low in 0..16 {
            for high in low + 1..16 {
                assert_eq!(decode_pstate((1 << low) | (1 << high)), 32);
            }
        }
    }
}
