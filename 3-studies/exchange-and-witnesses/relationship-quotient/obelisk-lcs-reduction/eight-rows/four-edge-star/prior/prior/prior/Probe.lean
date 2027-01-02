import Mathlib.Algebra.Group.Commute.Basic
import Obelisk
import Obelisk.Readings.BinarySign
namespace PartialPrivate
section
variable {G : Type} [Group G]
-- With x commuting with c times the other two neighbours, the pair implements c.
theorem reroute (x c y : G) (cc : c*c=1) (yy : y*y=1)
    (h : Commute x (c*y)) : c*x*c=y*x*y := by
  have q := congrArg (fun z => c*z*y) h.eq
  change c*(x*(c*y))*y=c*(c*y*x)*y at q
  rw [← mul_assoc c (c*y),← mul_assoc c c,cc,one_mul,
      ← mul_assoc x c,← mul_assoc c (x*c),mul_assoc (c*(x*c)),yy,mul_one,
      ← mul_assoc] at q
  exact q

theorem isolatedFlip (c y x k : G) (cc : c*c=1) (yy : y*y=1)
    (kk : k*k=1) (h : Commute x (c*y)) (kx : Commute k x)
    (ky : Commute k y) : (k*c*k)*x*(k*c*k)=c*x*c := by
  have t : k*x*k=x := by rw [kx.eq,mul_assoc,kk,mul_one]
  have e : Commute k (c*x*c) := by
    rw [reroute x c y cc yy h]
    exact (ky.mul_right kx).mul_right ky
  calc
    _ = k*(c*(k*x*k)*c)*k := by simp only [mul_assoc]
    _ = _ := by rw [t,e.eq,mul_assoc,kk,mul_one]

theorem factorAction (v w x : G) (ww : w*w=1) (wx : Commute w x)
    (wv : Commute w v) : (w*v)*x*(w*v)=v*x*v := by
  rw [wv.eq,mul_assoc v w,wx.eq,mul_assoc,mul_assoc x,← wv.eq,← mul_assoc w w,ww,one_mul,mul_assoc]

theorem independentImages (a b v w : G)
    (ab : Commute a b) (av : Commute a v) (bw : Commute b w)
    (vw : Commute v w) : Commute (w*a*w) (v*b*v) := by
  have m : Commute v (w*a*w) := (vw.mul_right av.symm).mul_right vw
  exact (m.symm.mul_right ((bw.mul_right ab.symm |>.mul_right bw).symm)).mul_right m.symm

theorem splitObstruction (w c x : G) (eq : w=c) (test : Commute w x)
    (bad : ¬ Commute c x) : False := bad (eq ▸ test)
end
#print axioms reroute
#print axioms isolatedFlip
#print axioms factorAction
#print axioms independentImages
#print axioms splitObstruction
-- Coordinates 02,03,04,12,13,14. The full six is the only nonempty cut here.
def px (u : Bool) (x : Nat) := if u then x else 0
theorem sixCut : ∀ a b c d e f : Bool, a=true →
    (px a 4 ^^^ px b 16 ^^^ px c 21 ^^^ px d 32 ^^^ px e 8 ^^^ px f 41)=0 →
    b && c && d && e && f = true := by decide +kernel
theorem cycleKernel : ∀ a b c d e f : Bool,
    (e=f ∧ d=f ∧ d=e ∧ b=c ∧ a=c ∧ a=b) ↔
    (a=b ∧ b=c ∧ d=e ∧ e=f) := by decide +kernel
#print axioms sixCut
#print axioms cycleKernel
def erased (_ : Bool) := ((6,9) : Nat × Nat)
def dim (closed : Bool) := if closed then 32 else 8
theorem collision : ¬ ∃ f : {y // ∃ x, erased x=y} → Nat,
    ∀ x, f ⟨erased x,x,rfl⟩ = dim x := by
  intro h
  have t := (Obelisk.recovery_iff_constant_on_fibres erased dim).mp h false true rfl
  exact (by decide +kernel : dim false ≠ dim true) t
theorem repair : ∃ f : {y // ∃ x, (erased x,x)=y} → Nat,
    ∀ x, f ⟨(erased x,x),x,rfl⟩ = dim x := by
  apply (Obelisk.recovery_iff_constant_on_fibres (fun x => (erased x,x)) dim).mpr
  exact fun _ _ h => congrArg dim (congrArg Prod.snd h)
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms collision
#print axioms repair
open Obelisk.BinarySign
theorem compiled (a b : Word 5) (v : Mask 5) (p : Fin 4) (h : a.mul b = b.mul a) :
    a.act (b.act v p).1 (b.act v p).2 = b.act (a.act v p).1 (a.act v p).2 := by
  rw [← compiled_action, ← compiled_action, h]
#print axioms compiled
-- Boundary at vertex zero is odd for any allowed edge syndrome.
theorem needHeavy : ∀ t0 t1 t2 t3 : Bool,
    t0 = false → t1 = true → t2 = false → t3 = false →
    (t0 ^^ t1 ^^ t2 ^^ t3) = true := by decide +kernel
-- Endpoints of 02,13,14 sum to the support 0234.
theorem heavySyndrome : (5 : Nat) ^^^ 10 ^^^ 18 = 29 := by decide +kernel
#print axioms needHeavy
#print axioms heavySyndrome
-- An odd total parity in a fully tested pair would violate commutation.
theorem cancelTwo (x y : Bool) : x ^^ y = false ↔ x = y := by
  cases x <;> cases y <;> decide +kernel
#print axioms cancelTwo
-- Exact rows
set_option maxHeartbeats 5000000
def countBits (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => n%2 + countBits (n/2) k
def prod (a b : Nat × Nat) : Nat × Nat :=
  ((a.1 + b.1 + 2 * countBits ((a.2 >>> 1) &&& b.2 &&& 341) 10) % 4, a.2 ^^^ b.2)
def check (row : List (Nat × Nat)) (b : Nat) : Bool :=
  (row.all fun a => prod a a == (0,0) && row.all fun c => prod a c == prod c a) &&
    row.foldl prod (0,0) == (2*b,0)

theorem case0row0 : check [(0, 1), (0, 0), (0, 4), (0, 16), (0, 0), (0, 21), (0, 0)] 0 = true := by decide +kernel
#print axioms case0row0
theorem case0row1 : check [(0, 1), (0, 32), (0, 0), (0, 8), (0, 0), (0, 41), (0, 0)] 0 = true := by decide +kernel
#print axioms case0row1
theorem case0row2 : check [(0, 0), (0, 4), (0, 32), (0, 0), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms case0row2
theorem case0row3 : check [(0, 16), (0, 0), (0, 8), (0, 0), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms case0row3
theorem case0row4 : check [(0, 21), (0, 0), (0, 41), (0, 0), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case0row4
theorem case0row5 : check [(0, 0), (0, 16), (0, 21), (0, 26), (0, 31)] 0 = true := by decide +kernel
#print axioms case0row5
theorem case0row6 : check [(0, 32), (0, 8), (0, 41), (0, 1)] 0 = true := by decide +kernel
#print axioms case0row6
theorem case0row7 : check [(0, 4), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 4)] 0 = true := by decide +kernel
#print axioms case0row7
theorem case1row0 : check [(0, 1), (0, 64), (0, 68), (0, 256), (0, 272), (0, 320), (0, 341)] 0 = true := by decide +kernel
#print axioms case1row0
theorem case1row1 : check [(0, 1), (0, 512), (0, 544), (0, 128), (0, 136), (0, 640), (0, 681)] 0 = true := by decide +kernel
#print axioms case1row1
theorem case1row2 : check [(0, 64), (0, 68), (0, 512), (0, 544), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms case1row2
theorem case1row3 : check [(0, 256), (0, 272), (0, 128), (0, 136), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms case1row3
theorem case1row4 : check [(0, 320), (0, 341), (0, 640), (0, 681), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case1row4
theorem case1row5 : check [(0, 64), (0, 256), (0, 320), (0, 26), (0, 26)] 0 = true := by decide +kernel
#print axioms case1row5
theorem case1row6 : check [(0, 512), (0, 128), (0, 640), (0, 0)] 0 = true := by decide +kernel
#print axioms case1row6
theorem case1row7 : check [(0, 68), (0, 272), (0, 341), (0, 544), (0, 136), (0, 681)] 0 = true := by decide +kernel
#print axioms case1row7
theorem case2row0 : check [(0, 1), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms case2row0
theorem case2row1 : check [(0, 1), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms case2row1
theorem case2row2 : check [(0, 4), (0, 32), (0, 2), (0, 38)] 0 = true := by decide +kernel
#print axioms case2row2
theorem case2row3 : check [(0, 16), (0, 8), (0, 2), (0, 26)] 0 = true := by decide +kernel
#print axioms case2row3
theorem case2row4 : check [(0, 21), (0, 41), (0, 38), (0, 26)] 1 = true := by decide +kernel
#print axioms case2row4
theorem case2row5 : check [(0, 2), (0, 16), (0, 18)] 0 = true := by decide +kernel
#print axioms case2row5
theorem case2row6 : check [(0, 38), (0, 17), (0, 55)] 0 = true := by decide +kernel
#print axioms case2row6
theorem case2row7 : check [(0, 1), (0, 16), (0, 17)] 0 = true := by decide +kernel
#print axioms case2row7
theorem case3row0 : check [(0, 1), (0, 132), (0, 16), (0, 21), (0, 128)] 0 = true := by decide +kernel
#print axioms case3row0
theorem case3row1 : check [(0, 1), (0, 32), (0, 136), (0, 169)] 0 = true := by decide +kernel
#print axioms case3row1
theorem case3row2 : check [(0, 132), (0, 32), (0, 2), (0, 38), (0, 128)] 0 = true := by decide +kernel
#print axioms case3row2
theorem case3row3 : check [(0, 16), (0, 136), (0, 2), (0, 26), (0, 128)] 0 = true := by decide +kernel
#print axioms case3row3
theorem case3row4 : check [(0, 21), (0, 169), (0, 38), (0, 26), (0, 128)] 1 = true := by decide +kernel
#print axioms case3row4
theorem case3row5 : check [(0, 1), (0, 64), (0, 65)] 0 = true := by decide +kernel
#print axioms case3row5
theorem case3row6 : check [(0, 132), (0, 95), (2, 219)] 0 = true := by decide +kernel
#print axioms case3row6
theorem case3row7 : check [(0, 16), (0, 21), (0, 26), (0, 64), (0, 95)] 0 = true := by decide +kernel
#print axioms case3row7

def exchange (x y : Nat) := prod (0,x) (0,y) != prod (0,y) (0,x)
def allowed (x : Nat) := !exchange x 1 && !exchange x 2 && !exchange (x ^^^ 1) 38
theorem forcedSplit : (List.range 64).filter allowed = [8,12,16,20,40,44,48,52] := by
  decide +kernel
#print axioms forcedSplit
end PartialPrivate
