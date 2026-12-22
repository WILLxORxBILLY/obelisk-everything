import Obelisk.Recovery
import Mathlib.Combinatorics.Hall.Finite
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.BigOperators

namespace Orientation
open Finset
variable {I J : Type} [Fintype I] [DecidableEq J]

-- Independent checks can be assigned distinct output sites in their supports.
theorem assign (support : I → Finset J) (check : (J → Bool) → I → Bool)
    (onto : Function.Surjective check)
    (locality : ∀ i x y, (∀ j ∈ support i, x j = y j) → check x i = check y i) :
    ∃ f : I → J, Function.Injective f ∧ ∀ i, f i ∈ support i := by
  classical
  apply (all_card_le_biUnion_card_iff_existsInjective' support).mp
  intro s
  let u := s.biUnion support
  let extend : (↥u → Bool) → J → Bool := fun b j => if h : j ∈ u then b ⟨j,h⟩ else false
  let g : (↥u → Bool) → ↥s → Bool := fun b i => check (extend b) i.val
  have hs : Function.Surjective g := by
    intro b
    obtain ⟨x,hx⟩ := onto (fun i => if h : i ∈ s then b ⟨i,h⟩ else false)
    refine ⟨fun j => x j.val, ?_⟩
    funext i
    unfold g
    refine (locality i.val _ x ?_).trans ?_
    · intro j hj
      have hu : j ∈ u := mem_biUnion.mpr ⟨i.val,i.property,hj⟩
      simp [extend,hu]
    · simp [hx,i.property]
  have h := Fintype.card_le_of_surjective g hs
  simp only [Fintype.card_fun,Fintype.card_bool,Fintype.card_coe] at h
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp h

variable {X T Y Z : Type}
def Recovers (read : X → Y) (target : X → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

-- All choices at the released sites share a single retained system.
theorem release (K kept : X → Prop) (law : T → X → Prop)
    (basis : ∀ x, kept x ↔ K x) (valid : ∀ t x, K x → law t x) (t : T) :
    (fun x => kept x ∧ law t x) = K := by
  funext x
  exact propext ⟨fun h => (basis x).mp h.1, fun h => ⟨(basis x).mpr h,valid t x h⟩⟩

theorem price (read : X → Y) (target : X → T) (sectionOf : T → X)
    (hit : ∀ t, target (sectionOf t) = t) (same : ∀ a b, read (sectionOf a) = read (sectionOf b))
    (code : T → Z) :
    Recovers (fun x => (read x,code (target x))) target ↔ Function.Injective code := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h a b hab
    have eq := h (sectionOf a) (sectionOf b) (Prod.ext (same a b) (by simp [hit,hab]))
    simpa only [hit] using eq
  · exact fun hin _ _ h => hin (congrArg Prod.snd h)

theorem lower [Fintype T] [Fintype Z] (read : X → Y) (target : X → T) (sectionOf : T → X)
    (hit : ∀ t, target (sectionOf t) = t) (same : ∀ a b, read (sectionOf a) = read (sectionOf b))
    (extra : X → Z) (ok : Recovers (fun x => (read x,extra x)) target) :
    Fintype.card T ≤ Fintype.card Z := by
  unfold Recovers at ok
  rw [Obelisk.recovery_iff_constant_on_fibres] at ok
  apply Fintype.card_le_of_injective (fun t => extra (sectionOf t))
  intro a b h
  have eq := ok (sectionOf a) (sectionOf b) (Prod.ext (same a b) h)
  simpa only [hit] using eq
end Orientation

namespace Orientation
-- Two alternative pairs intersecting at d give a second law for c.
theorem crossing {X : Type} (a b c d e f : X → Bool)
    (abc : ∀ x, c x = (a x != b x))
    (ade : ∀ x, a x = (d x != e x))
    (bdf : ∀ x, b x = (d x != f x)) :
    ∀ x, c x = (e x != f x) := by
  intro x
  rw [abc, ade, bdf]
  cases d x <;> cases e x <;> cases f x <;> rfl

-- A forced local law must be unique when every local choice extends.
theorem compulsory {N T : Type} (chosen : N → T) (possible : T → Prop)
    (sound : ∀ n, possible (chosen n)) (extendsTo : ∀ t, possible t → ∃ n, chosen n = t)
    (u : T) : (∀ n, chosen n = u) ↔ (∀ t, possible t → t = u) := by
  constructor
  · intro h t ht
    obtain ⟨n,rfl⟩ := extendsTo t ht
    exact h n
  · exact fun h n => h _ (sound n)

-- Every pattern of binary answers across disjoint parent pairs is attainable.
theorem split {T V : Type} (left right : T → V)
    (unique : Function.Injective left) (apart : ∀ a b, left a ≠ right b)
    (answer : T → Bool) :
    ∃ x : V → Bool, ∀ t, (x (left t) != x (right t)) = answer t := by
  classical
  let x := fun v => decide (∃ a, left a = v ∧ answer a = true)
  refine ⟨x, fun t => ?_⟩
  have no : x (right t) = false := by simp [x,apart]
  have yes : x (left t) = answer t := by simp [x,unique.eq_iff]
  rw [no,yes]
  cases answer t <;> rfl
end Orientation
