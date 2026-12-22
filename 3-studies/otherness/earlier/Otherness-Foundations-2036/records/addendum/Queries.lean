import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic
/- API lookup only. Use the within-set Fréchet version on a convex domain,
or the one-dimensional derivative lemma on a connected open set. -/
#check Convex.is_const_of_fderivWithin_eq_zero
#check IsOpen.is_const_of_deriv_eq_zero
#check IsOpen.is_const_of_fderiv_eq_zero
#check exists_hasDerivAt_eq_slope
#check exists_between
#check exists_rat_btwn
#check Bool.xor_assoc
#check Bool.xor_self
#check HasDerivAt.div
#check slope_def_field
