# Direct Linux driver backend

This file describes the historical identity-only backend. The0.2.0 development
transport now opens the control fd read/write and allocates a real RM root;
memory queries allocate device/subdevice objects. See `../rm-backend/NOTES.md`
and `../../validation/rm-backed-final/` for current evidence. The retained early
probe records below do not establish full current lifecycle parity.

This backend is a new, read-only implementation against NVIDIA's public Linux
UAPI. It does not load or forward to libnvidia-ml, CUDA, the OpenGL libraries, or
another proprietary NVIDIA userspace library. Its kernel control connection is
held by `DriverSession` until the facade releases the session.

Public declarations came from the installed MIT-licensed NVIDIA595.99.02 source:

- `common/inc/nv-ioctl.h`: `nv_pci_info_t`, `nv_ioctl_card_info_t`,
  `nv_ioctl_rm_api_version_t`, strict/query commands and recognized reply.
- `common/inc/nv-ioctl-numbers.h`: magic `F`, CARD_INFO200 and version210.
- `common/inc/nvlimits.h`: `NV_MAX_DEVICES32`.
- `nvidia/nv.c:2363`: `nvidia_read_card_info` clears the array and returns current
  nonexcluded cards; it rejects an array smaller than the device inventory.
- `nvidia/nv.c:2622`: CARD_INFO is control-device-only and uses the array count
  derived from the request size.
- `nvidia/nv.c:2698`: version-check request delegates to the kernel version check.
- `nvidia/nv-procfs.c:125`: model, UUID, VBIOS, PCI bus and device minor formatting.

The struct layouts and Linux request numbers were independently compiled with
those C headers (`layout.c`, `c-layout.json`), not guessed from observed results.
The Rust layout test checks field offsets, sizes, alignment and ioctl numbers.

The direct Python probe and the actual Rust backend both succeeded in the host
GPU namespace. O_RDONLY `/dev/nvidiactl` worked. Query and strict version requests
returned recognized1 and version595.99.02; CARD_INFO returned the GTX1650Ti.
PCI bus and minor were matched to the exact GPU proc entry, and PCI vendor/device
were matched again to sysfs before using its subsystem IDs. The Rust facade's
VBIOS output is uppercase, matching the observed original NVML result, while proc
spelling is lower case.

The public consumer clears `pci_info.function` but does not explicitly assign it,
so the returned value is zero. The tested physical GPU is function zero. A proc
entry for another PCI function is not silently associated; it fails correlation.

`connect(flags)` accepts unknown flag bits. Initialized original probes showed
that NO_ATTACH (`0x2`) makes counts zero and device lookups fail, including when
combined with other bits. The backend preserves that empty-inventory behavior
after checking the control connection. See `../device-api/init-flags-lookups.json`
and the current integrated lifecycle comparison. The backend never attaches GPUs.
A physically empty kernel inventory and NO_GPUS policy remain unverified.
Device ordering is by kernel device minor; matching original multi-GPU ordering
is unproved. Thirty-two slots match this pinned public driver's maximum.

Absent driver nodes map to NVML9, permission failures to4, incompatible API
version to18 and unexpected ioctl/identity failures to999. The restricted
sandbox hides `/dev/nvidiactl`, producing9. That isolation is distinct from the
live host kernel, where the same compiled Rust code returned a real device.

No runtime metrics, GPU engine operations, RM object allocation, or complete NVML
initialization semantics are claimed. See `validation-summary.json` for checked
facts and remaining coverage limits. The preserved MIT notice accompanies the
public layout compatibility declarations.

The standalone `smoke.rs`, `live-rust-smoke.json` and `validation-summary.json`
are historical backend probes, before the facade's lifecycle comparison exposed
NO_ATTACH behavior. In particular, that smoke source requested `0xffffffff`
while the early backend ignored flags; its reported card is not the current
expected result for that flag value. The current implementation and artifact
hashes are bound by `../../validation/kernel-backed-final/build-checks.json` and
the passing live/lifecycle reports there. The direct Python kernel probe does
not implement NVML flags and remains independent of that facade change.
