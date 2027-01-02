import FieldEffect

/-! Exact scope of field sufficiency for the raw rational transport
experiment. A command-only bit is redundant for exact resolution.
A bit updated from a single binary field observation always suffices. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Auxiliary
open Joint Return Circuit.Routes
variable {m : Machine} {c : Kit} {A : Dec}

theorem independent {t : Bool} {s : Send} (p : Models c t s) (a : Sensitive c)
    (ok : m.Test) (x : X) (d : Rule Bool) (b : Bool) :
    Resolved m x c (fun w => scan d w b) ↔ Sufficient m x c := by
  constructor
  · intro h
    apply (sufficient_iff p a ok x).mpr
    apply Classical.byContradiction; intro bad
    obtain ⟨u,v,e,n,q⟩ := collision p a bad ok x
    exact n (h _ _ e (q Bool encBool enc_inj d b))
  · exact fun h u v eq _ => h u v eq

theorem selection (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (ok : m.Test) (x : X)
    (legal : Legal A c) (a : Sensitive c) :
    (∀ rule : Rule Bool, ∀ b, Resolved m x c (fun w => scan rule w b) ↔ Sufficient m x c) ∧
    (Effect m x c ↔ Sufficient m x c) ∧
    (Sufficient m x c ↔ SameLaw c) ∧
    (Sufficient m x c → Least m x c 16 ∧ Table A H ∧ Matches f twist ∧ Changes f d i) ∧
    (¬ Sufficient m x c → Least m x c 32 ∧
      ∀ rule b, Resolved m x c (feed m x rule b) →
        ∃ i y z, rule i y false ≠ rule i z false) ∧
    (∃ probe : X → Bool, ∃ change : Key → Bool → Bool,
      Resolved m x c (feed m x (fun j y b => b ^^ change j (probe y)) false)) ∧
    ∃ rule : Rule (Bool × Bool), Resolved m x c (fun w => scan rule w (false,false)) := by
  obtain ⟨t,table⟩ := available f hf d hd odd i l ha
  obtain ⟨s,p⟩ := (realizations table).1 c legal
  have eq := sufficient_iff p a ok x
  have size := sharp f hf d hd odd i l ha ok x legal a
  refine ⟨independent p a ok x,effect_iff p a ok x,eq,?_,?_,coupled p ok x,
    pairRule t s,four_states p ok x⟩
  · intro h
    have law := eq.mp h
    refine ⟨?_,(boundary f hf d hd odd i l ha ok x legal).2.2.2.1 law⟩
    exact size.elim (fun q => q.2.2.2) (fun q => False.elim (q.2.1 law))
  · intro h
    have bad : ¬ SameLaw c := fun law => h (eq.mpr law)
    exact ⟨size.elim (fun q => False.elim (bad q.2.1)) (fun q => q.2.2.2),
      fun rule b r => (must_read p a bad ok rule b r).2.2⟩

-- The existential quantifier over kits is essential for the converse.
theorem possible_effect (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (ok : m.Test) (x : X) :
    (∃ kit, Legal A kit ∧ Effect m x kit) ↔ Matches f twist := by
  have eq := (possible f hf d hd odd i l ha ok x).1
  obtain ⟨t,table⟩ := available f hf d hd odd i l ha
  rw [← eq]
  constructor
  · rintro ⟨kit,h,e⟩
    obtain ⟨s,p⟩ := (realizations table).1 kit h
    have a : Sensitive kit := by
      obtain ⟨u,v,q⟩ := e
      refine ⟨u,v,fun r => ?_⟩
      obtain ⟨_,_,n⟩ := q (u++v) r
      exact n rfl
    exact ⟨kit,h,(seven_iff p).mpr ((sufficient_iff p a ok x).mp
      ((effect_iff p a ok x).mp e))⟩
  · rintro ⟨kit,h,e⟩
    obtain ⟨s,p⟩ := (realizations table).1 kit h
    have law := (seven_iff p).mp e
    have a := detected p law
    exact ⟨kit,h,(effect_iff p a ok x).mpr ((sufficient_iff p a ok x).mpr law)⟩

#print axioms independent
#print axioms selection
#print axioms possible_effect
#print axioms flat_control
#print axioms bank
#print axioms must_read
end TwistStudy.Memory.Auxiliary
