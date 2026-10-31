# NVENC userspace reconstruction

Target: `/usr/lib/x86_64-linux-gnu/libnvidia-encode.so.595.99.02`.

SHA-256: `2dcf63dce0a05ca17eadfc7feb1800036bbcdbd3f34dec2ed73680d38089bbb9`.

GNU build ID: `abb466dbd64805a87fd1f8a4c440773f53b20c91`.

This work covers the userspace NVENC library. No firmware or kernel module is
part of this component. No encode session, CUDA initialization, device access,
or hardware encoding was requested by the probes.

## Reconstructed in Rust

`src/nvenc.rs` provides the original public C ABI name
`NvEncodeAPIGetMaxSupportedVersion(uint32_t*) -> int32_t`. The analyzed release
returns status 6 for null. For a valid writable pointer it stores exactly four
bytes containing `0xD0` (API 13.0) and returns 0. The Rust implementation accepts
unaligned writable output addresses, matching the analyzed x86-64 stores.
It does not try to validate arbitrary non-null pointer accessibility.

The public original at ELF VA `0x38eb0` optionally invokes NvTool instrumentation
and delegates to its core at `0x255a0`. That core calls the pure version decoder
at `0x1c7b0` with `0x7002000d`, giving `0xD0`. The optional instrumentation and
its internal singleton/initialization effects are outside this reconstruction.
`max-version-core.asm` and the REA public disassembly retain these observations.

The pure 89-byte decoder is also reconstructed as Rust
`decode_api_version(u32) -> DecodedApiVersion`, with the project-specific C ABI
`nvrsNvencDecodeApiVersion(u32, uint32_t*) -> uint32_t` for differential testing.
This extra C ABI is not an NVIDIA public symbol. For input `v`:

* `minor = (v >> 24) & 15` and `tag = (v >> 28) & 7`.
* Tags 0 and 6 produce `0xfffffff0 | minor` and write 0 to the optional accepted
  output.
* Tags 1 through 5 produce `(tag << 4) | minor` and write 1.
* Tag 7 produces `((v << 4) & 0xffff0) | minor` and writes 1.
* Bit 31 is ignored by the tag mask. Null accepted-output pointers are allowed.

The decoder's accepted flag means the encoding family was recognized. It does
not establish that the requested API version, structure layout, device, or
encode configuration is supported. The machine bytes are retained in
`version-decoder.asm` and the whole-file REA disassembly.

## Characterized, not implemented

`NvEncodeAPICreateInstance`, ELF VA `0x245a0`, is 638 bytes. It returns 6 for null.
For a non-null function-list buffer, it calls the decoder on its first u32.
Rejected tag 0/6 encodings return status 15 without changing the caller buffer.
Accepted encodings populate 43 function-pointer slots, ending at byte offset
`0x158`; the minimum writable extent implied by those stores is `0x160` bytes.
The version decoder's result is also stored in an internal global at `0x472f0`.

The original was probed with 4096-byte sentinel buffers for representative
accepted encodings. All accepted cases returned 0 and changed 344 caller bytes
corresponding to 43 pointer slots. No returned function pointer was invoked.
These observations do not establish correct encoding behavior behind that table.
Rust deliberately does not export this entry point because the hardware/session
backend has not been reconstructed. `create-instance.asm` preserves the stores.

`api-name-inventory.json` records 45 statically recovered instrumentation names
from the relative relocations for the table at VA `0x47120`. This includes an
`Unknown` placeholder and 44 API labels. Names alone are not evidence that those
functions are exported directly or fully reconstructed.

## Validation

Run the independent validator against the project's built shared library:

```sh
python3 validation/verify_nvenc.py \
  --library target/release/libnvidia_userspace_re.so \
  --out evidence/nvenc/differential.json
```

The script refuses a changed original SHA-256 before calling its internal helper.
It additionally compares the mapped helper instructions with their file bytes.
The original and reconstructed implementations are compared for:

* Null version output plus 1,980 version queries over writable offsets 1–15,
  different initial values, and sentinels around the four-byte store.
* 17,664 packed version values spanning every tag/minor combination, low-bit
  boundaries, bit 31 variants, and seeded random u32 values. Each input is tested
  with both null and deliberately unaligned accepted-output pointers.
* Original-only CreateInstance characterization: null and 12 rejected-version
  buffers, verifying status codes and absence of caller-buffer writes.

`differential-standalone.json` passed against a standalone Rust build of this
module. Its rebuilt hash identifies that artifact, not the final combined crate.
Two Rust unit tests also passed for the standalone module. A combined-library
run, when produced by the parent task, is a separate artifact and report.

## Evidence and primary references

* REA 6.8.0 was invoked from the workspace-local npm installation.
* `rea-elf-notes.json`: Evidence
  `ev_9db00fa221d24b717ecd62c81d061bfb43741df0d308e870028e5c3f96ae699c`.
* `rea-exports.json`: Evidence
  `ev_2c154053180a089c43a715bcaab87031ee8e7364b8cdd95a6febd21bad190fb5`.
* `rea-max-version-disassembly.json`: Evidence
  `ev_fa66129fd011a89c034a44acda3f0541b5d3a9f58104ec81bbc56d628de35ea5`.
* `rea-all-disassembly.json`: complete GNU objdump disassembly retained by REA,
  with producer identity, command, target digest, limits, and static observations.
  Its companion summary records the Evidence ID.
* [NVIDIA's public SDK header](https://github.com/NVIDIA/video-sdk-samples/blob/master/Samples/NvCodec/NvEncoder/nvEncodeAPI.h)
  establishes the pointer-return ABI and status enumeration names. This older
  SDK header is used for ABI interpretation, not as evidence for this release's
  version constant.
* [NVIDIA SDK sample](https://github.com/NVIDIA/video-sdk-samples/blob/master/Samples/NvCodec/NvEncoder/NvEncoder.cpp)
  compares returned versions as `(major << 4) | minor`.

This is a stateless subset, not a replacement NVENC implementation. Hardware
capability discovery, sessions, memory sharing, buffers, synchronization,
configuration, codec processing, and bitstream production remain unrecovered.
