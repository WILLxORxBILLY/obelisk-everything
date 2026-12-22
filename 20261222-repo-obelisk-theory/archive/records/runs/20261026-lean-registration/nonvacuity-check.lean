import Obelisk.WeekFacts
-- tracker #33: checks for WeekFacts.lean §7; not part of the build.
-- Part A (owner): the sweep instance. NeighbourSeparates holds there only VACUOUSLY (its premise
-- q ∉ cone ∪ W p never fires), so Part A does not show the general theorem has content.
-- Part B (reviewer's instance, copied from review-nonvacuous-instance.lean, review finding F3):
-- NeighbourSeparates holds NON-vacuously together with the failure of ContainsTargets, and
-- containsTargets_of_neverRaises then yields ¬ NeverRaises. Part B is a toy, not a drawing; it says
-- nothing about the tent or the sector.
open Obelisk Obelisk.Interior MeasureTheory
-- The separation hypothesis holds (vacuously) for the sweep on straight-down targets, so
-- straightDown_iff_vertical instantiates for the sweep; both sides hold there.
example : NeighbourSeparates sweep (· ∈ slab) downTargets := by
  rintro p hp q ⟨-, h, h0, hh, rfl⟩ hq
  exact absurd (Or.inr (mem_sweep_below hp h0 hh)) hq
example : ∀ p ∈ slab, ∀ h : ℝ, 0 ≤ h → h ≤ p.2 → ((p.1, h) : Point) ∈ cone ∪ sweep p :=
  (straightDown_iff_vertical (fun _ _ hq => (sweep_hereditary hq).trans Set.subset_union_right)
    (fun _ hq => sweep_cone hq)
    (by rintro p hp q ⟨-, h, h0, hh, rfl⟩ hq; exact absurd (Or.inr (mem_sweep_below hp h0 hh)) hq)).1
    sweep_neverRaises_down
-- The set form unfolds as intended.
example (W : Point → Set Point) (Adm : Point → Prop) (M : Point → Set Point) :
    ContainsTargets W Adm M ↔ ∀ p, Adm p → M p ⊆ cone ∪ W p := Iff.rfl

-- Part B: reviewer's non-vacuous instance (starscream, tracker #33).
namespace ReviewInstance

-- Reviewer's check (tracker #33): NeighbourSeparates can hold NON-vacuously, i.e. together with
-- the failure of ContainsTargets. So the (⇒) theorem is not trivially true via its hypothesis.
noncomputable section
def pa : Point := (0, 3)
def pb : Point := (0, 4)
def pc : Point := (0, 5)
def Wt (x : Point) : Set Point := {y | x = pc ∧ y ∈ Metric.closedBall pc 1}
def Admt (x : Point) : Prop := x = pa ∨ x = pb
def Mt (x : Point) : Set Point := {y | x = pa ∧ y = pc}

lemma pa_ne_pc : pa ≠ pc := by
  intro h; have := congrArg Prod.snd h; simp [pa, pc] at this
lemma pb_ne_pc : pb ≠ pc := by
  intro h; have := congrArg Prod.snd h; simp [pb, pc] at this
lemma pb_ne_pa : pb ≠ pa := by
  intro h; have := congrArg Prod.snd h; simp [pb, pa] at this

lemma Wt_of_ne {x : Point} (hx : x ≠ pc) : Wt x = ∅ := by
  ext y; simp [Wt, hx]

lemma ball_disj_cone : Disjoint (Metric.closedBall pc 1) cone := by
  rw [Set.disjoint_left]
  intro y hy hc
  have h2 : dist y.2 pc.2 ≤ 1 := le_trans (by simp [Prod.dist_eq]) (Metric.mem_closedBall.1 hy)
  have : y.2 ≤ 1 := hc.2.1
  rw [Real.dist_eq] at h2; simp [pc] at h2
  have := (abs_le.1 h2).1; linarith

lemma pc_not_cone : pc ∉ cone := fun h =>
  Set.disjoint_left.1 ball_disj_cone (Metric.mem_closedBall_self zero_le_one) h

theorem sep_nonvacuous : NeighbourSeparates Wt Admt Mt := by
  rintro p hp q ⟨rfl, rfl⟩ _
  refine ⟨pb, Or.inr rfl, pb_ne_pa, ?_, ?_, ?_, ?_⟩
  · rw [Wt_of_ne pa_ne_pc]; exact Set.empty_subset _
  · rw [Wt_of_ne pb_ne_pc, Set.union_empty]; exact cone_isClosed.measurableSet
  · rw [Wt_of_ne pb_ne_pc, Set.union_empty, volume_cone]; exact ENNReal.ofReal_ne_top
  · rw [Wt_of_ne pb_ne_pc, Set.union_empty]
    have : Wt pc \ cone = Metric.closedBall pc 1 := by
      ext y; simp only [Wt, Set.mem_diff, Set.mem_setOf_eq, true_and]
      exact ⟨fun h => h.1, fun h => ⟨h, Set.disjoint_left.1 ball_disj_cone h⟩⟩
    rw [this]; exact Metric.measure_closedBall_pos volume pc one_pos

theorem targets_fail : ¬ ContainsTargets Wt Admt Mt := by
  intro h
  have := h pa (Or.inl rfl) (show pc ∈ Mt pa from ⟨rfl, rfl⟩)
  rcases this with hc | hw
  · exact pc_not_cone hc
  · exact pa_ne_pc hw.1

-- hence the theorem yields a genuine failure of the volume form
theorem raises : ¬ NeverRaises Wt Admt Mt :=
  fun h => targets_fail (containsTargets_of_neverRaises sep_nonvacuous h)

end
end ReviewInstance
#print axioms ReviewInstance.raises
#print axioms ReviewInstance.sep_nonvacuous
