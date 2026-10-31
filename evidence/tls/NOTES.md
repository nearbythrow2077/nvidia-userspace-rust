# NVIDIA TLS helper library assessment

Target: `/usr/lib/x86_64-linux-gnu/libnvidia-tls.so.595.99.02`.

SHA-256: `d078f608c3c77471f1bb2dca4aedc567e2dd319e45e07aba40d85ac30aa1d67d`.

Build ID: `36c409d51ac4f818081d38d4273d79cc283a0a78`.

REA 6.8.0 inspected its native exports and complete GNU objdump disassembly.
The complete records are `rea-exports.json` and `rea-disassembly.json`.

## Full ABI boundary

This is a real userspace thread-dispatch helper, rather than a collection of
glibc wrappers. Its dynamic symbol table includes 19 functions and seven
eight-byte exported `STT_TLS` data symbols. Its `PT_TLS` segment has 0 file bytes,
56 memory bytes, and alignment 8. The TLS symbols occupy offsets:

| ELF TLS symbol | Offset |
| --- | ---: |
| `_nv006tls` | 0 |
| `_nv007tls` | 8 |
| `_nv008tls` | 16 |
| `_nv002tls` | 24 |
| `_nv005tls` | 32 |
| `_nv000tls` | 40 |
| `_nv001tls` | 48 |

Relocations at ELF VAs `0x4fc8`, `0x4fd0`, `0x4fd8`, and `0x4fe0` are
`R_X86_64_TPOFF64` references to `_nv005tls`, `_nv008tls`, `_nv007tls`, and
`_nv006tls`, respectively. Code dereferences these offsets through `%fs`.
`_nv027tls` writes three resolved TLS offsets to a caller-provided array, so
the original ABI depends on actual loader-provided offsets, not just values
obtained through an accessor.

An ordinary `std::thread_local!` API can represent thread-local state but does
not promise these externally visible vendor `STT_TLS` symbols and offsets.
The straightforward direct `#[thread_local]` export was checked with installed
stable Rust 1.98.1. It fails with E0658, retained in
`stable-rust-tls-export-probe.txt`. Providing the vendor TLS data ABI would
require a deliberate linker/assembly/C shim or another toolchain strategy,
plus relocation and load-order testing. No fake ordinary-global replacements
for those TLS symbols were created.

## Recovered state structure and behavior

The following is observed from machine instructions; private field names below
describe their use rather than recover original source identifiers.

* A per-thread record pointer is stored in `_nv005tls`. Its records are at least
  20 bytes, with `next` at offset 0, a 32-bit active-call count at 8, flag bits at
  12, and another 32-bit state value at 16. Allocating paths request 24 bytes.
* `_nv018tls` zeros offsets 8 and 16 for a non-null supplied record, prepends it
  to a process list headed at VA `0x5050` through a locked compare-and-exchange
  loop, optionally calls a configured callback, and stores it into `_nv005tls`.
  Null bypasses list insertion but can still invoke the configured callback.
* `_nv013tls` removes the current record from that list under a spin lock,
  frees it when bit 0 of offset 12 says it was internally allocated, clears that
  flag on the replacement record, and registers the replacement.
* `_nv029tls` walks the process record list and writes its u32 input to every
  offset 8. `_nv020tls` walks other threads' records and spins until their active
  counts become zero. Those synchronization/lifetime semantics need multithread
  validation before a safe replacement can be claimed.
* `_nv025tls` copies three 20-entry callback tables into process storage and
  installs selected wrapper pointers into caller structures with a 24-byte
  stride, then sets a dispatch-installed flag at `0x5098`.
* `_nv026tls` replaces two of those callback tables; `_nv024tls` clears the
  dispatch-installed flag. Multiple internal wrapper thunks conditionally route
  calls through the configured tables while tracking active-call counts.

No callback-table, thread-list, spin-wait, destructor, or allocator paths were
executed during this assessment. Their complete ABI prototypes and interaction
with other NVIDIA userspace libraries remain unresolved.

## Reconstructed independent scalar exports

These three functions do not need the external TLS data ABI:

* `_nv023tls` at `0x2b60` returns a pointer to static `"595.99.02\0"` when the
  input pointer is null or its bytes differ. An exact comparison of the first
  ten bytes, including the terminating NUL, returns null. It compares until
  the first differing byte; bytes after the expected NUL are irrelevant.
* `_nv021tls` at `0x2b00` stores 1 into the process flag at `0x5094`.
* `_nv028tls` at `0x2af0` reads that flag.

`src/tls.rs` implements these three exact scalar exports with descriptive safe
Rust helpers. It does not export any of the seven vendor TLS variables. The
process flag uses relaxed `AtomicU32` load/store operations so the Rust state has
no data race. The original uses plain load/store instructions, so the scalar
state transitions are preserved without claiming original concurrent data-race
semantics or additional memory-ordering guarantees.

The pointer contract for `_nv023tls` follows its `repe cmpsb`: readable memory is
required only through the first differing byte, or all ten bytes if they match.
An empty valid C string therefore needs no artificial ten-byte padding. The Rust
loop stops at the same first differing byte. Returned pointers differ between
libraries, but their content, null/non-null meaning, static lifetime, and pointer
stability within each library are preserved.

`scalar-characterization.json` confirms the version-handshake behavior for null,
matching, mismatching, empty, and matching-with-post-NUL-suffix strings. It also
confirms flag transition 0 to 1 and that repeated setting leaves it at 1, in a
short-lived isolated Python process. These checks do not establish the full
thread-dispatch ABI.

`validation/verify_tls.py` loads the original and reconstructed libraries in
separate short-lived child processes. It accepts `--library PATH` and optional
`--out NEW_REPORT.json`, refuses a changed original SHA-256, and compares 2,555
version inputs. These cover all 255 possible differing byte values in each of
the ten compared positions, plus null/equal/empty/mismatch/post-NUL cases. It
checks unchanged input buffers, static-pointer stability, process flag states
0→1→1, and observation of flag value 1 from a new thread. No callback or thread
registration API is invoked. `differential-standalone.json` passed for a standalone
Rust build of this module; final integrated builds have separate hashes and
validation reports. Three standalone Rust unit tests also passed.

The reconstruction stops at the three independent scalar exports. No full TLS
replacement is provided based on accessor functions or placeholder globals.
