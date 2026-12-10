import Mathlib

namespace Diamond

/-- Convex weights for a two-component score: PoS and PoR. -/
structure Weights where
  pos : ℝ
  rep : ℝ
  pos_nonneg : 0 ≤ pos
  rep_nonneg : 0 ≤ rep
  sum_eq_one : pos + rep = 1

/-- A model hybrid score. This is an algebraic model, not the full protocol. -/
def hybridScore (w : Weights) (pos rep : ℝ) : ℝ :=
  w.pos * pos + w.rep * rep

theorem hybridScore_nonneg (w : Weights) {pos rep : ℝ}
    (hpos : 0 ≤ pos) (hrep : 0 ≤ rep) :
    0 ≤ hybridScore w pos rep := by
  unfold hybridScore
  exact add_nonneg (mul_nonneg w.pos_nonneg hpos) (mul_nonneg w.rep_nonneg hrep)

theorem hybridScore_le_one (w : Weights) {pos rep : ℝ}
    (hpos : pos ≤ 1) (hrep : rep ≤ 1) :
    hybridScore w pos rep ≤ 1 := by
  unfold hybridScore
  have hp : w.pos * pos ≤ w.pos * 1 :=
    mul_le_mul_of_nonneg_left hpos w.pos_nonneg
  have hr : w.rep * rep ≤ w.rep * 1 :=
    mul_le_mul_of_nonneg_left hrep w.rep_nonneg
  nlinarith [w.sum_eq_one]

theorem hybridScore_bounded (w : Weights) {pos rep : ℝ}
    (hpos0 : 0 ≤ pos) (hrep0 : 0 ≤ rep)
    (hpos1 : pos ≤ 1) (hrep1 : rep ≤ 1) :
    0 ≤ hybridScore w pos rep ∧ hybridScore w pos rep ≤ 1 :=
  ⟨hybridScore_nonneg w hpos0 hrep0, hybridScore_le_one w hpos1 hrep1⟩

noncomputable def exampleWeights : Weights where
  pos := 1 / 2
  rep := 1 / 2
  pos_nonneg := by norm_num
  rep_nonneg := by norm_num
  sum_eq_one := by norm_num

example : hybridScore exampleWeights (1 / 2) (1 / 2) = 1 / 2 := by
  norm_num [hybridScore, exampleWeights]

end Diamond
