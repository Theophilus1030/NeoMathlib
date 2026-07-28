import NeoMathlib

/-! Smoke tests for the NeoMathlib baseline. -/

#check ℝ
#check Real.sqrt
#check Real.sin
#check Real.cos
#check Real.tan
#check Real.arctan
#check Real.exp
#check Real.log
#check Real.logb
#check Real.sin_lt

example (x : ℝ) : (x + 1) ^ 2 = x ^ 2 + 2 * x + 1 := by
  ring

example (x : ℝ) (hx : x ≥ 3) : x ^ 2 ≥ 9 := by
  nlinarith

example : Real.logb 2 1 = 0 := by
  simp
