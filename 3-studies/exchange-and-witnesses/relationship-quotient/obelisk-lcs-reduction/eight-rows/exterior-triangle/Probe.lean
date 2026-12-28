import Mathlib.Algebra.Group.Commute.Basic
import Obelisk
import Obelisk.Readings.BinarySign
namespace Triangle
section
variable {G : Type} [Group G]
theorem oppositeAction (u v t : G) (fixed : Commute v t) :
    (u*v)*t*(u*v)⁻¹ = u*t*u⁻¹ := by
  rw [mul_inv_rev, mul_assoc u v t, fixed.eq, ← mul_assoc u t v,
      mul_assoc (u*t), ← mul_assoc v, mul_inv_cancel, one_mul]
theorem closeTriangle (u a b : G) (hu : u*u=1) (ha : Commute u a) :
    u*(u*a)=a ∧ u*(u*b)=b ∧ (u*a)*(u*b)=a*b := by
  rw [← mul_assoc u u, ← mul_assoc u u, hu, one_mul, one_mul,
      ← mul_assoc (u*a), mul_assoc u a u, ha.symm.eq, ← mul_assoc u u, hu, one_mul]
  exact ⟨rfl,rfl,rfl⟩
theorem starObstruction (u x y z t n : G) (hx : Commute u x)
    (hy : Commute u y) (hz : Commute u z) (flip : u*t=n*(t*u))
    (hn : n ≠ 1) (h : Commute n (x*y*z)) (star : Commute u (x*y*z*t)) : False := by
  have hu := (hx.mul_right hy).mul_right hz
  have e := star.eq
  rw [← mul_assoc u, hu.eq, mul_assoc (x*y*z), flip, ← mul_assoc (x*y*z) n,
      h.symm.eq, mul_assoc n, ← mul_assoc (x*y*z)] at e
  exact hn (mul_right_cancel (e.trans (one_mul _).symm))
theorem isolatedRatio (x r z : G) (a : x*r=z) (b : x⁻¹*r=z) : x*x=1 := by
  have e : x=x⁻¹ := mul_right_cancel (a.trans b.symm)
  exact (congrArg (fun t => x*t) e).trans (mul_inv_cancel x)
theorem separate (x y a : G) (h : Commute (x*y) a) (k : Commute y a) : Commute x a := by
  have t := h.eq
  rw [mul_assoc x, k.eq, ← mul_assoc x, ← mul_assoc a] at t
  exact mul_right_cancel t
theorem removePair (x y a b : G) 
    (hb : Commute y a) : (x*y)*(a*b)=(x*a)*(y*b) := by
  rw [← mul_assoc, mul_assoc x y, hb.eq, ← mul_assoc, mul_assoc (x*a)]
theorem transfer (u v d : G) (h : Commute d v) :
    (u*d)*v=u*v*d := by rw [mul_assoc,h.eq,mul_assoc]
end
#print axioms oppositeAction
#print axioms closeTriangle
#print axioms starObstruction
#print axioms isolatedRatio
#print axioms separate
#print axioms removePair
#print axioms transfer
abbrev Input := Bool
def erase (_ : Input) := [5,42,47,2,320]
def target (x : Input) := if x then 16 else 8
theorem collision : ¬ ∃ f : {y // ∃ x, erase x=y} → Nat,
    ∀ x, f ⟨erase x,x,rfl⟩ = target x := by
  intro h
  have t := (Obelisk.recovery_iff_constant_on_fibres erase target).mp h false true rfl
  exact (by decide +kernel : target false ≠ target true) t
theorem repair : ∃ f : {y // ∃ x, (erase x,x)=y} → Nat,
    ∀ x, f ⟨(erase x,x),x,rfl⟩ = target x := by
  apply (Obelisk.recovery_iff_constant_on_fibres (fun x => (erase x,x)) target).mpr
  exact fun _ _ h => congrArg target (congrArg Prod.snd h)
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms collision
#print axioms repair
open Obelisk.BinarySign
theorem compiled (a b : Word 6) (v : Mask 6) (p : Fin 4) (h : a.mul b = b.mul a) :
    a.act (b.act v p).1 (b.act v p).2 = b.act (a.act v p).1 (a.act v p).2 := by
  rw [← compiled_action, ← compiled_action, h]
#print axioms compiled
set_option maxHeartbeats 5000000
def countBits (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => n%2 + countBits (n/2) k
def prod (a b : Nat × Nat) : Nat × Nat :=
  ((a.1 + b.1 + 2 * countBits ((a.2 >>> 1) &&& b.2 &&& 1365) 12) % 4, a.2 ^^^ b.2)
def check (row : List (Nat × Nat)) (b : Nat) : Bool :=
  (row.all fun a => prod a a == (0,0) && row.all fun c => prod a c == prod c a) &&
    row.foldl prod (0,0) == (2*b,0)
def cm (x y : Nat) : Bool := prod (0,x) (0,y) == prod (0,y) (0,x)
-- The bad system. r=P02, t=P14, x=P01, y=P12, z=P13.
theorem forbiddenStar {G : Type} [Group G] (u v x r y z t n : G)
    (uv : u*v=x*r) (vt : Commute v t) (xt : Commute x t)
    (rt : r*t=n*(t*r)) (nx : Commute n x)
    (hx : Commute u x) (hy : Commute u y) (hz : Commute u z)
    (hn : n ≠ 1) (h : Commute n (x*y*z)) (star : Commute u (x*y*z*t)) : False := by
  have f : (u*v)*t=n*(t*(u*v)) := by
    rw [uv, mul_assoc x r, rt, ← mul_assoc x n, nx.symm.eq, mul_assoc n,
      ← mul_assoc x t, xt.eq, mul_assoc t]
  rw [mul_assoc u v, vt.eq, ← mul_assoc u t, ← mul_assoc t u, ← mul_assoc n] at f
  exact starObstruction u x y z t n hx hy hz (mul_right_cancel f) hn h star
#print axioms forbiddenStar
theorem criticalSigns : cm 1 41 = true ∧ cm 4 41 = false ∧
    check [(0,1),(0,32),(0,8),(0,41)] 0 = true ∧
    check [(0,5),(0,42),(2,47)] 1 = true := by decide +kernel
#print axioms criticalSigns
-- Cases
theorem case0row0 : check [(0, 1), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms case0row0
theorem case0row1 : check [(0, 1), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms case0row1
theorem case0row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms case0row2
theorem case0row3 : check [(0, 16), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms case0row3
theorem case0row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case0row4
theorem case0row5 : check [(0, 16), (0, 21), (0, 10), (0, 15)] 0 = true := by decide +kernel
#print axioms case0row5
theorem case0row6 : check [(0, 32), (0, 8), (0, 2), (0, 10), (0, 32)] 0 = true := by decide +kernel
#print axioms case0row6
theorem case0row7 : check [(0, 32), (0, 41), (0, 38), (0, 15), (0, 32)] 1 = true := by decide +kernel
#print axioms case0row7
theorem case1row0 : check [(0, 1), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms case1row0
theorem case1row1 : check [(0, 1), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms case1row1
theorem case1row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms case1row2
theorem case1row3 : check [(0, 16), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms case1row3
theorem case1row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case1row4
theorem case1row5 : ([(0, 1), (0, 4)] : List (Nat × Nat)).foldl prod (0,0) = (0, 5) := by decide +kernel
#print axioms case1row5
theorem case1row6 : ([(0, 32), (0, 8), (0, 2)] : List (Nat × Nat)).foldl prod (0,0) = (0, 42) := by decide +kernel
#print axioms case1row6
theorem case1row7 : ([(0, 32), (0, 41), (0, 38)] : List (Nat × Nat)).foldl prod (0,0) = (2, 47) := by decide +kernel
#print axioms case1row7
theorem case2row0 : check [(0, 1), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms case2row0
theorem case2row1 : check [(0, 1), (0, 32), (0, 8), (0, 169), (0, 128)] 0 = true := by decide +kernel
#print axioms case2row1
theorem case2row2 : check [(0, 4), (0, 32), (0, 2), (0, 166), (0, 128)] 0 = true := by decide +kernel
#print axioms case2row2
theorem case2row3 : check [(0, 16), (0, 8), (0, 2), (0, 154), (0, 128)] 0 = true := by decide +kernel
#print axioms case2row3
theorem case2row4 : check [(0, 21), (0, 169), (0, 166), (0, 154), (0, 128)] 1 = true := by decide +kernel
#print axioms case2row4
theorem case2row5 : check [(0, 16), (0, 21), (0, 10), (0, 15)] 0 = true := by decide +kernel
#print axioms case2row5
theorem case2row6 : check [(0, 32), (0, 8), (0, 2), (0, 10), (0, 32)] 0 = true := by decide +kernel
#print axioms case2row6
theorem case2row7 : check [(0, 32), (0, 169), (0, 166), (0, 15), (0, 32)] 1 = true := by decide +kernel
#print axioms case2row7
theorem case3row0 : check [(0, 1), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms case3row0
theorem case3row1 : check [(0, 1), (0, 32), (0, 8), (0, 169), (0, 128)] 0 = true := by decide +kernel
#print axioms case3row1
theorem case3row2 : check [(0, 4), (0, 32), (0, 2), (0, 166), (0, 128)] 0 = true := by decide +kernel
#print axioms case3row2
theorem case3row3 : check [(0, 16), (0, 8), (0, 2), (0, 154), (0, 128)] 0 = true := by decide +kernel
#print axioms case3row3
theorem case3row4 : check [(0, 21), (0, 169), (0, 166), (0, 154), (0, 128)] 1 = true := by decide +kernel
#print axioms case3row4
theorem case3row5 : check [(0, 1), (0, 4), (0, 64), (0, 69)] 0 = true := by decide +kernel
#print axioms case3row5
theorem case3row6 : check [(0, 32), (0, 8), (0, 2), (0, 64), (0, 106)] 0 = true := by decide +kernel
#print axioms case3row6
theorem case3row7 : check [(0, 32), (0, 169), (0, 166), (0, 69), (0, 106)] 1 = true := by decide +kernel
#print axioms case3row7
end Triangle
