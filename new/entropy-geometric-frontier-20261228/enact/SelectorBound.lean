import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Group

/-! Opposite-bank arrows, their degree of freedom and the cost of a
straight-line selector. The only circuit hypothesis is an affine output
layer on the raw probes and n nonlinear columns. -/
set_option autoImplicit false
namespace SelectorBound

variable {E : Type*} [AddCommGroup E]
structure Span (E : Type*) [AddCommGroup E] where
  mem : E → E → Prop
  add : ∀ {x y x' y'}, mem x y → mem x' y' → mem (x+x') (y+y')
  rot : ∀ {x y}, mem x y → mem (x+y) x

abbrev Horizontal (D : Span E) := {w : E // D.mem w 0}
abbrev Pairs (D : Span E) := {p : E × E // D.mem p.1 p.2}

variable (D : Span E) (two : ∀ x : E, x+x=0)
include two in
theorem axes (w : E) : D.mem w 0 ↔ D.mem 0 w := by
  constructor
  · intro h
    simpa [two] using D.rot (D.rot h)
  · intro h
    simpa using D.rot h

/-- A single representative over each first coordinate leaves exactly
one independent horizontal component. -/
def split (a : E → E) (ha : ∀ w, D.mem w (a w)) :
    Pairs D ≃ E × Horizontal D where
  toFun p := (p.val.1, ⟨p.val.2 + a p.val.1, (axes D two _).mpr
    (by simpa [two] using D.add p.property (ha p.val.1))⟩)
  invFun p := ⟨(p.1,p.2.val+a p.1),by
    simpa using D.add ((axes D two _).mp p.2.property) (ha p.1)⟩
  left_inv p := by
    apply Subtype.ext
    exact Prod.ext rfl (show p.val.2 + a p.val.1 + a p.val.1 = p.val.2 by
      rw [add_assoc,two,add_zero])
  right_inv p := by
    apply Prod.ext
    · rfl
    apply Subtype.ext
    change p.2.val + a p.1 + a p.1 = p.2.val
    rw [add_assoc,two,add_zero]

include two in
theorem difference (w a b : E) (ha : D.mem w a) (hb : D.mem b w) :
    D.mem (w+(a+b)) 0 := by
  simpa [two,add_assoc] using D.add (D.rot ha) hb

/- For each input w, a and b are the outputs on the two sign halves.
An affine final layer has sum a w + b w equal to a constant plus the
linear readout of the XOR of the n change columns. This assumption
allows completely arbitrary internal nonlinear columns. -/
include two in
theorem cost [Fintype E] [Fintype (Horizontal D)] (n : ℕ)
    (a b : E → E) (ha : ∀ w, D.mem w (a w)) (hb : ∀ w, D.mem (b w) w)
    (columns : E → Fin n → Bool) (read : (Fin n → Bool) → E)
    (out : ∀ w, a w + b w = read (columns w)) :
    Fintype.card E ≤ Fintype.card (Horizontal D) * 2^n := by
  let enc : E → Horizontal D × (Fin n → Bool) := fun w =>
    (⟨w+(a w+b w), difference D two w _ _ (ha w) (hb w)⟩,columns w)
  have inj : Function.Injective enc := by
    intro x y h
    have a1 : x+(a x+b x) = y+(a y+b y) :=
      congrArg (fun z => z.1.val) h
    have a2 : columns x = columns y := congrArg Prod.snd h
    rw [out x,out y,a2] at a1
    exact add_right_cancel a1
  simpa [Fintype.card_prod,Fintype.card_fun] using Fintype.card_le_of_injective enc inj

/-- The three-conjugate test on the commuting quotient. -/
theorem cube_kernel {A : Type*} [CommGroup A] (R : A →* A) (x : A)
    (h : x*R x*R (R x)=1) (fixed : R x=x) (square : x*x=1) : x=1 := by
  rw [fixed,fixed,square,one_mul] at h
  exact h

theorem cube_closed {A : Type*} [CommGroup A] (R : A →* A) (x y : A)
    (hx : x*R x*R (R x)=1) (hy : y*R y*R (R y)=1) :
    x*y * R (x*y) * R (R (x*y))=1 := by
  simp only [map_mul]
  calc
    _ = (x*R x*R (R x))*(y*R y*R (R y)) := by ac_rfl
    _ = 1 := by rw [hx,hy,one_mul]

#print axioms axes
#print axioms split
#print axioms difference
#print axioms cost
#print axioms cube_kernel
#print axioms cube_closed
end SelectorBound
