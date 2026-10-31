# CUDA reconstruction evidence

Target: `/usr/lib/x86_64-linux-gnu/libcuda.so.595.99.02`.

SHA-256: `192d4eedb1b39f0568f2b5423d35227d13b32b9025599e1968a9081982da207d`.

The reconstructed functions are `cuGetErrorName`, `cuGetErrorString`, and
`cuDriverGetVersion`. This is a reconstruction of their ordinary, unhooked
CPU-only metadata paths. It is not an implementation of CUDA computation.

## Evidence chain

REA 6.8.0 was used through its documented GNU objdump inspection lane:

```bash
REA_OBJDUMP_COMMAND=/usr/bin/objdump node work/rea-runtime/node_modules/rea-agents/scripts/rea.mjs \
  inspect-with-objdump /usr/lib/x86_64-linux-gnu/libcuda.so.595.99.02 \
  disassemble --symbol cuGetErrorName --format json
```

The complete REA Evidence records include the target digest and raw disassembly:

| File | REA Evidence ID | Export ELF virtual address |
| --- | --- | --- |
| `rea-error-name.json` | `ev_793c89d7af3d7959e3e30616a4cef5bdff4184eedc08730f3c48a638d78246fe` | `0x3128f0` |
| `rea-error-string.json` | `ev_281d26b22a2c42c79a675b1ef90290fd1e519049cfc364b07deb8ab7397de502` | `0x2f98e0` |
| `rea-driver-version.json` | `ev_a111dbefc949fb757f9ad6b60483fc8da4988f5d07866d24acb19fab74e3f154` | `0x312990` |

Each export dispatches through a function pointer. In the loaded original
library, read-only process-memory inspection resolved these pointers relative to
the `dladdr` image base:

| Export | Dispatch-pointer ELF address | Observed implementation ELF address |
| --- | --- | --- |
| `cuGetErrorName` | `0x5741748` | `0x3114b0` |
| `cuGetErrorString` | `0x5741740` | `0x2f9620` |
| `cuDriverGetVersion` | `0x5740bb0` | `0x311770` |

The `*-internal.asm` files contain direct GNU objdump disassembly of these
bounded internal regions. They complement the REA export records; the extra
internal disassembly is not mislabeled as REA output. Addresses printed as
offsets from an unrelated exported symbol are objdump's nearest-symbol labels,
not recovered internal function names.

## Recovered behavior

Both error functions set their inclusive search upper bound to `0x65` (101),
and binary-search a common table at ELF virtual address `0x560d8e0`. The
addressing sequence multiplies the selected index by 3 and then by 8, proving a
24-byte stride. The first word is compared as an unsigned numeric error value.
The successful name path loads the pointer at `record + 8`; the description path
loads `record + 16`. There are 102 sorted unique entries. All were recovered
offline using ELF `PT_LOAD` address translation, then checked against the
original exported APIs. `capture.json` records the original file offset and
string virtual addresses for every entry. Only interface names/messages are
retained, not a copy of the proprietary shared library.

On a known code, each API writes a NUL-terminated constant string pointer and
returns 0. On an unknown code, it writes NULL and returns 1. A NULL output
argument returns 1 without dereferencing it. This behavior was confirmed with
pre-populated output sentinels. Exact pointer *values* and cross-library pointer
identity are not promised; content and process-lifetime storage are preserved.

The local `/usr/include/cuda.h` is older than this driver. Ten table codes are
absent from its declarations: 36, 225, 226, 402, 721, 913, 914, 915, 916, 917.
They were recovered from the installed library rather than guessed from the
header.

`cuDriverGetVersion`'s ordinary path tests the output pointer, writes immediate
`0x32dc` (13020), and returns 0. A NULL pointer returns 1. The directly observed
value identifies CUDA driver interface 13.2, not the textual NVIDIA driver
release. The unhooked direct path does not call `cuInit`, enumerate devices,
create a context or issue a GPU operation.

## Verification and limits

`capture_cuda.py` checks 79,634 distinct numeric codes: the complete range
[-4096, 65535], all local header declarations, both signed-32-bit endpoints, and
10,000 reproducible random signed-32-bit samples (deduplicated). The two error
APIs plus NULL-output cases produce 159,482 original-library comparisons. The
two version cases are separate. No `cuInit` call is made.

`../../validation/verify_cuda.py --library PATH --out REPORT.json` compares the
built Rust cdylib with the pinned original using the same code corpus, output
sentinels, exact returned bytes, NULL outputs and version cases. It records both
binary digests and fails on any difference. The result covers the observed
default process state; it is not GPU validation.

The original export wrappers check a process-global teardown sentinel and can
return 4. The internal functions also contain optional interception/instrumentation
paths and logging. Their stateful lifecycle is not reconstructed, and the Rust
subset does not claim those behaviors. Arbitrary invalid non-null output
pointers violate the caller's C ABI contract and were not passed. Other CUDA
exports remain outside this implemented subset.

REA source: [morluto/rea](https://github.com/morluto/rea),
[GNU objdump analysis documentation](https://github.com/morluto/rea/blob/main/docs/reverse-engineering-tools.md).
These describe the analysis tooling; the installed binary, disassembly and
direct original calls establish the reconstructed behavior.
