import Std
namespace PhysicalLift

-- Scale by any common denominator n. r = real success, h = quaternionic
-- success. The comparison is from the two native eigenspaces.
theorem minimax (n r h : Int) (dom : 17*r ≤ 45*(n-h)) :
    62*min r h ≤ 45*n := by omega

theorem uniform (n r h : Int) (dom : 17*r ≤ 45*(n-h)) (cap : r ≤ n) :
    96*(136*r+120*h) ≤ 79*(256*n) := by omega

theorem attainWorst (n : Nat) :
    17*(45*n) = 45*(62*n-45*n) := by omega

theorem attainMean (n : Nat) :
    96*(136*(45*n) + 120*(28*n)) = 79*(256*(45*n)) := by omega

theorem projectors (v hv hhv : Int) (rel : hhv=128*v-8*hv) :
    hhv+16*hv=8*(hv+16*v) ∧ 8*hv-hhv=(-16)*(8*v-hv) ∧
    hv+16*v+(8*v-hv)=24*v := by omega

theorem pairBudget (counts : List Nat) (limit : counts.sum ≤ 3) :
    (counts.map (fun c => c/2)).sum ≤ 1 := by
  suffices 2*(counts.map (fun c => c/2)).sum ≤ counts.sum by omega
  clear limit
  induction counts with
  | nil => simp
  | cons c rest ih => simp only [List.map_cons,List.sum_cons]; omega

#print axioms minimax
#print axioms uniform
#print axioms attainWorst
#print axioms attainMean
#print axioms projectors
#print axioms pairBudget
end PhysicalLift
