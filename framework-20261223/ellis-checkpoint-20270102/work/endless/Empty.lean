/-! # How much an endless net can curve when it is empty: counts on closed pieces, computed and not proved. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
To run: lean -c c.c Empty.lean; leanc -O2 c.c -o c; ./c
The unrolled nets of `Unrolled.lean`, with X, Y, Z taken round after L steps. A set of lines is one number, one bit for each line. -/
def flat : Array (Nat × Nat × Nat × Nat × Nat) := #[(0,1,0,0,0),(0,1,1,0,0),(0,1,0,1,0)]
def space : Array (Nat × Nat × Nat × Nat × Nat) := #[(0,1,0,0,0),(0,2,0,0,0),(0,3,0,0,0),(1,2,1,0,0),(2,3,0,1,0),(3,1,0,0,1)]
abbrev Pl := Nat × Nat × Nat × Nat
def steps (N : Array (Nat × Nat × Nat × Nat × Nat)) (L Lz : Nat) (p : Pl) : List (Nat × Pl) := (List.range N.size).flatMap fun i =>
  let (a, b, x, y, z) := N[i]!; let (k, X, Y, Z) := p; let id := fun (X Y Z : Nat) => i + N.size * (X + L * (Y + L * Z))
  (if k == a then [(id X Y Z, (b, (X + x) % L, (Y + y) % L, (Z + z) % Lz))] else []) ++
  (if k == b then let (U, W, T) := ((X + L - x) % L, (Y + L - y) % L, (Z + Lz - z) % Lz); [(id U W T, (a, U, W, T))] else [])
partial def go (N : Array (Nat × Nat × Nat × Nat × Nat)) (L Lz : Nat) (start : Pl) : Nat → Pl → Nat → Nat → Nat → List Nat
  | 0, p, first, last, s => if p == start && first < last then [s] else []
  | k+1, p, first, last, s => (steps N L Lz p).flatMap fun (e, r) => if e == last then [] else go N L Lz start k r (if first == 1000000 then e else first) e (s ^^^ (2 ^ e))
def rank (vs : List Nat) : Nat := Id.run do
  let mut b : Array Nat := Array.mkArray 40000 0; let mut r := 0
  for v0 in vs do
    let mut v := v0
    while v != 0 do
      let h := v.log2
      if b[h]! == 0 then b := b.set! h v; r := r + 1; v := 0 else v := v ^^^ b[h]!
  return r
def run (args : List (String × Array (Nat × Nat × Nat × Nat × Nat) × Nat × Nat × Nat × Nat)) : IO Unit := do
  for (name, N, kinds, k, L, Lz) in args do
    let ps := (List.range kinds).flatMap fun a => (List.range L).flatMap fun x => (List.range L).flatMap fun y => (List.range Lz).map fun z => ((a, x, y, z) : Pl)
    let ls := ps.map fun p => go N L Lz p k p 1000000 1000000 0
    let gains := ls.map fun l => l.foldl (· ^^^ ·) 0
    let r := rank (ls.flatten.eraseDups); let g := rank gains
    IO.println s!"{name} L={L}: places {ps.length}, loops per place {(ls.head!).length}, independent loops {r}, independent gains {g}, left free when empty {r - g}"
def main (a : List String) : IO Unit := do
  let sizes := (a.drop 1).map fun s => s.toNat!
  if a.head? == some "flat" then run (sizes.map fun L => ("flat", flat, 2, 6, L, 1)) else run (sizes.map fun L => ("space", space, 4, 10, L, L))
