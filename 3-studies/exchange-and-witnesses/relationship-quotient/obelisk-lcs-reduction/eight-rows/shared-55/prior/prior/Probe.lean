import Mathlib.Algebra.Group.Commute.Basic
import Obelisk
import Obelisk.Readings.BinarySign
namespace BranchStudy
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

section
variable {G : Type} [Group G]
-- Cancel the neighboring ratio in the unseeded four-cycle.
theorem cancelRemote (q h b : G) (hp : Commute (q*h) b) (hb : Commute h b) :
    Commute q b := by
  have eq := hp.eq
  rw [mul_assoc q, hb.eq, ← mul_assoc, ← mul_assoc] at eq
  exact mul_right_cancel eq
-- A commuting conjugator preserves a test.
theorem liftCommute (x y r : G) (xy : Commute x y) (ry : Commute r y) :
    Commute (r*x*r⁻¹) y := by
  have e : Commute r⁻¹ y := by
    show r⁻¹*y=y*r⁻¹
    apply mul_left_cancel (a := r)
    rw [← mul_assoc, mul_inv_cancel, one_mul, ← mul_assoc, ry.eq, mul_assoc,
        mul_inv_cancel,mul_one]
  exact (ry.mul_left xy).mul_left e
theorem independent (x y r s : G) (xy : Commute x y) (ry : Commute r y)
    (sx : Commute s x) (sr : Commute s r) :
    Commute (r*x*r⁻¹) (s*y*s⁻¹) := by
  exact (liftCommute y _ s (liftCommute x y r xy ry).symm
    (liftCommute x s r sx.symm sr.symm).symm).symm
theorem oddCycle (a b c d e z : G) (zz : z*z=1)
    (ab : a=z*b) (bc : b=z*c) (cd : c=z*d) (de : d=z*e) (ea : e=z*a) :
    z=1 := by
  have ac : a=c := by rw [ab,bc,← mul_assoc,zz,one_mul]
  have ce : c=e := by rw [cd,de,← mul_assoc,zz,one_mul]
  apply mul_right_cancel (b := a)
  rw [← ea, one_mul, ac, ce]
end
#print axioms cancelRemote
#print axioms liftCommute
#print axioms independent
#print axioms oddCycle
def disjoint (i j : Nat) : Bool :=
  let e := [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
  let a := e[i]!
  let b := e[j]!
  a.1 != b.1 && a.1 != b.2 && a.2 != b.1 && a.2 != b.2
def active (holes : List Nat) := (List.range 10).filter fun i => !holes.contains i
def witnesses (a u : List Nat) (g : Nat) := a.filter fun i => u.filter (disjoint i) == [g]
def step (a u : List Nat) := u.filter fun g => (witnesses a u g).isEmpty
def h29 := [0,2,3,4]
def a29 := active h29
theorem layers :
    step a29 h29 = [0,4] ∧ step a29 [0,4] = [4] ∧ step a29 [4] = [] ∧
    witnesses a29 [0,4] 0 = [7,8] ∧ witnesses a29 [4] 4 = [9] := by
  decide +kernel
#print axioms layers
-- A replacement flip can use an arbitrary site, even if inactive.
def avoid (a : List Nat) : Bool := a.all fun i => a.all fun j =>
  i == j || (((List.range 10).filter fun k => disjoint i k && disjoint j k).length ≤ 1 &&
    (List.range 10).any fun k => disjoint i k && k != j && !disjoint j k)
set_option maxHeartbeats 6000000 in
theorem reroutingGeometry : avoid (List.range 10) = true := by decide +kernel
#print axioms reroutingGeometry
def h54 := [1,2,4,5]
def a54 := active h54
theorem unseeded :
    step a54 h54 = h54 ∧ h54.all (fun g => (step a54 (step a54 (h54.erase g))).isEmpty) = true ∧
    step (active [1,3,4,5]) [1,3,4,5] = [] ∧
    step (active [3,4,5,7]) [4,5,7] = [] := by decide +kernel
#print axioms unseeded
abbrev Input := Bool × Bool
def erase (_ : Input) := [29,7,8]
def target (x : Input) := if x.1 then (if x.2 then 32 else 16) else (if x.2 then 16 else 8)
theorem collision : ¬ ∃ f : {y // ∃ x, erase x=y} → Nat,
    ∀ x, f ⟨erase x,x,rfl⟩ = target x := by
  intro h
  have t := (Obelisk.recovery_iff_constant_on_fibres erase target).mp h
    (false,false) (true,true) rfl
  exact (by decide +kernel : target (false,false) ≠ target (true,true)) t
theorem oneInsufficient (p : Input → Bool) :
    ¬ ∃ f : {y // ∃ x, (erase x,p x)=y} → Nat,
      ∀ x, f ⟨(erase x,p x),x,rfl⟩ = target x := by
  intro h
  have t := (Obelisk.recovery_iff_constant_on_fibres (fun x => (erase x,p x)) target).mp h
  have ne (x y : Input) (k : target x ≠ target y) : p x ≠ p y :=
    fun e => k (t x y (Prod.ext rfl e))
  have a := ne (false,false) (false,true) (by decide +kernel)
  have b := ne (false,true) (true,true) (by decide +kernel)
  have c := ne (false,false) (true,true) (by decide +kernel)
  have impossible : ∀ i j k : Bool, i ≠ j → j ≠ k → i ≠ k → False := by decide +kernel
  exact impossible _ _ _ a b c
theorem repair : ∃ f : {y // ∃ x, (erase x,x)=y} → Nat,
    ∀ x, f ⟨(erase x,x),x,rfl⟩ = target x := by
  apply (Obelisk.recovery_iff_constant_on_fibres (fun x => (erase x,x)) target).mpr
  exact fun _ _ h => congrArg target (congrArg Prod.snd h)
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms collision
#print axioms oneInsufficient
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
theorem twoPairs :
    cm 8 21 = false ∧ cm 41 16 = false ∧ cm 8 41 = true ∧ cm 8 16 = true ∧
    cm 21 41 = true ∧ cm 21 16 = true := by decide +kernel
#print axioms twoPairs
-- Concrete cases
theorem case0row0 : check [(0, 1), (0, 4), (0, 16), (0, 0), (0, 21), (0, 0)] 0 = true := by decide +kernel
#print axioms case0row0
theorem case0row1 : check [(0, 1), (0, 32), (0, 0), (0, 8), (0, 0), (0, 41)] 0 = true := by decide +kernel
#print axioms case0row1
theorem case0row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms case0row2
theorem case0row3 : check [(0, 16), (0, 0), (0, 0), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms case0row3
theorem case0row4 : check [(0, 21), (0, 0), (0, 0), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case0row4
theorem case0row5 : check [(0, 4), (0, 0), (0, 0), (0, 2), (0, 38), (0, 0), (0, 32)] 0 = true := by decide +kernel
#print axioms case0row5
theorem case0row6 : check [(0, 26), (0, 33), (2, 59)] 0 = true := by decide +kernel
#print axioms case0row6
theorem case0row7 : check [(0, 0), (0, 0), (0, 8), (0, 41), (0, 0), (0, 33)] 0 = true := by decide +kernel
#print axioms case0row7
theorem case1row0 : check [(0, 1), (0, 4), (0, 128), (0, 144), (0, 21), (0, 0)] 0 = true := by decide +kernel
#print axioms case1row0
theorem case1row1 : check [(0, 1), (0, 32), (0, 0), (0, 8), (0, 64), (0, 105)] 0 = true := by decide +kernel
#print axioms case1row1
theorem case1row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms case1row2
theorem case1row3 : check [(0, 128), (0, 144), (0, 0), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms case1row3
theorem case1row4 : check [(0, 21), (0, 0), (0, 64), (0, 105), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case1row4
theorem case1row5 : check [(0, 4), (0, 0), (0, 64), (0, 2), (0, 38), (0, 0), (0, 96)] 0 = true := by decide +kernel
#print axioms case1row5
theorem case1row6 : check [(0, 38), (0, 26), (2, 241), (2, 205)] 0 = true := by decide +kernel
#print axioms case1row6
theorem case1row7 : check [(0, 144), (0, 0), (0, 8), (0, 105), (0, 0), (2, 241)] 0 = true := by decide +kernel
#print axioms case1row7
theorem case2row0 : check [(0, 1), (0, 4), (0, 16), (0, 0), (0, 128), (0, 149)] 0 = true := by decide +kernel
#print axioms case2row0
theorem case2row1 : check [(0, 1), (0, 32), (0, 64), (0, 72), (0, 0), (0, 41)] 0 = true := by decide +kernel
#print axioms case2row1
theorem case2row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms case2row2
theorem case2row3 : check [(0, 16), (0, 0), (0, 64), (0, 72), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms case2row3
theorem case2row4 : check [(0, 128), (0, 149), (0, 0), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case2row4
theorem case2row5 : check [(0, 4), (0, 64), (0, 0), (0, 2), (0, 38), (0, 0), (0, 96)] 0 = true := by decide +kernel
#print axioms case2row5
theorem case2row6 : check [(0, 2), (0, 26), (2, 244), (0, 236)] 0 = true := by decide +kernel
#print axioms case2row6
theorem case2row7 : check [(0, 0), (0, 149), (0, 72), (0, 41), (0, 0), (2, 244)] 0 = true := by decide +kernel
#print axioms case2row7
theorem case3row0 : check [(0, 1), (0, 4), (0, 512), (0, 528), (0, 128), (0, 149)] 0 = true := by decide +kernel
#print axioms case3row0
theorem case3row1 : check [(0, 1), (0, 32), (0, 64), (0, 72), (0, 256), (0, 297)] 0 = true := by decide +kernel
#print axioms case3row1
theorem case3row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms case3row2
theorem case3row3 : check [(0, 512), (0, 528), (0, 64), (0, 72), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms case3row3
theorem case3row4 : check [(0, 128), (0, 149), (0, 256), (0, 297), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case3row4
theorem case3row5 : check [(0, 4), (0, 64), (0, 256), (0, 2), (0, 38), (0, 0), (0, 352)] 0 = true := by decide +kernel
#print axioms case3row5
theorem case3row6 : check [(0, 2), (0, 38), (0, 26), (0, 996), (0, 986)] 0 = true := by decide +kernel
#print axioms case3row6
theorem case3row7 : check [(0, 528), (0, 149), (0, 72), (0, 297), (0, 0), (0, 996)] 0 = true := by decide +kernel
#print axioms case3row7
end BranchStudy
