# The square crossing in Lean

Place four labels around a square. The crossing has value 1 exactly when each label matches the one opposite it. Write the top pair as the row index and the opposite pair in matching order as the column index. Now the crossing has a 1 exactly where the row equals the column. **It is the identity matrix, for every finite alphabet and every consistent relabeling.**

Can four sites create this crossing by acting separately on copies of a given tensor? For Riemann Lab’s edge-pair source, every positive number of grouped copies leaves the crossing outside the closure of the outputs. Each site may mix all its copies using an arbitrary complex square matrix. For the binary source, Lean gives a distance bound you can put a number on. [Read the five proofs](CrossingBridge.lean).

![Opposite sites a and c, and b and d, match. The binary crossing is a four-by-four identity. The guaranteed operator-norm gap for the binary source grows with the number of copies.](docs/crossing.png)

## Try two copies

For binary labels, the assignment `(0,1,0,1)` contributes **1** in row `01`, column `01`. Change the last label to 0 and the assignment contributes **0** in row `01`, column `00`.

With two copies, each site holds a two-bit word. There are 4 possible words and 16 ordered pairs, so the target is a **16 × 16 identity matrix**. Every allowed output from two copies of the binary source lies at operator-norm distance **at least 9/41** from this target. This is a lower bound. The exact minimum distance is a separate question.

For $n$ copies the bound is $(5^n-4^n)/(5^n+4^n)$. It is $1/9$ for one copy and tends to 1 as $n$ grows. Each comparison uses the identity matrix of the corresponding dimension.

## Formal statements

| Declaration in `CrossingBridge` | Conclusion |
| --- | --- |
| `crossing_eq_identity` | The actual integer crossing definition from `constantterm/gln`, flattened and cast to the complex numbers, equals the identity. |
| `crossing_not_in_edge_closure` | For any alphabet of at least two labels and any positive number of copies, the crossing is outside the closure of local images of the grouped edge sum. |
| `crossing_edge_gap` | Transfers the general edge-sum distance bound to the crossing for any labeling of grouped words. |
| `binary_crossing_gap` | Specializes the binary source’s operator-norm bound to the crossing on an alphabet of size $2^n$. |
| `two_copy_gap` | Specializes the binary bound to $9/41$. |

## Scope and provenance

This project proves an equality between the two targets and uses it to transport existing Riemann Lab theorems. The separate theorem `GaussianFoundations.Seed.claim` concerns an asymptotic construction from families of thin networks and their approximate spans. Transferring an obstruction between the two construction models would require a further theorem about their allowed operations.

| Source included verbatim | Revision and license |
| --- | --- |
| [Crossing definition](GaussianModel/Foundations/PlanarCrossing/Defs.lean) | [constantterm/gln, 2e2c0bf](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/GaussianModel/Foundations/PlanarCrossing/Defs.lean) · [Apache 2.0](LICENSES/Apache-2.0.txt) |
| [Square tensor definitions and proofs](Solution.lean) | [Christopher Brock / Riemann Lab, 8e8ff21](https://github.com/primaryhosting/brockian-mathematics/blob/8e8ff2106db93df5b23964208808a7af19cf9515/Solution.lean) · [MIT](LICENSE) |

The [square-tensor paper](https://github.com/primaryhosting/brockian-mathematics/tree/8e8ff2106db93df5b23964208808a7af19cf9515) credits Tokuhiro Eto’s square example. The source for the [separate thin-network theorem](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/GaussianModel/Foundations/PlanarCrossing/Main.lean) is available upstream. The new comparison was developed with OpenAI Codex for Riemann Lab.

## Rebuild

Install Lean’s toolchain manager, elan. From a terminal run

```sh
git clone https://github.com/primaryhosting/square-crossing-lean.git
cd square-crossing-lean
lake exe cache get
lake build
```

The checked-in toolchain selects Lean 4.36.0. The manifest pins Mathlib to `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The [build record](docs/verification.md) includes the axiom reports for all five theorems and both upstream file hashes.
