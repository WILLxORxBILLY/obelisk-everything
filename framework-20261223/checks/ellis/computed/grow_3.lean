import Std.Data.HashMap
/- Space that has grown more and more toward the middle. One rule: a link longer than b takes in a pair. A face whose four links have pairs is filled, and so is a cube whose twelve have. All else is as in shapes.lean. Does the cutting fit everywhere, and do the cells get thinner from round to round? -/
abbrev P := Array Int
def sub (a b : P) : P := #[a[0]! - b[0]!, a[1]! - b[1]!, a[2]! - b[2]!]
def det (a b c : P) : Int := a[0]!*(b[1]!*c[2]! - b[2]!*c[1]!) - a[1]!*(b[0]!*c[2]! - b[2]!*c[0]!) + a[2]!*(b[0]!*c[1]! - b[1]!*c[0]!)
def len2 (a b : P) : Int := let d := sub a b; d[0]!*d[0]! + d[1]!*d[1]! + d[2]!*d[2]!
def shape (a b c d : P) : Float := let v := (det (sub b a) (sub c a) (sub d a)).natAbs; let l := [len2 a b, len2 a c, len2 a d, len2 b c, len2 b d, len2 c d].foldl max 0
  Float.sqrt 2 * v.toFloat / (Float.ofInt l * Float.sqrt (Float.ofInt l))
def cross2 (a b c : P) : Int := let u := sub b a; let v := sub c a; let x := u[1]!*v[2]! - u[2]!*v[1]!; let y := u[2]!*v[0]! - u[0]!*v[2]!; let z := u[0]!*v[1]! - u[1]!*v[0]!; x*x + y*y + z*z
/-- how good is a half face: 1 for the even-sided -/
def tri (a b c : P) : Float := let l := [len2 a b, len2 a c, len2 b c].foldl max 0; Float.sqrt (Float.ofInt (cross2 a b c)) / (Float.ofInt l) * 1.1547005
def even (unit : Int) (a : P) : Bool := (a[0]! / unit + a[1]! / unit + a[2]! / unit) % 2 == 0
/-- the best way to cut a face with corners q (in order round it) into triangles: greatest worst triangle; if two are as good, the one with more links between even places -/
def best (unit : Int) (q : Array P) : List (P × P × P) := Id.run do
  let n := q.size; let mut W : Array (Float × Nat) := Array.mkArray (n*n) (9.0, 0); let mut C : Array Nat := Array.mkArray (n*n) 0
  for s in [2:n] do for i in [0:n-s] do
    let j := i + s; let mut b := (-1.0, 0); let mut c := i+1
    for k in [i+1:j] do
      let t := tri q[i]! q[k]! q[j]!; let l := W[i*n+k]!; let r := W[k*n+j]!
      let ev := (if k - i > 1 && even unit q[i]! && even unit q[k]! then 1 else 0) + (if j - k > 1 && even unit q[k]! && even unit q[j]! then 1 else 0)
      let w := (min t (min l.1 r.1), l.2 + r.2 + ev)
      if w.1 > b.1 + 1e-9 || ((w.1 - b.1).abs ≤ 1e-9 && w.2 > b.2) then b := w; c := k
    W := W.set! (i*n+j) b; C := C.set! (i*n+j) c
  let mut out := []; let mut st := [(0, n-1)]
  while !st.isEmpty do
    match st with
    | (i, j) :: r => st := r; if j - i ≥ 2 then let k := C[i*n+j]!; out := (q[i]!, q[k]!, q[j]!) :: out; st := (i, k) :: (k, j) :: st
    | [] => pure ()
  return out
def ax (i : Nat) (x : Int) : P := (#[0,0,0] : P).set! i x
def add (a b : P) : P := #[a[0]! + b[0]!, a[1]! + b[1]!, a[2]! + b[2]!]
/-- skin of a cube at o with side 6 u (u = the unit of its level): cut a b says if the link from a to b has a pair -/
def skin (o : P) (u : Int) (cut : P → P → Bool) : List (P × P × P) := Id.run do
  let mut out := []
  for i in [0:3] do for s in [0, 1] do
    let j := (i+1) % 3; let k := (i+2) % 3; let o := add o (ax i (6*u*s)); let a := o; let b := add a (ax j (6*u)); let c := add b (ax k (6*u)); let d := add a (ax k (6*u))
    let c1 := cut a b; let c2 := cut b c; let c3 := cut d c; let c4 := cut a d
    if c1 && c2 && c3 && c4 then
      for x in [0:3] do for y in [0:3] do
        let a := add o (add (ax j (2*u*x)) (ax k (2*u*y))); let b := add a (ax j (2*u)); let c := add b (ax k (2*u)); let d := add a (ax k (2*u))
        out := (if even (2*u) a then [(a,b,c),(a,c,d)] else [(a,b,d),(b,c,d)]) ++ out
    else if !(c1 || c2 || c3 || c4) then out := (if even (6*u) a then [(a,b,c),(a,c,d)] else [(a,b,d),(b,c,d)]) ++ out
    else
      let mut q : Array P := #[a]
      if c1 then q := (q.push (add a (ax j (2*u)))).push (add a (ax j (4*u)))
      q := q.push b; if c2 then q := (q.push (add b (ax k (2*u)))).push (add b (ax k (4*u)))
      q := q.push c; if c3 then q := (q.push (add d (ax j (4*u)))).push (add d (ax j (2*u)))
      q := q.push d; if c4 then q := (q.push (add a (ax k (4*u)))).push (add a (ax k (2*u)))
      out := best (2*u) q ++ out
  return out
def fiveCells (o : P) (u : Int) : List (P × P × P × P) := Id.run do
  let c := (List.range 8).map fun b => add o #[6*u*Int.ofNat (b%2), 6*u*Int.ofNat (b/2%2), 6*u*Int.ofNat (b/4)]
  let ev := c.filter (even (6*u)); let od := c.filter fun v => !even (6*u) v
  let q := fun (l : List P) => (l[0]!, l[1]!, l[2]!, l[3]!)
  return q ev :: od.map fun w => q (w :: ev.filter fun v => len2 v w == 36*u*u)
abbrev Map := Std.HashMap
/-- side = coarse cubes along the box; reach = how far from the middle a coarse link is just too long, in halves of the box; the middle lies off (o1, o2, o3) in sixths of a coarse link -/
def grow (rounds side : Nat) (reach : Float) (o1 o2 o3 : Int) : IO Unit := do
  let side : Int := side
  let top : Int := (3 : Int)^rounds   -- unit of the coarsest level; a coarse link is 6 top long
  let mid : P := #[3*side*top + o1*top + 1, 3*side*top + o2*top + 1, 3*side*top + o3*top + 1]; let R := (Float.ofInt (3*side*top))
  -- how much a link at x has been stretched: it falls as 1/r from the middle, and is even inside a core that gets smaller each round
  let core := R * reach / (Float.ofInt ((3 : Int)^(rounds-1)))
  let long : P → P → Bool := fun a b => Id.run do
    let f := fun (i : Nat) => (Float.ofInt (a[i]! + b[i]!)) / 2 - Float.ofInt mid[i]!; let r := Float.sqrt (f 0*f 0 + f 1*f 1 + f 2*f 2)
    let l := Float.sqrt (Float.ofInt (len2 a b)) / Float.ofInt (6*top)
    return l * (R * reach) / (if r > core then r else core) > (1.0 : Float)
  let mut cubes : Array (P × Int) := #[]
  for x in [0:side.toNat] do for y in [0:side.toNat] do for z in [0:side.toNat] do cubes := cubes.push (#[6*top*Int.ofNat x, 6*top*Int.ofNat y, 6*top*Int.ofNat z], top)
  let mut leaves : Array (P × Int) := #[]; let mut done := false; let mut filled : Array Nat := #[]
  while !done do
    let mut nxt := #[]
    for (o, u) in cubes do
      let all := (List.range 3).all fun i => (List.range 4).all fun b => let j := (i+1)%3; let k := (i+2)%3; let a := add o (add (ax j (6*u*Int.ofNat (b%2))) (ax k (6*u*Int.ofNat (b/2)))); long a (add a (ax i (6*u)))
      if all then for x in [0:3] do for y in [0:3] do for z in [0:3] do nxt := nxt.push (add o #[2*u*Int.ofNat x, 2*u*Int.ofNat y, 2*u*Int.ofNat z], u/3)
      else leaves := leaves.push (o, u)
    filled := filled.push (nxt.size/27); cubes := nxt; if nxt.isEmpty then done := true
  -- the cells
  let mut walls : Map (P × P × P) Nat := {}; let mut places : Map P Unit := {}; let mut vol := 0; let mut worst := 9.0; let mut sum := 0.0; let mut n := 0; let mut seams := 0; let mut seamsum := 0.0; let mut seamn := 0; let mut deep := 0; let mut fine := 9.0
  let lt := fun (a b : P) => a[0]! < b[0]! || (a[0]! == b[0]! && (a[1]! < b[1]! || (a[1]! == b[1]! && a[2]! < b[2]!)))
  let srt := fun (a b c : P) => let (a, b) := if lt b a then (b, a) else (a, b); let (b, c) := if lt c b then (c, b) else (b, c); let (a, b) := if lt b a then (b, a) else (a, b); (a, b, c)
  for (o, u) in leaves do
    let any := (List.range 3).any fun i => (List.range 4).any fun b => let j := (i+1)%3; let k := (i+2)%3; let a := add o (add (ax j (6*u*Int.ofNat (b%2))) (ax k (6*u*Int.ofNat (b/2)))); long a (add a (ax i (6*u)))
    -- would a third of a cut link of this cube take in a pair again? then the levels would jump
    for i in [0:3] do for b in [0:4] do
      let j := (i+1)%3; let k := (i+2)%3; let a := add o (add (ax j (6*u*Int.ofNat (b%2))) (ax k (6*u*Int.ofNat (b/2))))
      if long a (add a (ax i (6*u))) then for t in [0:3] do let c := add a (ax i (2*u*Int.ofNat t)); if long c (add c (ax i (2*u))) then deep := deep + 1
    let cells := if any then (let m := add o #[3*u, 3*u, 3*u]; (skin o u long).map fun (a,b,c) => (m, a, b, c)) else fiveCells o u
    if any then seams := seams + 1
    for (a, b, c, d) in cells do
      let s := shape a b c d; worst := min worst s; sum := sum + s; n := n + 1; vol := vol + (det (sub b a) (sub c a) (sub d a)).natAbs
      if any then seamsum := seamsum + s; seamn := seamn + 1
      if u == 1 && !any then fine := min fine s
      for w in [srt a b c, srt a b d, srt a c d, srt b c d] do walls := walls.insert w (walls.getD w 0 + 1)
      for v in [a, b, c, d] do places := places.insert v ()
  let mut once := 0; let mut more := 0; let far := 6*top*side
  for (w, k) in walls.toList do
    if k > 2 then more := more + 1
    if k == 1 then let (a, b, c) := w; if !((List.range 3).any fun i => (a[i]! == 0 && b[i]! == 0 && c[i]! == 0) || (a[i]! == far && b[i]! == far && c[i]! == far)) then once := once + 1
  IO.println s!"rounds {rounds}, box {side}, reach {reach}, off ({o1}, {o2}, {o3}): cubes filled by round {filled.toList}, places {places.size}, cells {n}, of these in seam cubes {seamn} ({seams} cubes); worst shape {worst}, mean {sum/n.toFloat}, mean in the seams {if seamn > 0 then seamsum/seamn.toFloat else 0}; walls that do not fit {once + more}, room filled {vol == 6*(far^3).natAbs}, jumps of level {deep}"
def main (args : List String) : IO Unit := do
  match args[0]! with
  | "a" => for k in [1, 2, 3, 4, 5] do grow k 6 0.62 0 0 0
  | "b" => for k in [2, 3] do grow k 8 0.75 2 1 (-1)
  | _ => for (a, b, c) in [(3, 0, 0), (3, 3, 0), (1, 2, 3), (2, 2, 1)] do grow 3 6 0.7 a b c
