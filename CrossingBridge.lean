import GaussianModel.Foundations.PlanarCrossing.Defs
import Solution

/-! The planar crossing and the identity target for grouped square tensors. -/

namespace CrossingBridge

open Matrix SquarePower
open scoped Matrix.Norms.L2Operator

noncomputable section

/-- Use the first two sites as a row and the last two as a column.
The same labeling of sites is used on both sides of the matrix. -/
def flatten {α : Type} {N : ℕ} (label : α ≃ Fin N)
    (tensor : (Fin 4 → Fin N) → ℤ) : SquarePower.Mat α :=
  Matrix.of fun row col =>
    (tensor ![label row.1, label row.2, label col.1, label col.2] : ℂ)

/-- After flattening and extending integer entries to ℂ, the upstream crossing
is the identity, independently of the bijection chosen for the alphabet. -/
theorem crossing_eq_identity {α : Type} [DecidableEq α] {N : ℕ}
    (label : α ≃ Fin N) :
    flatten label (GaussianFoundations.Seed.crossing N) = 1 := by
  ext ⟨a, b⟩ ⟨c, d⟩
  by_cases hac : a = c <;> by_cases hbd : b = d <;>
    simp [flatten, GaussianFoundations.Seed.crossing, Matrix.one_apply,
      hac, hbd, Prod.ext_iff]

/-- No positive grouped power of the edge sum approaches the crossing
under same-dimension local complex maps. -/
theorem crossing_not_in_edge_closure (ι : Type) [Fintype ι] [DecidableEq ι]
    (hq : 2 ≤ Fintype.card ι) (n : ℕ) (hn : 0 < n) {N : ℕ}
    (label : Words ι n ≃ Fin N) :
    flatten label (GaussianFoundations.Seed.crossing N) ∉
      closure (images (grouped n (edgeSum ι))) := by
  rw [crossing_eq_identity]
  simpa only [Matrix.diagonal_one] using
    (edge_copies ι hq n hn (fun _ => (1 : ℂ)) (fun _ => one_ne_zero))

/-- The grouped edge-sum distance bound with the crossing as target. -/
theorem crossing_edge_gap (ι : Type) [Fintype ι] [DecidableEq ι]
    (hq : 2 ≤ Fintype.card ι) (n : ℕ) {N : ℕ} (label : Words ι n ≃ Fin N)
    (Y : Mat (Words ι n)) (hy : Y ∈ images (grouped n (edgeSum ι))) :
    ((ratio (Fintype.card ι))^n - 1) / ((ratio (Fintype.card ι))^n + 1) ≤
      ‖Y - flatten label (GaussianFoundations.Seed.crossing N)‖ := by
  rw [crossing_eq_identity]
  exact edge_gap ι hq n Y hy

/-- Binary words of length n form an alphabet with exactly 2^n elements. -/
def binaryLabel (n : ℕ) : Words (Fin 2) n ≃ Fin (2 ^ n) :=
  Fintype.equivFinOfCardEq (by simp [Words])

/-- The gap for the binary source W and the crossing on 2^n labels. -/
theorem binary_crossing_gap (n : ℕ) (Y : Mat (Words (Fin 2) n))
    (hy : Y ∈ images (grouped n W)) :
    (((5 : ℝ) / 4)^n - 1) / (((5 : ℝ) / 4)^n + 1) ≤
      ‖Y - flatten (binaryLabel n) (GaussianFoundations.Seed.crossing (2 ^ n))‖ := by
  rw [crossing_eq_identity]
  exact binary_gap n Y hy

/-- Two binary copies give the explicit lower bound 9/41. -/
theorem two_copy_gap (Y : Mat (Words (Fin 2) 2)) (hy : Y ∈ images (grouped 2 W)) :
    (9 : ℝ) / 41 ≤
      ‖Y - flatten (binaryLabel 2) (GaussianFoundations.Seed.crossing (2 ^ 2))‖ := by
  convert binary_crossing_gap 2 Y hy using 1
  norm_num

end

end CrossingBridge

#print axioms CrossingBridge.crossing_eq_identity
#print axioms CrossingBridge.crossing_not_in_edge_closure
#print axioms CrossingBridge.crossing_edge_gap
#print axioms CrossingBridge.binary_crossing_gap
#print axioms CrossingBridge.two_copy_gap
