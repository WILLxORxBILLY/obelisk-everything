import Core
import Semantics

/-! Conditional finite composition core. Height-indexed admitted worlds retain
whole packages; they are not a scalar surrogate for falsifier sets. The written
proof constructs their actual cone-surface positions and continuous trajectories.
No geometric placement or differential existence is claimed by this file. -/
namespace HeightComposition
open SemanticsCertificate ThreeLayer

abbrev Height := {h : ℝ // 0 ≤ h ∧ h < 1}
noncomputable def middle : Height := ⟨1/2, by norm_num⟩

variable {B : Type*} [DecidableEq B]

/- A package and a permitted height, with every token restriction checked. -/
def HeightWorld (K : CompatComplex B) (J : B → Set Height) :=
  {wh : Finset B × Height // wh.1 ∈ K.family ∧ ∀ b ∈ wh.1, wh.2 ∈ J b}

def packageRegion (K : CompatComplex B) (J : B → Set Height) (F : Finset B) :
    Set (HeightWorld K J) := {w | F ⊆ w.val.1}

/- Exact feasibility; applies to all packages, not a fixed sample family. -/
theorem package_height_iff (K : CompatComplex B) (J : B → Set Height)
    (F : Finset B) :
    (packageRegion K J F).Nonempty ↔
      F ∈ K.family ∧ ∃ h : Height, ∀ b ∈ F, h ∈ J b := by
  constructor
  · rintro ⟨w, hF⟩
    exact ⟨K.downward w.property.1 hF,
      w.val.2, fun b hb => w.property.2 b (hF hb)⟩
  · rintro ⟨hF, h, hh⟩
    exact ⟨⟨(F,h),hF,hh⟩, Finset.Subset.rfl⟩

/- The arbitrary finite joint interface is exact exactly when every admitted
package has a permitted common height. The empty package has middle as witness. -/
theorem exact_compatibility_iff (K : CompatComplex B) (J : B → Set Height) :
    (∀ F : Finset B, (packageRegion K J F).Nonempty ↔ F ∈ K.family) ↔
      ∀ F ∈ K.family, ∃ h : Height, ∀ b ∈ F, h ∈ J b := by
  constructor
  · intro hex F hF
    exact ((package_height_iff K J F).mp ((hex F).mpr hF)).2
  · intro feasible F
    rw [package_height_iff]
    exact ⟨And.left, fun hF => ⟨hF,feasible F hF⟩⟩

/- All records at an actual site are merged before checking their occupant. -/
theorem merged_contact_iff (K : CompatComplex B) (J : B → Set Height)
    (P N : Finset B) (h : Height) :
    (∃ W : Finset B, W ∈ K.family ∧ P ⊆ W ∧ Disjoint W N ∧
      ∀ b ∈ W, h ∈ J b) ↔
    P ∈ K.family ∧ Disjoint P N ∧ ∀ b ∈ P, h ∈ J b := by
  constructor
  · rintro ⟨W,hW,hP,hN,hJ⟩
    exact ⟨K.downward hW hP, hN.mono_left hP, fun b hb => hJ b (hP hb)⟩
  · rintro ⟨hP,hN,hJ⟩
    exact ⟨P,hP,Finset.Subset.rfl,hN,hJ⟩

/- Same finite package, same contact restrictions, common allowed height. -/
theorem height_contact_composition (K : CompatComplex B) (J : B → Set Height)
    (feasible : ∀ F ∈ K.family, ∃ h : Height, ∀ b ∈ F, h ∈ J b)
    {S : Type*} (positive negative : S → Finset B) (height : S → Height)
    (contacts : ∀ s, positive s ∈ K.family ∧ Disjoint (positive s) (negative s) ∧
      ∀ b ∈ positive s, height s ∈ J b) :
    (∀ F, (packageRegion K J F).Nonempty ↔ F ∈ K.family) ∧
    ∀ s, ∃ w : HeightWorld K J, w.val.1 = positive s ∧ w.val.2 = height s ∧
      Disjoint w.val.1 (negative s) := by
  constructor
  · exact (exact_compatibility_iff K J).mpr feasible
  · intro s
    exact ⟨⟨(positive s,height s),(contacts s).1,(contacts s).2.2⟩,
      rfl,rfl,(contacts s).2.1⟩

/- Injective transport keeps actual joint witnesses, not merely unary labels. -/
omit [DecidableEq B] in
theorem injective_transport_joint {X Y : Type*} (f : X → Y)
    (hf : Function.Injective f) (R : B → Set X) (F : Finset B) (x : X) :
    (∀ b ∈ F, f x ∈ f '' R b) ↔ ∀ b ∈ F, x ∈ R b := by
  constructor
  · intro h b hb
    obtain ⟨z,hz,heq⟩ := h b hb
    have : z = x := hf heq
    simpa [this] using hz
  · intro h b hb
    exact ⟨x,h b hb,rfl⟩

/- Two records cannot be made separate contacts merely by renaming one site. -/
omit [DecidableEq B] in
theorem equal_sites_same_occupant {S X : Type*} (site : S → X)
    (occupant : X → Finset B) (s t : S) (h : site s = site t) :
    occupant (site s) = occupant (site t) := congrArg occupant h

/- S7 scalar exact reflection cannot preserve an incomparable falsifier pair. -/
theorem exact_height_requires_comparability {E O : Type*}
    (falsifiers : E → Set O) (height : E → ℝ)
    (reflects : ∀ e f, falsifiers e ⊆ falsifiers f ↔ height f ≤ height e)
    (e f : E) : falsifiers e ⊆ falsifiers f ∨ falsifiers f ⊆ falsifiers e := by
  rcases le_total (height f) (height e) with h | h
  · exact Or.inl ((reflects e f).mpr h)
  · exact Or.inr ((reflects f e).mpr h)

/- One explicit weak-height instrument for finite outcome sets. This is a
specialized alternative to the written finite-expression rank construction. -/
noncomputable def cardinalHeight {O : Type*} [Fintype O] (F : Finset O) : ℝ :=
  1 - ((F.card : ℝ) + 1) / ((Fintype.card O : ℝ) + 2)

theorem cardinalHeight_bounds {O : Type*} [Fintype O] (F : Finset O) :
    0 < cardinalHeight F ∧ cardinalHeight F < 1 := by
  have hc := Finset.card_le_univ F
  have hc' : (F.card : ℝ) ≤ Fintype.card O := by exact_mod_cast hc
  have hn : (0 : ℝ) ≤ Fintype.card O := by positivity
  have hd : (0 : ℝ) < (Fintype.card O : ℝ) + 2 := by positivity
  have hp : (0 : ℝ) < ((F.card : ℝ) + 1) / ((Fintype.card O : ℝ) + 2) := by positivity
  have hu : ((F.card : ℝ) + 1) / ((Fintype.card O : ℝ) + 2) < 1 := by
    apply (div_lt_one hd).mpr
    linarith
  dsimp [cardinalHeight]
  constructor <;> linarith

theorem cardinalHeight_strict {O : Type*} [Fintype O] (F G : Finset O)
    (h : F ⊂ G) : cardinalHeight G < cardinalHeight F := by
  have hc : (F.card : ℝ) < G.card := by exact_mod_cast Finset.card_lt_card h
  have hd : (0 : ℝ) < (Fintype.card O : ℝ) + 2 := by positivity
  have hdiv := (div_lt_div_iff_of_pos_right hd).mpr (show (F.card : ℝ) + 1 < (G.card : ℝ) + 1 by linarith)
  dsimp [cardinalHeight]
  linarith

/- At a singleton-height interface, a joint package forces equal heights. -/
theorem singleton_height_joint_equal (K : CompatComplex B) (height : B → Height)
    (F : Finset B) (hF : (packageRegion K (fun b => {height b}) F).Nonempty)
    (b c : B) (hb : b ∈ F) (hc : c ∈ F) : height b = height c := by
  obtain ⟨_,h,hh⟩ := (package_height_iff K (fun b => {height b}) F).mp hF
  have hbh : h = height b := hh b hb
  have hch : h = height c := hh c hc
  exact hbh.symm.trans hch

/- Full associations stay in the record even where a readout ignores them. -/
structure Population (P B Attr : Type*) where
  score : P → L2
  holdings : P → Set B
  related : P → P → Prop
  attributes : P → Attr

def context (A : Type*) {P Attr : Type*} (axiomId : A)
    (D : Population P B Attr) : Context A P :=
  ⟨axiomId,fun p => 0 < (D.score p).val⟩

def updateScores {P Attr : Type*} (D : Population P B Attr) (score : P → L2) :
    Population P B Attr := {D with score := score}

omit [DecidableEq B] in
theorem same_bridge_and_associations {A P Attr : Type*} (axiomId : A)
    (D : Population P B Attr) (score : P → L2) :
    (∀ p, (context A axiomId (updateScores D score)).tenet p ↔ 0 < (score p).val) ∧
    (updateScores D score).holdings = D.holdings ∧
    (updateScores D score).related = D.related ∧
    (updateScores D score).attributes = D.attributes ∧
    (context A axiomId (updateScores D score)).axiomId = (context A axiomId D).axiomId := by
  exact ⟨fun _ => Iff.rfl,rfl,rfl,rfl,rfl⟩

/- This optional positivity bridge is derived from zero-preservation, not from
an assumption that arbitrary readouts share the population's positive support. -/
omit [DecidableEq B] in
theorem positive_readout_operative {A P Attr : Type*} (axiomId : A)
    (D : Population P B Attr) (readout : Population P B Attr → L2)
    (zero_preserving : (∀ p, (D.score p).val = 0) → (readout D).val = 0)
    (positive : 0 < (readout D).val) : Operative (context A axiomId D) := by
  by_contra hn
  have hz : ∀ p, (D.score p).val = 0 := by
    intro p
    have hnot : ¬ 0 < (D.score p).val := fun hp => hn ⟨p,hp⟩
    exact le_antisymm (le_of_not_gt hnot) (D.score p).property.1
  have := zero_preserving hz
  linarith

/- Pointwise law-to-observer identity; the written proof derives this qdot
from the exponential solution, rather than assuming a trajectory exists. -/
theorem observer_from_law (tau a q u qdot : ℝ)
    (ht : 0 < tau) (ha : 0 < a) (hq : 0 < q)
    (law : qdot = -tau*a*u*q) : -qdot / (tau*a*q) = u := by
  rw [law]
  field_simp

/- Historical/restricted NZ is absence of a zero subinterval.
   L2R2872 withdraws it as a model requirement; these lemmas remain conditional. -/
def NZ (f : ℝ → ℝ) (l r : ℝ) : Prop :=
  ∀ x y, l ≤ x → x < y → y ≤ r → ∃ t, x ≤ t ∧ t ≤ y ∧ f t ≠ 0

theorem pointwise_NZ_transfer (n u : ℝ → ℝ) (l r : ℝ)
    (same : ∀ t, l ≤ t → t ≤ r → n t = u t) (nz : NZ u l r) : NZ n l r := by
  intro x y hl hxy hyr
  obtain ⟨t,hxt,hty,hn⟩ := nz x y hl hxy hyr
  exact ⟨t,hxt,hty,by rw [same t (hl.trans hxt) (hty.trans hyr)]; exact hn⟩

theorem stationary_interval_obstruction (n : ℝ → ℝ) (l r : ℝ)
    (hlr : l < r) (zero : ∀ t, l ≤ t → t ≤ r → n t = 0) : ¬ NZ n l r := by
  intro nz
  obtain ⟨t,htl,htr,hn⟩ := nz l r le_rfl hlr le_rfl
  exact hn (zero t htl htr)

/- Current stationary observation at strictly positive operative activation.
   Continuous existence is proved in the written H6/T3; this is its algebra. -/
theorem stationary_observer_defined (tau a q : ℝ)
    (_ht : 0 < tau) (_ha : 0 < a) (_hq : 0 < q) :
    -(0 : ℝ) / (tau*a*q) = 0 ∧ a * (-(0 : ℝ) / (tau*a*q)) = 0 := by
  constructor <;> simp

theorem maintenance_net_zero (repair reopening : ℝ)
    (balanced : reopening = repair) : reopening - repair = 0 := by
  rw [balanced]
  ring

#print axioms stationary_observer_defined
#print axioms maintenance_net_zero

/- Non-vacuity for every existing compatibility complex when heights are free.
This keeps arbitrary forbidden packages, rather than selecting a full powerset. -/
theorem free_height_nonvacuity (K : CompatComplex B) :
    ∀ F, (packageRegion K (fun _ => Set.univ) F).Nonempty ↔ F ∈ K.family := by
  apply (exact_compatibility_iff K (fun _ => Set.univ)).mpr
  intro F _
  exact ⟨middle,fun _ _ => Set.mem_univ _⟩

/- Concrete incompatible tokens survive the height-indexed world construction. -/
theorem incompatible_nonvacuous_instance :
    (packageRegion witnessComplex (fun _ => Set.univ) {Belief.p}).Nonempty ∧
    (packageRegion witnessComplex (fun _ => Set.univ) {Belief.n}).Nonempty ∧
    ¬ (packageRegion witnessComplex (fun _ => Set.univ) {Belief.p,Belief.n}).Nonempty := by
  constructor
  · apply (free_height_nonvacuity witnessComplex _).mpr
    simp [witnessComplex,witnessFamily]
  constructor
  · apply (free_height_nonvacuity witnessComplex _).mpr
    simp [witnessComplex,witnessFamily]
  · intro h
    exact incompatible_pair ((free_height_nonvacuity witnessComplex _).mp h)

#print axioms package_height_iff
#print axioms exact_compatibility_iff
#print axioms merged_contact_iff
#print axioms height_contact_composition
#print axioms injective_transport_joint
#print axioms equal_sites_same_occupant
#print axioms exact_height_requires_comparability
#print axioms cardinalHeight_bounds
#print axioms cardinalHeight_strict
#print axioms singleton_height_joint_equal
#print axioms same_bridge_and_associations
#print axioms positive_readout_operative
#print axioms observer_from_law
#print axioms pointwise_NZ_transfer
#print axioms stationary_interval_obstruction
#print axioms free_height_nonvacuity
#print axioms incompatible_nonvacuous_instance

/- L3 replacement: scalar components only. The written S9/H10 supplies
Euclidean boundary transport, integration and continuous existence. -/
def profileRadius (h b : ℝ) : ℝ := 1-h+h*(1-h)*b

theorem profile_bounds (h b : ℝ) (hh0 : 0 ≤ h) (hh1 : h ≤ 1)
    (hb0 : 0 ≤ b) (hb1 : b ≤ 1) :
    1-h ≤ profileRadius h b ∧ profileRadius h b ≤ 1 := by
  have hk : 0 ≤ h*(1-h) := mul_nonneg hh0 (by linarith)
  have hlo := mul_nonneg hk hb0
  have hhi := mul_le_mul_of_nonneg_left hb1 hk
  unfold profileRadius
  constructor <;> nlinarith [sq_nonneg h]

theorem profile_endpoints (b : ℝ) :
    profileRadius 0 b = 1 ∧ profileRadius 1 b = 0 := by
  simp [profileRadius]

theorem profile_nonflush (h b : ℝ) (hh0 : 0 < h) (hh1 : h < 1)
    (hb : 0 < b) : 1-h < profileRadius h b := by
  have hp := mul_pos (mul_pos hh0 (show 0 < 1-h by linarith)) hb
  unfold profileRadius
  linarith

theorem trace_reverse (a b t : ℝ) : a+t*(b-a) = b+(1-t)*(a-b) := by ring

theorem old_apex_outside (q : ℝ) (hq : 0 < q) : 1 < 1+q/2 := by linarith

theorem profile_observer (tau a b u db : ℝ) (ht : 0 < tau) (ha : 0 < a)
    (hb0 : 0 < b) (hb1 : b < 1)
    (law : db = -tau*a*b*(1-b)*u) : -db/(tau*a*b*(1-b)) = u := by
  have hb : 1-b ≠ 0 := ne_of_gt (by linarith)
  rw [law]
  field_simp [ne_of_gt ht, ne_of_gt ha, ne_of_gt hb0, hb]
  <;> ring

#print axioms profile_bounds
#print axioms profile_endpoints
#print axioms profile_nonflush
#print axioms trace_reverse
#print axioms old_apex_outside
#print axioms profile_observer
end HeightComposition
