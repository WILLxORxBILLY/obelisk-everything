import Std
namespace Single
abbrev V := BitVec 6
def bit (u : V) (i : Nat) := u.getLsbD i
def hot (u : V) (i : Nat) :=
  ((i == 0 || i == 2) ^^ bit u i) ^^
  (bit u 0 ^^ bit u 1 ^^ bit u 2 ^^ bit u 3)
def actor (u : V) (i : Nat) : V :=
  match i with
  | 0 => if bit u 1 then 33 else 1
  | 1 => 2
  | 2 => if bit u 3 then 36 else 4
  | 3 => 8
  | _ => 16
def step (u : V) (i : Fin 5) :=
  if i.val == 4 || hot u i.val then u ^^^ actor u i.val else u
def inv (u : V) := bit u 5 ^^ (bit u 1 && !(bit u 0))
def inc (u : V) (i : Fin 5) :=
  hot u i.val && (match i.val with
  | 0 => bit u 1 ^^ bit u 2 ^^ bit u 3
  | 1 => bit u 2 ^^ bit u 3
  | 2 => bit u 3
  | _ => false)
set_option maxHeartbeats 8000000
theorem one (u : V) (i : Fin 5) :
    inv (step u i) = (inv u ^^ inc u i) ∧
    bit (step u i) 4 = (bit u 4 ^^ (i.val == 4)) ∧ step (step u i) i = u := by
  decide +revert
-- Logical service is admitted only when the logical target is silent.
inductive Path : V → Bool → Bool → Prop where
 | initial : Path 0 false false
 | more {u p e} (i : Fin 5) : Path u p e →
    (i.val = 4 → (bit u 0 ^^ bit u 1 ^^ bit u 2 ^^ bit u 3) = false) →
    Path (step u i) (p ^^ inc u i) (e ^^ (i.val == 4))
theorem exact {u p e} (r : Path u p e) : inv u = p ∧ bit u 4 = e := by
  induction r with
  | initial => decide
  | more i r _ ih =>
    exact ⟨(one _ i).1.trans (by rw [ih.1]),(one _ i).2.1.trans (by rw [ih.2])⟩
#print axioms one
#print axioms exact
end Single
