import Init
namespace Nine
abbrev V := Fin 9
def adj (x y : V) : Bool :=
  match x.val with
  | 0 => [1,2,3,6,7].contains y.val
  | 1 => [0,2,4,7,8].contains y.val
  | 2 => [0,1,5,8,6].contains y.val
  | 3 => [0,6].contains y.val
  | 4 => [1,7].contains y.val
  | 5 => [2,8].contains y.val
  | 6 => [3,0,2].contains y.val
  | 7 => [4,1,0].contains y.val
  | _ => [5,2,1].contains y.val
def deg (x : V) := ((List.finRange 9).filter (adj x)).length
def rot (x : V) : V := [2,0,1,5,3,4,8,6,7][x.val]?.getD 0
def path (x b c y : V) : Bool :=
  deg x == 5 && deg b == 2 && deg c == 3 && deg y == 5 &&
  adj x b && adj b c && adj c y && x != y
set_option maxRecDepth 4000
set_option maxHeartbeats 3000000
theorem graph : (∀ x, adj x x = false) ∧ (∀ x y, adj x y = adj y x) ∧
    (∀ x y, adj (rot x) (rot y) = adj x y) ∧
    (∀ x, rot (rot (rot x)) = x ∧ rot x ≠ x) := by decide
theorem readout : ∀ x y : V, deg x = 5 →
    ((∃ b c, path x b c y = true) ↔ y = rot x) := by decide
#print axioms graph
#print axioms readout
end Nine
