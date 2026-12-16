import Mathlib

def wishpool_target_prop : Prop :=
  Set.Infinite {n : ℕ |
    ∃ l : ℕ, 1 ≤ l ∧ Nat.factorial l < n ∧ n ≤ Nat.factorial (l + 1) ∧
      (∀ q : ℕ, Nat.Prime q → q ∣ n → l < q) ∧
      (∀ k : ℕ, 1 ≤ k → k ≤ l →
        1 < n - Nat.factorial k ∧ ¬ Nat.Prime (n - Nat.factorial k))}
