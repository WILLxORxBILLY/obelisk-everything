import Std
namespace Plane
inductive C where | a | b | c deriving DecidableEq, Repr
open C
def t : C → C → C
 | a,a => a | b,b => b | c,c => c
 | a,b | b,a => c
 | b,c | c,b => a
 | a,c | c,a => b

def encode : C → Bool × Bool
 | a => (true,false) | b => (false,true) | c => (true,true)

def f18 (x y : Bool × Bool) :=
 if ((x.1 && y.2) ^^ (x.2 && y.1)) then (x.1 ^^ y.1,x.2 ^^ y.2) else y

theorem actual (x y : C) : encode (t x y) = f18 (encode x) (encode y) := by
  cases x <;> cases y <;> rfl
theorem reverse (u x : C) : t u (t u x) = x := by
  cases u <;> cases x <;> rfl
theorem allPairs (x y : C) : t (t x y) x = y := by
  cases x <;> cases y <;> rfl

def fourth (x y z : C) := t b (t a (t y (t x z)))
theorem relation (x y z : C) : fourth y z (fourth x y z) = t a (t b x) := by
  cases x <;> cases y <;> cases z <;> rfl
theorem affinity (x y z u v w : C) :
    fourth (t u x) (t v y) (t w z) = t (fourth u v w) (fourth x y z) := by
  cases x <;> cases y <;> cases z <;> cases u <;> cases v <;> cases w <;> rfl

-- Rectangle parity for one bit of an independent preparation.
def clear (f : C → C → Bool) := ((f a a ^^ f a b) ^^ (f b a ^^ f b b)) = false
theorem sep (f g : C → Bool) : clear (fun x y => f x ^^ g y) := by
  dsimp only [clear]
  cases f a <;> cases f b <;> cases g a <;> cases g b <;> rfl
inductive Program : (C → C → Bool) → Prop
 | seed (f g : C → Bool) : Program (fun x y => f x ^^ g y)
 | add {f g} : Program f → Program g → Program (fun x y => f x y ^^ g x y)
theorem closed {f} (p : Program f) : clear f := by
  induction p with
  | seed u v => exact sep u v
  | @add f g _ _ hf hg =>
    dsimp only [clear] at *
    generalize f a a = p, f a b = q, f b a = r, f b b = s at *
    generalize g a a = i, g a b = j, g b a = k, g b b = l at *
    revert hf hg
    decide +revert
theorem separated_failure : ¬Program (fun x y => (encode (t x y)).1) := by
  intro h
  have e := closed h
  exact Bool.noConfusion e

-- In a possible one-dimensional extension all extra rows agree at one case.
-- Hence they cannot be involved in ANY reversible positive triangle.
theorem outside_block {V : Type} (p : V → Bool) (read : V → C) (c0 : C)
    (same : ∀ v, p v = true → read v = c0)
    (x y z : V) (par : p z = (p x ^^ p y))
    (xy : read x ≠ read y) (yz : read y ≠ read z) (xz : read x ≠ read z) :
    p x = false ∧ p y = false ∧ p z = false := by
  cases hx : p x <;> cases hy : p y <;> simp [hx,hy] at par
  · simp [par]
  · exact False.elim (yz ((same y hy).trans (same z par).symm))
  · exact False.elim (xz ((same x hx).trans (same z par).symm))
  · exact False.elim (xy ((same x hx).trans (same y hy).symm))


def order : List (Nat × Nat) := [(3,2), (1,0), (2,0), (8,0), (0,3), (1,0), (9,3), (3,2), (0,2), (1,3), (9,0), (3,0), (9,8), (3,8), (8,3), (3,8), (1,8), (8,1), (1,8), (4,5), (5,4), (4,5), (5,6), (6,5), (5,6), (6,4), (4,6), (6,4), (5,9), (9,5), (5,9), (4,9), (9,4), (4,9), (9,6), (6,9), (9,6), (3,5), (5,3), (3,5), (1,5), (5,1), (1,5), (0,5), (5,0), (0,5), (5,2), (2,5), (5,2), (4,3), (3,4), (4,3), (3,7), (7,3), (3,7), (1,4), (4,1), (1,4), (7,1), (1,7), (7,1), (0,4), (4,0), (0,4), (0,7), (7,0), (0,7), (6,1), (1,6), (6,1), (6,0), (0,6), (6,0), (2,4), (4,2), (2,4), (2,7), (7,2), (2,7), (2,6), (6,2), (2,6), (1,9), (9,1), (1,9), (9,0), (0,9), (9,0), (9,2), (2,9), (9,2), (8,7), (7,8), (8,7), (8,6), (6,8), (8,6), (8,9), (9,8), (8,9)]
def bank : Array (Array C) := #[
 #[a,b,c,a,a,b,b,c,b,c],
 #[a,b,c,b,a,b,c,a,a,b],
 #[a,b,b,c,a,b,c,b,c,a],
 #[a,b,c,a,b,c,a,b,b,c],
 #[a,b,c,b,b,c,a,c,a,b],
 #[a,b,b,c,b,c,c,a,c,a],
 #[a,b,c,a,c,a,b,a,b,c],
 #[a,b,c,b,c,a,a,b,a,b],
 #[a,b,b,c,c,a,b,c,c,a],
 #[b,c,c,a,a,b,c,a,a,b],
 #[b,c,a,b,a,b,c,b,c,a],
 #[b,c,a,c,a,b,b,c,b,c],
 #[b,c,c,a,b,c,a,c,a,b],
 #[b,c,a,b,b,c,c,a,c,a],
 #[b,c,a,c,b,c,a,b,b,c],
 #[b,c,c,a,c,a,a,b,a,b],
 #[b,c,a,b,c,a,b,c,c,a],
 #[b,c,a,c,c,a,b,a,b,c],
 #[c,a,b,a,a,b,c,b,c,a],
 #[c,a,a,b,a,b,b,c,b,c],
 #[c,a,b,c,a,b,c,a,a,b],
 #[c,a,b,a,b,c,c,a,c,a],
 #[c,a,a,b,b,c,a,b,b,c],
 #[c,a,b,c,b,c,a,c,a,b],
 #[c,a,b,a,c,a,b,c,c,a],
 #[c,a,a,b,c,a,b,a,b,c],
 #[c,a,b,c,c,a,a,b,a,b]]
def phase : List (Nat × Nat) := [(0,2), (1,3), (2,7), (3,10), (4,14), (5,15), (6,18), (7,22), (8,26), (9,0), (10,4), (11,8), (12,11), (13,12), (14,16), (15,19), (16,23), (17,24), (18,1), (19,5), (20,6), (21,9), (22,13), (23,17), (24,20), (25,21), (26,25)]
def original : List (Array C) := [#[a,a,b,a,b,b,c,b,c,c,a,c], #[a,b,a,b,b,c,b,c,c,a,c,a], #[b,a,b,b,c,b,c,c,a,c,a,a], #[a,b,b,c,b,c,c,a,c,a,a,b], #[b,b,c,b,c,c,a,c,a,a,b,a], #[b,c,b,c,c,a,c,a,a,b,a,b], #[c,b,c,c,a,c,a,a,b,a,b,b], #[b,c,c,a,c,a,a,b,a,b,b,c], #[c,c,a,c,a,a,b,a,b,b,c,b], #[c,a,c,a,a,b,a,b,b,c,b,c], #[a,c,a,a,b,a,b,b,c,b,c,c], #[c,a,a,b,a,b,b,c,b,c,c,a]]
def hull : List (Array C) := [#[a,a,a,c,b,b,b,a,c,c,c,b], #[a,a,b,a,b,b,c,b,c,c,a,c], #[a,a,c,b,b,b,a,c,c,c,b,a], #[a,b,a,b,b,c,b,c,c,a,c,a], #[a,b,b,c,b,c,c,a,c,a,a,b], #[a,b,c,a,b,c,a,b,c,a,b,c], #[a,c,a,a,b,a,b,b,c,b,c,c], #[a,c,b,b,b,a,c,c,c,b,a,a], #[a,c,c,c,b,a,a,a,c,b,b,b], #[b,a,a,a,c,b,b,b,a,c,c,c], #[b,a,b,b,c,b,c,c,a,c,a,a], #[b,a,c,c,c,b,a,a,a,c,b,b], #[b,b,a,c,c,c,b,a,a,a,c,b], #[b,b,b,a,c,c,c,b,a,a,a,c], #[b,b,c,b,c,c,a,c,a,a,b,a], #[b,c,a,b,c,a,b,c,a,b,c,a], #[b,c,b,c,c,a,c,a,a,b,a,b], #[b,c,c,a,c,a,a,b,a,b,b,c], #[c,a,a,b,a,b,b,c,b,c,c,a], #[c,a,b,c,a,b,c,a,b,c,a,b], #[c,a,c,a,a,b,a,b,b,c,b,c], #[c,b,a,a,a,c,b,b,b,a,c,c], #[c,b,b,b,a,c,c,c,b,a,a,a], #[c,b,c,c,a,c,a,a,b,a,b,b], #[c,c,a,c,a,a,b,a,b,b,c,b], #[c,c,b,a,a,a,c,b,b,b,a,c], #[c,c,c,b,a,a,a,c,b,b,b,a]]
def seeds : List (Nat × Nat) := [(1,10), (0,0), (2,11), (1,1), (3,3), (0,10), (2,6), (0,3), (0,1), (0,9), (2,2), (0,11), (2,7), (1,6), (0,8), (0,6), (1,9), (3,11), (3,7), (0,2), (1,5), (0,7), (0,5), (2,10), (0,4), (2,3), (1,2)]


def join (x y : Array C) := (List.zipWith t x.toList y.toList).toArray
def step (u : Array C × Bool) (ij : Nat × Nat) :=
 let x := u.1[ij.1]?.getD a
 let y := u.1[ij.2]?.getD a
 (u.1.setIfInBounds ij.2 (t x y),
  u.2 && decide (ij.1 < u.1.size ∧ ij.2 < u.1.size ∧ x ≠ y))
def check (ij : Nat × Nat) :=
 let (i,j) := ij
 let x := bank[i]?.getD #[]
 let y := bank[j]?.getD #[]
 let w := hull[i]?.getD #[]
 let v := hull[j]?.getD #[]
 order.foldl step (x,true) == (y,true) &&
   (w.extract 1 12 ++ w.extract 0 1 == v) && (x[0]? == w[0]?) && x.size == 10
set_option maxRecDepth 9000
set_option maxHeartbeats 6000000
theorem advance : phase.all check = true ∧ phase.map Prod.fst = List.range 27 := by decide
def from2 (ij : Nat × Nat) :=
  join (original[ij.1]?.getD #[]) (original[ij.2]?.getD #[])
def num : C → Nat | a => 0 | b => 1 | c => 2
def position (x : Array C) :=
  num (x[0]?.getD a) * 9 + num (x[1]?.getD a) * 3 + num (x[2]?.getD a)
def belongs (x : Array C) := hull[position x]? == some x
theorem full : hull.map position = List.range 27 ∧
   seeds.map from2 = hull ∧
   (hull.all fun x => hull.all fun y => belongs (join x y)) = true := by decide
abbrev G := Bool × Bool
def add (x y : G) : G := (x.1 ^^ y.1,x.2 ^^ y.2)
def load (u : Array C) :=
 let x := encode (u[0]?.getD a)
 let y := encode (u[1]?.getD a)
 let z := encode (u[2]?.getD a)
 let h := f18 (encode a) (f18 (encode b) x)
 let j := f18 (encode a) (f18 (encode b) y)
 let r := f18 (add x h) z
 let s := f18 h z
 let w := f18 (add y j) s
 [x,h,add h (f18 h (add z r)),z,y,j,add j (f18 j (add w s)),w,r,s]
theorem loader : hull.map load = bank.toList.map (fun v => v.toList.map encode) := by decide
#print axioms loader
#print axioms actual
#print axioms relation
#print axioms affinity
#print axioms closed
#print axioms separated_failure
#print axioms outside_block
#print axioms advance
#print axioms full

-- Eliminate the putative two ordinary messages by the balanced collision count.
-- For n=26 nonzero frequencies, three times the forced collision count exceeds 650.
theorem collision (u v : Nat) (h : u + v = 26) :
     650 < 3 * (u * (u-1) + v * (v-1)) := by
  have a : u < 27 := by omega
  have b : v < 27 := by omega
  have t : ∀ x y : Fin 27, x.val + y.val = 26 →
      650 < 3 * (x.val * (x.val-1) + y.val * (y.val-1)) := by decide
  exact t ⟨u,a⟩ ⟨v,b⟩ h
-- Integer cross products for the two different contracts.
theorem strict : 1 * 41 < 14 * 3 ∧ 14 * 81 < 28 * 41 := by decide
#print axioms collision
#print axioms strict
end Plane
