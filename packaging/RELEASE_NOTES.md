Historical **v0.1.0** release notes. The later development tree has additional RM/memory work; these notes describe only the published v0.1.0 assets.

Experimental Debian package of the Rust NVIDIA userspace reconstruction, based on driver **595.99.02**.

- **31 NVIDIA C entry points:** read-only NVML lifecycle, enumeration, device identity, index/UUID/PCI lookup, process-name queries, and the existing CUDA/NVML error and version helpers, NVENC/optical-flow version helpers and TLS scalar helpers.
- Independent Rust backend connects directly to the existing NVIDIA kernel driver. No proprietary NVIDIA userspace binary is bundled or loaded by the reconstructed library.
- Includes the private shared library, C header, `nvrs-query`, `nvrs-devices`, examples, manuals, licenses and source/build hashes.
- Intended for Linux Mint/Ubuntu/Debian **amd64** with **glibc >= 2.34** and `libgcc-s1`. GPU queries require NVIDIA kernel driver **595.99.02** and device/proc/sysfs access. Live validation used a GTX 1650 Ti.

The library is installed under `/usr/lib/x86_64-linux-gnu/nvidia-userspace-re/` with its own name. This is a partial experimental API implementation. Graphics rendering, CUDA execution, encoding and runtime telemetry remain unimplemented; multi-GPU, MIG, hotplug and fork recovery are unverified.

Download from this private repository using an authenticated GitHub CLI:

```sh
gh release download v0.1.0 --repo nearbythrow2077/nvidia-userspace-rust \
  --pattern 'nvidia-userspace-re_0.1.0-1_amd64.deb' --pattern SHA256SUMS
sha256sum --check --ignore-missing SHA256SUMS
sudo apt install ./nvidia-userspace-re_0.1.0-1_amd64.deb
nvrs-query
nvrs-devices
```

The checksum file detects accidental asset corruption; it is not a cryptographic signature. The supplied `package-validation.json` describes checks on the extracted package and hardware-backed API comparisons. The package was tested without installing it on the host.

Rebuild from the tagged clean checkout with `python3 packaging/build_deb.py`. See the README for tools and verification commands.
