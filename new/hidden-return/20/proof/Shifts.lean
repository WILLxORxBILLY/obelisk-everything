import Std
set_option autoImplicit false
namespace Shift
-- Words are built by prepending the next executed letter.
variable {A X : Type}
def fold {Y : Type} (e : Y) (f : A → Y → Y) : List A → Y
| [] => e
| a::w => f a (fold e f w)

-- Exact test for the presence of an odd phase above identity.
-- hret expresses the cancellation of the grade by a word with the same grade.
-- hpar is the scalar parity rule (the commuting correction is even).
theorem descent (e : X) (step : A → X → X) (q : A → Bool)
    (hret : ∀ u v, fold e step u = fold e step v → fold e step (u ++ v) = e)
    (hpar : ∀ u v, fold false (fun a => xor (q a)) (u ++ v) =
      xor (fold false (fun a => xor (q a)) u) (fold false (fun a => xor (q a)) v)) :
    (∀ w, fold e step w = e → fold false (fun a => xor (q a)) w = false) ↔
    (∃ f : X → Bool, ∀ w, f (fold e step w) = fold false (fun a => xor (q a)) w) := by
  classical
  constructor
  · intro h
    refine ⟨fun x => decide (∃ w, fold e step w = x ∧ fold false (fun a => xor (q a)) w = true), ?_⟩
    intro v
    cases hv : fold false (fun a => xor (q a)) v with
    | false =>
      apply decide_eq_false
      rintro ⟨u,eq,hu⟩
      have hp := h _ (hret u v eq)
      rw [hpar, hu, hv] at hp
      contradiction
    | true => exact decide_eq_true ⟨v,rfl,hv⟩
  · rintro ⟨f,he⟩ w hw
    rw [← he,hw]
    exact he []

-- Two anticommuting involutions and a third on their sum, here in
-- ordered binary coordinates. Feed (1,0),(0,1),(1,1),blank in that order.
abbrev State := Bool × Bool × Nat
def act (x y : Bool) (s : State) : State :=
  (xor x s.1,xor y s.2.1,
   (s.2.2 + (if x && y then 1 else 0) + (if y && s.1 then 2 else 0)) % 4)
def bank (s : State) := act true true (act false true (act true false s))
theorem opposite : act true false (act false true (false,false,0)) = (true,true,0) ∧
    act false true (act true false (false,false,0)) = (true,true,2) := by decide
theorem quarter : let s := (false,false,0)
                  bank s = (false,false,1) ∧ bank (bank s) = (false,false,2) ∧
                  bank (bank (bank s)) = (false,false,3) ∧
                  bank (bank (bank (bank s))) = s := by decide
#print axioms descent
#print axioms opposite
#print axioms quarter
end Shift
