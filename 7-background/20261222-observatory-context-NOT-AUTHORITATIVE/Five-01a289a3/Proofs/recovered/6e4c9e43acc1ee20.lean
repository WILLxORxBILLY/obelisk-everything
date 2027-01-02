import Otherness
import Mathlib.SetTheory.Cardinal.Finite

/-! On arbitrary carriers, with unrestricted auxiliary encodings, the exact
cost of a simultaneous repair is the largest number of different demanded
answers at a single old record. No assumption about linearity, the state
cardinality, or computability of a decoder is used. -/
set_option autoImplicit false
namespace Obeliskal
open Forcing
variable {X Y Z A I : Type}

def Answers (r : X → Y) (f : X → Z) (y : Y) : Set Z :=
  {z | ∃ x, r x = y ∧ f x = z}

theorem auxiliary (r : X → Y) (f : X → Z) (A : Type) :
    (∃ p : X → A, Recovers (augment r p) f) ↔
      ∀ y, Nonempty (Answers r f y ↪ A) := by
  classical
  constructor
  · rintro ⟨p,h⟩ y
    have lift (z : Answers r f y) : ∃ x, r x = y ∧ f x = z.val := z.property
    choose u hu using lift
    refine ⟨⟨fun z => p (u z), ?_⟩⟩
    intro a b e
    apply Subtype.ext
    exact (hu a).2.symm.trans
      (((fibre _ _).mp h _ _ (Prod.ext ((hu a).1.trans (hu b).1.symm) e)).trans (hu b).2)
  · intro h
    let c := fun y => Classical.choice (h y)
    let p : X → A := fun x => c (r x) ⟨f x,x,rfl,rfl⟩
    refine ⟨p,(fibre _ _).mpr ?_⟩
    intro x x' he
    have hv : r x = r x' := congrArg Prod.fst he
    have hh : p x = p x' := congrArg Prod.snd he
    have fix (y : Y) (v : X) (e : r v = y) :
        p v = c y ⟨f v,v,e,rfl⟩ := by subst y; rfl
    rw [fix (r x') x hv,fix (r x') x' rfl] at hh
    exact congrArg Subtype.val ((c (r x')).injective hh)

theorem bounded (r : X → Y) (f : X → Z) (n : Nat) :
    (∃ p : X → Fin n, Recovers (augment r p) f) ↔
    ∀ y, Finite (Answers r f y) ∧ Nat.card (Answers r f y) ≤ n := by
  rw [auxiliary]
  refine forall_congr' fun y => ?_
  constructor
  · rintro ⟨g⟩
    exact ⟨Finite.of_injective g g.injective,
      by simpa using Nat.card_le_card_of_injective g g.injective⟩
  · rintro ⟨hf,h⟩
    let := hf
    have he : Cardinal.mk (Answers r f y) ≤ Cardinal.mk (Fin n) := by
      rw [← Nat.cast_card, ← Nat.cast_card, Nat.card_fin, Nat.cast_le]
      exact h
    exact he

theorem simultaneous (r : X → Y) (f : I → X → Z) (n : Nat) :
    (∃ p : X → Fin n, ∀ i, Recovers (augment r p) (f i)) ↔
    ∀ y, Finite (Answers r (fun x i => f i x) y) ∧
      Nat.card (Answers r (fun x i => f i x) y) ≤ n := by
  rw [← bounded]
  refine exists_congr fun p => ?_
  constructor
  · intro h
    exact (fibre _ _).mpr fun x x' e => funext fun i => (fibre _ _).mp (h i) x x' e
  · intro h i
    exact (fibre _ _).mpr fun x x' e => congrFun ((fibre _ _).mp h x x' e) i

def future (f : X → Z) (step : X → A → X) (x : X) (w : List A) :=
  f (List.foldl step x w)

/-- Characterization by all deterministic observers closed under the action.
    For a restricted legal language of actions an observer must also record
    legality, or the state must be extended before using this statement. -/
theorem future_minimal (r : X → Y) (f : X → Z) (step : X → A → X)
    (output : Recovers r f)
    (stable : ∀ a, Recovers r (fun x => r (step x a))) :
    Recovers r (future f step) := by
  apply (fibre _ _).mpr
  intro x x' e
  funext w
  induction w generalizing x x' with
  | nil => exact (fibre _ _).mp output x x' e
  | cons a w ih => exact ih _ _ ((fibre _ _).mp (stable a) x x' e)

theorem future_closed (f : X → Z) (step : X → A → X) :
    Recovers (future f step) f ∧
      ∀ a, Recovers (future f step) (fun x => future f step (step x a)) :=
  ⟨(fibre _ _).mpr (fun _ _ e => congrFun e []), continuation f step⟩

#print axioms auxiliary
#print axioms bounded
#print axioms simultaneous
#print axioms future_minimal
#print axioms future_closed
end Obeliskal
