import ReturnTest

/-! Pinpoint every possible failure on the original legal trees.
No generation condition is needed for the two route formulas. -/
namespace Reuse
open TwoIsForced TwoIsForced.Reading SeedActors RightTable Direct
set_option autoImplicit false
variable {R : Reading}

def firstRoute (c s t : Th) := act false c (.made s t)
def secondRoute (c s t : Th) := Th.made (act false c s) (act false c t)

theorem routes (x : By R R.X) (y : By R R.Y) {c s t : Th}
    (hc : Made c) (hs : Made s) (ht : Made t) (n : mean s ≠ mean t) :
    R.say (secondRoute c s t) = erase R (R.say (firstRoute c s t)) := by
  have ne : mean (act false c s) ≠ mean (act false c t) :=
    (Origin.preserves Origin.record c s t n).1
  have f : Made (firstRoute c s t) := active hc (.fire s t hs ht n) false
  have h : Made (secondRoute c s t) :=
    .fire _ _ (active hc hs false) (active hc ht false) ne
  have d : 1 < Origin.depth (secondRoute c s t) := by
    unfold secondRoute act
    split
    next a =>
      rw [if_neg (fun b => n (a.trans b.symm))]
      simp [Origin.depth] <;> omega
    next => simp [Origin.depth] <;> omega
  have q := once_fixed x y (s := R.say (secondRoute c s t)) ⟨_,h,d,rfl⟩
  have e : tag (firstRoute c s t) = tag (secondRoute c s t) :=
    checks (R := fourteen) (l := false) sharp.1 c s t hc hs ht n
  rw [← q,normalize x y _ h,normalize x y _ f,e]

theorem evaluates (R : Reading) {c s t : Th} (hc : Made c) (hs : Made s) (ht : Made t)
    (n : mean s ≠ mean t) :
    Origin.second R (R.say c) (R.say s) (R.say t) ↔
      R.say (firstRoute c s t) = R.say (secondRoute c s t) := by
  unfold firstRoute secondRoute
  rw [act_say R hc (.fire s t hs ht n),say,say,act_say R hc hs,act_say R hc ht]
  exact Iff.rfl

theorem discrepancy (x : By R R.X) (y : By R R.Y) {c s t : Th}
    (hc : Made c) (hs : Made s) (ht : Made t) (n : mean s ≠ mean t) :
    ¬ Origin.second R (R.say c) (R.say s) (R.say t) ↔
      mean c = M.z ∧
      ((s = .x ∧ t = .y ∧ R.say A ≠ R.say C) ∨
       (s = .y ∧ t = .x ∧ R.say B ≠ R.say D)) := by
  rw [evaluates R hc hs ht n,routes x y hc hs ht n]
  constructor
  · intro fail
    by_cases p : mean (.made s t) = mean c
    · have e : firstRoute c s t = .made s t := if_pos p
      rw [e] at fail
      by_cases a : Th.made s t = A
      · cases a
        exact ⟨p.symm,.inl ⟨rfl,rfl,fun k => fail (k.trans (direct x y).1.symm)⟩⟩
      by_cases b : Th.made s t = B
      · cases b
        exact ⟨p.symm,.inr ⟨rfl,rfl,fun k => fail (k.trans (direct x y).2.symm)⟩⟩
      exact (fail (other_fixed x y _ (.fire _ _ hs ht n) a b).symm).elim
    · have e : firstRoute c s t = .made (.made s t) c := if_neg p
      rw [e] at fail
      exact (fail (other_fixed x y _ (.fire _ _ (.fire _ _ hs ht n) hc p)
        (by intro k; cases k) (by intro k; cases k)).symm).elim
  · rintro ⟨z,⟨rfl,rfl,h⟩|⟨rfl,rfl,h⟩⟩
    · have e : firstRoute c .x .y = A := if_pos (show mean A = mean c from z.symm)
      rw [e,(direct x y).1]; exact h
    · have e : firstRoute c .y .x = B := if_pos (show mean B = mean c from z.symm)
      rw [e,(direct x y).2]; exact h

theorem after_one (x : By R R.X) (y : By R R.Y) {c s t : Th}
    (hc : Made c) (hs : Made s) (ht : Made t) (n : mean s ≠ mean t)
    (u : R.S) (d : R.m u ≠ R.m (R.say (firstRoute c s t)))
    (g : BareReturn.Generated R) :
    R.op u (R.say (firstRoute c s t)) = R.op u (R.say (secondRoute c s t)) ∧
    R.op (R.say (firstRoute c s t)) u = R.op (R.say (secondRoute c s t)) u := by
  rw [routes x y hc hs ht n]
  obtain ⟨a,b⟩ := (indistinguishable g x y _).2 u d
  exact ⟨a.symm,b.symm⟩

#print axioms routes
#print axioms evaluates
#print axioms discrepancy
#print axioms after_one
end Reuse
