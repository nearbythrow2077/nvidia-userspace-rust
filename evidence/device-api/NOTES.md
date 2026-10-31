# NVML lifecycle and physical device ABI

The original library is `/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02`,
SHA-256 `770e9de75c14b07cce9718b214700b10e6d6866f7383101d6fe530352543b1de`.
REA's per-symbol JSON records retain its evidence identifiers, tool arguments,
original digest and disassembly. Their scope is the installed x86-64 release.

The facade reconstructs the observed C behavior; the direct kernel backend is
an independent implementation, documented separately in `../device-backend/`.
The current differential proof is `../../validation/kernel-backed-final/`.
Earlier captures preserve exploratory observations and their particular build.

## Lifecycle

Queries check initialization before checking output pointers or lengths.
Initialization succeeds on the real host, increments a reference count on
repeated calls, and shutdown drops one reference. The final shutdown invalidates
queries; extra shutdown calls return UNINITIALIZED (1).

All eight tested initial flag values are accepted, including unknown bits.
NO_ATTACH (`0x2`) leaves an initialized empty inventory: both count APIs return
zero, index lookups return INVALID_ARGUMENT (2), UUID/PCI lookups return
NOT_FOUND (6). Ordinary nested initialization does not replace that inventory.
`init-flags-lookups.json` records isolated original sessions. The integrated
lifecycle validator compares counts and handle writes before/after shutdowns.

Legacy `nvmlInit` normally eagerly enumerates and attaches accessible devices
after its v2 initialization. This backend supports its healthy physical-device
API results, without reproducing Resource Manager attachment. Error recovery,
instrumentation and alternate configuration paths are not equivalent by proof.

## Identity and output extents

Successful name/UUID/VBIOS/driver-version queries write only the string and NUL.
An insufficient buffer returns 7 without changes. Null output and null device
arguments return 2 after the initialization guard. PCI query versions write
32/36/68-byte ABI prefixes; actual strings leave their remaining array bytes
untouched. The device minor, PCI encodings and metadata match the independent
card-information ioctl and correlated kernel proc/sysfs records.

The legacy index lookup updates the caller's output while searching accessible
devices, so an out-of-range index leaves the last accessible device's handle and
returns 2. The v2 lookup leaves the caller's output unchanged on that failure.
Bare UUIDs and the exact `GPU-` prefix work. Hexadecimal UUID case is significant
in this build; changing its lowercase bytes does not find the recorded device.

## PCI parser

`pci-parser.asm`, `pci-lookup.asm`, `pci-formats.asm` and the hashed command record
identify the private parser at ELF virtual address `0x3a210` and lookup at
`0x3a4a0`. The parser calls libc's `__isoc99_sscanf`, in order:

1. `%x:%x:%x.%x%c`, accepting exactly four conversions.
2. `%x:%x:%x%c`, accepting exactly three, with function zero.
3. `%x:%x.%x%c`, accepting exactly three, with domain zero.

The final `%c` rejects trailing bytes, including trailing whitespace, because it
increases the conversion count. Leading whitespace, signed hex and `0x` prefixes
follow the platform libc. Lookup requires function zero and narrows bus/device
to 16 bits. Syntactically invalid input returns 2, a valid absent address returns
6, and failure leaves the output handle unchanged. Rust uses the same fixed
libc scanner formats, preserving its integer conversion behavior on this host.
The differential matrix includes overflow, signed, whitespace and malformed
inputs as well as actual domain-present and domain-omitted addresses.

## Coverage limits

Opaque handle addresses are normalized between implementations. Null handles
and valid same-library handles are tested. Arbitrary non-null invalid handles
can crash the original library (`invalid-handle-probes.json`); Rust deliberately
returns 2 without dereferencing tokens. Handles cannot cross libraries.

The recorded host has one GTX 1650 Ti and no MIG configuration. Multi-GPU
ordering, excluded devices, empty physical hosts, hotplug, fork recovery,
concurrent lifecycle equivalence and Resource Manager recovery remain unproved.
Telemetry and GPU settings are outside these implementations.
