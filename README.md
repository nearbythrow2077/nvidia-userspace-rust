# NVIDIA userspace reconstruction in Rust

This project contains a runnable reconstruction of selected host-side NVIDIA driver routines from the installed **595.99.02** release. REA supplied static binary evidence; direct calls to the original libraries supplied the behavioral oracle. The Rust library has its own name, `libnvidia_userspace_re.so`.

The current implementation covers **31 native exports**, including a working read-only NVML subsystem: initialization, shutdown, physical device enumeration, identity queries, device lookup, and process-name queries. Its independent Rust backend talks to the installed kernel driver without loading NVIDIA's userspace libraries. Rendering, GPU compute, video encoding, telemetry, and full device management remain unimplemented. Installing this library under the NVIDIA library names would not provide a working replacement driver.

## Build and run

The Rust crate has no external dependencies. Rust 2024 edition is required; verification used rustc 1.98.1 on Linux x86-64.

```sh
cargo build --release --locked --offline
cargo run --example query --locked --offline
cargo test --locked --offline
cargo clippy --all-targets --locked --offline -- -D warnings
```

The supplied x86-64 binary and C demo can also run directly:

```sh
./bin/query
./bin/devices
```

To link the C example against a fresh Cargo build:

```sh
cc -std=c11 -Wall -Wextra -Werror examples/query.c -I include \
  -L target/release -lnvidia_userspace_re \
  -Wl,-rpath,"$PWD/target/release" -o target/query
./target/query
```

The C header is `include/nvidia_userspace_re.h`. `examples/devices.c` links the same way as `examples/query.c`. The device demo needs access to `/dev/nvidiactl`, `/proc/driver/nvidia`, and PCI sysfs on the pinned **595.99.02** driver. The backend checks the driver version before using its UAPI. On the tested host it prints:

```text
GPUs: 1
GPU 0: NVIDIA GeForce GTX 1650 Ti
  UUID: GPU-b75db427-27a3-be68-c44e-fdb9b343a7db
  PCI: 00000000:01:00.0
  VBIOS: 90.17.4C.00.1D
```

The library contains the recovered Rust implementation and static dictionaries. Only the differential validators load the original NVIDIA libraries to compare results. Device initialization opens the kernel control node read-only, queries and checks its version, and enumerates cards using the public card-information ioctl. Name, UUID, VBIOS and subsystem metadata are correlated with kernel proc/sysfs records. No Resource Manager allocation or GPU workload is involved. The public UAPI declarations retain their [MIT notice](evidence/device-backend/NVIDIA-UAPI-NOTICE.txt).

## Debian package and GitHub release

The experimental amd64 package installs the library under
`/usr/lib/x86_64-linux-gnu/nvidia-userspace-re/`, the C header under
`/usr/include/nvidia-userspace-re/`, and two commands: `nvrs-query` and
`nvrs-devices`. Its runtime dependencies are generated from the actual ELF
symbols; this release needs `libc6 (>= 2.34)` and `libgcc-s1 (>= 4.2)`.
GPU queries additionally need the existing 595.99.02 kernel driver.

The [v0.1.0 release](https://github.com/nearbythrow2077/nvidia-userspace-rust/releases/tag/v0.1.0)
is in the same private repository. Download and install with an authenticated
GitHub CLI:

```sh
gh release download v0.1.0 --repo nearbythrow2077/nvidia-userspace-rust \
  --pattern 'nvidia-userspace-re_0.1.0-1_amd64.deb' --pattern SHA256SUMS
sha256sum --check --ignore-missing SHA256SUMS
sudo apt install ./nvidia-userspace-re_0.1.0-1_amd64.deb
nvrs-query
nvrs-devices
```

Build from a clean source checkout without root or network access:

```sh
python3 packaging/build_deb.py
python3 packaging/verify_deb.py \
  --package dist/nvidia-userspace-re_0.1.0-1_amd64.deb \
  --outdir /tmp/nvrs-deb-check-new --with-live --with-regressions
```

Build tools: Rust/Cargo, Python 3.11+, a C compiler, GNU binutils, `dpkg-dev`
and `dpkg`. Verification also uses `lintian`; hardware-backed API comparisons
need the recorded original NVIDIA libraries and actual device access.
The builder uses the Git commit timestamp as `SOURCE_DATE_EPOCH`, normalizes
archive ownership, permissions, timestamps and gzip headers, strips binaries,
and writes `SHA256SUMS` and `build-info.json`. Verification extracts into a new
directory, checks all file hashes, paths, dependencies, ownership and C exports,
compiles against the extracted header, and runs the relocated demos. It does
not install the package or change the host package database. Release assets
include the validation report. `--allow-dirty` is available for local packaging
development; published builds use clean committed source.

## Before/after benchmark

`tools/benchmark_userspace.py` measures **NVML API latency** using a compiled
C timing loop. Python does not sit inside the timed calls. It saves raw samples,
median, median absolute deviation, and p95 of batch means for fourteen API calls
and a complete initialization/shutdown cycle. These are warm-library timings;
the first initialization is recorded separately as a single observation.

Before installing the Rust package, save your NVIDIA baseline from this checkout:

```sh
python3 tools/benchmark_userspace.py run --backend system \
  --label before --output ~/nvidia-before.json
```

After installing the `.deb`, explicitly select its Rust library and compare:

```sh
python3 tools/benchmark_userspace.py run --backend rust \
  --label after --output ~/nvidia-after.json
python3 tools/benchmark_userspace.py compare \
  ~/nvidia-before.json ~/nvidia-after.json --output ~/nvidia-comparison.json
```

Installing the `.deb` leaves system NVIDIA libraries in place. `--backend system`
loads `libnvidia-ml.so.1`; `--backend rust` loads only the installed private Rust
library and fails clearly if it has not been installed. Use `--library PATH` to
benchmark an explicit local build or an extracted package without installation.
Each report prints and hashes the actual loaded file. The comparison warns if
both runs measured identical library bytes.

The first run needs a C compiler (`cc`); the helper is cached under `target/benchmark/`.
Default settings use 21 samples per case, target 50 ms per sample, and pin the
benchmark child to the first CPU permitted by its affinity. Both runs should
use the same CPU; `--cpu N` selects one explicitly. Keep power mode and background
activity similar. Saved host metadata includes affinity, CPU model, governor,
observed frequency/load, kernel and AC-power state. The tool changes only its
own child CPU affinity and creates one owned process with a stable command line
for the process-name case. It does not change GPU clocks, power settings or drivers.

Queries must succeed during timing, lookup handles are checked by UUID, and
the comparison withholds ratios for mismatched outputs, hardware, native harness
or benchmark settings. Negative latency change means faster. JSON results
preserve raw samples and cannot be overwritten accidentally. Use the default
settings for your baseline; the shorter validation runs in
`validation/benchmark-tool/` check that the tool works and are not performance claims.

This measures the common supported API surface. The Rust backend implements
less of the full driver stack and caches static identity, so lower call latency
does not establish full-driver equivalence or a GPU throughput improvement.
Rendering, FPS, CUDA kernels, video encoding and telemetry workloads are outside
this benchmark and the current reconstructed driver. Batch p95 is not per-call
tail latency, and no overall score or statistical significance is claimed.

Run the comparison logic tests without GPU access:

```sh
python3 -B validation/test_benchmark_comparison.py
```

## Reconstructed public entry points

| Component | Entry point | Recovered behavior |
|---|---|---|
| NVML | `nvmlErrorString` | All 31 recognized error codes, permanent strings, shared unknown fallback |
| NVML | `nvmlSystemGetNVMLVersion` | `13.595.99.02`, null and size errors, exact output extent |
| NVML | `nvmlInit`, `nvmlInit_v2`, `nvmlInitWithFlags`, `nvmlShutdown` | Driver connection, reference counting, observed initialization flag behavior |
| NVML | `nvmlDeviceGetCount`, `_v2` | Physical device count and initialization/argument guards |
| NVML | `nvmlDeviceGetHandleByIndex`, `_v2`, `nvmlDeviceGetHandleByUUID`, `nvmlDeviceGetHandleByPciBusId`, `_v2` | Opaque handles, index/UUID/PCI matching, legacy failure writes, exact libc hexadecimal parser |
| NVML | `nvmlDeviceGetIndex`, `nvmlDeviceGetMinorNumber` | Current index and kernel device minor |
| NVML | `nvmlDeviceGetName`, `nvmlDeviceGetUUID`, `nvmlDeviceGetVbiosVersion` | Kernel-backed identity and exact buffer behavior |
| NVML | `nvmlDeviceGetPciInfo`, `_v2`, `_v3` | Original 32/36/68-byte layout writes, preserved array tails |
| NVML | `nvmlSystemGetDriverVersion` | Initialized driver version query |
| NVML | `nvmlSystemGetProcessName` | Raw `/proc/<unsigned pid>/cmdline` reads, truncation and error behavior |
| CUDA | `cuGetErrorName` | All 102 entries in this build's error dictionary; unknown clears the output pointer |
| CUDA | `cuGetErrorString` | All 102 descriptions, invalid-code and null-output behavior |
| CUDA | `cuDriverGetVersion` | Observed driver-interface value `13020`, null validation |
| NVENC | `NvEncodeAPIGetMaxSupportedVersion` | Observed packed value `0xd0`, exact 4-byte write, null validation |
| Optical flow | `NvOFGetMaxSupportedApiVersion` | Observed packed value `0x50`, exact 4-byte write, null validation |
| TLS helper | `_nv023tls` | Ten-byte version handshake including NUL, static version fallback |
| TLS helper | `_nv021tls` | Set the independent process-wide flag to one |
| TLS helper | `_nv028tls` | Read the independent process-wide flag |

The recovered internal NVENC packed-version decoder is available as Rust's `nvenc::decode_api_version`. The project-specific C export `nvrsNvencDecodeApiVersion` exists for differential tests; it is not an NVIDIA public API.

The three TLS scalar exports do not supply the original library's TLS dispatch ABI. That ABI includes seven actual ELF `STT_TLS` data exports and thread-pointer-relative relocations. Rust's stable `thread_local!` interface does not recreate those exported ELF objects; no ordinary globals were substituted. Only the separate process-wide flag uses a Rust relaxed atomic; this adds data-race safety without claiming synchronization behavior from the original plain loads/stores.

Version values are build observations. They do not mean the Rust library can run workloads for those API versions. The CUDA and NVENC wrappers contain original instrumentation/interception paths; only their ordinary unhooked paths are reconstructed. CUDA's teardown guard and lifecycle are not reproduced. String addresses differ between the original and reconstructed libraries; contents, lifetime, and observed same-library aliases are tested.

## Validation and evidence

Run all differential checks against the supplied build, writing results to a **new** directory:

```sh
python3 validation/run_all.py --library bin/libnvidia_userspace_re.so \
  --outdir /tmp/nvrs-validation-new
```

Include the hardware-backed device, lifecycle, and process-name checks with:

```sh
python3 validation/run_all.py --library bin/libnvidia_userspace_re.so \
  --with-live --outdir /tmp/nvrs-validation-live-new
```

Run the live checks in a process that can access the actual NVIDIA devices. A sandbox that hides `/dev/nvidiactl` produces `Driver Not Loaded` even when the host driver works. The process-name validator compiles owned child fixtures and compares complete output buffers, including interior NULs, subsequent arguments, non-UTF-8 bytes, truncation, empty zombie cmdlines, and missing PIDs.

Or use `--library target/release/libnvidia_userspace_re.so` after rebuilding. Python 3 and the four original amd64 libraries at their recorded paths are required. The NVENC internal-helper test checks the exact original file SHA-256 and mapped instruction bytes before calling a private address. No test invokes an encoder or CUDA compute session.

The current integrated reports in **`validation/kernel-backed-final/`** record **401 NVML pre-initialization cases, 414 live device cases, 168 lifecycle cases, and 144 process-name cases**, all passing. They also rerun the existing **16,822 stateless NVML cases**, **159,484 CUDA comparisons**, **1,981 NVENC version cases plus 35,328 internal-decoder calls**, **1,001 optical-flow cases**, and **2,555 TLS version cases plus flag-state tests** against this build. Twenty-five Rust unit tests, Clippy, and the linked C/Rust examples pass. The 13 additional NVENC instance-creation probes characterize original rejection paths; instance creation is not implemented in Rust.

`validation/final/` is the earlier ten-export build's record. `validation/kernel-backed/` preserves the intermediate lifecycle failure that identified missing NO_ATTACH behavior; the current build corrects it. Each report records its tested library hash, so historical and current results remain distinguishable.

`evidence/` retains REA JSON records with Evidence IDs, GNU disassembly, build IDs, file hashes, recovered tables, observations, and exclusions. `validation/` contains rerunnable validators and result files. Static disassembly corroborates the tested paths; testing finite inputs is not a proof of equivalence for every process state.

The installed userspace survey is in `evidence/inventory/installed-userspace.json`: **14 installed packages, 64 shared libraries (39 amd64 and 25 i386), 1,328,842,280 stored bytes**. These expose 9,993 amd64 and 7,098 i386 function-symbol entries, including aliases. Inventory coverage is much larger than implementation coverage. The i386 libraries were inventoried only.

Regenerate this static inventory into a new file with Python's installed `pyelftools`:

```sh
python3 tools/inventory_userspace.py --out /tmp/nvidia-userspace-new.json
```

## Current boundary and continuation

The earlier `nvmlInit_v2` result of **9 (`Driver Not Loaded`)** came from sandbox device isolation. Outside that sandbox, both original NVML and the Rust backend initialize successfully against the real GPU. Process-name behavior is now recovered and validated with genuine original initialization.

The backend is an independent implementation of the observed API behavior, rather than a translation of NVIDIA's entire Resource Manager stack. Current live coverage is one physical GTX 1650 Ti on Linux x86-64 with driver 595.99.02. Multi-GPU ordering, physically GPU-less hosts, MIG, excluded GPUs, hotplug, fork recovery, and initialization failures beyond the recorded kernel checks remain unverified. The NO_ATTACH flag (`0x2`) exposes an initialized empty inventory on this host; unknown flag bits are accepted on the tested paths. Initialization reference counts preserve that first session until the last shutdown.

Opaque handles belong to this library and must not be passed to NVIDIA's library, or vice versa. The Rust facade rejects unknown handle tokens instead of dereferencing them; the original library can crash on arbitrary non-null invalid handles. That out-of-contract behavior is intentionally not reproduced. Original instrumentation, environment hooks, and full attachment/teardown semantics remain outside coverage. The proc process-name reader uses libc to preserve observed byte behavior; permission-denied and mid-read errors have static evidence but no dynamic fault injection.

Read-only runtime telemetry is the next substantial NVML area to reconstruct. Graphics rendering, CUDA context creation and launch, and encoder sessions each need their own state/ABI reconstruction and hardware-backed tests.

REA 6.8.0 was acquired from the official `rea-agents` npm package and used locally through its CLI. GNU objdump supports these x86-64 inputs. The host had Node 22.23.3; REA ran successfully, but its declared minimum is 22.23.4. No Ghidra/Hopper decompilation was performed, and no automatic recovery of original source is claimed.

Primary API references: [NVIDIA CUDA error handling](https://docs.nvidia.com/cuda/cuda-driver-api/cuda_driver_api/group__CUDA__ERROR.html), [NVIDIA NVML system queries](https://docs.nvidia.com/deploy/nvml-api/latest/api/group__nvmlSystemQueries.html), and [REA](https://github.com/morluto/rea). Build-specific behavior comes from the locally recorded binaries and differential tests.
