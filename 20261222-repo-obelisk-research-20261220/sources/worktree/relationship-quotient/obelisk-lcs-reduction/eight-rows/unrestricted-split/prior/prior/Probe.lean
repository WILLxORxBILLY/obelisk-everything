import Mathlib.Tactic.Abel
import Obelisk
import Obelisk.Readings.BinarySign
namespace PrivateRows
section
variable {R : Type} [Ring R]

theorem component (x y : R) (h : x*(1-y)=0) (k : (1-x)*y=0) :
    x=y ∧ x*x=x := by
  rw [mul_sub,mul_one] at h
  rw [sub_mul,one_mul] at k
  have e := (sub_eq_zero.mp h).trans (sub_eq_zero.mp k).symm
  exact ⟨e, by simpa only [← e] using (sub_eq_zero.mp h).symm⟩

theorem projectorSquares (x y : R) (xx : x*x=1) (yy : y*y=1) :
    (x+y)*(x+y) = 1+1+(x*y+y*x) ∧
    (x-y)*(x-y) = 1+1-(x*y+y*x) := by
  simp only [add_mul,mul_add,sub_mul,mul_sub,xx,yy]
  constructor <;> abel

theorem realCentral (x y : R) (xx : x*x=1) (yy : y*y=1) :
    Commute x (x*y+y*x) ∧ Commute y (x*y+y*x) := by
  constructor
  · show x*(x*y+y*x)=(x*y+y*x)*x
    rw [mul_add,add_mul,← mul_assoc x x,xx,one_mul,mul_assoc y x,xx,mul_one,
        mul_assoc,add_comm]
  · show y*(x*y+y*x)=(x*y+y*x)*y
    rw [mul_add,add_mul,← mul_assoc y y,yy,one_mul,mul_assoc x y,yy,mul_one,
        mul_assoc,add_comm]

theorem signedProjection (e x : R) (ee : e*e=1) :
    e*(x+e*x*e)*e=x+e*x*e ∧ e*(x-e*x*e)*e= -(x-e*x*e) := by
  have h : e*(e*x*e)*e=x := by
    rw [← mul_assoc e,← mul_assoc e e,ee,one_mul,mul_assoc,ee,mul_one]
  rw [mul_add,add_mul,h,mul_sub,sub_mul,h,neg_sub,add_comm]
  exact ⟨rfl,rfl⟩

-- C = A T, T fixed up to sign. The two transported ratios coincide up to sign.
theorem ratio (x y t : R) (tt : t*t=1) (xt : Commute x t) :
    y*t*(x*t)=y*x ∧ -(y*t)*(x*t)= -(y*x) := by
  have h : y*t*(x*t)=y*x := by
    rw [mul_assoc,← mul_assoc t,← xt.eq,mul_assoc x,tt,mul_one]
  rw [neg_mul,h]
  exact ⟨rfl,rfl⟩

theorem transported (a d e f : R) (dd : d*d=1) (ff : f*f=1)
    (de : Commute d e) (da : Commute d a) (df : Commute d f) (ef : Commute e f) :
    f*((d*e*f)*a*(f*e*d))*f=e*a*e := by
  have t : f*(d*e*f)=d*e := by
    rw [← mul_assoc, (df.symm.mul_right ef.symm).eq,mul_assoc,ff,mul_one]
  have u : f*e*d*f=e*d := by
    rw [mul_assoc f e d, (ef.symm.mul_right df.symm).eq,mul_assoc,ff,mul_one]
  rw [← mul_assoc f,← mul_assoc f,t,mul_assoc (d*e*a),u,
      de.eq,mul_assoc e d a,da.eq,← de.eq]
  simp only [mul_assoc, show ∀ z : R, d*(d*z)=z from fun z => by rw [← mul_assoc,dd,one_mul]]
end
#print axioms component
#print axioms projectorSquares
#print axioms realCentral
#print axioms signedProjection
#print axioms ratio
#print axioms transported
section
variable {G : Type} [Group G]
-- If u*v is central then commuting with v suffices to commute with u.
theorem otherExpression (x u v : G) (h : Commute x (u*v)) (k : Commute x v) :
    Commute x u := by
  apply show x*u=u*x → Commute x u from fun t => t
  apply mul_right_cancel (b := v)
  rw [mul_assoc,h.eq,mul_assoc,← k.eq,mul_assoc]

-- The exchange word a*e*a*e becomes an involution when it commutes with a.
theorem defectOrder (a e : G) (aa : a*a=1) (ee : e*e=1)
    (h : Commute a (a*e*a*e)) :
    (a*e*a*e)*(a*e*a*e)=1 := by
  have t : a*e*a*e=e*a*e*a := by
    have k := congrArg (fun z => z*a) h.eq
    change a*(a*e*a*e)*a=(a*e*a*e)*a*a at k
    rw [← mul_assoc a (a*e*a),← mul_assoc a (a*e),← mul_assoc a a,aa,one_mul,
        mul_assoc (a*e*a*e),aa,mul_one] at k
    exact k.symm
  conv => lhs; rhs; rw [t]
  simp only [mul_assoc,aa,
      show ∀ x : G, a*(a*x)=x from fun x => by rw [← mul_assoc,aa,one_mul],
      show ∀ x : G, e*(e*x)=x from fun x => by rw [← mul_assoc,ee,one_mul]]
end
#print axioms otherExpression
#print axioms defectOrder

-- Domains are the two supplied placements at 12. True denotes c.
def record (_ : Bool) := ((1,3,6) : Nat × Nat × Nat)
def cost (c : Bool) : Nat := if c then 16 else 8
theorem collision :
    ¬ ∃ f : {y // ∃ a, record a = y} → Nat,
      ∀ a, f ⟨record a,a,rfl⟩ = cost a := by
  intro h
  have r := (Obelisk.recovery_iff_constant_on_fibres record cost).mp h false true rfl
  exact (by decide +kernel : cost false ≠ cost true) r
theorem repair :
    ∃ f : {y // ∃ a, (record a,a) = y} → Nat,
      ∀ a, f ⟨(record a,a),a,rfl⟩ = cost a := by
  apply (Obelisk.recovery_iff_constant_on_fibres (fun a => (record a,a)) cost).mpr
  exact fun _ _ h => congrArg cost (congrArg Prod.snd h)

open Obelisk.BinarySign
theorem compiled (a b : Word 6) (v : Mask 6) (p : Fin 4) (h : a.mul b = b.mul a) :
    a.act (b.act v p).1 (b.act v p).2 = b.act (a.act v p).1 (a.act v p).2 := by
  rw [← compiled_action, ← compiled_action, h]
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms collision
#print axioms repair
#print axioms compiled
set_option synthInstance.maxSize 8192
-- Exact rows
set_option maxHeartbeats 5000000
def countBits (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => n%2 + countBits (n/2) k
def prod (a b : Nat × Nat) : Nat × Nat :=
  ((a.1 + b.1 + 2 * countBits ((a.2 >>> 1) &&& b.2 &&& 1365) 12) % 4, a.2 ^^^ b.2)
def check (row : List (Nat × Nat)) (b : Nat) : Bool :=
  (row.all fun a => prod a a == (0,0) && row.all fun c => prod a c == prod c a) &&
    row.foldl prod (0,0) == (2*b,0)

theorem carriers0 : ∀ x3 x7 : Bool, x7 = true → x3 = true → x3 = true ∧ x7 = true := by decide +kernel
#print axioms carriers0
theorem case0row0 : check [(0, 1), (0, 4), (0, 16), (0, 0), (0, 21)] 0 = true := by decide +kernel
#print axioms case0row0
theorem case0row1 : check [(0, 1), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms case0row1
theorem case0row2 : check [(0, 4), (0, 32), (0, 0), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms case0row2
theorem case0row3 : check [(0, 16), (0, 8), (0, 0), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms case0row3
theorem case0row4 : check [(0, 0), (0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case0row4
theorem case0row5 : check [(0, 1), (0, 0), (0, 1)] 0 = true := by decide +kernel
#print axioms case0row5
theorem case0row6 : check [(0, 0), (0, 32), (0, 2), (0, 34)] 0 = true := by decide +kernel
#print axioms case0row6
theorem case0row7 : check [(0, 21), (0, 21)] 0 = true := by decide +kernel
#print axioms case0row7
theorem carriers1 : ∀ x3 x7 : Bool, x7 = true → x3 = false → x3 = false ∧ x7 = true := by decide +kernel
#print axioms carriers1
theorem case1row0 : check [(0, 1), (0, 4), (0, 16), (0, 85), (0, 64)] 0 = true := by decide +kernel
#print axioms case1row0
theorem case1row1 : check [(0, 1), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms case1row1
theorem case1row2 : check [(0, 4), (0, 32), (0, 128), (0, 130), (0, 38)] 0 = true := by decide +kernel
#print axioms case1row2
theorem case1row3 : check [(0, 16), (0, 8), (0, 128), (0, 130), (0, 26)] 0 = true := by decide +kernel
#print axioms case1row3
theorem case1row4 : check [(0, 85), (0, 64), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case1row4
theorem case1row5 : check [(0, 1), (0, 128), (0, 129)] 0 = true := by decide +kernel
#print axioms case1row5
theorem case1row6 : check [(0, 85), (0, 130), (0, 215)] 0 = true := by decide +kernel
#print axioms case1row6
theorem case1row7 : check [(0, 64), (0, 32), (0, 96)] 0 = true := by decide +kernel
#print axioms case1row7
theorem carriers2 : ∀ x0 x4 x5 x6 x7 x8 x9 : Bool, x0 ≠ x9 → x5 = true → x9 = true → x4 = false → x6 = true → x8 = true → x4 = false → x7 = false → x0 = false ∧ x4 = false ∧ x5 = true ∧ x6 = true ∧ x7 = false ∧ x8 = true ∧ x9 = true := by decide +kernel
#print axioms carriers2
theorem case2row0 : check [(0, 65), (0, 64), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms case2row0
theorem case2row1 : check [(0, 65), (0, 64), (0, 32), (0, 0), (0, 256), (0, 264), (0, 0), (0, 41)] 0 = true := by decide +kernel
#print axioms case2row1
theorem case2row2 : check [(0, 4), (0, 32), (0, 0), (0, 130), (0, 128), (0, 512), (0, 550)] 0 = true := by decide +kernel
#print axioms case2row2
theorem case2row3 : check [(0, 16), (0, 256), (0, 264), (0, 130), (0, 128), (0, 0), (0, 26)] 0 = true := by decide +kernel
#print axioms case2row3
theorem case2row4 : check [(0, 21), (0, 0), (0, 41), (0, 512), (0, 550), (0, 0), (0, 26)] 1 = true := by decide +kernel
#print axioms case2row4
theorem case2row5 : check [(0, 65), (0, 4), (0, 32), (0, 256), (0, 130), (0, 0), (0, 487)] 0 = true := by decide +kernel
#print axioms case2row5
theorem case2row6 : check [(0, 16), (0, 21), (0, 0), (0, 0), (0, 128), (0, 512), (0, 645)] 0 = true := by decide +kernel
#print axioms case2row6
theorem case2row7 : check [(0, 64), (0, 264), (0, 41), (0, 550), (0, 26), (0, 861)] 0 = true := by decide +kernel
#print axioms case2row7
theorem carriers3 : ∀ x1 x2 x3 x4 x6 x7 x8 : Bool, x7 = true → x1 = false → x1 = false → x2 ≠ x6 → x3 = true → x4 = false → x8 = true → x6 ≠ x7 → x1 = false ∧ x2 = true ∧ x3 = true ∧ x4 = false ∧ x6 = false ∧ x7 = true ∧ x8 = true := by decide +kernel
#print axioms carriers3
theorem case3row0 : check [(0, 1), (0, 68), (0, 64), (0, 256), (0, 272), (0, 1024), (0, 1045)] 0 = true := by decide +kernel
#print axioms case3row0
theorem case3row1 : check [(0, 1), (0, 32), (0, 0), (0, 8), (0, 169), (0, 128)] 0 = true := by decide +kernel
#print axioms case3row1
theorem case3row2 : check [(0, 68), (0, 64), (0, 32), (0, 0), (0, 2048), (0, 2050), (0, 512), (0, 550)] 0 = true := by decide +kernel
#print axioms case3row2
theorem case3row3 : check [(0, 256), (0, 272), (0, 8), (0, 2048), (0, 2050), (0, 26)] 0 = true := by decide +kernel
#print axioms case3row3
theorem case3row4 : check [(0, 1024), (0, 1045), (0, 169), (0, 128), (0, 512), (0, 550), (0, 26)] 1 = true := by decide +kernel
#print axioms case3row4
theorem case3row5 : check [(0, 1), (0, 68), (0, 256), (0, 32), (0, 169), (0, 2048), (0, 2508)] 0 = true := by decide +kernel
#print axioms case3row5
theorem case3row6 : check [(0, 64), (0, 1024), (0, 0), (0, 8), (0, 512), (0, 26), (0, 1618)] 0 = true := by decide +kernel
#print axioms case3row6
theorem case3row7 : check [(0, 272), (0, 1045), (0, 128), (0, 2050), (0, 550), (0, 4001)] 0 = true := by decide +kernel
#print axioms case3row7
end PrivateRows
