import Mathlib.Algebra.Group.Commute.Basic
import Obelisk
import Obelisk.Readings.BinarySign
namespace Outside
variable {G : Type} [Group G]

def ex (x y : G) := x*y*x⁻¹*y⁻¹

theorem cancelTail (x y z : G) (c : Commute y z) :
    ex (x*y) z = ex x z := by
  rw [ex, ex, mul_inv_rev, mul_assoc x y z, c.eq]
  simp [mul_assoc]

theorem cancelHead (x y z : G) (c : Commute x y) (h : Commute x z) :
    ex x (y*z) = ex x y := by
  rw [ex, ex, mul_inv_rev, ← mul_assoc x y z, c.eq, mul_assoc y x z, h.eq]
  simp [mul_assoc]

theorem crossTransfer (u v x y : G) (c : Commute u x) (d : Commute v y)
    (s : Commute x y) : ex u (x*y) = ex (u*v) y := by
  rw [cancelTail _ _ _ d, s.eq]
  unfold ex
  rw [mul_inv_rev, ← mul_assoc u y x, mul_assoc (u*y) x u⁻¹, c.inv_left.symm.eq]
  simp [mul_assoc]

theorem isolate (a b z : G) (s : Commute z (a*b)) (h : Commute z b) :
    Commute z a := by
  have e := s.mul_right h.inv_right
  simpa [mul_assoc] using e

theorem pentagramRepair (read : Bool → Unit) :
    (¬ ∃ f : {y : Unit // ∃ b, read b = y} → Bool, ∀ b, f ⟨read b,b,rfl⟩ = b) ∧
    (∃ f : {y : Bool // ∃ b, id b = y} → Bool, ∀ b, f ⟨id b,b,rfl⟩ = b) := by
  constructor
  · intro h
    exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres read id).mp h
      false true (Subsingleton.elim _ _))
  · exact (Obelisk.recovery_iff_constant_on_fibres id id).mpr (fun _ _ h => h)
open Obelisk.BinarySign
theorem compiled (a b : Word 3) (v : Mask 3) (p : Fin 4) (h : a.mul b = b.mul a) :
    a.act (b.act v p).1 (b.act v p).2 = b.act (a.act v p).1 (a.act v p).2 := by
  rw [← compiled_action, ← compiled_action, h]
def meet (a b : Nat) := (a &&& b) != 0
def sites := [3,5,9,17,6,10,18,12,20,24]
def nb (e : Nat) := sites.filter fun f => !(meet e f)
theorem bypass : sites.all (fun e => (nb e).length == 3 &&
    sites.all (fun f => e == f || ((nb e).filter (fun j => meet j f)).length ≥ 2)) = true := by
  decide +kernel
theorem sixObstruction : 16897 = (1 : Nat) + 512 + 16384 ∧
    (16897 &&& (4+64+1024+2048) : Nat) = 0 := by decide +kernel
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms cancelTail
#print axioms cancelHead
#print axioms crossTransfer
#print axioms isolate
#print axioms pentagramRepair
#print axioms compiled
#print axioms bypass
#print axioms sixObstruction

-- Radical equations of the full six-dimensional coset, including all four free edges.
theorem radicalZero (a b c d h k g t u v : Bool)
    (hh : k = (a && t)) (kk : h = (b && t))
    (gg : t = ((c && u) ^^ (d && v))) (tt : g = ((a && h) ^^ (b && k)))
    (uu : v = (c && g)) (vv : u = (d && g)) :
    h = false ∧ k = false ∧ g = false ∧ t = false ∧ u = false ∧ v = false := by
  have cancel : ∀ x y z : Bool, ((x && (y && z)) ^^ (y && (x && z))) = false := by
    decide +kernel
  rw [kk, hh, cancel] at tt
  rw [vv, uu, cancel] at gg
  simp [kk, hh, uu, vv, tt, gg]
#print axioms radicalZero
theorem starBypass : sites.all (fun e => (nb e).all (fun f =>
    ((nb f).filter (fun j => j != e && (nb e).all (fun k => k == f || meet j k))).length == 2))
    = true := by decide +kernel
#print axioms starBypass
end Outside
