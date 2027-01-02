s{  match what with\n  \| 0 => d0 \(\)}{  let d9 := fun (_ : Unit) => let ec := edges c; dedup (d0 () ++ (olds f.1).flatMap fun x => let ex := edges x.toList; if ec.any ex.contains then ex else [])
  -- three figures: what a new length in an old link, in an old face, in an old cell goes by
  if what ≥ 100 then (let t := if c.length == 2 then what/100 else if c.length == 3 then what/10%10 else what%10; if t == 0 then d0 () else if t == 1 then d1 () else if t == 2 then d2 () else d9 ()) else
  match what with\n  | 0 => d0 ()};
s{IO\.FS\.writeFile args\[2\]! s}{IO.FS.writeFile args[2]! s
    -- all such rules: this one, and one for each number left open. A line for each number of the rule: the pair, its value here, and its change with each open number
    if args.length > 3 then
      let isP := piv.foldl (fun (m : Array Nat) (r, c) => m.set! c (r+1)) (Array.mkArray C 0); let free := ((List.range C).filter fun c => isP[c]! == 0)
      let mut o := ""
      for c in [0:C] do let k := names[c]!; if k.head! != (9999,0,0) then
        let vs := if isP[c]! == 0 then (0 : Rat) :: free.map fun g => if g == c then 1 else 0 else let r := R[isP[c]!-1]!; back r[C]! :: free.map fun g => back ((pm - r[g]!) % pm)
        o := o ++ String.join (k.map fun p => s!"{p.1} {p.2.1} {p.2.2} ") ++ String.join (vs.map fun x => s!"{x.num}/{x.den} ") ++ "\\n"
      IO.FS.writeFile args[3]! o};
