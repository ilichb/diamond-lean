module
import Mathlib

namespace Diamond

/-- Toy penalty model: the effective reward falls when the correlation
    exceeds the threshold. This is a model, not the spectral detector. -/
def penalizedReward (reward correlation threshold : ℝ) : ℝ :=
  reward * (1 - (correlation - threshold))

theorem penalizedReward_lt_reward {reward correlation threshold : ℝ}
    (hreward : 0 < reward) (hthreshold : threshold < correlation) :
    penalizedReward reward correlation threshold < reward := by
  have hfactor : 1 - (correlation - threshold) < 1 := by linarith
  simpa [penalizedReward] using mul_lt_mul_of_pos_left hfactor hreward

theorem penalizedReward_nonpos {reward correlation threshold : ℝ}
    (hreward : 0 ≤ reward) (hthreshold : 1 ≤ correlation - threshold) :
    penalizedReward reward correlation threshold ≤ 0 := by
  have hfactor : 1 - (correlation - threshold) ≤ 0 := by linarith
  simpa [penalizedReward] using mul_nonpos_of_nonneg_of_nonpos hreward hfactor

end Diamond
