# Turns settle.lean (a1622964) into the next one: perl -0pi fix_settle_lean_1.pl settle.lean
s{  let coarseAt := fun \(l : Array Int\) => cw\.map fun \(q, th, v\) => val L3 18 q th 4 v l\n}{  -- the coarse waves after the taking back are made to carry one too, so that all 224 numbers have one unit
  let raw := fun (l : Array Int) => cw.map fun (q, th, v) => val L3 18 q th 4 v l
  let mut J3 : Array Float := Array.mkArray cw.size 0
  for c in (base.flatMap fun o => fiveCells o 3).flatMap (slab · 4) do
    let K := cell g c (plainWaves.sizeOf4 c); let id := pairs5.map fun (i, j) => key k c[i]! c[j]!
    for a in [0:10] do let (la, pa) := id[a]!; if la[3]! == 4 && la[7]! == 0 then for b in [0:10] do let (lb, pb) := id[b]!; if !(lb[3]! == 4 && lb[7]! == 0) then
      let z := cm (cc pa) pb; let z : C := (K[a*10+b]! * z.1, K[a*10+b]! * z.2); let ua := raw la; let ub := raw lb
      for m in [0:cw.size] do J3 := J3.modify m (· + 2 * (cm (cc ua[m]!) (cm z ub[m]!)).2)
  let unit := J3.map fun x => 1 / Float.sqrt x.abs
  let coarseAt := fun (l : Array Int) => ((raw l).zip unit).map fun (z, u) => ((u*z.1, u*z.2) : C)
};
s{let cb := fun \(n m : Nat\) => am n \(nm \+ m\)}{let cb := fun (n m : Nat) => let z := am n (nm + m); ((unit[m]! * z.1, unit[m]! * z.2) : C)};
