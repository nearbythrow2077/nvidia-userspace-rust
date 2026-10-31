# Initialized process-name body

REA records `nvmlSystemGetProcessName`'s initialization wrapper. The internal
dispatch, file-reader disassembly and original strace establish that the body
opens `/proc/<unsigned pid>/cmdline` using libc `fopen("r")` and reads into the
caller buffer with `fread`. Rust reconstructs that body using system libc.

This function does not normalize to a basename, `/proc/comm` or the executable
symlink. Bytes after argv0's NUL can contain later arguments. It reads up to the
full requested length. A full read replaces the last byte with NUL and returns
success; a short nonempty read appends NUL and also replaces a final newline.
Zero length or null output returns 2. A zero-byte read returns NO_DATA (21)
without writes. ENOENT returns NOT_FOUND (6); other open and read errors return
UNKNOWN (999). The public wrapper checks initialization first.

`../../validation/kernel-backed-final/process-name.json` compares original and
Rust implementations after both genuinely initialized against the host driver.
Its 144 cases use owned fixtures with custom argv0, a different executable name
and comm, empty argv0, non-UTF-8 arguments, long argv, missing/reaped PIDs and an
exited but unreaped child's empty cmdline. Complete buffers and surrounding
sentinels are compared, including bytes after the first NUL. Earlier
`differential.json` retains a separately observed build's evidence.

Permission-denied opens, mid-read errors and process-exit races were not
dynamically fault-injected. Their branches have static evidence; all possible
runtime and concurrency states are not claimed equivalent.
