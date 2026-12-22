import Rec
namespace Directed
def det (a b c d : Bool) := (a && d) ^^ (b && c)
-- agreement on one extra bit removes the common nonlinear wire
def prod (a b u v g r s : Bool) :=
  (a ^^ (u && g) ^^ r) && (b ^^ (v && g) ^^ s)
theorem cancel (a b u v g r s t w : Bool)
    (h : det u v r s = det u v t w) :
    (prod a b u v g r s ^^ prod a b u v g t w) =
    (prod a b u v false r s ^^ prod a b u v false t w) := by
  cases u <;> cases v <;> cases g <;> cases r <;> cases s <;> cases t <;> cases w <;>
    simp [det] at h <;> cases a <;> cases b <;> decide
-- two rank-two minors on disjoint edges require a cross coefficient
theorem crossCoeff (a b c d e f g h : Bool)
    (ab : det a b c d = true) (cd : det e f g h = true) :
    det a b e f = true ∨ det a b g h = true ∨
    det c d e f = true ∨ det c d g h = true := by
  revert a b c d e f g h
  decide
-- If at most 8 coarse and 16 fine cells, the directed count beats the budget.
theorem clash (paths hits coarse fine : Nat) (p : 0 < paths)
    (c : 512*paths ≤ coarse) (f : 256*paths ≤ fine)
    (d : coarse+fine ≤ 2*hits) (u : hits ≤ 343*paths) : False := by omega
#print axioms cancel
#print axioms crossCoeff
#print axioms clash
end Directed
