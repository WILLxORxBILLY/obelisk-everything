import Sparse
namespace Gate.Sparse
open Axis

def pack (s : Axis → Bool) : R :=
  BitVec.ofBool (s e) ++ BitVec.ofBool (s d) ++ BitVec.ofBool (s c) ++
  BitVec.ofBool (s b) ++ BitVec.ofBool (s a)

def row (g : Axis → G) (x : G) := pack fun i => B x (g i)

theorem unpack (s : Axis → Bool) (i : Axis) : read (pack s) i = s i := by
  cases i <;> simp only [read, position, pack]
  all_goals
    generalize s a = v
    generalize s b = w
    generalize s c = x
    generalize s d = y
    generalize s e = z
    revert v w x y z
    decide +kernel

theorem recover : ∀ r : R, pack (read r) = r := by decide +kernel

theorem coordinates (i j : Axis) : ∀ r : R, read r i →
    read (after r i) j = (read r j ^^ (i != j)) := by
  cases i <;> cases j <;> decide +kernel

theorem liveStep (g : Axis → G) (cross : ∀ i j, B (g i) (g j) = (i != j))
    (x : G) (i : Axis) (hit : B x (g i)) :
    row g (x ^^^ g i) = after (row g x) i := by
  have hi : read (row g x) i := by simp [row, unpack, hit]
  rw [← recover (after _ _)]
  apply congrArg pack
  funext j
  rw [coordinates i j _ hi, linear, cross]
  simp [row, unpack]

theorem traverse (g : Axis → G) (cross : ∀ i j, B (g i) (g j) = (i != j))
    (x : G) (w : List Axis) :
    row g (issue g x w).1 = endRow (row g x) w ∧
    (issue g x w).2.1 = successful (row g x) w := by
  induction w generalizing x with
  | nil => exact ⟨rfl,rfl⟩
  | cons i w ih =>
    have h : read (row g x) i = B x (g i) := unpack _ _
    cases h' : B x (g i) with
    | true =>
      simp only [issue, endRow, successful, h, h', ↓reduceIte, ← liveStep g cross x i h']
      exact ⟨(ih _).1,congrArg (i :: ·) (ih _).2⟩
    | false =>
      simp only [issue, endRow, successful, after, h, h', Bool.false_eq_true, ↓reduceIte]
      exact ih _

theorem returned (g : Axis → G) (cross : ∀ i j, B (g i) (g j) = (i != j))
    (x : G) (w : List Axis) (ok : live (row g x)) (back : (issue g x w).1 = x) :
    sparse (row g x) w = phase (issue g x w).2.1 := by
  obtain ⟨h₁,h₂⟩ := traverse g cross x w
  rw [back] at h₁
  rw [h₂]
  exact loop _ _ ok h₁.symm

end Gate.Sparse
#print axioms Gate.Sparse.liveStep
#print axioms Gate.Sparse.traverse
#print axioms Gate.Sparse.returned
