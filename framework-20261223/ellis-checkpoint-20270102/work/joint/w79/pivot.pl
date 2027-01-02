s{  let _ := len; let mut r := .*?\n(?=  IO\.println s!"\{nb-1\} open numbers)}{  let _ := len; let mut r := join fun i => (G[i]!).1; let mut z : Array Float := Array.mkArray (nb-1) 0; let mut Q := #[0]; Q := #[]
  -- the longest column that is left goes first; near copies of those taken are left out
  let mut cs : Array (FloatArray × Array Float) := (Array.range (nb-1)).map fun b => (join fun i => (G[i]!).2.1[b]!, (Array.mkArray (nb-1) 0.0).set! b 1.0)
  let mut big := 0.0
  for _ in [0:nb-1] do
    let mut m := 0.0; let mut p := 0; for b in [0:cs.size] do { let n := dotF cs[b]!.1 cs[b]!.1; if n > m then m := n; p := b }
    let n := Float.sqrt m; if big == 0 then big := n
    if n < 1e-6 * big || n == 0 then break
    let (c, h) := cs[p]!; let c := axpy (zeros c.size) (1/n) c; let h := h.map (· / n); Q := Q.push p
    let s := dotF c r; r := axpy r (-s) c; z := Array.zipWith z h fun x y => x - s*y
    for b in [0:cs.size] do
      let (d, k) := cs[b]!; cs := cs.set! b (⟨#[]⟩, #[]); if b == p then cs := cs.set! b (zeros d.size, k) else { let s := dotF c d; cs := cs.set! b (axpy d (-s) c, Array.zipWith k h fun x y => x - s*y) }
}s;
