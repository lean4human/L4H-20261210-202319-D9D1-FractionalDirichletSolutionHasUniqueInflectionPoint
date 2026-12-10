import Mathlib.Analysis.SpecialFunctions.Gamma.Basic

open Real Set Filter Topology

/-- The left-sided Riemann–Liouville integral with lower endpoint zero. -/
noncomputable def LiMorganSiegristConcavity.rlIntegral (α : ℝ) (u : ℝ → ℝ) (x : ℝ) : ℝ :=
  (Gamma α)⁻¹ * ∫ t in (0 : ℝ)..x, (x - t) ^ (α - 1) * u t

/-- The solution with zero boundary values, given by equation (7). -/
noncomputable def LiMorganSiegristConcavity.solution (α : ℝ) (f : ℝ → ℝ) (x : ℝ) : ℝ :=
  LiMorganSiegristConcavity.rlIntegral α f x -
    LiMorganSiegristConcavity.rlIntegral α f 1 * x ^ (α - 1)

/-- The forcing assumptions in Theorem 5.2. -/
def LiMorganSiegristConcavity.Hypotheses (α : ℝ) (f : ℝ → ℝ) : Prop :=
  ContinuousOn f (Icc 0 1) ∧ ContDiffOn ℝ 1 f (Ioc 0 1) ∧ f 1 = 0 ∧
    (∀ x ∈ Icc (0 : ℝ) 1, 0 ≤ f x) ∧ (∃ x ∈ Icc (0 : ℝ) 1, f x ≠ 0) ∧
    Tendsto (fun x => x ^ ((3 - α) / (2 - α)) * deriv f x) (𝓝[>] 0) (𝓝 0)

/-- Conjecture 6.1 of Li, Morgan and Siegrist. -/
def wishpool_target_prop : Prop :=
  ∀ α : ℝ, 1 < α → α < 2 → ∀ f : ℝ → ℝ, LiMorganSiegristConcavity.Hypotheses α f →
    ∃ ξ ∈ Ioo (0 : ℝ) 1, iteratedDeriv 2 (LiMorganSiegristConcavity.solution α f) ξ = 0 ∧
      (∀ η ∈ Ioo (0 : ℝ) 1,
        iteratedDeriv 2 (LiMorganSiegristConcavity.solution α f) η = 0 → η = ξ) ∧
      ∃ δ > 0, ∀ y z : ℝ, ξ - δ < y → y < ξ → ξ < z → z < ξ + δ →
        iteratedDeriv 2 (LiMorganSiegristConcavity.solution α f) y *
          iteratedDeriv 2 (LiMorganSiegristConcavity.solution α f) z < 0
