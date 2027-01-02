/- The cube of 2 × 2 × 2 with whole numbers. x turned by y is x - (x . y) y, with x . x = 2, and x . y = 1 or -1 for linked places. Two ways to put the signs on the twelve links: all alike (-1), and such that each of the six faces has an odd number of links with +1. How many things come out? -/
def bit (x k : Nat) : Nat := (x >>> k) % 2
/-- link along direction k from place i: sign -1, turned over by the bits of i below k -/
def sgn (odd : Bool) (i j : Nat) : Int := Id.run do
  if i == j then return 2
  for k in [0:3] do if i ^^^ j == 1 <<< k then
    let c := (List.range k).foldl (fun s m => s + bit i m) 0
    return if odd && c % 2 == 1 then 1 else -1
  return 0
def mat (odd : Bool) : List (List Int) := (List.range 8).map fun i => (List.range 8).map fun j => sgn odd i j
/-- links only, as a table -/
def A : List (List Int) := (List.range 8).map fun i => (List.range 8).map fun j => if i == j then 0 else sgn true i j
def times (a b : List (List Int)) : List (List Int) := (List.range 8).map fun i => (List.range 8).map fun j => (List.range 8).foldl (fun s k => s + (a.getD i []).getD k 0 * (b.getD k []).getD j 0) 0
/-- with odd faces, going two links gives 3 at home and 0 elsewhere. So the links by themselves count for the root of 3, which is less than 2 -/
theorem two_links : times A A = (List.range 8).map fun i => (List.range 8).map fun j => if i == j then 3 else 0 := by decide
def main : IO Unit := do
  for odd in [false, true] do
    let g := (mat odd).toArray.map (·.toArray)
    let mut l : Array (Array Int) := (Array.range 8).map fun i => (Array.range 8).map fun j => if i == j then 1 else 0
    let mut k := 0
    while k < l.size && l.size < 1500 do
      let x := l[k]!; let gx := (Array.range 8).map fun i => (List.range 8).foldl (fun s j => s + g[i]![j]! * x[j]!) 0
      for m in [0:k+1] do
        let y := l[m]!; let d := (List.range 8).foldl (fun s i => s + y[i]! * gx[i]!) 0
        if d != 0 then for z in [(Array.range 8).map fun i => x[i]! - d * y[i]!, (Array.range 8).map fun i => y[i]! - d * x[i]!] do if !l.contains z then l := l.push z
      k := k + 1
    let two := l.foldl (fun (s : Array (Array Int)) x => let r := x.map (fun c => c.natAbs % 2 |> Int.ofNat); if s.contains r then s else s.push r) #[]
    IO.println s!"faces odd {odd}: {l.size} things{if l.size ≥ 1500 then " and more" else ", all"}; by twos {two.size}"
#print axioms two_links
