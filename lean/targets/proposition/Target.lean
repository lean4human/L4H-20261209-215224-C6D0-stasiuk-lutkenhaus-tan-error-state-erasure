import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Matrix.Order

open scoped CStarAlgebra ComplexOrder MatrixOrder

/-- A positive semidefinite complex matrix of trace one. -/
def StasiukLutkenhausTanErasure.DensityState (n : Type*) [Fintype n] [DecidableEq n] :=
  {rho : CStarMatrix n n ℂ // 0 ≤ rho ∧ Matrix.trace rho = 1}

/-- Equation (6), with both public flag values and their equal weights. -/
noncomputable def StasiukLutkenhausTanErasure.rhoET {d : ℕ}
    (sigma : Bool → Bool → StasiukLutkenhausTanErasure.DensityState (Fin d))
    (a b : Bool) : Matrix (Fin d × Bool) (Fin d × Bool) ℂ :=
  fun i j =>
    if i.2 = j.2 then
      (1 / 2 : ℂ) *
        (if i.2 then (sigma (!a) (!b)).val i.1 j.1 else (sigma a b).val i.1 j.1)
    else 0

/-- The operational conjecture after Theorem 2 of arXiv:2212.06975v3. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (sigma : Bool → Bool → StasiukLutkenhausTanErasure.DensityState (Fin d)),
    let rho (a b : Bool) := CStarMatrix.ofMatrix (StasiukLutkenhausTanErasure.rhoET sigma a b)
    ∃ channel : CompletelyPositiveMap
        (CStarMatrix (Fin d × Bool) (Fin d × Bool) ℂ)
        (CStarMatrix (Fin d × Bool) (Fin d × Bool) ℂ),
      (∀ x : CStarMatrix (Fin d × Bool) (Fin d × Bool) ℂ,
        Matrix.trace (channel x) = Matrix.trace x) ∧
      channel (rho false false) = rho false false ∧
      channel (rho true true) = rho true true ∧
      channel (rho false true) = channel (rho true false)
