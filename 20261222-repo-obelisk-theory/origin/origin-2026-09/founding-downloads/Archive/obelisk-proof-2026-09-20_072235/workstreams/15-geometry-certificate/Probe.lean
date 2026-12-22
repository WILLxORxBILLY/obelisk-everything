import Mathlib
open Set MeasureTheory Metric
open scoped ENNReal
abbrev Point3 := EuclideanSpace ℝ (Fin 3)
def unitBall3 : Set Point3 := closedBall 0 1
example : volume.real unitBall3 = Real.pi * 4 / 3 := by
  rw [measureReal_def, unitBall3, EuclideanSpace.volume_closedBall_fin_three]
  rw [ENNReal.toReal_mul, ENNReal.toReal_pow]
  rw [ENNReal.toReal_ofReal (by positivity : (0 : ℝ) ≤ 1)]
  rw [ENNReal.toReal_ofReal (by positivity : 0 ≤ Real.pi * 4 / 3)]
  norm_num
