import Std.Data.HashMap
/- One patch for one old link, in fractions, no rounding.
   The fine net: whole-number places, each unit cube in five cells (the cell in the middle on its four even corners). The old net: the same, three times as large.
   Unknown: y(f) = the change of the SQUARE of the length of each fine link f inside a box. The law at a place: sum over its links of length x gap. In y it has only fractions in it:
   for the link e of a cell with the corners i, j | k, l, and a = j - i, u = k - i, v = l - i :  length x d(angle) = - (dN - N/2 (dP1/P1 + dP2/P2)) / |det|,
   N = aa.uv - av.au, P1 = aa.uu - au.au, P2 = aa.vv - av.av, all from squares of lengths.
   Asked: law(y) = -2 at the two new places on the old link, +2 at its two ends, 0 at all other places; and the sum of y over the three thirds of every old link is 0.
   patch.bin DX DY DZ PAR ACROSS ALONG OUT SUMS : the old link from (3 PAR,0,0) in the direction (DX,DY,DZ), box = all places at most ACROSS fine steps beside it and ALONG beyond it. SUMS 0 = old sums left free -/
/-- fractions -/
structure Rat where
  num : Int
  den : Nat
deriving BEq, Inhabited
def mkRat (n : Int) (d : Nat) : Rat := let g := Nat.gcd n.natAbs d; if g == 0 then ⟨0, 1⟩ else ⟨n / (g : Int), d / g⟩
instance : Coe Int Rat := ⟨fun n => ⟨n, 1⟩⟩
instance (n : Nat) : OfNat Rat n := ⟨⟨n, 1⟩⟩
instance : Inhabited Rat := ⟨0⟩
instance : Add Rat := ⟨fun a b => mkRat (a.num * b.den + b.num * a.den) (a.den * b.den)⟩
instance : Sub Rat := ⟨fun a b => mkRat (a.num * b.den - b.num * a.den) (a.den * b.den)⟩
instance : Mul Rat := ⟨fun a b => mkRat (a.num * b.num) (a.den * b.den)⟩
instance : Div Rat := ⟨fun a b => if b.num < 0 then mkRat (-(a.num * b.den)) (a.den * b.num.natAbs) else mkRat (a.num * b.den) (a.den * b.num.natAbs)⟩
abbrev P := Int × Int × Int
abbrev L := P × P
def add (a b : P) : P := (a.1+b.1, a.2.1+b.2.1, a.2.2+b.2.2)
def sub (a b : P) : P := (a.1-b.1, a.2.1-b.2.1, a.2.2-b.2.2)
def dot (a b : P) : Int := a.1*b.1 + a.2.1*b.2.1 + a.2.2*b.2.2
def even (a : P) : Bool := (a.1 + a.2.1 + a.2.2) % 2 == 0
def lt (a b : P) : Bool := a.1 < b.1 || (a.1 == b.1 && (a.2.1 < b.2.1 || (a.2.1 == b.2.1 && a.2.2 < b.2.2)))
def link (a b : P) : L := if lt a b then (a, b) else (b, a)
def corners : List P := [(0,0,0),(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,0,1),(0,1,1),(1,1,1)]
/-- the five cells of the unit cube with the least corner o -/
def cells (o : P) : List (Array P) :=
  let c := corners.map (add o ·); let ev := c.filter even; let od := c.filter (! even ·)
  ev.toArray :: od.map fun p => (p :: ev.filter fun q => dot (sub q p) (sub q p) == 1).toArray
def prs : Array (Nat × Nat) := #[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
/-- - length x d(angle at e) / d(square of f), for the six links of a cell: what the cell adds to length x gap -/
def table (c : Array P) : Array Rat := Id.run do
  let s := prs.map fun (i, j) => dot (sub c[i]! c[j]!) (sub c[i]! c[j]!)
  let ix := fun (i j : Nat) => (prs.findIdx? (· == (min i j, max i j))).getD 9
  let mut out : Array Rat := #[]
  for (i, j) in prs do
    let r := (List.range 4).filter fun x => x != i && x != j; let k := r[0]!; let l := r[1]!
    -- squares -> products, and their changes with the square f
    let q := fun (g : Nat → Rat) => let aa := g (ix i j); let uu := g (ix i k); let vv := g (ix i l)
      (aa, uu, vv, (aa + uu - g (ix j k))/2, (aa + vv - g (ix j l))/2, (uu + vv - g (ix k l))/2)
    let (aa, uu, vv, au, av, uv) := q fun n => ((s[n]! : Int) : Rat)
    let N := aa*uv - av*au; let P1 := aa*uu - au*au; let P2 := aa*vv - av*av
    let a := sub c[j]! c[i]!; let u := sub c[k]! c[i]!; let v := sub c[l]! c[i]!
    let det := a.1*(u.2.1*v.2.2 - u.2.2*v.2.1) - a.2.1*(u.1*v.2.2 - u.2.2*v.1) + a.2.2*(u.1*v.2.1 - u.2.1*v.1)
    for f in [0:6] do
      let (daa, duu, dvv, dau, dav, duv) := q fun n => if n == f then 1 else 0
      let dN := daa*uv + aa*duv - dav*au - av*dau; let dP1 := daa*uu + aa*duu - 2*au*dau; let dP2 := daa*vv + aa*dvv - 2*av*dav
      out := out.push ((dN - N/2*(dP1/P1 + dP2/P2)) / (((Int.natAbs det : Nat) : Int) : Rat))
  return out
/- rule.bin DIR : the whole near rule, in true fractions.
   Old squares Y (one old link changed by 1, all others 0) -> new squares: what the flat old cells tell, and for each old link 1/3 of its (length x gap) times its patch.
   Asked at every new-net place: the new law = the old law at an old place, 0 at a new place. Also: the thirds keep the old length. And the table against true angles, by small steps. -/
def scale (n : Int) (p : P) : P := (n*p.1, n*p.2.1, n*p.2.2)
def fdiv3 (p : P) : P := (p.1.fdiv 3, p.2.1.fdiv 3, p.2.2.fdiv 3)
abbrev M (K : Type) [BEq K] [Hashable K] := Std.HashMap K Rat
def put {K : Type} [BEq K] [Hashable K] (m : M K) (k : K) (x : Rat) : M K := m.insert k ((m.get? k).getD 0 + x)
def cubes (p : P) (r : Nat) : List P := (List.range (2*r)).flatMap fun i => (List.range (2*r)).flatMap fun j => (List.range (2*r)).map fun k => add p (Int.ofNat i - r, Int.ofNat j - r, Int.ofNat k - r)
/-- length x gap of every link, from changes of squares in a part of the net. u = the size of a cube -/
def loads (y : M L) (os : List P) (u : Int) : M L := Id.run do
  let mut g : M L := {}
  for o in os do for c in cells o do
    let id := prs.map fun (i, j) => link c[i]! c[j]!; let v := id.map fun f => (y.get? f).getD 0
    if v.any (·.num != 0) then
      let t := table c; for e in [0:6] do let mut x : Rat := 0; for f in [0:6] do { x := x + t[e*6+f]! * v[f]! }; if x.num != 0 then g := put g id[e]! (x / (u : Rat))
  return g
def lawOf (g : M L) : M P := g.fold (fun m (a, b) x => put (put m a x) b x) {}
def main (args : List String) : IO Unit := do
  let dir := args[0]!
  let mut patch : Std.HashMap (Nat × P) (List (L × Rat)) := {}; let mut kinds : List (Nat × P) := []
  for s in ((← IO.FS.readFile "kinds").splitOn "\n").filter (· != "") do
    let w := s.splitOn ":"; let p := w[0]!.toNat!; let d : P := (w[1]!.toInt!, w[2]!.toInt!, w[3]!.toInt!)
    let t := (← IO.FS.readFile s!"{dir}/p_{w[0]!}_{w[1]!}_{w[2]!}_{w[3]!}").splitOn "\n"; let den := ((t[0]!).splitOn " ")[2]!.toNat!
    patch := patch.insert (p, d) (((t.drop 1).filter (· != "")).map fun s => let n := ((s.splitOn " ").map String.toInt!).toArray; (((n[0]!, n[1]!, n[2]!), (n[3]!, n[4]!, n[5]!)), mkRat n[6]! den)); kinds := (p, d) :: kinds
  -- the table against angles
  let ang := fun (s : Array Float) (i j : Nat) => let ix := fun (i j : Nat) => (prs.findIdx? (· == (min i j, max i j))).getD 9
    let r := (List.range 4).filter fun x => x != i && x != j; let k := r[0]!; let l := r[1]!
    let aa := s[ix i j]!; let uu := s[ix i k]!; let vv := s[ix i l]!; let au := (aa + uu - s[ix j k]!)/2; let av := (aa + vv - s[ix j l]!)/2; let uv := (uu + vv - s[ix k l]!)/2
    Float.acos ((aa*uv - av*au) / Float.sqrt ((aa*uu - au*au)*(aa*vv - av*av)))
  let mut off := 0.0
  for c in cells (0,0,0) do
    let s := prs.map fun (i, j) => Float.ofInt (dot (sub c[i]! c[j]!) (sub c[i]! c[j]!)); let t := table c
    for e in [0:6] do for f in [0:6] do
      let (i, j) := prs[e]!; let h := 1e-3; let d := (8*(ang (s.modify f (· + h)) i j - ang (s.modify f (· - h)) i j) - (ang (s.modify f (· + 2*h)) i j - ang (s.modify f (· - 2*h)) i j)) / (12*h)
      let z := t[e*6+f]!; off := max off (-(Float.sqrt s[e]!)*d - Float.ofInt z.num / z.den.toFloat).abs
  IO.println s!"table against the angles themselves, by small steps: greatest difference {off*1e9} e-9"
  for c in (cells (0,0,0)).take 2 do IO.println s!"table, cell {c.toList}: {((table c).toList.map fun z => s!"{z.num}/{z.den}")}"
  -- the rule
  let mut wrong := 0; let mut seen := 0; let mut reach : Int := 0
  for (par, d) in kinds do
    let o : P := (par, 0, 0); let E : L := link o (add o d); let Y : M L := put {} E 1
    let G := loads Y (cubes o 3) 1   -- on the old net, sizes 1; true sizes are 3 times that
    -- told: in each old cell the squares go as in flat space. A fine link f inside it: sum over pairs of corners of - w_i w_j (change of the square ij), w = its parts along the corners
    let mut y : M L := {}
    for co in cubes o 2 do for c in cells co do
      let id := prs.map fun (i, j) => link c[i]! c[j]!
      if id.contains E then
        let a := c.map (scale 3 ·); let e1 := sub a[1]! a[0]!; let e2 := sub a[2]! a[0]!; let e3 := sub a[3]! a[0]!
        let det3 := fun (a b c : P) => a.1*(b.2.1*c.2.2 - b.2.2*c.2.1) - a.2.1*(b.1*c.2.2 - b.2.2*c.1) + a.2.2*(b.1*c.2.1 - b.2.1*c.1)
        let D := det3 e1 e2 e3; let parts := fun (v : P) => let w1 := det3 v e2 e3; let w2 := det3 e1 v e3; let w3 := det3 e1 e2 v; #[D - w1 - w2 - w3, w1, w2, w3]   -- over D
        let inside := fun (p : P) => (parts (sub p a[0]!)).all fun x => x * D ≥ 0
        for fo in cubes (add (scale 3 co) (1,1,1)) 3 do for fc in cells fo do for (i, j) in prs do
          let f := link fc[i]! fc[j]!
          if inside f.1 && inside f.2 && !y.contains f then
            let w1 := parts (sub f.1 a[0]!); let w2 := parts (sub f.2 a[0]!); let w := Array.zipWith w2 w1 (· - ·)
            let mut x : Int := 0; for (n, (i, j)) in [0,1,2,3,4,5].zip prs.toList do { if id[n]! == E then x := x - w[i]! * w[j]! }
            y := y.insert f (mkRat x (D*D).natAbs)
    -- the change of a true square is 9 times that of the small old net; told squares above are of the large cells with the change 1. Loads of large cells: 1/3 of G
    for ((a, b), x) in G.toList do
      let t := sub b a; let pr := ((a.1 + a.2.1 + a.2.2) % 2).natAbs; let s : P := sub (scale 3 a) (3 * (pr : Int), 0, 0)
      match patch.get? (pr, t) with
      | some q => for ((p1, p2), z) in q do { let f := link (add p1 s) (add p2 s); y := put y f (x / 9 * z) }
      | none => IO.println s!"no patch for {t}"
    let N := lawOf (loads y (cubes (add (scale 3 o) (1,1,1)) 9) 1); let Ol := lawOf G
    let mut pts : M P := {}; for (p, _) in N.toList do pts := pts.insert p 0; for (p, _) in Ol.toList do pts := pts.insert (scale 3 p) 0
    for (p, _) in pts.toList do
      let w : Rat := if scale 3 (fdiv3 p) == p then (Ol.get? (fdiv3 p)).getD 0 / 3 else 0
      seen := seen + 1; let n := (N.get? p).getD 0; if (n - w).num != 0 then wrong := wrong + 1
    -- the thirds keep the old length: sum over the thirds of the change of the square = 1/3 of the change of the old square
    for ((a, b), _) in G.toList do
      let t := sub b a; let p := scale 3 a; let sum := [0,1,2].foldl (fun (s : Rat) (i : Int) => s + (y.get? (link (add p (scale i t)) (add p (scale (i+1) t)))).getD 0) 0
      let w : Rat := if link a b == E then 1/3 else 0; seen := seen + 1; if (sum - w).num != 0 then wrong := wrong + 1
    for ((a, b), x) in y.toList do if x.num != 0 then
      for q in [a, b] do let m := sub q (scale 3 o); reach := max reach (max m.1.natAbs (max m.2.1.natAbs m.2.2.natAbs))
    IO.println s!"old link {E}: changes the gaps of {G.size} old links and {(y.toList.filter fun (_, x) => x.num != 0).length} new lengths"
  IO.println s!"in true fractions: {seen} places and thirds looked at, {wrong} not as asked; no new length changes further than {reach} new links off along an axis"
