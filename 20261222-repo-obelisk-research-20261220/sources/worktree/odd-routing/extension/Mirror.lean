import Encounter
namespace Continuing
open Compatibility
open Moving (active axis compose)
open ObeliskV6.Bridges.QuaternionFourClass (G gmul)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 8000000

-- Inversion followed by a central sign for the extra C2 bit.
def mirror (x : G) := mark (high x) (gmul x (gmul x x))
theorem fixed : mirror 0 = 0 ∧ mirror 9 = 9 ∧ mirror 10 = 10 ∧ mirror 11 = 11 ∧
    ∀ x, mirror (mirror x) = x ∧ axis (mirror x) = axis x ∧
      (mirror x = 0 ↔ x = 0) := by decide +kernel
theorem reverseProduct : ∀ r x y,
    mirror (compose r x y) = compose (!r) (mirror x) (mirror y) := by decide +kernel
theorem conjugate (k r : Bool) (x u v : G) :
    let w := applyAt k (compose r) x u v
    let t := applyAt (!k) (compose (!r)) (mirror x) (mirror u) (mirror v)
    mirror w = t ∧ can k (compose r) x u v =
      can (!k) (compose (!r)) (mirror x) (mirror u) (mirror v) := by
  have h : ∀ y, axis (mirror y) = axis y ∧ ((mirror y == 0) = (y == 0)) := by decide
  have t : mirror (applyAt k (compose r) x u v) =
      applyAt (!k) (compose (!r)) (mirror x) (mirror u) (mirror v) := by
    unfold applyAt
    rw [reverseProduct,reverseProduct]
  refine ⟨t,?_⟩
  unfold can active
  rw [← t,(h u).1,(h v).1,(h _).1,(h _).2]

-- No number of such probes distinguishes the absolute convention.
-- Arbitrary wiring, an arbitrary list of requests, disabled writes stutter.
structure Request (I : Type) where
  dst : I
  own : I
  across : I
def ask {I : Type} (k r : Bool) (x : I → G) (q : Request I) :=
  can k (compose r) (x q.dst) (x q.own) (x q.across)
def advance {I : Type} [DecidableEq I] (k r : Bool) (x : I → G) (q : Request I) :=
  fun i => if i = q.dst ∧ ask k r x q = true then
    applyAt k (compose r) (x q.dst) (x q.own) (x q.across) else x i
def observe {I : Type} [DecidableEq I] (k r : Bool) (x : I → G) :
    List (Request I) → List ((I → Obelisk.Readings.MixedWrites.Persistent.V) × Bool)
  | [] => [(axis ∘ x,false)]
  | q :: qs => (axis ∘ x,ask k r x q) :: observe k r (advance k r x q) qs

theorem identical {I : Type} [DecidableEq I] (k r : Bool) (x : I → G)
    (qs : List (Request I)) :
    observe k r x qs = observe (!k) (!r) (mirror ∘ x) qs := by
  induction qs generalizing x with
  | nil =>
    have e : axis ∘ x = axis ∘ (mirror ∘ x) := by
      funext i;exact (fixed.2.2.2.2 (x i)).2.1.symm
    rw [observe,observe,e]
  | cons q qs ih =>
    have e : axis ∘ x = axis ∘ (mirror ∘ x) := by
      funext i;exact (fixed.2.2.2.2 (x i)).2.1.symm
    have t : ask k r x q = ask (!k) (!r) (mirror ∘ x) q :=
      (conjugate k r _ _ _).2
    have d : mirror ∘ advance k r x q = advance (!k) (!r) (mirror ∘ x) q := by
      funext i
      simp only [Function.comp_apply,advance,t]
      split
      · exact (conjugate k r _ _ _).1
      · rfl
    rw [observe,observe,e,t,ih,d]

def history {I : Type} [DecidableEq I] (x : I → G) (r : Bool) :=
  fun qs => observe r r x qs
theorem mirrorPrice {I : Type} [DecidableEq I] (x : I → G) (h : ∀ i, mirror (x i) = x i) :
    ¬ Reads (history x) id ∧ Reads (fun r => (history x r,r)) id ∧
    ∀ (Z : Type) (tag : Bool → Z), Reads (fun r => (history x r,tag r)) id →
      tag true ≠ tag false := by
  have eq : history x true = history x false := by
    funext qs
    have t := identical true true x qs
    rw [show mirror ∘ x = x from funext h] at t
    exact t
  have d : id true ≠ id false := by decide
  refine ⟨fun a => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp a _ _ eq),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b e;exact congrArg Prod.snd e
  · intro Z tag a e
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp a _ _ (Prod.ext eq e))
