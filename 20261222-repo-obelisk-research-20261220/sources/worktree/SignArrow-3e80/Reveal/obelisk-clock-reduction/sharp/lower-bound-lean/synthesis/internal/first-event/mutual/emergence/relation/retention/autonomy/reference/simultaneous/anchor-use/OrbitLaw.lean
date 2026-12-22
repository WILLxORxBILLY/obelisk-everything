namespace OrbitLaw
open Axis Pulse RationalPorts Compass RefFrame Synchrony Resolution
noncomputable section
abbrev Packs := Equalizer.Input × Equalizer.Input
def naturalStep (F : motion → Packs) :=
  (∃ g, F (identity op) = data g) ∧
  ∀ a e f, F e = data f → F (join e a) = data (join f a)
def follow (g : motion) := fun e => data (join g e)
theorem form {F : motion → Packs} (h : naturalStep F) :
    ∃ g, F=follow g := by
  obtain ⟨g,k⟩ := h.1
  refine ⟨g,funext fun e => ?_⟩
  have e0 : join (identity op) e=e := RefFrame.ext fun _ => rfl
  simpa only [e0,follow] using h.2 e (identity op) g k
theorem natural (g : motion) : naturalStep (follow g) := by
  refine ⟨⟨g,congrArg data (RefFrame.ext fun _ => rfl)⟩,?_⟩
  intro a e f k
  rw [follow,classify,Axis.eq il] at k ⊢
  rcases k with rfl | rfl
  · exact Or.inl (RefFrame.ext fun _ => rfl)
  · exact Or.inr (RefFrame.ext fun _ => rfl)
theorem classification (F : motion → Packs) :
    naturalStep F ∧ Return.solve data F ↔ ∃ g, commute l g ∧ F=follow g := by
  constructor
  · rintro ⟨h,t⟩
    obtain ⟨g,rfl⟩ := form h
    exact ⟨g,(law g).2.mp t,rfl⟩
  · rintro ⟨g,c,rfl⟩
    exact ⟨natural _,(law g).2.mpr c⟩
theorem reverse {g : motion} (k : commute l g) : commute l (inverse g) := by
  apply RefFrame.ext;intro x
  have d := congrArg (fun f : motion => f.val (g.val.symm x)) k
  change g.val (l.val (g.val.symm x)) = l.val (g.val (g.val.symm x)) at d
  rw [Equiv.apply_symm_apply] at d
  change g.val.symm (l.val x) = l.val (g.val.symm x)
  apply g.val.injective;rw [Equiv.apply_symm_apply,d]
theorem noLoss {F : motion → Packs} (h : naturalStep F) (s : Return.solve data F) :
    Return.solve F data ∧ (∀ e, ∃ f, F f=data e) ∧ ¬Return.solve F id := by
  obtain ⟨g,k,rfl⟩ := (classification F).mp ⟨h,s⟩
  have r := (law _).2.mpr (reverse k)
  have u := effective.2.2
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at s r u
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨?_,?_,fun w => u (fun e f t => w _ _ (s _ _ t))⟩
  · intro e f t
    have q := r (join g e) (join g f) t
    have a (x : motion) : join (inverse g) (join g x)=x :=
      RefFrame.ext fun v => congrArg x.val (g.val.apply_symm_apply v)
    rwa [a,a] at q
  · intro e
    exact ⟨join (inverse g) e,congrArg data (RefFrame.ext fun v =>
      congrArg e.val (g.val.symm_apply_apply v))⟩
theorem point (f : motion → Pt) (h : ∀ a e, f (join e a)=a.val (f e)) :
    Return.solve data f ↔ f (identity op)=none ∨ f (identity op)=some 0 := by
  have d : f=(fun e : motion => e.val (f (identity op))) := by
    funext e;have k := h e (identity op)
    rwa [show join (identity op) e=e from RefFrame.ext fun _ => rfl] at k
  have b : Return.solve data f ↔ Return.solve (sheet l) f := by
    simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,classify]
  rw [b]
  conv => lhs;arg 2;rw [d]
  exact easy sentence (by simp) Concrete.roomPt _
end
end OrbitLaw
