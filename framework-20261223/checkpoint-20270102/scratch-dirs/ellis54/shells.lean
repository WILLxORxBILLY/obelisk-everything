/- Shells of equal triangles round a heavy body, at rest. Only the store is given: (tick of a strip) * length * gap, summed over all edges. All angles are taken from the corners of the blocks. For each new shell its distance outward is found from one demand (a small change of the tick on the shell before costs nothing), and its tick from another (a small change of the edge outward costs nothing). Then the third is tested (a small change of the edge of the triangles).
v = triangles at a place. For v = 3, 4, 5 these are real shells: 4, 8, 20 triangles. For v between 5 and 6 it is a mean, as in `EXPAND.md`. -/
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
def main (args : List String) : IO Unit := do
  let step := 1.0 / args.head!.toNat!.toFloat
  let (_, _, c) := angles 1 1.3 0.5; let w := 0.3 / Float.sqrt 3 / 0.5
  IO.println s!"one block: angle at an edge outward, from the corners {c}, by the formula {Float.acos ((2 - 3*w*w) / (4 - 3*w*w))}"
  for v in [3.0, 4.0, 5.0, 5.9, 5.99, 5.999] do
    let co := Float.cos (2 * pi / v); let w0 := Float.sqrt ((4 * co - 2) / (3 * (co - 1)))   -- flat: v angles make a full turn
    let u := w0 * w0
    let slope := fun (l m d : Float) => (m - l) / Float.sqrt 3 / d / w0
    let first := 0.5   -- start where shells widen half as fast as in flat space
    let mut l0 := 1.0; let mut l1 := 1.0 + step; let mut d0 := (l1 - l0) / Float.sqrt 3 / (first * w0); let mut n0 := 1.0; let mut n1 := 1.0
    let mut k := 0; let mut lg0 := 0.0; let mut r0 := 0.0; let mut lgw := 0.0; let mut rw := 0.0; let mut third := 0.0; let mut bb := 0.0; let mut out := ""; let mut marks := [2.0, 10.0, 100.0]
    while l1 < 400 do
      let l2 := l1 * (1 + step)
      -- d1 from the rule for the tick n1; the store is a straight line in n1
      let rule := fun (d1 : Float) => store v l0 l1 l2 d0 d1 n0 1 0 - store v l0 l1 l2 d0 d1 n0 0 0
      let least := (l2 - l1) / Float.sqrt 3
      let mut a := least / w0 * 0.999999; let mut b := least / (w0 * 0.3)
      let ra := rule a
      for _ in [0:55] do let m := (a + b) / 2; if ra * rule m > 0 then a := m else b := m
      let d1 := (a + b) / 2
      -- n2 from the rule for d1
      let h := 1e-4 * d1
      let q := fun (m1 m2 : Float) => (store v l0 l1 l2 d0 (d1 + h) 0 m1 m2 - store v l0 l1 l2 d0 (d1 - h) 0 m1 m2) / (2 * h)
      if k == 0 then n1 := 1
      let n2 := -n1 * q 1 0 / q 0 1
      let s0 := slope l0 l1 d0; let s1 := slope l1 l2 d1
      if k > 0 then
        -- the third rule: a small change of l1
        let e := 1e-4 * (l2 - l1)
        let big := v / 2 * n1 * 2 * pi
        third := max third (((store v l0 (l1 + e) l2 d0 d1 n0 n1 n2 - store v l0 (l1 - e) l2 d0 d1 n0 n1 n2) / (2 * e)) / big).abs
      let (_, _, c1) := angles l1 l2 d1
      let lg := (l1 + l2) / 2 * (2 * pi - v * c1); let r := (n1 + n2) / 2 / s1
      if k == 1 then lg0 := lg; r0 := r
      if k > 1 then lgw := max lgw (lg / lg0 - 1).abs; rw := max rw (r / r0 - 1).abs
      match marks with
      | m :: rest => if l1 > m then marks := rest; out := out ++ s!" {m}: {s1};"
      | [] => pure ()
      -- b: n = 1 - x - c x², x = l gap / (l * slope of the gap at n = 1), b = 1 - c
      let s2 := u / (4 - 3 * u); let g1 := v * 2 * Float.sqrt 3 * u / ((4 - 3 * u) * Float.sqrt (1 - u))
      let _ := s2
      let x := lg / ((l1 + l2) / 2) / g1
      if x > 0.004 then bb := 1 - (1 - s1 - x) / (x * x)
      let _ := s0
      l0 := l1; l1 := l2; d0 := d1; n0 := n1; n1 := n2; k := k + 1
    let bf := 0.5 - 3 * u / (4 - 3 * u) - u / (2 * (1 - u))
    IO.println s!"v = {v}: {k} shells. length * gap changes by at most {lgw}; tick / slope by {rw}; third rule off by {third}. b = {bb} (formula {bf}). Slope at size:{out} (smooth: {Float.sqrt (1 - 0.75 / 2)}, {Float.sqrt (1 - 0.075)}, {Float.sqrt (1 - 0.0075)})"
