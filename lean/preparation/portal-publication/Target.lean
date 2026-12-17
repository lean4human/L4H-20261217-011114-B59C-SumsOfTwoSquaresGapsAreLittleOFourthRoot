import Mathlib

private def isPositiveSumOfTwoSquares (n : ℕ) : Prop :=
  0 < n ∧ ∃ x y : ℤ, (n : ℤ) = x ^ 2 + y ^ 2

private def areConsecutiveSumsOfTwoSquares (a b : ℕ) : Prop :=
  a < b ∧ isPositiveSumOfTwoSquares a ∧ isPositiveSumOfTwoSquares b ∧
    ∀ n : ℕ, a < n → n < b → ¬ isPositiveSumOfTwoSquares n

def wishpool_target_prop : Prop :=
  ∀ c : ℝ, 0 < c →
    ∃ N : ℕ, ∀ a b : ℕ, N ≤ a → areConsecutiveSumsOfTwoSquares a b →
      (b : ℝ) - (a : ℝ) < c * Real.rpow (a : ℝ) (1 / 4 : ℝ)
