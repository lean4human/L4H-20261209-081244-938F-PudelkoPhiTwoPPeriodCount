-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S1.Recurrence.Periodic.PudelkoPhiTwoP

open D5.S1.Recurrence.Periodic.PudelkoPhiTwoP

theorem wishpool_solution : wishpool_target_prop := by
  intro p m hp ho hm
  letI : NeZero p := ⟨hp.ne_zero⟩
  have classes : PudelkoPhiTwoPCount.PeriodClasses p m ≃ Periods p (ZMod m) := by
    change Quot (PudelkoPhiTwoPCount.ShiftRelated p m) ≃
      Quot (periodSetoid (p := p) (A := ZMod m)).r
    refine Quot.congrRight (fun a b => ?_)
    change (∃ k : ℕ, ∀ n : ℕ, a.val (n + k) = b.val n) ↔
      (periodSetoid (p := p) (A := ZMod m)).r a b
    rw [periodSetoid_iff (Nat.coprime_two_left.mpr ho)]
    constructor
    · rintro ⟨k, hk⟩
      exact ⟨k, Subtype.ext (funext hk)⟩
    · rintro ⟨k, hk⟩
      exact ⟨k, fun n => congrArg (fun s : Solutions p (ZMod m) => s.val n) hk⟩
  have count_eq : Nat.card (PudelkoPhiTwoPCount.PeriodClasses p m) = periodCount p m hp :=
    Nat.card_congr classes
  change 2 * p * Nat.card (PudelkoPhiTwoPCount.PeriodClasses p m) = _
  rw [count_eq]
  exact conjecture_two hp ho hm
