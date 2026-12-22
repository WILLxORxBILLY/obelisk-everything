import ReleaseGate
namespace Provenance
open Compatibility Continuing Act
open Moving (active)
open ObeliskV6.Bridges.QuaternionFourClass (G)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 2000000
set_option maxRecDepth 12000


-- Reconstitute either comparable state from the initial pair plus the
-- output. A trial on the same device supplies its own calibration.
def rebuild (k r : Bool) (s : Sites) (answer : Bool) :=
  let t := act k r s [D,F,C]
  [D,F,C,c,c,c,c] ++ (if probe k r t c D == answer then [] else [D,D])
def reaches (k r : Bool) (s : Sites) (p : List Act) (t : Sites) :=
  validPath k r s p = true ∧ act k r s p = t
theorem join {k r : Bool} {s m t : Sites} {p q : List Act}
    (a : reaches k r s p m) (b : reaches k r m q t) : reaches k r s (p ++ q) t := by
  constructor
  · apply appendValid _ _ _ _ _ a.1
    rw [a.2];exact b.1
  · unfold act
    rw [List.foldl_append]
    change act k r (act k r s p) q = t
    rw [a.2];exact b.2
theorem doubleD (u v : G) (h : active u v) (k r : Bool) :
    reaches k r (seat r u v (k == r)) [D,D] (seat r u v (!(k == r))) := by
  have a := transitions u v h k r 5 Port.direct
  have b := transitions u v h k r 4 Port.direct
  have w (i j : Idx) (t : allow k r (code u v k r i) D = true)
      (q : attempt k r (code u v k r i) D = code u v k r j) :
      reaches k r (code u v k r i) [D] (code u v k r j) := by
    constructor
    · rw [validPath,t];rfl
    · exact q
  exact join (w 5 4 a.1 a.2) (w 4 6 b.1 b.2)
