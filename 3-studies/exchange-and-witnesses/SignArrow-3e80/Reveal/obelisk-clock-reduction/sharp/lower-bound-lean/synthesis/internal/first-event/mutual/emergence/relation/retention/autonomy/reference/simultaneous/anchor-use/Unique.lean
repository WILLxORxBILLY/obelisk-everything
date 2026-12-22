namespace Unique
open Build Compass Pulse Axis RefFrame Synchrony RationalPorts Shared
noncomputable section
def base := identity op
def cov (S : motion → Set Pt) :=
  ∀ (a e : motion) x, a.val x ∈ S (join e a) ↔ x ∈ S e
theorem possible : Shared.common poles ∧ cov poles ∧
    ∀ e, (poles e).Finite ∧ (poles e).Nonempty := by
  have r (t : ℚ) (d : t ≠ 0) : Return.solve (fun e => deck e t) poles := by
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro e f t'
    rw [← construct _ _ d,← construct f _ d,t']
  refine ⟨⟨r _ one_ne_zero,r _ (by norm_num)⟩,?_,fun e =>
    ⟨Set.finite_singleton _ |>.insert _,_,Or.inl rfl⟩⟩
  intro a e x
  simp [poles,join,a.val.injective.eq_iff]
theorem transport {S : motion → Set Pt} (u : cov S) (e : motion) (x : Pt) :
    e.val x ∈ S e ↔ x ∈ S base := by
  have k := u e base x
  rwa [show join base e=e from RefFrame.ext fun _ => rfl] at k
theorem escape {S : motion → Set Pt} (u : cov S) (c : Shared.common S)
    (fin : (S base).Finite) (x : ℚ) (d : x ≠ 0) : some x ∉ S base := by
  intro h
  have m (n : ℕ) : some (4^n*x) ∈ S base := by
    have y := (transport u (walk base n) (some x)).mpr h
    rw [power _ _ _ d, (Prod.mk.inj (retained c base n)).1] at y
    exact y
  let g : ℕ → S base := fun n => ⟨_,m n⟩
  have inc : StrictMono (fun n : ℕ => (4:ℚ)^n) := by
    apply strictMono_nat_of_lt_succ
    intro n;rw [pow_succ];linarith [Shared.positive n]
  have i : Function.Injective g := by
    intro a b t
    have j : some ((4:ℚ)^a*x)=some (4^b*x) := congrArg Subtype.val t
    exact inc.injective (mul_right_cancel₀ d (Option.some.inj j))
  have : Finite (S base) := fin.to_subtype
  have : Finite ℕ := Finite.of_injective _ i
  exact not_finite ℕ

theorem force {S : motion → Set Pt} (u : cov S) (c : Shared.common S)
    (fin : (S base).Finite) (ne : (S base).Nonempty) : S=poles := by
  have sub (x : Pt) (h : x ∈ S base) : x=none ∨ x=some 0 := by
    cases x with
    | none => exact Or.inl rfl
    | some x =>
      right;exact congrArg some (Classical.byContradiction fun j => escape u c fin x j h)
  have sw : none ∈ S base ↔ some 0 ∈ S base := by
    obtain ⟨f,t,i,_⟩ := ambiguity base _ one_ne_zero
    have a := c.1
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at a
    have g := (transport u f none).symm
    rw [i,a _ _ t] at g;exact g
  have two : none ∈ S base ∧ some 0 ∈ S base := by
    obtain ⟨x,h⟩ := ne
    rcases sub x h with rfl|rfl
    · exact ⟨h,sw.mp h⟩
    · exact ⟨sw.mpr h,h⟩
  funext e;ext x
  obtain ⟨y,rfl⟩ := e.val.surjective x
  rw [transport u]
  simp only [poles,Set.mem_insert_iff,Set.mem_singleton_iff,e.val.injective.eq_iff]
  exact ⟨sub y,by rintro (rfl|rfl);exact two.1;exact two.2⟩
theorem orderPrice : ∃ tag : motion → Bool, Return.solve (fun e => (poles e,tag e)) key := by
  classical
  let pick (D : Set Pt) := if v : D.Nonempty then v.choose else none
  have mem (e : motion) : pick (poles e) ∈ poles e := by
    have h : (poles e).Nonempty := ⟨_,Or.inl rfl⟩
    simp only [pick,dite_eq_left h];exact h.choose_spec
  refine ⟨fun e => decide (pick (poles e)=e.val none),?_⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro e f g
  obtain ⟨i,k⟩ := Prod.mk.inj g
  have c : poles e=poles f := i
  have z : e.val none ∈ poles f := c ▸ (show e.val none ∈ poles e from Or.inl rfl)
  have w : e.val (some 0) ∈ poles f := c ▸ (show e.val (some 0) ∈ poles e from Or.inr rfl)
  rcases z with a|a <;> rcases w with b|b
  · exact ((canon e).ne (a.trans b.symm)).elim
  · exact Prod.ext a b
  · change e.val none=f.val (some 0) at a
    change decide (pick (poles e)=e.val none) = decide (pick (poles f)=f.val none) at k
    rw [i,a] at k
    have h : f.val none ≠ f.val (some 0) := (canon f).ne
    rcases mem f with v|v
    · simp [v,h] at k
    · change pick (poles f)=f.val (some 0) at v
      simp [v,h.symm] at k
  · exact ((canon e).ne (a.trans b.symm)).elim
end
end Unique
