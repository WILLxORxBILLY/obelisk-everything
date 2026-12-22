import Sign
namespace Succession
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)

def future (k : Law) (s : Meet) : List Bool → V × V × V
  | [] => see s
  | i :: w => future k (fire k i s) w

theorem visible (k : Law) (i : Bool) {s u : Meet} (h : see s = see u) :
    see (fire k i s) = see (fire k i u) := by
  simp only [see,Prod.mk.injEq] at h
  cases i <;> simp [fire,see,left,right,k.showAdd,h.1,h.2.1,h.2.2]

theorem futures (k : Law) {s u : Meet} (h : see s = see u) :
    future k s = future k u := by
  funext w
  induction w generalizing s u with
  | nil => exact h
  | cons i w ih => exact ih (visible k i h)

-- Observe every visible continuation, starting on adjacent full states
-- of an actual orbit. The current choice alone is the target.
theorem hidden {k : Law} {p : Meet → Bool} (f : Facing k p)
    {s : Meet} (t : Triangle s) :
    let atFull := fun i : Bool => if i then two k p s else s
    let record := fun i => future k (atFull i)
    let choice := fun i => next p (atFull i)
    ¬ Reads record choice ∧ Reads (fun i => (record i,choice i)) choice ∧
    ∀ (Z : Type) (tag : Bool → Z), Reads (fun i => (record i,tag i)) choice →
      tag true ≠ tag false := by
  intro atFull record choice
  have h : record true = record false := by
    change future k (two k p s) = future k s
    rw [pair k p t]
    exact futures k (square k _ _)
  have d : choice true ≠ choice false := by
    change next p (two k p s) ≠ next p s
    rw [(orbit f t).2.1]
    cases next p s <;> decide
  refine ⟨fun r => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp r _ _ h),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j e;exact congrArg Prod.snd e
  · intro Z tag r e
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp r _ _ (Prod.ext h e))

theorem flatStops (s : Meet) (i : Bool) : hop Separate.flat i s = s := by
  have e : ∀ a b : V, xor (xor a b) b = a := by decide
  cases i <;> simp [hop,fire,left,right,Separate.flat,e]
