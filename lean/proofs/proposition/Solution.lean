-- trureturing-ref: e1232e1d7d19b06c360ba2a2ced25cdf56be908e
import Target
import D5.S3.Quantum.Measurement.ConditionalSubentropyGuessingBound

theorem wishpool_solution : wishpool_target_prop := by
  intro X B _ _ _ _ A hA htrace
  exact D5.S3.Quantum.Measurement.ConditionalSubentropyGuessingBound.result
    X B A hA htrace _ _
