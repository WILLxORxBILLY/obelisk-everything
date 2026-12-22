namespace Alphabet
open RefFrame
noncomputable section
variable {P B C Y : Type} {H : Obelisk.One.Op P}
def equivariant (R : Aut H → B) :=
  ∀ a e f, R e=R f → R (join e a)=R (join f a)
def hidden (R : Aut H → B) := {g | R g=R (identity H)}
def values (R : Aut H → B) (T : Aut H → C) :=
  {v : C // ∃ g ∈ hidden R, T g=v}
def delta (e f : Aut H) := join f (inverse e)
theorem back (e f : Aut H) : join (delta e f) e=f :=
  RefFrame.ext fun _ => e.val.apply_symm_apply _
theorem unit (e : Aut H) : delta e e=identity H :=
  RefFrame.ext fun _ => e.val.symm_apply_apply _
theorem kernel {R : Aut H → B} (r : equivariant R) (e f : Aut H) :
    R f=R e ↔ delta e f ∈ hidden R := by
  change _ ↔ R (delta e f)=R (identity H)
  constructor
  · intro t;rw [← unit e];exact r (inverse e) f e t
  · intro t
    have h := r e _ _ t
    rwa [back,show join (identity H) e=e from RefFrame.ext fun _ => rfl] at h
theorem order {R : Aut H → B} {T : Aut H → C} (r : equivariant R) (s : equivariant T) :
    Return.solve R T ↔ hidden R ⊆ hidden T := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun k g m => k g (identity H) m,fun k e f t => (kernel s f e).mpr (k ((kernel r f e).mp t))⟩
theorem price {R : Aut H → B} {T : Aut H → C} (r : equivariant R) (s : equivariant T) :
    (∃ tag : Aut H → Y, Return.solve (fun e => (R e,tag e)) T) ↔
    ∃ code : values R T → Y, Function.Injective code := by
  classical
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨tag,k⟩
    let pick := fun v : values R T => v.property.choose
    have h (v : values R T) : R (pick v)=R (identity H) ∧ T (pick v)=v.val :=
      v.property.choose_spec
    refine ⟨fun v => tag (pick v),?_⟩
    intro u v a
    exact Subtype.ext ((h u).2.symm.trans ((k (pick u) (pick v)
      (Prod.ext ((h u).1.trans (h v).1.symm) a)).trans (h v).2))
  · rintro ⟨code,inj⟩
    let origin (v : B) := if h : ∃ e, R e=v then h.choose else identity H
    have o (e) : R (origin (R e))=R e := by
      have k : ∃ f, R f=R e := ⟨e,rfl⟩
      simp only [origin,dite_eq_left k];exact k.choose_spec
    let index := fun e => delta (origin (R e)) e
    let label := fun e => (⟨T (index e),index e,(kernel r _ _).mp (o e).symm,rfl⟩ : values R T)
    refine ⟨fun e => code (label e),?_⟩
    intro e f h
    obtain ⟨p,q⟩ := Prod.mk.inj h
    have w : T (delta (origin (R e)) e)=T (delta (origin (R f)) f) :=
      congrArg Subtype.val (inj q)
    rw [p] at w
    have d := s (origin (R f)) _ _ w
    rwa [back,back] at d
end
end Alphabet
