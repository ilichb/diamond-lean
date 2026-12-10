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

example : penalizedReward 1 (1 / 2) (1 / 5) < 1 := by
  norm_num [penalizedReward]

end Diamond
