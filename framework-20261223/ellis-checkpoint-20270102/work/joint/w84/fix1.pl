if ($ARGV =~ /Reader/) {
  s/sum_congr rfl fun x _ => prod_add_one _ _, sum_comm, sum_eq_single ∅\]/sum_congr rfl fun x _ => prod_add_one, sum_comm, sum_eq_single ∅]/ or die 1;
} else {
  s/let g := \(Array\.range \(F\.top\+1\)\)\.map fun v => if v == 0 then 0 else \(List\.range F\.top\)\.foldl \(fun t i => if ok\[i\+1\]!\[\(i\+1\) \^\^\^ v\]! then t \+ b\[i\+1\]! \* b\[\(i\+1\) \^\^\^ v\]! else t\) 0/let g : Array Float := (Array.range (F.top+1)).map fun v => if v == 0 then (0.0 : Float) else (List.range F.top).foldl (fun (t : Float) i => if ok[i+1]![(i+1) ^^^ v]! then t + b[i+1]! * b[(i+1) ^^^ v]! else t) 0.0/ or die 2;
  s/let z := g\.foldl \(· \+ ·\) 0; f := g\.map \(· \/ z\)/let z : Float := g.foldl (· + ·) 0.0; f := g.map (· \/ z)/ or die 3;
  s/for v in row do\n      let w := fun \(i : Nat\) => if \(i \^\^\^ v\)/for a0 in row do\n      let w := fun (i : Nat) => if (i ^^^ a0)/ or die 4;
  s/other F\.J i \(i \^\^\^ v\) then p\[i\]! \* p\[i \^\^\^ v\]! else 0\n/other F.J i (i ^^^ a0) then p[i]! * p[i ^^^ a0]! else 0.0\n/ or die 5;
  s/foldl \(fun t i => t \+ w \(i\+1\)\) 0\n/foldl (fun (t : Float) i => t + w (i+1)) 0.0\n/ or die 6;
  s/\(r\.push a\)\.push \(a \^\^\^ v\)/(r.push a).push (a ^^^ a0)/ or die 7;
}
