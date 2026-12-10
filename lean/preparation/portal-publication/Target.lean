import Mathlib

open scoped BigOperators
open MvPolynomial

/-- Horn matrix in coordinates with negative entries on the edges of the five-cycle. -/
noncomputable def shenZhongHornMatrix : Matrix (Fin 5) (Fin 5) ℝ :=
  fun i j => if i + 1 = j ∨ j + 1 = i then -1 else 1

/-- The entries of the congruence by the diagonal with entries d. -/
noncomputable def shenZhongHornScaling (d : Fin 5 → ℝ) : Matrix (Fin 5) (Fin 5) ℝ :=
  fun i j => d i * shenZhongHornMatrix i j * d j

/-- Substitute X_i^2 for X_i in the product of the multiplier and the quadratic form. -/
def shenZhongParriloMember (r : ℕ) (M : Matrix (Fin 5) (Fin 5) ℝ) : Prop :=
  M.IsSymm ∧ IsSumSq (expand 2
    ((∑ i : Fin 5, (X i : MvPolynomial (Fin 5) ℝ)) ^ r *
      (∑ i : Fin 5, ∑ j : Fin 5, C (M i j) * X i * X j)))

/-- Every positive level is the first level of some positive diagonal Horn scaling. -/
def wishpool_target_prop : Prop :=
  ∀ r : ℕ, 1 ≤ r → ∃ d : Fin 5 → ℝ,
    (∀ i, 0 < d i) ∧
      shenZhongParriloMember r (shenZhongHornScaling d) ∧
      ¬ shenZhongParriloMember (r - 1) (shenZhongHornScaling d)
