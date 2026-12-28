import Criterion

/-! A sign-blind threshold. Everything is scaled by the number of probes,
so the computations and all strict inequalities are over the integers. -/
set_option autoImplicit false
namespace Parity.Table
open Finset
variable {W : Type} [Fintype W] (B : Parity.Table W)

def phase (a b c t : W) := B.h a t * B.h b t * B.h c t
def mass (a b : W) := ∑ c, |B.bias a b c|
def Line (a b : W) := ∃ c, ∀ t u, B.phase a b c t = B.phase a b c u
def Light := ∀ a b, B.D a b = true → B.mass a b < 2 * (Fintype.card W : ℤ)

theorem phase_pm (a b c t : W) : B.phase a b c t = 1 ∨ B.phase a b c t = -1 := by
  unfold phase
  rcases B.pm a t with ea|ea <;> rcases B.pm b t with eb|eb <;>
    rcases B.pm c t with ec|ec <;> simp [ea,eb,ec]

theorem product_square (a b t : W) : B.h a t * B.h b t * (B.h a t * B.h b t) = 1 := by
  rcases B.pm a t with ea|ea <;> rcases B.pm b t with eb|eb <;> simp [ea,eb]

theorem aligned (a b t : W) :
    ∑ c, B.bias a b c * B.phase a b c t = (Fintype.card W : ℤ) := by
  have eq (c : W) : B.bias a b c * B.phase a b c t =
      B.bias a b c * B.h c t * (B.h a t * B.h b t) := by unfold phase; ring
  simp_rw [eq]
  rw [← Finset.sum_mul,B.expansion,mul_assoc,B.product_square,mul_one]

theorem energy (a b : W) :
    (∑ c, |B.bias a b c| * |B.bias a b c|) =
      (Fintype.card W : ℤ) * (Fintype.card W : ℤ) := by
  have row (c : W) : |B.bias a b c| * |B.bias a b c| =
      ∑ t, B.bias a b c * B.phase a b c t := by
    rw [← Finset.mul_sum,show (∑ t, B.phase a b c t) = B.bias a b c from rfl]
    rcases le_total (B.bias a b c) 0 with h|h
    · rw [abs_of_nonpos h,neg_mul_neg]
    · rw [abs_of_nonneg h]
  simp_rw [row]
  rw [Finset.sum_comm]
  simp [B.aligned]

theorem loss (a b t : W) :
    (∑ c, (|B.bias a b c| - B.bias a b c * B.phase a b c t)) =
    B.mass a b - (Fintype.card W : ℤ) := by
  rw [Finset.sum_sub_distrib,B.aligned]; rfl

theorem nonneg_loss (a b c t : W) :
    0 ≤ |B.bias a b c| - B.bias a b c * B.phase a b c t := by
  rcases B.phase_pm a b c t with h|h
  · rw [h,mul_one]; exact sub_nonneg.mpr (le_abs_self _)
  · rw [h,mul_neg_one]; exact sub_nonneg.mpr (neg_le_abs _)

theorem phase_both {a b : W} (missing : ¬ B.Line a b) (c : W) :
    (∃ t, B.phase a b c t = 1) ∧ ∃ t, B.phase a b c t = -1 := by
  constructor
  · by_contra! none
    exact missing ⟨c,fun t u => ((B.phase_pm a b c t).resolve_left (none t)).trans
      ((B.phase_pm a b c u).resolve_left (none u)).symm⟩
  · by_contra! none
    exact missing ⟨c,fun t u => ((B.phase_pm a b c t).resolve_right (none t)).trans
      ((B.phase_pm a b c u).resolve_right (none u)).symm⟩

theorem ceiling {a b : W} (missing : ¬ B.Line a b) (c : W) :
    2 * |B.bias a b c| ≤ B.mass a b - (Fintype.card W : ℤ) := by
  have bound (t : W) : |B.bias a b c| - B.bias a b c * B.phase a b c t ≤
      B.mass a b - (Fintype.card W : ℤ) := by
    rw [← B.loss a b t]
    exact Finset.single_le_sum (f := fun k => |B.bias a b k| - B.bias a b k * B.phase a b k t)
      (fun k _ => B.nonneg_loss a b k t) (mem_univ c)
  obtain ⟨⟨u,eu⟩,⟨v,ev⟩⟩ := B.phase_both missing c
  rcases le_total (B.bias a b c) 0 with h|h
  · have p := bound u; rw [eu,abs_of_nonpos h] at p; rw [abs_of_nonpos h]; linarith
  · have p := bound v; rw [ev,abs_of_nonneg h] at p; rw [abs_of_nonneg h]; linarith

theorem mass_nonneg (a b : W) : 0 ≤ B.mass a b :=
  Finset.sum_nonneg fun _ _ => abs_nonneg _

/-- First Gap Theorem. Even a negated representative is excluded by
the premise. The conclusion needs neither a silent row nor signed votes. -/
theorem first_gap {a b : W} (missing : ¬ B.Line a b) :
    2 * (Fintype.card W : ℤ) ≤ B.mass a b := by
  have s := Finset.sum_le_sum (s := univ) fun c _ =>
    mul_le_mul_of_nonneg_right (B.ceiling missing c) (abs_nonneg (B.bias a b c))
  simp only [mul_assoc,← Finset.mul_sum,B.energy] at s
  change 2 * ((Fintype.card W : ℤ) * Fintype.card W) ≤
    (B.mass a b - Fintype.card W) * B.mass a b at s
  have n : 0 < (Fintype.card W : ℤ) := by
    exact_mod_cast Fintype.card_pos_iff.mpr ⟨a⟩
  by_contra! no
  have h := mul_pos (sub_pos.mpr no) (add_pos_of_nonneg_of_pos (B.mass_nonneg a b) n)
  linarith

theorem coefficient_on_line {a b c : W}
    (hc : ∀ t u, B.phase a b c t = B.phase a b c u) (d : W) (ne : d ≠ c) :
    B.bias a b d = 0 := by
  have product (t : W) : B.h a t * B.h b t = B.phase a b c a * B.h c t := by
    rw [← hc t a,phase,mul_assoc,B.prod_self,mul_one]
  unfold bias
  simp_rw [product,mul_assoc]
  rw [← Finset.mul_sum,show (∑ t, B.h c t * B.h d t) = 0 from B.orth _ _ ne.symm,mul_zero]

theorem mass_on_line {a b : W} (hb : B.Line a b) :
    B.mass a b = (Fintype.card W : ℤ) := by
  obtain ⟨c,hc⟩ := hb
  unfold mass
  rw [Finset.sum_eq_single c]
  · have eq : B.bias a b c = (Fintype.card W : ℤ) * B.phase a b c a := by
      change ∑ t, B.phase a b c t = _
      rw [Finset.sum_congr rfl (fun t _ => hc t a)]
      simp
    rcases B.phase_pm a b c a with e|e <;> simp [eq,e]
  · intro d _ ne
    rw [B.coefficient_on_line hc d ne,abs_zero]
  · simp

end Parity.Table
#print axioms Parity.Table.energy
#print axioms Parity.Table.ceiling
#print axioms Parity.Table.first_gap
#print axioms Parity.Table.mass_on_line
