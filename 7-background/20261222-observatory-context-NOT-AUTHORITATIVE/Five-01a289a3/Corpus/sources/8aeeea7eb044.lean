import JointNine
import ReturnControl

/-! Sharpness for the raw phase model, including controls for dropping
the repeat/triangle test, order sensitivity or the two-record budget. -/
namespace TwistStudy.Memory.Joint
open Return
variable {m : Machine} {A : Dec}

theorem aligned_flat (flat : Table A D) (ok : m.Test) (x : X) :
    ∃ c, Legal A c ∧ Sensitive c ∧
      (∀ w, Visible (home w) (away false (wired false) w)) ∧
      Models c false (wired false) ∧ Capacity m x c 32 ∧
      (∀ n, Capacity m x c n → 32 ≤ n) ∧ ¬ SameLaw c ∧
      actual m x [0,0,1,1] = actual m x [] ∧ ¬ Equivalent c [0,0,1,1] [] := by
  obtain ⟨c,l,p⟩ := (realizations (t := false) flat).2 (wired false)
  have s := (sensitive p).mpr (wired_active _ _)
  refine ⟨c,l,s,aligned _ _,p,(capacity p ok x _).mpr ?_,?_,?_,(same _ ok _ _ _).mpr loop.1,?_⟩
  · rw [mismatch]; exact one_more
  · intro n h
    have k := (capacity p ok x _).mp h
    rw [mismatch] at k
    exact optimal_control.2.2.1 _ k
  · intro eq
    exact Bool.false_ne_true (((exact p ok x s).2.2.2 eq).1)
  · rw [p,(loop.2 false).1,away]; decide

theorem commuting_flat (flat : Table A D) (ok : m.Test) (x : X) :
    ∃ c, Legal A c ∧ Capacity m x c 16 ∧ ¬ Sensitive c ∧ ¬ Equivalent c [0] [] := by
  obtain ⟨c,l,p⟩ := (realizations (t := false) flat).2 passive
  exact ⟨c,l,(capacity p ok x _).mpr inactive.1,
    fun e => inactive.2.2 ((sensitive p).mp e),fun e => inactive.2.1 ((p _ _).mp e)⟩

-- The semidirect rival has a genuine dihedral quotient. Project off
-- the high bit of the second residue, using the control's fibre names.
def rivalIndex (x : X) : E :=
  let w := Control.pack x
  ⟨w.1.val + 4*(w.2.val%2),by omega⟩

theorem rival_projection (w : Path) :
    rivalIndex (actual Control.machine (0,0) w) = away false (wired false) w := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [actual,away,← ih]
    have step : ∀ i u v, rivalIndex ((if i = 0 then Control.machine.P else
        if i = 1 then Control.machine.Q else Control.machine.R) (u,v)) =
        D (wired false i) (rivalIndex (u,v)) := by decide +kernel
    exact step _ _ _

theorem rival_flat (flat : Table A D) :
    ¬ Control.machine.Test ∧ ∃ c, Legal A c ∧ Sensitive c ∧
      Capacity Control.machine (0,0) c 16 ∧ ¬ SameLaw c := by
  obtain ⟨c,l,p⟩ := (realizations (t := false) flat).2 (wired false)
  have s := (sensitive p).mpr (wired_active _ _)
  refine ⟨Control.failure.1,c,l,s,⟨fun w => name (actual Control.machine (0,0) w),?_⟩,?_⟩
  · intro u v e
    have inv (x : X) : state (name x) = x := by
      rcases x with ⟨a,b⟩; revert a b; decide
    have eq := congrArg state e
    simp only [inv] at eq
    exact ⟨eq,(p _ _).mpr (by rw [← rival_projection,← rival_projection,eq])⟩
  · intro eq
    have h := system (wired_active false false)
    obtain ⟨_,f,_⟩ := graph h ((shared_iff h).mp ((law_iff p s).mp eq))
    exact Bool.false_ne_true (forced f).2.2

#print axioms aligned_flat
#print axioms commuting_flat
#print axioms rival_projection
#print axioms rival_flat
end TwistStudy.Memory.Joint
