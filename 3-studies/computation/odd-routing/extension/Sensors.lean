import Circuit
import General
namespace Continuing
open Compatibility
open Moving (compose axis allowed)
open ObeliskV6.Bridges.QuaternionFourClass (G)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 18000000

-- The sign discrepancy changes eligibility to retire at a fully
-- matched contact exactly when its extra central coordinate is clear.
theorem sensitivity : ∀ x p a : G, ok ⟨x,p,a⟩ → ∀ r,
    (allowed r x p a ≠ allowed r (minus x) p a ↔ odd ⟨x,p,a⟩ = false) := by decide +kernel

def view (d : Board) := [d.p,d.q,d.s,d.helper,d.a,d.b,d.tmp].map axis
def frames (r : Bool) :=
  let x := write r false start
  let d := prepare r start
  let e := leg1 r d
  let f := leg2 r e
  let g := leg3 r f
  [start,x,d,e,f,g,write r true g,clean r g].map view
def visibleProfile (r : Bool) :=
  (frames r, fun u : G => fun w : {w : List G // live u w} =>
    axis (run (compose r) u w.val))
def probe (r : Bool) := future r (circuit r start) == future r start

theorem visiblePrice :
    ¬ Reads visibleProfile id ∧ Reads (fun r => (visibleProfile r,probe r)) id ∧
    ∀ (Z : Type) (tag : Bool → Z), Reads (fun r => (visibleProfile r,tag r)) id →
      tag true ≠ tag false := by
  have eq : visibleProfile true = visibleProfile false := by
    refine Prod.ext (by decide : frames true = frames false) ?_
    funext u w;exact (sameFace u w.val w.property).symm
  have d : id true ≠ id false := by decide
  refine ⟨fun h => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ eq),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b e
    exact (by decide : ∀ a b, probe a = probe b → a = b) a b (congrArg Prod.snd e)
  · intro Z tag h e
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext eq e))

def relativeReport (p : Bool × Bool) := p.1 == p.2
theorem absolutePrice :
    ¬ Reads relativeReport Prod.snd ∧
    Reads (fun p => (relativeReport p,p.1)) Prod.snd ∧
    ∀ (Z : Type) (tag : Bool × Bool → Z),
      Reads (fun p => (relativeReport p,tag p)) Prod.snd →
      tag (true,true) ≠ tag (false,false) := by
  have e : relativeReport (true,true) = relativeReport (false,false) := rfl
  have d : (true,true).2 ≠ (false,false).2 := by decide
  refine ⟨fun h => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ e),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    rintro ⟨a,b⟩ ⟨c,f⟩
    cases a <;> cases b <;> cases c <;> cases f <;> decide
  · intro Z tag h v
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext e v))

def donor (b : Bool) : G := if b then 10 else 2
theorem donorPrice :
    let recd := fun b => loses 1 (donor b)
    ¬ Reads recd donor ∧ Reads (fun b => (recd b,high (donor b))) donor ∧
    ∀ (Z : Type) (tag : Bool → Z), Reads (fun i => (recd i,tag i)) donor →
      tag true ≠ tag false := by
  intro recd
  have e : recd true = recd false := rfl
  have d : donor true ≠ donor false := by decide
  refine ⟨fun h => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ e),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j v
    exact (by decide : ∀ i j, high (donor i) = high (donor j) → donor i = donor j)
      i j (congrArg Prod.snd v)
  · intro Z tag h v
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext e v))
