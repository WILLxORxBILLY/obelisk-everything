import Repartner

/-! Conjugate the visible transposition on all four ports by the
required shear on each hidden pair. This is a change of names, not
the physical interchange of left and right ports. -/
namespace Erasure
open Obelisk.Readings.MixedWrites.Persistent
set_option maxHeartbeats 5000000

def rename (a b x : V) := if x = a then b else if x = b then a else x
def shear (h : V) : V := if h = 1 then 3 else if h = 3 then 1 else h
def flipH (a b : V) (v : H) : H := (rename a b v.1,shear v.2)
def both (a b : V) (s : S) : S :=
  (flipH a b s.1,flipH a b s.2.1,flipH a b s.2.2.1,flipH a b s.2.2.2)
variable {a b : V}

theorem mirror (a b : V) (s : S) : both a b (both a b s) = s := by
  have k : ∀ x y i j, flipH x y (flipH x y (i,j)) = (i,j) := by decide
  rcases s with ⟨⟨_,_⟩,⟨_,_⟩,⟨_,_⟩,⟨_,_⟩⟩
  simp only [both,k]

theorem hiddenForced (k : active a b) (f : V → V)
    (h : ∀ x t, f (delta x t) = delta (rename a b x) (rename a b t)) : f = shear := by
  have q : ∀ a b : V, a ≠ 0 → b ≠ 0 → a ≠ b → ∀ x t,
    shear (delta x t) = delta (rename a b x) (rename a b t) := by decide +kernel
  have onto : ∀ v : V, ∃ x t, delta x t = v := by decide +kernel
  funext v
  obtain ⟨x,t,rfl⟩ := onto v
  exact (h x t).trans (q a b k.1 k.2.1 k.2.2 x t).symm

theorem reflected (k : active a b) (s : S) (o : Op) :
    both a b (step s o) = step (both a b s) o := by
  have f : ∀ a b : V, a ≠ 0 → b ≠ 0 → a ≠ b → ∀ x y,
      rename a b (F x y) = F (rename a b x) (rename a b y) := by decide +kernel
  have p : ∀ a b : V, a ≠ 0 → b ≠ 0 → a ≠ b → ∀ x h t,
      flipH a b (push (x,h) t) = push (flipH a b (x,h)) (rename a b t) := by decide +kernel
  have l := f a b k.1 k.2.1 k.2.2
  have m := p a b k.1 k.2.1 k.2.2
  rcases s with ⟨⟨_,_⟩,⟨_,_⟩,⟨_,_⟩,⟨_,_⟩⟩
  cases o <;> simp only [step,both,m,l] <;> rfl

theorem natural (k : active a b) (s : S) (w : List Op) :
    both a b (wordRun s w) = wordRun (both a b s) w := by
  induction w generalizing s with
  | nil => rfl
  | cons o w ih => rw [wordRun,ih,reflected k,wordRun]

def hidden (d : Bool) : State := (0,0,if d then 2 else 0,0)
def point (a b : V) (u : Bool × Bool) (d : Bool) :=
  board a b u.1 u.2 (hidden d)
def change (u : Bool × Bool) := (!u.1,!u.2)
theorem simultaneous (k : active a b) (u : Bool × Bool) (d : Bool) :
    both a b (point a b u d) = point a b (change u) d := by
  have p : ∀ a b : V, a ≠ 0 → b ≠ 0 → a ≠ b → ∀ i j d : Bool,
    both a b (point a b (i,j) d) = point a b (change (i,j)) d := by decide +kernel
  exact p a b k.1 k.2.1 k.2.2 u.1 u.2 d

theorem moved (k : active a b) (u : Bool × Bool) (d : Bool) :
    wordRun (point a b u d) pulse = point a b u (d ^^ parity u) := by
  unfold point parity
  rw [tagged _ _ _ _ _ k]
  have v : ∀ d t : Bool, mark (hidden d) t = hidden (d ^^ t) := by decide
  rw [v]

theorem distinct (k : active a b) {u v : Bool × Bool} {i j : Bool}
    (e : point a b u i = point a b v j) : u = v ∧ i = j := by
  have w : ∀ a b : V, a ≠ 0 → b ≠ 0 → a ≠ b → ∀ p q r s i j : Bool,
      point a b (p,q) i = point a b (r,s) j → ((p,q) = (r,s) ∧ i = j) := by decide +kernel
  exact w a b k.1 k.2.1 k.2.2 u.1 u.2 v.1 v.2 i j e

theorem sameParity (u v : Bool × Bool) :
    parity u = parity v ↔ (u = v ∨ u = change v) := by
  rcases u with ⟨i,j⟩; rcases v with ⟨l,r⟩; revert i j l r; decide
end Erasure
#print axioms Erasure.mirror
#print axioms Erasure.hiddenForced
#print axioms Erasure.reflected
#print axioms Erasure.natural
#print axioms Erasure.simultaneous
#print axioms Erasure.moved
#print axioms Erasure.distinct
#print axioms Erasure.sameParity
