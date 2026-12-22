import Designs
/-! The ten half-weight lines in the large witness induce the Petersen graph.
A change of variables cycles these lines through a compatible family.
Matching the offset transformation preserves all detector pairings. -/
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 30000
namespace Cover
namespace Pencil

def T (x : Nat) := ((x &&& 3) <<< 2) ^^^ (x &&& 12) ^^^ ((x &&& 12) >>> 2)
def P (x : Nat) := T (T x)
def edge (a b : List Nat) := a.any (fun i => b.contains i)
def labels : List (List Nat) := [[0,1],[2,3],[2,4],[3,4],[0,2],[1,3],[1,2],[0,3],[1,4],[0,4]]
def triples := halves.map (fun r => points [r])
def comm := triples.map (fun r => r.map P)
def graph (t : List (List Nat)) :=
  t.length == 10 && (List.range 10).all fun i => (List.range 10).all fun j =>
    i == j || edge t[i]! t[j]! == !(edge labels[i]! labels[j]!)
def allOf (t : List (List Nat)) (a : Nat) :=
  t.all fun l => l.length == 3 && l[0]! ^^^ l[1]! == l[2]! && polar l[0]! l[1]! == a

theorem petersen :
    graph triples = true ∧ graph comm = true ∧ allOf triples 1 = true ∧ allOf comm 0 = true ∧
    labels.Nodup := by decide +kernel

theorem offset (x d : Fin 16) :
    polar (P x.val) (T d.val) = polar x.val d.val := by
  revert x d
  decide +kernel

theorem cycle (x y : Fin 16) :
    T (P x.val) = x.val ∧ P x.val = x.val ^^^ T x.val ∧
    T (x.val ^^^ y.val) = T x.val ^^^ T y.val := by
  revert x y
  decide +kernel

theorem changes : polar 1 2 = 1 ∧ polar (P 1) (P 2) = 0 := by decide +kernel
end Pencil
end Cover
#print axioms Cover.Pencil.petersen
#print axioms Cover.Pencil.offset
#print axioms Cover.Pencil.cycle
