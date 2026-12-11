import Mathlib

def wishpool_target_prop : Prop :=
  Set.Finite {pair : ℕ × ℕ |
    0 < pair.2 ∧ 2 * pair.2 ≤ pair.1 ∧
      ∃ (r : ℕ) (primes : Finset ℕ),
        0 < r ∧
        primes.card + r = pair.2 ∧
        (∀ p ∈ primes, Nat.Prime p ∧ pair.2 < p) ∧
        Finset.prod primes id = Nat.choose pair.1 pair.2}
