import Mathlib.Algebra.Group.Commute.Basic
import Obelisk
import Obelisk.Readings.BinarySign
namespace SharedStudy
section
variable {G : Type} [Group G]
-- The two commuting non-c products force opposite ratios.
theorem opposite (a b a' b' z : G) (aa : a*a=1) (bb : b*b=1)
    (ab : Commute a b) (h : a'*b=z*(b'*a)) : a'*a=z*(b'*b) := by
  have k := congrArg (fun t => t*b*a) h
  change a'*b*b*a=z*(b'*a)*b*a at k
  rwa [mul_assoc a', bb, mul_one, mul_assoc z, mul_assoc z, mul_assoc b',
    ab.eq, ← mul_assoc b', mul_assoc (b'*b), aa, mul_one] at k
theorem flipInverse (q v : G) (h : q=v) (k : q⁻¹=v) : q*q=1 := by
  calc
    _ = q*q⁻¹ := congrArg (q * ·) (h.trans k.symm)
    _ = 1 := mul_inv_cancel q
-- Equal exchange signs imply a commuting product.
theorem parallelSign (u v t z : G) (hu : u*t=z*(t*u)) (hv : v*t=z*(t*v))
    (hz : Commute u z) (zz : z*z=1) : Commute (u*v) t := by
  show u*v*t=t*(u*v)
  rw [mul_assoc, hv, ← mul_assoc u z, hz.eq, mul_assoc z, ← mul_assoc u t, hu,
      mul_assoc z (t*u), ← mul_assoc z z, zz, one_mul, mul_assoc]
-- An untested hole touching only one of two locked companions acts trivially.
theorem lockedRemote (x y g : G) (locked : Commute (x*y) g) (remote : Commute y g) :
    Commute x g := by
  have e := locked.eq
  rw [mul_assoc x y, remote.eq, ← mul_assoc, ← mul_assoc] at e
  exact mul_right_cancel e
-- The strict price of saturation, given the scalar-commutant implication.
theorem sharedObstruction (x y w v z : G) (nz : z ≠ 1)
    (wx : Commute w x) (vy : Commute v y) (neg : (w*v)*y=z*(y*(w*v)))
    (family : G → Prop)
    (sat : ∀ d : G, (∀ t, family t → Commute d t) → Commute d w)
    (same : ∀ t, family t → ∃ e, x*t=e*(t*x) ∧ y*t=e*(t*y) ∧ Commute x e ∧ e*e=1) :
    False := by
  have lock : Commute (x*y) w := by
    apply sat
    intro t ht
    obtain ⟨e,h,k,l,m⟩ := same t ht
    exact parallelSign x y t e h k l m
  have wy : Commute w y := by
    have e := lock.eq
    rw [mul_assoc, ← mul_assoc w x, wx.eq, mul_assoc x w] at e
    exact mul_left_cancel e.symm
  have e := (wy.mul_left vy).eq.symm.trans neg
  apply nz
  apply mul_right_cancel (b := y*(w*v))
  rw [one_mul]
  exact e.symm
end
#print axioms opposite
#print axioms flipInverse
#print axioms parallelSign
#print axioms lockedRemote
#print axioms sharedObstruction
def adj (i : Nat) := ([896,608,336,176,524,266,134,73,37,19] : List Nat)[i]!
def common (i j : Nat) (u : Nat) := (adj i &&& u) == (adj j &&& u)
theorem commonRows :
    common 7 8 387 = true ∧ common 5 6 99 = true ∧
    (adj 7 &&& 387) = 1 ∧ (adj 5 &&& 99) = 2 := by decide +kernel
#print axioms commonRows
abbrev Input := Bool × Bool
def erase (_ : Input) := [31,9,7]
def target (x : Input) := if x.1 then (if x.2 then 32 else 16) else 8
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
  have a := ne (false,false) (true,false) (by decide +kernel)
  have b := ne (true,false) (true,true) (by decide +kernel)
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
-- The two matching obstruction spaces in the ten-bit encoding.
def spanRows (m : Nat) : List Nat :=
  (List.range 10).foldl (fun S i =>
    if m &&& (1 <<< i) == 0 then S else S ++ S.map fun x => x ^^^ (adj i &&& m)) [0]
theorem lockedSpaces :
    (spanRows 387).all (fun x => (x &&& 384 == 0 || x &&& 384 == 384)) = true ∧
    (spanRows 99).all (fun x => (x &&& 96 == 0 || x &&& 96 == 96)) = true ∧
    (spanRows 387).eraseDups.length = 4 ∧ (spanRows 99).eraseDups.length = 4 := by
  decide +kernel
#print axioms lockedSpaces
-- The exact diagnostic, sorted by mask indices 01,02,23,24 and then W.
def rowSpace (L : List Nat) :=
  (L.foldl (fun S i => S ++ S.map (fun x => x ^^^ i)) [0]).eraseDups
theorem costJump :
    (rowSpace [12,0,1,1,0]).length = 4 ∧
    (rowSpace [12,16,17,1,6]).length = 16 ∧
    (rowSpace [28,0,17,1,5]).length = 16 := by decide +kernel
#print axioms costJump
theorem fifthPair : cm 128 640 = true ∧ cm 128 297 = true ∧ cm 640 297 = false ∧
    cm 64 128 = false ∧ cm 64 640 = false ∧ cm 512 297 = false := by decide +kernel
#print axioms fifthPair
-- Concrete cases
theorem case0row0 : check [(0, 1), (0, 4), (0, 0), (0, 16), (0, 21), (0, 0)] 0 = true := by decide +kernel
#print axioms case0row0
theorem case0row1 : check [(0, 1), (0, 32), (0, 8), (0, 41), (0, 0)] 0 = true := by decide +kernel
#print axioms case0row1
theorem case0row2 : check [(0, 4), (0, 0), (0, 32), (0, 2), (0, 0), (0, 38), (0, 0)] 0 = true := by decide +kernel
#print axioms case0row2
theorem case0row3 : check [(0, 16), (0, 8), (0, 2), (0, 0), (0, 26)] 0 = true := by decide +kernel
#print axioms case0row3
theorem case0row4 : check [(0, 21), (0, 41), (0, 38), (0, 0), (0, 26)] 1 = true := by decide +kernel
#print axioms case0row4
theorem case0row5 : check [(0, 8), (0, 41), (0, 0), (0, 0), (0, 26), (0, 0), (2, 59)] 0 = true := by decide +kernel
#print axioms case0row5
theorem case0row6 : check [(0, 8), (0, 41), (0, 32), (0, 1)] 0 = true := by decide +kernel
#print axioms case0row6
theorem case0row7 : check [(0, 4), (0, 2), (0, 38), (0, 0), (0, 32), (0, 0)] 0 = true := by decide +kernel
#print axioms case0row7
theorem case1row0 : check [(0, 1), (0, 4), (0, 0), (0, 16), (0, 21), (0, 0)] 0 = true := by decide +kernel
#print axioms case1row0
theorem case1row1 : check [(0, 1), (0, 32), (0, 8), (0, 41), (0, 0)] 0 = true := by decide +kernel
#print axioms case1row1
theorem case1row2 : check [(0, 4), (0, 0), (0, 32), (0, 2), (0, 0), (0, 38), (0, 0)] 0 = true := by decide +kernel
#print axioms case1row2
theorem case1row3 : check [(0, 16), (0, 8), (0, 2), (0, 0), (0, 26)] 0 = true := by decide +kernel
#print axioms case1row3
theorem case1row4 : check [(0, 21), (0, 41), (0, 38), (0, 0), (0, 26)] 1 = true := by decide +kernel
#print axioms case1row4
theorem case1row5 : check [(0, 8), (0, 41), (0, 0), (0, 26), (0, 0), (2, 59)] 0 = true := by decide +kernel
#print axioms case1row5
theorem case1row6 : check [(0, 8), (0, 41), (0, 0), (0, 32), (0, 1)] 0 = true := by decide +kernel
#print axioms case1row6
theorem case1row7 : check [(0, 4), (0, 2), (0, 38), (0, 0), (0, 32), (0, 0)] 0 = true := by decide +kernel
#print axioms case1row7
theorem case2row0 : check [(0, 65), (0, 64), (0, 4), (0, 0), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms case2row0
theorem case2row1 : check [(0, 65), (0, 64), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms case2row1
theorem case2row2 : check [(0, 4), (0, 0), (0, 32), (0, 130), (0, 128), (0, 166), (0, 128)] 0 = true := by decide +kernel
#print axioms case2row2
theorem case2row3 : check [(0, 16), (0, 8), (0, 130), (0, 128), (0, 26)] 0 = true := by decide +kernel
#print axioms case2row3
theorem case2row4 : check [(0, 21), (0, 41), (0, 166), (0, 128), (0, 26)] 1 = true := by decide +kernel
#print axioms case2row4
theorem case2row5 : check [(0, 8), (0, 41), (0, 128), (0, 128), (0, 26), (0, 0), (2, 59)] 0 = true := by decide +kernel
#print axioms case2row5
theorem case2row6 : check [(0, 8), (0, 41), (0, 26), (0, 97), (0, 90)] 0 = true := by decide +kernel
#print axioms case2row6
theorem case2row7 : check [(0, 65), (0, 4), (0, 130), (0, 166), (0, 0), (0, 97)] 0 = true := by decide +kernel
#print axioms case2row7
theorem case3row0 : check [(0, 65), (0, 64), (0, 516), (0, 512), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms case3row0
theorem case3row1 : check [(0, 65), (0, 64), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms case3row1
theorem case3row2 : check [(0, 516), (0, 512), (0, 32), (0, 642), (0, 640), (0, 166), (0, 128)] 0 = true := by decide +kernel
#print axioms case3row2
theorem case3row3 : check [(0, 16), (0, 8), (0, 642), (0, 640), (0, 26)] 0 = true := by decide +kernel
#print axioms case3row3
theorem case3row4 : check [(0, 21), (0, 41), (0, 166), (0, 128), (0, 26)] 1 = true := by decide +kernel
#print axioms case3row4
theorem case3row5 : check [(0, 8), (0, 41), (0, 128), (0, 26), (0, 297), (0, 402)] 0 = true := by decide +kernel
#print axioms case3row5
theorem case3row6 : check [(0, 8), (0, 41), (0, 640), (0, 26), (0, 328), (2, 1011)] 0 = true := by decide +kernel
#print axioms case3row6
theorem case3row7 : check [(0, 65), (0, 516), (0, 642), (0, 166), (0, 297), (0, 328)] 0 = true := by decide +kernel
#print axioms case3row7
end SharedStudy
