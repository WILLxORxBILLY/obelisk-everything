import Std
namespace Continuity
-- Characteristic two, for arbitrary profile groups. A hit remains a hit.
structure Plane (V : Type) where
  add : V → V → V
  commute : ∀ a b, add a b = add b a
  cancel : ∀ a b, add (add a b) a = b
  hot : V → V → Prop
  next : ∀ a b, hot a b → hot (add a b) a

variable {V : Type} (P : Plane V)

def cross (x : V × V) := (P.add x.1 x.2, x.1)
def writeTwice (x : V × V) :=
  let first := P.add x.1 x.2
  (first, P.add first x.2)

theorem live {a b : V} (h : P.hot a b) :
    P.hot (P.add a b) a ∧ P.hot b (P.add a b) := by
  have h1 := P.next a b h
  have h2 := P.next _ _ h1
  rw [P.cancel] at h2
  exact ⟨h1,h2⟩

theorem fixed (v : V × V) : writeTwice P v = cross P v := by
  rcases v with ⟨a,b⟩
  simp only [writeTwice, cross, Prod.mk.injEq, true_and]
  rw [P.commute a b,P.cancel]

theorem cube (x : V × V) : cross P (cross P (cross P x)) = x := by
  rcases x with ⟨a,b⟩
  simp only [cross,P.cancel]
  rw [P.commute b (P.add a b),P.commute a b,P.cancel]

def liftStep (x : (V × V) × Bool) := (cross P x.1, !x.2)
theorem route (x : V × V) (b : Bool) :
    liftStep P (liftStep P (liftStep P (x,b))) = (x,!b) := by
  simp only [liftStep,cube,Bool.not_not]

theorem impossible (x : V × V) (decode : V × V → Bool) :
    ¬ (decode x = false ∧
       decode (liftStep P (liftStep P (liftStep P (x,false)))).1 = true) := by
  rw [route]
  simp

-- A nonzero invariant covector on the two changing coordinates is impossible.
theorem no_neighbor (x y : Bool) (e : (x ^^ y, x) = (x,y)) :
    x = false ∧ y = false := by
  revert e; cases x <;> cases y <;> decide

-- {1,2} and {2,3} hot. Off-diagonal upper-triangle output after each move.
theorem adjacent (d : Bool) :
    (true,d ^^ true,d) ≠ (true ^^ d,true,true) := by
  cases d <;> decide

-- Equal disjoint changes imply the cross-block commutes with [[1,1],[1,0]].
theorem disjoint (a b c d : Bool)
    (h : (a ^^ c,b ^^ d,a,b) = (a ^^ b,a,c ^^ d,c)) :
    (a = false ∧ b = false ∧ c = false ∧ d = false) ∨
    ((a && d) ^^ (b && c)) = true := by
  revert h; cases a <;> cases b <;> cases c <;> cases d <;> decide

-- If all same recorded answers are compatible with any continuation, so are their finite products.
def obs {A S : Type} (move : S → A → S) : S → List A → S
  | x, [] => x
  | x, a::w => obs move (move x a) w
theorem future {A S R : Type} (move : S → A → S) (view : S → R)
    (stable : ∀ x y a, view x = view y → view (move x a) = view (move y a))
    (w : List A) (x y : S) (same : view x = view y) :
    view (obs move x w) = view (obs move y w) := by
  induction w generalizing x y with
  | nil => exact same
  | cons a w ih => exact ih _ _ (stable x y a same)

#print axioms live
#print axioms fixed
#print axioms cube
#print axioms route
#print axioms impossible
#print axioms no_neighbor
#print axioms adjacent
#print axioms disjoint
#print axioms future

-- Six distinct orders of the three grades at a hot pair.
-- WriteLeft swaps 1 and 3 of the triple, WriteRight swaps 2 and 3.
namespace Work
inductive Order where
  | abc | acb | bac | bca | cab | cba
open Order
def odd : Order → Nat
  | abc | bca | cab => 0
  | acb | bac | cba => 1

inductive Op where
  | left | right | exchange
def act : Op → Order → Order
  | .left, abc => cba
  | .left, acb => bca
  | .left, bac => cab
  | .left, bca => acb
  | .left, cab => bac
  | .left, cba => abc
  | .right, abc => acb
  | .right, acb => abc
  | .right, bac => bca
  | .right, bca => bac
  | .right, cab => cba
  | .right, cba => cab
  | .exchange, abc => bac
  | .exchange, acb => cab
  | .exchange, bac => abc
  | .exchange, bca => cba
  | .exchange, cab => acb
  | .exchange, cba => bca

def triple {α : Type} (a b c : α) : Order → α × α × α
  | abc => (a,b,c)
  | acb => (a,c,b)
  | bac => (b,a,c)
  | bca => (b,c,a)
  | cab => (c,a,b)
  | cba => (c,b,a)
def permute {α : Type} (t : α × α × α) : Op → α × α × α
  | .left => (t.2.2,t.2.1,t.1)
  | .right => (t.1,t.2.2,t.2.1)
  | .exchange => (t.2.1,t.1,t.2.2)

theorem table {α : Type} (a b c : α) (o : Order) (f : Op) :
    triple a b c (act f o) = permute (triple a b c o) f := by
  cases o <;> cases f <;> rfl

def run (o : Order) : List Op → Order
  | [] => o
  | f::w => run (act f o) w
def writes : List Op → Nat
  | [] => 0
  | .exchange::w => writes w
  | _::w => writes w + 1
def swaps : List Op → Nat
  | [] => 0
  | .exchange::w => swaps w + 1
  | _::w => swaps w

theorem parity (w : List Op) (o : Order) :
    odd (run o w) = (odd o + writes w + swaps w) % 2 := by
  induction w generalizing o with
  | nil => cases o <;> rfl
  | cons f w ih =>
    rw [run, ih]
    have flip : odd (act f o) + odd o = 1 := by cases o <;> cases f <;> rfl
    cases f <;> simp only [writes, swaps] <;> omega

theorem sameParity (w : List Op) (h : run abc w = cab) :
    writes w % 2 = swaps w % 2 := by
  have r := parity w abc
  rw [h] at r
  simp only [odd] at r
  omega
#print axioms table
#print axioms parity
#print axioms sameParity
end Work
end Continuity
