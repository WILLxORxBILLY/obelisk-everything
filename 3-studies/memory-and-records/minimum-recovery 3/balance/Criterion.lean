import Fourier
import Cube

/-! From a sign test on edge-containing triples to all compositions.
No rule choosing an outcome of a join is assumed. -/
set_option autoImplicit false
namespace Parity.Table
variable {W : Type} [Fintype W] (B : Parity.Table W)

theorem orth_nonnegative (a b : W) : 0 ≤ ∑ t, B.h a t * B.h b t := by
  by_cases ab : a = b
  · subst b; simp [B.prod_self]
  · exact le_of_eq (B.orth a b ab).symm

theorem silent_test {o a : W} (silent : ∀ t, B.D o t = false) (ne : a ≠ o) :
    (∑ t, B.h a t) = 0 := by
  have eq : (∑ t, B.h a t * B.h o t) = 0 := B.orth a o ne
  have top (t : W) : B.h o t = 1 := by simp [h,silent,sign]
  simpa only [top,mul_one] using eq

theorem neg_distinct {a b c : W} (hv : B.Votes) (neg : B.bias a b c < 0) :
    b ≠ c := by
  rintro rfl
  rw [B.repeated] at neg
  exact (not_lt.mpr (B.nonneg_total hv a)) neg

theorem neg_active {a b c o : W} (silent : ∀ t, B.D o t = false)
    (neg : B.bias a b c < 0) : a ≠ o := by
  rintro rfl
  have top (t : W) : B.h a t = 1 := by simp [h,silent,sign]
  simp only [bias,top,one_mul] at neg
  exact (not_lt.mpr (B.orth_nonnegative b c)) neg

theorem negative_witness {a b c : W} (hv : B.Votes) (neg : B.bias a b c < 0) :
    ∃ w, B.D a w = true ∧ B.D b w = true ∧ B.D c w = true := by
  obtain ⟨o,ho⟩ := B.silence hv a
  have bac : B.bias b a c < 0 := by rw [B.swap]; exact neg
  have cab : B.bias c a b < 0 := by rw [B.swap,B.turn]; exact neg
  obtain ⟨w,wa,wb,wc⟩ := Cube.negative (B.h a) (B.h b) (B.h c) (B.pm a) (B.pm b)
    (B.pm c) (B.silent_test ho (B.neg_active ho neg))
    (B.silent_test ho (B.neg_active ho bac)) (B.silent_test ho (B.neg_active ho cab))
    (B.orth a b (B.neg_distinct hv cab)) (B.orth a c (B.neg_distinct hv bac))
    (B.orth b c (B.neg_distinct hv neg)) neg
  exact ⟨w,(B.on _ _).mp wa,(B.on _ _).mp wb,(B.on _ _).mp wc⟩

theorem same_bias {a b x y : W} (same : Spread.SameDifference B.D a b x y) (c : W) :
    B.bias a b c = B.bias x y c := by
  have bit (p q : Bool) : sign p * sign q = sign (xor p q) := by
    cases p <;> cases q <;> decide
  unfold Spread.SameDifference at same
  simp only [bias,h,bit,same]

/-- The Edge Parity Theorem. The triples not containing an edge
inherit the inequality. -/
theorem all_triples (hv : B.Votes) (a b c : W) : 0 ≤ B.bias a b c := by
  by_contra! neg
  apply Spread.no_common B.sym (B.edges hv) _ (B.negative_witness hv neg)
  intro x y same
  apply Bool.eq_false_iff.mpr
  intro edge
  rw [B.same_bias same,B.turn] at neg
  exact (not_lt.mpr (hv _ _ edge y)) neg

theorem unique_composition (hv : B.Votes) (a b : W) :
    ∃! c, Spread.Represents B.D a b c := by
  obtain ⟨o,ho⟩ := B.silence hv a
  exact (B.row_test ho a b).mp (B.all_triples hv a b)

theorem criterion : B.Votes ↔ B.Closed := by
  constructor
  · exact fun hv a b => (B.unique_composition hv a b).exists
  · intro closed a b _ c
    obtain ⟨z,hz⟩ := closed a b
    have eq := B.exact_signs.mp hz
    unfold bias
    simp_rw [eq]
    exact B.orth_nonnegative z c

end Parity.Table
#print axioms Parity.Table.negative_witness
#print axioms Parity.Table.all_triples
#print axioms Parity.Table.unique_composition
#print axioms Parity.Table.criterion
