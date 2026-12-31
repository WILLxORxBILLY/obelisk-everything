import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith

namespace FlatTriple
open Finset
set_option autoImplicit false

variable {X : Type} [DecidableEq X]

/-- A row counts second points whose complementary third point lies in B.
    In a binary affine flat F through x use the translation b ↦ x + a + b. -/
theorem row (F B : Finset X) (sub : B ⊆ F) (t : X → X)
    (inv : Function.Involutive t) (closed : ∀ b ∈ B, t b ∈ F) :
    2 * B.card - F.card ≤ (B.filter fun b => t b ∈ B).card := by
  have union : B ∪ B.image t ⊆ F := by
    intro b hb
    rcases mem_union.mp hb with h | h
    · exact sub h
    obtain ⟨u,hu,rfl⟩ := mem_image.mp h
    exact closed u hu
  have overlap : B ∩ B.image t ⊆ B.filter (fun b => t b ∈ B) := by
    intro b hb
    obtain ⟨h,k⟩ := mem_inter.mp hb
    obtain ⟨u,hu,rfl⟩ := mem_image.mp k
    exact mem_filter.mpr ⟨h, by rwa [inv u]⟩
  have eq := card_union_add_card_inter B (B.image t)
  rw [card_image_of_injective B inv.injective] at eq
  have h := card_le_card union
  have k := card_le_card overlap
  omega

variable [Fintype X]

/-- Multiplicity w counts earlier same-colour flats containing a point. -/
def score (w : X → ℕ) (t : X → X → X) : ℕ :=
  ∑ a, ∑ b, w a * w b * w (t a b)

theorem lower (F B : Finset X) (sub : B ⊆ F) (t : X → X → X)
    (inv : ∀ a ∈ B, Function.Involutive (t a))
    (closed : ∀ a ∈ B, ∀ b ∈ B, t a b ∈ F)
    (w : X → ℕ) (live : ∀ b ∈ B, 1 ≤ w b) :
    B.card * (2 * B.card - F.card) ≤ score w t := by
  have bound (a) (ha : a ∈ B) :
      2 * B.card - F.card ≤ ∑ b, w a * w b * w (t a b) := by
    refine le_trans (row F B sub (t a) (inv a ha) (closed a ha)) ?_
    rw [card_filter]
    refine le_trans ?_ (sum_le_sum_of_subset (subset_univ B))
    apply sum_le_sum
    intro b hb
    split
    next ht => exact Nat.mul_pos (Nat.mul_pos (live a ha) (live b hb)) (live _ ht)
    next => exact Nat.zero_le _
  have total := sum_le_sum bound
  simp only [sum_const, nsmul_eq_mul, Nat.cast_id] at total
  exact le_trans total (sum_le_sum_of_subset (subset_univ B))

/-- An admission contributes at least (p/q) M / 2 fresh points of its colour.
    The two hypotheses on the scores and counts use integer cross multiplication. -/
theorem fresh (F U C : Finset X) (inside : C ⊆ F) (t : X → X → X)
    (inv : ∀ a ∈ F, Function.Involutive (t a))
    (closed : ∀ a ∈ F, ∀ b ∈ F, t a b ∈ F)
    (w : X → ℕ) (live : ∀ b ∈ U, 1 ≤ w b) (p q : ℕ) (positive : 0 < q)
    (density : (q + 2*p) * F.card ≤ 2*q * C.card)
    (accepted : 2*q * score w t < p * F.card * F.card) :
    p * F.card ≤ 2*q * (C \ U).card := by
  let B := F ∩ U
  have sub : B ⊆ F := inter_subset_left
  have lb := lower F B sub t (fun a ha => inv a (sub ha))
    (fun a ha b hb => closed a (sub ha) b (sub hb)) w
    (fun b hb => live b (mem_inter.mp hb).2)
  have overlap : 2*q * B.card ≤ (q+p) * F.card := by
    by_contra! gt
    have half : F.card ≤ 2 * B.card := by
      apply le_of_mul_le_mul_left _ positive
      linarith only [gt, Nat.zero_le (p*F.card)]
    have diff : p * F.card ≤ q * (2 * B.card - F.card) := by
      rw [Nat.mul_sub]
      have h : p * F.card + q * F.card ≤ q * (2 * B.card) := by
        linarith only [gt]
      omega
    have big := Nat.mul_le_mul diff half
    linarith only [big, Nat.mul_le_mul_left (2*q) lb, accepted]
  have shared : (C ∩ U).card ≤ B.card :=
    card_le_card (fun b hb => mem_inter.mpr
      ⟨inside (mem_inter.mp hb).1, (mem_inter.mp hb).2⟩)
  have eq := congrArg (2*q * ·) (card_sdiff_add_card_inter C U)
  linarith only [density, overlap, Nat.mul_le_mul_left (2*q) shared, eq]

omit [DecidableEq X] in
theorem mass (w : X → ℕ) (t : X → X → X → X)
    (perm : ∀ a b, Function.Bijective (fun x => t x a b)) :
    ∑ x, score w (t x) = (∑ a, w a)^3 := by
  have col (a b : X) :
      ∑ x, w a * w b * w (t x a b) = w a * w b * ∑ x, w x := by
    rw [← mul_sum]
    exact congrArg (w a * w b * ·)
      (Fintype.sum_bijective _ (perm a b) (fun x => w (t x a b)) w (fun _ => rfl))
  unfold score
  rw [sum_comm]
  have inner (a : X) :
      ∑ x, ∑ b, w a * w b * w (t x a b) = w a * (∑ b, w b) * ∑ x, w x := by
    rw [sum_comm]
    simp only [col, ← sum_mul, ← mul_sum]
  simp only [inner, ← sum_mul, pow_succ, pow_zero, one_mul]

#print axioms row
#print axioms lower
#print axioms fresh
#print axioms mass


namespace Bias

variable {V : Type} [Fintype V] [DecidableEq V]

def coeff (W : X → V → ℤ) (S : Finset X) (v : V) : ℤ :=
  ∑ x ∈ S, W x v

def count (S : Finset X) (f : X → X → X → X) (x : X) : ℤ :=
  ∑ a ∈ S, ∑ b ∈ S, ∑ c ∈ S, if x = f a b c then (1 : ℤ) else 0

def Orthogonal (W : X → V → ℤ) : Prop :=
  ∀ x y, ∑ v, W x v * W y v = if x = y then (Fintype.card X : ℤ) else 0

omit [DecidableEq V] in
theorem parseval (W : X → V → ℤ) (ortho : Orthogonal W) (S : Finset X) :
    ∑ v, (coeff W S v)^2 = S.card * (Fintype.card X : ℤ) := by
  simp only [coeff, sq, sum_mul, mul_sum]
  rw [sum_comm]
  have diag (x : X) (hx : x ∈ S) :
      ∑ v, ∑ y ∈ S, W y v * W x v = (Fintype.card X : ℤ) := by
    rw [sum_comm]
    simp_rw [mul_comm _ (W x _)]
    simp [ortho x,hx]
  rw [sum_congr rfl diag]
  simp

omit [DecidableEq V] in
theorem inversion (W : X → V → ℤ) (ortho : Orthogonal W)
    (f : X → X → X → X)
    (ch : ∀ a b c v, W (f a b c) v = W a v * W b v * W c v)
    (S : Finset X) (x : X) :
    ∑ v, W x v * (coeff W S v)^3 = Fintype.card X * count S f x := by
  have diag (a b c : X) :
      ∑ v, W x v * (W a v * W b v * W c v) =
      (Fintype.card X : ℤ) * (if x = f a b c then 1 else 0) := by
    simp only [← ch, ortho x]
    split <;> simp
  have pair (a b : X) :
      ∑ v, W x v * (W a v * W b v * coeff W S v) =
      (Fintype.card X : ℤ) * ∑ c ∈ S, (if x = f a b c then 1 else 0) := by
    simp only [coeff, mul_sum]
    rw [sum_comm]
    simp only [diag]
  have point (a : X) :
      ∑ v, W x v * (W a v * coeff W S v * coeff W S v) =
      (Fintype.card X : ℤ) * ∑ b ∈ S, ∑ c ∈ S, (if x = f a b c then 1 else 0) := by
    have split (v : V) : W a v * coeff W S v * coeff W S v =
        ∑ b ∈ S, W a v * W b v * coeff W S v := by
      rw [← sum_mul, ← mul_sum]
      rfl
    simp_rw [split, mul_sum]
    rw [sum_comm]
    simp only [pair, mul_sum]
  have split (v : V) : (coeff W S v)^3 =
      ∑ a ∈ S, W a v * coeff W S v * coeff W S v := by
    rw [← sum_mul, ← sum_mul, pow_succ, sq]
    rfl
  unfold count
  simp_rw [split, mul_sum]
  rw [sum_comm]
  simp only [point, mul_sum]

omit [DecidableEq X] [DecidableEq V] [Fintype X] [Fintype V] in
theorem coeffBound (W : X → V → ℤ) (sign : ∀ x v, |W x v| ≤ 1)
    (S : Finset X) (v : V) : |coeff W S v| ≤ S.card := by
  refine le_trans (abs_sum_le_sum_abs _ _) ?_
  simpa using (sum_le_sum (s := S) (fun x _ => sign x v))

/-- Integer weights, unnormalized transforms. The bias budget e bounds the
    absolute signed weight for every nonconstant character. -/
theorem weighted (W : X → V → ℤ) (ortho : Orthogonal W)
    (f : X → X → X → X)
    (ch : ∀ a b c v, W (f a b c) v = W a v * W b v * W c v)
    (sign : ∀ x v, |W x v| ≤ 1) (o : V) (triv : ∀ x, W x o = 1)
    (S : Finset X) (w : X → ℤ) (e : ℤ) (ep : 0 ≤ e)
    (bias : ∀ v, v ≠ o → |∑ x, w x * W x v| ≤ e) :
    (Fintype.card X : ℤ) * (∑ x, w x * count S f x) ≤
    (S.card : ℤ)^2 * (S.card * (∑ x, w x) + e * Fintype.card X) := by
  let g (v : V) := ∑ x, w x * W x v
  let h (v : V) := coeff W S v
  have eq : (Fintype.card X : ℤ) * (∑ x, w x * count S f x) =
      ∑ v, g v * (h v)^3 := by
    simp only [g,h,sum_mul, mul_assoc]
    rw [sum_comm]
    simp only [← mul_sum, inversion W ortho f ch]
    simp only [mul_sum, mul_left_comm (Fintype.card X : ℤ)]
  have bound (v : V) (_ : v ∈ univ) :
      g v * h v ^ 3 ≤
      (if v = o then (∑ x, w x) * (S.card : ℤ)^3 else 0) +
      e * S.card * h v ^ 2 := by
    split
    next hv =>
      subst v
      have trivsum : g o = ∑ x, w x := by simp [g,triv]
      have trivcoeff : h o = (S.card : ℤ) := by simp [h,coeff,triv]
      rw [trivsum, trivcoeff]
      exact le_add_of_nonneg_right (mul_nonneg (mul_nonneg ep (Int.natCast_nonneg _)) (sq_nonneg _))
    next hv =>
      have prod : g v * h v ≤ e * S.card := by
        refine le_trans (le_abs_self _) ?_
        rw [abs_mul]
        exact mul_le_mul (bias v hv) (coeffBound W sign S v) (abs_nonneg _) ep
      rw [zero_add, pow_succ', ← mul_assoc]
      exact mul_le_mul_of_nonneg_right prod (sq_nonneg _)
  rw [eq]
  refine le_trans (sum_le_sum bound) ?_
  rw [sum_add_distrib, ← mul_sum]
  simp only [h, parseval W ortho, sum_ite_eq', mem_univ, ite_true]
  linarith only

#print axioms parseval
#print axioms inversion
#print axioms coeffBound
#print axioms weighted
end Bias
end FlatTriple
