# Userspace parity investigation ledger

Full one-to-one parity is **unproved**. No library in this ledger is classified as a complete replacement.

The pinned installed-library inventory contains 64 libraries, 17,091 exported function entries and 112 data/TLS/other entries. The manifest identifies 31 scoped amd64 reconstructions. These counts include aliases and are not a completion percentage.

| Subsystem | ABI | Function entries | Data/TLS/other | Scoped reconstructions | Unimplemented entries |
|---|---|---:|---:|---:|---:|
| cuda_compiler_debugger | amd64 | 851 | 39 | 3 | 887 |
| cuda_compiler_debugger | i386 | 765 | 26 | 0 | 791 |
| nvml | amd64 | 413 | 0 | 23 | 390 |
| nvml | i386 | 413 | 0 | 0 | 413 |
| opencl | amd64 | 4 | 0 | 0 | 4 |
| opencl | i386 | 4 | 0 | 0 | 4 |
| platform_support | amd64 | 59 | 0 | 0 | 59 |
| platform_support | i386 | 1 | 0 | 0 | 1 |
| ray_tracing_ngx | amd64 | 43 | 0 | 0 | 43 |
| rendering_display_vulkan | amd64 | 8534 | 17 | 0 | 8551 |
| rendering_display_vulkan | i386 | 5827 | 14 | 0 | 5841 |
| tls | amd64 | 19 | 7 | 3 | 23 |
| tls | i386 | 19 | 7 | 0 | 26 |
| video_capture_optical_flow | amd64 | 70 | 1 | 2 | 69 |
| video_capture_optical_flow | i386 | 69 | 1 | 0 | 70 |

## Investigation checklist

| Question | Current evidence and confidence | Status / required evidence |
|---|---|---|
| Which installed exports are missing? | Digest-bound static inventory and manifest; exact within that selection. See parity.json and its input hashes. | Answered for recorded exported entries; hidden/dynamic APIs remain unresolved. |
| Are the existing scalar and identity paths equivalent? | REA records and differential tests in evidence/nvml, device-api, device-backend, process-name-live, cuda, nvenc, opticalflow, tls and validation/kernel-backed-final. | Partial: tested ordinary paths only; original instrumentation, teardown and alternate state paths remain unproved. |
| Does initialization reproduce Resource Manager behavior? | Current src/linux_backend.rs explicitly uses only version/card-info ioctls and kernel metadata; src/nvml_device.rs provides scoped lifecycle behavior. | Unresolved: trace original allocation/control/free calls, match state and cleanup, flags, failures, permissions and fork behavior. |
| Are live telemetry and device controls implemented? | The manifest contains identity/lifecycle queries, no runtime telemetry or setters. | Unresolved: recover each API and its real kernel protocol, validate changing values and error behavior. |
| Does CUDA execute work? | Existing CUDA coverage is error dictionaries and driver-interface version only. | Unresolved: context, memory, module loading/JIT, launches, synchronization, streams/events, errors, UVM and tool/debug interfaces. |
| Do graphics/display workloads run? | No rendering/display exports are reconstructed in the current manifest. | Unresolved: GLX/EGL/GLES/Vulkan, dispatch tables, window-system/DRM integration, shader compilation, presentation and actual workloads. |
| Do media workloads run? | Existing NVENC and optical flow coverage is version/scalar helpers; no sessions. | Unresolved: encoder/decoder/capture/optical-flow session and buffer lifecycles, outputs, synchronization and failures. |
| Is the exported data/TLS ABI reproduced? | Inventory includes object/TLS exports, including seven TLS data exports per libnvidia-tls ABI. | Unresolved: data layout, TLS models, relocations, dispatch, symbol versions and loader compatibility. |
| Is i386 supported? | Inventoried but no i386 implementation is admitted by this ledger. | Unresolved: separate calling convention, layouts, ELF32 build and real 32-bit workloads. |
| Is cross-hardware/runtime compatibility proved? | Hardware-backed tests record one GTX1650Ti on 595.99.02. | Unresolved: other devices, multi-GPU, MIG, hotplug, excluded/GPU-less states, concurrency, recovery and application compatibility. |

## Evidence boundaries

The JSON retains every unimplemented export index and name by ELF kind. Indices reference `libraries[i].exports[j]` in the input inventory; its SHA256 fixes their meaning. Same-address groups retain each original index, including aliases and repeated names. An implemented name in one library does not mark another library or architecture implemented.

The installed export inventory does not capture symbol-version definitions, dynamic function tables, hidden symbols or complete data/TLS layouts. Their absence here is an unknown, not evidence that they do not exist. Graphics/SPIR-V/compiler support categories are library-name routing aids; they do not establish a recovered feature dependency graph.

Package membership is the selection rule, not a proprietary-license classification. Some driver-distributed bridge libraries may have public source. No claim that every export counted here is proprietary is made.

Regenerate from committed input files into a new directory:

```sh
python3 tools/parity_report.py --outdir /tmp/nvrs-parity-new
```
