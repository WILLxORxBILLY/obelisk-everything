# n = in how many parts a link is cut (3, or 1 = no cut, a test); mv = moves of the tool points
s{def cutBlock \(o : P\) : List \(Array V\) := Id.run do\n  let mid := up \(add o #\[9,9,9\]\) 1}{def cutBlock (n : Nat) (mv : Int) (o : P) : List (Array V) := Id.run do
  let nn := List.range n; let u := 18 / Int.ofNat n
  let mid := up (add o #[9+mv,9-2*mv,9+mv]) 1};
s{  for x in \[0:3\] do for y in \[0:3\] do for z in \[0:3\] do for \(a, b, c, d\) in fiveCells \(add o #\[6\*Int.ofNat x, 6\*Int.ofNat y, 6\*Int.ofNat z\]\) 1 do}{  for x in nn do for y in nn do for z in nn do for (a, b, c, d) in fiveCells (add o #[u*Int.ofNat x, u*Int.ofNat y, u*Int.ofNat z]) (u/6) do};
s{let w := up \(add o \(add \(ax j 9\) \(ax k 9\)\)\) 1}{let w := up (add o (add (ax j (9-mv)) (ax k (9+2*mv)))) 1};
s{for x in \[0:3\] do for y in \[0:3\] do tri := sq \(add o \(add \(ax j \(6\*Int.ofNat x\)\) \(ax k \(6\*Int.ofNat y\)\)\)\) 6 2 \+\+ tri}{for x in nn do for y in nn do tri := sq (add o (add (ax j (u*Int.ofNat x)) (ax k (u*Int.ofNat y)))) u 2 ++ tri};
s{let q := fun \(n : Int\) => up \(add a \(ax m \(6\*n\)\)\) 2\n      tri := \(if}{let q := fun (n : Int) => up (add a (ax m (u*n))) 2
      if n == 1 then tri := (if evn 18 a then [[up a 0, q 0, q 1], [up a 0, q 1, up b 0]] else [[up b 0, q 1, q 0], [up b 0, q 0, up a 0]]) ++ tri
      else tri := (if};
s{def moment \(T : Float\) \(k : Array Float\) \(eps : Float\) \(weigh : Bool\)}{def moment (cutN : Nat) (mvT : Int) (T : Float) (k : Array Float) (eps : Float) (weigh : Bool)};
s{for a in \[0:3\] do for b in \[0:3\] do for c in \[0:3\] do for h in \[0:2\] do\n    let q := .*?\n    let w := beat q 6}{let a2 : Int := 18 / Int.ofNat cutN; let af := Float.ofInt a2
  for a in [0:cutN] do for b in [0:cutN] do for c in [0:cutN] do for h in [0:2] do
    let q := #[k[0]! + 2*pi/18*a.toFloat + pi/af*h.toFloat, k[1]! + 2*pi/18*b.toFloat + pi/af*h.toFloat, k[2]! + 2*pi/18*c.toFloat + pi/af*h.toFloat]
    let w := beat q af}s;
s{plainWaves g1 6 q}{plainWaves g1 a2 q}; s{val L2 6 q th}{val L2 a2 q th};
s{let cut := base.flatMap cutBlock}{let cut := base.flatMap (cutBlock cutN mvT)};
s{\(List.range 27\).flatMap fun n => fiveCells \(add o #\[6\*Int.ofNat \(n%3\), 6\*Int.ofNat \(n/3%3\), 6\*Int.ofNat \(n/9\)\]\) 1}{(List.range (cutN*cutN*cutN)).flatMap fun n => fiveCells (add o #[a2*Int.ofNat (n%cutN), a2*Int.ofNat (n/cutN%cutN), a2*Int.ofNat (n/cutN/cutN)]) (a2/6)};
s{let mut b : Array C := Array.mkArray R \(0,0\)}{let mut b : Array (C × C) := Array.mkArray R ((0,0),(0,0))};
s{\| 0 => let v := cm z \(old 0 lb\); b := .*?\n}{| 0 => let v := cm z (old 0 lb); let v' := cm z (old 1 lb); b := b.modify r fun u => (cs u.1 v, cs u.2 v')\n};
s{b := b.set! r \(cs b\[r\]! \(cm \(fx, fy\) b\[pr\]!\)\)}{b := b.set! r (cs b[r]!.1 (cm (fx, fy) b[pr]!.1), cs b[r]!.2 (cm (fx, fy) b[pr]!.2))};
s{Array \(FloatArray × FloatArray × C\) := left}{Array (FloatArray × FloatArray × C × C) := left};
s{fun \(z : FloatArray × FloatArray × C\)}{fun (z : FloatArray × FloatArray × C × C)};
s{let mut a1 : FloatArray := ⟨Array.mkArray nm 0⟩;}{let mut a1 : FloatArray := ⟨Array.mkArray nm 0⟩; let mut c0 := a0; let mut c1 := a1;};
s{let \(u, v, f\) := rs\[p\]!;(.*?)let f : C := \(f.1/q, f.2/q\)}{let (u, v, f, f') := rs[p]!;$1let f : C := (f.1/q, f.2/q); let f' : C := (f'.1/q, f'.2/q)}s;
s{a1 := a1.set! i \(a1.get! i \+ f.2 \* u.get! i - f.1 \* v.get! i\)}{a1 := a1.set! i (a1.get! i + f.2 * u.get! i - f.1 * v.get! i); c0 := c0.set! i (c0.get! i + f'.1 * u.get! i + f'.2 * v.get! i); c1 := c1.set! i (c1.get! i + f'.2 * u.get! i - f'.1 * v.get! i)};
s{let mut \(x, y, g\) := rs\[r\]!; rs := rs.set! r \(⟨#\[\]⟩, ⟨#\[\]⟩, g\)}{let mut (x, y, g, g') := rs[r]!; rs := rs.set! r (⟨#[]⟩, ⟨#[]⟩, g, g')};
s{g := cs g \(cm \(cx, cy\) f\)}{g := cs g (cm (cx, cy) f); g' := cs g' (cm (cx, cy) f')};
s{rs := rs.set! r \(x, y, g\)}{rs := rs.set! r (x, y, g, g')};
s{let g := rs\[r\]!.2.2; miss := max miss \(Float.sqrt \(g.1\*g.1 \+ g.2\*g.2\)\)}{let g := rs[r]!.2.2.1; let g' := rs[r]!.2.2.2; miss := max miss (Float.sqrt (g.1*g.1 + g.2*g.2 + g'.1*g'.1 + g'.2*g'.2))};
s{  let sq := fun \(m : Nat\).*\z}{  -- for each mix of the two shapes that can come: the least and the most of a sum with weights u
  let am := fun (n m : Nat) => if n == 0 then ((a0.get! m * wt[m]!, a1.get! m * wt[m]!) : C) else (c0.get! m * wt[m]!, c1.get! m * wt[m]!)
  let sg0 := if Q[0]!.2 > 0 then 1.0 else -1.0; let H0 : Array C := Q.map fun z => (sg0 * z.2, -sg0 * z.1)
  let det2 := (cs (cm H0[0]! H0[3]!) (cm H0[1]! H0[2]!)).1
  let ev := fun (u : Nat → Float) => Id.run do
    let mut F : Array C := Array.mkArray 4 (0,0)
    for m in [0:nm] do let x := u m; if x != 0 then for i in [0:2] do for j in [0:2] do let z := cm (cc (am i m)) (am j m); F := F.modify (i*2+j) (ca · (x*z.1, x*z.2))
    let tr := ((ca (cm H0[3]! F[0]!) (cm H0[0]! F[3]!)).1 - (ca (cm H0[1]! F[2]!) (cm H0[2]! F[1]!)).1) / det2
    let de := (cs (cm F[0]! F[3]!) (cm F[1]! F[2]!)).1 / det2
    let r := Float.sqrt (max 0 (tr*tr/4 - de)); return (tr/2 - r, tr/2 + r)
  let w := fun (m : Nat) => (md[m]!).2.1.abs / w0; let same := fun (m : Nat) => sign[m]! * sign[0]! > 0
  let flip := if (md[0]!).2.1 * (-w0) > 0 then true else false
  let goes := ev fun m => if m < 4 && same m == flip then 1 else 0; let back := ev fun m => if m < 4 && same m != flip then 1 else 0
  let kept := ev fun m => if same m == flip then 1 else -1; let new := ev fun m => if m ≥ 4 then w m else 0; let all := ev w
  return out ++ s!"\\n   goes on {goes}; turned round {back}; kept less 1 in e-9 {((kept.1-1)*1e9, (kept.2-1)*1e9)}; energy in new waves, in millionths {(new.1*1e6, new.2*1e6)}; all energy {all}; beat after / before {beat k af / w0}"
def main (args : List String) : IO Unit := do
  let pi := 3.141592653589793; let d := (args[0]!.splitOn ",").toArray.map fun s => (s.toInt!.natAbs.toFloat); let l := Float.sqrt (d[0]!*d[0]!+d[1]!*d[1]!+d[2]!*d[2]!)
  let eps := Float.pow 10 (-(args[1]!.toNat!.toFloat)); let T := args[4]!.toNat!.toFloat / 100
  for s in args.drop 5 do let K := 2*pi/(s.toNat!.toFloat/10)/18; IO.println (moment args[2]!.toNat! args[3]!.toInt! T (d.map fun x => K*x/l + 1e-7) eps true)
}s;
