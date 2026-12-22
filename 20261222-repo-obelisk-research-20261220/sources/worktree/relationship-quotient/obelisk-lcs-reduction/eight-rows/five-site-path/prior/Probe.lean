import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Commute.Basic
import Obelisk
import Obelisk.Readings.BinarySign
namespace Four
section
variable {G : Type} [Group G]
-- D_i D_j = D_j D_i with the two totals moved to the front
theorem forced (c d u v z : G) (h : u*d=z*(v*c)) (cc : c*c=1)
    (dd : d*d=1) (cd : Commute c d) : u*c=z*(v*d) := by
  calc
    u*c = u*d*d*c := by rw [mul_assoc u, dd, mul_one]
    _ = z*(v*c)*d*c := by rw [h]
    _ = z*(v*d) := by rw [mul_assoc z, mul_assoc v, cd.eq, mul_assoc z,
                            mul_assoc v, mul_assoc d, cc, mul_one]
-- Flipping just one member of a fixed product
theorem isolate (q b : G) (h : q*b=q⁻¹*b) : q*q=1 := by
  have e := mul_right_cancel h
  calc
    q*q = q⁻¹*q := congrArg (fun t => t*q) e
    _ = 1 := inv_mul_cancel _
theorem own (c u : G) (cc : c*c=1) (uu : u*u=1) (h : u*c*(u*c)=1) :
    Commute (u*c) c := by
  have a : c*(u*c)=u := by
    have b := congrArg (fun t => u*t) h
    simpa only [← mul_assoc,uu,one_mul,mul_one] using b
  show u*c*c=c*(u*c)
  rw [mul_assoc,cc,mul_one,a]
-- Product relation visible in a simultaneous conjugation character
theorem relation (x y w z s t : G) (h : x*y=z) (hw : Commute w z)
    (a : w*x=s*(x*w)) (b : w*y=t*(y*w)) (tx : Commute t x) :
    s*t=1 := by
  have eq : s*t*(z*w)=1*(z*w) := by
    rw [one_mul]
    conv => rhs; rw [← hw.eq, ← h, ← mul_assoc w, a, mul_assoc s, mul_assoc x,
                       b, ← mul_assoc x, ← tx.eq]
    rw [← h]
    simp only [mul_assoc]
  exact mul_right_cancel eq
end
#print axioms forced
#print axioms isolate
#print axioms own
#print axioms relation
def pairs (x : Fin 4 → Bool) :=
  (x 0 ^^ x 1,x 0 ^^ x 2,x 0 ^^ x 3,x 1 ^^ x 2,x 1 ^^ x 3,x 2 ^^ x 3)
def rec4 (x : Fin 4 → Bool) := (pairs x,x 0)
theorem collision : ¬ ∃ f : {y // ∃ x, pairs x=y} → (Fin 4 → Bool),
    ∀ x, f ⟨pairs x,x,rfl⟩ = x := by
  intro h
  have t := (Obelisk.recovery_iff_constant_on_fibres pairs id).mp h
    (fun _ => false) (fun _ => true) rfl
  exact Bool.false_ne_true (congrFun t 0)
theorem undo (a b c d : Bool) (h : a=c) (k : (a ^^ b)=(c ^^ d)) : b=d := by
  cases a <;> cases b <;> cases c <;> cases d <;> revert h k <;> decide +kernel
theorem repair : ∃ f : {y // ∃ x, rec4 x=y} → (Fin 4 → Bool),
    ∀ x, f ⟨rec4 x,x,rfl⟩ = x := by
  apply (Obelisk.recovery_iff_constant_on_fibres rec4 id).mpr
  intro x y h
  have e : x 0=y 0 := congrArg Prod.snd h
  have k : pairs x=pairs y := congrArg Prod.fst h
  funext i
  change x i=y i
  match i with
  | 0 => exact e
  | 1 => exact undo _ _ _ _ e (congrArg Prod.fst k)
  | 2 => exact undo _ _ _ _ e (congrArg (fun t => t.2.1) k)
  | 3 => exact undo _ _ _ _ e (congrArg (fun t => t.2.2.1) k)
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms collision
#print axioms undo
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
def shape (_ : Bool) := [2,0,2,2]
def minimum (b : Bool) := if b then 32 else 16
theorem lostSign : ¬ ∃ f : {y // ∃ x, shape x=y} → Nat,
    ∀ x, f ⟨shape x,x,rfl⟩ = minimum x := by
  intro h
  have t := (Obelisk.recovery_iff_constant_on_fibres shape minimum).mp h false true rfl
  exact (by decide +kernel : minimum false ≠ minimum true) t
theorem restoreSign : ∃ f : {y // ∃ x, (shape x,x)=y} → Nat,
    ∀ x, f ⟨(shape x,x),x,rfl⟩ = minimum x := by
  apply (Obelisk.recovery_iff_constant_on_fibres (fun x => (shape x,x)) minimum).mpr
  exact fun _ _ h => congrArg minimum (congrArg Prod.snd h)
#print axioms lostSign
#print axioms restoreSign
-- Evaluation on equal rows and on the three nonzero rows of the binary plane
theorem equalRows (x y : Bool) : (∃ u : Bool, (u,u)=(x,y)) ↔ x=y := by
  cases x <;> cases y <;> decide +kernel
theorem plane (x y z : Bool) :
    (∃ u v : Bool, (u,v,u ^^ v)=(x,y,z)) ↔ (x ^^ y)=z := by
  cases x <;> cases y <;> cases z <;> decide +kernel
theorem extra (x y z : Bool) :
    ∃ u v s : Bool, (u,v,(u ^^ v) ^^ s)=(x,y,z) := by
  cases x <;> cases y <;> cases z <;> decide +kernel
#print axioms equalRows
#print axioms plane
#print axioms extra
-- Restrictions of each of three distinct matchings to two holes
def possible (m : Nat) := [m,15-m]
def restricted (u : Nat) : List (List Nat) :=
  [3,5,6].map fun m => (possible m).map fun v => v &&& u
theorem geometry :
    restricted 1 = [[1,0],[1,0],[0,1]] ∧
    restricted 3 = [[3,0],[1,2],[2,1]] ∧
    restricted 7 = [[3,4],[5,2],[6,1]] ∧
    restricted 15 = [[3,12],[5,10],[6,9]] := by decide +kernel
#print axioms geometry
section
variable {R : Type} [Ring R]
-- The even sum on a saturated block is scalar, hence zero or a unit.
theorem evenSum (g h : R) (gg : g*g=1) (hh : h*h=1)
    (hg : Commute (g+h) g) (scalar : g+h=0 ∨ ∃ v : R, v*(g+h)=1) :
    h = -g ∨ h = g := by
  rcases scalar with e | u
  · exact Or.inl (eq_neg_of_add_eq_zero_right e)
  right
  have t : h*g=g*h := by
    have eq := hg.eq
    rw [add_mul,mul_add] at eq
    exact add_left_cancel eq
  obtain ⟨v,hv⟩ := u
  suffices e : (g+h)*h=(g+h)*g by
    have d := congrArg (fun a => v*a) e
    simpa only [← mul_assoc,hv,one_mul] using d
  rw [add_mul,add_mul,hh,gg,t,add_comm]
end
#print axioms evenSum
section
variable {G : Type} [Group G]
-- The double and triple product tests without diagonalizing the exterior.
theorem triples (x y z w a b c : G)
    (hx : w*x=a*(x*w)) (hy : w*y=b*(y*w)) (hz : w*z=c*(z*w))
    (bx : Commute b x) (cx : Commute c x) (cy : Commute c y)
    (h : Commute w (x*y*z)) : a*b*c=1 := by
  have hxy : w*(x*y)=a*b*(x*y*w) := by
    rw [← mul_assoc w,hx,mul_assoc a,mul_assoc x,hy,← mul_assoc x,← bx.eq]
    simp only [mul_assoc]
  exact relation (x*y) z w (x*y*z) (a*b) c rfl h hxy hz (cx.mul_right cy)
end
#print axioms triples
-- Saturation arithmetic for arbitrary solution dimension.
theorem divideOrDouble (d n : Nat) (hd : 0 < d) (h : n ∣ d) :
    d=n ∨ 2*n ≤ d := by
  obtain ⟨k,rfl⟩ := h
  cases k with
  | zero => simp at hd
  | succ k =>
    cases k with
    | zero => left; simp
    | succ k =>
      right
      rw [Nat.mul_comm 2]
      exact Nat.mul_le_mul_left n (by omega)
#print axioms divideOrDouble
-- Concrete cases
theorem case0row0 : check [(0, 1), (0, 4), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms case0row0
theorem case0row1 : check [(0, 1), (0, 32), (0, 8), (0, 41)] 0 = true := by decide +kernel
#print axioms case0row1
theorem case0row2 : check [(0, 4), (0, 32), (0, 38), (0, 2)] 0 = true := by decide +kernel
#print axioms case0row2
theorem case0row3 : check [(0, 16), (0, 26), (0, 8), (0, 2)] 0 = true := by decide +kernel
#print axioms case0row3
theorem case0row4 : check [(0, 21), (0, 26), (0, 38), (0, 41)] 1 = true := by decide +kernel
#print axioms case0row4
theorem case0row5 : check [(0, 32), (0, 8), (0, 41), (0, 0), (0, 1)] 0 = true := by decide +kernel
#print axioms case0row5
theorem case0row6 : check [(0, 26), (0, 38), (0, 2), (0, 0), (2, 62)] 0 = true := by decide +kernel
#print axioms case0row6
theorem case0row7 : check [(0, 0), (0, 0)] 0 = true := by decide +kernel
#print axioms case0row7
theorem case1row0 : check [(0, 1), (0, 132), (0, 128), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms case1row0
theorem case1row1 : check [(0, 1), (0, 32), (0, 0), (0, 72), (0, 64), (0, 105), (0, 64)] 0 = true := by decide +kernel
#print axioms case1row1
theorem case1row2 : check [(0, 132), (0, 128), (0, 32), (0, 0), (0, 38), (0, 2)] 0 = true := by decide +kernel
#print axioms case1row2
theorem case1row3 : check [(0, 16), (0, 26), (0, 72), (0, 64), (0, 2)] 0 = true := by decide +kernel
#print axioms case1row3
theorem case1row4 : check [(0, 21), (0, 26), (0, 38), (0, 105), (0, 64)] 1 = true := by decide +kernel
#print axioms case1row4
theorem case1row5 : check [(0, 26), (0, 0), (0, 38), (0, 64), (0, 2), (0, 64), (0, 0), (2, 62)] 0 = true := by decide +kernel
#print axioms case1row5
theorem case1row6 : check [(0, 26), (0, 0), (0, 133), (0, 159)] 0 = true := by decide +kernel
#print axioms case1row6
theorem case1row7 : check [(0, 132), (0, 32), (0, 72), (0, 105), (0, 0), (0, 133)] 0 = true := by decide +kernel
#print axioms case1row7
theorem case2row0 : check [(0, 1), (0, 644), (0, 640), (0, 16), (0, 21)] 0 = true := by decide +kernel
#print axioms case2row0
theorem case2row1 : check [(0, 1), (0, 32), (0, 0), (0, 584), (0, 576), (0, 105), (0, 64)] 0 = true := by decide +kernel
#print axioms case2row1
theorem case2row2 : check [(0, 644), (0, 640), (0, 32), (0, 0), (0, 38), (0, 2)] 0 = true := by decide +kernel
#print axioms case2row2
theorem case2row3 : check [(0, 16), (0, 26), (0, 584), (0, 576), (0, 2)] 0 = true := by decide +kernel
#print axioms case2row3
theorem case2row4 : check [(0, 21), (0, 26), (0, 38), (0, 105), (0, 64)] 1 = true := by decide +kernel
#print axioms case2row4
theorem case2row5 : check [(0, 26), (0, 0), (0, 2), (0, 64), (1, 302), (3, 374)] 0 = true := by decide +kernel
#print axioms case2row5
theorem case2row6 : check [(0, 26), (0, 0), (0, 38), (0, 576), (1, 427), (1, 983)] 0 = true := by decide +kernel
#print axioms case2row6
theorem case2row7 : check [(0, 644), (0, 32), (0, 584), (0, 105), (1, 302), (1, 427)] 0 = true := by decide +kernel
#print axioms case2row7
theorem case3row0 : check [(0, 1), (0, 516), (0, 512), (0, 2192), (0, 2176), (0, 21)] 0 = true := by decide +kernel
#print axioms case3row0
theorem case3row1 : check [(0, 1), (0, 2144), (0, 2112), (0, 264), (0, 256), (0, 361), (0, 320)] 0 = true := by decide +kernel
#print axioms case3row1
theorem case3row2 : check [(0, 516), (0, 512), (0, 2144), (0, 2112), (0, 38), (0, 2)] 0 = true := by decide +kernel
#print axioms case3row2
theorem case3row3 : check [(0, 2192), (0, 2176), (0, 26), (0, 264), (0, 256), (0, 2)] 0 = true := by decide +kernel
#print axioms case3row3
theorem case3row4 : check [(0, 21), (0, 26), (0, 38), (0, 361), (0, 320)] 1 = true := by decide +kernel
#print axioms case3row4
theorem case3row5 : check [(0, 26), (0, 38), (0, 256), (0, 320), (0, 1075), (0, 1103)] 0 = true := by decide +kernel
#print axioms case3row5
theorem case3row6 : check [(0, 26), (0, 2112), (0, 38), (0, 2), (0, 320), (0, 1702), (2, 3992)] 0 = true := by decide +kernel
#print axioms case3row6
theorem case3row7 : check [(0, 516), (0, 2192), (0, 2144), (0, 264), (0, 361), (0, 1075), (0, 1702)] 0 = true := by decide +kernel
#print axioms case3row7
theorem case4row0 : check [(0, 1), (0, 516), (0, 512), (0, 144), (0, 128), (0, 2709), (0, 2688)] 0 = true := by decide +kernel
#print axioms case4row0
theorem case4row1 : check [(0, 1), (0, 96), (0, 64), (0, 264), (0, 256), (0, 41)] 0 = true := by decide +kernel
#print axioms case4row1
theorem case4row2 : check [(0, 516), (0, 512), (0, 96), (0, 64), (0, 38), (0, 1026), (0, 1024)] 0 = true := by decide +kernel
#print axioms case4row2
theorem case4row3 : check [(0, 144), (0, 128), (0, 26), (0, 264), (0, 256), (0, 1026), (0, 1024)] 0 = true := by decide +kernel
#print axioms case4row3
theorem case4row4 : check [(0, 2709), (0, 2688), (0, 26), (0, 38), (0, 41)] 1 = true := by decide +kernel
#print axioms case4row4
theorem case4row5 : check [(0, 26), (0, 64), (0, 38), (0, 256), (0, 3435), (2, 3095)] 0 = true := by decide +kernel
#print axioms case4row5
theorem case4row6 : check [(0, 26), (0, 64), (0, 38), (0, 256), (0, 41), (0, 1024), (2, 0), (0, 1365)] 0 = true := by decide +kernel
#print axioms case4row6
theorem case4row7 : check [(0, 516), (0, 144), (0, 2709), (0, 96), (0, 264), (0, 1026), (0, 3435), (2, 0)] 0 = true := by decide +kernel
#print axioms case4row7
end Four
