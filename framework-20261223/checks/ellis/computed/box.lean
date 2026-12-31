/- Which box comes out? The net in four directions, 24 cells to a box, its store area × gap to second order (as in waves.lean and leaning.lean). g = the table of a box: g i j = edge i times edge j. Two families: the tick upright and the edges of space with leans; and all four edges alike, g = 1 - kappa (all ones), where time runs along the longest link.
   Modes: straight T | lean T s | alike kappa (all in ten-thousandths): how many waves run, for 100 ways by chance.  look kappa | cut | limit | half | sky | formula -/
abbrev C := Float × Float
@[inline] def cm (a b : C) : C := (a.1*b.1 - a.2*b.2, a.1*b.2 + a.2*b.1)
def perms : List (List Nat) := (List.range 4).flatMap fun a => (List.range 4).flatMap fun b => (List.range 4).flatMap fun c => (List.range 4).filterMap fun d => if a != b && a != c && a != d && b != c && b != d && c != d then some [a,b,c,d] else none
def bit (v i : Nat) : Float := if (v >>> i) % 2 == 1 then 1 else 0
abbrev G4 := Array Float
def dotv (g : G4) (a b : Nat) : Float := (List.range 4).foldl (fun s i => (List.range 4).foldl (fun s j => s + bit a i * bit b j * g[i*4+j]!) s) 0
def pairs5 : Array (Nat × Nat) := ((List.range 5).flatMap fun i => (List.range 5).filterMap fun j => if i < j then some (i, j) else none).toArray
def inv4 (g : Array Float) : Array Float := Id.run do   -- 4 × 4, by elimination
  let mut a := g; let mut b := (Array.range 16).map fun k => if k / 4 == k % 4 then 1.0 else 0.0
  for c in [0:4] do
    let mut p := c; for r in [c:4] do if a[r*4+c]!.abs > a[p*4+c]!.abs then p := r
    for k in [0:4] do let t := a[c*4+k]!; a := a.set! (c*4+k) a[p*4+k]!; a := a.set! (p*4+k) t; let t := b[c*4+k]!; b := b.set! (c*4+k) b[p*4+k]!; b := b.set! (p*4+k) t
    let d := a[c*4+c]!; for k in [0:4] do a := a.set! (c*4+k) (a[c*4+k]! / d); b := b.set! (c*4+k) (b[c*4+k]! / d)
    for r in [0:4] do if r != c then let f := a[r*4+c]!; for k in [0:4] do a := a.set! (r*4+k) (a[r*4+k]! - f * a[c*4+k]!); b := b.set! (r*4+k) (b[r*4+k]! - f * b[c*4+k]!)
  return b
/-- the table of one cell over its ten links (without √det g) -/
def cell (T : G4) (v : Array Nat) : Array Float := Id.run do
  let s := fun (i j : Nat) => let d := v[i]! ^^^ v[j]!; dotv T d d
  let g := (Array.range 16).map fun k => (s 0 (k/4+1) + s 0 (k%4+1) - (if k/4 == k%4 then 0 else s (k/4+1) (k%4+1))) / 2
  let q := inv4 g
  let G := (Array.range 25).map fun k => let i := k / 5; let j := k % 5
    if i > 0 && j > 0 then q[(i-1)*4+(j-1)]! else if i == 0 && j == 0 then q.foldl (· + ·) 0 else let m := (max i j) - 1; -(q[m*4]! + q[m*4+1]! + q[m*4+2]! + q[m*4+3]!)
  -- change of G_ij with the squared length of the link (k,l): G_ij changes by (G_ik G_jl + G_il G_jk) / 2
  let dG := fun (i j k l : Nat) => (G[i*5+k]! * G[j*5+l]! + G[i*5+l]! * G[j*5+k]!) / 2
  let mut K := Array.mkArray 100 0.0
  for (i, j) in pairs5 do
    let r := ((List.range 5).filter fun x => x != i && x != j).toArray; let a := r[0]!; let b := r[1]!; let c := r[2]!
    let s1 := s a b; let s2 := s a c; let s3 := s b c; let det := s1*s2 - (s1+s2-s3)*(s1+s2-s3)/4
    let part := [((a, b), (s2+s3-s1)/2), ((a, c), (s1+s3-s2)/2), ((b, c), (s1+s2-s3)/2)]
    for e in [0:10] do
      let (k, l) := pairs5[e]!
      let n := dG i j k l - G[i*5+j]! / 2 * (dG i i k l / G[i*6]! + dG j j k l / G[j*6]!)
      for ((x, y), d) in part do let p := (pairs5.findIdx? (· == (x, y))).getD 0; K := K.modify (p*10+e) (· - d * n / (4 * det))
  return K
structure Net where (cells : Array (Array Nat × Array Float))
def build (T : G4) : Net := ⟨(perms.map fun p => let v := (List.range 5).toArray.map fun k => (p.take k).foldl (fun a b => a ||| (1 <<< b)) 0; (v, cell T v)).toArray⟩
/-- the four waves that only move the places -/
def moves (k : Array Float) : Array C := Id.run do
  let mut N : Array C := Array.mkArray 60 (0, 0)
  for t in [1:16] do let a := bit t 0 * k[0]! + bit t 1 * k[1]! + bit t 2 * k[2]! + bit t 3 * k[3]!
                     for i in [0:4] do let w := bit t i; N := N.set! ((t-1)*4+i) (w * (Float.cos a - 1), w * Float.sin a)
  return N
/-- the table once more, put together beforehand: M (t,u) = sum of numbers times e^(i k·d), d = steps of -1, 0, 1 -/
structure Quick where (t : Array Nat) (d : Array Nat) (x : FloatArray)
def quick (n : Net) : Quick := Id.run do
  let mut m : Array Float := Array.mkArray (225*81) 0
  let off := fun (v w : Nat) => (List.range 4).foldl (fun s i => s*3 + (1 + (w >>> i) % 2 - (v >>> i) % 2)) 0
  for (v, K) in n.cells do for e in [0:10] do for f in [0:10] do
    let (i, j) := pairs5[e]!; let (a, b) := pairs5[f]!; let t := (v[i]! ^^^ v[j]!) - 1; let u := (v[a]! ^^^ v[b]!) - 1
    if u <= t then m := m.modify ((t*15+u)*81 + off v[i]! v[a]!) (· + K[e*10+f]!)
  let mut q : Quick := ⟨#[], #[], ⟨#[]⟩⟩
  for z in [0:225*81] do if m[z]!.abs > 1e-12 then q := ⟨q.t.push (z/81), q.d.push (z%81), q.x.push m[z]!⟩
  return q
def quickLifted (q : Quick) (k : Array Float) : Array C := Id.run do
  let ph := (Array.range 81).map fun d => let a := (Float.ofInt (Int.ofNat (d/27) - 1))*k[0]! + (Float.ofInt (Int.ofNat (d/9%3) - 1))*k[1]! + (Float.ofInt (Int.ofNat (d/3%3) - 1))*k[2]! + (Float.ofInt (Int.ofNat (d%3) - 1))*k[3]!; (Float.cos a, Float.sin a)
  let mut M : Array C := Array.mkArray 225 (0, 0)
  for i in [0:q.t.size] do let p := ph[q.d[i]!]!; let x := q.x.get! i; M := M.modify q.t[i]! fun m => (m.1 + x*p.1, m.2 + x*p.2)
  let N := moves k
  for i in [0:15] do for j in [0:i+1] do
    let mut s := M[i*15+j]!
    for a in [0:4] do let x := N[i*4+a]!; let y := N[j*4+a]!; let r := cm x (y.1, -y.2); s := (s.1 + r.1, s.2 + r.2)
    M := M.set! (i*15+j) s
  return M
/-- how many own values lie below 0, by taking one row off after the other (Sylvester). Quick. -/
def neg (dim : Nat) (H : Array C) : Nat := Id.run do
  let mut a := (Array.range (dim*dim)).map fun z => H[(z/dim)*15 + z%dim]!; let mut c := 0
  for p in [0:dim] do
    let d := a[p*dim+p]!.1; if d < 0 then c := c + 1
    for i in [p+1:dim] do
      let x := a[i*dim+p]!; let f : C := (x.1/d, x.2/d)
      if f.1 != 0 || f.2 != 0 then for j in [p+1:i+1] do let y := a[j*dim+p]!; let r := cm f (y.1, -y.2); a := a.modify (i*dim+j) fun z => (z.1 - r.1, z.2 - r.2)
  return c
/-- the waves on one round of the time way, as places and signs. +1: like the news itself; -1: turned round (it holds less than nothing if the news holds more) -/
def round_ (n : Quick) (dim : Nat) (k : Float → Array Float) (steps : Nat) : List (Float × Int) := Id.run do
  let cnt := fun (th : Float) => neg dim (quickLifted n (k th)); let st := 0.0013
  let mut c := cnt st; let mut out := []; let first := c
  for i in [1:steps+1] do
    let b := st + 6.283185307179586 * i.toFloat / steps.toFloat; let d := if i == steps then first else cnt b
    if d != c then out := out ++ [(b, (Int.ofNat c) - (Int.ofNat d))]
    c := d
  return out
def total (l : List (Float × Int)) : Nat := l.foldl (fun s x => s + x.2.natAbs) 0
def straightWay (q : Array Float) : Float → Array Float := fun th => #[q[0]!, q[1]!, q[2]!, th]
def alikeWay (q : Array Float) : Float → Array Float := fun th => #[q[0]!+th, q[1]!+th, q[2]!+th, th - q[0]! - q[1]! - q[2]!]
def survey (name : String) (g : G4) (dim : Nat) (way : Array Float → Float → Array Float) (tries steps : Nat) : IO Unit := do
  let n := quick (build g); let mut r := mkStdGen 3; let mut hist : List (Nat × Nat) := []
  for _ in [0:tries] do
    let mut q : Array Float := #[]
    for _ in [0:3] do let (x, r') := randNat r 0 1000000; r := r'; q := q.push (x.toFloat / 1000000 * 6.283185307179586 - 3.141592653589793)
    let c := total (round_ n dim (way q) steps); hist := if hist.any (·.1 == c) then hist.map fun (a, m) => if a == c then (a, m+1) else (a, m) else (c, 1) :: hist
  IO.println s!"{name}: (waves that run, how often) {hist.toArray.qsort (fun a b => a.1 > b.1)}"
def gk (kap : Float) : G4 := (Array.range 16).map fun z => (if z/4 == z%4 then 1 else 0) - kap
def gs (a b c T : Float) : G4 := #[1,a,b,0, a,1,c,0, b,c,1,0, 0,0,0,-T]
def dimOf (a b c : Float) : Nat := if a == 0 && b == 0 && c == 0 then 14 else 15   -- with right angles the longest link is in nothing (WAVES.md)
/-- the lag beside k² of each shape, for steps k u at the pace u beside the long waves -/
def lags (n : Quick) (dim : Nat) (k : Float → Array Float) (K : Float) : List Float := Id.run do
  let cnt := fun (u : Float) => neg dim (quickLifted n (k u)); let mut out := []; let lo := 1 - 0.09*K*K*10; let hi := 1 + 0.03*K*K*10; let mut p := lo; let mut c0 := cnt lo
  for i in [1:41] do
    let e := lo + (hi-lo)*i.toFloat/40; let d := cnt e
    for _ in [0:3] do if d != c0 then
      let mut x := p; let mut y := e
      for _ in [0:30] do let m := (x+y)/2; if cnt m == c0 then x := m else y := m
      let c1 := cnt y; for _ in [0:(if c1 > c0 then c1 - c0 else c0 - c1)] do out := out ++ [(1 - (x+y)/2)/(K*K)]
      p := y; c0 := c1
    p := e; c0 := d
  return out
/-- for a way v in space (so many steps along x, y, z), the tick upright -/
def upright (a b c T : Float) (v : Array Float) (K : Float) : Float → Array Float :=
  let q := #[v[0]! + a*v[1]! + b*v[2]!, a*v[0]! + v[1]! + c*v[2]!, b*v[0]! + c*v[1]! + v[2]!]; let l := Float.sqrt (v[0]!*q[0]! + v[1]!*q[1]! + v[2]!*q[2]!)
  fun u => #[K*q[0]!/l, K*q[1]!/l, K*q[2]!/l, u*K*Float.sqrt T]
def sgn : List (List Float) := [[1,1,1],[1,-1,-1],[-1,1,-1],[-1,-1,1]]
/-- for a way v, in the all-alike box -/
def slanted (kap : Float) (v : List Float) (K : Float) : Float → Array Float :=
  let l := Float.sqrt (v.foldl (fun s x => s + x*x) 0); let q := (sgn.map fun e => (List.zipWith (· * ·) e v).foldl (· + ·) 0 / (2*l)).toArray; let r := Float.sqrt (4*kap-1) / 2
  fun u => q.map fun x => r*u*K - K*x
def formula (kap : Float) (v : List Float) : Float × Float :=   -- Washburn and Allahyarov (2026), their (22) and (23), as lags
  let l := Float.sqrt (v.foldl (fun s x => s + x*x) 0); let v := v.map (· / l); let i3 := v.foldl (· * ·) 1; let i4 := v.foldl (fun s x => s + x*x*x*x) 0
  let d := 48*(2*kap-1); let a0 := -(132*kap^3 - 48*kap^2 - 2*kap + 1)/d; let a1 := Float.pow (4*kap-1) 1.5 / 4; let a2 := (60*kap^3-40*kap^2+10*kap-1)/d; let s := kap*(3*kap-1)*(5*kap-1)/(6*(2*kap-1))
  let m := a0 - a1*i3 + a2*i4; let r := (Float.sqrt (max 0 ((1+i4)*(1+i4) - 48*i3*i3)) * s / 2).abs; (-(m - r), -(m + r))
/-- do all waves run? ways by chance, and near the corners of the round of steps -/
def ok (n : Quick) (dim want steps : Nat) (way : Array Float → Float → Array Float) (near : Float) (tries : Nat) : Bool := Id.run do
  let mut r := mkStdGen 9
  for t in [0:tries] do
    let mut q : Array Float := #[]
    for i in [0:3] do let (x, r') := randNat r 0 1000000; r := r'; let base := if (((t%7)+1) >>> i) % 2 == 1 then 3.141592653589793 else 0
                      q := q.push (if t < 2*tries/3 then base + near*(x.toFloat/500000 - 1) else (x.toFloat/500000 - 1)*3.14159)
    if total (round_ n dim (way q) steps) < want then return false
  return true
def main (args : List String) : IO Unit := do
  let f := fun (i : Nat) => let s := args[i]!; let a := (s.toInt!.natAbs).toFloat / 10000; if s.startsWith "-" then -a else a
  let third := 0.33333333
  match args[0]! with
  | "straight" => survey s!"right angles, tick² = -{f 1}" (gs 0 0 0 (f 1)) 14 straightWay 100 100
  | "lean" => survey s!"x leans to y by {f 2}, tick² = -{f 1}" (gs (f 2) 0 0 (f 1)) 15 straightWay 100 200
  | "alike" => survey s!"all alike, kappa = {f 1}" (gk (f 1 - 1e-7)) 15 alikeWay 100 400
  | "look" => let n := quick (build (gk (f 1))); IO.println s!"all alike, kappa {f 1}, a long wave: {(round_ n 15 (alikeWay #[0.02,0.01,-0.005]) 3000).filter fun x => x.2 > 0}"
  | "cut" =>
    for (nm, a, b, c) in ([("right angles", 0,0,0), ("x leans to y by 0.01", 0.01,0,0), ("x leans to y by 0.05", 0.05,0,0), ("x leans to y by 0.2", 0.2,0,0), ("all three by -1/3", -third,-third,-third)] : List (String × Float × Float × Float)) do
      IO.println s!"{nm}, tick² = -1/4"
      for v in ([#[1,0,0], #[1,1,0], #[1,-1,0], #[1,1,1], #[1,2,3]] : List (Array Float)) do
        let n := quick (build (gs a b c 0.25)); let m := quick (build (gs (-a) b (-c) 0.25)); let d := dimOf a b c
        IO.println s!"   way {v}: cut by x + y {lags n d (upright a b c 0.25 v 0.2) 0.2}   cut by x - y {lags m d (upright (-a) b (-c) 0.25 #[v[0]!, -v[1]!, v[2]!] 0.2) 0.2}"
  | "limit" =>
    let part := args[1]!.toNat!; let mut i := 0
    for (a, b, c) in ([(0,0,0), (0.05,0,0), (0.2,0,0), (-0.05,-0.05,-0.05), (-0.2,-0.2,-0.2), (-third,-third,-third)] : List (Float × Float × Float)) do
      i := i + 1
      if i % 3 == part then
        let mut lo := 0.2; let mut hi := 0.45
        for _ in [0:9] do let m := (lo+hi)/2; if ok (quick (build (gs a b c m))) (dimOf a b c) 4 60 straightWay 0.12 84 then lo := m else hi := m
        IO.println s!"leans {a}, {b}, {c}: longest tick² about -{(lo+hi)/2}"
  | "half" =>
    let mut lo := 0.27; let mut hi := 0.30
    for _ in [0:8] do let m := (lo+hi)/2; if ok (quick (build (gk m))) 15 24 400 alikeWay 3.14159 150 then lo := m else hi := m
    IO.println s!"all alike: greatest kappa about {(lo+hi)/2} (2/7 = {2.0/7})"
  | "sky" =>   -- the mean lag in the square of the speed over ways by chance, the least and the greatest; tick² just under 1/3
    for (nm, a) in ([("right angles", 0), ("four edges alike in space", -third)] : List (String × Float)) do
      let T := 0.3332; let n := quick (build (gs a a a T)); let mut r := mkStdGen 5; let mut s := 0.0; let mut c := 0; let mut least := 9.0; let mut most := -9.0
      for _ in [0:300] do
        let mut v : Array Float := #[]; let mut e : Array Float := #[]
        for _ in [0:3] do let (x, r') := randNat r 1 1000000; let (y, r'') := randNat r' 0 1000000; r := r''; e := e.push (Float.sqrt (-2*Float.log (x.toFloat/1000001)) * Float.cos (6.2831853*y.toFloat/1000000))
        -- e = a way evenly by chance in space; v = its steps along the edges (g^(1/2) put in: v = p e + q (sum e))
        let p := 1/Float.sqrt (1-a); let q := (1/Float.sqrt (1+2*a+1e-9) - p)/3; let t := e[0]!+e[1]!+e[2]!; v := e.map fun x => p*x + q*t
        for l in lags n (dimOf a a a) (upright a a a T v 0.2) 0.2 do s := s + 2*l; c := c + 1; least := min least l; most := max most l
      IO.println s!"{nm}: mean lag in the square of the speed 1/{c.toFloat/s} ({c} shapes); in the speed least {least}, greatest {most}"
  | _ =>
    for kap in [0.26, 0.28, 0.3, 0.3332, 0.34] do
      let n := quick (build (gk kap)); let mut o := s!"kappa {kap}:"
      for v in ([[1,0,0],[1,1,1],[-1,-1,-1],[1,2,3]] : List (List Float)) do o := o ++ s!"\n   way {v}: {lags n 15 (slanted kap v 0.1) 0.1}, by the paper's formula {formula kap v}"
      IO.println o
