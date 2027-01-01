import Std
set_option autoImplicit false
set_option maxHeartbeats 1200000

namespace Semi46

abbrev F := Fin 3
structure Mat where
  a : F
  b : F
  c : F
  d : F
deriving DecidableEq

def mul (u v : Mat) : Mat :=
  ⟨u.a*v.a+u.b*v.c, u.a*v.b+u.b*v.d, u.c*v.a+u.d*v.c, u.c*v.b+u.d*v.d⟩
local infixl:70 " ⋆ " => mul
def eye : Mat := ⟨1,0,0,1⟩
def neg : Mat := ⟨2,0,0,2⟩
def H : Mat := ⟨1,1,1,2⟩
def Z : Mat := ⟨1,0,0,2⟩
def R : Mat := H ⋆ Z
def pow : Nat → Mat
  | 0 => eye
  | k+1 => pow k ⋆ R

theorem assoc (x y z : Mat) : (x ⋆ y) ⋆ z = x ⋆ (y ⋆ z) := by
  simp only [mul, Mat.mk.injEq]
  grind

theorem hh : H ⋆ H = neg := by decide +kernel
theorem zz : Z ⋆ Z = eye := by decide +kernel
theorem rr : pow 4 = neg := by decide +kernel
theorem r8 : pow 8 = eye := by decide +kernel
theorem zrz : Z ⋆ R ⋆ Z = pow 3 := by decide +kernel
theorem rz : R ⋆ Z = H := by decide +kernel

def form (i : Fin 8) (b : Bool) := if b then pow i.val ⋆ Z else pow i.val

theorem distinct : ∀ (i j : Fin 8) (b c : Bool),
    form i b = form j c → i = j ∧ b = c := by decide +kernel

theorem mult : ∀ (i j : Fin 8) (b c : Bool),
    form i b ⋆ form j c = form (i + (if b then 3*j else j)) (b ^^ c) := by decide +kernel

theorem units : ∀ (i : Fin 8) (b : Bool),
    let j := if b then -(3*i) else -i
    form i b ⋆ form j b = eye ∧ form j b ⋆ form i b = eye := by decide +kernel

inductive Generated : Mat → Prop
  | unit : Generated eye
  | split : Generated H
  | reflect : Generated Z
  | seq {x y} : Generated x → Generated y → Generated (x ⋆ y)

theorem generated_pow (n : Nat) : Generated (pow n) := by
  induction n with
  | zero => exact Generated.unit
  | succ _ ih => exact Generated.seq ih (.seq .split .reflect)

theorem exact_forms (x : Mat) : Generated x ↔ ∃ i b, form i b = x := by
  constructor
  · intro h
    induction h with
    | unit => exact ⟨0,false,rfl⟩
    | split => exact ⟨1,true,by decide⟩
    | reflect => exact ⟨0,true,by decide⟩
    | seq _ _ hx hy =>
      obtain ⟨i,b,rfl⟩ := hx
      obtain ⟨j,c,rfl⟩ := hy
      exact ⟨_,_,(mult i j b c).symm⟩
  · rintro ⟨i,b,rfl⟩
    cases b with
    | false => exact generated_pow i.val
    | true => exact Generated.seq (generated_pow i.val) .reflect

end Semi46

-- A different hypothesis from preserving trit addition. Any additive
-- representation with the indicated central character has a forced split.
namespace Operator46
open Lean.Grind
variable {A : Type} [IntModule A]
structure Rep (A : Type) [IntModule A] where
  r : A → A
  z : A → A
  rAdd : ∀ x y, r (x+y) = r x + r y
  zAdd : ∀ x y, z (x+y) = z x + z y
  r4 : ∀ x, r (r (r (r x))) = -x
  z2 : ∀ x, z (z x) = x
  zrz : ∀ x, z (r (z x)) = r (r (r x))

namespace Rep
variable (p : Rep A)
def central (x : A) := p.r x + p.r (p.r (p.r x))
def odd (x : A) := p.r x - p.r (p.r (p.r x))
def split (x : A) := p.r (p.z x)

theorem rNeg (x : A) : p.r (-x) = -(p.r x) := by
  have h := p.rAdd x (-x)
  have h0 := p.rAdd 0 0
  rw [show x + -x = 0 by grind] at h
  rw [show (0:A) + 0 = 0 by grind] at h0
  grind

theorem rSub (x y : A) : p.r (x-y) = p.r x - p.r y := by
  have h := p.rAdd (x-y) y
  rw [show x-y+y = x by grind] at h
  grind

theorem zSub (x y : A) : p.z (x-y) = p.z x - p.z y := by
  have h := p.zAdd (x-y) y
  rw [show x-y+y = x by grind] at h
  grind

theorem central_square (x : A) : p.central (p.central x) = -(x+x) := by
  simp only [central,p.rAdd,p.r4,p.rNeg]
  grind

theorem odd_square (x : A) : p.odd (p.odd x) = x+x := by
  simp only [odd,p.rSub,p.r4,p.rNeg]
  grind

theorem central_r (x : A) : p.r (p.central x) = p.central (p.r x) :=
  p.rAdd _ _

theorem central_z (x : A) : p.z (p.central x) = p.central (p.z x) := by
  unfold central
  rw [p.zAdd, ← p.zrz x, p.z2, ← p.zrz (p.z x), p.z2]
  grind

theorem odd_z (x : A) : p.z (p.odd x) = -(p.odd (p.z x)) := by
  unfold odd
  rw [p.zSub, ← p.zrz x, p.z2, ← p.zrz (p.z x), p.z2]
  grind

theorem split_square (x : A) : p.split (p.split x) = -x := by
  unfold split
  rw [p.zrz,p.r4]

theorem split_sum (x : A) : p.split x + p.split x =
    p.central (p.z x) + p.odd (p.z x) := by
  unfold split central odd
  grind

-- These are twice the two output projections of the splitter. No division.
theorem ports (x : A) (input : p.z x = x) :
    p.split x + p.z (p.split x) = p.central x ∧
    p.split x - p.z (p.split x) = p.odd x := by
  have h := p.zrz x
  unfold split central odd
  rw [input, ← h, input]
  exact ⟨rfl,rfl⟩

variable {B : Type} [IntModule B]
-- The form is optional, and need not be chosen positive or nondegenerate.
structure Pairing (p : Rep A) (B : Type) [IntModule B] where
  val : A → A → B
  left : ∀ x y z, val (x+y) z = val x z + val y z
  right : ∀ x y z, val x (y+z) = val x y + val x z
  preserve : ∀ x y, val (p.r x) (p.r y) = val x y

theorem scales (b : Pairing p B) (x y : A) :
    b.val (p.central x) (p.central y) = b.val x y + b.val x y ∧
    b.val (p.odd x) (p.odd y) = b.val x y + b.val x y := by
  have ls (u v w : A) : b.val (u-v) w = b.val u w - b.val v w := by
    have h := b.left (u-v) v w
    rw [show u-v+v=u by grind] at h
    grind
  have rs (u v w : A) : b.val u (v-w) = b.val u v - b.val u w := by
    have h := b.right u (v-w) w
    rw [show v-w+w=v by grind] at h
    grind
  have h : b.val (p.r (p.r x)) y = -b.val x (p.r (p.r y)) := by
    have h0 := b.right (p.r (p.r x)) y (-y)
    have h1 := b.right (p.r (p.r x)) (0:A) 0
    rw [show y + -y = 0 by grind] at h0
    rw [show (0:A) + 0 = 0 by grind] at h1
    have h2 := b.preserve (p.r x) (p.r (p.r (p.r y)))
    rw [p.r4, b.preserve] at h2
    grind
  simp only [central,odd,b.left,b.right,ls,rs,b.preserve]
  grind
end Rep
end Operator46

#print axioms Semi46.assoc
#print axioms Semi46.hh
#print axioms Semi46.zz
#print axioms Semi46.rr
#print axioms Semi46.r8
#print axioms Semi46.zrz
#print axioms Semi46.rz
#print axioms Semi46.distinct
#print axioms Semi46.mult
#print axioms Semi46.units
#print axioms Semi46.generated_pow
#print axioms Semi46.exact_forms
#print axioms Operator46.Rep.rNeg
#print axioms Operator46.Rep.rSub
#print axioms Operator46.Rep.zSub
#print axioms Operator46.Rep.central_square
#print axioms Operator46.Rep.odd_square
#print axioms Operator46.Rep.central_r
#print axioms Operator46.Rep.central_z
#print axioms Operator46.Rep.odd_z
#print axioms Operator46.Rep.split_square
#print axioms Operator46.Rep.split_sum
#print axioms Operator46.Rep.ports
#print axioms Operator46.Rep.scales
