import Obelisk
set_option autoImplicit false
namespace Continuing
variable {X I Y Z : Type}
structure System (X I : Type) where
  f : I → X → X
  cancel : ∀ i x y, f i x ≠ x → f i y ≠ y → f i x = f i y → x = y
variable (A : System X I)
def active (i : I) (x : X) := A.f i x ≠ x
def common (x y : X) : Nat → Prop
  | 0 => True
  | n+1 => ∃ i, active A i x ∧ active A i y ∧ common (A.f i x) (A.f i y) n
def path (x : X) : Nat → X → Prop
  | 0, z => x = z
  | n+1, z => ∃ i, active A i x ∧ path (A.f i x) n z
variable (R : X → Y)
variable (reuse : ∀ i x y, R x = R y → R (A.f i x) = R (A.f i y))
variable (live : ∀ x, ∃ i, R (A.f i x) ≠ R x)
include reuse live
theorem shared (x y : X) (h : R x = R y) (n : Nat) : common A x y n := by
  induction n generalizing x y with
  | zero => trivial
  | succ n ih =>
    obtain ⟨i,b⟩ := live x
    have g := reuse i x y h
    exact ⟨i,fun e => b (congrArg R e),fun e => b (g.trans ((congrArg R e).trans h.symm)), ih _ _ g⟩

variable (sep : ∀ i x, active A i x → ∃ n, ¬common A x (A.f i x) n)
include sep
theorem movement (x : X) (i : I) : active A i x ↔ R (A.f i x) ≠ R x := by
  constructor
  · intro h g
    obtain ⟨n,q⟩ := sep i x h
    exact q (shared A R reuse live _ _ g.symm n)
  · exact fun h e => h (congrArg R e)

theorem derived (i : I) : ∃ d : {r : Y // ∃ x, R x = r} → Prop,
    ∀ x, d ⟨R x,x,rfl⟩ = active A i x := by
  apply (Obelisk.recovery_iff_constant_on_fibres R (active A i)).mpr
  intro x y h
  apply propext
  rw [movement A R reuse live sep x i,movement A R reuse live sep y i,reuse i x y h,h]

omit sep
-- All paths of length n end at z. Only agreement on one common active
-- path and cancellation are needed. No schedule enters the record.
theorem joint (n : Nat) (x y z : X) (h : R x = R y)
    (a : ∀ t, path A x n t → t = z) (b : ∀ t, path A y n t → t = z) : x = y := by
  induction n generalizing x y with
  | zero => exact (a x rfl).trans (b y rfl).symm
  | succ n ih =>
    obtain ⟨i,u⟩ := live x
    have g := reuse i x y h
    have v : active A i x := fun e => u (congrArg R e)
    have w : active A i y := fun e => u (g.trans ((congrArg R e).trans h.symm))
    exact A.cancel i x y v w (ih _ _ g (fun t e => a t ⟨i,v,e⟩) (fun t e => b t ⟨i,w,e⟩))
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms shared
#print axioms movement
#print axioms derived
#print axioms joint
end Continuing

namespace Continuing
variable {X I Y : Type} (A : System X I) (R : X → Y)
-- A chosen live interaction must operate for the full fibre. No equation
-- for unavailable actions appears in this theorem.
theorem enacted (send : Y → I) (step : Y → Y)
    (ok : ∀ x, active A (send (R x)) x)
    (update : ∀ x, R (A.f (send (R x)) x) = step (R x))
    (x y : X) (eq : R x = R y) (n : Nat) : common A x y n := by
  induction n generalizing x y with
  | zero => trivial
  | succ n ih =>
    refine ⟨send (R x),ok x,?_,ih _ _ ?_⟩
    · rw [eq]; exact ok y
    · rw [update x,eq,update y]
#print axioms enacted
end Continuing
