import Mathlib.Algebra.LinearRecurrence
import Mathlib.Logic.Function.Iterate

/-- One left-to-right pass over the original word, with false for 0 and true for 1. -/
def KimberlingA288476Target.scan : List Bool → List Bool
  | [] => []
  | false :: false :: tail => [false, true, false, true] ++ KimberlingA288476Target.scan tail
  | true :: tail => [false, true, true] ++ KimberlingA288476Target.scan tail
  | false :: tail => false :: KimberlingA288476Target.scan tail

/-- The word after n passes, starting with 00. -/
def KimberlingA288476Target.word (n : ℕ) : List Bool :=
  KimberlingA288476Target.scan^[n] [false, false]

def KimberlingA288476Target.recurrence : LinearRecurrence ℤ := ⟨3, ![-2, 4, 1]⟩

/-- The OEIS sequence, specified by its integer recurrence and initial values. -/
noncomputable def KimberlingA288476Target.sequence : ℕ → ℤ :=
  KimberlingA288476Target.recurrence.mkSol ![2, 4, 8]

/-- Kimberling's length conjecture for every natural index. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ((KimberlingA288476Target.word n).length : ℤ) = KimberlingA288476Target.sequence n
