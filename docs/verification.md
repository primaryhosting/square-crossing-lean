# Build verification

Local build on December 29, 2026. Source revision [36cae17](https://github.com/primaryhosting/square-crossing-lean/commit/36cae1744b0250f99c355492804d9d4f4a951aab).

Lean (version 4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release).

The default `lake build` completed with exit code 0. Lean reported the following dependencies for each bridge theorem.

```text
'CrossingBridge.crossing_eq_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'CrossingBridge.crossing_not_in_edge_closure' depends on axioms: [propext, Classical.choice, Quot.sound]
'CrossingBridge.crossing_edge_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'CrossingBridge.binary_crossing_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'CrossingBridge.two_copy_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
Build completed successfully (18256 jobs).
```

The compiler issued module-format compatibility warnings when reading the legacy imports. Both upstream source files were kept byte-for-byte intact.

| Vendored source | Git blob |
| --- | --- |
| `Solution.lean` | `b750b9ef96b321fd59e6aee0d944226461041fcd` |
| `GaussianModel/Foundations/PlanarCrossing/Defs.lean` | `a47fd2c35189496e7cca073688e66c3c499b854c` |
