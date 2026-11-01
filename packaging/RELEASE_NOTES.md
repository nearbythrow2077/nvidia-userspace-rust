Published **v0.2.0** release notes. Temperature support in the 0.3.0 development tree is not included in these assets.

Experimental Rust reconstruction of selected NVIDIA 595.99.02 userspace APIs, built from commit `6b26470d876c84a3639264915e34875148c4f74f`.

This release adds real kernel Resource Manager client/device/subdevice ownership and live NVML framebuffer/BAR1 memory queries. Shutdown releases the owned RM objects. The independent Rust library does not load or bundle proprietary NVIDIA userspace libraries.

There are 34 NVIDIA C entry points within documented scope. Full driver parity remains unachieved: rendering, CUDA execution, encoding, most telemetry, i386 and several lifecycle/device configurations remain unimplemented or unverified.

The amd64 Debian package installs a separately named library under `/usr/lib/x86_64-linux-gnu/nvidia-userspace-re/`, a header and `nvrs-query`/`nvrs-devices`. It leaves system NVIDIA drivers in place. Requires glibc >=2.34, libgcc-s1 and the existing NVIDIA 595.99.02 kernel driver for GPU queries. Live validation used a GTX 1650 Ti.

Extracted-package ownership/layout/dependency/hash checks, Lintian, exported-symbol checks, C header compilation, relocated demos and all ten API regression components passed against the packaged library, including 45 memory comparisons. The package was not installed on the host. All five downloaded release assets matched the local validated files before publication.

[Private v0.2.0 release](https://github.com/nearbythrow2077/nvidia-userspace-rust/releases/tag/v0.2.0). Assets include the Debian package, SHA256SUMS, build-info.json, package-validation.json and api-validation.tar.xz. SHA256SUMS verifies integrity; it is not a signature.
