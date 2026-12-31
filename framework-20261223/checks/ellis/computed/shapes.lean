/- A cube of which some links have taken in a pair. Can it be cut into healthy cells? All 4,096 choices of links. Coordinates in sixths of a link: 0 and 6 are the corners, 2 and 4 the pair. "Shape" is 1 for the regular cell and 0 for a flat one, as in WAY.md and SEAM.md.
   Rules: a face with no cut link is cut by the diagonal between its even places. A face whose four links are all cut is filled: nine small faces. Any other face is cut as well as it can be, without a new place. Then one place inside is joined to all the skin. If all twelve links are cut the cube becomes 27 small ones, and needs no such place. -/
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
def main : IO Unit := do
  let o : P := #[0,0,0]
  let edges : Array (P × P) := ((List.range 3).flatMap fun i => (List.range 4).map fun b => let j := (i+1)%3; let k := (i+2)%3; let a := add (ax j (6*Int.ofNat (b%2))) (ax k (6*Int.ofNat (b/2))); (a, add a (ax i 6))).toArray
  let inner : List P := (List.range 8).map fun b => #[2 + 2*Int.ofNat (b%2), 2 + 2*Int.ofNat (b/2%2), 2 + 2*Int.ofNat (b/4)]
  let five := (fiveCells o 1).map fun (a,b,c,d) => shape a b c d
  IO.println s!"no link cut, five cells: {five}"
  let mut wm := 9.0; let mut wi := 9.0; let mut sm := 0.0; let mut n := 0; let mut byN : Array (Float × Float) := Array.mkArray 13 (9.0, 9.0); let mut okv := true
  for m in [1:4095] do
    let cut := fun (a b : P) => match edges.findIdx? fun e => e == (a, b) with | some i => (m >>> i) % 2 == 1 | none => false
    let sk := skin o 1 cut
    let q := fun (x : P) => sk.foldl (fun s (a,b,c) => min s (shape x a b c)) 9.0
    let vol := fun (x : P) => sk.foldl (fun s (a,b,c) => s + (det (sub a x) (sub b x) (sub c x)).natAbs) 0
    if vol #[3,3,3] != 6*216 then okv := false
    let a := q #[3,3,3]; let b := inner.foldl (fun s x => max s (q x)) 0
    let k := (List.range 12).foldl (fun s i => s + (m >>> i) % 2) 0
    wm := min wm a; wi := min wi b; sm := sm + a; n := n + 1; byN := byN.modify k fun (x, y) => (min x a, min y b)
  IO.println s!"4094 choices: worst cell with a place in the middle {wm} (mean of the worst {sm / n.toFloat}); with the best of the eight inner places {wi}. The cells fill the cube each time: {okv}"
  IO.println s!"worst by number of cut links 1..11: {(byN.toList.drop 1).dropLast}"
  IO.println s!"all 27 small cubes: {((fiveCells #[0,0,0] 1).map fun (a,b,c,d) => shape a b c d).foldl min 9.0}"
