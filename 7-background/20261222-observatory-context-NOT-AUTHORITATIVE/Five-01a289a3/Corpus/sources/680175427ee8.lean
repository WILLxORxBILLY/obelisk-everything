import HistoryRank

/-! Exact operational boundary. No pair symmetry, no assertion about
which letters matter and no transport-order premise in the main test.
The two additional requirements are independent, as witnessed below. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Privilege
open Joint Return Auxiliary Circuit.Routes
variable {m : Machine} {c : Kit} {A : Dec} {t : Bool} {s : Send} {x : X}

theorem shares (p : Models c t s) (a : Sensitive c) (desc : Sufficient m x c) :
    CommonBit m x c := by
  classical
  obtain ⟨u,v,n⟩ := a
  let f := fun w => decide (away t s w = away t s (u++v))
  refine ⟨f,(fibres _ _).mpr (fun l q h => ?_),fun l q h => ?_,u,v,?_⟩
  · simp only [f,(p _ _).mp (desc _ _ h)]
  · simp only [f,(p _ _).mp h]
  · have ne : away t s (v++u) ≠ away t s (u++v) := fun e => n ((p _ _).mpr e.symm)
    simp [f,ne]

theorem exact_test (r : Reuse m x) (p : Models c t s) :
    (¬ Binary m x ∧ CommonBit m x c ↔ Three m x ∧ allOrders c ∧ EveryRepeat c) ∧
    (¬ Binary m x ∧ CommonBit m x c ↔ Essential m x ∧ Sensitive c ∧ Solo c) := by
  have yes : ¬ Binary m x ↔ Three m x := (rank r).2.trans (classification r).2.1.symm
  have enough (h : CommonBit m x c) (no : ¬ Binary m x) : SameLaw c := by
    have ok := (essential_iff r).mp ((rank r).1.mp no)
    have q := (signal_iff m ok x).mp ((Joint.common p m x).mp h)
    exact (law_iff p ((sensitive p).mpr q.1)).mpr q.2
  have get (e : Essential m x) (h : SameLaw c) : CommonBit m x c :=
    (Joint.exact p ((essential_iff r).mp e) x (detected p h)).1.mpr h
  constructor
  · constructor
    · rintro ⟨no,b⟩
      have law := enough b no
      have orders := ((readout p).1.mp law).1
      exact ⟨yes.mp no,orders,(dichotomy p orders).1.mpr law⟩
    · rintro ⟨z,a,w⟩
      exact ⟨yes.mpr z,get ((rank r).1.mp (yes.mpr z)) ((dichotomy p a).1.mp w)⟩
  · constructor
    · rintro ⟨no,b⟩
      have law := enough b no
      exact ⟨(rank r).1.mp no,detected p law,(solo_iff p (detected p law)).mpr law⟩
    · rintro ⟨e,a,z⟩
      exact ⟨(rank r).1.mpr e,get e ((solo_iff p a).mp z)⟩

theorem selection (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A)
    (r : Reuse m x) (legal : Legal A c) (no : ¬ Binary m x) (b : CommonBit m x c) :
    m.Regular ∧ Three m x ∧ allOrders c ∧ EveryRepeat c ∧ SameLaw c ∧
    Sufficient m x c ∧ Least m x c 16 ∧ Table A H ∧ Matches f twist ∧ Changes f d i := by
  obtain ⟨t,tab⟩ := available f hf d hd oddD i l ha
  obtain ⟨s,p⟩ := (realizations tab).1 c legal
  obtain ⟨three,a,w⟩ := (exact_test r p).1.mp ⟨no,b⟩
  have ok := test_of_three r three
  have law := (dichotomy p a).1.mp w
  have h := (sufficient_iff p (detects a) ok x).mpr law
  exact ⟨(rank r).2.mp no,three,a,w,law,h,
    (Auxiliary.selection f hf d hd oddD i l ha ok x legal (detects a)).2.2.2.1 h⟩

-- Existence of a suitable kit versus selection for a fixed kit.
theorem possible (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (r : Reuse m x) :
    (¬ Binary m x ∧ ∃ kit, Legal A kit ∧ CommonBit m x kit) ↔
      m.Regular ∧ Matches f twist := by
  constructor
  · rintro ⟨no,kit,legal,b⟩
    have h := selection f hf d hd oddD i l ha r legal no b
    exact ⟨h.1,h.2.2.2.2.2.2.2.2.1⟩
  · rintro ⟨reg,tw⟩
    have ch := ((end_iff f hf d hd oddD i l).2 A ha).2
    exact ⟨(rank r).2.mpr reg,
      (Joint.possible f hf d hd oddD i l ha (m.regular_iff.mpr reg) x).2.mpr
        (ch.2.mp (ch.1.mpr tw))⟩

theorem independent :
    ∃ A c, Decorates zero tt 0 0 A ∧ Legal A c ∧ allOrders c ∧ LoneRepeat c ∧
    ∀ x, (Reuse Control.machine x ∧ Binary Control.machine x ∧ CommonBit Control.machine x c ∧
      Lone Control.machine x ∧ Aligned Control.machine x c) ∧
      (Reuse example16 x ∧ ¬ Binary example16 x ∧ ¬ CommonBit example16 x c ∧
      Three example16 x ∧ Least example16 x c 32) := by
  obtain ⟨A,_,c,_,h,_,l,_,a,_,one,_,ctl⟩ := matrix
  obtain ⟨t,tab⟩ := available zero controls.1 tt (by unfold Central; decide) (by decide) 0 0 h
  obtain ⟨s,p⟩ := (realizations tab).1 c l
  refine ⟨A,c,h,l,a,one,fun x => ?_⟩
  obtain ⟨r,j,k,_,al,u,z,n,q,_⟩ := ctl x
  have non := (rank u).2.mpr ((classification u).2.1.mp z)
  exact ⟨⟨r,(binary_iff r).mpr j,shares p (detects a) k,j,al⟩,
    u,non,fun b => n ((joint u p a).2.2 ((exact_test u p).1.mp ⟨non,b⟩ |>.imp_right And.right)),z,q⟩

#print axioms shares
#print axioms exact_test
#print axioms selection
#print axioms possible
#print axioms independent
end TwistStudy.Memory.Privilege
