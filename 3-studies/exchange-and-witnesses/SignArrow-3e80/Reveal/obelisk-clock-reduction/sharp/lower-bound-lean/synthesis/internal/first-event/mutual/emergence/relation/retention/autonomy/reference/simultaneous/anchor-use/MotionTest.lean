namespace MotionTest
open Build Compass Pulse Axis RefFrame Synchrony RationalPorts Obelisk.One OrbitLaw
noncomputable section
def g : motion := exchange sentence (some 1) (some (-1))
theorem comm : commute l g := by
  apply (anchors sentence Concrete.roomPt l (by norm_num : (some (1:ℚ)) ≠ some (-1))).mpr
  right
  change s op none (some 0) (some 1)=some (-1) ∧ s op none (some 0) (some (-1))=some 1
  norm_num [affine]
theorem flips : g.val none = some 0 ∧ g.val (some 0)=none := by
  change s op (some 1) (some (-1)) none=some 0 ∧ s op (some 1) (some (-1)) (some 0)=none
  norm_num [Unlabelled.arithmetic,Unlabelled.turn]
theorem moves (e : motion) : follow g e ≠ data e := by
  have k := ordered
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
  intro h
  have a : e.val (g.val none)=e.val none := (Prod.mk.inj (k _ _ h)).1
  rw [flips.1] at a;exact (canon e).ne a.symm
theorem active : Return.solve data (gate g) ∧ Return.solve data (follow g) ∧
    Return.solve (follow g) data ∧ ¬Return.solve (follow g) id ∧
    ∀ e, follow g e ≠ data e ∧ follow g (join g e)=data e := by
  have h := (Resolution.law g).2.mpr comm
  have u := noLoss (natural g) h
  exact ⟨(Resolution.law g).1.mpr comm,h,u.1,u.2.2,fun e =>
    ⟨moves e,congrArg data (Tandem.undo (a:=g) (Tandem.swap sentence _ _) e)⟩⟩
def inner (D : Equalizer.Input) (a b : Pt) :=
  {x ∈ support D | s op a x (s op a b x) ∈ support D}
theorem select (e : motion) : inner (deck e 1) (e.val none) (e.val (some 0))=edge e 1 := by
  ext x
  constructor
  · rintro ⟨u,v⟩
    rw [member] at u
    rcases u with rfl|rfl|rfl|rfl
    · exact Or.inl rfl
    · exact Or.inr rfl
    · rw [← e.property,← e.property,affine,affine,member] at v
      norm_num [e.val.injective.eq_iff] at v
    · rw [← e.property,← e.property,affine,affine,member] at v
      norm_num [e.val.injective.eq_iff] at v
  · rintro (rfl|rfl) <;> constructor
    · exact (member _ _ _).mpr (Or.inl rfl)
    · rw [← e.property,← e.property,affine,affine,member];norm_num
    · exact (member _ _ _).mpr (Or.inr (Or.inl rfl))
    · rw [← e.property,← e.property,affine,affine,member];norm_num
end
end MotionTest
