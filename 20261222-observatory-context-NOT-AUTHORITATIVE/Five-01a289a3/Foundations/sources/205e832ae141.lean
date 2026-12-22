import JointLimits

/-! Main result. No equality of products is a hypothesis. The two
records are the actual sixteen-state return machine. The boundary
experiment uses arbitrary legal raw transports, modulo gauge. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Joint
open Return Circuit.Routes
variable {m : Machine} {c : Kit} {A : Dec}

theorem available (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) :
    ∃ t, Table A (prod t) := by
  obtain ⟨flat,tw,_⟩ := (end_iff f hf d hd odd i l).2 A ha
  exact (cases_bulk f hf).elim (fun h => ⟨false,flat.mpr h⟩) (fun h => ⟨true,tw.mpr h⟩)

theorem detected {t : Bool} {send : Send} (p : Models c t send) :
    SameLaw c → Sensitive c := by
  intro h
  have n := (observed p).symm.trans ((seven_iff p).mpr h)
  have e := only_seven t (send 0) (send 1) (send 2) (by rwa [← tab])
  apply (sensitive p).mpr
  refine ⟨[0],[1],?_⟩
  simp only [List.cons_append,List.nil_append,away,(unitE _ _).2.1]
  exact e.2

-- Multiplication is witnessed directly on the eight gauge classes,
-- with the chosen parity convention recovered as part of the conclusion.
theorem class_product (h : SameLaw c) :
    ∃ k, (∀ u v, Equivalent c u v ↔ project k (home u) = project k (home v)) ∧
      (∀ u v, project k (home (u++v)) = H (project k (home u)) (project k (home v))) ∧
      ∀ a : E, ∃ w, project k (home w) = a := by
  obtain ⟨k,e⟩ := h
  refine ⟨k,e,fun u v => ?_,fun a => ⟨spell (sec a),?_⟩⟩
  · rw [(append true (wired false) u v).1,section_law.2.2.2.2.2]
  · rw [reach,section_law.2.1]

theorem boundary (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (ok : m.Test) (x : X)
    (legal : Legal A c) :
    (tally c = 7 ↔ SameLaw c) ∧
    (CommonBit m x c ↔ SameLaw c) ∧
    (Sensitive c ∧ Capacity m x c 16 ↔ SameLaw c) ∧
    (SameLaw c → Table A H ∧ Matches f twist ∧ Changes f d i) ∧
    (Sensitive c → ¬ SameLaw c → ∀ n, Capacity m x c n → 32 ≤ n) := by
  obtain ⟨t,table⟩ := available f hf d hd odd i l ha
  obtain ⟨send,p⟩ := (realizations table).1 c legal
  have det := detected p
  refine ⟨seven_iff p,?_,?_,?_,?_⟩
  · constructor
    · intro b
      obtain ⟨act,sh⟩ := (signal_iff m ok x).mp ((common p m x).mp b)
      exact (law_iff p ((sensitive p).mpr act)).mpr sh
    · exact fun s => (exact p ok x (det s)).1.mpr s
  · exact ⟨fun ⟨a,q⟩ => (exact p ok x a).2.1.mp q,
      fun s => ⟨det s,(exact p ok x (det s)).2.1.mpr s⟩⟩
  · intro s
    have r := ((exact p ok x (det s)).2.2.2 s).1
    subst t
    obtain ⟨_,tw,ch⟩ := (end_iff f hf d hd odd i l).2 A ha
    exact ⟨table,tw.mp table,ch.mp table⟩
  · intro a bad n q
    exact Nat.le_of_not_gt (fun low => bad (((exact p ok x a).2.2.1 n q).2 low))

theorem possible (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (ok : m.Test) (x : X) :
    ((∃ kit, Legal A kit ∧ tally kit = 7) ↔ Matches f twist) ∧
    ((∃ kit, Legal A kit ∧ CommonBit m x kit) ↔ Changes f d i) := by
  have h {kit : Kit} (p : Legal A kit) := boundary f hf d hd odd i l ha ok x p
  have q := (comparison f hf d hd odd i l A ha ok x).2.2.1
  have e : (∃ kit, Legal A kit ∧ CommonBit m x kit) ↔ Can A m x 16 := by
    constructor
    · rintro ⟨kit,p,b⟩
      exact ⟨kit,p,(h p).2.2.1.mpr ((h p).2.1.mp b)⟩
    · rintro ⟨kit,p,b⟩
      exact ⟨kit,p,(h p).2.1.mpr ((h p).2.2.1.mp b)⟩
  refine ⟨?_,e.trans q⟩
  constructor
  · rintro ⟨kit,p,b⟩
    exact ((h p).2.2.2.1 ((h p).1.mp b)).2.1
  · intro tw
    obtain ⟨kit,p,b⟩ := (comparison f hf d hd odd i l A ha ok x).1.mpr tw |>.1
    exact ⟨kit,p,(h p).1.mpr ((h p).2.2.1.mp b)⟩

-- A fully synchronized, visibly aligned, order-sensitive countermodel
-- if the extra bit may be stored. The bulk remains trivial.
theorem survives (ok : m.Test) (x : X) :
    ∃ A c, Decorates zero tt 0 0 A ∧ Table A D ∧ Legal A c ∧ Sensitive c ∧
      Models c false (wired false) ∧ Capacity m x c 32 ∧ ¬ SameLaw c ∧
      ¬ CommonBit m x c ∧ (∀ n, Capacity m x c n → 32 ≤ n) := by
  obtain ⟨_,A,dec,flat,_⟩ := Two.independent
  obtain ⟨kit,p,a,_,mD,cap,low,bad,_⟩ := aligned_flat flat ok x
  have e := boundary zero controls.1 tt (by unfold Central; decide) (by decide) 0 0 dec ok x p
  exact ⟨A,kit,dec,flat,p,a,mD,cap,bad,fun b => bad (e.2.1.mp b),low⟩

#print axioms detected
#print axioms class_product
#print axioms boundary
#print axioms possible
#print axioms survives
end TwistStudy.Memory.Joint
