import Std.Data.HashMap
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
def scale (n : Int) (p : P) : P := (n*p.1, n*p.2.1, n*p.2.2)
def fdiv3 (p : P) : P := (p.1.fdiv 3, p.2.1.fdiv 3, p.2.2.fdiv 3)
/- Who knows a bend? For the two kinds of old link: is length x gap of the link fixed by what stands at a few old places (all lengths of their links), for every old net that meets the old law?
   It is so just when length x gap, without those lengths, is a sum of old laws without them. Whole numbers modulo 2^61 - 1. bend.bin PART PARTS -/
def pm : Nat := 2305843009213693951
partial def powm (b e : Nat) : Nat := if e == 0 then 1 else let h := powm (b*b % pm) (e/2); if e % 2 == 1 then h*b % pm else h
def toM (x : Rat) : Nat := (((x.num % (pm : Int)).toNat) * powm (x.den % pm) (pm-2)) % pm
def star (p0 : P) : List (L × Rat) := Id.run do
  let mut m : Std.HashMap L Rat := {}
  for i in [0:2] do for j in [0:2] do for k in [0:2] do for c in cells (sub p0 (Int.ofNat i, Int.ofNat j, Int.ofNat k)) do if c.contains p0 then
    let t := table c; let id := prs.map fun (i, j) => link c[i]! c[j]!
    for e in [0:6] do let (a, b) := id[e]!; if a == p0 || b == p0 then for f in [0:6] do { m := m.insert id[f]! ((m.get? id[f]!).getD 0 + t[e*6+f]!) }
  return m.toList.filter fun (_, x) => x.num != 0
def gapRow (e : L) : List (L × Rat) := Id.run do
  let mut m : Std.HashMap L Rat := {}
  for i in [0:3] do for j in [0:3] do for k in [0:3] do for c in cells (sub e.1 (Int.ofNat i - 1, Int.ofNat j - 1, Int.ofNat k - 1)) do if c.contains e.1 && c.contains e.2 then
    let t := table c; let id := prs.map fun (i, j) => link c[i]! c[j]!; for a in [0:6] do if id[a]! == e then for f in [0:6] do { let x := t[a*6+f]!; m := m.insert id[f]! ((m.get? id[f]!).getD 0 + x) }
  return m.toList.filter fun (_, x) => x.num != 0
def main (args : List String) : IO Unit := do
  let part := args[0]!.toNat!; let parts := args[1]!.toNat!
  for (d, nm) in ([((1,0,0), "along an edge"), ((1,1,0), "across a face")] : List (P × String)) do
    let e : L := ((0,0,0), d); let g := gapRow e
    if part == 0 then IO.println s!"link {nm}: length x gap goes by {g.map fun (l, x) => s!"{l}: {x.num}/{x.den}"}"
    let box : List P := (List.range 6).flatMap fun i => (List.range 6).flatMap fun j => (List.range 5).map fun k => (Int.ofNat i - 2, Int.ofNat j - 2, Int.ofNat k - 2)
    let laws := (box.map star).toArray
    let near := (box.filter fun p => max (max (-p.1) (p.1 - d.1)) (max (max (-p.2.1) (p.2.1 - d.2.1)) p.2.2.natAbs) ≤ 1).toArray
    -- the links that the bend goes by must all be held, or be made up for by old laws
    let knows := fun (V : List P) => Id.run do
      let at_ := fun (l : L) => V.contains l.1 || V.contains l.2
      let mut ix : Std.HashMap L Nat := {}; let mut n := 0
      for r in laws do for (l, _) in r do if !at_ l && !ix.contains l then ix := ix.insert l n; n := n + 1
      for (l, _) in g do if !at_ l && !ix.contains l then ix := ix.insert l n; n := n + 1
      let vec := fun (r : List (L × Rat)) => r.foldl (fun (a : Array Nat) (l, x) => match ix.get? l with | some i => a.set! i (toM x) | none => a) (Array.mkArray n 0)
      let mut t := vec g; if t.all (· == 0) then return true
      let mut rows := laws.map vec; let mut piv : Array (Nat × Array (Nat × Nat)) := #[]
      for r0 in rows do
        let mut r := r0; for (c, p) in piv do { let z := r[c]!; if z != 0 then for (i, x) in p do r := r.modify i fun y => (y + (pm - z) * x) % pm }
        match r.findIdx? (· != 0) with
        | none => pure ()
        | some c => let inv := powm r[c]! (pm-2); piv := piv.push (c, ((Array.range n).filter fun i => r[i]! != 0).map fun i => (i, r[i]! * inv % pm))
      rows := #[]; for (c, p) in piv do { let z := t[c]!; if z != 0 then for (i, x) in p do t := t.modify i fun y => (y + (pm - z) * x) % pm }
      return t.all (· == 0)
    let mut tried := 0; let mut yes : List (List P) := []
    for i in [0:near.size] do for j in [i:near.size] do if (i * near.size + j) % parts == part then
      tried := tried + 1; let V := if i == j then [near[i]!] else [near[i]!, near[j]!]; if knows V then yes := V :: yes
    IO.println s!"link {nm}, part {part}: {tried} sets of one or two places tried, {yes.length} know the bend"
    -- larger sets: only places that hold a link that the bend goes by
    if part == 0 then
      let H := ((g.flatMap fun (l, _) => [l.1, l.2]).foldl (fun (m : List P) p => if m.contains p then m else m ++ [p]) []).toArray
      for k in [1:H.size+1] do
        let sets := ((List.range (2 ^ H.size)).map fun b => (List.range H.size).filterMap fun i => if (b >>> i) % 2 == 1 then some H[i]! else none).filter (·.length == k)
        let y := sets.filter knows; IO.println s!"link {nm}: of {sets.length} sets of {k} of the {H.size} places that hold a length it goes by, {y.length} know the bend{match y with | a :: _ => s!", such as {a}" | [] => ""}"
        if !y.isEmpty then break
