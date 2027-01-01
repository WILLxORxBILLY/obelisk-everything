/- What does a told length say to the places beside it? Across a link there are two directions, so take a net in two directions, told at every coarse place. After J cuts the cheapest news that shifts the told value at 0 by 1 (the other told values free) shifts the value at a place x by  sum cos(k x) / cost(k)  /  sum 1 / cost(k).
   Use: reply.bin N J SIDE : cost = beat^(N+1), SIDE coarse places on a side -/
def s2 (x : Float) : Float := Float.sin (x/2) * Float.sin (x/2)
def main (args : List String) : IO Unit := do
  let pi := 3.14159265358979323846; let n := args[0]!.toNat!.toFloat; let J := args[1]!.toNat!; let R := args[2]!.toNat!; let L := R * 3^J; let e := -(n+1)/2
  let t := (Array.range L).map fun i => s2 (2*pi*i.toFloat/L.toFloat); let mut line : Array Float := Array.mkArray L 0.0
  -- first the sum over the second direction; then the wave along the first
  for i in [0:L] do
    let mut s := 0.0; for j in [0:L] do if i + j > 0 then s := s + Float.pow (4 * (t[i]! + t[j]!)) e
    line := line.set! i s
  let at_ := fun (x : Nat) => (List.range L).foldl (fun a i => a + line[i]! * Float.cos (2*pi*i.toFloat*x.toFloat/L.toFloat)) 0.0
  let z := at_ 0; let far := at_ (L/2)
  let mut out := s!"{args[0]!} {J}"
  for d in [1, 2, 3, 6] do out := out ++ s!" {(at_ (d * 3^J / 3) - far) / (z - far)}"   -- at a third, two thirds, one, two coarse links; beside the far side, which is set to 0
  IO.println out
