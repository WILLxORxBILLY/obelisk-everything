/- From the cube of 2 × 2 × 2 to a row with one branch, one act at a time. A state is the table of eight things. An act puts p i + p j in place of p i, if the two are next to each other. The search takes tables with few acts and few links first. It prints one way, not the shortest. -/
def e (i j : Nat) : Nat := let a := min i j; let b := max i j; b * (b - 1) / 2 + a
def on (g : UInt32) (i j : Nat) : Bool := i != j && (g >>> (e i j).toUInt32) &&& 1 == 1
def act (g : UInt32) (i j : Nat) : UInt32 := (List.range 8).foldl (fun h k => if k != i && k != j && on g j k then h ^^^ ((1 : UInt32) <<< (e i k).toUInt32) else h) g
def nb (g : UInt32) (i : Nat) : List Nat := (List.range 8).filter (on g i)
partial def arm (g : UInt32) (last now : Nat) (n : Nat) : Nat := match (nb g now).filter (· != last) with | [x] => if n > 8 then n else arm g now x (n + 1) | _ => n
/-- a row with one branch, arms of 1, 2 and 4 -/
def goal (g : UInt32) : Bool := Id.run do
  let mut c := 0; for x in [0:28] do if (g >>> x.toUInt32) &&& 1 == 1 then c := c + 1
  if c != 7 then return false
  let d := (List.range 8).map fun i => (nb g i).length
  if d.filter (· == 3) != [3] || d.any (· > 3) then return false
  let b := d.findIdx (· == 3); let l := (nb g b).map fun x => arm g b x 1
  return l.contains 1 && l.contains 2 && l.contains 4
def links (g : UInt32) : Nat := (List.range 28).foldl (fun c x => if (g >>> x.toUInt32) &&& 1 == 1 then c + 1 else c) 0
def main : IO Unit := do
  let mut g : UInt32 := 0
  for i in [0:8] do for j in [0:i] do if [1, 2, 4].contains (i ^^^ j) then g := g ||| ((1 : UInt32) <<< (e i j).toUInt32)
  let mut seen : ByteArray := ⟨Array.mkArray (1 <<< 25) 0⟩
  let mut st : Array UInt32 := #[g]; let mut par : Array Nat := #[0]; let mut mv : Array (Nat × Nat) := #[(0, 0)]; let mut dep : Array Nat := #[0]
  -- tables wait in rows by (acts so far) + 3 × links, and the lowest goes first
  let mut wait : Array (Array Nat) := Array.mkArray 200 #[]; wait := wait.set! (3 * links g) #[0]
  let mut found := 0; let mut low := 0
  while low < 200 && found == 0 && st.size < 3000000 do
    if wait[low]!.size == 0 then low := low + 1 else
      let k := wait[low]!.back!; wait := wait.modify low (·.pop); let h := st[k]!; let d := dep[k]! + 1
      for i in [0:8] do for j in [0:8] do
        if found == 0 && on h i j then
          let n := act h i j; let w := (n >>> 3).toNat; let b := (1 : UInt8) <<< (n &&& 7).toUInt8
          if seen.get! w &&& b == 0 then
            seen := seen.set! w (seen.get! w ||| b); st := st.push n; par := par.push k; mv := mv.push (i, j); dep := dep.push d
            let p := min 199 (d + 3 * links n); wait := wait.modify p (·.push (st.size - 1)); low := min low p
            if goal n then found := st.size - 1
  let mut way : List (Nat × Nat) := []; let mut x := found
  while x != 0 do way := mv[x]! :: way; x := par[x]!
  IO.println s!"tables seen {st.size}; acts {way.length}: {way}"
  let mut s : Array Nat := (Array.range 8).map fun i => 1 <<< i
  for (i, j) in way do s := s.set! i (s[i]! ^^^ s[j]!)
  IO.println s!"sums {s}; next to: {(List.range 8).map fun i => (i, nb st[found]! i)}"
