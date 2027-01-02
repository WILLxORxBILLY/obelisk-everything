s{  let lawEq := eq\.size\n}{  let lawEq := eq.size
  -- where nothing was bent, nothing gets bent: move one old place, and no new link may have a gap
  if flat then
    let mut lsorts : List (List P) := []
    for i in [0:6] do for j in [0:3] do for k in [0:3] do for q in [0:27] do
      let p : P := (Int.ofNat i, Int.ofNat j, Int.ofNat k); let d : P := (Int.ofNat (q/9) - 1, Int.ofNat (q/3%3) - 1, Int.ofNat (q%3) - 1); let n := dot d d
      if n == 1 || (n == 2 && even p) then
        let e := link p (add p d); let c := canon [e.1, e.2] []
        if !lsorts.contains c then
          lsorts := c :: lsorts
          let row := gapRow e; let mut acc : Std.HashMap P Nat := {}; let mut my : Array (Std.HashMap Nat Rat × Rat) := #[]
          for (f, x) in row do for j in data what f do
            let k := canon [f.1, f.2] [j.1, j.2]; let u := (un.get? k).getD names.size; if u == names.size then un := un.insert k u; names := names.push k
            for (v, o) in [(j.1, j.2), (j.2, j.1)] do
              let n := (acc.get? v).getD my.size; if n == my.size then { acc := acc.insert v n; my := ((my.push ({}, 0)).push ({}, 0)).push ({}, 0) }
              let t := sub v o; for (s, z) in [(0, t.1), (1, t.2.1), (2, t.2.2)] do my := my.modify (n+s) fun (h, b) => (h.insert u ((h.get? u).getD 0 + x * ((2*z : Int) : Rat)), b)
          eq := eq ++ my.filter fun (h, _) => h.toList.any fun (_, x) => x.num != 0
  let flatEq := eq.size - lawEq
};
s{\{lawEq\} \+ \{eq\.size - lawEq\} conditions}{{lawEq} + {eq.size - lawEq - flatEq} conditions, {flatEq} more so that nothing gets bent where nothing was bent};
s{let what := args\[0\]!\.toNat!\n}{let what := args[0]!.toNat!; let flat := args[1]! != "0"\n};
s{args\.length > 1 then}{args.length > 2 then}; s{IO\.FS\.writeFile args\[1\]! s}{IO.FS.writeFile args[2]! s};
s{   who\.bin WHAT \[OUT\] :}{   who.bin WHAT FLAT [OUT] : FLAT = 1 asks in addition that where nothing was bent, nothing gets bent.\n  };
s{  \| _ => if c\.length == 2 then d2 \(\) else d1 \(\)\n}{  | 6 => if c.length == 2 then d2 () else d1 ()
  -- 7: as in run 77: f lies in an old cell, or in one that has an old link in common with a place at most one step from f
  | 7 => let near := fun (e : L) => let t := fdiv3 (sub e.2 e.1); [0,1,2,3].any fun i => let s := add e.1 (scale i t); let n1 := fun (p : P) => let q := sub p s; max q.1.natAbs (max q.2.1.natAbs q.2.2.natAbs) ≤ 1; n1 f.1 && n1 f.2
      let all := dedup ((olds f.1).flatMap fun c => edges c.toList); let es := all.filter fun e => [0,1,2,3].any fun i => let s := add e.1 (scale i (fdiv3 (sub e.2 e.1))); let n1 := fun (p : P) => let q := sub p s; (max q.1.natAbs (max q.2.1.natAbs q.2.2.natAbs)) ≤ 1; n1 f.1 && n1 f.2
      let _ := near; dedup (d0 () ++ (olds f.1).flatMap fun c => let ec := edges c.toList; if ec.any es.contains then ec else [])
  -- 8: the lengths of all old cells that touch the smallest thing of f. 9: those of all cells round an old link that f's smallest thing has
  | 8 => dedup ((olds f.1).flatMap fun x => if c.any x.contains then edges x.toList else [])
  | _ => let ec := edges c; dedup (d0 () ++ (olds f.1).flatMap fun x => let ex := edges x.toList; if ec.any ex.contains then ex else [])\n};
s{def main}{/-- length x gap, over the length: the gap of a new link, by squares -/
def gapRow (e : L) : List (L × Rat) := Id.run do
  let mut m : Std.HashMap L Rat := {}
  for i in [0:3] do for j in [0:3] do for k in [0:3] do for c in cells (sub e.1 (Int.ofNat i - 1, Int.ofNat j - 1, Int.ofNat k - 1)) do if c.contains e.1 && c.contains e.2 then
    let t := table c; let id := prs.map fun (i, j) => link c[i]! c[j]!; for a in [0:6] do if id[a]! == e then for f in [0:6] do { let x := t[a*6+f]!; m := m.insert id[f]! ((m.get? id[f]!).getD 0 + x) }
  return m.toList.filter fun (_, x) => x.num != 0
def main};
