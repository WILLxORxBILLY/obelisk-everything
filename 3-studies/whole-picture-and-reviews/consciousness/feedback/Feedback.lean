import Recognition
set_option autoImplicit false
noncomputable section
namespace Feedback
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V}

def answers (B : LinearMap.BilinForm F V) (r m : V) : List V → List F
  | [] => []
  | q::qs => B r q :: answers B (turn B q r) (m + B r q • q) qs

theorem unused (r m n : V) (qs : List V) :
    answers B r m qs = answers B r n qs := by
  induction qs generalizing r m n with
  | nil => rfl
  | cons q qs ih =>
    rw [answers,answers,ih (turn B q r) (m + B r q • q) (n + B r q • q)]

theorem firstTest (s r : V) (qs : List V) :
    answers B s 0 qs = answers B r 0 qs ↔ ∀ q ∈ qs, B (s+r) q = 0 := by
  have aux : ∀ u v : F, u+v=0 ↔ u=v := by decide +kernel
  induction qs generalizing s r with
  | nil => simp [answers]
  | cons q qs ih =>
    rw [answers,answers,unused (turn B q s) _ 0,unused (turn B q r) _ 0,
      List.cons.injEq]
    simp only [ih, List.forall_mem_cons]
    by_cases h : B s q = B r q
    · have e : turn B q s + turn B q r = s+r := by
        unfold turn
        rw [h,add_add_add_comm,double,add_zero]
      rw [e]
      simp [aux,h]
    · simp [aux,h]

theorem invariant (r m q : V) (bit : F) :
    (r + bit • q) + (m + bit • q) = r+m := by
  rw [add_add_add_comm,double,add_zero]

def additive (g : F → F → F) := ∀ a b c d, g (a+c) (b+d) = g a b + g c d

theorem rigidity (g : F → F → F) (empty : ∀ i, g i 0 = i) (lin : additive g) :
    (∀ i j, g i j = i) ∨ (∀ i j, g i j = i+j) := by
  have sum : ∀ i j, g i j = i + g 0 j := by
    intro i j
    simpa only [add_zero,zero_add,empty] using lin i 0 0 j
  rcases binary (g 0 1) with h|h
  · left
    intro i j
    rcases binary j with u|u
    · rw [u,empty]
    · rw [u,sum i 1,h,add_zero]
  · right
    intro i j
    rcases binary j with u|u
    · rw [u,empty,add_zero]
    · rw [u,sum i 1,h]

theorem origin (B : LinearMap.BilinForm F V) (s r q : V) :
    B r q + B (s+r) q = B s q := by
  rw [map_add,LinearMap.add_apply,add_comm (B s q),←add_assoc,double,zero_add]

#print axioms unused
#print axioms firstTest
#print axioms invariant
#print axioms rigidity
#print axioms origin
end Feedback
