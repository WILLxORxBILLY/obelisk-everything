/- Does the order of the acts matter? A box of the net of three directions, F = 0 at the start and on the edge. One unit of matter in the middle. The act at p: F p := 2 * (sum of the neighbours + matter) / 6 - F p.
"wait": of all places that may act (each neighbour is ahead in own time), one is picked by chance, again and again. After it, each place is compared with the wave at its own time, bit for bit.
"chance": of all places one is picked by chance, again and again, and nobody waits. The mean over many runs, and the store, are printed. "some": as "chance", but a place acts again only if at least one neighbour has acted since its own last act. -/
@[inline] def rnd (s : UInt64) : UInt64 := let a := s ^^^ (s <<< 13); let b := a ^^^ (a >>> 7); b ^^^ (b <<< 17)
def main (args : List String) : IO Unit := do
  let v := args.toArray.map String.toNat!
  let kind := v[0]!; let h := v[1]!; let ticks := v[2]!; let runs := v[3]!
  let s := 2 * h + 1; let n := s * s * s; let mid := h * (s * s + s + 1)
  let co := fun (i : Nat) => (i % s, (i / s) % s, i / (s * s))
  let inside := (Array.range n).filter fun i => let (x, y, z) := co i; x > 0 && y > 0 && z > 0 && x + 1 < s && y + 1 < s && z + 1 < s
  let isIn := Id.run do let mut a := Array.mkArray n false; for i in inside do a := a.set! i true
                        return a
  let goal2 := fun (F : FloatArray) (i : Nat) => (F.get! (i - 1) + F.get! (i + 1) + F.get! (i - s) + F.get! (i + s) + F.get! (i - s * s) + F.get! (i + s * s) + (if i == mid then 1.0 else 0.0)) / 3.0
  let zero : FloatArray := ⟨Array.mkArray n 0.0⟩
  let mut seed : UInt64 := (88172645463325252 : UInt64) + UInt64.ofNat v[4]!
  if kind == 0 then
    -- the wave: W t for t = 0 .. ticks
    let mut W : Array FloatArray := #[zero, zero]
    for t in [2:ticks+1] do
      let B := W[t-1]!; let mut A := zero
      for i in inside do A := A.set! i (goal2 B i - (W[t-2]!).get! i)
      W := W.push A
    for _ in [0:runs] do
      -- own time: 0 on one colour, 1 on the other; places on the edge never act and count as always ahead
      let mut T : Array Nat := (Array.range n).map fun i => let (x, y, z) := co i; (x + y + z) % 2
      let mut F := zero
      let may := fun (T : Array Nat) (i : Nat) => isIn[i]! && T[i]! + 2 <= ticks && [i - 1, i + 1, i - s, i + s, i - s * s, i + s * s].all fun q => !isIn[q]! || T[q]! > T[i]!
      let mut L := inside.filter (may T); let mut acts := 0; let mut spread := 0
      while L.size > 0 do
        seed := rnd seed; let k := (seed >>> 11).toNat % L.size; let p := L[k]!
        L := (L.set! k L[L.size - 1]!).pop
        F := F.set! p (goal2 F p - F.get! p); T := T.set! p (T[p]! + 2); acts := acts + 1
        for q in [p, p - 1, p + 1, p - s, p + s, p - s * s, p + s * s] do if may T q then L := L.push q
        if acts == inside.size * ticks / 4 then
          let lo := inside.foldl (fun a i => min a T[i]!) ticks; let hi := inside.foldl (fun a i => max a T[i]!) 0; spread := hi - lo
          let off := inside.foldl (fun a i => if (F.get! i).toBits == ((W[T[i]!]!).get! i).toBits then a else a + 1) 0
          IO.println s!"  halfway: own times from {lo} to {hi}, places that differ from the wave at their own time: {off} of {inside.size}"
      let off := inside.foldl (fun a i => if (F.get! i).toBits == ((W[T[i]!]!).get! i).toBits then a else a + 1) 0
      IO.println s!"wait: {acts} acts, places that differ from the wave: {off} of {inside.size}"
  else
    let marks := [2, 3, 4, 6]; let steps := ticks / 8
    let mut sum : Array Float := Array.mkArray (4 * (steps + 1)) 0.0
    let store := fun (F : FloatArray) => Id.run do
      let mut e : Float := 0
      for i in [0:n] do
        let (x, y, z) := co i
        if x + 1 < s then e := e + (F.get! i - F.get! (i + 1)) ^ 2
        if y + 1 < s then e := e + (F.get! i - F.get! (i + s)) ^ 2
        if z + 1 < s then e := e + (F.get! i - F.get! (i + s * s)) ^ 2
      return e - 2.0 * F.get! mid
    for r in [0:runs] do
      let mut F := zero; let mut S := Array.mkArray n 0; let mut now := 1
      for u in [1:steps+1] do
        let goalActs := now + inside.size * 4   -- 4 acts for each place = 8 ticks
        while now < goalActs do
          seed := rnd seed; let p := inside[(seed >>> 11).toNat % inside.size]!
          if kind == 1 || S[p]! == 0 || [p - 1, p + 1, p - s, p + s, p - s * s, p + s * s].any (fun q => S[q]! > S[p]!) then
            F := F.set! p (goal2 F p - F.get! p); S := S.set! p now; now := now + 1
        let mut j := 0
        for d in marks do
          let f := (F.get! (mid + d) + F.get! (mid - d) + F.get! (mid + d * s) + F.get! (mid - d * s) + F.get! (mid + d * s * s) + F.get! (mid - d * s * s)) / 6.0
          let k := 4 * u + j; sum := sum.set! k (sum[k]! + f); j := j + 1
      if r == 0 then IO.println s!"chance: the store at the end of the first run: {store F}"
    IO.println s!"{if kind == 1 then "chance" else "some"}: mean of {runs} runs, half side {h}, F at d = 2, 3, 4, 6 in parts of 1 / (4 pi d)"
    for u in [1:steps+1] do if u <= 4 || u % 4 == 0 then
      let f := fun (j : Nat) (d : Float) => sum[4 * u + j]! / Float.ofNat runs * 4.0 * 3.141592653589793 * d
      IO.println s!"  tick {8 * u}: {f 0 2} {f 1 3} {f 2 4} {f 3 6}"
