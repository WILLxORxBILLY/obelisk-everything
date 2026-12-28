import Example
set_option autoImplicit false
open Recursive Recursive.Term Presence
namespace Visibility
variable {A I : Type} (D : A → A → Bool) (q : I → Term A)

/-- Even a decoder given the entire array of answers cannot recognize presence. -/
def recordOf (s t : Term A) := pair (extend D q) (old s) (old t)

theorem blind : recordOf D q = pair D := by
  funext s t
  unfold recordOf
  rw [readings,undo,undo]

def hit (s : Term A) := ∃ x, pair D s (atom x) = true

theorem single (s : Term A) : hit (extend D q) (old s) ↔ hit D s := by
  constructor
  · rintro ⟨x,h⟩
    rw [readings,undo] at h
    suffices any : ∀ t, pair D s t = true → hit D s from any _ h
    intro t
    induction t with
    | atom a => exact fun e => ⟨a,e⟩
    | diff t u ht hu =>
      rw [right]
      cases et : pair D s t <;> cases eu : pair D s u <;>
        intro e <;> first | exact ht et | exact hu eu | contradiction
  · rintro ⟨x,h⟩
    refine ⟨.inl x,?_⟩
    rw [readings,undo]
    exact h

def together (s t : Term A) :=
  ∃ x, pair D s (atom x) = true ∧ pair D t (atom x) = true

open Four TwoWorlds

theorem noDecoder (dec : (Term Idx → Term Idx → Bool) → Prop) :
    ¬ ((dec (recordOf Four.D (fun _ : Unit => f)) ↔ present yes (old f)) ∧
        (dec (recordOf Four.D (fun _ : Unit => g)) ↔ present no (old f))) := by
  rw [blind,blind]
  rintro ⟨h,k⟩
  exact opposite.2 (k.mp (h.mpr opposite.1))

def u : Term Idx := atom 9
def v : Term Idx := diff (atom 4) (diff (atom 13) (atom 27))

theorem joint :
    together yes (old u) (old v) ∧ ¬ together no (old u) (old v) := by
  constructor
  · exact ⟨.inr (),rfl,rfl⟩
  · have missed : ∀ t : Idx, ¬ (pair Four.D u (atom t) = true ∧
        pair Four.D v (atom t) = true) := by decide +kernel
    rintro ⟨x,h⟩
    unfold no at h
    rw [readings,readings,undo,undo] at h
    cases x with
    | inl a => exact missed a h
    | inr j =>
      have fail : pair Four.D v g = false := by decide +kernel
      exact Bool.false_ne_true (fail.symm.trans h.2)

end Visibility
#print axioms Visibility.blind
#print axioms Visibility.single
#print axioms Visibility.noDecoder
#print axioms Visibility.joint
