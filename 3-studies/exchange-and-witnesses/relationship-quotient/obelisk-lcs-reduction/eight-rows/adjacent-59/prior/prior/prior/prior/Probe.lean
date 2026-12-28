import Mathlib.Algebra.Group.Commute.Basic
import Obelisk
import Obelisk.Readings.BinarySign
namespace PathStudy
section
variable {G : Type} [Group G]
-- Endpoint flip factors cancel in D A D A even for a nonscalar M.
theorem endpoint (d a m : G) (md : Commute m d) (ma : Commute m a)
    (mm : m*m=1) : d*(m*a)*d*(m*a)=d*a*d*a := by
  rw [← mul_assoc d m, md.symm.eq, mul_assoc m d, mul_assoc m (d*a),
    ← mul_assoc, ((md.mul_right ma).mul_right md).eq,
    mul_assoc (d*a*d), mm, mul_one]
theorem commonSquare (a b g v : G)
    (h : v*g*v=a*a*g) (k : v*g*v=b*b*g) : a*a=b*b :=
  mul_right_cancel (h.symm.trans k)
theorem corrected (f r s : G) (comm : Commute (f*f) s)
    (sq : s*s=r*r) (ok : f*f*r*(f*f*r)=1)
    (fr : Commute (f*f) r) : f*f*s*(f*f*s)=1 := by
  rw [mul_assoc (f*f), ← mul_assoc s, ← comm.eq, mul_assoc (f*f), sq]
  rw [mul_assoc (f*f), ← mul_assoc r, ← fr.eq, mul_assoc (f*f)] at ok
  exact ok
-- A commutation test on two sites equates their local defects.
theorem defect (u v a b : G) (uu : u*u=1) (vv : v*v=1) (uv : Commute u v)
    (h : a*v=b*u) : a*u=b*v := by
  have e := congrArg (fun t => t*v*u) h
  change a*v*v*u=b*u*v*u at e
  rwa [mul_assoc a,vv,mul_one,mul_assoc b,uv.eq,← mul_assoc b,mul_assoc (b*v),uu,mul_one] at e
theorem separate (x y d e : G) (xy : x=y) (acts : d*x*d⁻¹=e*x*e⁻¹)
    (fixes : Commute e y) : Commute d x := by
  have a : d*x*d⁻¹=x := by rw [acts,xy,fixes.eq,mul_assoc,mul_inv_cancel,mul_one]
  show d*x=x*d
  exact mul_inv_eq_iff_eq_mul.mp a
-- Reroute a missing neighboring c action via its complementary two.
theorem reroute (g h t u : G) (gg : g*g=1) (hh : h*h=1)
    (h1 : g*h*t*u=u*(g*h*t)) : t*u=h*g*u*(g*h*t) := by
  rw [mul_assoc h g, mul_assoc h (g*u), mul_assoc g u, ← h1]
  simp only [← mul_assoc]
  rw [mul_assoc h g g,gg,mul_one,hh,one_mul]
end
#print axioms endpoint
#print axioms commonSquare
#print axioms corrected
#print axioms defect
#print axioms separate
#print axioms reroute

def path : List Nat := [6,7,3,5,8]
def holes : List Nat := [0,1,2,4]
def disjoint (i j : Nat) : Bool :=
  let e := [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
  let a := e[i]!
  let b := e[j]!
  a.1 != b.1 && a.1 != b.2 && a.2 != b.1 && a.2 != b.2
theorem geometry :
    (path ++ [9]).map (fun i => path.filter (disjoint i)) =
      [[7],[6,3],[7,5],[3,8],[5],[]] ∧
    (path ++ [9]).map (fun i => holes.filter (disjoint i)) =
      [[1,2],[0],[4],[1],[0,2],[0,1,4]] := by decide +kernel
#print axioms geometry
-- Equal directions after deletion of a common neighbor.
theorem twoRoutes (p q r : Bool) (h : ((p ^^ q) ^^ r)=false) :
    (p ^^ q)=r ∧ (p ^^ r)=q ∧ (q ^^ r)=p := by
  cases p <;> cases q <;> cases r <;> revert h <;> decide +kernel
#print axioms twoRoutes
-- On the rigid system P24 fixed by both products forces a negative G01.
theorem forcedHole (g : Bool) (h : (g ^^ true)=false) : g=true := by
  cases g <;> revert h <;> decide +kernel
#print axioms forcedHole
def erase (_ : Bool) := [23,0,7,8,9]
def minimum (b : Bool) := if b then 16 else 8
theorem collision : ¬ ∃ f : {y // ∃ x, erase x=y} → Nat,
    ∀ x, f ⟨erase x,x,rfl⟩ = minimum x := by
  intro h
  have t := (Obelisk.recovery_iff_constant_on_fibres erase minimum).mp h false true rfl
  exact (by decide +kernel : minimum false ≠ minimum true) t
theorem repair : ∃ f : {y // ∃ x, (erase x,x)=y} → Nat,
    ∀ x, f ⟨(erase x,x),x,rfl⟩ = minimum x := by
  apply (Obelisk.recovery_iff_constant_on_fibres (fun x => (erase x,x)) minimum).mpr
  exact fun _ _ h => congrArg minimum (congrArg Prod.snd h)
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
def possible (b : Bool) (w : Nat) (g c : Bool) : Bool :=
  let x := if g then 1 else 0
  let y := if c then 2 else 0
  let v := w ^^^ x ^^^ y ^^^ 8
  (cm x y && cm w x && cm w y && cm w 8 && cm w 41 && cm w 21 && cm w 26 &&
   cm 21 (2 ^^^ y) && (if b then cm v 38 else cm w 38))
set_option maxHeartbeats 12000000 in
theorem oneQubitMissing :
    (List.range 64).all (fun w => [false,true].all fun g =>
      [false,true].all fun c => !(possible true w g c)) = true ∧
    possible false 0 false true = true := by decide +kernel
#print axioms oneQubitMissing
-- Concrete cases
theorem case0row0 : check [(0, 1), (0, 0), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms case0row0
theorem case0row1 : check [(0, 1), (0, 0), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms case0row1
theorem case0row2 : check [(0, 4), (0, 32), (0, 0), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms case0row2
theorem case0row3 : check [(0, 16), (0, 8), (0, 0), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms case0row3
theorem case0row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case0row4
theorem case0row5 : check [(0, 21), (0, 41), (0, 0), (0, 38), (0, 26), (0, 0), (2, 0)] 0 = true := by decide +kernel
#print axioms case0row5
theorem case0row6 : check [(0, 10), (0, 10)] 0 = true := by decide +kernel
#print axioms case0row6
theorem case0row7 : check [(0, 0), (0, 8), (0, 2), (0, 0), (0, 10)] 0 = true := by decide +kernel
#print axioms case0row7
theorem case1row0 : check [(0, 128), (0, 129), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms case1row0
theorem case1row1 : check [(0, 128), (0, 129), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms case1row1
theorem case1row2 : check [(0, 4), (0, 32), (0, 64), (0, 66), (0, 38)] 0 = true := by decide +kernel
#print axioms case1row2
theorem case1row3 : check [(0, 16), (0, 8), (0, 64), (0, 66), (0, 26)] 0 = true := by decide +kernel
#print axioms case1row3
theorem case1row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case1row4
theorem case1row5 : check [(0, 21), (0, 41), (0, 64), (0, 26), (0, 0), (2, 102)] 0 = true := by decide +kernel
#print axioms case1row5
theorem case1row6 : check [(0, 38), (2, 203), (0, 237)] 0 = true := by decide +kernel
#print axioms case1row6
theorem case1row7 : check [(0, 129), (0, 8), (0, 66), (0, 0), (2, 203)] 0 = true := by decide +kernel
#print axioms case1row7
theorem case2row0 : check [(0, 512), (0, 513), (0, 4), (0, 16), (0, 21), (0, 128), (0, 128)] 0 = true := by decide +kernel
#print axioms case2row0
theorem case2row1 : check [(0, 512), (0, 513), (0, 32), (0, 8), (0, 41), (0, 128), (0, 128)] 0 = true := by decide +kernel
#print axioms case2row1
theorem case2row2 : check [(0, 4), (0, 32), (0, 2), (0, 38), (0, 128), (0, 128)] 0 = true := by decide +kernel
#print axioms case2row2
theorem case2row3 : check [(0, 16), (0, 8), (0, 2), (0, 384), (0, 282), (0, 128)] 0 = true := by decide +kernel
#print axioms case2row3
theorem case2row4 : check [(0, 21), (0, 41), (0, 38), (0, 384), (0, 282), (0, 128)] 1 = true := by decide +kernel
#print axioms case2row4
theorem case2row5 : check [(0, 8), (0, 2), (0, 384), (0, 576), (2, 970)] 0 = true := by decide +kernel
#print axioms case2row5
theorem case2row6 : check [(0, 21), (0, 41), (0, 38), (0, 282), (0, 64), (2, 320)] 0 = true := by decide +kernel
#print axioms case2row6
theorem case2row7 : check [(0, 512), (0, 576), (0, 64)] 0 = true := by decide +kernel
#print axioms case2row7
end PathStudy
