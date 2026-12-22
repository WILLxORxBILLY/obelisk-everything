namespace EndToEnd
open Pulse RefFrame RationalPorts Witness Synchrony
noncomputable section
variable {Y : Type}
def common (w : State) := Orbit.cls menu (left w).1
def aligned (e : motion) : State := ((e,false,false),false)
def crossed (e : motion) : State := ((join l e,false,false),true)
theorem onLeft (e : motion) : left (crossed e) = left (aligned e) :=
  Prod.ext (Tandem.undo il _) rfl
theorem onRight (e : motion) :
    right (crossed e) = right (aligned (join p e)) := rfl

theorem agreementStep (goal : State → Y) (u : Return.solve A goal) (v : Return.solve B goal)
    (e : motion) : goal (aligned e) = goal (aligned (join p e)) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u v
  exact (u _ _ ((leftRaw _ _).mpr (onLeft e).symm)).trans
    (v _ _ ((rightRaw _ _).mpr (onRight e)))

theorem commonLaw (goal : State → Y) :
    Return.solve A goal ∧ Return.solve B goal ↔ Return.solve common goal := by
  constructor
  · rintro ⟨u,v⟩
    have step := agreementStep goal u v
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u v ⊢
    have plain (w : State) : goal w = goal (aligned (left w).1) := by
      let z : State := (((left w).1,(left w).2,false),false)
      exact (u w z ((leftRaw _ _).mpr rfl)).trans (v z (aligned (left w).1) ((rightRaw _ _).mpr rfl))
    have jump (e h : motion) (r : h ∈ menu) :
        goal (aligned e) = goal (aligned (join h e)) := by
      rcases r with rfl|rfl
      · rw [show join (identity op) e = e from RefFrame.ext fun _ => rfl]
      · exact step _
    have chain {e f : motion} (k : Orbit.Chain menu e f) :
        goal (aligned e) = goal (aligned f) := by
      induction k with
      | stay => rfl
      | link i j d => exact (jump _ _ i).trans ((congrArg (fun g => goal (aligned g)) d).trans
          (jump _ _ j).symm)
      | back _ t => exact t.symm
      | glue _ _ t w => exact t.trans w
    intro x y t
    exact (plain x).trans ((chain (Orbit.same.mp t)).trans (plain y).symm)
  · intro h
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h
    simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,leftRaw,rightRaw]
    refine ⟨fun x y u => h x y (congrArg (fun g : motion × Bool => Orbit.cls menu g.1) u),?_⟩
    intro x y d
    obtain ⟨g,i,k⟩ := (realized (left x).1 (right x).1).mp (current x)
    obtain ⟨f,j,z⟩ := (realized (left y).1 (right y).1).mp (current y)
    exact h x y (Orbit.same.mpr (.link i j (k.symm.trans ((congrArg Prod.fst d).trans z))))

theorem anyCommon {Z : Type} [Finite Z] (goal : State → Y)
    (a : Return.solve A goal) (b : Return.solve B goal) (tag : State → Z) :
    ¬Return.solve (fun w => (goal w,tag w)) (fun w => (left w).1) := by
  have g := (commonLaw goal).mp ⟨a,b⟩
  intro h
  apply Escape.noFinite (fun e => tag (aligned e))
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at g h ⊢
  exact fun e f k => h (aligned e) (aligned f)
    (Prod.ext (g _ _ (Prod.mk.inj k).1) (Prod.mk.inj k).2)

theorem attainable :
    Return.solve A common ∧ Return.solve B common ∧
      ∃ tag : State → ℕ, Return.solve (fun w => (common w,tag w)) (fun w => (left w).1) := by
  obtain ⟨a,b⟩ := (commonLaw common).mpr
    (by rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres];exact fun _ _ t => t)
  obtain ⟨tag,u⟩ := Orbit.countable menu
  refine ⟨a,b,fun w => tag (left w).1,?_⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u ⊢
  exact fun _ _ t => u _ _ t

theorem forgotten (read : State → Y) (k : ∀ w, read (Witness.flip w)=read w) :
    ¬Return.solve (fun w => fun n : ℕ => read (Witness.flip^[n] w)) pose := by
  have t := (maximal read).mpr k
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at t
  exact blind _ (identity op,false,false) (funext fun n => t _ _ (repeated _ n))

theorem phaseChange (d : SeedData) : A (d,false) ≠ A (d,true) := by
  intro h
  exact movesLeft d.1 (Prod.mk.inj ((leftRaw _ _).mp h)).1

theorem noErasure : Return.solve (fun w => (A (Witness.flip w),B (Witness.flip w))) id := by
  have d := joint
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at d ⊢
  exact fun _ _ k => reverse.injective (d _ _ k)

theorem counterexample :
    Obelisk.One.Axiom op ∧
    (∀ x : Price.Lab, Disjoint (Raw.L x) (Raw.R x)) ∧
    (¬Return.solve Raw.L Raw.R ∧ ¬Return.solve Raw.R Raw.L) ∧
    (Return.solve Raw.L Prod.fst ∧ Return.solve Raw.R Prod.fst) ∧
    Tandem.closed l l (Tandem.diag op) ∧
    Function.Involutive (Tandem.change l l) ∧
    ∀ e, Tandem.change l l (e,e) ≠ (e,e) :=
  ⟨sentence,Raw.disjoint,Raw.survives.2.1,Raw.survives.2.2.1,active⟩
end
end EndToEnd
