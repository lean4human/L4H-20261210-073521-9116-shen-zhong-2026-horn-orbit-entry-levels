-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.QuadraticForms.HornOrbitLevels

theorem wishpool_solution : wishpool_target_prop := by
  intro r hr
  obtain ⟨t, ht, hmem, hnot⟩ := D5.S3.QuadraticForms.HornOrbitLevels.result r hr
  let d : Fin 5 → ℝ := fun i => if i = 0 then (t : ℝ)⁻¹ else 1
  have htReal : (1 : ℝ) ≤ (t : ℝ) := by exact_mod_cast ht
  have htPos : (0 : ℝ) < (t : ℝ) := lt_of_lt_of_le zero_lt_one htReal
  refine ⟨d, ?_, ?_, ?_⟩
  · intro i
    by_cases hi : i = 0
    · simpa only [d, if_pos hi] using inv_pos.mpr htPos
    · simp [d, hi]
  · exact ⟨hmem.1, hmem.2⟩
  · intro h
    exact hnot ⟨h.1, h.2⟩
