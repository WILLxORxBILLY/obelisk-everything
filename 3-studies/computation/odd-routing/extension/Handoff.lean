import Mirror
namespace Continuing
open Compatibility
open Moving (active compose shift fill read Good Legal Pure)
open ObeliskV6.Bridges.QuaternionFourClass (G)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 16000000

-- Replace u by the crossed result, holding the two Q participants fixed.
def substituted (k r : Bool) (u v : G) : T :=
  ⟨compose r v u,v,first k (compose r) u v⟩
theorem changed : ∀ u v, active u v → ∀ k r,
    can k (compose r) (compose r v u) v u = false ∧
    can k (compose r) v (compose r v u) u = true ∧
    read r (substituted k r u v) = !(k == r) ∧
    Moving.step r (substituted k r u v) =
      (if k == r then ⟨0,v,first k (compose r) u v⟩
        else ⟨compose r v u,0,first k (compose r) u v⟩) := by decide +kernel

theorem redistribution (k r : Bool) (u v : G) (h : active u v) :
    (∃ w, shift (fill r true v u) w = substituted k r u v) ↔ k ≠ r := by
  constructor
  · rintro ⟨w,t⟩ rfl
    have a : active v u := (by decide : ∀ x y, active x y → active y x) u v h
    have d := Moving.address k true v u a w
    rw [t,(changed u v h k k).2.2.1] at d
    simp at d
  · intro n
    have t := (crossed u v h k r).1
    rw [ite_eq_right (fun e => n (eq_of_beq e))] at t
    refine ⟨[],?_⟩
    unfold substituted
    rw [t];rfl

theorem oldOrNew {f : Law} (l : Legal f) (p : Pure f) (g : Good f)
    (u v : G) (h : active u v) (k : Bool) :
    original k f u v = true ↔ Matches f (!k) := by
  constructor
  · intro e
    obtain ⟨r,a⟩ := (Moving.uniform l p).mp g
    rw [(restrictTest a u v h k).2] at e
    have t : (!k) = r := by revert e;cases k <;> cases r <;> decide
    rw [t];exact a
  · intro m
    rw [(restrictTest m u v h k).2]
    cases k <;> decide

theorem shortPrice (u v : G) (h : active u v) :
    let report := fun p : Bool × Bool => retires p.1 (compose p.2) u v
    ¬ Reads report Prod.snd ∧ Reads (fun p => (report p,p.1)) Prod.snd ∧
    (∀ (Z : Type) (tag : Bool × Bool → Z), Reads (fun p => (report p,tag p)) Prod.snd →
      tag (true,true) ≠ tag (false,false)) ∧
    ∀ k, Reads (fun r => report (k,r)) id := by
  intro report
  have e : report = relativeReport := funext (fun p => (crossed u v h p.1 p.2).2.1)
  rw [e]
  refine ⟨absolutePrice.1,absolutePrice.2.1,absolutePrice.2.2,?_⟩
  intro k
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b
  cases k <;> cases a <;> cases b <;> decide
