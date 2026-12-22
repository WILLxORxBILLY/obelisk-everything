import Obelisk
open ObeliskV6.Bridges.QuaternionClass.Twisted
open ObeliskV6.Bridges.WilsonLift
open ObeliskV6.Bridges.FourStates
open ObeliskV6.Bridges.LadderSurface
namespace Marked
set_option maxRecDepth 100000
set_option maxHeartbeats 20000000
abbrev H := Fin 32
def pack (i j t : Nat) : H := ⟨(i%4 + 4*(j%4) + 16*(t%2))%32, Nat.mod_lt _ (by decide)⟩
def i (x : H) := x.val%4
def j (x : H) := x.val/4%4
def t (x : H) := x.val/16
def prod (x y : H) := pack (i x + i y) (j x + j y) (t x + t y + (j x%2)*(i y%2))
def proj (x : H) : E := ⟨((i x + 2*t x)%4 + 4*j x)%16, Nat.mod_lt _ (by decide)⟩
def q (x : H) : W := ⟨(2*(i x%2) + t x)%4, Nat.mod_lt _ (by decide)⟩
theorem law : ∀ x y : H, proj (prod x y) = emul (proj x) (proj y) := by decide +kernel
theorem lift : ∀ x y : H, q (prod x y) = wadd (q x) (ρ (proj x) (q y)) := by decide +kernel
theorem isA : ∀ x : H, mbit (q x) = a (proj x) := by decide +kernel
theorem blocked : ¬ ∃ f : E → W, Crossed f ∧ ∀ g, mbit (f g) = a g := a_no_lift
def readT (x : H) := (proj x, t x)
def back (z : E × Nat) := pack (z.1.val%4 + 2*z.2) (z.1.val/4) z.2
theorem decoded : ∀ x, back (readT x) = x := by decide +kernel
theorem collision : ¬ (∃ f : {z // ∃ x, proj x = z} → W, ∀ x, f ⟨proj x,x,rfl⟩ = q x) := by
  intro h
  have bad := (Obelisk.recovery_iff_constant_on_fibres proj q).mp h 2 16 rfl
  exact (by decide : q 2 ≠ q 16) bad
def strand (x : Nat × Nat × Nat) :=
  let u := B12 x
  (u.1,Bqinv u.2)
theorem borromean : L4.all (fun x => L4.all fun y => L4.all fun z =>
    strand (strand (strand (x,y,z))) == (x,y,z)) = true := by decide +kernel
theorem em : ∀ x y : Bool, chi (x,!x) (y,!y) = (if x = y then 0 else 1) := by decide +kernel
#print axioms law
#print axioms lift
#print axioms isA
#print axioms blocked
#print axioms decoded
#print axioms collision
#print axioms borromean
#print axioms em
#print axioms Obelisk.recovery_iff_constant_on_fibres
end Marked

namespace NextBit
open Marked
-- Column bit u is the high bit of C. r is read on the official quotient.
def u (x : H) := (j x)/2
def k (x y : H) := (b (proj x) * r (proj y) + (t x + u x) * a (proj y))%2
set_option maxHeartbeats 30000000
set_option maxRecDepth 100000
theorem onRay : ∀ x y : H, a (proj x) = 0 → a (proj y) = 0 →
    k x y = (b (proj x) * r (proj y))%2 := by decide +kernel
theorem cycle : ∀ x y z : H, (k x y + k (prod x y) z)%2 =
    (k x (prod y z) + k y z)%2 := by decide +kernel
theorem oldFaces : prod 28 28 = 8 ∧ prod 12 12 = 8 ∧ prod 28 15 = 11 ∧
    prod 15 12 = 11 ∧ prod 8 15 = prod 15 8 ∧ proj 28 = 14 ∧ proj 12 = 12 ∧
    proj 15 = 15 ∧ proj 8 = 8 := by decide +kernel
theorem newFaces : k 28 28 ≠ k 12 12 ∧ k 28 15 ≠ k 15 12 := by decide +kernel
#print axioms onRay
#print axioms cycle
#print axioms oldFaces
#print axioms newFaces
end NextBit

namespace Relative
open Marked NextBit
set_option maxHeartbeats 3000000
def pulled {n : Nat} (op : Fin n → Fin n → Fin n) (p : Fin n → E) : Prop :=
  ∃ (c : Fin n → Fin n → Nat) (βH βJ : Fin n → Nat),
    (∀ x y z, d2 op c x y z % 2 = 0) ∧
    (∀ x y, inH (p x) = true → inH (p y) = true →
       (c x y + d1 op βH x y + br (p x) (p y)) % 2 = 0) ∧
    (∀ x y, inJ (p x) = true → inJ (p y) = true →
       (c x y + d1 op βJ x y) % 2 = 0)
theorem survives : ¬ pulled prod proj := by
  rintro ⟨c, h, j0, he, hh, hj⟩
  have e1 := he 28 28 15
  have e2 := he 28 15 12
  have e3 := he 15 12 12
  have p1 := hh 28 28 rfl rfl
  have p2 := hh 12 12 rfl rfl
  have p3 := hj 8 15 rfl rfl
  have p4 := hj 15 8 rfl rfl
  obtain ⟨q1,q2,q3,q4,q5,_⟩ := oldFaces
  have v1 : br (proj 28) (proj 28) = 1 := rfl
  have v2 : br (proj 12) (proj 12) = 0 := rfl
  simp only [ObeliskV6.Bridges.WilsonLift.d1,ObeliskV6.Bridges.WilsonLift.d2,q1,q2,q3,q4,q5,v1,v2] at e1 e2 e3 p1 p2 p3 p4
  omega
abbrev Big := Fin 64
def low (x : Big) : H := ⟨x.val%32,Nat.mod_lt _ (by decide)⟩
def π (x : Big) := proj (low x)
def v (x : Big) := x.val / 32
def combine (x y : Big) : Big :=
  ⟨((prod (low x) (low y)).val + 32*((v x + v y + k (low x) (low y))%2))%64,
    Nat.mod_lt _ (by decide)⟩
theorem extra : ∀ x y : Big, inH (π x) = true → inH (π y) = true →
  (0 + d1 combine v x y + br (π x) (π y)) % 2 = 0 := by decide +kernel
theorem removed : pulled combine π :=
  ⟨fun _ _ => 0, v, fun _ => 0, fun _ _ _ => rfl, extra, fun _ _ _ _ => rfl⟩
#print axioms survives
#print axioms extra
#print axioms removed
end Relative
