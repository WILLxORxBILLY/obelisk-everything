import CarryControl

/-! Start an experiment after the word has finished. The policy sees
the two fields, with arbitrary recall from then on. No boundary label,
word or pre-existing transcript is made available to the policy. -/
namespace TwistStudy.Memory.Auxiliary
open Joint Return
variable {m : Machine} {t : Bool} {s : Send} {c : Kit} {x : X}

abbrev Policy := List X → Key
def future (m : Machine) (policy : Policy) : Nat → List X → X → List X
  | 0, _, y => [y]
  | n+1, trace, y =>
    let i := policy (y::trace)
    y :: future m policy n (y::trace) (Joint.actual m y [i])

def observe (m : Machine) (x : X) (w : Path) (p : Policy) (n : Nat) :=
  future m p n [] (Joint.actual m x w)

theorem fields (m : Machine) (x : X) (u v : Path) :
    (∀ p n, observe m x u p n = observe m x v p n) ↔
    Joint.actual m x u = Joint.actual m x v := by
  constructor
  · intro h
    exact (List.cons.inj (h (fun _ => 0) 0)).1
  · intro h p n
    unfold observe
    rw [h]

-- One instance of one ordering can be separated from all representatives
-- of the other class. Tests may depend on the rival representative.
def Effect (m : Machine) (x : X) (c : Kit) :=
  ∃ u v, ∀ w, Equivalent c w (v++u) →
    ∃ p n, observe m x (u++v) p n ≠ observe m x w p n

-- In the failed branch every swap can be matched at the very same
-- field point, against every field-only continuation simultaneously.
theorem invisible (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (x : X) (u v : Path) :
    ∃ w, Equivalent c w (v++u) ∧
      ∀ policy n, observe m x (u++v) policy n = observe m x w policy n := by
  have casesE : ∀ t y z, prod t y z = prod t z y ∨ flip t (prod t y z) = prod t z y :=
    by decide +kernel
  rcases casesE t (away t s u) (away t s v) with e|e
  · refine ⟨u++v,?_,fun _ _ => rfl⟩
    rw [p,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2,e]
  · obtain ⟨l,r,h,g⟩ := loop_exists p a bad
    refine ⟨loopWord l r ++ (u++v),?_,(fields m x _ _).mpr ((same m ok x _ _).mpr ?_)⟩
    · rw [p,(Joint.append _ _ _ _).2,g,(Joint.append _ _ u v).2,(Joint.append _ _ v u).2]
      exact e
    · rw [(Joint.append t s (loopWord l r) _).1,h,(unitG _).1]

theorem effect_iff (p : Models c t s) (a : Sensitive c) (ok : m.Test) (x : X) :
    Effect m x c ↔ Sufficient m x c := by
  constructor
  · rintro ⟨u,v,h⟩
    apply (sufficient_iff p a ok x).mpr
    apply Classical.byContradiction; intro bad
    obtain ⟨w,e,q⟩ := invisible p a bad ok x u v
    obtain ⟨k,n,d⟩ := h w e
    exact d (q k n)
  · intro h
    obtain ⟨u,v,r⟩ := a
    refine ⟨u,v,fun w e => ⟨fun _ => 0,0,fun eq => r ?_⟩⟩
    have sameX : Joint.actual m x (u++v) = Joint.actual m x w := (List.cons.inj eq).1
    exact (p _ _).mpr (((p _ _).mp (h _ _ sameX)).trans ((p _ _).mp e))

#print axioms fields
#print axioms invisible
#print axioms effect_iff
end TwistStudy.Memory.Auxiliary
