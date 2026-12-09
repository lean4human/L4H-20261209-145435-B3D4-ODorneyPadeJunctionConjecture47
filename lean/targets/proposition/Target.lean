import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Analysis.Real.Sqrt
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

open Polynomial

private def discriminant (a b : ℤ) : ℝ := (a : ℝ) ^ 2 + 4 * (b : ℝ)

private noncomputable def alpha (a b : ℤ) : ℝ :=
  ((a : ℝ) + Real.sqrt (discriminant a b)) / 2

private noncomputable def quadratic (a b : ℤ) : ℝ[X] :=
  X ^ 2 - C (a : ℝ) * X - C (b : ℝ)

private noncomputable def beta (a b : ℤ) (i : ℕ) (j : ℤ) : ℝ :=
  if 0 ≤ j ∧ j ≤ 2 * (i : ℤ) then
    (quadratic a b ^ (i - 1) * (X - C (alpha a b)) ^ 2).coeff (2 * i - j.toNat)
  else 0

private noncomputable def upsilon (a b : ℤ) (k i : ℕ) : ℝ :=
  Matrix.det (fun r c : Fin (k - i) => beta a b i ((i : ℤ) + (c.val : ℤ) - (r.val : ℤ))
    : Matrix (Fin (k - i)) (Fin (k - i)) ℝ)

/-- The determinant implication in O’Dorney’s Conjecture 4.7. -/
def wishpool_target_prop : Prop :=
  ∀ (a b : ℤ) (k i : ℕ), a ≠ 0 → b ≠ 0 → 0 < discriminant a b →
    1 ≤ i → i < k → upsilon a b k i = 0 → k = 4 ∧ i = 3 ∧ a ^ 2 = b
