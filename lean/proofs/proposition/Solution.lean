-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S1.Words.KimberlingA288476Length

open D5.S1.Words.KimberlingA288476Length (sourceScan sourceIter recurrenceSeq)

private theorem target_scan_eq_source_scan :
    KimberlingA288476Target.scan = sourceScan := by
  -- The prefixed case lets the induction hypothesis cover a pass that consumes two zeros.
  have agree (w : List Bool) :
      KimberlingA288476Target.scan w = sourceScan w ∧
      KimberlingA288476Target.scan (false :: w) = sourceScan (false :: w) := by
    induction w with
    | nil =>
        simp [KimberlingA288476Target.scan, sourceScan]
    | cons bit w ih =>
        cases bit with
        | false =>
            exact ⟨ih.2, by simp [KimberlingA288476Target.scan, sourceScan, ih.1]⟩
        | true =>
            constructor <;> simp [KimberlingA288476Target.scan, sourceScan, ih.1]
  exact funext fun w => (agree w).1

theorem wishpool_solution : wishpool_target_prop := by
  intro n
  have word_eq : KimberlingA288476Target.word n = sourceIter n := by
    simp only [KimberlingA288476Target.word, sourceIter, target_scan_eq_source_scan]
  have sequence_eq : KimberlingA288476Target.sequence = recurrenceSeq := by
    rfl
  change ((KimberlingA288476Target.word n).length : ℤ) =
    KimberlingA288476Target.sequence n
  simpa only [word_eq, sequence_eq] using D5.S1.Words.KimberlingA288476Length.result n
