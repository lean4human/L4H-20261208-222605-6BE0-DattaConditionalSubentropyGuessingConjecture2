import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

open MeasureTheory
open scoped BigOperators ComplexOrder

/-- The first `n - 1` coordinates of the probability simplex. -/
def DattaConditionalSubentropy.simplexCoords (n : ℕ) : Set (Fin (n - 1) → ℝ) :=
  {y | (∀ i, 0 ≤ y i) ∧ ∑ i, y i ≤ 1}

def DattaConditionalSubentropy.simplexPoint {n : ℕ} (y : Fin (n - 1) → ℝ)
    (i : Fin n) : ℝ :=
  if h : i.val < n - 1 then y ⟨i.val, h⟩ else 1 - ∑ j, y j

/-- The harmonic correction in Eq. (2). -/
noncomputable def DattaConditionalSubentropy.harmonicCorrection (n : ℕ) : ℝ :=
  ∑ k ∈ Finset.Icc 2 n, (1 : ℝ) / k

/-- Subentropy in Eqs. (3) and (4), using all eigenvalues of the state. -/
noncomputable def DattaConditionalSubentropy.subentropy {ι : Type} [Fintype ι]
    [DecidableEq ι] (ρ : Matrix ι ι ℂ) (hρ : ρ.IsHermitian) : ℝ :=
  let n := Fintype.card ι
  let eigenvalues := hρ.eigenvalues₀
  n * ((n - 1).factorial *
    ∫ y in simplexCoords n, Real.negMulLog (∑ i, eigenvalues i * simplexPoint y i)) -
    harmonicCorrection n

/-- The optimal score over POVMs on B labelled by the classical register X. -/
noncomputable def DattaConditionalSubentropy.pGuess {X B : Type} [Fintype X] [Fintype B]
    [DecidableEq B] (A : X → Matrix B B ℂ) : ℝ :=
  sSup {s | ∃ E : X → Matrix B B ℂ, (∀ x, (E x).PosSemidef) ∧
    ∑ x, E x = 1 ∧ s = (∑ x, (E x * A x).trace).re}

/-- Conjecture 2 of arXiv:1310.1312v1. Each block `A x` is the weighted state on B. -/
def wishpool_target_prop : Prop :=
  ∀ (X B : Type) [Fintype X] [DecidableEq X] [Fintype B] [DecidableEq B]
    (A : X → Matrix B B ℂ) (hA : ∀ x, (A x).PosSemidef),
    (∑ x, (A x).trace) = 1 →
      DattaConditionalSubentropy.subentropy (Matrix.blockDiagonal A)
        (Matrix.isHermitian_blockDiagonal_iff.mpr fun x => (hA x).isHermitian) -
      DattaConditionalSubentropy.subentropy (∑ x, A x)
        (Matrix.posSemidef_sum Finset.univ (fun x _ => hA x)).isHermitian ≤
      -Real.log (DattaConditionalSubentropy.pGuess A)
