import Std
set_option autoImplicit false
namespace Birth
variable {X : Type}

-- X consists only of present items. A relation already omits any
-- comparisons whose occurrence is to be tested.
def Stable (R : X → X → X → Prop) (T : X → Prop) :=
  ∀ a b c, R a b c → T a → T b → T c

inductive Builds (R : X → X → X → Prop) : (X → Prop) → Prop where
  | done (S) : (∀ x, S x) → Builds R S
  | add (S) (a b c : X) : R a b c → S a → S b → ¬S c →
      Builds R (fun x => S x ∨ x = c) → Builds R S

def Cut (R : X → X → X → Prop) (S : X → Prop) :=
  ∃ T, (∀ x, S x → T x) ∧ Stable R T ∧ ∃ z, ¬ T z

theorem blocks {R : X → X → X → Prop} {S : X → Prop} (h : Builds R S) :
    ¬ Cut R S := by
  induction h with
  | done S all =>
    rintro ⟨T,i,_,x,no⟩
    exact no (i x (all x))
  | add S a b c r ha hb _ _ ih =>
    rintro ⟨T,i,k,z⟩
    apply ih
    refine ⟨T,?_,k,z⟩
    rintro x (hx|rfl)
    · exact i x hx
    · exact k _ _ _ r (i a ha) (i b hb)

theorem unblocked (R : X → X → X → Prop) (m : Nat)
    (pending : List X) (len : pending.length ≤ m) (S : X → Prop)
    (cover : ∀ x, ¬S x → x ∈ pending) (ok : ¬ Cut R S) : Builds R S := by
  classical
  induction m generalizing pending S with
  | zero =>
    apply Builds.done
    intro x
    apply Classical.byContradiction
    intro h
    have a := cover x h
    have e : pending=[] := List.length_eq_zero_iff.mp (by omega)
    simp [e] at a
  | succ m ih =>
    by_cases h : ∀ x, S x
    · exact Builds.done S h
    have k : ¬Stable R S := by
      intro stable
      exact ok ⟨S,fun _ p => p,stable,Classical.not_forall.mp h⟩
    unfold Stable at k
    obtain ⟨a,k⟩ := Classical.not_forall.mp k
    obtain ⟨b,k⟩ := Classical.not_forall.mp k
    obtain ⟨c,k⟩ := Classical.not_forall.mp k
    obtain ⟨r,k⟩ := Classical.not_imp.mp k
    obtain ⟨ha,k⟩ := Classical.not_imp.mp k
    obtain ⟨hb,hc⟩ := Classical.not_imp.mp k
    apply Builds.add S a b c r ha hb hc
    apply ih (pending.erase c)
    · rw [List.length_erase_of_mem (cover c hc)]
      omega
    · intro z hz
      have ne : z ≠ c := fun e => hz (.inr e)
      exact (List.mem_erase_of_ne ne).mpr (cover z fun g => hz (.inl g))
    · rintro ⟨T,i,s,n⟩
      exact ok ⟨T,fun x hx => i x (.inl hx),s,n⟩

theorem exactCut (R : X → X → X → Prop) (S : X → Prop)
    (items : List X) (all : ∀ x, x ∈ items) :
    Builds R S ↔ ¬Cut R S :=
  ⟨blocks,unblocked R items.length items (Nat.le_refl _) S (fun x _ => all x)⟩

#print axioms exactCut
end Birth
