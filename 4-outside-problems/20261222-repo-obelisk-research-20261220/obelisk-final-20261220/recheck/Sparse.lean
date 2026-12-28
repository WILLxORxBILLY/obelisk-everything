import Product.Tensor
import Mathlib.Tactic.Linarith

namespace Phantom.Product
open Matrix Finset
open scoped BigOperators
open Classical
noncomputable section
variable {Q M S R T : Type}
abbrev Sites (Q M S R : Type) := (Q × S) ⊕ (M × R)
abbrev Zrows (Q M S T : Type) := (Q × T) ⊕ (M × S)

def xrow [Fintype S] [Fintype R] (C : Base S R T) (B : Matrix M Q F)
    (t : Q × R) : Sites Q M S R → F
  | .inl (i,s) => if i = t.1 then C.A s t.2 else 0
  | .inr (j,r) => if r = t.2 then B j t.1 else 0

def zrow [Fintype S] [Fintype R] (C : Base S R T) (B : Matrix M Q F)
    (P : Set Q) : Zrows Q M S T → Sites Q M S R → F
  | .inl (q,t), .inl (i,s) => if q ∈ P then (if i = q then C.E t s else 0) else 0
  | .inl _, .inr _ => 0
  | .inr (j,s), .inl (q,a) => if a = s then B j q else 0
  | .inr (j,s), .inr (b,r) => if b = j then C.A s r else 0

def nn {I : Type} [Fintype I] (f : I → F) : ℕ :=
  (univ.filter (fun i => f i ≠ 0)).card

theorem nn_eq {I : Type} [Fintype I] (f : I → F) : nn f = wt f := by
  simp [nn,wt,card_filter,ite_not]

variable [Fintype Q] [Fintype M] [Fintype S] [Fintype R] [Fintype T]
variable (C : Base S R T) (B : Matrix M Q F) (P : Set Q)

structure Light (C : Base S R T) : Prop where
  colA : ∀ r, nn (fun s => C.A s r) ≤ 5
  rowE : ∀ t, nn (C.E t) ≤ 5
  rowA : ∀ s, nn (C.A s) ≤ 5
  degree : ∀ s, nn (C.A s) + nn (fun t => C.E t s) ≤ 6

structure Thin (B : Matrix M Q F) (P : Set Q) : Prop where
  rows : ∀ j, nn (B j) ≤ 3
  cols : ∀ q, nn (fun j => B j q) ≤ 3
  marks : ∀ q ∈ P, nn (fun j => B j q) ≤ 2

structure Eight (C : Base S R T) (B : Matrix M Q F) (P : Set Q) : Prop where
  x : ∀ i, nn (xrow C B i) ≤ 8
  z : ∀ j, nn (zrow C B P j) ≤ 8
  total : ∀ s, nn (fun i => xrow C B i s) + nn (fun j => zrow C B P j s) ≤ 8

def hit (x : F) : ℕ := if x ≠ 0 then 1 else 0

theorem nn_hit {I : Type} [Fintype I] (f : I → F) : nn f = ∑ i, hit (f i) :=
  Finset.card_filter (fun i => f i ≠ 0) _

theorem hit_ite (p : Prop) [Decidable p] (x : F) :
    hit (if p then x else 0) = if p then hit x else 0 := by split <;> simp [hit, *]

theorem hit_zero : hit 0 = 0 := by simp [hit]

theorem sie {I J : Type} [Fintype I] [Fintype J] (a : I) (f : J → ℕ) :
    (∑ i : I, ∑ j : J, if i = a then f j else 0) = ∑ j, f j := by
  rw [Finset.sum_comm]
  simp

theorem sei {I J : Type} [Fintype I] [Fintype J] (a : I) (f : J → ℕ) :
    (∑ i : I, ∑ j : J, if a = i then f j else 0) = ∑ j, f j := by
  rw [Finset.sum_comm]
  simp

theorem shift_mark (p q : Prop) [Decidable p] [Decidable q] (x : ℕ) :
    (if p then if q then x else 0 else 0) = if q then if p then x else 0 else 0 := by
  by_cases h : p <;> by_cases h' : q <;> simp [h,h']

theorem sparse (h : Light C) (g : Thin B P) : Eight C B P := by
  constructor
  · rintro ⟨q,r⟩
    have eq : nn (xrow C B (q,r)) = nn (fun s => C.A s r) + nn (fun j => B j q) := by
      simp only [nn_hit,Fintype.sum_sum_type,Fintype.sum_prod_type,xrow,hit_ite,sie]; simp
    rw [eq]
    exact Nat.add_le_add (h.colA r) (g.cols q)
  · rintro (⟨q,t⟩|⟨j,s⟩)
    · by_cases hq : q ∈ P
      · have eq : nn (zrow C B P (.inl (q,t))) = nn (C.E t) := by
          simp only [nn_hit,Fintype.sum_sum_type,Fintype.sum_prod_type,zrow,hit_ite,hit_zero,sie,ite_eq_left hq]; simp
        rw [eq]
        exact (h.rowE t).trans (by decide)
      · simp only [nn_hit,Fintype.sum_sum_type,Fintype.sum_prod_type,zrow,ite_eq_right hq,hit_zero]; simp
    · have eq : nn (zrow C B P (.inr (j,s))) = nn (B j) + nn (C.A s) := by
        simp only [nn_hit,Fintype.sum_sum_type,Fintype.sum_prod_type,zrow,hit_ite,sie]; simp
      rw [eq]
      exact Nat.add_le_add (g.rows j) (h.rowA s)
  · rintro (⟨q,s⟩|⟨j,r⟩)
    · have ex : nn (fun i => xrow C B i (.inl (q,s))) = nn (C.A s) := by
        simp only [nn_hit,Fintype.sum_prod_type,xrow,hit_ite,sei]
      have ez : nn (fun i => zrow C B P i (.inl (q,s))) =
          (if q ∈ P then nn (fun t => C.E t s) else 0) + nn (fun j => B j q) := by
        simp only [nn_hit,Fintype.sum_sum_type,Fintype.sum_prod_type,zrow,hit_ite]; simp
        have aux (x : Q) : (if x ∈ P then if q = x then ∑ t, hit (C.E t s) else 0 else 0) = if q = x then (if q ∈ P then ∑ t, hit (C.E t s) else 0) else 0 := by
          by_cases he : q = x
          · subst x; simp
          · simp [he]
        simp only [aux]; simp
      rw [ex,ez,← Nat.add_assoc]
      split
      · exact Nat.add_le_add (h.degree s) (g.marks q ‹_›)
      · rw [Nat.add_zero]; exact Nat.add_le_add (h.rowA s) (g.cols q)
    · have ex : nn (fun i => xrow C B i (.inr (j,r))) = nn (B j) := by
        simp only [nn_hit,Fintype.sum_prod_type,xrow,hit_ite]; simp
      have ez : nn (fun i => zrow C B P i (.inr (j,r))) = nn (fun s => C.A s r) := by
        simp only [nn_hit,Fintype.sum_sum_type,Fintype.sum_prod_type,zrow,hit_ite,hit_zero,sei]; simp
      rw [ex,ez]
      exact Nat.add_le_add (g.rows j) (h.colA r)
end
end Phantom.Product
