import RawCancellation

/-! Four slots are forced over the initial visible value. A translation
carries the four different states into each remaining fibre. -/
namespace TwistStudy.Memory.React.Formation.Raw
open Return Joint Privilege Circuit
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

theorem fourth (r : Tests f x) : ∃ y : Reach f x, Base y ∧ y ≠ o ∧ y ≠ T o ∧ y ≠ U o := by
  apply Classical.byContradiction
  intro no
  have small {y : Reach f x} (p : Base y) : y = o ∨ y = T o ∨ y = U o := by
    by_cases a : y = o
    · exact .inl a
    by_cases b : y = T o
    · exact .inr (.inl b)
    exact .inr (.inr (Classical.byContradiction fun k => no ⟨y,p,a,b,k⟩))
  have a := (stays r (y := o) rfl).1
  have b := (stays r a).1
  have t : T (T o) = U o := by
    rcases small b with h|h|h
    · rcases small (stays r a).2.1 with e|e|e
      · exact False.elim ((r.tri (T o)).2.2 (h.trans e.symm))
      · exact False.elim ((r.tri (T o)).2.1 e)
      · exact False.elim ((r.tri o).1 (keep r [1,0,2] _ _ e))
    · exact False.elim ((r.tri (T o)).1 h)
    · exact h
  have c : T (T (T o)) = o := by
    rcases small (stays r b).1 with h|h|h
    · exact h
    · exact False.elim ((r.tri o).2.1 (t.symm.trans (keep r [0,1,2] _ _ h)))
    · exact False.elim ((r.tri (T (T o))).1 (h.trans t.symm))
  exact no_three r (congrArg T c) (fun _ p n =>
    ((small p).resolve_left n).imp_right fun h => .inl (h.trans t.symm))

theorem all_slots (r : Tests f x) (y : X) : ∃ w, run f x w = y := by
  obtain ⟨d,p,da,db,dc⟩ := fourth r
  obtain ⟨a,b,_⟩ := stays r (y := o) rfl
  have shift : ∃ w, ∀ z : Reach f x, Base z → (play w z).val.1 = y.1 := by
    by_cases e : x.1 = y.1
    · exact ⟨[],fun z q => Eq.trans q e⟩
    obtain ⟨i,h⟩ := (by decide +kernel : ∀ a b : V, a ≠ b → ∃ i, xor a (key i) = b) _ _ e
    exact ⟨[i],fun z q => (r.vis i z).trans (by rw [show z.val.1 = x.1 from q,h])⟩
  obtain ⟨w,h⟩ := shift
  have sep {i j : Reach f x} (l : Base i) (k : Base j) (n : i ≠ j) :
      (play w i).val.2 ≠ (play w j).val.2 :=
    fun e => n (keep r w _ _ (Subtype.ext (Prod.ext ((h i l).trans (h j k).symm) e)))
  have out {i : Reach f x} (l : Base i) (e : y.2 = (play w i).val.2) :
      ∃ w, run f x w = y := by
    obtain ⟨u,g⟩ := (play w i).property
    exact ⟨u,g.trans (Prod.ext (h i l) e.symm)⟩
  have q : ∀ a b c d y : V, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      y = a ∨ y = b ∨ y = c ∨ y = d := by decide +kernel
  have e : Base o := rfl
  rcases q _ _ _ _ y.2 (sep e a (r.tri o).1.symm) (sep e b (r.tri o).2.1.symm)
    (sep e p da.symm) (sep a b (r.tri o).2.2) (sep a p db.symm) (sep b p dc.symm) with l|l|l|l
  · exact out e l
  · exact out a l
  · exact out b l
  · exact out p l

theorem covers (r : Tests f x) (i : Key) : Covers (f i) (key i) := by
  refine ⟨fun y => r.vis i ⟨y,all_slots r y⟩,fun y z e => ?_,fun y => ?_⟩
  · exact congrArg Subtype.val (cancel r i ⟨y,all_slots r y⟩ ⟨z,all_slots r z⟩ (Subtype.ext e))
  · obtain ⟨z,e⟩ := surj (cancel r i) ⟨y,all_slots r y⟩
    exact ⟨z.val,congrArg Subtype.val e⟩

#print axioms fourth
#print axioms all_slots
#print axioms covers
end TwistStudy.Memory.React.Formation.Raw
