import Fibres
import Triad

/-!
The coordinate operation derived from arbitrary fibres. A right turn is
a transposition together with two translations. Their sum is the order
difference. This proves transport, even for infinite fibres.
-/
namespace Fibres.Products
open Triad (M third cycle)
set_option autoImplicit false
universe u v w
variable {X : Type u} {Y : Type v} {Z : Type w}
variable (p : Fibres.Products X Y Z) (o : X) (b : Y)
local infixl:65 " ⊞ " => p.add o b

def correction (i j : M) : X := if cycle i = j then o else p.d o b
def value (i j : M) (a c : X) := (a ⊞ c) ⊞ p.correction o b i j
def perm (m i : M) := if i = m then i else third i m
def shift (m : M) (s : X) (i : M) := if i = m then o else s ⊞ p.correction o b i m

-- Totalization of the partial table for defining a right turn.
def op (u v : M × X) : M × X :=
  if u.1 = v.1 then u else (third u.1 v.1,p.value o b u.1 v.1 u.2 v.2)

variable {p} (r : p.Round) (e : p.Exchanges)
include r e

theorem six_products (a c : X) :
    p.xy a (p.y o b c) = p.z b (p.value o b .X .Y a c) ∧
    p.yz (p.y o b a) (p.z b c) = p.value o b .Y .Z a c ∧
    p.zx (p.z b a) c = p.y o b (p.value o b .Z .X a c) ∧
    p.yx (p.y o b a) c = p.z b (p.value o b .Y .X a c) ∧
    p.zy (p.z b a) (p.y o b c) = p.value o b .Z .Y a c ∧
    p.xz a (p.z b c) = p.y o b (p.value o b .X .Z a c) := by
  simp only [value,correction,cycle,↓reduceIte,reduceCtorEq,right_zero r,
    forward r o b,yz_formula r o b e,zx_formula r o b e,yx_formula r o b e,
    reverse r o b e,xz_formula r o b e,comm r o b e (p.d o b),and_self]

theorem shuffle (a c s t : X) : (a ⊞ c) ⊞ (s ⊞ t) = (a ⊞ s) ⊞ (c ⊞ t) := by
  rw [← assoc r o b e,exchange r o b e a,assoc r o b e]

theorem reflect (m i j : M) (h : i ≠ j) :
    p.correction o b (perm m i) (perm m j) = p.correction o b i j ⊞ p.d o b := by
  have key : ∀ a l k, l ≠ k → (cycle (perm a l) = perm a k ↔ cycle l ≠ k) := by
    unfold perm; decide
  unfold correction
  simp only [key m i j h]
  by_cases hc : cycle i = j <;> simp [hc,self r o b e,left_zero r]

theorem sum_shifts (m i j : M) (s : X) (h : i ≠ j) :
    p.shift o b m s i ⊞ p.shift o b m s j =
      p.shift o b m s (third i j) ⊞ p.d o b := by
  cases m <;> cases i <;> cases j <;>
    simp [shift,correction,cycle,third,left_zero r,right_zero r,twice r o b e,
      act_twice r o b e,exchange r o b e s (p.d o b) s,self r o b e] at h ⊢

theorem move_value (m i j : M) (s a c : X) (h : i ≠ j) :
    p.value o b (perm m i) (perm m j)
        (a ⊞ p.shift o b m s i) (c ⊞ p.shift o b m s j) =
      p.value o b i j a c ⊞ p.shift o b m s (third i j) := by
  unfold value
  rw [shuffle o b r e a,sum_shifts o b r e m i j s h,reflect o b r e m i j h,
    assoc r o b e,shuffle o b r e _ (p.d o b), self r o b e,right_zero r,
    comm r o b e (p.shift o b m s (third i j)),assoc r o b e]
  simp only [assoc r o b e]

theorem right_action (m i : M) (s a : X) :
    p.op o b (i,a) (m,s) = (perm m i,a ⊞ p.shift o b m s i) := by
  by_cases h : i = m
  · simp [op,perm,shift,h,right_zero r]
  simp [op,perm,shift,h,value,assoc r o b e]

theorem transport (x y c : M × X) (h : x.1 ≠ y.1) :
    p.op o b (p.op o b x y) c = p.op o b (p.op o b x c) (p.op o b y c) := by
  obtain ⟨i,a⟩ := x
  obtain ⟨j,d⟩ := y
  obtain ⟨m,s⟩ := c
  change i ≠ j at h
  have key : ∀ k u v, u ≠ v →
      perm k u ≠ perm k v ∧ perm k (third u v) = third (perm k u) (perm k v) := by
    unfold perm; decide
  obtain ⟨ne,tag⟩ := key m i j h
  rw [right_action o b r e m i,right_action o b r e m j]
  rw [show p.op o b (i,a) (j,d) = (third i j,p.value o b i j a d) by simp [op,h]]
  rw [right_action o b r e]
  simp only [op,ne,↓reduceIte,tag,move_value o b r e m i j s a d h]

theorem square_turn (i m : M) (a s : X) (h : i ≠ m) :
    p.op o b (p.op o b (i,a) (m,s)) (m,s) = (i,a ⊞ p.d o b) := by
  have tag : ∀ k l, perm k (perm k l) = l := by unfold perm; decide
  have ex : ∀ k l, l ≠ k → l ≠ perm k l ∧ third l (perm k l) = k := by
    unfold perm; decide
  obtain ⟨ne,thirdEq⟩ := ex m i h
  have same : p.shift o b m s m = o := by simp [shift]
  rw [right_action o b r e,right_action o b r e,tag,assoc r o b e,
      sum_shifts o b r e m i _ s ne,thirdEq,same,left_zero r]

#print axioms six_products
#print axioms reflect
#print axioms sum_shifts
#print axioms move_value
#print axioms right_action
#print axioms transport
#print axioms square_turn
end Fibres.Products
