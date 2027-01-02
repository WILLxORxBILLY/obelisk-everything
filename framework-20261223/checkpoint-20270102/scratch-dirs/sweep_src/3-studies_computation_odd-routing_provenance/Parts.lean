import Past
namespace Provenance
open Compatibility Continuing Act
open Moving (active compose)
open ObeliskV6.Bridges.QuaternionFourClass (G)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 100000000
set_option maxRecDepth 12000

-- Erase the contribution after it has been read, using the available
-- continuation at the decision point. The answer is the only output.
def pivot := [c,F,F,c,D]
def cleanup (k r : Bool) (s : Sites) :=
  pivot ++ (if allow k r (act k r s pivot) C then [C,F] else [D,D,C,F])
def released (x : Event) :=
  act x.k x.r (board x) (cleanup x.k x.r (board x))
def finish (k r : Bool) (s : Sites) := if allow k r s C then [C,F] else [D,D,C,F]
def turning (k r : Bool) (u v : G) (e : Bool) : Sites :=
  ⟨u,mark ((k == r) ^^ e) v,v,minus (compose r v u)⟩
theorem pivotResult : ∀ u v, active u v → ∀ k r e,
    let s := seat r u v e
    validPath k r s pivot = true ∧ act k r s pivot = turning k r u v e := by decide +kernel
theorem finishShort : ∀ u v, active u v → ∀ k r,
    let t := turning k r u v (k == r)
    allow k r t C = true ∧ validPath k r t [C,F] = true ∧ act k r t [C,F] = initial u v := by decide +kernel
theorem finishLong : ∀ u v, active u v → ∀ k r,
    let t := turning k r u v (!(k == r))
    allow k r t C = false ∧ validPath k r t [D,D,C,F] = true ∧ act k r t [D,D,C,F] = initial u v := by decide +kernel
