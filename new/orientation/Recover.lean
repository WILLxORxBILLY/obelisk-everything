import Oriented
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Oriented
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {a b u v : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "R" => rot D

include sym diag
theorem apart (h : B a b = true) : ¬ Row D a b := by
  intro e
  have m := e a
  rw [pairD_self D sym diag,h] at m
  contradiction

theorem head (h : B a b = true) (e : Same D (R u v) (R a b)) :
    Row D v (R a b u) ∧ Row D (u +ₒ v) (R a b v) ∧ Row D u (R a b (u +ₒ v)) := by
  obtain ⟨l,m,r⟩ := cycle D sym diag (must_hit D sym diag h e)
  exact ⟨fun z => (congrArg (B z) l.symm).trans (e u z),
         fun z => (congrArg (B z) m.symm).trans (e v z),
         fun z => (congrArg (B z) r.symm).trans (e _ z)⟩

-- The old product and any one of the three marked profiles determine the rest.
theorem recover (h : B a b = true) (e : Same D (R u v) (R a b)) :
    (Row D (u +ₒ v) (a +ₒ b) ↔ slots D u v a b) ∧
    (Row D u (a +ₒ b) ↔ slots D u v (a +ₒ b) a) ∧
    (Row D v (a +ₒ b) ↔ slots D u v b (a +ₒ b)) := by
  obtain ⟨i,j,k⟩ := cycle D sym diag h
  obtain ⟨l,m,r⟩ := head D sym diag h e
  have move := @respects _ D sym _ (keepsRot D sym diag a b)
  have carry {z} (w : Row D u z) : Row D v (R a b z) :=
    fun t => (l t).trans (move w t)
  refine ⟨⟨fun f => ?_,fun g z => ?_⟩,⟨fun f => ?_,fun g => g.1⟩,⟨fun f => ?_,fun g => g.2⟩⟩
  · have g : Row D u a := fun t => (r t).trans ((move f t).trans (congrArg (B t) k))
    exact ⟨g,by simpa only [i] using carry g⟩
  · rw [Routing.addR,Routing.addR,g.1,g.2]
  · exact ⟨f,by simpa only [k] using carry f⟩
  · have g : Row D (u +ₒ v) a := fun t => (m t).trans ((move f t).trans (congrArg (B t) k))
    exact ⟨fun t => (r t).trans ((move g t).trans (congrArg (B t) i)),f⟩

-- There is no product-only *equivariant* way to designate a start.
-- This is a conditional symmetry test. It makes no assumption about named choices.
theorem no_fixed_start (h : B a b = true) (e : Same D (R u v) (R a b)) :
    ¬ Row D (R a b u) u := by
  intro f
  have g := (head D sym diag h e).1
  exact apart D sym diag (must_hit D sym diag h e) (fun t => ((g t).trans (f t)).symm)

-- The two alternatives in the same operator fibre are different, and the
-- slot of the new expression is exactly the distinction between them.
theorem both (h : B a b = true) :
    (Same D (R (a +ₒ b) a) (R a b) ∧ Same D (R b (a +ₒ b)) (R a b)) ∧
    ¬ Row D (a +ₒ b) b ∧ ¬ Row D a (a +ₒ b) ∧ ¬ Row D a b := by
  have s := phases D sym diag h
  refine ⟨⟨by rw [← s.1]; intro _ _; rfl,by rw [← s.2]; intro _ _; rfl⟩,
    apart D sym diag ?_,apart D sym diag ?_,apart D sym diag h⟩
  · rw [Routing.add,h,pairD_self D sym diag];rfl
  · rw [Routing.addR,h,pairD_self D sym diag];rfl

-- Even an all-positive target orbit need not leave a cumulative operator trace.
-- Three calls bring b back and the fixed word acts as T_b. Six restore everything.
theorem lap (h : B a b = true) (x : P n) :
    let p := a +ₒ b
    (T a b = p ∧ T b p = a ∧ T p a = b) ∧
    (B a b = true ∧ B b p = true ∧ B p a = true) ∧
    run D x [a,b,p] = T b x ∧ run D x [a,b,p,a,b,p] = x := by
  have g := (pairD_symm D sym b a).trans h
  have j : B b (a +ₒ b) = true := by rw [Routing.addR,g,pairD_self D sym diag];rfl
  have k : B (a +ₒ b) a = true := by rw [Routing.add,g,pairD_self D sym diag];rfl
  have f : T b a = a +ₒ b := by rw [turnProfile,ite_eq_left g]
  have three (z : P n) : T (a +ₒ b) (T b (T a z)) = T b z := by
    rw [← f,← cross D sym diag b a,show T a (T a z) = z from Consequences.cancellation D sym diag a z]
  refine ⟨⟨by rw [turnProfile,ite_eq_left h,Activity.comm],
    by rw [turnProfile,ite_eq_left j,undo],
    by rw [turnProfile,ite_eq_left k,Activity.cancel]⟩,⟨h,j,k⟩,three x,?_⟩
  change T (a +ₒ b) (T b (T a (T (a +ₒ b) (T b (T a x))))) = x
  rw [three,three]; exact Consequences.cancellation D sym diag b x
end Oriented
#print axioms Oriented.apart
#print axioms Oriented.head
#print axioms Oriented.recover
#print axioms Oriented.no_fixed_start
#print axioms Oriented.both
#print axioms Oriented.lap
