import Sharp

/-! No direct assignment of local two-bit moves can evade the obstruction.
This statement does not refer to a selected four-input phase. -/
open ObeliskV6.Bridges.QuaternionFourClass ObeliskV6.Cited.PointedMorita
namespace TwistStudy.Context
set_option maxHeartbeats 5000000

def LocalSolution (L R : Side) (T : Triple) :=
  ∃ D : G → G → G → Rec, (∀ p q r, (D p q r).1 = T p q r) ∧ exactPaths L R D

theorem repair_implies_flat (L R : Side) (T : Triple) (h : LocalSolution L R T) :
    Closed T ∧ TrivialOn gmul univ (induced L R T) := by
  obtain ⟨D,hm,he⟩ := h
  have hc : Closed T := by
    intro a b c d
    have e := congrArg Prod.fst (he a b c d)
    simp only [plusR,normal,shear,hm] at e
    exact (by decide : ∀ x y z u v : Bool, (x ^^ y ^^ z) = (u ^^ v) →
      (z ^^ u ^^ y ^^ v ^^ x) = false) _ _ _ _ _ e
  refine ⟨hc,?_⟩
  apply lift _ _ (fun p q r => (D p q r).2)
  intro a b c d _ _ _ _
  have e := congrArg Prod.snd (he a b c d)
  simp only [plusR,normal,shear,hm] at e
  have law : ∀ x y z u v l r : Bool, ((x ^^ r) ^^ y ^^ (z ^^ l)) = (u ^^ v) →
    (l ^^ r) = (z ^^ u ^^ y ^^ v ^^ x) := by decide
  unfold gap delta
  rw [Bool.and_comm (code L a)]
  exact law _ _ _ _ _ _ _ e

theorem no_repair (L R : Side) (X Y : Port) (hc : Complete X Y)
    (t : Rule) (ht : Depends t) (h : code L tt ≠ code R tt) :
    ¬ LocalSolution L R (readThree X Y t) := by
  intro sol
  obtain ⟨cl,hz⟩ := repair_implies_flat _ _ _ sol
  exact ((decision _ _ _ _ hc t cl).2.mpr ⟨ht,h⟩) hz

-- The same memory table changes from solvable to impossible.
theorem same_memory :
    LocalSolution parity parity standard ∧ ¬ LocalSolution quiet parity standard := by
  refine ⟨⟨decorated parity standard,undecorated_memory _ _,
    symmetric_flat parity standard (move_closed _ _ _)⟩,?_⟩
  intro h
  exact (mismatch quiet parity).mpr (by decide) (repair_implies_flat _ _ _ h).2

-- Quantification over arbitrary local rational phases and existence,
-- not just an implication from a candidate correction.
theorem forced (X Y : Port) (hc : Complete X Y) (t : Rule)
    (ht : Depends t) (cl : Closed (readThree X Y t)) (J : Reassociate) :
    (∃ f, Balances quiet parity (readThree X Y t) J f) ∧
    (∀ f, Balances quiet parity (readThree X Y t) J f →
      Blind f ∧ Matches f Circuit.measured ∧ ¬ TrivialOn gmul univ f) ∧
    ¬ LocalSolution quiet parity (readThree X Y t) := by
  refine ⟨?_,?_,no_repair _ _ X Y hc t ht (by decide)⟩
  · refine ⟨fun a b c d => induced quiet parity (readThree X Y t) a b c d +
        difference J a b c d,cl,fun a b c d => ⟨0,?_⟩⟩
    simp only [difference]
    push_cast
    grind
  · intro f h
    have m := (chronological_result _ _ hc _ _ _ h).mpr ht
    rw [Circuit.response_eq]
    exact ⟨(rational_criterion _ _ _ _ hc _ _ _ h).1,m,
      fun hz => controls.2.2 ((restricted_gauge _ _ m univ).mp hz)⟩

#print axioms repair_implies_flat
#print axioms no_repair
#print axioms same_memory
#print axioms forced
end TwistStudy.Context
