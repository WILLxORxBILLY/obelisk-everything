import Mathlib

/-! Issue 425 bounded core retained as auxiliary mathematics. Issue 439 adds
    ActivationCompatible for current MODEL M1-M4; old report/zero witnesses
    without that predicate are not current operative-model certificates.
    This is scalar readout algebra plus a retained finite adoption record, not
    a claim that a mean was selected by the author or that V is a gap derivative.
    Axiom identity is an invocation parameter, never an evolved scalar.
-/
namespace ThreeLayer

abbrev L2 := { x : ℝ // 0 ≤ x ∧ x ≤ 1 }
/-- This alias is only the signed readout component of conceptual L3.
    The governing transition is separately specified in Dynamics.lean. -/
abbrev L3 := { x : ℝ // -1 ≤ x ∧ x ≤ 1 }

def V (a : L2) (d : L3) : ℝ := a.val * d.val

structure Context (Axiom Receptor : Type*) where
  axiomId : Axiom
  tenet : Receptor → Prop

def Operative (c : Context A R) : Prop := ∃ r, c.tenet r
noncomputable def L1 (c : Context A R) : Bool := @decide (Operative c) (Classical.propDecidable _)

theorem L1_iff (c : Context A R) : L1 c = true ↔ Operative c := by
  classical
  simp [L1]

/-- An invocation history has a single identity parameter. Only tenet evidence
    varies here; nothing equates the parameter to truth or physical existence. -/
def contextAt (axiomId : A) (tenet : T → R → Prop) (t : T) : Context A R :=
  ⟨axiomId, tenet t⟩

theorem identity_immutable (axiomId : A) (tenet : T → R → Prop) (s t : T) :
    (contextAt axiomId tenet s).axiomId = (contextAt axiomId tenet t).axiomId := rfl

inductive Report (A : Type*) where
  | absent (reason : String)
  | inoperative (axiomId : A)
  | unsigned (axiomId : A) (reason : String)
  | measured (axiomId : A) (adoption : L2) (dynamics : L3) (causes : List String)

/-- A numeric V exists only inside the measured constructor. -/
def Report.numeric : Report A → Option ℝ
  | .measured _ a d _ => some (V a d)
  | _ => none

noncomputable def report (c : Option (Context A R))
    (adoption : Option L2) (dynamics : Option L3) : Report A := by
  classical
  exact match c with
  | none => .absent "no selected axiom"
  | some c => if Operative c then
      match adoption, dynamics with
      | some a, some d => .measured c.axiomId a d []
      | _, _ => .unsigned c.axiomId "required readout unavailable"
    else .inoperative c.axiomId

theorem absent_unscored (a : Option L2) (d : Option L3) :
    (report (none : Option (Context A R)) a d).numeric = none := rfl

theorem inoperative_unscored (c : Context A R) (h : ¬ Operative c)
    (a : Option L2) (d : Option L3) :
    report (some c) a d = .inoperative c.axiomId := by
  simp [report, h]

theorem operative_measured_chain (c : Context A R) (h : Operative c)
    (a : L2) (d : L3) :
    (report (some c) (some a) (some d)).numeric = some (a.val * d.val) := by
  simp [report, h, Report.numeric, V]

theorem missing_dynamics_unscored (c : Context A R) (h : Operative c)
    (a : L2) : (report (some c) (some a) none).numeric = none := by
  simp [report, h, Report.numeric]

theorem missing_adoption_unscored (c : Context A R) (h : Operative c)
    (d : L3) : (report (some c) none (some d)).numeric = none := by
  simp [report, h, Report.numeric]

theorem inoperative_not_measured (axiomId : A) (a : L2) (d : L3)
    (causes : List String) : Report.inoperative axiomId ≠ .measured axiomId a d causes := by
  intro h
  cases h

theorem absent_not_inoperative (axiomId : A) (reason : String) :
    Report.absent reason ≠ Report.inoperative axiomId := by
  intro h
  cases h

theorem product_bounds (a : L2) (d : L3) : -1 ≤ V a d ∧ V a d ≤ 1 := by
  rcases a.property with ⟨ha0, ha1⟩
  rcases d.property with ⟨hd0, hd1⟩
  have hlow := mul_nonneg ha0 (show 0 ≤ d.val + 1 by linarith)
  have hupp := mul_nonneg ha0 (show 0 ≤ 1 - d.val by linarith)
  dsimp [V]
  constructor <;> nlinarith

theorem product_abs_bound (a : L2) (d : L3) : |V a d| ≤ 1 :=
  abs_le.mpr (product_bounds a d)

theorem positive_adoption_sign (a : L2) (d : L3) (ha : 0 < a.val) :
    (0 < V a d ↔ 0 < d.val) ∧ (V a d < 0 ↔ d.val < 0) ∧
    (V a d = 0 ↔ d.val = 0) := by
  dsimp [V]
  constructor
  · exact mul_pos_iff_of_pos_left ha
  constructor
  · rw [mul_neg_iff]
    simp [ha, not_lt.mpr ha.le]
  · exact (mul_eq_zero).trans (or_iff_right (ne_of_gt ha))

theorem measured_zero_causes (a : L2) (d : L3) :
    V a d = 0 ↔ a.val = 0 ∨ d.val = 0 := mul_eq_zero

theorem stronger_adoption_more_negative (a b : L2) (d : L3)
    (hab : a.val < b.val) (hd : d.val < 0) : V b d < V a d :=
  mul_lt_mul_of_neg_right hab hd

/-- Full finite records retain IDs through Fin2, individual bounded scores,
    co-adoption of two discrete beliefs, and pair relationships. These records
    remain present even when a selected readout is a weighted mean. -/
structure Adoption2 where
  score : Fin 2 → L2
  coadopts : Fin 2 → Fin 2 → Bool
  related : Fin 2 → Fin 2 → Bool

def weightedValue (D : Adoption2) (w : ℝ) : ℝ :=
  w * (D.score 0).val + (1 - w) * (D.score 1).val

theorem weighted_bounds (D : Adoption2) (w : ℝ) (hw0 : 0 ≤ w) (hw1 : w ≤ 1) :
    0 ≤ weightedValue D w ∧ weightedValue D w ≤ 1 := by
  have h0 := (D.score 0).property
  have h1 := (D.score 1).property
  have hn : 0 ≤ 1 - w := by linarith
  have ha := mul_nonneg hw0 h0.1
  have hb := mul_nonneg hn h1.1
  have hc := mul_nonneg hw0 (show 0 ≤ 1 - (D.score 0).val by linarith)
  have hd := mul_nonneg hn (show 0 ≤ 1 - (D.score 1).val by linarith)
  dsimp [weightedValue]
  constructor <;> nlinarith

def weightedReadout (D : Adoption2) (w : ℝ) (hw0 : 0 ≤ w) (hw1 : w ≤ 1) : L2 :=
  ⟨weightedValue D w, weighted_bounds D w hw0 hw1⟩

/-- Extra bridge, not a definition of all adoption instruments: all conscious
    receptors are exactly the two sampled people; positive scores iff Tenet;
    both weights strictly positive. Then operative zero cannot occur. -/
theorem operative_implies_positive_weighted_mean (c : Context A (Fin 2))
    (D : Adoption2) (w : ℝ) (hw0 : 0 < w) (hw1 : w < 1)
    (bridge : ∀ i, c.tenet i ↔ 0 < (D.score i).val)
    (hop : Operative c) : 0 < weightedValue D w := by
  obtain ⟨i, hi⟩ := hop
  have hip := (bridge i).mp hi
  have ha := mul_nonneg hw0.le (D.score 0).property.1
  have hb := mul_nonneg (show 0 ≤ 1 - w by linarith) (D.score 1).property.1
  fin_cases i
  · change 0 < (D.score 0).val at hip
    have hp := mul_pos hw0 hip
    dsimp [weightedValue]
    linarith
  · change 0 < (D.score 1).val at hip
    have hp := mul_pos (show 0 < 1 - w by linarith) hip
    dsimp [weightedValue]
    linarith

theorem operative_zero_bridge_incompatible (c : Context A (Fin 2))
    (D : Adoption2) (w : ℝ) (hw0 : 0 < w) (hw1 : w < 1)
    (bridge : ∀ i, c.tenet i ↔ 0 < (D.score i).val)
    (hop : Operative c) (hz : weightedValue D w = 0) : False := by
  have hp := operative_implies_positive_weighted_mean c D w hw0 hw1 bridge hop
  linarith

/-- Nontrivial finite witness: one adopting receptor, one not; opposite
    co-adoption patterns and nonempty relationship data retained. -/
def halfPopulation : Adoption2 where
  score := fun i => if i = 0 then ⟨1, by norm_num⟩ else ⟨0, by norm_num⟩
  coadopts := fun i b => decide (i = b)
  related := fun i j => decide (i ≠ j)

def activeContext : Context String (Fin 2) := ⟨"fixed A", fun i => i = 0⟩
def inactiveContext : Context String (Fin 2) := ⟨"fixed A", fun _ => False⟩
def zeroAdoption : L2 := ⟨0, by norm_num⟩
noncomputable def highAdoption : L2 := ⟨3/4, by norm_num⟩
noncomputable def negativeDynamics : L3 := ⟨-1/2, by norm_num⟩
noncomputable def positiveDynamics : L3 := ⟨1/2, by norm_num⟩

theorem active_witness : Operative activeContext := ⟨0, rfl⟩
theorem inactive_witness : ¬ Operative inactiveContext := by
  rintro ⟨i, hi⟩
  exact hi

theorem finite_population_witness :
    weightedValue halfPopulation (1/2) = 1/2 ∧
    halfPopulation.coadopts 0 0 = true ∧
    halfPopulation.coadopts 0 1 = false ∧
    halfPopulation.related 0 1 = true := by
  norm_num [weightedValue, halfPopulation]

theorem high_adoption_signed_witness :
    V highAdoption negativeDynamics = -3/8 ∧
    V highAdoption positiveDynamics = 3/8 := by
  norm_num [V, highAdoption, negativeDynamics, positiveDynamics]

theorem zero_missing_is_not_zero :
    (report (some activeContext) (some zeroAdoption) none).numeric = none ∧
    (report (some activeContext) (some zeroAdoption) (some negativeDynamics)).numeric = some 0 := by
  constructor
  · exact missing_dynamics_unscored activeContext active_witness zeroAdoption
  · rw [operative_measured_chain activeContext active_witness]
    norm_num [zeroAdoption, negativeDynamics]

/-- Current system interface; individual scores may still be zero.
    The available system readout must match operativity, regardless of statistic. -/
def ActivationCompatible (c : Context A R) (a : L2) : Prop :=
  Operative c ↔ 0 < a.val

theorem current_operative_positive (c : Context A R) (a : L2)
    (bridge : ActivationCompatible c a) (hop : Operative c) : 0 < a.val :=
  bridge.mp hop

theorem current_zero_inoperative (c : Context A R) (a : L2)
    (bridge : ActivationCompatible c a) (hz : a.val = 0) : ¬ Operative c := by
  intro hop
  have hp := bridge.mp hop
  rw [hz] at hp
  exact (lt_irrefl 0) hp

theorem current_measured_zero_iff (c : Context A R) (a : L2) (d : L3)
    (bridge : ActivationCompatible c a) (hop : Operative c) :
    V a d = 0 ↔ d.val = 0 :=
  (positive_adoption_sign a d (bridge.mp hop)).2.2

theorem historical_operative_zero_not_current :
    ¬ ActivationCompatible activeContext zeroAdoption := by
  intro bridge
  exact current_zero_inoperative activeContext zeroAdoption bridge rfl active_witness

theorem current_persistent_zero_product (a : ℝ → L2) (n : ℝ → L3)
    (zero : ∀ t, (n t).val = 0) : ∀ t, V (a t) (n t) = 0 := by
  intro t
  simp [V, zero t]

#print axioms current_operative_positive
#print axioms current_zero_inoperative
#print axioms current_measured_zero_iff
#print axioms historical_operative_zero_not_current
#print axioms current_persistent_zero_product

#print axioms identity_immutable
#print axioms L1_iff
#print axioms absent_unscored
#print axioms inoperative_unscored
#print axioms operative_measured_chain
#print axioms missing_dynamics_unscored
#print axioms missing_adoption_unscored
#print axioms inoperative_not_measured
#print axioms absent_not_inoperative
#print axioms product_bounds
#print axioms product_abs_bound
#print axioms positive_adoption_sign
#print axioms measured_zero_causes
#print axioms stronger_adoption_more_negative
#print axioms weighted_bounds
#print axioms operative_implies_positive_weighted_mean
#print axioms operative_zero_bridge_incompatible
#print axioms active_witness
#print axioms inactive_witness
#print axioms finite_population_witness
#print axioms high_adoption_signed_witness
#print axioms zero_missing_is_not_zero

end ThreeLayer
