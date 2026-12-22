import Minimum
import Interactions

/-! Pair interactions plus reversal leave a single doubling test on one
variable. Without the pair restriction the one-input test is insufficient. -/
namespace Forcing.Reconstruction.Copies
noncomputable section
open Forcing.Bridges.Interactions
variable {A : Type*}

def pack (i : A → Bag) : List A → Bag
  | [] => 0
  | x :: xs => i x + pack i xs

theorem append_pack (i : A → Bag) (xs ys : List A) :
    pack i (xs ++ ys) = pack i xs + pack i ys := by
  induction xs with
  | nil => simp [pack]
  | cons x xs ih => simp [pack,ih,add_assoc]

def Pairs (R : A → A) (i : A → Bag) (w : Bag → ℝ) : Prop :=
  ∃ (f : A → ℝ) (k : A → A → ℝ), Forcing.Bridges.Interactions.Sym k ∧
    (∀ x, f (R x) = f x) ∧
    ∀ xs, reading (w 0) f k xs = w (pack i xs)

def Duplicate (T : Bag → Bag) (z : Bag) (w : Bag → ℝ) : Prop :=
  ∀ v, w (z + T v) + w 0 = w v + w v

variable {R : A → A} {i : A → Bag} {w : Bag → ℝ} {T : Bag → Bag} {z : Bag}

theorem from_pairs (rev : ∀ x, i (R x) = -i x) (gen : Function.Surjective (pack i))
    (p : Pairs R i w) (x y : Bag) :
    w (x+y)+w (x-y) = 2*w x + 2*w y - 2*w 0 := by
  obtain ⟨f,k,s,r,e⟩ := p
  have localTest : Forcing.Bridges.Interactions.Local R (reading (w 0) f k) := by
    constructor
    · intro a; rw [e,e]; simp [pack,rev]
    · intro a b; rw [e,e]; simp [pack,rev]
    · intro a; simp [reading,terms,row,r]
  obtain ⟨xs,rfl⟩ := gen x
  obtain ⟨ys,rfl⟩ := gen y
  have mirror (ls : List A) : pack i (ls.map R) = -pack i ls := by
    induction ls with
    | nil => simp [pack]
    | cons _ _ ih => simp [pack,rev,ih,add_comm]
  have t := Forcing.Bridges.Interactions.pooling s localTest xs ys
  simp only [e,append_pack,mirror,← sub_eq_add_neg] at t
  linarith

theorem to_pairs (rev : ∀ x, i (R x) = -i x) (h : Law z w) : Pairs R i w := by
  have b := (unpack h).2.1
  let f (x : A) := w (i x) - w 0
  let B (a c : Bag) := w (a+c) - w a - w c + w 0
  let k (x y : A) := B (i x) (i y)
  have sym (u v : Bag) : B u v = B v u := by unfold B; rw [add_comm u v]; ring
  have line (u v r : Bag) : B (u+v) r = B u r + B v r := balance_bilinear hz b u v r
  have total (u : A) (xs : List A) : row k u xs = B (pack i xs) (i u) := by
    induction xs with
    | nil => simp [row,pack,B]
    | cons x xs ih => rw [row,pack,line,ih,← sym (i u) (i x)]
  refine ⟨f,k,fun _ _ => sym _ _,?_,?_⟩
  · intro x
    have t := pooling b 0 (i x)
    rw [zero_add,zero_sub] at t
    unfold f; rw [rev]; linarith
  · intro xs; induction xs with
    | nil => simp [reading,terms,pack]
    | cons x xs ih =>
      unfold reading at ih ⊢
      rw [terms,total,pack,sym (pack i xs)]
      unfold f B; linarith

theorem pair_equivalence (least : Least T) (rev : ∀ x, i (R x) = -i x)
    (gen : Function.Surjective (pack i)) :
    (Pairs R i w ∧ Duplicate T z w) ↔ Once T z w := by
  constructor
  · rintro ⟨p,d⟩ x y
    have even (v : Bag) : w (-v) = w v := by
      have t := from_pairs rev gen p 0 v
      rw [zero_add,zero_sub] at t; linarith
    have zero : T 0 = 0 := by
      have u := least.1.add 0 0
      rw [zero_add] at u
      exact add_left_cancel (u.symm.trans (add_zero _).symm)
    have neg (r : Bag) : T (-r) = -T r := by
      have a := least.1.add (-r) r
      rw [neg_add_cancel,zero] at a
      exact eq_neg_of_add_eq_zero_left a.symm
    have u := from_pairs rev gen p z (T y)
    rw [sub_eq_add_neg,← neg] at u
    have t := d 0
    rw [zero,add_zero] at t
    linarith only [from_pairs rev gen p x y,u,t,d x,d y,d (-y),even y]
  · intro h
    refine ⟨to_pairs rev ((only_readings least).mp h),fun v => ?_⟩
    have t := h v 0
    have g := least.1.add 0 0
    rw [zero_add] at g
    have u : T 0 = 0 := add_left_cancel (g.symm.trans (add_zero _).symm)
    rwa [add_zero,sub_zero,u,eq_comm] at t

theorem one_input_born (least : Least T) (rev : ∀ x, i (R x) = -i x)
    (gen : Function.Surjective (pack i)) (nz : z ≠ 0) :
    (Pairs R i w ∧ Duplicate T z w) ↔
      ∃ c : ℝ, ∀ v, w v - w 0 = c * ‖amplitude (antipode (realize z)) v‖^2 :=
  (pair_equivalence least rev gen).trans (least_to_born least nz)

end
end Forcing.Reconstruction.Copies
#print axioms Forcing.Reconstruction.Copies.from_pairs
#print axioms Forcing.Reconstruction.Copies.to_pairs
#print axioms Forcing.Reconstruction.Copies.one_input_born
