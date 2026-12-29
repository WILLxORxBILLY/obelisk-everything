import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith

/-!
Signed components over arbitrary binary paired groups.
The answer space is finite. The record space need not be finite.
The reference graph is a hypothesis, not a law of occurrence.
-/
set_option autoImplicit false
noncomputable section
namespace Components
open Finset

structure Pairing (V W : Type*) [AddCommGroup V] [AddCommGroup W] where
  double : ∀ s : V, s+s = 0
  B : V → W → Bool
  left : ∀ s t w, B (s+t) w = (B s w ^^ B t w)
  right : ∀ s w u, B s (w+u) = (B s w ^^ B s u)

def sign (e : Bool) : ℝ := if e then -1 else 1

theorem sign_sum (a b : Bool) : sign (a ^^ b) = sign a * sign b := by
  cases a <;> cases b <;> simp [sign]

theorem sign_nonzero (a : Bool) : sign a ≠ 0 := by
  cases a <;> simp [sign]

variable {V W : Type*} [AddCommGroup V] [AddCommGroup W] [Fintype W]
variable (P : Pairing V W) (Y : V → W) (p : V → W → ℝ)

def Fits : Prop :=
  ∀ s t, s ≠ t → P.B (s+t) (Y s + Y t) = true

def mean (s b : V) : ℝ := ∑ w, p s w * sign (P.B b w)

def shifted (s b : V) : ℝ := ∑ w, p s w * sign (P.B b (w + Y s))

def Fixed (s q : V) (d : Bool) : Prop :=
  ∀ w, p s w ≠ 0 → P.B q (w + Y s) = d

theorem shifted_formula (s b : V) :
    shifted P Y p s b = mean P p s b * sign (P.B b (Y s)) := by
  simp only [shifted, mean, P.right, sign_sum, mul_assoc, sum_mul]

omit [Fintype W] in
theorem change_sign (h : Fits P Y) (s b : V) (hb : b ≠ 0) :
    sign (P.B b (Y (s+b))) = -sign (P.B b (Y s)) := by
  have hne : s ≠ s+b := fun e => hb (add_left_cancel (e.symm.trans (add_zero s).symm))
  have eq := h _ _ hne
  rw [← add_assoc, P.double, zero_add, P.right] at eq
  revert eq
  generalize P.B b (Y s) = u
  generalize P.B b (Y (s+b)) = v
  cases u <;> cases v <;> simp [sign]

theorem matching (h : Fits P Y) (s b : V) (hb : b ≠ 0) :
    mean P p (s+b) b = -mean P p s b ↔ shifted P Y p (s+b) b = shifted P Y p s b := by
  rw [shifted_formula, shifted_formula, change_sign P Y h s b hb, mul_neg, ← neg_mul]
  constructor
  · intro e; rw [e, neg_neg]
  · intro e; exact neg_eq_iff_eq_neg.mp (mul_right_cancel₀ (sign_nonzero _) e)

theorem within (s b q : V) (d : Bool) (h : Fixed P Y p s q d) :
    shifted P Y p s (b+q) = shifted P Y p s b * sign d := by
  rw [shifted, shifted, sum_mul]
  apply sum_congr rfl
  intro w _
  by_cases hw : p s w = 0
  · simp [hw]
  · rw [P.left, h w hw, sign_sum, mul_assoc]


theorem fixed_iff (s q : V) (d : Bool) (hp : ∀ w, 0 ≤ p s w) (hm : ∑ w, p s w = 1) :
    shifted P Y p s q = sign d ↔ Fixed P Y p s q d := by
  have le (w : W) (_ : w ∈ (univ : Finset W)) :
      p s w * sign (P.B q (w + Y s)) * sign d ≤ p s w := by
    have hn := hp w
    cases h : P.B q (w + Y s) <;> cases d <;> simp [sign] <;> linarith
  have conv : sign d * sign d = 1 := by cases d <;> simp [sign]
  constructor
  · intro e
    have eq : (∑ w, p s w * sign (P.B q (w + Y s)) * sign d) = ∑ w, p s w := by
      rw [← sum_mul, ← shifted, e, conv, hm]
    intro w hw
    have h := (sum_eq_sum_iff_of_le le).mp eq w (mem_univ w)
    by_contra hn
    have opp : sign (P.B q (w + Y s)) * sign d = -1 := by
      revert hn
      generalize P.B q (w + Y s) = b
      cases b <;> cases d <;> simp [sign]
    rw [mul_assoc, opp, mul_neg_one] at h
    exact hw (neg_eq_self.mp h)
  · intro h
    have tot : ∑ w, p s w * sign (P.B q (w + Y s)) = ∑ w, p s w * sign d := by
      apply sum_congr rfl
      intro w _
      by_cases hw : p s w = 0
      · simp [hw]
      · rw [h w hw]
    rw [shifted, tot, ← sum_mul, hm, one_mul]

theorem unit_iff (s q : V) (hp : ∀ w, 0 ≤ p s w) (hm : ∑ w, p s w = 1) :
    |shifted P Y p s q| = 1 ↔ ∃ d, Fixed P Y p s q d := by
  rw [abs_eq (by exact zero_le_one)]
  constructor
  · rintro (e | e)
    · exact ⟨false, (fixed_iff P Y p s q false hp hm).mp e⟩
    · exact ⟨true, (fixed_iff P Y p s q true hp hm).mp e⟩
  · rintro ⟨d,h⟩
    rw [(fixed_iff P Y p s q d hp hm).mpr h]
    cases d <;> simp [sign]

/-- A path accumulates the Boolean offsets along its edges. -/
inductive Walk : V × V → V × V → Bool → Prop where
  | nil (x : V × V) : Walk x x false
  | edge (s b : V) (hb : b ≠ 0) : Walk (s,b) (s+b,b) false
  | row (s b q : V) (d : Bool) (h : Fixed P Y p s q d) : Walk (s,b) (s,b+q) d
  | join {x y z : V × V} {a b : Bool} (f : Walk x y a) (g : Walk y z b) :
      Walk x z (a ^^ b)

theorem transport (h : Fits P Y)
    (edge : ∀ s b, b ≠ 0 → mean P p (s+b) b = -mean P p s b)
    {x y : V × V} {a : Bool} (path : Walk P Y p x y a) :
    shifted P Y p y.1 y.2 = shifted P Y p x.1 x.2 * sign a := by
  induction path with
  | nil => simp [sign]
  | edge s b hb =>
    simpa [sign] using (matching P Y p h s b hb).mp (edge s b hb)
  | row s b q d hd => exact within P Y p s b q d hd
  | join _ _ u v => rw [v, u, mul_assoc, sign_sum]

theorem twisted_zero (h : Fits P Y)
    (edge : ∀ s b, b ≠ 0 → mean P p (s+b) b = -mean P p s b)
    {x : V × V} (path : Walk P Y p x x true) :
    shifted P Y p x.1 x.2 = 0 := by
  have e := transport P Y p h edge path
  rw [show sign true = -1 from rfl, mul_neg_one] at e
  exact neg_eq_self.mp e.symm


/- Sum cancellation for two distinct characters of the record group. -/
omit [Fintype W] in
theorem orthogonal [Fintype V] [DecidableEq W]
    (sep : ∀ u v, u ≠ v → ∃ q, P.B q u ≠ P.B q v) (u v : W) :
    ∑ b, sign (P.B b u) * sign (P.B b v) = if u = v then (Fintype.card V : ℝ) else 0 := by
  by_cases h : u = v
  · subst v
    have hs (x : Bool) : sign x * sign x = 1 := by cases x <;> simp [sign]
    simp [hs]
  rw [ite_eq_right h]
  obtain ⟨q,hq⟩ := sep u v h
  have hj : sign (P.B q u) * sign (P.B q v) = -1 := by
    revert hq
    generalize P.B q u = i
    generalize P.B q v = j
    cases i <;> cases j <;> simp [sign]
  apply neg_eq_self.mp
  rw [← sum_neg_distrib]
  apply Fintype.sum_equiv (Equiv.addLeft q)
  intro b
  change _ = sign (P.B (q+b) u) * sign (P.B (q+b) v)
  rw [P.left, P.left, sign_sum, sign_sum, mul_mul_mul_comm, hj, neg_one_mul]

/-- The signed component values recover the full row, including zeros. -/
theorem inverse [Fintype V] (sep : ∀ u v, u ≠ v → ∃ q, P.B q u ≠ P.B q v)
    (s : V) (w : W) :
    (∑ b, shifted P Y p s b * sign (P.B b (w + Y s))) =
      p s w * (Fintype.card V : ℝ) := by
  classical
  simp only [shifted, sum_mul, mul_assoc]
  rw [sum_comm]
  simp only [← mul_sum, orthogonal P sep, add_left_inj, mul_ite, mul_zero, Fintype.sum_ite_eq']

#print axioms sign_sum
#print axioms sign_nonzero
#print axioms shifted_formula
#print axioms change_sign
#print axioms matching
#print axioms within
#print axioms fixed_iff
#print axioms unit_iff
#print axioms transport
#print axioms twisted_zero
#print axioms orthogonal
#print axioms inverse
end Components
end
