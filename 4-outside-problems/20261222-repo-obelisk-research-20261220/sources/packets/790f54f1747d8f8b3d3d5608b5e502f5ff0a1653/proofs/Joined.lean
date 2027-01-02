import Dynamics
import Semantics

/-! Added conditional structural construction, not an author-selected instrument.
All semantic objects use the SAME p/n/r tokens as the retained population.
The law uses a control; the observation is separately recovered from its step.
-/
namespace Joined
open ThreeLayer ObeliskGeometry SemanticsCertificate
open SemanticsCertificate.Belief

/-- Entire participant/belief association, including compatible joint adoption. -/
def holds (i : Fin 2) : Finset Belief := if i = 0 then {p,r} else {n}
def token (b : Fin 2) : Belief := if b = 0 then p else r

def population (active : Bool) : Adoption2 where
  score := fun i => if active && (i == 0) then ⟨1, by norm_num⟩ else ⟨0, by norm_num⟩
  coadopts := fun i b => decide (token b ∈ holds i)
  related := fun i j => decide (i ≠ j)

def context (active : Bool) : Context String (Fin 2) :=
  ⟨"fixed A", fun i => 0 < ((population active).score i).val⟩

theorem common_bridge (active : Bool) (i : Fin 2) :
    (context active).tenet i ↔ 0 < ((population active).score i).val := Iff.rfl

theorem both_contexts : Operative (context true) ∧ ¬ Operative (context false) ∧
    (context true).axiomId = (context false).axiomId := by
  constructor
  · exact ⟨0, by norm_num [context,population]⟩
  constructor
  · rintro ⟨i,hi⟩
    simpa [context,population] using hi
  · rfl

theorem association_compatible (i : Fin 2) : holds i ∈ witnessComplex.family := by
  fin_cases i <;> simp [holds,witnessComplex,witnessFamily]

def personWorld (i : Fin 2) : WitnessWorld := ⟨holds i, association_compatible i⟩

theorem same_belief_association (active : Bool) (i b : Fin 2) :
    (population active).coadopts i b = true ↔
      personWorld i ∈ witnessComplex.beliefRegion (token b) := by
  simp [population,personWorld,CompatComplex.beliefRegion]

theorem joined_readouts :
    weightedValue (population true) (3/4) = highAdoption.val ∧
    weightedValue (population false) (3/4) = zeroAdoption.val := by
  norm_num [weightedValue,population,highAdoption,zeroAdoption]

/-- Control u is a constitutive-law input, not an observed derivative by fiat. -/
noncomputable def observeControl (q q' a : ℝ) : Option ℝ :=
  if 0 < q ∧ 0 < a then some (2 * (q-q') / (q*a)) else none

/-- Observed relative geometric progress remains defined at zero adoption. -/
noncomputable def observeProgress (q q' : ℝ) : ℝ := 2 * (q-q') / q

theorem observation_identifies_control (q : ℝ) (a : L2) (u : L3)
    (hq : 0 < q) (ha : 0 < a.val) :
    observeControl q (stepGap q a u) a.val = some u.val := by
  rw [observeControl, if_pos ⟨hq,ha⟩]
  congr 1
  dsimp [stepGap,V]
  field_simp
  <;> ring

theorem progress_is_product (q : ℝ) (a : L2) (u : L3) (hq : 0 < q) :
    observeProgress q (stepGap q a u) = V a u := by
  dsimp [observeProgress,stepGap]
  field_simp
  <;> ring

theorem zero_nonidentifiability (q : ℝ) :
    stepGap q zeroAdoption positiveDynamics = stepGap q zeroAdoption negativeDynamics ∧
    positiveDynamics.val ≠ negativeDynamics.val ∧
    observeControl q (stepGap q zeroAdoption negativeDynamics) 0 = none ∧
    observeProgress q (stepGap q zeroAdoption negativeDynamics) = 0 := by
  norm_num [stepGap,V,zeroAdoption,positiveDynamics,negativeDynamics,observeControl,observeProgress]

/-- A finite injective world code; exact injection is proved in the accompanying
written proof by unique binary expansion. Geometry below does not assume it. -/
noncomputable def code (w : WitnessWorld) : ℝ :=
  (if p ∈ w.val then 1/8 else 0) + (if n ∈ w.val then 1/4 else 0) +
  (if r ∈ w.val then 1/2 else 0) - 1/2

theorem code_bounds (w : WitnessWorld) : -1/2 ≤ code w ∧ code w ≤ 1/2 := by
  unfold code
  split_ifs <;> norm_num

theorem code_injective : Function.Injective code := by
  intro w v hv
  by_cases hp : p ∈ w.val <;> by_cases hn : n ∈ w.val <;> by_cases hr : r ∈ w.val <;>
    by_cases hp' : p ∈ v.val <;> by_cases hn' : n ∈ v.val <;> by_cases hr' : r ∈ v.val <;>
    norm_num [code,hp,hn,hr,hp',hn',hr'] at hv
  all_goals
    apply Subtype.ext
    apply Finset.ext
    intro b
    cases b <;> simp_all

noncomputable def semanticPoint (w : WitnessWorld) (h : ℝ) : Point3 :=
  !₂[(1-h)*code w,0,h]

theorem semantic_height (w : WitnessWorld) (h : ℝ) : (semanticPoint w h) 2 = h := by
  simp [semanticPoint]

theorem semantic_point_in_cone (w : WitnessWorld) (h : ℝ)
    (h0 : 0 ≤ h) (h1 : h ≤ 1) : semanticPoint w h ∈ unitCone3 := by
  have hb := code_bounds w
  have hx : |(1-h)*code w| ≤ 1-h := by
    rw [abs_mul,abs_of_nonneg (by linarith : 0 ≤ 1-h)]
    have hc : |code w| ≤ 1 := by rw [abs_le]; constructor <;> linarith
    nlinarith
  have hn : ‖horizontal (semanticPoint w h)‖ = |(1-h)*code w| := by
    have hs := EuclideanSpace.norm_sq_eq (horizontal (semanticPoint w h))
    simp [horizontal,semanticPoint,Fin.sum_univ_succ,Real.norm_eq_abs] at hs
    change ‖horizontal (semanticPoint w h)‖ ^ 2 = ((1-h)*code w)^2 at hs
    nlinarith [norm_nonneg (horizontal (semanticPoint w h)),abs_nonneg ((1-h)*code w),sq_abs ((1-h)*code w)]
  change 0 ≤ h ∧ h ≤ 1 ∧ ‖horizontal (semanticPoint w h)‖ ≤ 1*(1-h/1)
  simpa [hn] using And.intro h0 (And.intro h1 hx)

theorem below_apex_injective (h : ℝ) (hh : h < 1) :
    Function.Injective (fun w => semanticPoint w h) := by
  intro w v heq
  apply code_injective
  have hx := congrArg (fun x : Point3 => x 0) heq
  simp only [semanticPoint, Matrix.cons_val_zero] at hx
  have hn : 1-h ≠ 0 := by linarith
  exact mul_left_cancel₀ hn hx

theorem apex_collapse (w v : WitnessWorld) : semanticPoint w 1 = semanticPoint v 1 := by
  simp [semanticPoint]

/-- Semantic regions are actual images in this same cone; upstream joint
compatibility remains a separate relation even after displayed apex collapse. -/
noncomputable def region (b : Belief) (h : ℝ) : Set Point3 :=
  (fun w => semanticPoint w h) '' witnessComplex.beliefRegion b

noncomputable def contactBase (b : Belief) : Point3 :=
  !₂[(if b=p then 1 else -1),0,0]

theorem contact_base_in_cone (b : Belief) : contactBase b ∈ unitCone3 := by
  have hs := EuclideanSpace.norm_sq_eq (horizontal (contactBase b))
  simp [horizontal,contactBase,Fin.sum_univ_succ,Real.norm_eq_abs] at hs
  have hn : ‖horizontal (contactBase b)‖ ≤ 1 := by
    change ‖horizontal (contactBase b)‖ = 1 ∨ ‖horizontal (contactBase b)‖ = -1 at hs
    rcases hs with hs | hs <;> linarith [norm_nonneg (horizontal (contactBase b))]
  change 0 ≤ (contactBase b) 2 ∧ (contactBase b) 2 ≤ 1 ∧
    ‖horizontal (contactBase b)‖ ≤ 1*(1-(contactBase b) 2/1)
  simpa [contactBase] using And.intro (by norm_num : (0:ℝ) ≤ 0)
    (And.intro (by norm_num : (0:ℝ) ≤ 1) hn)

noncomputable def contentContact (q : ℝ) : ContentContact Belief WitnessWorld (Option Point3) where
  content := witnessComplex.beliefRegion
  contact := fun b => if b = r then none else
    some (AffineMap.homothety unitConeCenter (1+q) (contactBase b))

/-- A marker is intentionally a point IN the worked scaffold, not an asserted
outer-frontier point. Its exact boundary-contact refinement is written below. -/
theorem contact_in_scaffold (q : ℝ) (b : Belief) (x : Point3)
    (hx : (contentContact q).contact b = some x) :
    x ∈ scaffold unitConeCenter (1+q) unitCone3 := by
  dsimp [contentContact] at hx
  split_ifs at hx with hr <;> cases hx
  exact ⟨_,contact_base_in_cone b,rfl⟩

/-- Interaction indicator is keyed to actual contact and therefore affects the
law: the silent r channel cannot move the scaffold in this selected family. -/
def interacts (b : Belief) : Bool := b != r
theorem interaction_iff_contact (q : ℝ) (b : Belief) :
    interacts b = true ↔ ∃ x, (contentContact q).contact b = some x := by
  cases b <;> simp [interacts,contentContact]

noncomputable def beliefControl (b : Belief) (u : L3) : L3 :=
  if interacts b then u else ⟨0,by norm_num⟩
noncomputable def transition (q : ℝ) (a : L2) (b : Belief) (u : L3) : ℝ :=
  stepGap q a (beliefControl b u)

theorem noncontact_stationary (q : ℝ) (a : L2) (u : L3) :
    (contentContact q).contact r = none ∧ transition q a r u = q := by
  simp [contentContact,transition,beliefControl,interacts,stepGap,V]

theorem contacted_transition (q : ℝ) (a : L2) (u : L3) :
    transition q a p u = stepGap q a u := by
  simp [transition,beliefControl,interacts]

/-- Uniform in every bounded readout of the full retained record, every
positive gap, every signed control, and the selected contacting belief.
No mean, unique normalizer, or universal application law is inferred. -/
theorem uniform_joined_step (s : Adoption2 → L2) (active : Bool) (q : ℝ) (u : L3)
    (hq : 0 < q) (hs : 0 < (s (population active)).val) :
    (∀ i, (context active).tenet i ↔ 0 < ((population active).score i).val) ∧
    (∀ i, holds i ∈ witnessComplex.family) ∧
    (∀ i b, (population active).coadopts i b = true ↔
       personWorld i ∈ witnessComplex.beliefRegion (token b)) ∧
    (∀ i h, 0 ≤ h → h ≤ 1 → semanticPoint (personWorld i) h ∈ unitCone3) ∧
    0 < coneGap q ∧ 0 < coneGap (transition q (s (population active)) p u) ∧
    observeControl q (transition q (s (population active)) p u)
      (s (population active)).val = some u.val ∧
    observeProgress q (transition q (s (population active)) p u) = V (s (population active)) u ∧
    (∀ w v, semanticPoint w 1 = semanticPoint v 1) ∧
    (contentContact q).content p = witnessComplex.beliefRegion p ∧
    (contentContact q).contact r = none := by
  rw [contacted_transition]
  obtain ⟨hgap,hgap'⟩ := coupled_cone_positive q (s (population active)) u hq
  exact ⟨common_bridge active,association_compatible,same_belief_association active,
    fun i h h0 h1 => semantic_point_in_cone _ h h0 h1,hgap,hgap',
    observation_identifies_control q _ u hq hs,progress_is_product q _ u hq,
    apex_collapse,rfl,by simp [contentContact]⟩

/-- Same declared bridge, same identity, active high-adoption and inactive
all-zero population. A known inactive axiom never receives a numeric score. -/
theorem active_inactive_same_bridge :
    (∀ active i, (context active).tenet i ↔ 0 < ((population active).score i).val) ∧
    Operative (context true) ∧ ¬ Operative (context false) ∧
    weightedValue (population true) (3/4) = highAdoption.val ∧
    weightedValue (population false) (3/4) = zeroAdoption.val ∧
    (report (some (context false)) (some zeroAdoption) none).numeric = none ∧
    (report (some (context true)) (some highAdoption) (some negativeDynamics)).numeric = some (-3/8) := by
  refine ⟨common_bridge,both_contexts.1,both_contexts.2.1,joined_readouts.1,joined_readouts.2,?_,?_⟩
  · rw [inoperative_unscored _ both_contexts.2.1]; rfl
  · rw [operative_measured_chain _ both_contexts.1]
    norm_num [highAdoption,negativeDynamics]

#print axioms common_bridge
#print axioms both_contexts
#print axioms association_compatible
#print axioms same_belief_association
#print axioms joined_readouts
#print axioms observation_identifies_control
#print axioms progress_is_product
#print axioms zero_nonidentifiability
#print axioms code_injective
#print axioms below_apex_injective
#print axioms interaction_iff_contact
#print axioms semantic_point_in_cone
#print axioms semantic_height
#print axioms apex_collapse
#print axioms contact_base_in_cone
#print axioms contact_in_scaffold
#print axioms noncontact_stationary
#print axioms contacted_transition
#print axioms uniform_joined_step
#print axioms active_inactive_same_bridge
end Joined
