/- How many beats until all is there that can be made? All that is ready fires at each beat. Items as bits over the start. -/
def par (n : Nat) : Bool := Id.run do
  let mut x := n; for s in [32, 16, 8, 4, 2, 1] do x := x ^^^ (x >>> s)
  return x % 2 == 1
def main : IO Unit := do
  for (name, sizes) in [("all next to all", [6, 9, 12]), ("row", [4, 8, 12]), ("row with one branch", [6, 8, 10, 12, 13])] do for n in sizes do
    let link := fun i j : Nat => if name == "all next to all" then i != j else if name == "row" then i + 1 == j || j + 1 == i else if i == n-1 || j == n-1 then i + j == n + 1 else i + 1 == j || j + 1 == i
    let m := 1 <<< n
    let row := (Array.range n).map fun i => (List.range n).foldl (fun a j => if link i j then a ||| (1 <<< j) else a) 0
    let img := (Array.range m).map fun x => (List.range n).foldl (fun a i => if (x >>> i) % 2 == 1 then a ^^^ row[i]! else a) 0
    let mut has := (Array.range m).map fun x => (List.range n).any fun i => x == 1 <<< i
    let mut list := (Array.range n).map fun i => 1 <<< i; let mut line := s!"{n}"; let mut on := true
    while on do
      let mut new : Array Nat := #[]
      for i in [0:list.size] do
        let x := list[i]!; let ix := img[x]!
        for j in [0:i] do
          let y := list[j]!
          if !has[x ^^^ y]! then if par (ix &&& y) then has := has.set! (x ^^^ y) true; new := new.push (x ^^^ y)
      if new.size == 0 then on := false else list := list ++ new; line := line ++ s!", {list.size}"
    IO.println s!"{name}, {n} items: there after beat 0, 1, 2 ...: {line}"
