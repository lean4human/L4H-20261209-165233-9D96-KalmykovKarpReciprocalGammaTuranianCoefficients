-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Analytic.ReciprocalGammaTuran.Interior

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  obtain ⟨μ, α, β, hμα, hμβ, hα, hβ, hμ, hneg⟩ :=
    D5.S3.Analytic.ReciprocalGammaTuran.Interior.interior_failure
  have admissible : KalmykovKarpReciprocalGamma.AdmissibleSeq (fun _ => 1) := by
    refine ⟨⟨0, by norm_num⟩, ?_, ?_, ?_⟩
    · intro n
      norm_num
    · intro n hn
      norm_num
    · intro i j hij hi
      norm_num at hi
  intro h
  unfold wishpool_target_prop at h
  have hpos := h (fun _ => 1) admissible μ α β hα hβ hμ hμα.le hμβ.le 2
  change 0 < D5.S3.Analytic.ReciprocalGammaTuran.Defs.turanCoeff (fun _ => 1) μ α β 2 at hpos
  exact (not_lt_of_ge hpos.le) hneg
