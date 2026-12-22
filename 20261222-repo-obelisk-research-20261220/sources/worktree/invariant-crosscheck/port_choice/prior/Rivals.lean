import Sharp

namespace PortPairs
open Obelisk.One Classical
noncomputable section
variable {P : Type} {H : Op P}

abbrev Rival (g : Act H) :=
  {S : Act H → Prop // (∀ z, S z → B z ≠ B g) ∧ ∃ z, S z}

def report (f g : Act H) (U : Act H → Prop) (r : Option (Rival g)) (t : Act H) : Prop :=
  (B f t = false ∨ U t) ∧ match r with
    | none => B g t = true
    | some S => Return.common (Return.edge B) S.val t

def distinguish (f g : Act H) (U : Act H → Prop) (r : Act H → Prop) :=
  decide (r ≠ report f g U none)

/-- An explicit decoder for arbitrary nonempty rival groups and any added set of columns. -/
theorem detects (h : Axiom H) (m : Room P) {f g : Act H} (k : B f g = true)
    {U : Act H → Prop} {u : Act H} (add : U u) (hidden : B f u = true)
    (r : Option (Rival g)) : distinguish f g U (report f g U r) = r.isSome := by
  cases r with
  | none => simp [distinguish]
  | some S =>
    apply decide_eq_true
    intro same
    have eq (t) (p : B f t = false ∨ U t) :
        Return.common (Return.edge B) S.val t ↔ B g t = true := by
      have e := congrFun same t
      simpa only [report,p,true_and] using Iff.of_eq e
    exact (restoration h m f g k).2 S.val ⟨S.property.1,fun t e => eq t (.inl e)⟩
      S.property.2 u hidden (eq u (.inr add))

theorem minimum_column (h : Axiom H) (m : Room P) {f g : Act H} (k : B f g = true)
    (U : Act H → Prop) :
    (∃ decode : {r // ∃ x, report f g U x = r} → Bool,
      ∀ x, decode ⟨report f g U x,x,rfl⟩ = Option.isSome x) ↔ ∃ t, U t ∧ B f t = true := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro adequate
    by_contra no
    obtain ⟨S,matchS,ne⟩ := (restoration h m f g k).1
    let R : Rival g := ⟨S,matchS.1,ne⟩
    have collide : report f g U none = report f g U (some R) := by
      funext t
      apply propext
      by_cases p : B f t = false
      · simpa only [report,p,true_or,true_and] using (matchS.2 t p).symm
      have miss : ¬ U t := fun z => no ⟨t,z,Bool.eq_true_of_not_eq_false p⟩
      simp [report,p,miss]
    exact Bool.false_ne_true (adequate _ _ collide)
  · rintro ⟨u,add,hidden⟩ x y e
    rw [← detects h m k add hidden x,← detects h m k add hidden y,e]

end
end PortPairs
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- AUDIT
#print axioms PortPairs.detects
#print axioms PortPairs.minimum_column
