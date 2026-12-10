import Mathlib

namespace Diamond

/-- A pool balance after applying a slash. Natural numbers prevent negative balances. -/
def afterSlash (balance slash : ℕ) : ℕ :=
  balance - slash

/-- The slash plus the remaining balance reconstructs the original pool. -/
theorem slash_conserves (balance slash : ℕ) (h : slash ≤ balance) :
    afterSlash balance slash + slash = balance := by
  unfold afterSlash
  omega

/-- A slash cannot create a negative balance. -/
theorem afterSlash_le (balance slash : ℕ) :
    afterSlash balance slash ≤ balance := by
  unfold afterSlash
  exact Nat.sub_le balance slash

example : afterSlash 10 3 + 3 = 10 := by
  norm_num [afterSlash]

end Diamond
