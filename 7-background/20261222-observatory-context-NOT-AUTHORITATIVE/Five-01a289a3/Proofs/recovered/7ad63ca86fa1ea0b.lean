import ObeliskV6.Bridges.Games.ThreeCellBoundaries
import ObeliskV6.Bridges.PairingIsingRank

/-! Finite witnesses for the two critical covers, using the repo's own
    q3 and boundary list. The general dimension arguments are separate. -/
namespace Critical
open ObeliskV6.Bridges.Games.ThreeCellBoundaries
open ObeliskV6.Bridges.PairingIsingRank
open Obelisk.Readings.Pairing.PairingIsing.Basis
set_option maxRecDepth 12000
set_option maxHeartbeats 6000000

def V : List Nat := List.range 64
def E := V.filter q3
def C := V.filter (fun x => x != 0 && !q3 x)
def B (x t : Nat) := xor (xor (q3 x) (q3 t)) (q3 (x ^^^ t))
def silent (probes targets : List Nat) :=
  targets.filter (fun x => !(probes.any fun t => B x t))
def X : List Nat := [1,2,4]
def P : List Nat := [39,18,38,26]
def rows := boundaries.map (fun b => b.1)
def tri := silent P E

theorem exchange_witness :
    E.length = 28 ∧ C.length = 35 ∧ silent X E = [] ∧
    silent X C = [1,2,3,4,5,6,7] ∧
    rows.contains (0 :: silent X C) = true := by decide +kernel

theorem split_witness :
    silent (P.take 3) C = [1] ∧ silent P C = [] ∧
    B 39 38 = false ∧ B 18 26 = false ∧
    tri.length = 3 ∧
    tri.all (fun a => tri.all fun b =>
      a == b || (B a b && tri.contains (a ^^^ b))) = true := by decide +kernel

theorem actual_boundaries :
    rows.length = 30 ∧
    rows.all (fun row => row.length == 8 &&
      silent row E == [] && silent row V == row) = true := by
  decide +kernel

/-- If x,y,z and their three pair sums have q=1, all three
    pairwise polar values are true. The triple then has q=0. -/
theorem no_anisotropic_triple (a b c ab ac bc : Bool)
    (h : a && b && c && (xor (xor a b) ab) &&
      (xor (xor a c) ac) && (xor (xor b c) bc) = true) :
    xor (xor (xor a b) c) (xor (xor ab ac) bc) = false := by
  cases a <;> cases b <;> cases c <;> cases ab <;> cases ac <;> cases bc <;>
    first | rfl | contradiction

/-- Each nonzero word is needed when pairwise separation is required. -/
def allDifferences (S : List Nat) :=
  V.all fun t => S.any fun x => S.contains (x ^^^ t)
theorem separate :
    allDifferences C = true ∧ allDifferences E = true ∧
    silent (X ++ [8,16,32]) V = [0] := by decide +kernel

/-- The complete Ising interval basis has the size of the n-bit
    alphabet. This equality does not choose an identification of bases. -/
theorem loop_basis_size (n : Nat) :
    (words n).length = 2 ^ n := (exact_loop_rank n).2.2.1

theorem eight_endpoints :
    (words 3).length = 2 ^ X.length := by rw [loop_basis_size]; rfl

#print axioms exchange_witness
#print axioms split_witness
#print axioms actual_boundaries
#print axioms no_anisotropic_triple
#print axioms separate
#print axioms loop_basis_size
#print axioms eight_endpoints
end Critical
