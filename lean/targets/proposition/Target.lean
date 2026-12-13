import Mathlib

open scoped BigOperators Matrix.Norms.L2Operator

private abbrev WishpoolSchattenMatrix (N : ℕ) := Matrix (Fin N) (Fin N) ℝ

private noncomputable def wishpoolSchattenSingularValue {N : ℕ}
    (A : WishpoolSchattenMatrix N) (j : ℕ) : ℝ :=
  ((Matrix.toEuclideanCLM (n := Fin N) (𝕜 := ℝ) A).toLinearMap.singularValues j : ℝ)

private noncomputable def wishpoolSchattenGauge {N : ℕ}
    (p : ℝ) (A : WishpoolSchattenMatrix N) : ℝ :=
  (∑ j ∈ Finset.range N, wishpoolSchattenSingularValue A j ^ p) ^ (1 / p)

private def wishpoolSchattenUnitBall (N : ℕ) (p : ℝ) : Set (WishpoolSchattenMatrix N) :=
  {A | wishpoolSchattenGauge p A ≤ 1}

private noncomputable def wishpoolApproximationNumber (N n : ℕ) (p q : ℝ) : ℝ :=
  ⨅ R : {R : WishpoolSchattenMatrix N →ₗ[ℝ] WishpoolSchattenMatrix N //
      Module.finrank ℝ R.range < n},
    ⨆ A : wishpoolSchattenUnitBall N p,
      wishpoolSchattenGauge q (A.1 - R.1 A.1)

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧ c < 1 ∧
    ∀ p q : ℝ, 1 < p → p ≤ q →
      ∃ C : ℝ, 0 < C ∧
        ∀ N n : ℕ, 0 < N → 1 ≤ n → n ≤ N ^ 2 →
          let dimension : ℝ := (N : ℝ) ^ (2 : ℕ)
          let alpha : ℝ := max (3 - 2 / p) (1 + 2 / q)
          (1 - c) * dimension ≤ (n : ℝ) →
          (n : ℝ) ≤ dimension - c * (N : ℝ) ^ alpha + 1 →
          wishpoolApproximationNumber N n p q ≤
            C * (N : ℝ) ^ (alpha / 2 - 2) * Real.sqrt (dimension - (n : ℝ) + 1)
