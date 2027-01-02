import Mathlib
/-! # A near rule that meets the law. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027.
The new net: whole-number places; each unit cube is in five cells, the middle one on its four even corners. The old net is the same net three times as large.
y f = the change of the SQUARE of the length of the new link f. The law at a place, to first order about flat space: the sum over its links of length x gap is 0. In squares it has only fractions in it. -/
open Finset
namespace NearRule
abbrev Pl := ℤ × ℤ × ℤ
/-- the squares of the lengths of a cell with the corners i, j, k, l, in the order ij ik il jk jl kl. The middle cell: all 2. A corner cell, its corner first: 1 1 1 2 2 2 -/
def sq (middle : Bool) : List ℚ := if middle then [2,2,2,2,2,2] else [1,1,1,2,2,2]
def pairs : List (ℕ × ℕ) := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
def ix (i j : ℕ) : ℕ := pairs.findIdx (· == (min i j, max i j))
/-- - length x d(angle) / d(square): with a, u, v the sides from i to j, k, l : (dN - N/2 (dP/P + dQ/Q)) / |det|, N = aa.uv - av.au, P = aa.uu - au.au, Q = aa.vv - av.av -/
def slope (s ds : List ℚ) (det : ℚ) (i j k l : ℕ) : ℚ :=
  let g := fun (r : List ℚ) (i j : ℕ) => r.getD (ix i j) 0
  let aa := g s i j; let uu := g s i k; let vv := g s i l; let au := (aa + uu - g s j k)/2; let av := (aa + vv - g s j l)/2; let uv := (uu + vv - g s k l)/2
  let daa := g ds i j; let duu := g ds i k; let dvv := g ds i l; let dau := (daa + duu - g ds j k)/2; let dav := (daa + dvv - g ds j l)/2; let duv := (duu + dvv - g ds k l)/2
  let N := aa*uv - av*au; let P := aa*uu - au*au; let Q := aa*vv - av*av
  let dN := daa*uv + aa*duv - dav*au - av*dau; let dP := daa*uu + aa*duu - 2*au*dau; let dQ := daa*vv + aa*dvv - 2*av*dav
  (dN - N/2 * (dP/P + dQ/Q)) / det
/-- six times the slopes, in whole numbers: link e of the cell, square f -/
def table (middle : Bool) : List (List ℤ) := if middle then [[-1,1,1,1,1,-3],[1,-1,1,1,-3,1],[1,1,-1,-3,1,1],[1,1,-3,-1,1,1],[1,-3,1,1,-1,1],[-3,1,1,1,1,-1]]
  else [[0,3,3,0,0,-3],[3,0,3,0,-3,0],[3,3,0,-3,0,0],[0,0,-6,-1,2,2],[0,-6,0,2,-1,2],[-6,0,0,2,2,-1]]
def rest : List (ℕ × ℕ) := [(2,3),(1,3),(1,2),(0,3),(0,2),(0,1)]
/-- **1. The table is the slope of the angles** (the middle cell has |det| 2, a corner cell 1). -/
theorem table_is : ∀ m ∈ [true, false], ∀ e ∈ List.range 6, ∀ f ∈ List.range 6,
    (((table m).getD e []).getD f 0 : ℚ) = 6 * slope (sq m) ((List.range 6).map fun n => if n = f then 1 else 0) (if m then 2 else 1) (pairs.getD e (0,0)).1 (pairs.getD e (0,0)).2 (rest.getD e (0,0)).1 (rest.getD e (0,0)).2 := by decide +kernel
def odd (p : Pl) : Bool := (p.1 + p.2.1 + p.2.2) % 2 != 0
def corners : List Pl := [(0,0,0),(0,0,1),(0,1,0),(0,1,1),(1,0,0),(1,0,1),(1,1,0),(1,1,1)]
def sub (a b : Pl) : Pl := (a.1-b.1, a.2.1-b.2.1, a.2.2-b.2.2)
def n2 (a : Pl) : ℤ := a.1*a.1 + a.2.1*a.2.1 + a.2.2*a.2.2
/-- the five cells of the cube with the least corner o, seen from a place that is odd (b) or even -/
def cells (b : Bool) (o : Pl) : List (Bool × List Pl) :=
  let c := corners.map (o + ·); let ev := c.filter fun p => odd p == b; let od := c.filter fun p => odd p != b
  (true, ev) :: od.map fun p => (false, p :: ev.filter fun q => n2 (sub q p) == 1)
def less (a b : Pl) : Bool := a.1 < b.1 || (a.1 == b.1 && (a.2.1 < b.2.1 || (a.2.1 == b.2.1 && a.2.2 < b.2.2)))
def link (a b : Pl) : Pl × Pl := if less a b then (a, b) else (b, a)
/-- what the change of each new link near a place does to the law there, seen from that place, six times -/
def near (b : Bool) : List (ℤ × Pl × Pl) :=
  (corners.map fun c => sub (0,0,0) c).flatMap fun o => ((cells b o).filter fun c => c.2.contains (0,0,0)).flatMap fun c =>
    let at_ := c.2.findIdx (· == (0,0,0))
    (List.range 6).map fun f => let q := pairs.getD f (0,0)
      (((List.range 6).map fun e => let r := pairs.getD e (0,0); if r.1 == at_ || r.2 == at_ then ((table c.1).getD e []).getD f 0 else 0).sum, link (c.2.getD q.1 0) (c.2.getD q.2 0))
def sI (i : ℤ) : String := if i < 0 then s!"({i})" else s!"{i}"
def sP (p : Pl) : String := "(" ++ sI p.1 ++ "," ++ sI p.2.1 ++ "," ++ sI p.2.2 ++ ")"
#eval IO.FS.writeFile "nearlit.txt" (String.intercalate "\n" ([false, true].map fun b => "  [" ++ String.intercalate ", " ((near b).map fun t => s!"({sI t.1},{sP t.2.1},{sP t.2.2})") ++ "]"))
end NearRule
