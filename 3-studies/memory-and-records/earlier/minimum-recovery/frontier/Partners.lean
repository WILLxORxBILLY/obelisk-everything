import Dissent
import Orthogonal

/-! Counts of nonzero four-way correlations are unchanged by switching.
The local certificate asks only how many probes depart from a tie. -/
set_option autoImplicit false
namespace Parity.Table
open Finset
variable {W : Type} [Fintype W] (B : Parity.Table W)

def alternatives (r a b : W) := univ.filter (fun c => B.fourth a b c r ≠ 0)
def partners (r a : W) := ∀ b, (B.alternatives r a b).card < 4

theorem alternatives_eq (r a b : W) :
    B.alternatives r a b = (B.based r).support a b := by
  ext c
  simp only [alternatives,support,Finset.mem_filter,Finset.mem_univ,true_and,B.based_bias]
  rcases B.pm a r with x|x <;> rcases B.pm b r with y|y <;>
    rcases B.pm c r with z|z <;> simp [x,y,z]

theorem triple_test (r a b : W) :
    (B.alternatives r a b).card < 4 ↔ ∃ c, Anchor.Ternary B.D a b r c := by
  rw [B.alternatives_eq]
  let A := B.based r
  have conv (c : W) : Spread.Represents A.D a b c ↔ Anchor.Ternary B.D a b r c :=
    Anchor.binary_iff B.D B.sym r (B.diag r) a b c
  have ho : ∀ t, A.D r t = false := B.based_silent r
  constructor
  · intro few
    have less : A.mass a b < 2 * (Fintype.card W : ℤ) :=
      lt_of_not_ge (fun h => (not_le.mpr few) (A.width_four h))
    obtain ⟨c,hc⟩ := (A.local_test ho a b).mp less
    exact ⟨c,(conv c).mp hc⟩
  · rintro ⟨c,hc⟩
    have rep := (conv c).mpr hc
    have constant (t u : W) : A.phase a b c t = A.phase a b c u := by
      simp only [phase,A.exact_signs.mp rep,A.prod_self]
    have sub : A.support a b ⊆ {c} := by
      intro i h
      by_contra miss
      have ne : i ≠ c := fun e => miss (by simp [e])
      exact (mem_filter.mp h).2 (A.coefficient_on_line constant i ne)
    have le := Finset.card_le_card sub
    rw [Finset.card_singleton] at le
    change (A.support a b).card < 4
    omega

theorem partners_iff (r a : W) :
    B.partners r a ↔ ∀ b, ∃ c, Anchor.Ternary B.D a b r c :=
  forall_congr' fun b => B.triple_test r a b

theorem triple_recovery (r : W) (test : ∀ a b, Anchor.Triangle B.D a b r = true →
    (B.alternatives r a b).card < 4) (x y z : W) :
    ∃! c, Anchor.Ternary B.D x y z c := by
  apply B.ternary_recovery r _ x y z
  intro a b edge
  have few := test a b edge
  rw [B.alternatives_eq] at few
  exact lt_of_not_ge (fun h => (not_le.mpr few) ((B.based r).width_four h))

end Parity.Table
#print axioms Parity.Table.alternatives_eq
#print axioms Parity.Table.triple_test
#print axioms Parity.Table.partners_iff
#print axioms Parity.Table.triple_recovery
