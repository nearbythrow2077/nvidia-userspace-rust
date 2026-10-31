# NVIDIA userspace reconstruction in Rust

This project contains a runnable reconstruction of selected host-side NVIDIA driver routines from the installed **595.99.02** release. REA supplied static binary evidence; direct calls to the original libraries supplied the behavioral oracle. The Rust library has its own name, `libnvidia_userspace_re.so`.

The current implementation covers ten native exports: error dictionaries, version queries, and selected small helpers. Rendering, GPU compute, video encoding, device management, driver initialization, and the original instrumentation paths are still unimplemented. Installing this library under the NVIDIA library names would not provide a working replacement driver.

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
```

To link the C example against a fresh Cargo build:

```sh
cc -std=c11 -Wall -Wextra -Werror examples/query.c -I include \
  -L target/release -lnvidia_userspace_re \
  -Wl,-rpath,"$PWD/target/release" -o target/query
./target/query
```

The C header is `include/nvidia_userspace_re.h`. The library works without loading NVIDIA's libraries: it contains the recovered Rust implementation and static dictionaries. Validation loads the original libraries separately to compare results.

## Reconstructed public entry points

| Component | Entry point | Recovered behavior |
|---|---|---|
| NVML | `nvmlErrorString` | All 31 recognized error codes, permanent strings, shared unknown fallback |
| NVML | `nvmlSystemGetNVMLVersion` | `13.595.99.02`, null and size errors, exact output extent |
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

Or use `--library target/release/libnvidia_userspace_re.so` after rebuilding. Python 3 and the four original amd64 libraries at their recorded paths are required. The NVENC internal-helper test checks the exact original file SHA-256 and mapped instruction bytes before calling a private address. No test invokes an encoder or CUDA compute session.

The final integrated reports in `validation/final/` record **16,822 NVML cases**, **159,484 CUDA comparisons**, **1,981 NVENC version cases plus 35,328 internal-decoder calls**, **1,001 optical-flow cases**, and **2,555 TLS version cases plus flag-state tests**, all passing. Thirteen Rust unit tests, Clippy, and the linked C/Rust examples also pass. The 13 additional NVENC instance-creation probes characterize original rejection paths; instance creation is not implemented in Rust.

`evidence/` retains REA JSON records with Evidence IDs, GNU disassembly, build IDs, file hashes, recovered tables, observations, and exclusions. `validation/` contains rerunnable validators and result files. Static disassembly corroborates the tested paths; testing finite inputs is not a proof of equivalence for every process state.

The installed userspace survey is in `evidence/inventory/installed-userspace.json`: **14 installed packages, 64 shared libraries (39 amd64 and 25 i386), 1,328,842,280 stored bytes**. These expose 9,993 amd64 and 7,098 i386 function-symbol entries, including aliases. Inventory coverage is much larger than implementation coverage. The i386 libraries were inventoried only.

Regenerate this static inventory into a new file with Python's installed `pyelftools`:

```sh
python3 tools/inventory_userspace.py --out /tmp/nvidia-userspace-new.json
```

## Current boundary and continuation

A separate, read-only `nvmlInit_v2` probe in this session returned **9 (`Driver Not Loaded`)**. The original `nvmlSystemGetProcessName` requires initialized backend state, so its backend behavior remains unresolved and no substitute was invented. See `evidence/nvml/process-name-init-probe.json`.

The next larger step is a single working subsystem: for example, NVML initialization and device enumeration with an available driver backend, then its read-only telemetry queries. Graphics rendering, CUDA context creation and launch, and encoder sessions each need their own state/ABI reconstruction and hardware-backed tests.

REA 6.8.0 was acquired from the official `rea-agents` npm package and used locally through its CLI. GNU objdump supports these x86-64 inputs. The host had Node 22.23.3; REA ran successfully, but its declared minimum is 22.23.4. No Ghidra/Hopper decompilation was performed, and no automatic recovery of original source is claimed.

Primary API references: [NVIDIA CUDA error handling](https://docs.nvidia.com/cuda/cuda-driver-api/cuda_driver_api/group__CUDA__ERROR.html), [NVIDIA NVML system queries](https://docs.nvidia.com/deploy/nvml-api/latest/api/group__nvmlSystemQueries.html), and [REA](https://github.com/morluto/rea). Build-specific behavior comes from the locally recorded binaries and differential tests.
