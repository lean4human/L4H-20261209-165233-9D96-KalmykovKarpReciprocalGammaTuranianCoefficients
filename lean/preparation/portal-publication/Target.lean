import Mathlib

open scoped BigOperators

/-- The reciprocal Gamma function, with value zero at its poles. -/
noncomputable def KalmykovKarpReciprocalGamma.rgamma (t : ℝ) : ℝ :=
  (Real.Gamma t)⁻¹

/-- The sequence hypotheses of Theorem 2, using the zero condition on p. 2. -/
def KalmykovKarpReciprocalGamma.AdmissibleSeq (g : ℕ → ℝ) : Prop :=
  (∃ n, g n ≠ 0) ∧
    (∀ n, 0 ≤ g n) ∧
    (∀ n : ℕ, 1 ≤ n → g (n - 1) * g (n + 1) ≤ g n ^ 2) ∧
    (∀ i j : ℕ, i ≤ j → g i = 0 → g j = 0)

/-- The degree-m Cauchy coefficient of the shifted Turánian of (20). -/
noncomputable def KalmykovKarpReciprocalGamma.turanCoeff
    (g : ℕ → ℝ) (μ α β : ℝ) (m : ℕ) : ℝ :=
  ∑ k ∈ Finset.range (m + 1),
    g k * g (m - k) *
      (KalmykovKarpReciprocalGamma.rgamma (k + μ + α) *
          KalmykovKarpReciprocalGamma.rgamma (m - k + μ + β) -
        KalmykovKarpReciprocalGamma.rgamma (k + μ) *
          KalmykovKarpReciprocalGamma.rgamma (m - k + μ + α + β))

/-- Conjecture 1, the coefficient positivity assertion. -/
def wishpool_target_prop : Prop :=
  ∀ (g : ℕ → ℝ), KalmykovKarpReciprocalGamma.AdmissibleSeq g → ∀ μ α β : ℝ,
    0 < α → 0 < β → -1 ≤ μ → 0 ≤ μ + α → 0 ≤ μ + β →
      ∀ m : ℕ, 0 < KalmykovKarpReciprocalGamma.turanCoeff g μ α β m
