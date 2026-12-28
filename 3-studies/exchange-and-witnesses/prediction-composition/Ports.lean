import Obelisk.Recovery
namespace Ports
def left (b c : Bool) := b && c
def right (a c : Bool) := a && !c
def solves (f g h : Bool → Bool) (a b c : Bool) : Prop :=
  a = f (left b c) ∧ b = g (right a c) ∧ c = h false

theorem single (f g h : Bool → Bool) :
    ∃ a b c, solves f g h a b c ∧ ∀ x y z, solves f g h x y z → x=a ∧ y=b ∧ z=c := by
  cases e : h false
  · refine ⟨f false,g (f false),false,by simp [solves,left,right,e],?_⟩
    rintro x y z ⟨hx,hy,hz⟩
    rw [e] at hz
    subst z
    simp [left] at hx
    simp [right,hx] at hy
    exact ⟨hx,hy,rfl⟩
  · refine ⟨f (g false),g false,true,by simp [solves,left,right,e],?_⟩
    rintro x y z ⟨hx,hy,hz⟩
    rw [e] at hz
    subst z
    simp [right] at hy
    simp [left,hy] at hx
    exact ⟨hx,hy,rfl⟩

-- a is the public output at A in copy 0, b at B in copy 1.
-- The opposite output in each copy is clamped to zero.
theorem crossed : ¬ ∃ a b : Bool, a = left b true ∧ b = !(right a false) := by
  decide

-- Local impossibility of replaying the crossing without the other input.
theorem lost : ¬ ∃ d : {v // ∃ p : Bool × Bool, p.1 = v} → Bool,
    ∀ p : Bool × Bool, d ⟨p.1,p,rfl⟩ = p.2 := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres
    (fun p : Bool × Bool => p.1) (fun p => p.2)).mp h (false,false) (false,true) rfl
  cases e

-- Two histories can be solutions of the same deterministic local intervention
-- iff at each lab identical incoming records demand identical outgoing records.
theorem pair {J R S : Type} (x y : J → R) (a b : J → S) :
    (∃ f : J → R → S, (∀ j, f j (x j) = a j) ∧ (∀ j, f j (y j) = b j)) ↔
    ∀ j, x j = y j → a j = b j := by
  constructor
  · rintro ⟨f,h,k⟩ j e
    exact (h j).symm.trans ((congrArg (f j) e).trans (k j))
  · intro h
    classical
    refine ⟨fun j r => if r = x j then a j else b j, fun j => by simp, ?_⟩
    intro j
    by_cases e : y j = x j
    · simp [e,h j e.symm]
    · simp [e]
#print axioms single
#print axioms crossed
#print axioms lost
#print axioms pair
end Ports
