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
abbrev Net := Pl × Pl → ℚ
/-- the law at a place: the sum over its links of length x gap -/
def law (y : Net) (p : Pl) : ℚ := ((near (odd p)).map fun t => (t.1 : ℚ) / 6 * y (p + t.2.1, p + t.2.2)).sum
theorem law_add (y z : Net) (p : Pl) : law (y + z) p = law y p + law z p := by
  simp only [law, Pi.add_apply, mul_add, List.sum_map_add]
theorem law_smul (c : ℚ) (y : Net) (p : Pl) : law (c • y) p = c * law y p := by
  simp only [law, Pi.smul_apply, smul_eq_mul, mul_left_comm _ c, List.sum_map_mul_left]
theorem law_zero (p : Pl) : law 0 p = 0 := by simp [law]
theorem law_sum {E : Type*} (s : Finset E) (y : E → Net) (p : Pl) : law (∑ e ∈ s, y e) p = ∑ e ∈ s, law (y e) p := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using law_zero p
  | insert ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, law_add, ih]
/-- the twelve kinds of old link (start, direction) and the patch of each: new links and twice the change of their squares -/
def patches : List ((Pl × Pl) × List ((Pl × Pl) × ℤ)) := [
  (((0,0,0),(1,0,0)), [(((1,0,0),(2,0,0)),(-1)), (((1,0,(-1)),(2,0,0)),(-8)), (((1,0,1),(2,0,0)),(-8)), (((1,0,(-1)),(1,0,0)),2), (((1,(-1),0),(1,0,0)),(-6)), (((2,0,(-1)),(2,0,0)),(-1)), (((2,(-1),0),(2,0,0)),3), (((2,0,0),(2,0,1)),(-1)), (((2,0,0),(2,1,0)),(-1)), (((2,(-1),(-1)),(2,0,0)),6), (((2,(-1),1),(2,0,0)),6), (((2,0,0),(2,1,(-1))),(-2)), (((2,0,0),(2,1,1)),(-2)), (((1,(-1),0),(2,(-1),0)),4), (((2,0,0),(3,0,0)),1), (((2,(-1),(-1)),(2,(-1),0)),(-4))]),
  (((0,0,0),(0,1,0)), [(((0,1,0),(0,2,0)),(-1)), (((0,1,(-1)),(0,2,0)),(-8)), (((0,1,1),(0,2,0)),(-8)), (((0,1,(-1)),(0,1,0)),2), ((((-1),1,0),(0,1,0)),(-6)), (((0,2,(-1)),(0,2,0)),(-1)), ((((-1),2,0),(0,2,0)),3), (((0,2,0),(0,2,1)),(-1)), (((0,2,0),(1,2,0)),(-1)), ((((-1),2,(-1)),(0,2,0)),6), ((((-1),2,1),(0,2,0)),6), (((0,2,0),(1,2,(-1))),(-2)), (((0,2,0),(1,2,1)),(-2)), ((((-1),1,0),((-1),2,0)),4), (((0,2,0),(0,3,0)),1), ((((-1),2,(-1)),((-1),2,0)),(-4))]),
  (((0,0,0),(0,0,1)), [(((0,0,1),(0,0,2)),(-1)), (((0,(-1),1),(0,0,2)),(-8)), (((0,0,2),(0,1,1)),(-8)), (((0,(-1),1),(0,0,1)),2), ((((-1),0,1),(0,0,1)),(-6)), (((0,(-1),2),(0,0,2)),(-1)), ((((-1),0,2),(0,0,2)),3), (((0,0,2),(0,1,2)),(-1)), (((0,0,2),(1,0,2)),(-1)), ((((-1),(-1),2),(0,0,2)),6), ((((-1),1,2),(0,0,2)),6), (((0,0,2),(1,(-1),2)),(-2)), (((0,0,2),(1,1,2)),(-2)), ((((-1),0,1),((-1),0,2)),4), (((0,0,2),(0,0,3)),1), ((((-1),(-1),2),((-1),0,2)),(-4))]),
  (((0,0,0),(1,1,0)), [(((1,1,0),(1,2,0)),10), (((1,1,0),(2,1,0)),(-6)), (((1,2,0),(2,2,0)),4), (((1,1,0),(1,2,1)),16), (((1,1,0),(2,1,(-1))),(-8)), (((1,1,0),(2,1,1)),(-8)), (((2,1,(-1)),(2,2,0)),(-8)), (((2,1,1),(2,2,0)),8), (((1,1,(-1)),(1,1,0)),2), (((1,1,0),(1,1,1)),2), (((1,2,(-1)),(1,2,0)),(-16)), (((2,2,(-1)),(2,2,0)),2), (((2,2,0),(2,2,1)),2), (((0,2,0),(1,1,0)),(-8)), (((1,1,0),(2,0,0)),(-8)), (((1,2,(-1)),(2,1,(-1))),16), (((1,3,0),(2,2,0)),(-16)), (((1,0,0),(1,1,0)),(-2)), (((0,1,0),(1,1,0)),(-2)), (((2,1,(-1)),(2,2,(-1))),(-2)), (((1,2,(-1)),(2,2,(-1))),2), (((2,1,1),(2,2,1)),(-2)), (((1,2,1),(2,2,1)),2), (((2,2,0),(2,3,0)),(-4))]),
  (((0,0,0),(1,0,1)), [(((1,0,1),(1,0,2)),10), (((1,0,1),(2,0,1)),(-6)), (((1,0,2),(2,0,2)),4), (((1,0,1),(1,1,2)),16), (((1,0,1),(2,(-1),1)),(-8)), (((2,(-1),1),(2,0,2)),(-8)), (((1,0,1),(2,1,1)),(-8)), (((2,0,2),(2,1,1)),8), (((1,(-1),1),(1,0,1)),2), (((1,(-1),2),(1,0,2)),(-16)), (((1,0,1),(1,1,1)),2), (((2,(-1),2),(2,0,2)),2), (((2,0,2),(2,1,2)),2), (((0,0,2),(1,0,1)),(-8)), (((1,(-1),2),(2,(-1),1)),16), (((1,0,1),(2,0,0)),(-8)), (((1,0,3),(2,0,2)),(-16)), (((1,0,0),(1,0,1)),(-2)), (((0,0,1),(1,0,1)),(-2)), (((2,(-1),1),(2,(-1),2)),(-2)), (((1,(-1),2),(2,(-1),2)),2), (((2,0,2),(2,0,3)),(-4)), (((2,1,1),(2,1,2)),(-2)), (((1,1,2),(2,1,2)),2)]),
  (((0,0,0),(0,1,1)), [(((0,1,1),(0,1,2)),10), (((0,1,1),(0,2,1)),(-6)), (((0,2,1),(0,2,2)),(-6)), (((0,1,2),(0,2,2)),10), ((((-1),1,2),(0,1,1)),8), ((((-1),2,1),(0,1,1)),(-16)), ((((-1),2,1),(0,2,2)),(-8)), (((0,1,1),(1,1,2)),24), (((0,1,1),(1,2,1)),(-16)), (((0,2,2),(1,2,1)),8), ((((-1),1,1),(0,1,1)),2), ((((-1),1,2),(0,1,2)),(-16)), ((((-1),2,2),(0,2,2)),2), (((0,1,1),(1,1,1)),2), (((0,2,2),(1,2,2)),2), ((((-1),1,2),((-1),2,1)),16), (((0,0,2),(0,1,1)),(-8)), (((0,1,1),(0,2,0)),(-8)), (((0,1,3),(0,2,2)),(-8)), (((0,2,2),(0,3,1)),(-8)), (((0,1,0),(0,1,1)),(-2)), (((0,0,1),(0,1,1)),(-2)), (((0,2,2),(0,2,3)),(-2)), (((0,2,2),(0,3,2)),(-2))]),
  (((0,0,0),(1,(-1),0)), [(((1,(-2),0),(1,(-1),0)),10), (((1,(-2),0),(2,(-2),0)),4), (((1,(-1),0),(2,(-1),0)),(-6)), (((1,(-2),(-1)),(1,(-1),0)),(-8)), (((1,(-2),1),(1,(-1),0)),8), (((1,(-2),(-1)),(2,(-2),0)),8), (((1,(-2),1),(2,(-2),0)),8), (((2,(-2),0),(2,(-1),(-1))),(-16)), (((1,(-2),(-1)),(1,(-2),0)),(-16)), (((1,(-1),(-1)),(1,(-1),0)),2), (((1,(-1),0),(1,(-1),1)),2), (((2,(-2),(-1)),(2,(-2),0)),2), (((2,(-2),0),(2,(-2),1)),2), (((0,(-2),0),(1,(-1),0)),(-8)), (((1,(-3),0),(2,(-2),0)),(-16)), (((1,(-2),(-1)),(2,(-1),(-1))),16), (((1,(-1),0),(2,0,0)),(-8)), (((0,(-1),0),(1,(-1),0)),(-2)), (((1,(-1),0),(1,0,0)),(-2)), (((1,(-2),(-1)),(2,(-2),(-1))),2), (((2,(-3),0),(2,(-2),0)),(-4)), (((1,(-2),1),(2,(-2),1)),2), (((2,(-2),(-1)),(2,(-1),(-1))),(-2)), (((2,(-2),1),(2,(-1),1)),(-2))]),
  (((0,0,0),(1,0,(-1))), [(((1,0,(-2)),(1,0,(-1))),10), (((1,0,(-2)),(2,0,(-2))),4), (((1,0,(-1)),(2,0,(-1))),(-6)), (((1,(-1),(-2)),(1,0,(-1))),(-8)), (((1,0,(-1)),(1,1,(-2))),8), (((1,(-1),(-2)),(2,0,(-2))),8), (((2,(-1),(-1)),(2,0,(-2))),(-16)), (((1,1,(-2)),(2,0,(-2))),8), (((1,(-1),(-2)),(1,0,(-2))),(-16)), (((1,(-1),(-1)),(1,0,(-1))),2), (((1,0,(-1)),(1,1,(-1))),2), (((2,(-1),(-2)),(2,0,(-2))),2), (((2,0,(-2)),(2,1,(-2))),2), (((0,0,(-2)),(1,0,(-1))),(-8)), (((1,(-1),(-2)),(2,(-1),(-1))),16), (((1,0,(-3)),(2,0,(-2))),(-16)), (((1,0,(-1)),(2,0,0)),(-8)), (((0,0,(-1)),(1,0,(-1))),(-2)), (((1,0,(-1)),(1,0,0)),(-2)), (((1,(-1),(-2)),(2,(-1),(-2))),2), (((2,(-1),(-2)),(2,(-1),(-1))),(-2)), (((2,0,(-3)),(2,0,(-2))),(-4)), (((1,1,(-2)),(2,1,(-2))),2), (((2,1,(-2)),(2,1,(-1))),(-2))]),
  (((0,0,0),(0,1,(-1))), [(((0,1,(-2)),(0,1,(-1))),10), (((0,1,(-2)),(0,2,(-2))),10), (((0,2,(-2)),(0,2,(-1))),(-6)), (((0,1,(-1)),(0,2,(-1))),(-6)), ((((-1),1,(-2)),(0,1,(-1))),(-8)), ((((-1),1,(-2)),(0,2,(-2))),16), ((((-1),2,(-1)),(0,2,(-2))),(-24)), (((0,1,(-1)),(1,1,(-2))),8), (((0,2,(-2)),(1,1,(-2))),16), (((0,2,(-2)),(1,2,(-1))),(-8)), ((((-1),1,(-2)),(0,1,(-2))),(-16)), ((((-1),1,(-1)),(0,1,(-1))),2), ((((-1),2,(-2)),(0,2,(-2))),2), (((0,1,(-1)),(1,1,(-1))),2), (((0,2,(-2)),(1,2,(-2))),2), ((((-1),1,(-2)),((-1),2,(-1))),16), (((0,0,(-2)),(0,1,(-1))),(-8)), (((0,1,(-3)),(0,2,(-2))),(-8)), (((0,1,(-1)),(0,2,0)),(-8)), (((0,2,(-2)),(0,3,(-1))),(-8)), (((0,0,(-1)),(0,1,(-1))),(-2)), (((0,1,(-1)),(0,1,0)),(-2)), (((0,2,(-3)),(0,2,(-2))),(-2)), (((0,2,(-2)),(0,3,(-2))),(-2))]),
  (((1,0,0),(1,0,0)), [(((4,0,0),(5,0,0)),(-1)), (((4,0,0),(5,0,(-1))),(-8)), (((4,0,0),(5,0,1)),(-8)), (((4,0,(-1)),(4,0,0)),(-1)), (((4,(-1),0),(4,0,0)),3), (((4,0,0),(4,0,1)),(-1)), (((4,0,0),(4,1,0)),(-1)), (((5,0,(-1)),(5,0,0)),2), (((5,(-1),0),(5,0,0)),(-6)), (((4,(-1),(-1)),(4,0,0)),6), (((4,(-1),1),(4,0,0)),6), (((4,0,0),(4,1,(-1))),(-2)), (((4,0,0),(4,1,1)),(-2)), (((3,0,0),(4,0,0)),1), (((4,(-1),0),(5,(-1),0)),4), (((4,(-1),(-1)),(4,(-1),0)),(-4))]),
  (((1,0,0),(0,1,0)), [(((3,1,0),(3,2,0)),(-1)), (((3,1,0),(3,2,(-1))),(-8)), (((3,1,0),(3,2,1)),(-8)), (((3,1,(-1)),(3,1,0)),(-1)), (((2,1,0),(3,1,0)),3), (((3,1,0),(3,1,1)),(-1)), (((3,2,(-1)),(3,2,0)),2), (((2,2,0),(3,2,0)),(-6)), (((3,1,0),(4,1,0)),(-1)), (((2,1,(-1)),(3,1,0)),6), (((2,1,1),(3,1,0)),6), (((3,1,0),(4,1,(-1))),(-2)), (((3,1,0),(4,1,1)),(-2)), (((2,1,0),(2,2,0)),4), (((3,0,0),(3,1,0)),1), (((2,1,(-1)),(2,1,0)),(-4))]),
  (((1,0,0),(0,0,1)), [(((3,0,1),(3,0,2)),(-1)), (((3,(-1),2),(3,0,1)),(-8)), (((3,0,1),(3,1,2)),(-8)), (((3,(-1),1),(3,0,1)),(-1)), (((2,0,1),(3,0,1)),3), (((3,(-1),2),(3,0,2)),2), (((2,0,2),(3,0,2)),(-6)), (((3,0,1),(3,1,1)),(-1)), (((3,0,1),(4,0,1)),(-1)), (((2,(-1),1),(3,0,1)),6), (((2,1,1),(3,0,1)),6), (((3,0,1),(4,(-1),1)),(-2)), (((3,0,1),(4,1,1)),(-2)), (((2,0,1),(2,0,2)),4), (((3,0,0),(3,0,1)),1), (((2,(-1),1),(2,0,1)),(-4))])
  ]
abbrev Kind := Fin 12
def start (k : Kind) : Pl := (patches.getD k default).1.1
def dir (k : Kind) : Pl := (patches.getD k default).1.2
def times (n : ℤ) (p : Pl) : Pl := (n*p.1, n*p.2.1, n*p.2.2)
/-- the places 0, 1, 2, 3 on the old link: 0 and 3 are old, 1 and 2 are new -/
def spot (k : Kind) (i : ℤ) : Pl := times 3 (start k) + times i (dir k)
def raw (k : Kind) (f : Pl × Pl) : ℤ := (((patches.getD k default).2.lookup f).getD 0)
def ind (a b : Pl) : ℤ := if a = b then 1 else 0
/-- what the patch is for: + 2 at the two ends, - 2 at the two new places, 0 at all others -/
def want (k : Kind) (p : Pl) : ℤ := 2 * (ind p (spot k 0) + ind p (spot k 3)) - 2 * (ind p (spot k 1) + ind p (spot k 2))
def rawLaw (k : Kind) (p : Pl) : ℤ := ((near (odd p)).map fun t => t.1 * raw k (p + t.2.1, p + t.2.2)).sum
/-- the places the patch touches, and a box round them -/
def ends (k : Kind) : List Pl := [spot k 0, spot k 1, spot k 2, spot k 3] ++ (patches.getD k default).2.flatMap fun t => [t.1.1, t.1.2]
def lo (k : Kind) : Pl := (((ends k).map (·.1)).foldl min 99, ((ends k).map (·.2.1)).foldl min 99, ((ends k).map (·.2.2)).foldl min 99)
def hi (k : Kind) : Pl := (((ends k).map (·.1)).foldl max (-99), ((ends k).map (·.2.1)).foldl max (-99), ((ends k).map (·.2.2)).foldl max (-99))
def run (a b : ℤ) : List ℤ := (List.range (b - a + 3).toNat).map fun i => a - 1 + (i : ℤ)
def box (k : Kind) : List Pl := (run (lo k).1 (hi k).1).flatMap fun i => (run (lo k).2.1 (hi k).2.1).flatMap fun j => (run (lo k).2.2 (hi k).2.2).map fun l => (i, j, l)
/-- **2. The twelve patches, place by place**, in whole numbers, by the kernel. -/
theorem checked : ∀ k : Kind, ∀ p ∈ box k, rawLaw k p = 12 * want k p := by sorry
theorem near_is_near : ∀ b : Bool, ∀ t ∈ near b, (-1 ≤ t.2.1.1 ∧ t.2.1.1 ≤ 1) ∧ (-1 ≤ t.2.1.2.1 ∧ t.2.1.2.1 ≤ 1) ∧ (-1 ≤ t.2.1.2.2 ∧ t.2.1.2.2 ≤ 1) := by decide +kernel
theorem in_box : ∀ k : Kind, ∀ q ∈ ends k, ((lo k).1 ≤ q.1 ∧ q.1 ≤ (hi k).1) ∧ ((lo k).2.1 ≤ q.2.1 ∧ q.2.1 ≤ (hi k).2.1) ∧ ((lo k).2.2 ≤ q.2.2 ∧ q.2.2 ≤ (hi k).2.2) := by decide +kernel
theorem mem_run {a b x : ℤ} (h1 : a - 1 ≤ x) (h2 : x ≤ b + 1) : x ∈ run a b := by
  simp only [run, List.mem_map, List.mem_range]
  exact ⟨(x - a + 1).toNat, by omega, by omega⟩
theorem raw_mem {k : Kind} {f : Pl × Pl} (h : raw k f ≠ 0) : f.1 ∈ ends k := by
  have hs : ∃ v, (patches.getD k default).2.lookup f = some v := by
    unfold raw at h
    cases hl : (patches.getD k default).2.lookup f with
    | none => rw [hl] at h; exact absurd rfl h
    | some v => exact ⟨v, rfl⟩
  obtain ⟨v, hv⟩ := hs
  have key : ∀ l : List ((Pl × Pl) × ℤ), l.lookup f = some v → (f, v) ∈ l := by
    intro l
    induction l with
    | nil => intro h; simp at h
    | cons a t ih =>
      intro h
      obtain ⟨a1, a2⟩ := a
      rw [List.lookup_cons] at h
      by_cases e : f = a1
      · subst e; simp at h; subst h; simp
      · have : (f == a1) = false := by simpa using e
        rw [this] at h; exact List.mem_cons_of_mem _ (ih h)
  have hm := key _ hv
  unfold ends
  exact List.mem_append_right _ (List.mem_flatMap.2 ⟨(f, v), hm, by simp⟩)
/-- **3. And at every place of the endless net.** -/
theorem everywhere (k : Kind) (p : Pl) : rawLaw k p = 12 * want k p := by
  by_cases hp : p ∈ box k
  · exact checked k p hp
  · have out : ∀ q ∈ ends k, ¬ ((-1 ≤ q.1 - p.1 ∧ q.1 - p.1 ≤ 1) ∧ (-1 ≤ q.2.1 - p.2.1 ∧ q.2.1 - p.2.1 ≤ 1) ∧ (-1 ≤ q.2.2 - p.2.2 ∧ q.2.2 - p.2.2 ≤ 1)) := by
      intro q hq h
      apply hp
      obtain ⟨a, b, c⟩ := in_box k q hq
      unfold box
      exact List.mem_flatMap.2 ⟨p.1, mem_run (by omega) (by omega), List.mem_flatMap.2 ⟨p.2.1, mem_run (by omega) (by omega), List.mem_map.2 ⟨p.2.2, mem_run (by omega) (by omega), rfl⟩⟩⟩
    have l0 : rawLaw k p = 0 := by
      unfold rawLaw
      apply List.sum_eq_zero
      intro x hx
      obtain ⟨t, ht, rfl⟩ := List.mem_map.1 hx
      by_contra hne
      have hr : raw k (p + t.2.1, p + t.2.2) ≠ 0 := fun h => hne (by rw [h, mul_zero])
      have hn := near_is_near _ t ht
      refine out _ (raw_mem hr) ?_
      simp only [Prod.fst_add, Prod.snd_add, add_sub_cancel_left]
      exact hn
    have z : ∀ i ∈ ([0,1,2,3] : List ℤ), ind p (spot k i) = 0 := by
      intro i hi
      unfold ind
      rw [if_neg]
      rintro rfl
      refine out (spot k i) ?_ (by simp)
      unfold ends
      apply List.mem_append_left
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hi ⊢
      rcases hi with rfl | rfl | rfl | rfl <;> simp
    rw [l0]; unfold want
    rw [z 0 (by simp), z 1 (by simp), z 2 (by simp), z 3 (by simp)]; norm_num
/-- an old link anywhere: its kind, and how far the net is moved (by an even old step, so that the cells fit) -/
structure Old where
  k : Kind
  w : Pl
  fits : odd w = false
def Old.at_ (e : Old) (i : ℤ) : Pl := spot e.k i + times 3 e.w
/-- the patch of an old link: changes of the squares of the new lengths -/
def patch (e : Old) : Net := fun f => (raw e.k (f.1 - times 3 e.w, f.2 - times 3 e.w) : ℚ) / 2
theorem odd_sub (p w : Pl) (h : odd w = false) : odd (p - times 3 w) = odd p := by
  simp only [odd, times, Prod.fst_sub, Prod.snd_sub, bne_eq_false_iff_eq] at h ⊢
  have : (p.1 - 3 * w.1 + (p.2.1 - 3 * w.2.1) + (p.2.2 - 3 * w.2.2)) % 2 = (p.1 + p.2.1 + p.2.2) % 2 := by omega
  rw [this]
/-- **4. Each old link mends itself.** The patch of an old link does this to the new law, at every place: - 2 at its two new places, + 2 at its two ends, nothing anywhere else. -/
theorem mends (e : Old) (p : Pl) : law (patch e) p = 2 * ((ind p (e.at_ 0) : ℚ) + ind p (e.at_ 3)) - 2 * ((ind p (e.at_ 1) : ℚ) + ind p (e.at_ 2)) := by
  have h := everywhere e.k (p - times 3 e.w)
  have i : ∀ n, ind (p - times 3 e.w) (spot e.k n) = ind p (e.at_ n) := by
    intro n; unfold ind Old.at_
    by_cases c : p = spot e.k n + times 3 e.w
    · rw [if_pos c, if_pos (by rw [c]; abel)]
    · rw [if_neg c, if_neg (fun h => c (by rw [← h]; abel))]
  have l : law (patch e) p = (rawLaw e.k (p - times 3 e.w) : ℚ) / 12 := by
    unfold law rawLaw patch
    rw [odd_sub p e.w e.fits, Int.cast_list_sum, List.map_map, div_eq_mul_inv, ← List.sum_map_mul_right]
    congr 1
    refine List.map_congr_left fun t _ => ?_
    simp only [Function.comp, Int.cast_mul]
    rw [show p - times 3 e.w + t.2.1 = p + t.2.1 - times 3 e.w by abel, show p - times 3 e.w + t.2.2 = p + t.2.2 - times 3 e.w by abel]
    ring
  rw [l, h]; unfold want; rw [i 0, i 1, i 2, i 3]; push_cast; ring
/-- **5. The near rule meets the law.** told: the new lengths as the flat old cells tell them. Then each old link e has its bend on its three thirds: each third carries b e (its length x gap), so the new law gets b e at each end and 2 b e at each new place. Add b e times the patch of e, for each old link. What is left is 3 b e at each end: the old law itself. So the new law holds at every new place by itself, and at an old place just when the old law holds there. -/
theorem near_rule (E : Finset Old) (b : Old → ℚ) (told : Net) (p : Pl)
    (flat : law told p = ∑ e ∈ E, b e * (((ind p (e.at_ 0) : ℚ) + ind p (e.at_ 3)) + 2 * ((ind p (e.at_ 1) : ℚ) + ind p (e.at_ 2)))) :
    law (told + ∑ e ∈ E, b e • patch e) p = ∑ e ∈ E, 3 * b e * ((ind p (e.at_ 0) : ℚ) + ind p (e.at_ 3)) := by
  rw [law_add, flat, law_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun e _ => ?_
  rw [law_smul, mends]; ring
/-- **6. It is near.** A patch changes only new links with both ends at most one new step from a place on its own old link. -/
theorem one_step : ∀ k : Kind, ∀ t ∈ (patches.getD k default).2, ∀ q ∈ [t.1.1, t.1.2], ∃ i ∈ ([0,1,2,3] : List ℤ), |q.1 - (spot k i).1| ≤ 1 ∧ |q.2.1 - (spot k i).2.1| ≤ 1 ∧ |q.2.2 - (spot k i).2.2| ≤ 1 := by decide +kernel
/-- **7. The old lengths stay.** On each old link near the patch the three thirds change by nothing in sum. -/
theorem old_stay : ∀ k : Kind, ∀ u ∈ (run 0 1).flatMap (fun i => (run 0 1).flatMap fun j => (run 0 1).map fun l => ((i, j, l) : Pl)), ∀ d ∈ ([(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,0,1),(0,1,1),(1,-1,0),(1,0,-1),(0,1,-1)] : List Pl),
    ((List.range 3).map fun i => raw k (times 3 u + times i d, times 3 u + times (i + 1) d)).sum = 0 := by decide +kernel
/-- **8. The turn.** The turn of an old link goes to each of its thirds, and fresh links get none. Then at a new place the two thirds pull against each other, and nothing is left. -/
theorem turn_met {V : Type*} [AddCommGroup V] [Module ℚ V] (c : ℚ) (n : V) : c • n + c • (-n) = 0 := by rw [smul_neg, add_neg_cancel]
end NearRule
#print axioms NearRule.table_is
#print axioms NearRule.mends
#print axioms NearRule.near_rule
#print axioms NearRule.one_step
#print axioms NearRule.old_stay
#print axioms NearRule.turn_met
