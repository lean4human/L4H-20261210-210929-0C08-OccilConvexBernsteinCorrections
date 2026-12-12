-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Analytic.SeriesInequalities.OccilBernsteinCorrectionRefutation

open Polynomial
open D5.S3.Analytic.SeriesInequalities.OccilBernsteinCorrectionRefutation

private theorem occil_maxError_unique {u : ℝ → ℝ} {n : ℕ} {a b : ℝ}
    (ha : maxError u n a) (hb : maxError u n b) : a = b := by
  obtain ⟨x, hx, hxa⟩ := ha.2
  obtain ⟨y, hy, hyb⟩ := hb.2
  apply le_antisymm
  · rw [← hxa]
    exact hb.1 x hx
  · rw [← hyb]
    exact ha.1 y hy

private theorem occil_next_degree (k : ℕ) :
    (2 : ℕ) ^ (k + 1) = 2 * 2 ^ k :=
  (pow_succ (2 : ℕ) k).trans (Nat.mul_comm _ _)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  obtain ⟨hMaximum, hMidpoint⟩ := h
  apply D5.S3.Analytic.SeriesInequalities.OccilBernsteinCorrectionRefutation.result
  constructor
  · intro u hu k hk maximum nextMaximum hMaximumError hNextMaximumError
    obtain ⟨errors, hErrors, hApproximation⟩ := hMaximum u hu
    have hNextIndex : 1 ≤ k + 1 := by omega
    have hNextError : maxError u (2 ^ (k + 1)) nextMaximum := by
      rw [occil_next_degree k]
      exact hNextMaximumError
    have hError := occil_maxError_unique (hErrors k hk) hMaximumError
    have hNext := occil_maxError_unique (hErrors (k + 1) hNextIndex) hNextError
    have hCoefficients : nonnegativeCoefficients (2 * 2 ^ k)
        ((B (2 ^ (k + 1)) u - C (errors (k + 1))) -
          (B (2 ^ k) u - C (errors k))) :=
      (hApproximation.1 k hk).2.2
    simpa only [occil_next_degree k, hError, hNext] using hCoefficients
  · intro u hu hSymmetric k hk
    have hApproximation := hMidpoint u hu hSymmetric
    have hCoefficients : nonnegativeCoefficients (2 * 2 ^ k)
        ((B (2 ^ (k + 1)) u - C (midpointError u (2 ^ (k + 1)))) -
          (B (2 ^ k) u - C (midpointError u (2 ^ k)))) :=
      (hApproximation.1 k hk).2.2
    simpa only [occil_next_degree k] using hCoefficients
