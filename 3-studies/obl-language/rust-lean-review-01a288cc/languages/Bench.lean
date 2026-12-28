def signed (n : Nat) (seed : UInt64) : UInt64 := Id.run do
  let mut s := seed
  let mut x : UInt64 := 0
  let mut z : UInt64 := 0
  let mut p : UInt64 := 0
  for _ in [:n] do
    s := s * 6364136223846793005 + 1442695040888963407
    let a := s
    let b := (s >>> 23) ^^^ (s <<< 41)
    let mut t := z &&& a
    t := t ^^^ (t >>> 32)
    t := t ^^^ (t >>> 16)
    t := t ^^^ (t >>> 8)
    t := t ^^^ (t >>> 4)
    p := (p + (s >>> 62) + (((0x6996 : UInt64) >>> (t &&& 15)) &&& 1) * 2) &&& 3
    x := x ^^^ a
    z := z ^^^ b
  return x ^^^ z ^^^ p

def loopWord : Nat → UInt64 → UInt64 → UInt64 → UInt64 → UInt64
  | 0, _, x, z, p => x ^^^ z ^^^ p
  | n+1, s, x, z, p => Id.run do
    let s := s * 6364136223846793005 + 1442695040888963407
    let a := s
    let b := (s >>> 23) ^^^ (s <<< 41)
    let mut t := z &&& a
    t := t ^^^ (t >>> 32)
    t := t ^^^ (t >>> 16)
    t := t ^^^ (t >>> 8)
    t := t ^^^ (t >>> 4)
    let p := (p + (s >>> 62) + (((0x6996 : UInt64) >>> (t &&& 15)) &&& 1) * 2) &&& 3
    let x := x ^^^ a
    let z := z ^^^ b
    return loopWord n s x z p

-- A unary chain with one final accepting state. Replay one shortest separator per pair.
def separate (n : Nat) : Nat := Id.run do
  let tr := (Array.range n).map fun i => min (i+1) (n-1)
  let out := (Array.range n).map fun i => i == n-1
  let mut acc := 0
  for i in [:n] do
    for j in [i+1:n] do
      let mut x := i
      let mut y := j
      for _ in [:n-1-j] do
        x := tr[x]!
        y := tr[y]!
      if out[x]! != out[y]! then acc := acc + x + y
  return acc

def main (args : List String) : IO Unit := do
  let n := args[1]!.toNat!
  let t ← IO.monoNanosNow
  let r := if args[0]! == "sign" then signed n 17 else if args[0]! == "tail" then loopWord n 17 0 0 0 else (separate n).toUInt64
  let u ← IO.monoNanosNow
  IO.println s!"{r} {u-t}"
