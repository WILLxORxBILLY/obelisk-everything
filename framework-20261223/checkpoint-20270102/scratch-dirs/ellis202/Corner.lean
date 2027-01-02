/- Checks on step 202: lines in a row from a part to its whole, I links to the left, J to the right. Core Lean, no Mathlib. -/
/-- pieces are stretches [a, b]; two are other if they touch end to end, or cut each other just so (parity of shared ends) -/
def B (p q : Nat × Nat) : Bool :=     -- compare in a row: neighbours are other, summed over both stretches, mod 2
  ((List.range 9).foldl (fun s i => (List.range 9).foldl (fun s j => if p.1 ≤ i && i ≤ p.2 && q.1 ≤ j && j ≤ q.2 && (i + 1 == j || j + 1 == i) then s + 1 else s) s) 0) % 2 == 1
/-- all: middle [m, n] in 0..8, then a piece, then a piece. Same side: other. Changed side: silent. -/
def allPairs : Bool := (List.range 9).all fun m => (List.range 9).all fun n => (List.range 9).all fun x => (List.range 9).all fun y =>
  -- right then right: [n+1, x], [x+1, y]; left then right: [x, m-1], [n+1, y]
  (!(m ≤ n && n < x && x < y) || B (n+1, x) (x+1, y)) && (!(m ≤ n && x < m && n < y) || !B (x, m-1) (n+1, y))
set_option maxRecDepth 100000 in
example : allPairs = true := by native_decide
def chooseF (n k : Nat) : Float := (List.range k).foldl (fun c i => c * Float.ofNat (n - i) / Float.ofNat (i + 1)) 1
/-- single links only: number of lines with r left runs and s right runs; corners = r + s - 1 -/
def corners (I J : Nat) (w : Float) : Float := Id.run do
  let mut z := 0.0; let mut t := 0.0
  let mut cr := 1.0 -- C(I-1,r-1) w^(r) scaled
  for r in [1:min I 400 + 1] do
    let a := chooseF (I-1) (r-1)
    let _ := cr
    for s in [r-1, r, r+1] do
      if s ≥ 1 && s ≤ J then
        let m := if s == r then 2.0 else 1.0
        let c := Float.ofNat (r + s - 1)
        let x := m * a * chooseF (J-1) (s-1) * Float.pow w c
        z := z + x; t := t + c * x
    cr := cr
  return t / z
/-- longest line among n points strewn evenly on I × J, each step going up in both -/
def longest (n : Nat) (seed : UInt64) : Nat := Id.run do
  let mut s := seed; let mut pts : Array (UInt64 × UInt64) := #[]
  let next := fun (s : UInt64) => let s := s ^^^ (s <<< 13); let s := s ^^^ (s >>> 7); s ^^^ (s <<< 17)
  for _ in [0:n] do s := next s; let x := s; s := next s; pts := pts.push (x, s)
  let q := pts.qsort (fun a b => a.1 < b.1)
  let mut tails : Array UInt64 := #[]
  for p in q do
    let mut lo := 0; let mut hi := tails.size
    while lo < hi do let m := (lo + hi) / 2; if tails[m]! < p.2 then lo := m + 1 else hi := m
    if lo == tails.size then tails := tails.push p.2 else tails := tails.set! lo p.2
  return tails.size
def main : IO Unit := do
  for (I, J) in [(100,100),(160,40),(180,20),(192,8)] do
    let T := 2 * Float.sqrt (Float.ofNat (I * J))
    IO.println s!"I {I} J {J}: own time {T}; corners, all lines alike: {corners I J 1} (2IJ/(I+J) = {Float.ofNat (2*I*J) / Float.ofNat (I+J)}); weight 1/10 for each corner: {corners I J 0.1}, beside own time {corners I J 0.1 / T}; weight 1/30: {corners I J (1/30) / T}"
  for (I, J) in [(2000,2000),(3200,800),(3920,80)] do
    let n := I * J / 100   -- one part in 100 is there
    let mean := ([11,22,33,44,55,66,77,88].foldl (fun t s => t + (longest n s).toFloat) 0) / 8
    IO.println s!"I {I} J {J}: {n} things strewn; longest line {mean}; beside own time {mean / (2 * Float.sqrt (Float.ofNat (I*J)))} (law for many: 0.1)"
