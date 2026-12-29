import Two

/-! The certificates in logs/returns.txt, checked using the Lean kernel. -/
namespace Two
open Future Net TraceNet Endpoint
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 3000
local instance : DecidableEq E := fun x y => by
  obtain ⟨i,j,h⟩ := x
  obtain ⟨k,l,p⟩ := y
  exact decidable_of_iff (i = k ∧ j = l) (Edge.mk.injEq ..).to_iff.symm

variable {O : Type} (obs : W → O) (r : Unordered appendStep obs)

def total1 : W := [a,a,e,b,c]
def total2 : W := [d]
def peak1 : W := [a,a,e,b]
def peak2 : W := [b,c,d]

include r in
theorem total :
    (Cross appendStep obs ∧ Same appendStep obs total1 [] ∧ Same appendStep obs total2 []) ↔
    ∀ s t, Match e s t → obs s = obs t := by
  rw [← holds_iff,← holds_iff]
  constructor
  · rintro ⟨h,p,q⟩
    have idword := mixed obs _ _ p q [true,true,true,true,true,true,false,false]
    have k := connected obs r h _ (by decide +kernel) idword (by decide +kernel)
    have solve := check obs r h _ _ p q k
    apply five obs r h
    · exact solve [e] [false,false,false,false,false,false,false,false,false,false,false,false,false,false] [true,true,true]
        (by decide +kernel) (by decide +kernel)
    · exact solve [b] [true,false,true] [true,false,true,false]
        (by decide +kernel) (by decide +kernel)
    · exact solve [f] [false,true] [false,true,false]
        (by decide +kernel) (by decide +kernel)
    · exact solve [g] [true] [true,false]
        (by decide +kernel) (by decide +kernel)
    · exact solve [a,a] [] [false,false]
        (by decide +kernel) (by decide +kernel)
  · intro goal
    have full := (ReturnTest.criterion obs e r).mpr goal
    have k := ReturnTest.survival obs full.1 full.2.2
    have yes (w : W) (p : Match e w []) : Holds obs w := by
      rw [holds_iff]
      have eq := at_start e [] appendStep obs r k full.1
        (fun a m => (ReturnTest.eq_start obs [a]).mp (full.2.1 a m)) w [] p
      simpa only [append_run,List.nil_append] using eq
    exact ⟨full.1,yes _ (by unfold Match; decide +kernel),yes _ (by unfold Match; decide +kernel)⟩

include r in
theorem peak :
    (Cross appendStep obs ∧ Same appendStep obs peak1 [] ∧ Same appendStep obs peak2 []) ↔
    ∀ s t, Match e s t → obs s = obs t := by
  rw [← holds_iff,← holds_iff]
  constructor
  · rintro ⟨h,p,q⟩
    have idword := mixed obs _ _ p q [true,true,false,false,false,false]
    have k := connected obs r h _ (by decide +kernel) idword (by decide +kernel)
    have solve := check obs r h _ _ p q k
    apply five obs r h
    · exact solve [e] [false,false,false,true] [true,false,true,false]
        (by decide +kernel) (by decide +kernel)
    · exact solve [b] [true,true,true,true] [false,true,false,true,false]
        (by decide +kernel) (by decide +kernel)
    · exact solve [f] [false,true,true,true] [false,false,true,false,false]
        (by decide +kernel) (by decide +kernel)
    · exact solve [g] [true,true,true,true] [true,false,true,false,false]
        (by decide +kernel) (by decide +kernel)
    · exact solve [a,a] [false,false,false,true,false,false] [true,false,false,true,false,true]
        (by decide +kernel) (by decide +kernel)
  · intro goal
    have full := (ReturnTest.criterion obs e r).mpr goal
    have k := ReturnTest.survival obs full.1 full.2.2
    have yes (w : W) (p : Match e w []) : Holds obs w := by
      rw [holds_iff]
      have eq := at_start e [] appendStep obs r k full.1
        (fun a m => (ReturnTest.eq_start obs [a]).mp (full.2.1 a m)) w [] p
      simpa only [append_run,List.nil_append] using eq
    exact ⟨full.1,yes _ (by unfold Match; decide +kernel),yes _ (by unfold Match; decide +kernel)⟩

#print axioms total
#print axioms peak
end Two
