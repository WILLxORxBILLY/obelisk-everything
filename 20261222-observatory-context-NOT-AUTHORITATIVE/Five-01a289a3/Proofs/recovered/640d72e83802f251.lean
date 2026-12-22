import ObeliskV6.Analysis.Memory.FourStateSixty
import ObeliskV6.Analysis.Memory.HadamardSix
import Guardrails.ObeliskV6.Analysis.Memory.FourStateOperationalBridge
import Guardrails.ObeliskV6.Analysis.Memory.FourStateRecords
import Guardrails.ObeliskV6.Analysis.Memory.FourStateSquareSixty
import Guardrails.ObeliskV6.Analysis.Memory.FourStateSupport
import Guardrails.ObeliskV6.Analysis.Memory.FourStateAngular
import Guardrails.ObeliskV6.Analysis.Memory.FourStateAngles
import Guardrails.ObeliskV6.Analysis.Memory.FourStateSixty
import Guardrails.ObeliskV6.Analysis.Memory.HadamardSix

open ObeliskV6.Analysis.Memory
open FourStateRecords FourStateOperationalBridge FourStateSixty FourStateSquareSixty

#print ShortRecords
#print AllRecords
#print Device.Valid
#print Device.prob
#print gates
#check Device.all_of_short
#check shortRecords_iff_polygon
#check bounded_operational_replacement
#check all_words_of_short_words
#check short_records_iff
#check all_records_iff
#check five_le_of_short_records
#check HadamardSix.holdsAt
#print axioms Device.all_of_short
#print axioms shortRecords_iff_polygon
#print axioms all_records_iff
#print axioms short_records_iff
#print axioms five_le_of_short_records
#print axioms bounded_operational_replacement
#print axioms all_words_of_short_words
#print axioms polygon_iff
#print axioms HadamardSix.holdsAt

example : AllRecords (gates (Real.sqrt (2/3))) (1/2) := by
  apply (all_records_iff _ (by positivity)).mpr
  rw [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2/3)]
  norm_num

example : ¬ ShortRecords (gates (5/6)) (1/2) := by
  rw [short_records_iff _ (by norm_num)]
  norm_num
