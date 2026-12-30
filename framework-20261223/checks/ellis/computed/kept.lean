/- What is kept when things turn each other by chance? A row of 8 start items, 8 lines. At each act one thing turns another, if they are other. Candidates for what all things weigh together: the count of lines, the count of start items in their meanings, the count of acts in their derivations. -/
def other (n x y : Nat) : Bool := Id.run do
  let mut r := false
  for i in [0:n] do if x.testBit i then
    if y.testBit (i + 1) then r := !r
    if i > 0 && y.testBit (i - 1) then r := !r
  return r
def size (n x : Nat) : Nat := (List.range n).foldl (fun s i => if x.testBit i then s + 1 else s) 0
def main (args : List String) : IO Unit := do
  let n := 8; let runs := args.head!.toNat!
  IO.setRandSeed 7
  let mut m := (Array.range n).map fun i => 1 <<< i
  let mut acts := Array.mkArray n 0
  let mut lo := 1000; let mut hi := 0; let mut done := 0
  for _ in [0:runs] do
    let i ← IO.rand 0 (n - 1); let j ← IO.rand 0 (n - 1)
    if i != j && other n m[i]! m[j]! then
      m := m.set! j (m[j]! ^^^ m[i]!); acts := acts.set! j (acts[j]! + 1); done := done + 1
      let t := m.foldl (fun s x => s + size n x) 0
      lo := min lo t; hi := max hi t
  IO.println s!"{done} turns. Lines: {m.size}, all along. Start items in the meanings, together: 8 at first, then between {lo} and {hi}. Acts in the lines, together: {acts.foldl (· + ·) 0}, and growing. Things that read as nothing: {(m.filter (· == 0)).size}"
