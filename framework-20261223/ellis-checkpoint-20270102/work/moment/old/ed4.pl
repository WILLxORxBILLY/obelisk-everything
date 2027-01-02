s{  -- 1\. each new length at the moment.*?  -- first take out the moves}{  if told then
    -- the first join: each new length at the moment is what the flat inside of the old cells says, and no change of an OLD length costs anything
    let mut told : Array (List (Nat × C)) := Array.mkArray now.size []
    for (l, u, v, p) in nows do
      let r := (now.get? l).getD 0; let z := mv[(fut.get? l).getD 0]!
      for m in [0:nm] do A := A.set! (r*N + Ni + m) z[m]!
      for (i, y) in moves l do A := A.modify (r*N + i) (ca · y)
      for (x, y, w) in inside (u.extract 0 3) (v.extract 0 3) do
        let (lo, po) := key k (up x 0) (up y 0); let f := cm (cc p) po; let f : C := (w * f.1, w * f.2)
        told := told.modify r (((olds.get? lo).getD 9999, f) :: ·); let s := cm f (old 0 lo); let t := cm f (old 1 lo); b := b.modify r fun o => (ca o.1 s, ca o.2 t)
    for c in after_ do
      let K := cell g c (plainWaves.sizeOf4 c); let id := pairs5.map fun (i, j) => key k c[i]! c[j]!
      for a in [0:10] do
        let (la, pa) := id[a]!
        if la[3]! == 0 && la[7]! == 0 then
          let tl := told[(now.get? la).getD 0]!
          for t in [0:10] do
            let (lb, pb) := id[t]!; let z := cm (cc pa) pb; let x := scale * K[a*10+t]!; let z : C := (x*z.1, x*z.2); let u := mv[(fut.get? lb).getD 0]!; let mb := moves lb
            for (o, f) in tl do
              let r := now.size + o; let y := cm (cc f) z
              for m in [0:nm] do A := A.modify (r*N + Ni + m) (ca · (cm y u[m]!))
              for (i, e) in mb do A := A.modify (r*N + i) (ca · (cm y e))
    for c in before_ do
      let K := cell g c (plainWaves.sizeOf4 c); let id := pairs5.map fun (i, j) => key k c[i]! c[j]!
      for a in [0:10] do
        let (la, pa) := id[a]!
        if la[3]! == 0 && la[7]! == 0 then for t in [0:10] do
          let (lb, pb) := id[t]!; let z := cm (cc pa) pb; let x := scale * K[a*10+t]!; let z : C := (x*z.1, x*z.2)
          b := b.modify (now.size + (olds.get? la).getD 0) fun o => (cs o.1 (cm z (old 0 lb)), cs o.2 (cm z (old 1 lb)))
  else
    -- the second join: each OLD length is the sum of the new ones on it (for squares: n times the sum), and no change of a NEW length costs anything
    let mut push : Array (C × C) := Array.mkArray olds.size ((0,0),(0,0))
    for c in before_ do
      let K := cell g c (plainWaves.sizeOf4 c); let id := pairs5.map fun (i, j) => key k c[i]! c[j]!
      for a in [0:10] do
        let (la, pa) := id[a]!
        if la[3]! == 0 && la[7]! == 0 then for t in [0:10] do
          let (lb, pb) := id[t]!; let z := cm (cc pa) pb; let x := scale * K[a*10+t]!; let z : C := (x*z.1, x*z.2)
          push := push.modify ((olds.get? la).getD 0) fun o => (ca o.1 (cm z (old 0 lb)), ca o.2 (cm z (old 1 lb)))
    for (l, r0) in olds.toList do
      let r := now.size + r0; let u := l.extract 0 4; let d := (l.extract 4 8).map (· / Int.ofNat cutN); b := b.set! r (old 0 l, old 1 l)
      for n in [0:cutN] do
        let x := addV u (d.map (· * Int.ofNat n)); let (ln, p) := key k x (addV x d); let f := cutN.toFloat; let p : C := (f*p.1, f*p.2)
        let i := (now.get? ln).getD 9999999; let z := mv[(fut.get? ln).getD 0]!
        for m in [0:nm] do A := A.modify (r*N + Ni + m) (ca · (cm p z[m]!))
        for (j, y) in moves ln do A := A.modify (r*N + j) (ca · (cm p y))
        b := b.modify i fun o => (cs o.1 (cm (cc p) push[r0]!.1), cs o.2 (cm (cc p) push[r0]!.2))
    for c in after_ do
      let K := cell g c (plainWaves.sizeOf4 c); let id := pairs5.map fun (i, j) => key k c[i]! c[j]!
      for a in [0:10] do
        let (la, pa) := id[a]!
        if la[3]! == 0 && la[7]! == 0 then
          let r := (now.get? la).getD 0
          for t in [0:10] do
            let (lb, pb) := id[t]!; let z := cm (cc pa) pb; let x := scale * K[a*10+t]!; let z : C := (x*z.1, x*z.2); let u := mv[(fut.get? lb).getD 0]!
            for m in [0:nm] do A := A.modify (r*N + Ni + m) (ca · (cm z u[m]!))
            for (i, e) in moves lb do A := A.modify (r*N + i) (ca · (cm z e))
  -- first take out the moves}s;
s{def moment \(cutN : Nat\)}{def moment (told : Bool) (cutN : Nat)};
s{moment cutN T}{moment told cutN T}g;
s{def main \(args : List String\) : IO Unit := do\n}{def main (args0 : List String) : IO Unit := do\n  let told := args0[0]! == "told"; let args := args0.drop 1\n};
