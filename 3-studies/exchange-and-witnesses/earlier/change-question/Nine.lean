import Labels
import Prefix
import Balance
import Rigidity

/-! The observation is only that all four eight-bit records occur on
the single word XZYZYXYXZ. Each test reads before updating. -/
namespace ChangeQuestion.Word
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
open Return Reconstruction Reconstruction.Ask
set_option autoImplicit false

private theorem remove_flip (u v k : Bool) (h : u = xor v k) : xor u k = v :=
  by rw [h]; cases v <;> cases k <;> rfl

theorem calibrated (A B C : Move) (a b c : Bit) (h : Fits A B C a b c) :
    ∃ k : Bool, Exact A B C (fun p => xor (a p) k)
      (fun p => xor (b p) k) (fun p => xor (c p) k) := by
  obtain ⟨pa,pb,pc,f,raw⟩ := prefix_data A B C a b c h
  obtain ⟨k,hk⟩ := balance A B C a b c f pa pb pc raw
  refine ⟨k,rigidity _ _ _ _ _ _ pa pb pc ?_⟩
  intro p
  have hp := raw p
  rw [hk p] at hp
  obtain ⟨h1,h2,h3,h4,h5,h6,h7,h8,h9⟩ := hp
  simp only [Bool.xor_false]
  exact ⟨remove_flip _ _ _ h1,remove_flip _ _ _ h2,remove_flip _ _ _ h3,
    remove_flip _ _ _ h4,remove_flip _ _ _ h5,remove_flip _ _ _ h6,
    remove_flip _ _ _ h7,remove_flip _ _ _ h8,remove_flip _ _ _ h9⟩

/-- No assumed orientation, injectivity, repeatability, action law,
charge table or common identification between different experiments. -/
theorem nine_questions {S : Type} (M : Machine Ask S)
    (small : Echo.AtMostFour S) (h : observed M) :
    Bijective (index M) ∧ ∃ k : Bool, ∀ q s,
      M.answer q s = xor (chiB (charge q) (index M s)) k ∧
      index M (M.step q s) = add (index M s) (charge q) := by
  obtain ⟨e,front,back,fit⟩ := coordinates M small h
  obtain ⟨k,rules⟩ := calibrated _ _ _ _ _ _ fit
  have onto : Function.Surjective (index M) := fun p => ⟨e p,front p⟩
  refine ⟨⟨Echo.injective_of_onto small onto,onto⟩,k,?_⟩
  have undo (i j : Bool) (eq : xor i k = j) : i = xor j k := by
    rw [← eq]; cases i <;> cases k <;> rfl
  intro q s
  obtain ⟨t,rfl⟩ : ∃ p, e p = s := ⟨_,back s⟩
  rw [front]
  obtain ⟨ax,bz,cy,ha,hb,hc⟩ := rules t
  have nativeRows (v : G) : chiB (charge X) v = x v ∧ chiB (charge Z) v = z v ∧
      chiB (charge Y) v = y v ∧ add v (charge X) = (v.1,!v.2) ∧
      add v (charge Z) = (!v.1,v.2) ∧ add v (charge Y) = (!v.1,!v.2) := by
    revert v; decide +kernel
  obtain ⟨xx,zz,yy,tx,tz,ty⟩ := nativeRows t
  cases q
  · rw [xx,tx]; exact ⟨undo _ _ ha,ax⟩
  · rw [zz,tz]; exact ⟨undo _ _ hb,bz⟩
  · rw [yy,ty]; exact ⟨undo _ _ hc,cy⟩

end ChangeQuestion.Word
#print axioms ChangeQuestion.Word.calibrated
#print axioms ChangeQuestion.Word.nine_questions
