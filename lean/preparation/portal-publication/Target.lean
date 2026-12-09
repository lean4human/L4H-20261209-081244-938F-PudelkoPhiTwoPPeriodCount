import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.SetTheory.Cardinal.Finite

open scoped BigOperators

/-- Vanishing of the `Φ₂ₚ` recurrence at every window of the original sequence. -/
def PudelkoPhiTwoPCount.IsSolution (p : ℕ) {m : ℕ} (a : ℕ → ZMod m) : Prop :=
  ∀ n, (∑ i ∈ Finset.range p, ((-1 : ℤ) ^ i) • a (n + i)) = 0

/-- Full recurrence sequences obtained from all choices of the initial terms. -/
abbrev PudelkoPhiTwoPCount.Solutions (p m : ℕ) :=
  {a : ℕ → ZMod m // PudelkoPhiTwoPCount.IsSolution p a}

/-- Advancing the original sequence shifts its least period block cyclically. -/
def PudelkoPhiTwoPCount.ShiftRelated (p m : ℕ)
    (a b : PudelkoPhiTwoPCount.Solutions p m) : Prop :=
  ∃ k : ℕ, ∀ n : ℕ, a.val (n + k) = b.val n

/-- Each class represents one distinct least period block up to cyclic shift. -/
abbrev PudelkoPhiTwoPCount.PeriodClasses (p m : ℕ) :=
  Quot (PudelkoPhiTwoPCount.ShiftRelated p m)

/-- Pudelko's Conjecture 2, with the four divisibility cases in one identity. -/
def wishpool_target_prop : Prop :=
  ∀ p m : ℕ, p.Prime → Odd p → 0 < m →
    2 * p * Nat.card (PudelkoPhiTwoPCount.PeriodClasses p m) =
      m ^ (p - 1) + (p - 1) * (1 + p.gcd m) + (Nat.gcd 2 m) ^ (p - 1)
