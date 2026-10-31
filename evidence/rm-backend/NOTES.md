# Resource Manager reconstruction

This is a scoped independent RM transport for the pinned Linux595.99.02 driver.
It does **not** establish one-to-one parity with NVIDIA's complete userspace stack.
`public-sources.json` pins the public driver tag, Git blob IDs, SHA256 values and
source URLs; `public-declarations.json` retains the selected interface declarations.
These are the kernel-facing contracts used by userspace, not a kernel rewrite.
The original proprietary implementation is identified by its digest in captures.

The original owned-process trace establishes NVOS64 RM_ALLOC (ioctl43,48bytes),
NVOS54 RM_CONTROL (42,32bytes) and NVOS00 RM_FREE (41,16bytes). The root class0
allocation returns a client object; class0x80 creates the device and class0x2080
creates its subdevice. Legacy allocation parameter sizes are zero in the header;
the class supplies the actual layout. The trace captures documented56/4-byte
class payloads in that case and explicitly labels declared and captured sizes.

`layout.c` compiles the exact extracted public declarations with the installed
NVIDIA `nvtypes.h`; the framebuffer info alias comes from `ctrlxxxx.h`, and its
128-entry list size is defined by `ctrl2080fb.h`. `c-layout.json` independently
confirms the Rust sizes and key field offsets. Rust adds explicit reserved
padding fields so no uninitialized padding is passed to the kernel.

`direct-kernel-prototype.json` proves a standalone Python implementation can
allocate owned RM objects, resolve the real kernel GPU ID, register its GPU fd,
and read framebuffer/BAR1 values without loading NVIDIA userspace code. Rust
uses the same recovered operations. The RM client is created during NVML init;
device/subdevice objects are retained lazily per device until final shutdown.
Control0x205 maps GPU IDs to RM device/subdevice instances rather than assuming
that an NVML index or kernel minor is the RM instance.

The final captures are bounded observations in newly launched owned processes.
The shim forwards ioctls unchanged and uses self process_vm_readv for bounded
argument copies. Only per-child LD_PRELOAD is used. `original-*` includes the
normal temperature discovery/reading calls; `rust-*` explicitly excludes that
unimplemented API. `cleanup-validation.json` verifies the Rust run allocated
three objects and freed them in reverse order, with every observed free status0.
The original and Rust control sequences differ: successful queries and owned
cleanup are proven on this host, full internal trace equivalence is not.

The memory route0x20801303 uses the1028-byte framebuffer-info list. Its indexed
values, units, status mapping and ABI writes are documented in `../rm-memory/`.
Actual scalar counters agree with the original in sequentially bracketed tests;
that is not proof of equality at every instant or under every workload.

Remaining gaps include the full original initial-control sequence, eager/legacy
attachment policy, GPU-less/excluded/MIG configurations, UVM/protected memory,
fork/concurrent loss and recovery, injected allocation/control/free failures,
and context-specific error translation outside the recovered memory method.
The memory-method status table is reused by the new transport; other RM failure
contexts have not all been shown to use that same translation. Destructor errors
cannot yet be surfaced through the existing shutdown facade. Static identity
queries still use kernel metadata instead of reproducing all original RM paths.
