import One
def go : Nat → One.World One.Ctl → One.World One.Ctl | 0, w => w | n+1, w => go n (One.tick One.machine w)
def sz : Finite.Item → String | .start 0 => "x" | .start _ => "y" | .made a b => "[" ++ sz a ++ "," ++ sz b ++ "]"
def main : IO Unit := do
  let w := go 900 ⟨.b0, Finite.X, [Finite.X, Finite.Y], 0⟩
  IO.println (String.intercalate " " ((w.list.map sz).filter (fun s => s.length < 60)))
#eval main
