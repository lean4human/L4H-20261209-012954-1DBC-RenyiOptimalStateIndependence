import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.LinearAlgebra.UnitaryGroup

open scoped BigOperators ComplexOrder MatrixOrder
open Matrix

/-- A positive semidefinite complex matrix of trace one. -/
def renyiDensityState (d : ℕ) :=
  {ρ : CStarMatrix (Fin d) (Fin d) ℂ // 0 ≤ ρ ∧ Matrix.trace ρ = 1}

/-- Outcome probabilities in the standard basis. -/
def renyiPX {d : ℕ} (ρ : renyiDensityState d) (i : Fin d) : ℝ :=
  ((CStarMatrix.ofMatrix.symm ρ.val) i i).re

/-- Outcome probabilities in the basis given by the columns of the overlap matrix. -/
def renyiPY {d : ℕ} (U : Matrix.unitaryGroup (Fin d) ℂ)
    (ρ : renyiDensityState d) (j : Fin d) : ℝ :=
  (((U : Matrix (Fin d) (Fin d) ℂ)ᴴ * CStarMatrix.ofMatrix.symm ρ.val *
    (U : Matrix (Fin d) (Fin d) ℂ)) j j).re

/-- Finite-order Rényi entropy in nats, with Shannon entropy at order one. -/
noncomputable def renyiEntropy {d : ℕ} (α : ℝ) (p : Fin d → ℝ) : ℝ :=
  if α = 1 then ∑ i, Real.negMulLog (p i)
  else Real.log (∑ i, if p i = 0 then 0 else (p i) ^ α) / (1 - α)

def renyiBelow {d : ℕ} (U : Matrix.unitaryGroup (Fin d) ℂ) (α β : ℝ)
    (ρ σ : renyiDensityState d) : Prop :=
  renyiEntropy α (renyiPX ρ) ≤ renyiEntropy α (renyiPX σ) ∧
  renyiEntropy β (renyiPY U ρ) ≤ renyiEntropy β (renyiPY U σ)

def renyiOptimal {d : ℕ} (U : Matrix.unitaryGroup (Fin d) ℂ) (α β : ℝ)
    (ρ : renyiDensityState d) : Prop :=
  ∀ σ : renyiDensityState d, renyiBelow U α β σ ρ → renyiBelow U α β ρ σ

/-- Conjecture V.8 of Abdelkhalek et al. (arXiv:1509.00398v1). -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (U : Matrix.unitaryGroup (Fin d) ℂ) (α β α' β' : ℝ),
    1 / 2 < α → 1 / 2 < β → 1 / 2 < α' → 1 / 2 < β' →
    1 / α + 1 / β = 2 → 1 / α' + 1 / β' = 2 →
    ∀ ρ : renyiDensityState d, renyiOptimal U α β ρ → renyiOptimal U α' β' ρ
