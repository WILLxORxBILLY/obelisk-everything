import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

noncomputable section
namespace Marked
open Finset
set_option autoImplicit false
abbrev Bit := ZMod 2

def sign (b : Bit) : ℝ := if b = 0 then 1 else -1

theorem sign_add (a b : Bit) : sign (a+b) = sign a * sign b := by
  have dich (x : Bit) : x = 0 ∨ x = 1 := by revert x; decide
  rcases dich a with rfl | rfl <;> rcases dich b with rfl | rfl <;>
    norm_num [sign, CharTwo.add_self_eq_zero]; decide

theorem sign_sq (a : Bit) : sign a * sign a = 1 := by
  rw [← sign_add, CharTwo.add_self_eq_zero]
  simp [sign]

theorem mismatch (a b : Bit) :
    1 - sign a * sign b = (if a = b then 0 else (2 : ℝ)) := by
  rw [← sign_add]
  have eq : a + b = 0 ↔ a = b := by
    rw [← CharTwo.add_self_eq_zero b, add_right_cancel_iff]
  unfold sign
  simp only [eq]
  split <;> norm_num

variable {I J V E : Type*} [Fintype I] [Fintype J]
variable (w : I → ℝ) (Y : I → Bit)

def mean : ℝ := ∑ i, w i * sign (Y i)
def loss : ℝ := 1 - mean w Y ^ 2
def P (f : I → ℝ) : I → ℝ := fun _ => ∑ i, w i * f i
def T (f : I → ℝ) : I → ℝ := fun i => sign (Y i) * f i
def L (f : I → ℝ) : I → ℝ := T Y (P w f) - P w (T Y (P w f))

theorem compressed (hw : ∑ i, w i = 1) (f : I → ℝ) :
    P w (T Y (L w Y f)) = fun i => loss w Y * P w f i := by
  funext k
  let c := ∑ i, w i * f i
  change ∑ i, w i * (sign (Y i) * (sign (Y i) * c -
    ∑ j, w j * (sign (Y j) * c))) = (1 - mean w Y ^ 2) * c
  have h : ∑ j, w j * (sign (Y j) * c) = mean w Y * c := by
    simp only [mean, sum_mul, mul_assoc]
  rw [h]
  calc
    _ = ∑ i, (w i * c - (w i * sign (Y i)) * (mean w Y * c)) := by
      apply sum_congr rfl
      intro i _
      rw [mul_sub, ← mul_assoc (sign _) (sign _), sign_sq]
      ring
    _ = _ := by rw [sum_sub_distrib, ← sum_mul, ← sum_mul, hw]; unfold mean; ring

theorem pair_loss (hw : ∑ i, w i = 1) :
    loss w Y = ∑ i, w i * ∑ j, w j * (if Y i = Y j then 0 else (2 : ℝ)) := by
  simp only [← mismatch, mul_sub, mul_one, sum_sub_distrib, hw,
    mul_left_comm (w _) (sign _), ← mul_sum]
  rw [show (∑ x, sign (Y x) * (w x * ∑ i, w i * sign (Y i))) =
      (∑ x, w x * sign (Y x)) * (∑ i, w i * sign (Y i)) from by
    rw [sum_mul]
    apply sum_congr rfl
    intro i _
    ring]
  unfold loss mean
  ring

theorem zero_iff (hw : ∑ i, w i = 1) (hp : ∀ i, 0 < w i) :
    loss w Y = 0 ↔ ∀ i j, Y i = Y j := by
  rw [pair_loss w Y hw]
  have nn (i j : I) : 0 ≤ w j * (if Y i = Y j then 0 else (2 : ℝ)) := by
    split <;> exact mul_nonneg (hp j).le (by norm_num)
  rw [sum_eq_zero_iff_of_nonneg (fun i _ => mul_nonneg (hp i).le
    (sum_nonneg (fun j _ => nn i j)))]
  simp only [mem_univ, forall_const, mul_eq_zero, (hp _).ne', false_or]
  apply forall_congr'
  intro i
  rw [sum_eq_zero_iff_of_nonneg (fun j _ => nn i j)]
  simp [fun j => (hp j).ne']

theorem fair_iff (hw : ∑ i, w i = 1) :
    loss w Y = 1 ↔ (∑ i, if Y i = 0 then w i else 0) = 1 / 2 := by
  have e : mean w Y = 2 * (∑ i, if Y i = 0 then w i else 0) - 1 := by
    conv_rhs => rhs; rw [← hw]
    rw [mul_sum, ← sum_sub_distrib]
    apply sum_congr rfl
    intro i _
    unfold sign
    split <;> ring
  unfold loss
  constructor
  · intro h
    have : mean w Y = 0 := sq_eq_zero_iff.mp (by linarith)
    linarith
  · intro h
    rw [e, h]
    norm_num

theorem split_loss (v : J → ℝ) (m : J → ℝ) (hv : ∑ j, v j = 1)
    (hm : mean w Y = ∑ j, v j * m j) :
    loss w Y = (∑ j, v j * (1 - m j ^ 2)) + ∑ j, v j * (m j - mean w Y)^2 := by
  rw [← sum_add_distrib]
  calc
    _ = ∑ j, (v j * (1 + mean w Y ^ 2) - v j * m j * (2 * mean w Y)) := by
      rw [sum_sub_distrib, ← sum_mul, ← sum_mul, hv, ← hm]
      unfold loss
      ring
    _ = _ := by
      apply sum_congr rfl
      intro j _
      ring

variable [AddCommGroup V] [Module Bit V] [AddCommGroup E] [Module Bit E]
variable (B : V →ₗ[Bit] V →ₗ[Bit] Bit) (D : V →ₗ[Bit] V)
    (C : E →ₗ[Bit] E →ₗ[Bit] Bit) (F : V →ₗ[Bit] E)
    (z : I → V)

def delta (x y : V) : Bit := B x y + B (D x) (D y)
def graphPreserves : Prop := ∀ x y, B x y = B (D x) (D y) + C (F x) (F y)

theorem factor (h : graphPreserves B D C F) (x y : V) :
    delta B D x y = C (F x) (F y) := by
  unfold delta
  rw [h x y, add_comm (B _ _), add_assoc, CharTwo.add_self_eq_zero, add_zero]

theorem signed_factor (h : graphPreserves B D C F) (x y : V) :
    sign (B x y) * sign (B (D x) (D y)) = sign (C (F x) (F y)) := by
  rw [← sign_add, ← factor B D C F h]; rfl

theorem radical (hw : ∑ i, w i = 1) (hp : ∀ i, 0 < w i) :
    (∀ x, loss w (fun i => delta B D x (z i)) = 0) ↔
    ∀ x i j, delta B D x (z i - z j) = 0 := by
  apply forall_congr'
  intro x
  rw [zero_iff _ _ hw hp]
  apply forall_congr'
  intro i
  apply forall_congr'
  intro j
  simp only [delta, map_sub]
  rw [sub_add_sub_comm, sub_eq_zero]

theorem tag (hw : ∑ i, w i = 1) (hp : ∀ i, 0 < w i)
    (h : graphPreserves B D C F) (onto : Function.Surjective F)
    (sep : ∀ y, (∀ u, C u y = 0) → y = 0) :
    (∀ x, loss w (fun i => delta B D x (z i)) = 0) ↔ ∀ i j, F (z i) = F (z j) := by
  rw [radical w B D z hw hp]
  simp only [factor B D C F h, map_sub, sub_eq_zero]
  constructor
  · intro t i j
    apply sub_eq_zero.mp
    apply sep
    intro u
    obtain ⟨x,rfl⟩ := onto u
    rw [map_sub, sub_eq_zero]
    exact t x i j
  · intro t x i j
    rw [t i j]

theorem ortho [Fintype V] (u v : V) (h : ∃ y, delta B D y u ≠ delta B D y v) :
    ∑ x, sign (delta B D x u) * sign (delta B D x v) = 0 := by
  obtain ⟨y,hy⟩ := h
  have flip : sign (delta B D y u) * sign (delta B D y v) = -1 := by
    have hd := mismatch (delta B D y u) (delta B D y v)
    rw [ite_eq_right hy] at hd
    linarith
  have add (x z' : V) : delta B D (x + y) z' = delta B D x z' + delta B D y z' := by
    simp only [delta, map_add, LinearMap.add_apply]
    abel
  let f := fun x => sign (delta B D x u) * sign (delta B D x v)
  have neg : ∑ x, f x = ∑ x, - f x := by
    apply Fintype.sum_equiv (Equiv.addRight y)
    intro x
    change f x = -f (x+y)
    unfold f
    rw [add, add, sign_add, sign_add, mul_mul_mul_comm _ (sign (delta B D y u)), flip]
    ring
  rw [sum_neg_distrib] at neg
  change ∑ x, f x = 0
  linarith

theorem all_probes [Fintype V] [DecidableEq E]
    (hw : ∑ i, w i = 1) (h : graphPreserves B D C F)
    (onto : Function.Surjective F) (sep : ∀ y, (∀ u, C u y = 0) → y = 0) :
    (∑ x, loss w (fun i => delta B D x (z i))) =
      (Fintype.card V : ℝ) * ∑ i, w i * ∑ j, w j * (if F (z i) = F (z j) then 0 else 1) := by
  have count (u v : V) :
      (∑ x, if delta B D x u = delta B D x v then 0 else (2 : ℝ)) =
        Fintype.card V * (if F u = F v then (0 : ℝ) else 1) := by
    by_cases he : F u = F v
    · simp [factor B D C F h, he]
    · have existsX : ∃ x, delta B D x u ≠ delta B D x v := by
        by_contra! hk
        apply he
        apply sub_eq_zero.mp
        apply sep
        intro y
        obtain ⟨x,rfl⟩ := onto y
        rw [map_sub, sub_eq_zero, ← factor B D C F h, ← factor B D C F h, hk]
      simp only [← mismatch, sum_sub_distrib, ortho B D u v existsX, ite_eq_right he]
      simp
  simp only [pair_loss _ _ hw]
  rw [sum_comm, mul_sum]
  apply sum_congr rfl
  intro i _
  rw [← mul_sum, sum_comm, mul_left_comm (Fintype.card V : ℝ)]
  congr 1
  rw [mul_sum]
  apply sum_congr rfl
  intro j _
  rw [← mul_sum, count, mul_left_comm]

/-- The bilinear identity is the actual L*L on the weighted function space. -/
theorem energy (hw : ∑ i, w i = 1) (f g : I → ℝ) :
    ∑ i, w i * (L w Y f i * L w Y g i) =
      ∑ i, w i * (f i * P w (T Y (L w Y g)) i) := by
  let c := ∑ i, w i * f i
  let d := ∑ i, w i * g i
  let u := sign ∘ Y
  have hf (i : I) : L w Y f i = (u i - mean w Y) * c := by
    change u i * c - ∑ j, w j * (u j * c) = _
    rw [sub_mul]
    simp only [mean, sum_mul, mul_assoc, u, Function.comp_apply]
  have hg (i : I) : L w Y g i = (u i - mean w Y) * d := by
    change u i * d - ∑ j, w j * (u j * d) = _
    rw [sub_mul]
    simp only [mean, sum_mul, mul_assoc, u, Function.comp_apply]
  have hzero (hw : ∑ i, w i = 1) : (∑ i, w i * L w Y g i) = 0 := by
    simp only [hg, ← mul_assoc, ← sum_mul]
    simp only [mul_sub, sum_sub_distrib, ← sum_mul, hw, one_mul, u, Function.comp_apply]
    unfold mean
    ring
  change _ = ∑ i, w i * (f i * ∑ j, w j * (u j * L w Y g j))
  simp only [← mul_assoc (w _) (f _), ← sum_mul _ (fun i => w i * f i)]
  change _ = c * ∑ j, w j * (u j * L w Y g j)
  rw [← sub_zero (c * _), ← mul_zero (c * mean w Y), ← hzero hw,
      mul_sum, mul_sum, ← sum_sub_distrib]
  apply sum_congr rfl
  intro i _
  rw [hf]
  ring

section Recovery
variable [Fintype V] [DecidableEq E]
    (h : graphPreserves B D C F) (onto : Function.Surjective F)
    (sep : ∀ y, (∀ u, C u y = 0) → y = 0)

include h onto sep in
theorem orthogonality (u v : V) :
    ∑ x, sign (delta B D x u) * sign (delta B D x v) =
      if F u = F v then (Fintype.card V : ℝ) else 0 := by
  by_cases he : F u = F v
  · simp [factor B D C F h, he, sign_sq]
  · rw [ite_eq_right he]
    apply ortho
    by_contra! hk
    apply he
    apply sub_eq_zero.mp
    apply sep
    intro y
    obtain ⟨x,rfl⟩ := onto y
    rw [map_sub, sub_eq_zero, ← factor B D C F h, ← factor B D C F h, hk]

/- Fourier inversion for arbitrary real weights, including signed masses. -/
include h onto sep in
theorem recover (u : V) :
    (∑ x, mean w (fun i => delta B D x (z i)) * sign (delta B D x u)) =
      (Fintype.card V : ℝ) * ∑ i, if F (z i) = F u then w i else 0 := by
  simp only [mean, sum_mul]
  rw [sum_comm, mul_sum]
  apply sum_congr rfl
  intro i _
  simp only [mul_assoc, ← mul_sum, orthogonality B D C F h onto sep]
  split <;> ring

include h onto sep in
theorem all_zero [Fintype E] :
    (∀ x, mean w (fun i => delta B D x (z i)) = 0) ↔
      ∀ e, (∑ i, if F (z i) = e then w i else 0) = 0 := by
  constructor
  · intro hy e
    obtain ⟨u,rfl⟩ := onto e
    have hv := recover w B D C F z h onto sep u
    simp only [hy, zero_mul, sum_const_zero] at hv
    exact (mul_eq_zero.mp hv.symm).resolve_left (by exact_mod_cast Fintype.card_ne_zero)
  · intro he x
    calc
      _ = ∑ e, (∑ i, if F (z i) = e then w i else 0) * sign (C (F x) e) := by
        simp only [sum_mul]
        rw [sum_comm]
        simp [mean, factor B D C F h]
      _ = 0 := by simp [he]

include h onto sep in
theorem quarter_after_tag [Fintype E] :
    (∀ x, mean w (fun i => Y i + delta B D x (z i)) = 0) ↔
      ∀ e, (∑ i, if F (z i) = e then w i * sign (Y i) else 0) = 0 := by
  rw [← all_zero _ B D C F z h onto sep]
  simp only [mean, sign_add, mul_assoc]
end Recovery

def turn (f : I → ℝ) : I → ℝ := fun i => 2 * P w (T Y f) i - T Y f i
def plane (a b : ℝ) : I → ℝ := fun i => a + b * sign (Y i)

theorem first_turn (hw : ∑ i, w i = 1) (a b : ℝ) :
    turn w Y (plane Y a b) = plane Y (2 * mean w Y * a + b) (-a) := by
  have hv : ∑ i, w i * (sign (Y i) * (a + b * sign (Y i))) =
      mean w Y * a + b := by
    calc
      _ = ∑ i, (w i * sign (Y i) * a + w i * b) := by
        apply sum_congr rfl
        intro i _
        rw [mul_add (sign _), mul_left_comm (sign _) b, sign_sq]
        ring
      _ = _ := by rw [sum_add_distrib, ← sum_mul, ← sum_mul, hw, one_mul]; rfl
  funext i
  unfold turn P T plane
  rw [hv, mul_add (sign _), mul_left_comm (sign _) b, sign_sq]
  ring

theorem quarter (hw : ∑ i, w i = 1) :
    (∀ a b, turn w Y (turn w Y (plane Y a b)) = -plane Y a b) ↔
      mean w Y = 0 := by
  constructor
  · intro h
    obtain ⟨i⟩ : Nonempty I := by
      by_contra! ht
      simp at hw
    have hi := congrFun (h 0 1) i
    rw [first_turn w Y hw, first_turn w Y hw, Pi.neg_apply] at hi
    unfold plane at hi
    linarith
  · intro h a b
    rw [first_turn w Y hw, first_turn w Y hw, h]
    funext i
    simp only [Pi.neg_apply, plane]
    ring

section Bilinear
variable [Fintype V] [Fintype E] [DecidableEq E]
    (h : graphPreserves B D C F) (onto : Function.Surjective F)
    (sep : ∀ y, (∀ u, C u y = 0) → y = 0)
def mass (e : E) : ℝ := ∑ i, if F (z i) = e then w i else 0

include h onto sep in
theorem pairing (v : I → ℝ) :
    (∑ x, mean w (fun i => delta B D x (z i)) *
        mean v (fun i => delta B D x (z i))) =
    Fintype.card V * ∑ e, mass w F z e * mass v F z e := by
  have group (x : V) : mean v (fun i => delta B D x (z i)) =
      ∑ e, mass v F z e * sign (C (F x) e) := by
    simp only [mass, sum_mul]
    rw [sum_comm]
    simp [mean, factor B D C F h]
  simp only [group, mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro e _
  obtain ⟨u,rfl⟩ := onto e
  simp only [← factor B D C F h, mul_left_comm _ (mass v F z (F u)), ← mul_sum]
  rw [recover _ _ _ _ _ _ h onto sep]
  unfold mass
  ring

include h onto sep in
theorem priced (r : I → ℝ) (t m : E → ℝ)
    (hr : ∀ e, mass r F z e = t e * m e) :
    (∑ x, mean r (fun i => delta B D x (z i)) *
        mean (fun i => r i / t (F (z i))) (fun i => delta B D x (z i))) =
    Fintype.card V * ∑ e, t e * m e ^ 2 := by
  rw [pairing r B D C F z h onto sep]
  congr 1
  apply sum_congr rfl
  intro e _
  by_cases ht : t e = 0
  · rw [hr, ht, zero_mul, zero_mul, zero_mul]
  have hn : mass (fun i => r i / t (F (z i))) F z e = m e := by
    calc
      _ = mass r F z e / t e := by
        unfold mass
        rw [sum_div]
        apply sum_congr rfl
        intro i _
        split
        · next hi => simp [hi]
        · simp
      _ = _ := by rw [hr, mul_div_cancel_left₀ _ ht]
  rw [hn, hr]
  ring

omit [Fintype V] in
theorem mass_total (a : I → ℝ) : ∑ e, mass a F z e = ∑ i, a i := by
  unfold mass
  rw [sum_comm]
  simp

def centered (i : I) : ℝ := w i * (sign (Y i) - mean w Y)

omit [Fintype V] [Fintype E] in
theorem center_tag (b : E → ℝ) (hb : ∀ e,
    mass (fun i => w i * sign (Y i)) F z e = mass w F z e * b e) (e : E) :
    mass (centered w Y) F z e = mass w F z e * (b e - mean w Y) := by
  rw [mul_sub, ← hb]
  unfold mass centered
  rw [sum_mul, ← sum_sub_distrib]
  apply sum_congr rfl
  intro i _
  split <;> ring

include h onto sep in
theorem compression_drop (hw : ∑ i, w i = 1)
    (b : E → ℝ) (hb : ∀ e,
    mass (fun i => w i * sign (Y i)) F z e = mass w F z e * b e) :
    (Fintype.card V : ℝ) *
      (loss w Y - ∑ e, mass w F z e * (1 - b e ^ 2)) =
    ∑ x, mean (centered w Y) (fun i => delta B D x (z i)) *
      mean (fun i => centered w Y i / mass w F z (F (z i)))
        (fun i => delta B D x (z i)) := by
  have ht : ∑ e, mass w F z e = 1 := by rw [mass_total, hw]
  have hm : mean w Y = ∑ e, mass w F z e * b e := by
    simp only [← hb]
    rw [mass_total]
    rfl
  rw [priced B D C F z h onto sep (centered w Y) (mass w F z) (fun e => b e - mean w Y)
    (center_tag w Y F z b hb), split_loss w Y _ _ ht hm, add_sub_cancel_left]

include h onto sep in
theorem preserves_iff (hw : ∑ i, w i = 1) (hp : ∀ i, 0 ≤ w i)
    (b : E → ℝ) (hb : ∀ e,
    mass (fun i => w i * sign (Y i)) F z e = mass w F z e * b e) :
    loss w Y = ∑ e, mass w F z e * (1 - b e ^ 2) ↔
      ∀ x, mean (centered w Y) (fun i => delta B D x (z i)) = 0 := by
  have ht : ∑ e, mass w F z e = 1 := by rw [mass_total, hw]
  have hm : mean w Y = ∑ e, mass w F z e * b e := by
    simp only [← hb]
    rw [mass_total]
    rfl
  have nn (e : E) : 0 ≤ mass w F z e := by
    apply sum_nonneg
    intro i _
    split
    · exact hp i
    · exact le_rfl
  rw [split_loss w Y _ _ ht hm, add_eq_left, all_zero _ B D C F z h onto sep,
    sum_eq_zero_iff_of_nonneg (fun e _ => mul_nonneg (nn e) (sq_nonneg _))]
  change _ ↔ ∀ e, mass (centered w Y) F z e = 0
  simp only [mem_univ, forall_const, center_tag w Y F z b hb, mul_eq_zero, sq_eq_zero_iff]
end Bilinear

/-- Two outcomes of an actual binary refinement. -/
def atom (Z : I → Bit) (b : Bit) : ℝ := ∑ i, if Z i = b then w i else 0
theorem atom_add (Z : I → Bit) :
    atom w Z 0 + atom w Z 1 = ∑ i, w i := by
  unfold atom
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  have dich : ∀ b : Bit, b = 0 ∨ b = 1 := by decide
  rcases dich (Z i) with he | he <;> simp [he]

theorem atom_sub (Z : I → Bit) :
    atom w Z 0 - atom w Z 1 = mean w Z := by
  unfold atom mean
  rw [← sum_sub_distrib]
  apply sum_congr rfl
  intro i _
  have dich : ∀ b : Bit, b = 0 ∨ b = 1 := by decide
  rcases dich (Z i) with he | he <;> simp [sign, he]

theorem binary_price (hw : ∑ i, w i = 1) (Z : I → Bit) (b : Bit → ℝ)
    (hb : ∀ k, atom (fun i => w i * sign (Y i)) Z k = atom w Z k * b k) :
    loss w Y - (atom w Z 0 * (1 - b 0 ^ 2) + atom w Z 1 * (1 - b 1 ^ 2)) =
    (mean w (fun i => Y i + Z i) - mean w Y * mean w Z) ^ 2 / loss w Z := by
  have hm := atom_add (fun i => w i * sign (Y i)) Z
  have hn := atom_sub (fun i => w i * sign (Y i)) Z
  rw [hb, hb] at hm hn
  change _ = mean w Y at hm
  have hi : mean w (fun i => Y i + Z i) =
      atom w Z 0 * b 0 - atom w Z 1 * b 1 := by
    rw [hn]
    simp only [mean, sign_add, mul_assoc]
  have hp : atom w Z 0 = 1 - atom w Z 1 := by
    linarith [atom_add w Z]
  unfold loss
  rw [hi, ← hm, ← atom_sub, hp]
  generalize atom w Z 1 = t
  by_cases h : 1 - (1 - t - t) ^ 2 = 0
  · have h0 : t * (1-t) = 0 := by linarith
    rw [h, div_zero]
    rcases mul_eq_zero.mp h0 with ht | ht
    · rw [ht]; ring
    · rw [show t = 1 by linarith]; ring
  · apply (eq_div_iff h).mpr
    ring

theorem transported_mean (x : V) :
    mean w (fun i => B x (z i) + delta B D x (z i)) =
      mean w (fun i => B (D x) (D (z i))) := by
  simp only [delta, ← add_assoc, CharTwo.add_self_eq_zero, zero_add]

theorem transport_price (hw : ∑ i, w i = 1) (x : V) (b : Bit → ℝ)
    (hb : ∀ k, atom (fun i => w i * sign (B x (z i))) (fun i => delta B D x (z i)) k =
      atom w (fun i => delta B D x (z i)) k * b k) :
    loss w (fun i => B x (z i)) -
      (atom w (fun i => delta B D x (z i)) 0 * (1 - b 0 ^ 2) +
       atom w (fun i => delta B D x (z i)) 1 * (1 - b 1 ^ 2)) =
      (mean w (fun i => B (D x) (D (z i))) -
        mean w (fun i => B x (z i)) * mean w (fun i => delta B D x (z i))) ^ 2 /
          loss w (fun i => delta B D x (z i)) := by
  rw [binary_price _ _ hw _ b hb, transported_mean]

#print axioms sign_add
#print axioms sign_sq
#print axioms mismatch
#print axioms compressed
#print axioms pair_loss
#print axioms zero_iff
#print axioms fair_iff
#print axioms split_loss
#print axioms factor
#print axioms signed_factor
#print axioms radical
#print axioms tag
#print axioms ortho
#print axioms all_probes
#print axioms energy
#print axioms orthogonality
#print axioms recover
#print axioms all_zero
#print axioms quarter_after_tag
#print axioms first_turn
#print axioms quarter
#print axioms pairing
#print axioms priced
#print axioms mass_total
#print axioms center_tag
#print axioms compression_drop
#print axioms preserves_iff
#print axioms atom_add
#print axioms atom_sub
#print axioms binary_price
#print axioms transported_mean
#print axioms transport_price
end Marked
