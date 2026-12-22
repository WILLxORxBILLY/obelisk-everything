import Terms
set_option autoImplicit false
namespace Occurrence
open Recursive
variable {A : Type}

theorem add (f g : A → Bool) (s : Term A) :
    read (fun x => xor (f x) (g x)) s = xor (read f s) (read g s) := by
  induction s with
  | atom a => rfl
  | diff p q ip iq =>
    simp only [Recursive.read, ip, iq]
    cases read f p <;> cases read g p <;> cases read f q <;> cases read g q <;> decide

def sumD (D E : A → A → Bool) := fun x y => xor (D x y) (E x y)

theorem linear (D E : A → A → Bool) (s t : Term A) :
    pair (sumD D E) s t = xor (pair D s t) (pair E s t) := by
  unfold pair
  have h : (fun x => read (sumD D E x) t) =
      fun x => xor (read (D x) t) (read (E x) t) := funext fun x => add (D x) (E x) t
  rw [h]
  exact add (fun x => read (D x) t) (fun x => read (E x) t) s

theorem mask (b : Bool) (f : A → Bool) (s : Term A) :
    read (fun x => b && f x) s = (b && read f s) := by
  induction s with
  | atom => rfl
  | diff p q ip iq =>
    simp only [Recursive.read, ip, iq]
    cases b <;> cases read f p <;> cases read f q <;> decide

variable [DecidableEq A]
def pulse (a x : A) : Bool := decide (a = x)
def cell (a b x y : A) := pulse a x && pulse b y
def edge (a b : A) := sumD (cell a b) (cell b a)
def color (s t : Term A) (a : A) := (read (pulse a) s, read (pulse a) t)
def linked (u v : Bool × Bool) : Bool :=
  u != (false,false) && v != (false,false) && u != v

theorem unitPair (a b : A) (s t : Term A) :
    pair (cell a b) s t = (read (pulse a) s && read (pulse b) t) := by
  unfold pair
  have h : (fun x => read (cell a b x) t) = fun x => read (pulse b) t && pulse a x := by
    funext x
    exact (mask (pulse a x) (pulse b) t).trans (Bool.and_comm _ _)
  rw [h, mask, Bool.and_comm]

theorem undirected (a b x y : A) :
    edge a b x y = true ↔ (a = x ∧ b = y ∨ b = x ∧ a = y) ∧ a ≠ b := by
  simp only [edge, sumD, cell, pulse, xor_iff]
  by_cases h : a = b
  · subst b; simp
  · by_cases ax : a = x <;> by_cases bx : b = x <;>
      simp [ax,bx,h] <;> grind

theorem allowed {D : A → A → Bool} (h : Sym D) (z : Diag D) (a b : A) :
    Sym (sumD D (edge a b)) ∧ Diag (sumD D (edge a b)) := by
  constructor
  · intro x y
    have k : edge a b x y = edge a b y x := by
      apply Bool.eq_iff_iff.mpr
      rw [undirected, undirected]
      grind
    unfold sumD
    rw [k, h x y]
  · intro x
    have k : edge a b x x = false := by
      apply Bool.eq_false_iff.mpr
      intro hh; rw [undirected] at hh
      grind
    simp [sumD,k,z x]

theorem threeColors (D : A → A → Bool) (s t : Term A) (a b : A) :
    pair (sumD D (edge a b)) s t =
      xor (pair D s t) (linked (color s t a) (color s t b)) := by
  rw [linear, edge, linear, unitPair, unitPair]
  congr 1
  unfold color linked
  cases read (pulse a) s <;> cases read (pulse a) t <;>
    cases read (pulse b) s <;> cases read (pulse b) t <;> decide

#print axioms threeColors
#print axioms allowed
end Occurrence
