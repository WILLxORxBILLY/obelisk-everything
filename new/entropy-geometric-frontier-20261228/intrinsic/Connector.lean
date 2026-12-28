import Loss
import Support

/-! A uniform word fibre preserving all admitted row scores satisfies
    the packing hypotheses at every center. -/

set_option autoImplicit false
noncomputable section
open Finset PacketLoss

namespace PacketSupport
variable {k : ℕ}

def sign (b : Bool) : ℝ := if b then -1 else 1

private theorem sqSign (b : Bool) : sign b ^ 2 = 1 := by
  cases b <;> norm_num [sign]

def fibreLaw (s : Finset (Word k)) (h : s.Nonempty) : Law (Fin k) (Word k) where
  p y := if y ∈ s then 1 / (s.card:ℝ) else 0
  mass := by
    have hc : (s.card:ℝ) ≠ 0 := by exact_mod_cast (card_pos.mpr h).ne'
    rw [← sum_filter]
    simp [nsmul_eq_mul, hc]
  pos y := by split <;> positivity
  e i y := sign (y i)
  unitSq i y := sqSign _

private def orient (μ : Law (Fin k) (Word k)) (x : Word k) : Law (Fin k) (Word k) :=
  { μ with
    e := fun i y => sign (x i) * μ.e i y
    unitSq := by intro i y; rw [mul_pow, sqSign, μ.unitSq, one_mul] }

private theorem flipped (μ : Law (Fin k) (Word k)) (h : μ.Invisible) (x : Word k) :
    (orient μ x).Invisible := by
  constructor
  · intro i
    change μ.E (fun y => sign (x i) * μ.e i y) = 0
    rw [μ.scale, h.single, mul_zero]
  · intro i j hij
    change μ.E (fun y => sign (x i) * μ.e i y * (sign (x j) * μ.e j y)) = 0
    simp_rw [mul_mul_mul_comm (sign (x i)) _ (sign (x j))]
    rw [μ.scale, h.pair i j hij, mul_zero]
  · intro i j a b ij ia ib ja jb ab
    change μ.E (fun y => sign (x i) * μ.e i y * (sign (x j) * μ.e j y) *
      (sign (x a) * μ.e a y) * (sign (x b) * μ.e b y)) = 0
    have eq (y : Word k) :
        sign (x i) * μ.e i y * (sign (x j) * μ.e j y) *
        (sign (x a) * μ.e a y) * (sign (x b) * μ.e b y) =
        (sign (x i) * sign (x j) * sign (x a) * sign (x b)) *
        (μ.e i y * μ.e j y * μ.e a y * μ.e b y) := by ring
    simp_rw [eq]
    rw [μ.scale, h.four i j a b ij ia ib ja jb ab, mul_zero]

private theorem orientedSum (s : Finset (Word k)) (h : s.Nonempty) (x y : Word k) :
    (orient (fibreLaw s h) x).T univ y = (corr x y : ℝ) := by
  change (∑ i, sign (x i) * sign (y i)) = _
  have eq (a b : Bool) : sign a * sign b = 1 - 2 * (if a ≠ b then 1 else 0 : ℝ) := by
    cases a <;> cases b <;> norm_num [sign]
  simp_rw [eq]
  rw [sum_sub_distrib, ← mul_sum, ← sum_filter]
  simp [corr, nsmul_eq_mul]

private theorem unaverage (s : Finset (Word k)) (h : s.Nonempty) (x : Word k) (n : ℕ)
    (a : ℤ) (e : (fibreLaw s h).E (fun y => (corr x y : ℝ)^n) = (a : ℝ)) :
    ∑ y ∈ s, corr x y ^ n = (s.card:ℤ) * a := by
  have hc : (s.card:ℝ) ≠ 0 := by exact_mod_cast (card_pos.mpr h).ne'
  change (∑ y, (if y ∈ s then 1 / (s.card:ℝ) else 0) * (corr x y : ℝ)^n) = (a:ℝ) at e
  simp only [ite_mul, zero_mul, ← sum_filter, filter_mem_eq_inter, univ_inter,
    ← mul_sum, one_div] at e
  have ha := congrArg (fun t => (s.card:ℝ) * t) e
  simp only [← mul_assoc, mul_inv_cancel₀ hc, one_mul] at ha
  exact_mod_cast ha

theorem tested_of_invisible (s : Finset (Word k)) (h : s.Nonempty)
    (hi : (fibreLaw s h).Invisible) : Tested s := by
  have hm (x : Word k) := ((orient (fibreLaw s h) x).moments
    (flipped _ hi x) univ).2
  constructor
  · intro x _
    apply unaverage s h x
    have e := (hm x).1
    change (fibreLaw s h).E (fun y => (orient (fibreLaw s h) x).T univ y ^ 2) = _ at e
    simpa only [orientedSum, card_univ, Fintype.card_fin, Int.cast_natCast] using e
  · intro x _
    apply unaverage s h x
    have e := (hm x).2
    change (fibreLaw s h).E (fun y => (orient (fibreLaw s h) x).T univ y ^ 4) = _ at e
    simp only [orientedSum, card_univ, Fintype.card_fin] at e
    push_cast
    exact e

variable {R : Type} [DecidableEq R]

/-- On every nonempty record fibre, condition the uniform law on words.
    The same admitted tests are used on each fibre. -/
def PreservesLoss (r : Word k → R) (menu : Law.Row (Fin k) → Prop) : Prop :=
  ∀ v, ∀ h : (univ.filter fun x => r x = v).Nonempty,
    let μ := fibreLaw _ h
    ∀ row, menu row → μ.E (μ.raw row) = Law.fair row

theorem allTested_of_loss {r : Word k → R} {menu : Law.Row (Fin k) → Prop}
    (rich : Law.TestRich menu) (loss : PreservesLoss r menu) : AllTested r := by
  intro v
  by_cases h : (univ.filter fun x => r x = v).Nonempty
  · exact tested_of_invisible _ h (((fibreLaw _ h).row_iff rich).mp (loss v h))
  · constructor <;> intro x hx <;> exact (h ⟨x,hx⟩).elim

theorem forced_of_loss {M A F B : ℕ} (r : Word 12 → R) (p : R → Bool)
    {menu : Law.Row (Fin 12) → Prop}
    (rich : Law.TestRich menu) (loss : PreservesLoss r menu)
    (total : M = 286 + (univ.image r).card)
    (switch : F = ((univ.image r).filter fun i => p i = true).card)
    (partition : M = A + 2*B + F) (fp : 0 < F)
    (cap : 64*F ≤ 3*M) (shell : Counted.Shell M A F) :
    M = 294 ∧ F = 8 ∧ A = 252 ∧ B = 17 ∧
    (univ.image r).card = 8 ∧ ∀ x, p (r x) = true :=
  forced r p (allTested_of_loss rich loss) total switch partition fp cap shell

#print axioms tested_of_invisible
#print axioms allTested_of_loss
#print axioms forced_of_loss
end PacketSupport
