namespace Spectrum
open RefFrame Worlds RationalPorts Synchrony
noncomputable section
def reverse : motion := ⟨neg,natural reflected⟩
def slide : motion := ⟨tr (-20),natural (translated _)⟩
def quarter : motion := ⟨inversion.trans neg,natural (compose inverted reflected)⟩
theorem common (f : motion) (x : Pt) :
    shared {identity op,f} x ↔ f.val x = x := by
  rw [equalizer]
  constructor
  · rintro ⟨_,p⟩
    exact (p _ (Or.inr rfl)).trans (p _ (Or.inl rfl)).symm
  · intro w;refine ⟨x,fun g k => ?_⟩
    rcases k with rfl|rfl
    · rfl
    · exact w
theorem zero (x : Pt) : ¬shared {identity op,quarter} x := by
  rw [common]
  cases x with
  | none => simp [quarter,neg,inversion,RationalPorts.flip]
  | some r =>
    by_cases d : r=0
    · simp [quarter,neg,inversion,RationalPorts.flip,d]
    · simp [quarter,neg,inversion,RationalPorts.flip,d]
      intro e
      have g := congrArg (fun t : ℚ => t*r) e
      simp [d] at g
      nlinarith [sq_nonneg r]
theorem one (x : Pt) : shared {identity op,slide} x ↔ x=none := by
  rw [common]
  cases x <;> norm_num [slide,tr]
theorem two (x : Pt) : shared {identity op,reverse} x ↔ x=none ∨ x=some 0 := by
  rw [common]
  cases x with
  | none => simp [reverse,neg]
  | some x =>
    simp only [reverse,neg,Equiv.coe_fn_mk,Option.map_some,Option.some.injEq,reduceCtorEq,false_or]
    constructor <;> intro t <;> linarith
theorem all (x : Pt) : shared {identity op} x :=
  (full _).mpr (Set.subsingleton_singleton) x

theorem valid (i j : Bool) :
    avoid (Raw.B j) (Raw.A i) (identity op) ∧
    avoid (Raw.B j) (Raw.A i) reverse ∧
    avoid (Raw.B j) (Raw.A i) slide ∧
    avoid (Raw.B j) (Raw.A i) quarter := by
  have d : ∀ i j, ∀ x ∈ Raw.B j, x ∉ Raw.A i ∧ neg x ∉ Raw.A i ∧
      tr (-20) x ∉ Raw.A i ∧ neg (inversion x) ∉ Raw.A i := by decide +kernel
  exact ⟨fun x p => (d i j x p).1,fun x p => (d i j x p).2.1,
    fun x p => (d i j x p).2.2.1,fun x p => (d i j x p).2.2.2⟩
end
end Spectrum
