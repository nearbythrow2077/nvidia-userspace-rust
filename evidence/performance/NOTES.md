# Performance-state reconstruction, 595.99.02

Implemented APIs: `nvmlDeviceGetPerformanceState` and legacy
`nvmlDeviceGetPowerState`. Both query the performance state P0..P15 or UNKNOWN
(32); neither reports watts. Production Rust obtains each value from the
kernel and never forwards to proprietary userspace.

## Evidence and normal path

The REA entry records retain their Evidence IDs, pinned original SHA256 and
public wrapper disassembly. Both wrappers call validator `0x93c20`; it checks
the handle/output after the public initialization guard, then dispatches through
context +0x170, table +0x48. `dispatch.json` records a valid initialized owned
process resolving that method to ELF VA `0x1108a0`. No private address was called.

The ordinary method sends RM control `0x20802068` with a zero-initialized
four-byte payload. Its 103-entry status jump table at `0x1cf124` matches the
existing memory RM-status translation. Success calls `0x33830`, which compares
against exact masks in the 16-entry table at `0x2245a0`. Only `1 << n` for n=0..15
maps to Pn; zero, multi-bit masks and higher bits yield UNKNOWN (32), with success
status. `pstate-tables.json` records the table values and jump targets. Only four
caller bytes are written, and ordinary errors preserve the caller buffer.

## Recovered shared RM retries

Synthetic raw status 3 initially timed out in the original-only probe. That
revealed a previously missing layer beneath the per-API status table:

- `0x13d7e0` retries raw status 3 using libc `time(NULL)` and `nanosleep`.
  Elapsed whole seconds <=3 use 100 ms sleeps; 4..59 use 1 s; 60..86399
  use 10 s. After elapsed >86399, the helper returns raw status 101.
  The original uses wall time, not monotonic time, and ignores interrupted
  inner sleeps. Its control block and payload persist across these retries.
- `0x9c780` allows three outer attempts for returned raw status 3 or 102,
  with 100 ms between attempts. Its sleep helper `0x192f10` resumes an
  interrupted sleep using the remaining duration. New outer attempts reset
  the control header while retaining the same payload storage.
- These ordinary-control policies now run in `src/rm_retry.rs`, shared by
  memory, temperature and performance controls. A continuously busy driver
  can therefore block a query for approximately 24 hours, as in the original;
  clock adjustments affect that wall-time boundary. This is a recovered
  behavior, not a recommended application timeout.

The original lower RM function was resolved through valid owned-process pointers
to `0x9c500`, which jumps to `0x13e7c0`; its ordinary ioctl route calls
`0x13d7e0`. Focused retry and sleep disassembly is retained. Syscall errno
translation, interrupted ioctls and special control dispatch remain outside the
proven scope; the existing Rust transport still applies its scoped errno policy.

## Validation

`validation/verify_nvml_performance.py` compares 16 exact guard/output cases,
20 live samples and 530 synthetic cases for the two APIs. Synthetic coverage
includes all single-bit masks, all pairs of valid P-state bits, zero/all-ones,
all nonzero raw statuses through 103, an out-of-range status, and transient busy
or retry responses followed by success. It compares full caller buffers,
return statuses, request counts, payload reuse and total requested delay.

Only an owned test child loads `validation/pstate_reply_fixture.c`. Synthetic
read-query responses never reach the kernel. Its virtual `time`/`nanosleep`
allow the original and Rust 24-hour retry policy to execute without a real wait.
This validates userspace control flow, not real device failure/recovery or
scheduler timing. Live tests change no GPU settings and submit no GPU workloads.
Current integrated evidence is `validation/performance-backed/`.

## Boundaries and continuation

The original wrapper has a conditional platform-specific P0 adjustment after
`0x93b60`; this and alternate capability-dependent methods are unimplemented.
The current scope is the observed physical GTX1650Ti ordinary Linux route.
MIG, multi-GPU, fork, hotplug and concurrent recovery remain unverified.

The discovery probe also captured utilization and clock queries. These exports
are **not implemented**. Ordinary clock reads use control `0x20809004` with
1544-byte parameters after domain discovery/mapping. Utilization performs
additional capability/domain queries before `0x2080a097`. Saved wrapper/method
analysis and traces are starting evidence, not sufficient reconstruction or
parity claims. The next investigation is the clock-domain discovery cache and
its frequency scaling, followed by utilization sampling.
