import PrivilegeControls
/-! Allow recoding by arbitrary compound instructions, of any lengths.
No two-program dictionary works exactly on the quaternion histories.
Every lone distinction has a two-letter dictionary. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Privilege
open Joint Return Auxiliary
set_option maxHeartbeats 18000000
variable {m : Machine} {x : X}

def expand (u v : Path) : List Bool → Path
  | [] => []
  | b::w => (if b then u else v) ++ expand u v w
def Binary (m : Machine) (x : X) :=
  ∃ u v, ∀ w, ∃ plan, Joint.actual m x (expand u v plan) = Joint.actual m x w

def sum8 (a b : Auxiliary.Label) : Auxiliary.Label := ⟨(a.val ^^^ b.val)%8,Nat.mod_lt _ (by decide)⟩
def span2 (a b t : Auxiliary.Label) := t = 0 ∨ t = a ∨ t = b ∨ t = sum8 a b

theorem small_span (u v : Path) (plan : List Bool) :
    span2 (label (home u)) (label (home v)) (label (home (expand u v plan))) := by
  have add : ∀ g h, label (gmul g h) = sum8 (label g) (label h) := by decide +kernel
  have closed : ∀ a b t, span2 a b t → span2 a b (sum8 a t) ∧ span2 a b (sum8 b t) :=
    by unfold span2; decide +kernel
  induction plan with
  | nil => exact Or.inl (by rw [expand,home]; decide)
  | cons k w ih =>
    rw [expand,(Joint.append true (wired false) _ _).1,add]
    cases k
    · exact (closed _ _ _ ih).2
    · exact (closed _ _ _ ih).1

theorem no_binary (ok : m.Test) (x : X) : ¬ Binary m x := by
  rintro ⟨u,v,h⟩
  have miss : ∀ a b, ∃ g : G, ¬ span2 a b (label g) := by unfold span2; decide +kernel
  obtain ⟨g,n⟩ := miss (label (home u)) (label (home v))
  obtain ⟨plan,e⟩ := h (spell g)
  have s := small_span u v plan
  rw [(same m ok x _ _).mp e,reach] at s
  exact n s

theorem binary_iff (r : Reuse m x) : Binary m x ↔ Lone m x := by
  constructor
  · exact fun h => (classification r).2.2.mpr (fun ok => no_binary ok x h)
  · intro lone
    obtain ⟨i,h⟩ := (redundancy r).mp lone
    obtain ⟨j,k,e⟩ := (by decide : ∀ i : Key, ∃ j k : Key, ∀ a : Key, a ≠ i → a = j ∨ a = k) i
    refine ⟨[j],[k],fun w => ?_⟩
    obtain ⟨v,n,q⟩ := h w
    have spell2 (u : Path) (p : i ∉ u) : ∃ plan, expand [j] [k] plan = u := by
      induction u with
      | nil => exact ⟨[],rfl⟩
      | cons a u ih =>
        simp only [List.mem_cons,not_or] at p
        obtain ⟨plan,rfl⟩ := ih p.2
        rcases e a (Ne.symm p.1) with rfl|rfl
        · exact ⟨true::plan,rfl⟩
        · exact ⟨false::plan,rfl⟩
    obtain ⟨plan,rfl⟩ := spell2 v n
    exact ⟨plan,q⟩

theorem rank (r : Reuse m x) :
    (¬ Binary m x ↔ Essential m x) ∧ (¬ Binary m x ↔ m.Regular) := by
  rw [binary_iff r,(classification r).2.2,essential_iff r,m.regular_iff]
  simp

#print axioms small_span
#print axioms no_binary
#print axioms binary_iff
#print axioms rank
end TwistStudy.Memory.Privilege
