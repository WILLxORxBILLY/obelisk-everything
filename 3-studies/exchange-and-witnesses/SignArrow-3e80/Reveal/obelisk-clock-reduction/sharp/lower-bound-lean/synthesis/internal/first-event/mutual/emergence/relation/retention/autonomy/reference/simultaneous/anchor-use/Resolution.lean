namespace Resolution
open Build Equalizer Compass RationalPorts RefFrame Pulse Synchrony Axis
noncomputable section

theorem mark (e f : motion) (a : e.val none=f.val none)
    (b : e.val (some 0)=f.val (some 0))
    (c : e.val (some 1)=f.val (some 1)) : e=f :=
  Price.frameEq (x:=(e,false,false)) (y:=(f,false,false))
    (Prod.ext a (Prod.ext b c))
theorem reject (e f : motion) (u : f.val none=e.val none)
    (h : deck f 1=deck e 1) (x : ℚ)
    (k : f.val (some 1)=e.val (some x)) (j : f.val (some (-1))=e.val (some (-x))) :
    x ≠ 3 ∧ x ≠ -3 := by
  have m : f.val (some 3) ∈ support (deck e 1) := by
    rw [← h,member];norm_num
  have t : Obelisk.One.s op none (some 1) (some (-1)) = some 3 := by
    rw [affine];norm_num
  rw [← t,f.property,u,k,j,← e.property,affine,member] at m
  constructor <;> intro d <;> subst x <;> norm_num [e.val.injective.eq_iff] at m
theorem classify (e f : motion) : data e=data f ↔ sheet l e=sheet l f := by
  rw [Axis.eq il]
  constructor
  · intro h
    have w := Compass.ordered
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at w
    obtain ⟨a,b⟩ := Prod.mk.inj (w _ _ h)
    change e.val none=f.val none at a
    change e.val (some 0)=f.val (some 0) at b
    have t : deck f 1=deck e 1 := (Prod.mk.inj h).1.symm
    have z : f.val (some 1) ∈ support (deck e 1) := by
      rw [← t,member];exact Or.inl rfl
    have anti (x : ℚ) (u : f.val (some 1)=e.val (some x)) :
        f.val (some (-1))=e.val (some (-x)) := by
      have v : Obelisk.One.s op none (some 0) (some 1) = some (-1) := by simp [affine]
      rw [← v,f.property,← a,← b,u,← e.property,affine];simp
    rw [member] at z
    rcases z with k|k|k|k
    · exact Or.inl (mark f e a.symm b.symm k)
    · right
      have w : (join l e).val (some 1)=e.val (some (-1)) := by
        change e.val (Obelisk.One.s op none (some 0) (some 1))=_
        rw [affine];simp
      obtain ⟨x,y⟩ := Prod.mk.inj (Shadow.keySame e)
      exact mark _ _ (a.symm.trans x.symm) (b.symm.trans y.symm) (k.trans w.symm)
    · exact ((reject e f a.symm t _ k (anti _ k)).1 (by norm_num)).elim
    · exact ((reject e f a.symm t _ k (anti _ k)).2 (by norm_num)).elim
  · rintro (rfl|rfl)
    · rfl
    · exact Prod.ext (stable _ _).symm (stable _ _).symm

theorem effective :
    Return.solve data (sheet l) ∧ Return.solve (sheet l) data ∧ ¬Return.solve data id := by
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,classify]
  exact ⟨fun _ _ d => d,fun _ _ d => d,fun h => Witness.movesLeft (identity op)
    (h _ _ (turn il _).symm)⟩

theorem exactPrice {Y : Type} (tag : motion → Y) :
    Return.solve (fun e => (data e,tag e)) id ↔ ∀ e, tag (join l e) ≠ tag e := by
  have d : l ≠ identity op := by
    intro k;apply Witness.movesLeft (identity op)
    rw [k];exact RefFrame.ext fun _ => rfl
  rw [← phasePrice il d tag]
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Prod.mk.injEq,classify]

theorem oneBit : ∃ tag : motion → Bool, Return.solve (fun e => (data e,tag e)) id := by
  classical
  let pick (S : Set motion) := if h : S.Nonempty then h.choose else identity op
  let tag := fun e => decide (e=pick (sheet l e))
  refine ⟨tag,(exactPrice _).mpr ?_⟩
  intro e
  have h : (sheet l e).Nonempty := ⟨e,Or.inl rfl⟩
  have k : pick (sheet l e) ∈ sheet l e := by
    simp only [pick,dite_eq_left h];exact h.choose_spec
  unfold tag;rw [turn il]
  rcases k with k|k
  · simp [k,(Witness.movesLeft e).symm]
  · change pick (sheet l e) = join l e at k
    simp [k,Witness.movesLeft e]

theorem invariantImpossible {Y : Type} (tag : motion → Y) (u : Synchrony.scalar tag) :
    ¬Return.solve (fun e => (data e,tag e)) id := by
  rw [exactPrice]
  intro k
  exact k (identity op) (by
    have a : join l (identity op)=join (identity op) l := RefFrame.ext fun _ => rfl
    rw [a,u])

theorem law (g : motion) :
    (Return.solve data (gate g) ↔ commute l g) ∧
    (Return.solve data (fun e => data (join g e)) ↔ commute l g) := by
  have c := criterion il g
  unfold post at c
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,classify] at c ⊢
  exact c
theorem ifBroken (g : motion) (k : ¬commute l g) :
    Return.solve (fun e => (data e,gate g e)) id ∧
    Return.solve (fun e => (data e,data (join g e))) id := by
  have c := exposure il g k
  unfold post at c
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Prod.mk.injEq,classify] at c ⊢
  exact c
end
end Resolution
