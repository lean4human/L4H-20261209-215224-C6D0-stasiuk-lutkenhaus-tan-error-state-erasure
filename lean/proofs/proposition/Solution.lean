-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Foundation.StasiukLutkenhausTanErrorStateErasureRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Quantum.Foundation.StasiukLutkenhausTanErrorStateErasureRefutation.result
  intro d sigma
  obtain ⟨channel, hTrace, h00, h11, hErrors⟩ := h d sigma
  exact ⟨⟨channel, hTrace⟩, h00, h11, hErrors⟩
