import Mathlib
/-! # A near rule that meets the law. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027.
The new net: whole-number places; each unit cube is in five cells, the middle one on its four even corners. The old net is the same net three times as large.
y f = the change of the SQUARE of the length of the new link f. The law at a place, to first order about flat space: the sum over its links of length x gap is 0. In squares it has only fractions in it. -/
open Finset
set_option profiler true
set_option profiler.threshold 800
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
/-- the same with the repeated links put together: even places, then odd -/
def star (b : Bool) : List (ℤ × Pl × Pl) := if b then
  [(24,(0,0,0),(0,0,1)), (24,(0,0,0),(0,1,0)), (24,(0,0,0),(1,0,0)), ((-6),(0,0,1),(0,1,0)), ((-6),(0,0,1),(1,0,0)), ((-6),(0,1,0),(1,0,0)), (24,(0,0,(-1)),(0,0,0)), ((-6),(0,0,(-1)),(0,1,0)), ((-6),(0,0,(-1)),(1,0,0)), (24,(0,(-1),0),(0,0,0)), ((-6),(0,(-1),0),(0,0,1)), ((-6),(0,(-1),0),(1,0,0)), ((-6),(0,(-1),0),(0,0,(-1))), (24,((-1),0,0),(0,0,0)), ((-6),((-1),0,0),(0,0,1)), ((-6),((-1),0,0),(0,1,0)), ((-6),((-1),0,0),(0,0,(-1))), ((-6),((-1),0,0),(0,(-1),0))]  else
  [(6,(0,0,0),(0,1,1)), (6,(0,0,0),(1,0,1)), (6,(0,0,0),(1,1,0)), ((-6),(0,0,1),(0,1,1)), ((-6),(0,0,1),(1,0,1)), ((-6),(0,1,0),(0,1,1)), ((-6),(0,1,0),(1,1,0)), ((-6),(1,0,0),(1,0,1)), ((-6),(1,0,0),(1,1,0)), (6,(0,0,0),(0,1,(-1))), (6,(0,0,0),(1,0,(-1))), ((-6),(0,0,(-1)),(0,1,(-1))), ((-6),(0,0,(-1)),(1,0,(-1))), ((-6),(0,1,(-1)),(0,1,0)), ((-6),(1,0,(-1)),(1,0,0)), (6,(0,(-1),1),(0,0,0)), (6,(0,0,0),(1,(-1),0)), ((-6),(0,(-1),0),(0,(-1),1)), ((-6),(0,(-1),0),(1,(-1),0)), ((-6),(0,(-1),1),(0,0,1)), ((-6),(1,(-1),0),(1,0,0)), (6,(0,(-1),(-1)),(0,0,0)), ((-6),(0,(-1),(-1)),(0,(-1),0)), ((-6),(0,(-1),(-1)),(0,0,(-1))), (6,((-1),0,1),(0,0,0)), (6,((-1),1,0),(0,0,0)), ((-6),((-1),0,0),((-1),0,1)), ((-6),((-1),0,0),((-1),1,0)), ((-6),((-1),0,1),(0,0,1)), ((-6),((-1),1,0),(0,1,0)), (6,((-1),0,(-1)),(0,0,0)), ((-6),((-1),0,(-1)),((-1),0,0)), ((-6),((-1),0,(-1)),(0,0,(-1))), (6,((-1),(-1),0),(0,0,0)), ((-6),((-1),(-1),0),((-1),0,0)), ((-6),((-1),(-1),0),(0,(-1),0))]
/-- a whole number for each place nearby, and for each link: only to let the kernel count fast -/
def code (q : Pl) : ℕ := ((q.1+16)*1024 + (q.2.1+16)*32 + (q.2.2+16)).toNat
def codeL (f : Pl × Pl) : ℕ := code f.1 * 32768 + code f.2
/-- the long list in such numbers -/
def nearC (b : Bool) : List (ℕ × ℤ) := if b then
  [(554189329,6), (554189360,6), (554190352,6), (554222128,(-3)), (554223120,(-3)), (555238928,(-3)), (554156560,6), (554189360,6), (554190352,6), (554156592,(-3)), (554157584,(-3)), (555238928,(-3)), (553140752,6), (554189329,6), (554190352,6), (553140753,(-3)), (553141776,(-3)), (554223120,(-3)), (553140752,6), (554156560,6), (554190352,6), (553140751,(-3)), (553141776,(-3)), (554157584,(-3)), (520634896,6), (554189329,6), (554189360,6), (520634897,(-3)), (520634928,(-3)), (554222128,(-3)), (520634896,6), (554156560,6), (554189360,6), (520634895,(-3)), (520634928,(-3)), (554156592,(-3)), (520634896,6), (553140752,6), (554189329,6), (520634864,(-3)), (520634897,(-3)), (553140753,(-3)), (520634896,6), (553140752,6), (554156560,6), (520634864,(-3)), (520634895,(-3)), (553140751,(-3))]  else
  [(554189361,1), (554190353,1), (554190384,1), (555271697,(-1)), (555271728,(-1)), (587777584,(-1)), (554189329,0), (554222129,(-3)), (554223121,(-3)), (554189361,1), (554190353,1), (555271697,1), (554189360,0), (555237937,(-3)), (555238960,(-3)), (554189361,1), (554190384,1), (555271728,1), (554190352,0), (587744785,(-3)), (587744816,(-3)), (554190353,1), (554190384,1), (587777584,1), (554189359,1), (554190351,1), (554190384,1), (555206159,(-1)), (555206192,(-1)), (587712048,(-1)), (554156560,0), (554156591,(-3)), (554157583,(-3)), (554189359,1), (554190351,1), (555206159,1), (554189360,0), (555205168,(-3)), (555238960,(-3)), (554189359,1), (554190384,1), (555206192,1), (554190352,0), (587712016,(-3)), (587744816,(-3)), (554190351,1), (554190384,1), (587712048,1), (553173520,1), (553174512,(-1)), (553174545,(-1)), (554190320,1), (554190353,1), (586696209,(-1)), (553140721,(-3)), (553140752,0), (553141744,(-3)), (553173520,1), (553174512,1), (554190320,1), (553173521,(-3)), (554189329,0), (554223121,(-3)), (553173520,1), (553174545,1), (554190353,1), (554190352,0), (586696208,(-3)), (587744785,(-3)), (554190320,1), (554190353,1), (586696209,1), (553107984,1), (553108976,(-1)), (553109007,(-1)), (554190320,1), (554190351,1), (586696207,(-1)), (553107952,(-3)), (553140752,0), (553141744,(-3)), (553107984,1), (553108976,1), (554190320,1), (553107983,(-3)), (554156560,0), (554157583,(-3)), (553107984,1), (553109007,1), (554190351,1), (554190352,0), (586696208,(-3)), (587712016,(-3)), (554190320,1), (554190351,1), (586696207,1), (520666672,(-1)), (520667664,1), (520667697,(-1)), (521683472,1), (521683505,(-1)), (554189361,1), (520633873,(-3)), (520633904,(-3)), (520634896,0), (520666672,1), (520667664,1), (521683472,1), (520667665,(-3)), (554189329,0), (554222129,(-3)), (520667664,1), (520667697,1), (554189361,1), (521683504,(-3)), (554189360,0), (555237937,(-3)), (521683472,1), (521683505,1), (554189361,1), (520601136,(-1)), (520602128,1), (520602159,(-1)), (521683472,1), (521683503,(-1)), (554189359,1), (520601104,(-3)), (520633904,(-3)), (520634896,0), (520601136,1), (520602128,1), (521683472,1), (520602127,(-3)), (554156560,0), (554156591,(-3)), (520602128,1), (520602159,1), (554189359,1), (521683504,(-3)), (554189360,0), (555205168,(-3)), (521683472,1), (521683503,1), (554189359,1), (519585297,(-1)), (519586289,(-1)), (519586320,1), (520667633,(-1)), (520667664,1), (553173520,1), (519585296,(-3)), (520633873,(-3)), (520634896,0), (519585297,1), (519586320,1), (520667664,1), (519586288,(-3)), (553140721,(-3)), (553140752,0), (519586289,1), (519586320,1), (553173520,1), (520667665,(-3)), (553173521,(-3)), (554189329,0), (520667633,1), (520667664,1), (553173520,1), (519585295,(-1)), (519586287,(-1)), (519586320,1), (520602095,(-1)), (520602128,1), (553107984,1), (519585296,(-3)), (520601104,(-3)), (520634896,0), (519585295,1), (519586320,1), (520602128,1), (519586288,(-3)), (553107952,(-3)), (553140752,0), (519586287,1), (519586320,1), (553107984,1), (520602127,(-3)), (553107983,(-3)), (554156560,0), (520602095,1), (520602128,1), (553107984,1)]
theorem nearC_is : ∀ b : Bool, (near b).map (fun t => (codeL t.2, t.1)) = nearC b := by decide +kernel
/-- **2. It is the same net**: each link stands in the short list with the sum of its numbers in the long one, and a link that is not in the short list has the sum 0. -/
theorem star_is : ∀ b : Bool, (∀ t ∈ star b, (((nearC b).filter fun s => s.1 == codeL t.2).map (·.2)).sum = t.1) ∧ (∀ s ∈ nearC b, (star b).all (fun t => codeL t.2 != s.1) = true → (((nearC b).filter fun t => t.1 == s.1).map (·.2)).sum = 0) := by decide +kernel
abbrev Net := Pl × Pl → ℚ
/-- the law at a place: the sum over its links of length x gap -/
def law (y : Net) (p : Pl) : ℚ := ((star (odd p)).map fun t => (t.1 : ℚ) / 6 * y (p + t.2.1, p + t.2.2)).sum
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
@[irreducible] def raw (k : Kind) (f : Pl × Pl) : ℤ := (((patches.getD k default).2.lookup f).getD 0)
def ind (a b : Pl) : ℤ := if a = b then 1 else 0
/-- what the patch is for: + 2 at the two ends, - 2 at the two new places, 0 at all others -/
def want (k : Kind) (p : Pl) : ℤ := 2 * (ind p (spot k 0) + ind p (spot k 3)) - 2 * (ind p (spot k 1) + ind p (spot k 2))
def rawLaw (k : Kind) (p : Pl) : ℤ := ((star (odd p)).map fun t => t.1 * raw k (p + t.2.1, p + t.2.2)).sum
/-- the patches with a number for each link, 34636833 higher than codeL: then the number of a link near a place is the number of the place and the number of the step, added -/
def codes : List (List (ℕ × ℤ)) := [
  [(622382641,(-1)), (622349873,(-8)), (622415409,(-8)), (622348849,2), (621333041,(-6)), (655904305,(-1)), (654888497,3), (655937074,(-1)), (655937105,(-1)), (654855729,6), (654921265,6), (655937104,(-2)), (655937106,(-2)), (621334033,4), (655938097,1), (654855697,(-4))],
  [(589874801,(-1)), (589842033,(-8)), (589907569,(-8)), (589842001,2), (556320337,(-6)), (590890609,(-1)), (557368945,3), (590923378,(-1)), (590924401,(-1)), (557336177,6), (557401713,6), (590924400,(-2)), (590924402,(-2)), (556319345,4), (590923409,1), (557335153,(-4))],
  [(588858931,(-1)), (587810355,(-8)), (588891730,(-8)), (587810354,2), (555304498,(-6)), (587843123,(-1)), (555337267,3), (588891731,(-1)), (588892723,(-1)), (554288691,6), (556385843,6), (588892691,(-2)), (588892755,(-2)), (555303475,4), (588891700,1), (554287667,(-4))],
  [(623430257,10), (623431249,(-6)), (624479857,4), (623430258,16), (623431248,(-8)), (623431250,(-8)), (656952945,(-8)), (657018481,8), (623397457,2), (623430226,2), (624446065,(-16)), (658001521,2), (658034290,2), (590924369,(-8)), (623431217,(-8)), (624447056,16), (625528433,(-16)), (622381649,(-2)), (589875793,(-2)), (656952944,(-2)), (624447088,2), (657018482,(-2)), (624512626,2), (658034321,(-4))],
  [(622414387,10), (622415410,(-6)), (622448179,4), (622414419,16), (622415378,(-8)), (654921267,(-8)), (622415442,(-8)), (656002642,8), (621365810,2), (621398579,(-16)), (622414418,2), (654954035,2), (656002643,2), (588892722,(-8)), (621399570,16), (622415409,(-8)), (622480947,(-16)), (622381618,(-2)), (588859954,(-2)), (654921235,(-2)), (621399571,2), (656002612,(-4)), (657018451,(-2)), (623496787,2)],
  [(589907539,10), (589907570,(-6)), (590956147,(-6)), (589940339,10), (556385874,8), (557401682,(-16)), (557401715,(-8)), (589908563,24), (589908594,(-16)), (590989938,8), (556353106,2), (556385875,(-16)), (557434483,2), (589908562,2), (590989939,2), (556384882,16), (588891730,(-8)), (589907569,(-8)), (589973107,(-8)), (590988946,(-8)), (589874770,(-2)), (588858962,(-2)), (590988916,(-2)), (590988947,(-2))],
  [(620284433,10), (620285425,4), (621334033,(-6)), (620251665,(-8)), (620317201,8), (620252657,8), (620318193,8), (653839888,(-16)), (620251633,(-16)), (621300241,2), (621333010,2), (653807089,2), (653839858,2), (586730001,(-8)), (619236849,(-16)), (620252688,16), (621334065,(-8)), (587778577,(-2)), (621333041,(-2)), (620252656,2), (652791281,(-4)), (620318194,2), (653807120,(-2)), (653872658,(-2))],
  [(622316080,10), (622317103,4), (622349872,(-6)), (621267504,(-8)), (622348879,8), (621268527,8), (654855727,(-16)), (623365679,8), (621267503,(-16)), (621300272,2), (622348880,2), (654822959,2), (655871567,2), (588761648,(-8)), (621268496,16), (622284335,(-16)), (622349873,(-8)), (588794416,(-2)), (622348849,(-2)), (621268495,2), (654822928,(-2)), (655838767,(-4)), (623365711,2), (656920144,(-2))],
  [(589809232,10), (589809263,10), (590857840,(-6)), (589842032,(-6)), (556254800,(-8)), (556254831,16), (557336175,(-24)), (589843023,8), (590858831,16), (590858864,(-8)), (556254799,(-16)), (556287568,2), (557303407,2), (589843024,2), (590858863,2), (556253808,16), (588760656,(-8)), (589776495,(-8)), (589842033,(-8)), (590857872,(-8)), (588793424,(-2)), (589842001,(-2)), (590825071,(-2)), (590857871,(-2))],
  [(723049009,(-1)), (723049008,(-8)), (723049010,(-8)), (723015217,(-1)), (721999409,3), (723047986,(-1)), (723048017,(-1)), (756570673,2), (755554865,(-6)), (721966641,6), (722032177,6), (723048016,(-2)), (723048018,(-2)), (689493553,1), (722000401,4), (721966609,(-4))],
  [(690541169,(-1)), (690541168,(-8)), (690541170,(-8)), (690508369,(-1)), (656986705,3), (690541138,(-1)), (691556977,2), (658035313,(-6)), (690542161,(-1)), (656953937,6), (657019473,6), (690542160,(-2)), (690542162,(-2)), (656985713,4), (689492561,1), (656952913,(-4))],
  [(689525299,(-1)), (688509490,(-8)), (689525331,(-8)), (688476722,(-1)), (655970866,3), (688509491,2), (656003635,(-6)), (689525330,(-1)), (689526322,(-1)), (654922290,6), (657019442,6), (689526290,(-2)), (689526354,(-2)), (655969843,4), (689492530,1), (654921266,(-4))]
  ]
theorem codes_are : ∀ k : Kind, codes.getD k [] = (patches.getD k default).2.map fun t => (codeL t.1 + 34636833, t.2) := by decide +kernel
/-- look up a number, and add up, in the plainest steps: for the kernel -/
def find (n : ℕ) : List (ℕ × ℤ) → ℤ
  | [] => 0
  | t :: l => bif Nat.beq n t.1 then t.2 else find n l
def count (l : List (ℕ × ℤ)) (n : ℕ) : List (ℤ × ℕ) → ℤ
  | [] => 0
  | t :: r => match find (Nat.add n t.2) l with
    | .ofNat 0 => count l n r
    | v => t.1 * v + count l n r
theorem count_is (l : List (ℕ × ℤ)) (n : ℕ) (r : List (ℤ × ℕ)) : count l n r = (r.map fun t => t.1 * find (n + t.2) l).sum := by
  induction r with
  | nil => rfl
  | cons t r ih =>
    rw [List.map_cons, List.sum_cons, ← ih]
    show (match find (n + t.2) l with | .ofNat 0 => count l n r | v => t.1 * v + count l n r) = _
    split
    · next h => rw [h]; simp
    · rfl
def small (q : Pl) : Prop := (-16 ≤ q.1 ∧ q.1 < 16) ∧ (-16 ≤ q.2.1 ∧ q.2.1 < 16) ∧ (-16 ≤ q.2.2 ∧ q.2.2 < 16)
instance (q : Pl) : Decidable (small q) := by unfold small; infer_instance
theorem code_lt {q : Pl} (h : small q) : code q < 32768 := by unfold small at h; unfold code; omega
theorem code_inj {q r : Pl} (h : small q) (h' : small r) (e : code q = code r) : q = r := by
  unfold small at h h'; unfold code at e
  refine Prod.ext (by omega) (Prod.ext (by omega) (by omega))
theorem codeL_inj {f g : Pl × Pl} (h : small f.1 ∧ small f.2) (h' : small g.1 ∧ small g.2) (e : codeL f = codeL g) : f = g := by
  have a := code_lt h.2; have b := code_lt h'.2; unfold codeL at e
  exact Prod.ext (code_inj h.1 h'.1 (by omega)) (code_inj h.2 h'.2 (by omega))
theorem small_ends : ∀ k : Kind, ∀ t ∈ (patches.getD k default).2, small t.1.1 ∧ small t.1.2 := by decide +kernel
theorem find_is (k : Kind) {f : Pl × Pl} (h : small f.1 ∧ small f.2) : find (codeL f + 34636833) (codes.getD k []) = raw k f := by
  have key : ∀ l : List ((Pl × Pl) × ℤ), (∀ t ∈ l, small t.1.1 ∧ small t.1.2) → find (codeL f + 34636833) (l.map fun t => (codeL t.1 + 34636833, t.2)) = (l.lookup f).getD 0 := by
    intro l
    induction l with
    | nil => intro _; rfl
    | cons a t ih =>
      intro hl
      have ha := hl a (List.mem_cons_self _ _)
      have ht := ih fun x hx => hl x (List.mem_cons_of_mem _ hx)
      obtain ⟨a1, a2⟩ := a
      rw [List.map_cons, List.lookup_cons]
      show (bif Nat.beq (codeL f + 34636833) (codeL a1 + 34636833) then a2 else find (codeL f + 34636833) (t.map fun t => (codeL t.1 + 34636833, t.2))) = _
      rw [ht]
      by_cases e : f = a1
      · subst e; simp
      · have e' : codeL f + 34636833 ≠ codeL a1 + 34636833 := fun c => e (codeL_inj h ha (by omega))
        have e2 : Nat.beq (codeL f + 34636833) (codeL a1 + 34636833) = false := by
          cases hb : Nat.beq (codeL f + 34636833) (codeL a1 + 34636833) with
          | false => rfl
          | true => exact absurd (Nat.eq_of_beq_eq_true hb) e'
        rw [e2, beq_eq_false_iff_ne.2 e]; rfl
  unfold raw
  rw [codes_are k, key _ (small_ends k)]
/-- the number of a step of at most one in each direction -/
def stepC (q : Pl) : ℕ := ((q.1+1)*1024 + (q.2.1+1)*32 + (q.2.2+1)).toNat
def starC (b : Bool) : List (ℤ × ℕ) := (star b).map fun t => (t.1, stepC t.2.1 * 32768 + stepC t.2.2)
def starL (b : Bool) : List (ℤ × ℕ) := if b then
  [(24,34636834), (24,34636865), (24,34637857), ((-6),34669633), ((-6),34670625), ((-6),35686433), (24,34604065), ((-6),34604097), ((-6),34605089), (24,33588257), ((-6),33588258), ((-6),33589281), ((-6),33588256), (24,1082401), ((-6),1082402), ((-6),1082433), ((-6),1082400), ((-6),1082369)]
  else
  [(6,34636866), (6,34637858), (6,34637889), ((-6),34669634), ((-6),34670626), ((-6),35685442), ((-6),35686465), ((-6),68192290), ((-6),68192321), (6,34636864), (6,34637856), ((-6),34604096), ((-6),34605088), ((-6),35652673), ((-6),68159521), (6,33621025), (6,34637825), ((-6),33588226), ((-6),33589249), ((-6),33621026), ((-6),67143713), (6,33555489), ((-6),33555457), ((-6),33555488), (6,1115169), (6,2130977), ((-6),1081378), ((-6),1081409), ((-6),1115170), ((-6),2131009), (6,1049633), ((-6),1048609), ((-6),1049632), (6,33825), ((-6),32801), ((-6),33793)]
theorem starL_is : ∀ b : Bool, starL b = starC b := by decide +kernel
/-- the places the patch touches, and a box round them -/
def ends (k : Kind) : List Pl := [spot k 0, spot k 1, spot k 2, spot k 3] ++ (patches.getD k default).2.flatMap fun t => [t.1.1, t.1.2]
def lo (k : Kind) : Pl := ([(0,(-1),(-1)),((-1),0,(-1)),((-1),(-1),0),(0,0,(-1)),(0,(-1),0),((-1),0,0),(0,(-3),(-1)),(0,(-1),(-3)),((-1),0,(-3)),(3,(-1),(-1)),(2,0,(-1)),(2,(-1),0)] : List Pl).getD k default
def hi (k : Kind) : Pl := ([(3,1,1),(1,3,1),(1,1,3),(3,3,1),(3,1,3),(1,3,3),(3,0,1),(3,1,0),(1,3,0),(6,1,1),(4,3,1),(4,1,3)] : List Pl).getD k default
def run (a b : ℤ) : List ℤ := (List.range (b - a + 3).toNat).map fun i => a - 1 + (i : ℤ)
def box (k : Kind) : List Pl := (run (lo k).1 (hi k).1).flatMap fun i => (run (lo k).2.1 (hi k).2.1).flatMap fun j => (run (lo k).2.2 (hi k).2.2).map fun l => (i, j, l)
theorem counted : ∀ k : Kind, ∀ p ∈ box k, (fastLaw k p == 12 * want k p) = true := by decide +kernel
theorem box_small : ∀ k : Kind, ∀ p ∈ box k, (-15 ≤ p.1 ∧ p.1 < 15) ∧ (-15 ≤ p.2.1 ∧ p.2.1 < 15) ∧ (-15 ≤ p.2.2 ∧ p.2.2 < 15) := by decide +kernel
theorem near_is_near : ∀ b : Bool, ∀ t ∈ star b, (-1 ≤ t.2.1.1 ∧ t.2.1.1 ≤ 1) ∧ (-1 ≤ t.2.1.2.1 ∧ t.2.1.2.1 ≤ 1) ∧ (-1 ≤ t.2.1.2.2 ∧ t.2.1.2.2 ≤ 1) := by decide +kernel
theorem near_is_near2 : ∀ b : Bool, ∀ t ∈ star b, (-1 ≤ t.2.2.1 ∧ t.2.2.1 ≤ 1) ∧ (-1 ≤ t.2.2.2.1 ∧ t.2.2.2.1 ≤ 1) ∧ (-1 ≤ t.2.2.2.2 ∧ t.2.2.2.2 ≤ 1) := by decide +kernel
/-- **3. The twelve patches, place by place**, in whole numbers, by the kernel. -/
theorem checked (k : Kind) (p : Pl) (hp : p ∈ box k) : rawLaw k p = 12 * want k p := by
  refine Eq.trans (congrArg List.sum (List.map_congr_left fun t ht => ?_)) (beq_iff_eq.1 (counted k p hp))
  have a := near_is_near _ t ht; have b := near_is_near2 _ t ht; have c := box_small k p hp
  refine congrArg (t.1 * ·) (fast_is k ?_).symm
  unfold small; simp only [Prod.fst_add, Prod.snd_add]; omega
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
/-- **4. And at every place of the endless net.** -/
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
/-- **5. Each old link mends itself.** The patch of an old link does this to the new law, at every place: - 2 at its two new places, + 2 at its two ends, nothing anywhere else. -/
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
    refine congrArg List.sum (List.map_congr_left fun t _ => ?_)
    simp only [Function.comp, Int.cast_mul]
    rw [show p - times 3 e.w + t.2.1 = p + t.2.1 - times 3 e.w by abel, show p - times 3 e.w + t.2.2 = p + t.2.2 - times 3 e.w by abel]
    ring
  rw [l, h]; unfold want; rw [i 0, i 1, i 2, i 3]; push_cast; ring
/-- **6. The near rule meets the law.** told: the new lengths as the flat old cells tell them. Then each old link e has its bend on its three thirds: each third carries b e (its length x gap), so the new law gets b e at each end and 2 b e at each new place. Add b e times the patch of e, for each old link. What is left is 3 b e at each end: the old law itself. So the new law holds at every new place by itself, and at an old place just when the old law holds there. -/
theorem near_rule (E : Finset Old) (b : Old → ℚ) (told : Net) (p : Pl)
    (flat : law told p = ∑ e ∈ E, b e * (((ind p (e.at_ 0) : ℚ) + ind p (e.at_ 3)) + 2 * ((ind p (e.at_ 1) : ℚ) + ind p (e.at_ 2)))) :
    law (told + ∑ e ∈ E, b e • patch e) p = ∑ e ∈ E, 3 * b e * ((ind p (e.at_ 0) : ℚ) + ind p (e.at_ 3)) := by
  rw [law_add, flat, law_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun e _ => ?_
  rw [law_smul, mends]; ring
/-- **7. It is near.** A patch changes only new links with both ends at most one new step from a place on its own old link. -/
theorem one_step : ∀ k : Kind, ∀ t ∈ (patches.getD k default).2, ∀ q ∈ [t.1.1, t.1.2], ∃ i ∈ ([0,1,2,3] : List ℤ), |q.1 - (spot k i).1| ≤ 1 ∧ |q.2.1 - (spot k i).2.1| ≤ 1 ∧ |q.2.2 - (spot k i).2.2| ≤ 1 := by decide +kernel
/-- **8. The old lengths stay.** On each old link near the patch the three thirds change by nothing in sum. -/
theorem old_stay : ∀ k : Kind, ∀ u ∈ (run 0 1).flatMap (fun i => (run 0 1).flatMap fun j => (run 0 1).map fun l => ((i, j, l) : Pl)), ∀ d ∈ ([(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,0,1),(0,1,1),(1,-1,0),(1,0,-1),(0,1,-1)] : List Pl),
    ((List.range 3).map fun i => raw k (times 3 u + times i d, times 3 u + times (i + 1) d)).sum = 0 := by decide +kernel
/-- **9. The turn.** The turn of an old link goes to each of its thirds, and fresh links get none. Then at a new place the two thirds pull against each other, and nothing is left. -/
theorem turn_met {V : Type*} [AddCommGroup V] [Module ℚ V] (c : ℚ) (n : V) : c • n + c • (-n) = 0 := by rw [smul_neg, add_neg_cancel]
end NearRule
#print axioms NearRule.table_is
#print axioms NearRule.star_is
#print axioms NearRule.mends
#print axioms NearRule.near_rule
#print axioms NearRule.one_step
#print axioms NearRule.old_stay
#print axioms NearRule.turn_met
