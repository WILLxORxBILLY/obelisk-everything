import End
set_option autoImplicit false
namespace Continuation
variable {X : Type} [Mul X] {v : X → Bool}

-- A single fixed output cannot say whether one more change is available.
-- The same statement works with a one-sided requirement on the negative bit.
theorem oneStep (m : Model v) {c : X}
    (h : ∀ x, v (x*c)=false → Terminal x) : ∀ x : X, Terminal x := by
  obtain ⟨z,s⟩ := universal m (h c (m.quiet c))
  exact fun x => h x (by rw [z.2,s])

-- A positive direct report at a given state can itself be an admissible
-- positive comparison and still leave no infinite changing path.
-- This statement uses live for the *unrestricted* changes of End.
theorem quietAfterSecond (m : Model v) {c x : X} (h : Reports v c) (l : Live x) :
    v (x*c)=true ∧ x≠x*c ∧ ¬ Live (x*c) ∧ v (x*c*c)=false := by
  obtain ⟨e,d,_,_⟩ := twoSteps m h l
  exact ⟨(h x).mpr l,e.1,d,Bool.eq_false_iff.mpr (fun p => d ((h _).mp p))⟩

-- A conditional guard on chosen genuine steps. No arithmetic is needed.
variable {Y : Type} {R : Y → Y → Prop}
def Stream (R : Y → Y → Prop) (x : Y) :=
  ∃ f : Nat → Y, f 0=x ∧ ∀ n, R (f n) (f (n+1))
def Possible (R : Y → Y → Prop) (x : Y) := ∃ y, R x y

theorem restart {x : Y} (h : Stream R x) :
    ∃ y, R x y ∧ Stream R y := by
  obtain ⟨f,rfl,H⟩ := h
  exact ⟨f 1,H 0,fun n => f (n+1),rfl,fun n => H (n+1)⟩

-- The unique largest set of states with an internal successor everywhere.
theorem support (K : Y → Prop)
    (step : ∀ x, K x → ∃ y, R x y ∧ K y) : ∀ x, K x → Stream R x := by
  have nxt (a : Subtype K) : ∃ b : Subtype K, R a.val b.val := by
    obtain ⟨b,hb,k⟩ := step a a.property
    exact ⟨⟨b,k⟩,hb⟩
  intro x hx
  let f : Nat → Subtype K := fun n =>
    Nat.rec (motive := fun _ => Subtype K) ⟨x,hx⟩ (fun _ a => Classical.choose (nxt a)) n
  exact ⟨fun n => (f n).val,rfl,fun n => Classical.choose_spec (nxt (f n))⟩

-- A state in the largest set can encounter a forced end precisely when
-- some permitted step from a reachable state leaves it.
inductive Path (R : Y → Y → Prop) : Y → Y → Prop where
  | nil (x) : Path R x x
  | add {x y z} : Path R x y → R y z → Path R x z

theorem extendPath {x : Y} (h : Stream R x)
    (safe : ∀ y z, Path R x y → Stream R y → R y z → Stream R z) :
    ∀ y, Path R x y → Possible R y := by
  have all (y) (p : Path R x y) : Stream R y := by
    induction p with
    | nil => exact h
    | add a b ih => exact safe _ _ a ih b
  intro y p
  obtain ⟨z,e,_⟩ := restart (all y p)
  exact ⟨z,e⟩

theorem converse {x : Y} (h : ∀ y, Path R x y → Possible R y) :
    ∀ y, Path R x y → Stream R y := by
  apply support (Path R x)
  intro y p
  obtain ⟨z,e⟩ := h y p
  exact ⟨z,e,Path.add p e⟩

theorem exactGuard {x : Y} (h : Stream R x) :
    (∀ y, Path R x y → Possible R y) ↔
    (∀ y z, Path R x y → Stream R y → R y z → Stream R z) := by
  exact ⟨fun a _ _ p _ e => converse a _ (Path.add p e),extendPath h⟩

#print axioms oneStep
#print axioms exactGuard
end Continuation
