import Word

/-! No labels on the initial states or on the recorded answers are given.
The first two changes uniquely index the four records. -/
namespace ChangeQuestion.Word
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
open Return Reconstruction Reconstruction.Ask
set_option autoImplicit false
variable {S : Type} (M : Machine Ask S)

def nine (p : S) : Trace :=
  let s1 := M.step X p
  let s2 := M.step Z s1
  let s3 := M.step Y s2
  let s4 := M.step Z s3
  let s5 := M.step Y s4
  let s6 := M.step X s5
  let s7 := M.step Y s6
  (diff M p X Z, diff M s1 Z Y, diff M s2 Y Z, diff M s3 Z Y,
   diff M s4 Y X, diff M s5 X Y, diff M s6 Y X, diff M s7 X Z)

def observed := ∀ p : G, ∃ s, nine M s = target p

theorem native (p : G) : nine After.core p = target p := by
  rcases p with ⟨a,b⟩
  cases a <;> cases b <;> rfl

theorem four :
    target zero = (true,true,false,true,true,false,true,true) ∧
    target gX = (false,true,false,true,false,true,false,false) ∧
    target gZ = (false,false,true,false,true,false,true,false) ∧
    target gXZ = (true,false,true,false,false,true,false,true) := ⟨rfl,rfl,rfl,rfl⟩

def index (s : S) : G := After.recover (After.signal M s)

theorem key_index (h : observed M) (p : G) : ∃ s, index M s = p ∧ nine M s = target p := by
  obtain ⟨s,hs⟩ := h p
  have first : After.signal M s = After.signal After.core p :=
    congrArg (fun t : Trace => (t.1,t.2.1)) (hs.trans (native p).symm)
  exact ⟨s,by rw [index,first,After.left_inverse],hs⟩

/-- Every state is determined by one of the observed records. -/
theorem coordinates (small : Echo.AtMostFour S) (h : observed M) :
    ∃ e : G → S, (∀ p, index M (e p) = p) ∧ (∀ s, e (index M s) = s) ∧
      Fits (fun p => index M (M.step X (e p)))
        (fun p => index M (M.step Z (e p))) (fun p => index M (M.step Y (e p)))
        (fun p => M.answer X (e p)) (fun p => M.answer Z (e p)) (fun p => M.answer Y (e p)) := by
  let e := fun p => Classical.choose (key_index M h p)
  have pick (p) : index M (e p) = p ∧ nine M (e p) = target p :=
    Classical.choose_spec (key_index M h p)
  have surj : Function.Surjective (index M) := fun p => ⟨e p,(pick p).1⟩
  have inj := Echo.injective_of_onto small surj
  have back (s) : e (index M s) = s := inj (pick _).1
  refine ⟨e,fun p => (pick p).1,back,?_⟩
  intro p
  simp only [track,back]
  exact (pick p).2

end ChangeQuestion.Word
#print axioms ChangeQuestion.Word.native
#print axioms ChangeQuestion.Word.four
#print axioms ChangeQuestion.Word.key_index
#print axioms ChangeQuestion.Word.coordinates
