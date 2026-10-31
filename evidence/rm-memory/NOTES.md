# NVML memory, BAR1 and thermal reconstruction evidence

Target: `/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.595.99.02`, SHA256
`770e9de75c14b07cce9718b214700b10e6d6866f7383101d6fe530352543b1de`.
The four `rea-*.json` records retain REA Evidence IDs and public-entry disassembly.
Additional focused GNU objdump ranges are from that same hash. The dispatch
targets were resolved by reading valid mappings in an owned initialized process;
no private function address was called. The live pointer values are observations
of that one process and are not reusable addresses.

## Memory info v2: recovered physical-GPU path

Public v2 wrapper -> private validation `0x3e5a0` -> device method `0x116f30`
-> global memory method `0x117810` -> RM control helper `0x9c780`.
Initialization is checked before pointer arguments. Null handle/output returns2.
The required caller version is **exactly `0x02000028`**; all eight tested other
version values return **13 (`Function Not Found`)**, not25 (`Argument version
mismatch`). This unusual result is present in static code and live probes.

The final method issues `NV2080_CTRL_CMD_FB_GET_INFO_V2` (`0x20801303`) with
1028-byte parameters: a 4-byte count followed by 128 `{u32 index,u32 data}`
entries. It requests count3 with indices in this exact order:

| Entry | Index | Public name | Unit |
|---|---:|---|---|
| 0 | `0x16` | HEAP_FREE | KiB |
| 1 | `0x08` | TOTAL_RAM_SIZE | KiB |
| 2 | `0x09` | HEAP_SIZE | KiB |

With returned values `F,T,H`, its output is:

```
offset  0: u32 version (caller value, unchanged)
offset  4: 4 padding bytes (unchanged)
offset  8: u64 total    = T << 10
offset 16: u64 reserved = (T << 10) - (H << 10)
offset 24: u64 free     = F << 10
offset 32: u64 used     = (H << 10) - (F << 10)
```

The subtractions are native unsigned64 arithmetic. The ordinary observed kernel
values satisfy their expected ordering. Do not invent a saturation behavior.
If total is zero, the method writes total0 and returns3 before writing the other
three fields. RM failure mappings are reconstructed for all103 table entries
in `memory-status-map.json`; statuses greater than102 map to999. This finite
table is static evidence, not a claim that every kernel failure was induced.

## Legacy memory info: reserved memory changes the semantics

Private adapter `0x3e800` builds a temporary v2 structure with version0x02000028.
On v2 success only, it writes exactly24 caller bytes:

```
u64 total = v2.total
u64 free  = v2.free
u64 used  = v2.reserved + v2.used
```

Consequently legacy used includes reserved memory. Returning v2.used directly
would be a real compatibility error. Failed underlying v2 calls do not copy the
temporary into the legacy caller output.

## BAR1 memory: normal physical route recovered, alternate routes incomplete

Public wrapper -> `0x87f40` -> device method `0x117dd0` -> normal global method
`0x1176f0`. It issues the same1028-byte `0x20801303` command with count2 and
indices `[0x5 BAR1_SIZE,0x1d BAR1_AVAIL_SIZE]`. Returned KiB values become
`total=data0<<10`, `free=data1<<10`, `used=total-free`; exactly24 bytes are
written. A total of zero causes the outer method to return3 after those writes.
RM status0x40 receives a special Not Supported(3) mapping on this normal path.

The device method also contains MIG/protected-memory and alternate interface
branches, including a control query using indices0x34 and0x33. Those branches
were not exercised by this GTX1650Ti and are not declared reconstructed.

**Initialized BAR1 with a null handle crashes the original library.** The live
matrix initially discovered this, then reproduced it in a separate owned child
(`isolated_null_bar1.returncode=-11`). Before initialization, its public wrapper
still returns1 for null arguments. A valid handle plus null output returns2.
The probe isolates this invalid-handle case so it cannot abort normal captures.

## Temperature: route and payload identified, full policy unresolved

Public wrapper -> validation `0x433b0` -> thermal device method `0xb6c50`
-> common thermal helper `0xb3070`. Sensor enum0 is accepted; nonzero tested
sensor values return2, leaving the output unchanged. Null arguments return2
after initialization. Successful output writes exactly4 bytes, an integer
temperature in degrees on the tested GPU.

The common helper issues `NV2080_CTRL_CMD_THERMAL_SYSTEM_EXECUTE_V2`
(`0x20800513`) with1432-byte parameters. Observed static construction sets
client API version1, revision0, instructionSize44, executeFlags3 and listSize1.
A reading uses opcode0x1500 (`GET_STATUS_SENSOR_READING`) and a previously
discovered sensor index. Discovery uses other thermal instructions beginning
with opcode0x100 (`GET_INFO_TARGETS_AVAILABLE`); sensor index must not be guessed.

The common helper checks instruction `executed` and `result` as well as the
outer RM status. The higher wrapper has interface fallback paths, cached sensor
discovery, transient-error handling and up to five10ms retries for nonpositive
readings; a reading above250 is treated specially after writing it. Those full
policies and alternate hardware paths remain partially analyzed. The saved
disassembly is evidence for continuing the work, not complete thermal parity.

`thermal-capture-summary.json` additionally decodes the parent investigation's
actual ioctl capture: opcode0x100 returned available-target value1, opcode0x101
queried target index0 and returned type1 (GPU), and opcode0x1500 queried index0
and returned48. Each completed one instruction with result0 and executed1.
The source log's hash and selected ordinals bind those observations. This
corroborates the normal discovery/reading sequence without assuming every GPU
uses target/sensor index0.

## Live ABI matrix and source corroboration

`original-abi.json` records35 successful/error-path observations plus the
isolated BAR1 crash. Buffers started with0xA5 sentinels; exact changed offsets,
version/padding preservation and untouched failure outputs are recorded.
Telemetry readings can change between sequential calls and must not be compared
as immutable identity values. Example observed memory total was4GiB and BAR1
total256MiB. Those values are samples, never constants for a reconstruction.

Public command/layout names were corroborated against NVIDIA's exact
`595.99.02` source tag, fetched separately to
`work/nvidia-public-rm-595.99.02/src/common/sdk/nvidia/inc/ctrl/ctrl2080/`.
`ctrl2080fb.h` and `ctrl2080thermal.h` define the layouts and indices above.
The shared `sources.json` identifies tag provenance and source hashes. No
kernel/GSP firmware was inspected or rewritten for this scope.

Unverified: MIG, protected-memory modes, vGPU/remote interfaces, unsupported
devices, permission/GPU-loss/in-use/error injection, concurrent teardown,
hotplug, temperature sensor variants and complete original initialization.
These evidence files do not establish full-driver parity.

## Implemented physical memory path

`src/nvml_memory.rs` now implements the three memory exports with the direct-RM
methods supplied by the session backend. It preserves the exact version/error,
padding, legacy reserved-memory and zero-total write semantics described above.
BAR1 null handles are rejected safely with2 as an explicit out-of-contract
divergence from the original crash. No thermal export is supplied by this module.

`differential.json` passed45 cases on the actual GPU:30 exact initialization,
argument/version/error/output-extent cases and15 sequentially bracketed live
memory samples, with0 mismatches and0 inconclusive samples. All samples also
satisfied their exact accounting invariants. Sequential readings cannot prove
simultaneity; the validator reports persistent out-of-bracket samples as
inconclusive and exits2 rather than declaring false equivalence or mismatch.
Four Rust unit tests cover C layouts, all103 decoded error mappings and
out-of-range fallback, reserved inclusion, buffer tails/version padding, and
statically recovered zero-total partial writes. Clippy and the release build
passed. This is physical-memory API progress, not complete NVML/driver parity.
