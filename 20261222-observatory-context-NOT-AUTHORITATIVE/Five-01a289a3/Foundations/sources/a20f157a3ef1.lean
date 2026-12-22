import FieldLoss

/-! Tie field coherence, the exact size of the probe menu and the
stored-value control back to legal rank-one transports. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Auxiliary.Back
open Joint Return Circuit.Routes
variable {m : Machine} {c : Kit} {A : Dec}

def Passes (m : Machine) (x y : X) (c : Kit) (ws : List Path) :=
  ∃ d, Resolved m x c (feed m x d false) ∧ Keeps m d y ws

theorem classification (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (ok : m.Test) (x y : X)
    (legal : Legal A c) (a : Sensitive c) :
    (Passes m x y c sample ↔ SameLaw c) ∧
    (Passes m x y c sample ↔ Effect m x c) ∧
    (Passes m x y c sample → Least m x c 16 ∧ Table A H ∧ Matches f twist ∧ Changes f d i) ∧
    (¬ Passes m x y c sample → Least m x c 32) := by
  obtain ⟨t,table⟩ := available f hf d hd oddD i l ha
  obtain ⟨s,p⟩ := (realizations table).1 c legal
  obtain ⟨_,e,h,j,k,_⟩ := selection f hf d hd oddD i l ha ok x legal a
  have r : Passes m x y c sample ↔ SameLaw c := criterion p a ok x y
  exact ⟨r,r.trans (e.trans h).symm,fun u => j (h.mpr (r.mp u)),
    fun n => (k (fun u => n (r.mpr (h.mp u)))).1⟩

theorem exists_iff (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (ok : m.Test) (x y : X) :
    (∃ kit, Legal A kit ∧ Sensitive kit ∧ Passes m x y kit sample) ↔ Matches f twist := by
  constructor
  · rintro ⟨kit,h,a,k⟩
    exact ((classification f hf d hd oddD i l ha ok x y h a).2.2.1 k).2.2.1
  · intro e
    obtain ⟨kit,h,k⟩ := (possible_effect f hf d hd oddD i l ha ok x).mpr e
    have a : Sensitive kit := by
      obtain ⟨u,v,q⟩ := k
      refine ⟨u,v,fun r => ?_⟩
      obtain ⟨_,_,n⟩ := q (u++v) r
      exact n rfl
    exact ⟨kit,h,a,(classification f hf d hd oddD i l ha ok x y h a).2.1.mpr k⟩

-- Every proposed shorter list fails, including lists using longer words.
theorem minimum (ok : m.Test) (x : X) (ws : List Path) (len : ws.length < sample.length) :
    ∃ A c, Decorates zero tt 0 0 A ∧ Legal A c ∧ Sensitive c ∧ ¬ SameLaw c ∧
      ∀ y, Passes m x y c ws := by
  obtain ⟨A,c,d,h,l,a,bad,res,e⟩ := five_fail ok x ws (by
    rw [show sample.length = 6 by decide] at len; omega)
  obtain ⟨t,table⟩ := available zero controls.1 tt (by unfold Central; decide) (by decide) 0 0 h
  obtain ⟨s,p⟩ := (realizations table).1 c l
  have form := (must_read p a bad ok d false res).2.1
  exact ⟨A,c,h,l,a,bad,fun y => ⟨d,res,fun w k => retain ok form y w false (e w k y)⟩⟩

-- Both histories end at x. Prepare the same field probe after either
-- history. One local basis change on the boundary gives perfect
-- discrimination. With no change, every field-only plan is blind.
theorem zero_feedback (ok : m.Test) :
    ∃ A c, Decorates zero tt 0 0 A ∧ Table A D ∧ Legal A c ∧ Sensitive c ∧ ¬ SameLaw c ∧
      ∀ x, let recorded := fun w => basis (feed m x countStep false w)
        Least m x c 32 ∧ Resolved m x c (feed m x countStep false) ∧
        Joint.actual m x [0,0,1,1] = Joint.actual m x [] ∧ ¬ Equivalent c [0,0,1,1] [] ∧
        (∀ (Y : Matrix X) (plan : Plan X),
          observeAll idle (product Y (recorded [])) plan =
          observeAll idle (product Y (recorded [0,0,1,1])) plan) ∧
        (∃ w ∈ sample, x ≠ Joint.actual m x w ∧
          test m countStep x w (mix.op (recorded [])) = 1 ∧
          test m countStep x w (mix.op (recorded [0,0,1,1])) = 0) := by
  obtain ⟨A,c,h,flat,l,a,p,bad,r⟩ := flat_control ok
  refine ⟨A,c,h,flat,l,a,bad,fun x => ?_⟩
  obtain ⟨sz,_,res,eq,e,n⟩ := r x
  obtain ⟨w,k,ne,_,_,_,read⟩ := forced_response p a bad ok res x
  simp only [e]
  exact ⟨sz,res,eq,n,idle_hidden, w,k,ne,read false,read true⟩

#print axioms classification
#print axioms exists_iff
#print axioms minimum
#print axioms zero_feedback
#print axioms realized
end TwistStudy.Memory.Auxiliary.Back
