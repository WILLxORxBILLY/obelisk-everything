import Gap

/-! No parity direction is supplied. Every positive comparison is
tested with an absolute sum. The diagonal fixes the final orientation. -/
set_option autoImplicit false
namespace Parity.Table
open Finset
variable {W : Type} [Fintype W] (B : Parity.Table W)

theorem light_line (test : B.Light) {a b : W} (edge : B.D a b = true) :
    B.Line a b := by
  by_contra no
  exact (not_le.mpr (test a b edge)) (B.first_gap no)

theorem active_balanced (test : B.Light) {a b : W} (edge : B.D a b = true) :
    B.total a = 0 := by
  obtain ⟨c,hc⟩ := B.light_line test edge
  have ne : b ≠ c := by
    rintro rfl
    have eq := hc b a
    simp only [phase,mul_assoc,B.prod_self,mul_one] at eq
    simp [h,sign,B.diag,edge] at eq
  rw [← B.repeated a b]
  exact B.coefficient_on_line hc _ ne

/-- The origin is forced by an absolute-value test on edges only. -/
theorem light_silence (test : B.Light) (base : W) :
    ∃ o, ∀ t, B.D o t = false := by
  by_contra! no
  have s (a : W) : B.total a = 0 := by
    obtain ⟨b,hb⟩ := no a
    exact B.active_balanced test (Bool.eq_true_of_not_eq_false hb)
  have totals := B.totals base
  have n : 0 < (Fintype.card W : ℤ) := by
    exact_mod_cast Fintype.card_pos_iff.mpr ⟨base⟩
  simp only [s,zero_mul,Finset.sum_const_zero] at totals
  linarith

theorem oriented {a b o : W} (e : ∀ t, B.D o t = false) (line : B.Line a b) :
    ∃ c, Spread.Represents B.D a b c := by
  obtain ⟨c,hc⟩ := line
  have one (x : W) : B.h x o = 1 := by simp [h,sign,B.sym x o,e]
  refine ⟨c,B.exact_signs.mpr fun t => ?_⟩
  have ht := hc t o
  rw [phase,phase,one,one,one,one_mul,one_mul] at ht
  calc
    _ = B.h a t * B.h b t * B.h c t * B.h c t := by
      rw [mul_assoc,B.prod_self,mul_one]
    _ = _ := by rw [ht,one_mul]

theorem mass_of_rep {a b c : W} (rep : Spread.Represents B.D a b c) :
    B.mass a b = (Fintype.card W : ℤ) := by
  apply B.mass_on_line
  refine ⟨c,fun t u => ?_⟩
  simp only [phase,B.exact_signs.mp rep,B.prod_self]

theorem sign_free_votes (test : B.Light) : B.Votes := by
  intro a b edge k
  obtain ⟨o,ho⟩ := B.light_silence test a
  obtain ⟨c,rep⟩ := B.oriented ho (B.light_line test edge)
  unfold bias
  simp_rw [B.exact_signs.mp rep]
  exact B.orth_nonnegative c k

/-- The Sign-Free Threshold Theorem. Uniformly less than twice the
number of probes on positive pairs is necessary and sufficient. -/
theorem threshold : B.Light ↔ B.Closed := by
  constructor
  · exact fun test => B.criterion.mp (B.sign_free_votes test)
  · intro closed a b _
    obtain ⟨c,rep⟩ := closed a b
    rw [B.mass_of_rep rep]
    have n : 0 < (Fintype.card W : ℤ) := by
      exact_mod_cast Fintype.card_pos_iff.mpr ⟨a⟩
    linarith

theorem recovery (test : B.Light) (a b : W) :
    ∃! c, Spread.Represents B.D a b c :=
  B.unique_composition (B.sign_free_votes test) a b

theorem local_test {o : W} (silent : ∀ t, B.D o t = false) (a b : W) :
    B.mass a b < 2 * (Fintype.card W : ℤ) ↔ ∃ c, Spread.Represents B.D a b c := by
  constructor
  · intro hm
    exact B.oriented silent (by by_contra no; exact (not_le.mpr hm) (B.first_gap no))
  · rintro ⟨c,rep⟩
    rw [B.mass_of_rep rep]
    have n : 0 < (Fintype.card W : ℤ) := by
      exact_mod_cast Fintype.card_pos_iff.mpr ⟨a⟩
    linarith

end Parity.Table
#print axioms Parity.Table.active_balanced
#print axioms Parity.Table.light_silence
#print axioms Parity.Table.sign_free_votes
#print axioms Parity.Table.threshold
#print axioms Parity.Table.recovery
#print axioms Parity.Table.local_test
