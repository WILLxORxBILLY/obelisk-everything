/- Is area × gap the same law on a coarse net as on a fine one? Shells round one heavy body, at rest, as in shells.lean. The body is given by one number, the demand at the innermost shell (size 1). Go out to size 8 with m shells for each doubling. How far is it from shell 1 to shell 8, and how much longer is a tick there? The same for flat space (no body).
   Then: settle a shell between two others, and compare the store with that of the one block without it. (The tick on the settled shell drops out: its demand is met. What is left hangs on where the shell is, and settled is where that is greatest.) -/
def pi : Float := 3.141592653589793
structure V3 where (x : Float) (y : Float) (z : Float)
def sub (a b : V3) : V3 := ⟨a.x - b.x, a.y - b.y, a.z - b.z⟩
def dot (a b : V3) : Float := a.x * b.x + a.y * b.y + a.z * b.z
def cross (a b : V3) : V3 := ⟨a.y * b.z - a.z * b.y, a.z * b.x - a.x * b.z, a.x * b.y - a.y * b.x⟩
def unit (a : V3) : V3 := let n := Float.sqrt (dot a a); ⟨a.x / n, a.y / n, a.z / n⟩
/-- corner k of a triangle with edge l, at the height h -/
def corner (l h : Float) (k : Nat) : V3 := let a := 2 * pi * Float.ofNat k / 3; ⟨l / Float.sqrt 3 * Float.cos a, l / Float.sqrt 3 * Float.sin a, h⟩
/-- the angles of a block with edges l below, m above, d outward: at a lower edge, at an upper edge, at an edge outward -/
def angles (l m d : Float) : Float × Float × Float :=
  let r := (m - l) / Float.sqrt 3; let h := Float.sqrt (d * d - r * r)
  let wall := fun (i j : Nat) => unit (cross (sub (corner l 0 j) (corner l 0 i)) (sub (corner m h i) (corner l 0 i)))  -- outward
  let a := wall 0 1; let b := wall 1 2
  let up : V3 := ⟨0, 0, 1⟩; let down : V3 := ⟨0, 0, -1⟩
  (Float.acos (-(dot a down)), Float.acos (-(dot a up)), Float.acos (-(dot a b)))
/-- the store, for each place of a shell, of two blocks in a row: shells l0 l1 l2, distances d0 d1, ticks n0 n1 n2. The parts of the edges on l0 and l2 are those that these blocks give. -/
def store (v l0 l1 l2 d0 d1 n0 n1 n2 : Float) : Float :=
  let (a0, b0, c0) := angles l0 l1 d0; let (a1, b1, c1) := angles l1 l2 d1
  v / 2 * (n0 * l0 * (pi - 2 * a0) + n1 * l1 * (2 * pi - 2 * b0 - 2 * a1) + n2 * l2 * (pi - 2 * b1)) + (n0 + n1) / 2 * d0 * (2 * pi - v * c0) + (n1 + n2) / 2 * d1 * (2 * pi - v * c1)
/-- solve f = 0 between a and b -/
def solve (f : Float → Float) (a b : Float) : Float := Id.run do
  let mut a := a; let mut b := b; let fa := f a
  for _ in [0:70] do let m := (a + b) / 2; if fa * f m > 0 then a := m else b := m
  return (a + b) / 2
/-- one block alone: the part of n0 and of n1 in its store -/
def part (v l m d : Float) : Float × Float := let (a, b, c) := angles l m d; let o := d / 2 * (2 * pi - v * c); (v / 2 * l * (pi - 2 * a) + o, v / 2 * m * (pi - 2 * b) + o)
def go (v slope0 : Float) (m : Nat) : Float × Float := Id.run do
  let co := Float.cos (2 * pi / v); let w0 := Float.sqrt ((4 * co - 2) / (3 * (co - 1)))
  let q := Float.exp (Float.log 2 / m.toFloat)
  -- the demand at the first shell, from a very thin block with the slope given
  let thin := 1e-5; let K := (part v 1 (1 + thin) (thin / Float.sqrt 3 / (slope0 * w0))).1
  let mut l := 1.0; let mut n := 1.0; let mut far := 0.0; let mut inside := K
  for _ in [0:3*m] do
    let l' := l * q; let least := (l' - l) / Float.sqrt 3; let from_ := inside; let l1 := l
    let d := solve (fun d => (part v l1 l' d).1 - from_) (least / w0 * 0.9999) (least / (w0 * 0.05))
    let h := 1e-5 * d; let (a, b) := part v l l' (d + h); let (a', b') := part v l l' (d - h)
    n := -n * (a - a') / (b - b'); far := far + d; inside := -(part v l l' d).2; l := l'
  return (far, n)
def main : IO Unit := do
  for (v, s) in [(5.0, 0.5), (5.0, 1.0), (5.99, 0.5)] do
    let co := Float.cos (2 * pi / v); let w0 := Float.sqrt ((4 * co - 2) / (3 * (co - 1)))
    let (D, N) := go v s 512
    IO.println s!"v = {v}, slope at the first shell {s} of flat; flat distance {7 / Float.sqrt 3 / w0}; 512 shells a doubling: distance {D}, tick {N}"
    for m in [1, 2, 4, 8, 16, 32] do let (d, n) := go v s m; IO.println s!"  {m} shells a doubling: distance {d}, off by {d - D}; tick {n}, off by {n - N}"
  -- one block from 1 to 2 against the same with a settled shell between: n0 = 1, n2 = t
  let v := 5.0; let co := Float.cos (2 * pi / v); let w0 := Float.sqrt ((4 * co - 2) / (3 * (co - 1)))
  for s in [1.0, 0.8, 0.6] do
    let D := 1 / Float.sqrt 3 / w0 / s; let t := 1.2
    let one := (part v 1 2 D).1 + t * (part v 1 2 D).2
    -- settled: S = n0 A + n1 C + n2 E with C = 0; along C = 0 (x = share of the way, l = size) the rest is as small or large as it can be
    let sizeAt := fun (x : Float) => solve (fun l => (part v 1 l (x*D)).2 + (part v l 2 ((1-x)*D)).1) (1 + 1e-6 + 0.0) (min 1.999999 (1 + x*D*Float.sqrt 3*0.999999))
    let rest := fun (x : Float) => let l := sizeAt x; (part v 1 l (x*D)).1 + t * (part v l 2 ((1-x)*D)).2
    let tries := (List.range 981).filterMap fun k => let x := 0.01 + 0.001 * k.toFloat; let r := rest x; if r.isNaN then none else some (x, r)
    let (lo, hi) := tries.foldl (fun (a, b) (_, r) => (min a r, max b r)) (1e9, -1e9)
    let best := tries.foldl (fun (a : Float × Float) b => if b.2 > a.2 then b else a) (0, -1e9)
    IO.println s!"slope {s} of flat: store of one block {one}; with a shell between, wherever it is: from {lo} to {hi}; settled at share {best.1} of the way: {best.2}"
  -- the number b of SHELLS.md for whole shells of P places (12, and then every link halved)
  for P in [12.0, 42.0, 162.0, 642.0, 2562.0, 10242.0] do
    let co := Float.cos (2 * pi / (6 - 12 / P)); let u := (4 * co - 2) / (3 * (co - 1))
    IO.println s!"{P} places on a shell: b is below 1/2 by {3 * u / (4 - 3 * u) + u / (2 * (1 - u))}"
