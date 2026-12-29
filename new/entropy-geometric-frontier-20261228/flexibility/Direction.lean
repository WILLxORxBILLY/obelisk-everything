import Mathlib.Algebra.Group.Basic

/-!
Direction fields and selectors for binary response graphs.
The additive groups have exponent two. The binary pairing need only
separate points in its second argument. No finiteness hypothesis.
-/
set_option autoImplicit false
namespace Direction

structure Pairing (V W : Type*) [AddCommGroup V] [AddCommGroup W] where
  twoV : ∀ v : V, v+v = 0
  twoW : ∀ w : W, w+w = 0
  B : V → W → Bool
  left : ∀ s t w, B (s+t) w = (B s w ^^ B t w)
  right : ∀ s w u, B s (w+u) = (B s w ^^ B s u)
  sep : ∀ {w u}, (∀ s, B s w = B s u) → w = u

variable {V W : Type*} [AddCommGroup V] [AddCommGroup W]
variable (P : Pairing V W)

def silent (D : V → W) : Prop := ∀ s t, P.B (s+t) (D s + D t) = false

def shift (D : V → W) (s : V) : W := D s + D 0

def fits (Y : V → W) : Prop :=
  ∀ s t, s ≠ t → P.B (s+t) (Y s + Y t) = true

private theorem cancel {x y : Bool} (h : (x ^^ y) = false) : x = y := by
  cases x <;> cases y <;> simp_all

theorem zero_right (s : V) : P.B s 0 = false := by
  simpa using P.right s 0 0

theorem same {D : V → W} (h : silent P D) (s t : V) :
    P.B (s+t) (D s) = P.B (s+t) (D t) :=
  cancel ((P.right _ _ _).symm.trans (h s t))

theorem alternating {D : V → W} (h : silent P D) (s : V) :
    P.B s (shift D s) = false := by
  simpa [shift] using h s 0

theorem symmetric {D : V → W} (h : silent P D) (s t : V) :
    P.B s (shift D t) = P.B t (shift D s) := by
  have e : shift D s + shift D t = D s + D t := by
    rw [shift,shift,add_add_add_comm,P.twoW,add_zero]
  have a := h s t
  rw [← e, P.left, P.right, P.right, alternating P h s, alternating P h t,
    Bool.false_xor, Bool.xor_false] at a
  exact cancel a

theorem additive {D : V → W} (h : silent P D) (s t : V) :
    shift D (s+t) = shift D s + shift D t := by
  apply P.sep
  intro r
  rw [P.right,symmetric P h r (s+t),P.left,symmetric P h s r,symmetric P h t r]

theorem characterization (D : V → W) :
    silent P D ↔ (∀ s t, shift D (s+t) = shift D s + shift D t) ∧
      (∀ s, P.B s (shift D s) = false) := by
  refine ⟨fun h => ⟨additive P h,alternating P h⟩, ?_⟩
  rintro ⟨a,b⟩ s t
  have h := b (s+t)
  rw [a,shift,shift,add_add_add_comm,P.twoW,add_zero] at h
  exact h

theorem difference {Y Z : V → W} (hy : fits P Y) (hz : fits P Z) :
    silent P (fun s => Y s + Z s) := by
  intro s t
  by_cases h : s = t
  · subst t
    rw [P.twoW,zero_right]
  · rw [add_add_add_comm,P.right,hy s t h,hz s t h,Bool.xor_self]

#print axioms alternating
#print axioms symmetric
#print axioms additive
#print axioms characterization
#print axioms difference
end Direction
