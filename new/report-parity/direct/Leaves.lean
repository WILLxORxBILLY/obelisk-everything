import ReturnTest
import SignedMin

/-! Exact effect of losing either leaf distinction, and the signed
minimum when a single equality fails despite both seed actors. -/
namespace Reuse
open TwoIsForced TwoIsForced.Reading SeedActors SeedSteps Direct SignedMin
set_option autoImplicit false
variable {R : Reading}

/-- A made copy of either original answer already suffices. -/
theorem leaf_copy (x : By R R.X) (y : By R R.Y) {u v : Th}
    (h : Made (.made u v)) (e : R.say (.made u v) = R.X ∨ R.say (.made u v) = R.Y) :
    SeedSteps.Two R := by
  have n : R.m R.X ≠ R.m R.Y := by rw [R.mX,R.mY]; decide
  have reach {a b : Th} (ha : Made a) (hb : Made b) (p : 0 < Origin.depth a ∨ 0 < Origin.depth b)
      (ea : R.say a = R.X) (eb : R.say b = R.Y) : SeedSteps.Two R := by
    have m : mean a ≠ mean b := by rw [← R.say_mean a ha,← R.say_mean b hb,ea,eb]; exact n
    refine ⟨(two_returns x y).1.mpr ⟨_,.fire _ _ ha hb m,?_,?_⟩,
      (two_returns x y).2.mpr ⟨_,.fire _ _ hb ha m.symm,?_,?_⟩⟩
    · simp only [Origin.depth]; omega
    · rw [say,ea,eb]; rfl
    · simp only [Origin.depth]; omega
    · rw [say,ea,eb]; rfl
  have d : 0 < Origin.depth (.made u v) := Nat.zero_lt_succ _
  rcases e with p|p
  · exact reach h .y (.inl d) p rfl
  · exact reach .x h (.inr d) rfl p

theorem leaves_split (x : By R R.X) (y : By R R.Y) (fail : ¬ SeedSteps.Two R) :
    Split R (.x,false) ∧ Split R (.y,false) := by
  have a := Made.fire _ _ .x positive.2.1 (by decide)
  have b := Made.fire _ _ .y positive.1 (by decide)
  exact ⟨⟨_,_,b,.x,rfl,rfl,fun e => fail (leaf_copy x y b (.inl e))⟩,
    ⟨_,_,a,.y,rfl,rfl,fun e => fail (leaf_copy x y a (.inr e))⟩⟩

theorem nine (x : By R R.X) (y : By R R.Y) (keep : Retains R) (fail : ¬ SeedSteps.Two R) :
    Reaches R (Label ⊕ M) := by
  obtain ⟨s,t⟩ := leaves_split x y fail
  have z : ∃ b, Split R (.z,b) := by
    by_cases a : Forward R
    · exact ⟨true,(SignedMin.reverse (R := R) (fun b => fail ⟨a,b⟩)).2⟩
    · exact ⟨false,(SignedMin.forward a).2⟩
  obtain ⟨b,u⟩ := z
  apply SignedMin.count keep (fun i => (i,if i = .z then b else false))
  · exact fun _ _ e => congrArg Prod.fst e
  · intro i
    cases i
    · exact s
    · exact t
    · exact u

#print axioms leaf_copy
#print axioms leaves_split
#print axioms nine
end Reuse
