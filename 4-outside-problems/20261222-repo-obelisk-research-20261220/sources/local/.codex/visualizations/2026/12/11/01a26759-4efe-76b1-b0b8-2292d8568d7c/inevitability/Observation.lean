/-!
Given a class of possible cases and any family of conclusions, when can
every conclusion be recovered after forgetting some of the original data?
The proof works for arbitrary index types and does not require a choice function.
-/

namespace Necessity
universe u v w
variable {X : Type u} {Y : Type v} {I : Type w}

def Recovers (valid : X → Prop) (keep : X → Y) (claim : I → X → Prop) : Prop :=
  ∃ readout : I → Y → Prop, ∀ i x, valid x → (readout i (keep x) ↔ claim i x)

theorem recovers_iff (valid : X → Prop) (keep : X → Y) (claim : I → X → Prop) :
    Recovers valid keep claim ↔
    ∀ x y, valid x → valid y → keep x = keep y → ∀ i, (claim i x ↔ claim i y) := by
  constructor
  · rintro ⟨f,h⟩ x y hx hy e i
    exact (h i x hx).symm.trans ((iff_of_eq (congrArg (f i) e)).trans (h i y hy))
  · intro h
    refine ⟨fun i data => ∃ x, valid x ∧ keep x = data ∧ claim i x, ?_⟩
    intro i x hx
    constructor
    · rintro ⟨y,hy,eq,yes⟩
      exact (h y x hy hx eq i).mp yes
    · intro yes
      exact ⟨x,hx,rfl,yes⟩

/-- The full truth profile is the coarsest sufficient observation, in the
sense that every sufficient observation distinguishes all different profiles. -/
def profile (claim : I → X → Prop) (x : X) (i : I) := claim i x

theorem profileSuffices (valid : X → Prop) (claim : I → X → Prop) :
    Recovers valid (profile claim) claim :=
  ⟨fun i data => data i,fun _ _ _ => Iff.rfl⟩

theorem profileMinimal (valid : X → Prop) (keep : X → Y) (claim : I → X → Prop) :
    Recovers valid keep claim ↔
    ∀ x y, valid x → valid y → keep x = keep y → profile claim x = profile claim y := by
  rw [recovers_iff]
  constructor
  · intro h x y hx hy e
    exact funext fun i => propext (h x y hx hy e i)
  · intro h x y hx hy e i
    exact iff_of_eq (congrFun (h x y hx hy e) i)

/-- A single differing conclusion is a counterexample to total recovery. -/
theorem obstruction {valid : X → Prop} {keep : X → Y} {claim : I → X → Prop}
    {x y : X} {i : I} (hx : valid x) (hy : valid y) (e : keep x = keep y)
    (a : claim i x) (b : ¬ claim i y) : ¬ Recovers valid keep claim := by
  intro h
  exact b (((recovers_iff _ _ _).mp h x y hx hy e i).mp a)

#print axioms recovers_iff
#print axioms profileSuffices
#print axioms profileMinimal
#print axioms obstruction
end Necessity
