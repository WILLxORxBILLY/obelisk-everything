import Readout

/-! Complete summaries and their frames. No external charge names need
to be read from a closed loop. A test only reports consistency. -/
open ObeliskV6.Bridges.QuaternionFourClass ObeliskV6.Cited.PointedMorita
namespace TwistStudy.Bond
open Context
set_option maxHeartbeats 6000000

-- Reading the single Boolean result of closing against the local change
-- already suffices. Neither absolute endpoint value has to be measured.
def Tests (E : Read) (r : Rec) :=
  ∃ yes : Rec → Prop, ∀ v, yes (atZero E v) ↔ compatible (slip v) (slip r)

theorem equality_test (v r : Rec) : compatible (slip v) (slip r) ↔ v = r := by
  simpa only [identityPort] using same_ports 0 v r

theorem detects (E : Read) (h : Tests E markBit) : Separate E := by
  obtain ⟨yes,h⟩ := h
  have hm := (h markBit).mpr ((equality_test _ _).mpr rfl)
  intro e
  rw [e] at hm
  exact (by decide : plusR markBit signBit ≠ markBit)
    ((equality_test _ _).mp ((h _).mp hm))

theorem all_tests (E : Read) : (∀ r, Tests E r) ↔ Faithful E := by
  constructor
  · intro h v w eq
    obtain ⟨yes,k⟩ := h w
    apply (equality_test _ _).mp
    rw [← k,eq,k,equality_test]
  · intro h r
    refine ⟨fun x => x = atZero E r, fun v => ?_⟩
    rw [equality_test]
    exact ⟨h _ _,congrArg _⟩

-- Choose coordinates only after the relations have been defined.
noncomputable def offset (g : G) (P : Rel) : Rec := by
  classical
  exact if h : ∃ v, P = edge g v then Classical.choose h else blank

theorem offset_edge (g : G) (v : Rec) : offset g (edge g v) = v := by
  unfold offset
  split
  · rename_i h
    exact ((rigid _ _ _).mp (Classical.choose_spec h)).symm
  · rename_i h
    exact (h ⟨v,rfl⟩).elim

noncomputable def frame (S : Side) : Read := fun g P => S.act g (offset g P)

theorem zero_act (S : Side) (v : Rec) : S.act 0 v = v := by
  apply S.inject 0
  rw [← S.compose,show gmul 0 0 = 0 by decide]

theorem origin_frame (S : Side) (v : Rec) : atZero (frame S) v = v := by
  rw [atZero,frame,offset_edge,zero_act]

theorem frame_faithful (S : Side) : Faithful (frame S) := by
  intro v w h
  rwa [origin_frame,origin_frame] at h

def Opposite (L R : Side) := ∀ p : G, code L p ≠ code R p ↔ aa p = 1

theorem act_rule (L R : Side) (h : Opposite L R) (p : G) (v : Rec) :
    R.act p v = L.act p (parity.act p v) := by
  have e : code R p = (code L p ^^ code parity p) := by
    rw [sides.2.2]
    have he := h p
    by_cases hp : aa p = 1
    · rw [hp]; have := he.mpr hp
      cases hl : code L p <;> cases hr : code R p <;> simp_all
    · have hz : (aa p == 1) = false := by simpa using hp
      rw [hz,Bool.xor_false]
      exact Eq.symm (Classical.not_not.mp (fun ne => hp (he.mp ne)))
  simp only [normal,shear_comp,e]

theorem frame_glues (L R : Side) (h : Opposite L R) : Glues (frame L) L R := by
  intro g p v
  simp only [glue,frame,offset_edge,parity.fixed,(unit v).2,(unit _).1,L.compose]
  refine ⟨trivial,?_⟩
  rw [act_rule L R h,commute L L g p,commute L parity g p]

theorem representation (L R : Side) :
    (∃ E, Glues E L R ∧ Tests E markBit) ↔ Opposite L R := by
  constructor
  · rintro ⟨E,h,t⟩
    exact forced E L R h (detects E t)
  · intro h
    exact ⟨frame L,frame_glues L R h,(all_tests _).mpr (frame_faithful L) markBit⟩

theorem reversed (L R : Side) (h : Opposite L R) : Opposite R L :=
  fun p => (ne_comm).trans (h p)

theorem reflect_frame (L R : Side) (h : Opposite L R) (g : G) (v : Rec) :
    frame L g (rev (edge g v)) = frame R g (edge g v) := by
  simp only [frame,switched,offset_edge,act_rule L R h]

theorem canonical_pair : Opposite quiet parity := by
  unfold Opposite
  decide +kernel

-- All compatible frames have the same obstruction, including the
-- frame obtained by turning over the entire network.
theorem end_free (L R : Side) (E : Read) (h : Glues E L R) (test : Tests E markBit)
    (X Y : Port) (hc : Complete X Y) (r : Rule) (J : Reassociate) (f : Bulk)
    (hf : Balances L R (readThree X Y r) J f) :
    (Matches f twist ↔ Depends r) ∧ Opposite R L ∧
    (Depends r → ¬ LocalSolution L R (readThree X Y r)) := by
  have o := (representation L R).mp ⟨E,h,test⟩
  have ne := (o tt).mpr (by decide)
  exact ⟨(rational_criterion _ _ _ _ hc _ _ _ hf).2.trans (and_iff_left ne),
    reversed _ _ o, fun hm => no_repair _ _ _ _ hc _ hm ne⟩

#print axioms all_tests
#print axioms representation
#print axioms reflect_frame
#print axioms canonical_pair
#print axioms end_free
end TwistStudy.Bond
