import Mathlib.Algebra.Group.Pointwise.Finset.Basic
import Mathlib.Algebra.Group.Submonoid.Defs
import Mathlib.Order.Interval.Set.OrdConnected

open scoped Pointwise

/-- The signed Buchweitz excess for the sum of exactly `n` terms. -/
def buchweitzIntervalBeta {α : Type} [DecidableEq α] [AddMonoid α]
    (A : Finset α) (n : ℕ) : ℤ :=
  ((n • A).card : ℤ) - (2 * (n : ℤ) - 1) * ((A.card : ℤ) - 1)

/-- The positive support of the Buchweitz excess at indices at least two. -/
def buchweitzIntervalSet {α : Type} [DecidableEq α] [AddMonoid α]
    (A : Finset α) : Set ℕ :=
  {n | 2 ≤ n ∧ 0 < buchweitzIntervalBeta A n}

/-- Question 4.1 for finite integer sets and for gapsets of numerical semigroups. -/
def wishpool_target_prop : Prop :=
  (∀ A : Finset ℤ, Set.OrdConnected (buchweitzIntervalSet A)) ∧
  (∀ (S : AddSubmonoid ℕ) (G : Finset ℕ),
    (G : Set ℕ) = (S : Set ℕ)ᶜ → Set.OrdConnected (buchweitzIntervalSet G))
