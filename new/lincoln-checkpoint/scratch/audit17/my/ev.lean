import One
open One Finite
partial def sh : Item → String | .start 0 => "x" | .start _ => "y" | .made u v => "[" ++ sh u ++ "," ++ sh v ++ "]"
def go (N : Nat) : IO Unit := do
  let mut w := run machine 0
  for _ in [0:N] do w := tick machine w
  IO.println s!"{N} {w.place} {w.list.length} {sh w.hand}"
  IO.FS.writeFile s!"lean{N}.txt" ("\n".intercalate (w.list.map sh) ++ "\n")
#eval go 900
#eval go 4000
