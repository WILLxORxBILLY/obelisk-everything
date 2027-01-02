
/-! ## 57. The comparison is the interaction term of the paid word. For a reading R of profiles, its interaction term
    R(u ⊕ v) ⊕ R(u) ⊕ R(v) ⊕ R(0) is always symmetric and self-silent, and silent with the empty profile. When no
    `change` sits under another `change`, it is bilinear. One `change` on cells 0 and 1 gives exactly the record's
    two-port table [[0, 1], [1, 0]]. Conversely, the record's F9 computes the product from the comparison. -/
namespace Interaction
open FreeCompare
def inter (R : (Nat → Bool) → Bool) (u v : Nat → Bool) : Bool :=
  xor (xor (R (vplus u v)) (R u)) (xor (R v) (R (fun _ => false)))
theorem vplus_self (u : Nat → Bool) : vplus u u = (fun _ => false) := funext fun k => by simp [vplus]
theorem vplus_zero (u : Nat → Bool) : vplus u (fun _ => false) = u := funext fun k => by simp [vplus]
theorem vplus_comm (u v : Nat → Bool) : vplus u v = vplus v u := funext fun k => by simp [vplus, Bool.xor_comm]
theorem inter_symm (R : (Nat → Bool) → Bool) (u v : Nat → Bool) : inter R u v = inter R v u := by
  unfold inter; rw [vplus_comm]; cases R (vplus v u) <;> cases R u <;> cases R v <;> cases R (fun _ => false) <;> rfl
theorem inter_self (R : (Nat → Bool) → Bool) (u : Nat → Bool) : inter R u u = false := by
  unfold inter; rw [vplus_self]; cases R u <;> cases R (fun _ => false) <;> rfl
theorem inter_empty (R : (Nat → Bool) → Bool) (v : Nat → Bool) : inter R (fun _ => false) v = false := by
  unfold inter
  have : vplus (fun _ => false) v = v := by rw [vplus_comm, vplus_zero]
  rw [this]; cases R v <;> cases R (fun _ => false) <;> rfl
/-- Formulas in which no `change` sits under another. -/
def D1 : Fm → Prop
  | .bit _ => True
  | .read _ => True
  | .other p q => D1 p ∧ D1 q
  | .change p q => p.cost = 0 ∧ q.cost = 0
/-- The interaction term of such a reading is additive in each side: the comparison it defines is bilinear. -/
theorem inter_additive (φ : Fm) (h : D1 φ) (u v w : Nat → Bool) :
    inter φ.eval (vplus u v) w = xor (inter φ.eval u w) (inter φ.eval v w) := by
  induction φ with
  | bit b => simp only [inter, Fm.eval]; cases b <;> rfl
  | read i =>
    simp only [inter, Fm.eval, vplus]
    cases u i <;> cases v i <;> cases w i <;> rfl
  | other p q ihp ihq =>
    obtain ⟨hp, hq⟩ := h
    have ep := ihp hp; have eq := ihq hq
    simp only [inter, Fm.eval] at ep eq ⊢
    revert ep eq
    generalize p.eval (vplus (vplus u v) w) = a1; generalize p.eval (vplus u v) = a2
    generalize p.eval w = a3; generalize p.eval (fun _ => false) = a4; generalize p.eval (vplus u w) = a5
    generalize p.eval u = a6; generalize p.eval (vplus v w) = a7; generalize p.eval v = a8
    generalize q.eval (vplus (vplus u v) w) = b1; generalize q.eval (vplus u v) = b2
    generalize q.eval w = b3; generalize q.eval (fun _ => false) = b4; generalize q.eval (vplus u w) = b5
    generalize q.eval u = b6; generalize q.eval (vplus v w) = b7; generalize q.eval v = b8
    revert a1 a2 a3 a4 a5 a6 a7 a8 b1 b2 b3 b4 b5 b6 b7 b8; decide
  | change p q _ _ =>
    obtain ⟨hp, hq⟩ := h
    have ap := free_affine p hp; have aq := free_affine q hq
    simp only [inter, Fm.eval]
    rw [ap (vplus u v) w, ap u v, ap u w, ap v w, aq (vplus u v) w, aq u v, aq u w, aq v w]
    generalize p.eval u = a; generalize p.eval v = b; generalize p.eval w = c; generalize p.eval (fun _ => false) = d
    generalize q.eval u = e; generalize q.eval v = f; generalize q.eval w = g; generalize q.eval (fun _ => false) = k
    revert a b c d e f g k; decide
/-- One `change` on cells 0 and 1: its interaction term is u₀v₁ ⊕ u₁v₀, the record's two-port table [[0,1],[1,0]]. -/
theorem one_change_is_the_table (u v : Nat → Bool) :
    inter (Fm.change (.read 0) (.read 1)).eval u v = xor (u 0 && v 1) (u 1 && v 0) := by
  simp only [inter, Fm.eval, vplus]
  cases u 0 <;> cases u 1 <;> cases v 0 <;> cases v 1 <;> rfl
/-- And `other` alone interacts with nothing: a free reading has a silent interaction term. -/
theorem free_is_silent (φ : Fm) (h : φ.cost = 0) (u v : Nat → Bool) : inter φ.eval u v = false := by
  simp only [inter]; rw [free_affine φ h u v]
  cases φ.eval u <;> cases φ.eval v <;> cases φ.eval (fun _ => false) <;> rfl
/-- The interaction term adds over `other`. -/
theorem inter_other (p q : Fm) (u v : Nat → Bool) :
    inter (Fm.other p q).eval u v = xor (inter p.eval u v) (inter q.eval u v) := by
  simp only [inter, Fm.eval]
  cases p.eval (vplus u v) <;> cases p.eval u <;> cases p.eval v <;> cases p.eval (fun _ => false) <;>
    cases q.eval (vplus u v) <;> cases q.eval u <;> cases q.eval v <;> cases q.eval (fun _ => false) <;> rfl
/-- The reading that pays one `change` for each listed pair of cells. -/
def pairsFm : List (Nat × Nat) → Fm
  | [] => .bit false
  | (i, j) :: L => .other (.change (.read i) (.read j)) (pairsFm L)
/-- Every comparison table is an interaction term: the reading that pays one change per active pair (i, j) has the
    interaction term ⊕ over those pairs of u_i v_j ⊕ u_j v_i, the table's bilinear form. -/
theorem table_realized (L : List (Nat × Nat)) (u v : Nat → Bool) :
    inter (pairsFm L).eval u v = xs L (fun ij => xor (u ij.1 && v ij.2) (u ij.2 && v ij.1)) := by
  induction L with
  | nil => simp only [pairsFm, inter, Fm.eval]; rfl
  | cons ij L ih =>
    obtain ⟨i, j⟩ := ij
    show inter (Fm.other (.change (.read i) (.read j)) (pairsFm L)).eval u v = xor _ (xs L _)
    rw [inter_other, ih]
    congr 1
    simp only [inter, Fm.eval, vplus]
    cases u i <;> cases u j <;> cases v i <;> cases v j <;> rfl
end Interaction
