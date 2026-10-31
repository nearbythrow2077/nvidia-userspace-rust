# Benchmark tool validation

These are short functional checks, **not performance baselines or claims**.
Both runs used the final identical native timing harness, CPU0 affinity,
five samples per case, a 5 ms sample target and 5 ms minimum warmup target.
Individual operations can exceed the requested sample/warmup duration.

`system-smoke.json` loaded the installed proprietary NVML595.99.02.
`rust-smoke.json` explicitly loaded the extracted v0.1.0 Debian package's
stripped Rust library; no package was installed. Both ran against the actual
GTX1650Ti kernel driver. The exact paths, hashes, CPU/environment observations,
raw batch samples and matched query outputs are retained in the JSON files.

`comparison-smoke.json` confirms all fifteen case outputs, settings, hardware
and harness hashes were comparable. The fourteen API cases and warm-library
init/shutdown pair differ substantially in backend work performed; ratios do
not represent rendering/compute throughput or complete-driver equivalence.

Six GPU-independent tests in `../test_benchmark_comparison.py` cover comparison
math and its direction, identical-library warnings, incompatible configuration,
hardware and harness refusals, mismatched/missing query results, invalid samples
and protocol/sample-count validation. Existing-result protection and the clear
missing-installed-Rust error were also exercised. Real user baseline runs
should use the default 21 samples and 50 ms target or longer, with comparable
host activity and power policy.
