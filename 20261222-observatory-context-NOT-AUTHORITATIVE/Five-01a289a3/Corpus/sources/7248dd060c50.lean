import Obelisk.Recovery
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fintype.BigOperators

namespace Participation

-- Algebra of the degree moments. All counts cast to integers.
-- v = q²-1; deviation = v * sum r² - (sum r)².
theorem balance (q s L H T r1 r2 deviation : ℤ)
    (one : r1 = (q^2+q)*s)
    (two : r2 = q^2*(s^2+2*s)+4*q*L)
    (defect : deviation = (q^2-1)*r2 - r1^2)
    (pairs : 4*L = q^2*s+12*T-4*H) :
    deviation + 4*q*(q^2-1)*H + q^2*(q+1)*s*(2*s-(q+2)*(q-1)) =
    12*q*(q^2-1)*T := by
  rw [defect,one,two]
  linear_combination (q*(q^2-1))*pairs

theorem threshold (q s H T deviation : ℤ)
    (hq : 2 ≤ q) (hd : 0 ≤ deviation) (hh : 0 ≤ H)
    (mass : (q+2)*(q-1) < 2*s)
    (eqn : deviation + 4*q*(q^2-1)*H + q^2*(q+1)*s*(2*s-(q+2)*(q-1)) =
      12*q*(q^2-1)*T) : 0 < T := by
  have hq2 : 0 < q^2 - 1 := by nlinarith
  have hs : 0 < s := by nlinarith
  have hm : 0 < 2*s-(q+2)*(q-1) := by linarith
  have pos : 0 < 12*q*(q^2-1)*T := by
    rw [← eqn]
    positivity
  by_contra! h
  have hp : 0 ≤ 12*q*(q^2-1) := by positivity
  exact (not_lt_of_ge (mul_nonpos_of_nonneg_of_nonpos hp h)) pos
end Participation

namespace Participation
open Finset
variable {X : Type} [Fintype X]

theorem variance (r : X → ℤ) :
    0 ≤ (Fintype.card X : ℤ) * (∑ x, (r x)^2) - (∑ x, r x)^2 := by
  have nn : 0 ≤ ∑ x, ∑ y, (r x - r y)^2 :=
    sum_nonneg fun _ _ => sum_nonneg fun _ _ => sq_nonneg _
  simp only [sub_sq, sum_add_distrib, sum_sub_distrib, sum_const, card_univ,
    nsmul_eq_mul, ← mul_sum, ← sum_mul] at nn
  nlinarith

theorem moments (a d : X → ℤ) (q s L : ℤ)
    (count : ∑ x, a x = s) (bit : ∀ x, (a x)^2 = a x)
    (deg : 2 * ∑ x, d x = q^2*s)
    (common : 4 * ∑ x, (d x)^2 = q^2*(s^2+s))
    (edges : ∑ x, a x*d x = L) :
    (∑ x, (2*d x+q*a x)) = (q^2+q)*s ∧
    (∑ x, (2*d x+q*a x)^2) = q^2*(s^2+2*s)+4*q*L := by
  constructor
  · rw [sum_add_distrib,← mul_sum,← mul_sum,count,deg]
    ring
  · have h (x : X) : (2*d x+q*a x)^2 =
        4*(d x)^2+4*q*(a x*d x)+q^2*a x := by
      linear_combination q^2 * bit x
    simp only [h,sum_add_distrib,← mul_sum, count, common, edges]
    ring

theorem degreeCount {A : Type} [Fintype A] [DecidableEq A] (M : X → A → ℤ) (q : ℤ)
    (col : ∀ a, 2 * ∑ x, M x a = q^2)
    (pair : ∀ a b, 4 * ∑ x, M x a * M x b =
      q^2 + if a = b then q^2 else 0) :
    (2 * ∑ x, (∑ a, M x a) = q^2*(Fintype.card A : ℤ)) ∧
    (4 * ∑ x, (∑ a, M x a)^2 =
       q^2*((Fintype.card A : ℤ)^2 + (Fintype.card A : ℤ))) := by
  constructor
  · rw [sum_comm,mul_sum]
    simp [col,mul_comm]
  · simp only [sq, sum_mul_sum]
    rw [sum_comm,mul_sum]
    have aux (a : A) : 4 * ∑ x, ∑ b, M x a * M x b =
        (Fintype.card A : ℤ)*q^2 + q^2 := by
      rw [sum_comm,mul_sum]
      simp [pair,sum_add_distrib]
    simp only [aux,sum_const,card_univ,nsmul_eq_mul]
    ring
end Participation

namespace Participation
open Finset

theorem paired {Y : Type} [Fintype Y] (f : Y ≃ Y) (a : Y → ℤ)
    (avoid : ∀ y, a y + a (f y) ≤ 1) :
    2 * ∑ y, a y ≤ (Fintype.card Y : ℤ) := by
  have h : (∑ y, (a y + a (f y))) ≤ ∑ _y : Y, (1 : ℤ) :=
    sum_le_sum (fun y _ => avoid y)
  rw [sum_add_distrib, Equiv.sum_comp f a] at h
  simpa [two_mul] using h

theorem forced {X A : Type} [Fintype X] [Fintype A] [DecidableEq A]
    (M : X → A → ℤ) (a : X → ℤ) (q : ℤ) (hq : 2 ≤ q)
    (ambient : (Fintype.card X : ℤ) = q^2-1)
    (count : ∑ x, a x = (Fintype.card A : ℤ))
    (bit : ∀ x, (a x)^2 = a x)
    (col : ∀ j, 2 * ∑ x, M x j = q^2)
    (pair : ∀ i j, 4 * ∑ x, M x i * M x j =
      q^2 + if i = j then q^2 else 0)
    (large : (q+2)*(q-1) < 2*(Fintype.card A : ℤ)) :
    ∃ x, a x = 1 ∧ q^2 < 4 * ∑ j, M x j := by
  let d := fun x => ∑ j, M x j
  let s : ℤ := Fintype.card A
  let L := ∑ x, a x*d x
  let r := fun x => 2*d x + q*a x
  obtain ⟨dc,pc⟩ := degreeCount M q col pair
  obtain ⟨one,two⟩ := moments a d q s L count bit dc pc rfl
  have dev := variance r
  rw [ambient] at dev
  by_contra! small
  have bound : 4*L ≤ q^2*s := by
    change 4 * ∑ x, a x*d x ≤ q^2 * (Fintype.card A : ℤ)
    rw [← count,mul_sum,mul_sum]
    apply sum_le_sum
    intro x _
    have b : a x = 0 ∨ a x = 1 := by
      have z : a x * (a x - 1) = 0 := by nlinarith [bit x]
      rcases mul_eq_zero.mp z with z|z
      · exact Or.inl z
      · exact Or.inr (by linarith)
    rcases b with b|b
    · simp [b]
    · simpa [b,d] using small x b
  have nonneg : 0 ≤ q^2*s-4*L := by linarith
  have pos : 0 < q^2*(q+1)*s*(2*s-(q+2)*(q-1)) := by
    change (q+2)*(q-1) < 2*s at large
    have hs : 0 < s := by nlinarith
    have hm : 0 < 2*s-(q+2)*(q-1) := by linarith
    positivity
  have hq2 : 0 < q^2-1 := by nlinarith
  have slack := mul_nonneg (show 0 ≤ q*(q^2-1) by positivity) nonneg
  change (∑ x, r x) = _ at one
  change (∑ x, (r x)^2) = _ at two
  rw [one,two] at dev
  linarith
end Participation

namespace Participation
variable {X Y Z : Type}

def Recovers (read : X → Y) (target : X → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

-- Two kinds of descriptions: individual or positive pair.
theorem kind {A E : Type} (item : A → Y) (edge : E → Y) :
    Recovers (Sum.elim item edge)
      (Sum.elim (fun _ => false) (fun _ => true)) ↔ ∀ a e, item a ≠ edge e := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h a e eq
    exact Bool.noConfusion (h (.inl a) (.inr e) eq)
  · intro h x y eq
    cases x with
    | inl a =>
      cases y with
      | inl _ => rfl
      | inr e => exact False.elim (h a e eq)
    | inr e =>
      cases y with
      | inl a => exact False.elim (h a e eq.symm)
      | inr _ => rfl

theorem price (read : X → Y) (tag : X → Bool) (extra : X → Z) :
    Recovers (fun x => (read x, extra x)) tag ↔
      ∀ x y, read x = read y → tag x ≠ tag y → extra x ≠ extra y := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y same diff eq
    exact diff (h x y (Prod.ext same eq))
  · intro h x y eq
    exact Classical.byContradiction fun diff =>
      h x y (congrArg Prod.fst eq) diff (congrArg Prod.snd eq)
end Participation
