import Mathlib

open Polynomial Finset
open scoped BigOperators

def wishpool_target_prop : Prop :=
  let admissible (f : ℝ → ℝ) : Prop :=
    (∀ x ∈ Set.Icc (0 : ℝ) 1, 0 < f x ∧ f x ≤ 1) ∧
    (∀ x ∈ Set.Icc (0 : ℝ) 1, ∀ y ∈ Set.Icc (0 : ℝ) 1,
      ∀ t ∈ Set.Icc (0 : ℝ) 1, f (t * x + (1 - t) * y) ≤ t * f x + (1 - t) * f y)
  let bernstein (n : ℕ) (f : ℝ → ℝ) : ℝ[X] :=
    ∑ j ∈ range (n + 1), C (f ((j : ℝ) / n)) * bernsteinPolynomial ℝ n j
  let maxError (f : ℝ → ℝ) (n : ℕ) (M : ℝ) : Prop :=
    (∀ x ∈ Set.Icc (0 : ℝ) 1, |(bernstein n f).eval x - f x| ≤ M) ∧
    (∃ x ∈ Set.Icc (0 : ℝ) 1, |(bernstein n f).eval x - f x| = M)
  let midpointError (f : ℝ → ℝ) (n : ℕ) : ℝ :=
    |(bernstein n f).eval (1 / 2) - f (1 / 2)|
  let realization (d : ℕ) (a : Fin (d + 1) → ℝ) : ℝ[X] :=
    ∑ j : Fin (d + 1), C (a j) * bernsteinPolynomial ℝ d j
  let nonnegativeCoefficients (d : ℕ) (p : ℝ[X]) : Prop :=
    ∃ a : Fin (d + 1) → ℝ, p = realization d a ∧ ∀ j, 0 ≤ a j
  let approximation (f : ℝ → ℝ) (g : ℕ → ℝ[X]) : Prop :=
    (∀ k : ℕ, 1 ≤ k →
      (∃ a : Fin (2 ^ k + 1) → ℝ, g k = realization (2 ^ k) a) ∧
      (∀ x ∈ Set.Icc (0 : ℝ) 1, (g k).eval x ≤ f x) ∧
      nonnegativeCoefficients (2 * 2 ^ k) (g (k + 1) - g k)) ∧
    (∀ x ∈ Set.Icc (0 : ℝ) 1, ∀ ε : ℝ, 0 < ε →
      ∃ K : ℕ, 1 ≤ K ∧ ∀ k : ℕ, K ≤ k → |(g k).eval x - f x| < ε)
  (¬ (∀ f : ℝ → ℝ, admissible f →
    ∃ errors : ℕ → ℝ,
      (∀ k : ℕ, 1 ≤ k → maxError f (2 ^ k) (errors k)) ∧
      approximation f (fun k => bernstein (2 ^ k) f - C (errors k)))) ∧
  (¬ (∀ f : ℝ → ℝ, admissible f →
    (∀ x ∈ Set.Icc (0 : ℝ) 1, f (1 - x) = f x) →
    approximation f (fun k => bernstein (2 ^ k) f - C (midpointError f (2 ^ k)))))
