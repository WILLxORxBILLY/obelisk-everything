import Universal

/-! The smaller two exact tests use the same transfer on legal trees. -/
namespace RightTable
open TwoIsForced TwoIsForced.Reading BareReturn
set_option autoImplicit false
variable {R : Reading}

theorem signed (s : Th) : signReading.say s = (mean s, rd s) := by
  induction s with
  | x | y => rfl
  | made a b i j => rw [say,i,j]; rfl

def built : Th → Bool
  | .x | .y => false
  | .made _ _ => true

theorem marked (s : Th) : signAndMade.say s = (mean s, rd s, built s) := by
  induction s with
  | x | y => rfl
  | made a b i j => rw [say,i,j]; rfl

theorem six_iff (g : Generated R) (k : R.KeepsSecond) :
    R.Carries ↔ Factors R (Same signReading) := by
  refine ⟨?_,fun h => transfer (l := false) g h
    (checks (R := signReading) (l := false) the_sign_meets_them.1)⟩
  intro h s t hs ht p
  unfold Same at p
  rw [signed,signed] at p
  exact read_alike h k s t hs ht (congrArg Prod.fst p) (congrArg Prod.snd p)

theorem eight_iff (g : Generated R) :
    R.Carries ∧ R.CarriesFirst ↔ Factors R (Same signAndMade) := by
  refine ⟨?_,fun h =>
    ⟨transfer (l := false) g h (checks (R := signAndMade) (l := false) it_meets_both.1),
     transfer (l := true) g h (checks (R := signAndMade) (l := true) it_meets_both.2.1)⟩⟩
  intro h s t hs ht p
  unfold Same at p
  rw [marked,marked] at p
  have a : mean s = mean t := congrArg Prod.fst p
  have b : rd s = rd t := congrArg (fun z : M × Bool × Bool => z.2.1) p
  have d : built s = built t := congrArg (fun z : M × Bool × Bool => z.2.2) p
  cases s <;> cases t <;> first | rfl | contradiction |
    exact made_things_alike h.1 h.2 _ _ _ _ hs ht a b

theorem fourteen_iff (g : Generated R) : R.Carries ↔ Factors R (Same fourteen) := by
  exact ⟨fun h u v a b p => (right_iff g).mp h u v a b ((joint_iff u v).mpr p),
         fun f => (right_iff g).mpr fun u v a b p => f u v a b ((joint_iff u v).mp p)⟩

/-- Every failure of the relevant test has witnesses on legal trees. -/
theorem separates {A : Reading} (h : ¬ Factors R (Same A)) :
    ∃ s t, Made s ∧ Made t ∧ A.say s = A.say t ∧ R.say s ≠ R.say t := by
  apply Classical.byContradiction
  intro z
  exact h (fun s t hs ht e => Classical.byContradiction fun n => z ⟨s,t,hs,ht,e,n⟩)

#print axioms signed
#print axioms marked
#print axioms six_iff
#print axioms eight_iff
#print axioms fourteen_iff
#print axioms separates
end RightTable
