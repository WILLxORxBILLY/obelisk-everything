import Mathlib.Algebra.Group.Commute.Basic
import Obelisk
import Obelisk.Readings.BinarySign
namespace Replacement
variable {G : Type} [Group G]

theorem shiftedSwap (f g b c : G) (ff : f*f=1) (gg : g*g=1)
    (fg : Commute f g)
    (relative : Commute (g*c) (b*f)) :
    c*b = (g*b*g)*(f*c*f) := by
  have r := congrArg (fun x => g*x*f) relative.eq
  change g*(g*c*(b*f))*f=g*(b*f*(g*c))*f at r
  rw [← mul_assoc g (g*c), ← mul_assoc g g, gg, one_mul] at r
  have t : f*(g*c)=g*(f*c) := by rw [← mul_assoc, fg.eq, mul_assoc]
  rw [mul_assoc b f (g*c), t] at r
  simpa only [mul_assoc, ff, mul_one] using r

def defect (w f : G) := w*f*w*f
theorem defectSymmetry (x y f : G) (ff : f*f=1)
    (xy : Commute x y) (xd : Commute x (defect y f)) :
    Commute y (defect x f) := by
  have h : Commute x (f*y*f) := by
    have u : x*(y*(f*y*f))=y*(f*y*f)*x := by
      simpa only [defect,mul_assoc] using xd.eq
    rw [← mul_assoc, xy.eq, mul_assoc, mul_assoc y] at u
    exact mul_left_cancel u
  have r := congrArg (fun z => f*z*f) h.eq
  change f*(x*(f*y*f))*f=f*((f*y*f)*x)*f at r
  have e : Commute y (f*x*f) := by
    have k : f*x*f*y=y*(f*x*f) := by
      have cancel : ∀ w : G, f*(f*w) = w := fun w => by rw [← mul_assoc,ff,one_mul]
      simpa only [mul_assoc,ff,mul_one,one_mul,cancel] using r
    exact k.symm
  simpa only [defect,mul_assoc] using (xy.symm.mul_right e)

-- Every coordinate of the sum over any perfect matching equals
-- the xor of that coordinate over all its vertices.
theorem oddMatching : ∀ a b c d e f : Bool,
    ((a ^^ b) ^^ (c ^^ d) ^^ (e ^^ f)) =
    ((b ^^ c) ^^ (d ^^ e) ^^ (f ^^ a)) := by decide +kernel

theorem triangle : ∀ a b c : Bool, ((a ^^ b) ^^ (b ^^ c)) = (a ^^ c) := by
  decide +kernel

-- On a 4-set the color labels are encoded by the partner of vertex zero.
def rainbow (i j k : Fin 3) : Bool := i != j && j != k && i != k
theorem fourColors : ∀ i j k : Fin 3, i ≠ j → i ≠ k → j ≠ k →
    (i.val+1) ^^^ (j.val+1) = k.val+1 := by decide +kernel

-- Choose unconstrained entries t-b and t-c to kill the remaining rank.
-- s=(x,y,z) is the three column shift bit profile.
-- If x or y is active, the b-c exchange may be prescribed arbitrarily.
theorem rankOneChoice : ∀ x y z p : Bool, (x || y) = true →
    ∃ u v : Bool, (z && p) ^^ (x && u) ^^ (y && v) = false := by
  decide +kernel

def recPair (_ : Bool) := ((0,1) : Nat × Nat)
def target (a : Bool) := rainbow 0 1 (if a then 2 else 0)
theorem collision :
    ¬ ∃ f : {y // ∃ a, recPair a = y} → Bool,
      ∀ a, f ⟨recPair a,a,rfl⟩ = target a := by
  intro h
  have r := (Obelisk.recovery_iff_constant_on_fibres recPair target).mp h false true rfl
  exact Bool.false_ne_true r

theorem repair :
    ∃ f : {y // ∃ a, (recPair a,a) = y} → Bool,
      ∀ a, f ⟨(recPair a,a),a,rfl⟩ = target a := by
  apply (Obelisk.recovery_iff_constant_on_fibres (fun a => (recPair a,a)) target).mpr
  exact fun _ _ h => congrArg target (congrArg Prod.snd h)

open Obelisk.BinarySign
theorem compiled (a b : Word 3) (v : Mask 3) (p : Fin 4) (h : a.mul b = b.mul a) :
    a.act (b.act v p).1 (b.act v p).2 = b.act (a.act v p).1 (a.act v p).2 := by
  rw [← compiled_action, ← compiled_action, h]
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms shiftedSwap
#print axioms defectSymmetry
#print axioms oddMatching
#print axioms triangle
#print axioms fourColors
#print axioms rankOneChoice
#print axioms collision
#print axioms repair
#print axioms compiled
-- Exact rows
set_option maxHeartbeats 5000000
def countBits (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => n%2 + countBits (n/2) k
def prod (a b : Nat × Nat) : Nat × Nat :=
  ((a.1 + b.1 + 2 * countBits ((a.2 >>> 1) &&& b.2 &&& 21) 6) % 4, a.2 ^^^ b.2)
def check (row : List (Nat × Nat)) (b : Nat) : Bool :=
  (row.all fun a => prod a a == (0,0) && row.all fun c => prod a c == prod c a) &&
    row.foldl prod (0,0) == (2*b,0)

theorem row0 : check [(0, 1), (0, 0), (0, 0), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms row0
theorem row1 : check [(0, 1), (0, 0), (0, 0), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms row1
theorem row2 : check [(0, 4), (0, 32), (0, 2), (0, 0), (0, 0), (0, 38), (0, 0), (0, 0)] 0 = true := by decide +kernel
#print axioms row2
theorem row3 : check [(0, 16), (0, 8), (0, 2), (0, 0), (0, 0), (0, 26), (0, 0), (0, 0)] 0 = true := by decide +kernel
#print axioms row3
theorem row4 : check [(0, 21), (0, 41), (0, 38), (0, 0), (0, 0), (0, 26), (0, 0), (0, 0)] 1 = true := by decide +kernel
#print axioms row4
theorem row5 : check [(0, 0), (0, 0), (0, 0), (0, 0)] 0 = true := by decide +kernel
#print axioms row5
theorem row6 : check [(0, 0), (0, 0), (0, 0), (0, 0), (0, 0)] 0 = true := by decide +kernel
#print axioms row6
theorem row7 : check [(0, 0), (0, 0), (0, 0), (0, 0), (0, 0)] 0 = true := by decide +kernel
#print axioms row7
end Replacement
