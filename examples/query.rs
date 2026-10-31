use nvidia_userspace_re::{cuda, nvenc, nvml, opticalflow};
use std::ffi::CStr;

fn main() {
    let mut version = [0i8; 64];
    let mut name = std::ptr::null();
    let mut driver_version = 0;
    let mut nvenc_version = 0;
    let mut opticalflow_version = 0;
    // SAFETY: each output has the size, alignment, and lifetime required by its API.
    unsafe {
        assert_eq!(nvml::nvmlSystemGetNVMLVersion(version.as_mut_ptr(), 64), 0);
        assert_eq!(cuda::cuGetErrorName(1, &mut name), 0);
        assert_eq!(cuda::cuDriverGetVersion(&mut driver_version), 0);
        assert_eq!(
            nvenc::NvEncodeAPIGetMaxSupportedVersion(&mut nvenc_version),
            0
        );
        assert_eq!(
            opticalflow::NvOFGetMaxSupportedApiVersion(&mut opticalflow_version),
            0
        );
        println!(
            "NVML version: {}",
            CStr::from_ptr(version.as_ptr()).to_string_lossy()
        );
        println!("CUDA error 1: {}", CStr::from_ptr(name).to_string_lossy());
    }
    println!("CUDA driver interface: {driver_version}");
    println!("NVENC packed API: {nvenc_version:#x}");
    println!("Optical flow packed API: {opticalflow_version:#x}");
}
