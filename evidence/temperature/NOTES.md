# Physical GPU temperature, NVIDIA 595.99.02

This reconstruction implements the ordinary physical-GPU path observed on the
GTX 1650 Ti. It does not establish complete thermal or driver parity.
`evidence-index.json` binds the original binary, existing REA entry-point record,
focused static evidence and implemented source hashes. The shared public RM
UAPI provenance and license notice remain in `../rm-backend/`.

## Recovered behavior

- Export `nvmlDeviceGetTemperature` at `0x434f0` checks initialization before
  dispatch. The validator at `0x433b0` rejects null handles/output and nonzero
  sensor enums. It gives the device method a private local output and copies
  only on success. All caller-visible error cases leave the four-byte output
  and surrounding bytes untouched.
- Device method `0xb6c50` takes the ordinary discovery route through `0xb52d0`.
  Discovery sends opcode `0x100` for target count, then `0x101` for each target's
  type. Types 1, 2, 8, 16, 32, 64, 128 map to internal sensor enums 0 through 6.
  Type 4 and other unknown types return 2. Every target is validated before
  selecting the first GPU target (type 1). Empty inventory/no GPU returns 3.
  Success and discovery errors are cached per device until session teardown.
- Transport helper `0xb3070` sends control `0x20800513` with 1432 bytes: six
  header words `[1,0,44,3,0,1]` and room for 32 eleven-word instructions. The
  instruction's status and executed words precede its opcode and operands.
  The outer RM status table at `0x1b33a0` agrees with the previously recovered
  memory mapping. A successful outer control additionally requires a nonzero
  instruction executed word. Instruction status 86 becomes NVML 3, other
  nonzero statuses become 999. This is distinct from outer RM status mapping.
- Opcode `0x1500` reads the discovered GPU target. Signed-positive values
  through 250 succeed. Larger positive values return 999 without modifying
  caller output. Nonpositive readings and errors other than 15 trigger 10 ms
  delay and retry, at most five reads; the fifth failed read also delays before
  returning 999. Error 15 exits immediately without retry.

## Evidence and validation

The existing `../rm-memory/temperature-*.asm` records contain these paths;
`jump-tables.json` records relative jump-table destinations. The earlier real
ioctl capture `../rm-memory/thermal-capture-summary.json` observed discovery
and a 48 C reading. `synthetic-results.json` preserves the original-only
discovery work, including timing observations; it is historical evidence.

`validation/verify_nvml_temperature.py` now compares real original/Rust queries:
62 exact guard/error/output cases and 10 sequentially bracketed live samples.
`validation/verify_thermal_policy.py` compares 16 synthetic-response scenarios,
two calls each in separate owned child processes, including non-GPU-first
discovery, absent/unknown targets, cached discovery errors, signed-negative or
zero values, the 250/251 boundary, retry then success, raw error 15 versus 86,
and instruction-level failures. It compares complete caller buffers and exact
thermal opcode/index/retry traces. Durations are recorded, not equated.

The fixture replaces only selected thermal replies in those test children.
It never submits synthetic thermal responses to the kernel or changes GPU
settings. Other ioctls are forwarded unchanged. Production Rust always reads
the kernel; the fixture is never linked or packaged into the library.

## Boundaries

Alternate capability-dependent thermal backend branches in `0xb6c50` remain
unreconstructed. Multi-GPU, MIG, hotplug, fork, concurrent loss/recovery and
other hardware remain unverified. Simulated replies exercise userspace policy;
they do not prove handling of actual kernel/device failures. Sequential live
bracketing cannot prove simultaneous or all-state equivalence.

The original fixed discovery cache occupies seven entries before its state
fields. Rust returns 999 for counts above seven instead of reproducing an
unchecked overwrite; that malformed-reply behavior is an explicit divergence.
Unknown opaque handles are rejected safely, as in the existing facade.
