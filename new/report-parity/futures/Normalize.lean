import FaceSpan
import Signs

/-!
A cyclic discrepancy with agreeing paths can be removed by reversing
the names on certain gaps. Use vertex zero as the root, then transfer
the resulting names from unordered edges to the two-wire gap indices.
-/
namespace Normalize
open Paths Turns Signs
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 50000
set_option synthInstance.maxSize 4096

def name (d : Rule) (i j : Site) :=
  if i = 0 ∨ j = 0 then false else d i j 0

variable {d : Rule}

private theorem swap (cy : FaceSpan.Cyclic d) (i j k : Site) (h : Tri i j k) :
    d i j k = d i k j :=
  (show ∀ x y : Bool, (x ^^ y) = false → x = y by decide) _ _ (cy i j k h)

theorem symmetric (o : Axial.Reverse d) (cy : FaceSpan.Cyclic d) (i j : Site) :
    name d i j = name d j i := by
  unfold name
  by_cases i0 : i = 0
  · rw [ite_eq_left (.inl i0),ite_eq_left (.inr i0)]
  by_cases j0 : j = 0
  · rw [ite_eq_left (.inr j0),ite_eq_left (.inl j0)]
  by_cases ij : i = j
  · subst j; rfl
  rw [ite_eq_right (not_or_intro i0 j0),ite_eq_right (not_or_intro j0 i0),
    swap cy i j 0 ⟨ij,i0,j0⟩,o i 0 j ⟨i0,ij,Ne.symm j0⟩,swap cy j 0 i ⟨j0,Ne.symm ij,Ne.symm i0⟩]

theorem uniform (o : Axial.Reverse d) (cy : FaceSpan.Cyclic d) (flat : PathsAgree d) :
    Directed d (name d) := by
  intro i j k h
  obtain ⟨ij,ik,jk⟩ := h
  unfold coboundary name
  by_cases i0 : i = 0
  · subst i
    rw [ite_eq_left (.inl rfl),ite_eq_right (not_or_intro ij.symm ik.symm),ite_eq_left (.inl rfl),
      Bool.false_xor,Bool.xor_false,swap cy 0 j k ⟨ij,ik,jk⟩,o 0 k j ⟨ik,ij,jk.symm⟩]
  by_cases j0 : j = 0
  · subst j
    rw [ite_eq_left (.inr rfl),ite_eq_left (.inl rfl),ite_eq_right (not_or_intro i0 jk.symm),
      Bool.false_xor,Bool.false_xor,swap cy i 0 k ⟨ij,ik,jk⟩]
  by_cases k0 : k = 0
  · subst k
    rw [ite_eq_right (not_or_intro i0 j0),ite_eq_left (.inr rfl),ite_eq_left (.inr rfl),
      Bool.xor_false,Bool.xor_false]
  rw [ite_eq_right (not_or_intro i0 j0),ite_eq_right (not_or_intro j0 k0),ite_eq_right (not_or_intro i0 k0)]
  exact (show ∀ a b x y : Bool, (a ^^ b) = (x ^^ y) → a = (y ^^ x ^^ b) by decide)
    _ _ _ _ (flat i j k 0 ⟨⟨ij,ik,jk⟩,i0,j0,k0⟩)

/-- Inverse of the edge labels from Signs on distinct endpoints. -/
def ends (g : G) : Site × Site :=
  match g.val with
  | 0 => (1,5)
  | 1 => (0,4)
  | 2 => (2,3)
  | 3 => (2,5)
  | 4 => (1,2)
  | 5 => (1,3)
  | 6 => (3,5)
  | 7 => (0,3)
  | 8 => (2,4)
  | 9 => (3,4)
  | 10 => (0,2)
  | 11 => (1,4)
  | 12 => (4,5)
  | 13 => (0,1)
  | _ => (0,5)

theorem endpoints : ∀ i j, i ≠ j →
    ends (edge i j) = (i,j) ∨ ends (edge i j) = (j,i) := by decide +kernel

def w (d : Rule) (g : G) := name d (ends g).1 (ends g).2

theorem w_edge (o : Axial.Reverse d) (cy : FaceSpan.Cyclic d) (i j : Site) (h : i ≠ j) :
    w d (edge i j) = name d i j := by
  unfold w
  rcases endpoints i j h with e | e
  · rw [e]
  · rw [e]; exact symmetric o cy j i

variable {c : Table}

theorem gauge (o : Turns.Order c) (cy : FaceSpan.Cyclic (face c))
    (flat : PathsAgree (face c)) (x a : G) :
    delta c x a = (w (face c) x ^^ (if B x a then w (face c) a else false) ^^
      w (face c) (T a x)) := by
  cases h : B x a with
  | false =>
    rw [off x a h,ite_eq_right (by decide : ¬ false = true),
      show T a x = x by rw [T,ite_eq_right (Bool.eq_false_iff.mp h)],
      Bool.xor_false,Bool.xor_self]
  | true =>
    rw [ite_eq_left rfl]
    obtain ⟨i,j,k,t,rfl,rfl⟩ := cover x a h
    have r := Signs.reverse o
    rw [(hits i j k t).2,w_edge r cy i j t.1,w_edge r cy j k t.2.2,w_edge r cy i k t.2.1]
    exact uniform r cy flat i j k t

theorem full (o : Turns.Order c) (cy : FaceSpan.Cyclic (face c))
    (flat : PathsAgree (face c)) : Full c := by
  intro a x y
  cases xy : B x y with
  | false => exact Signs.silent c a x y xy
  | true =>
    apply (vanishes c a x y xy).mpr
    simp only [gauge o cy flat,Turns.together,xy,Conjugacy.incidence_change x y a xy,
      Cross.unsigned,↓reduceIte]
    generalize w (face c) x = u
    generalize w (face c) y = v
    generalize w (face c) (T y x) = r
    generalize w (face c) a = s
    generalize w (face c) (T a x) = p
    generalize w (face c) (T a y) = q
    generalize w (face c) (T a (T y x)) = t
    generalize B x a = b
    generalize B y a = e
    revert u v r s p q t b e
    decide +kernel

#print axioms symmetric
#print axioms uniform
#print axioms endpoints
#print axioms w_edge
#print axioms gauge
#print axioms full
end Normalize
