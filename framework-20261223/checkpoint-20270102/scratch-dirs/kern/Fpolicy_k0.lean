/-! Own replay of gamma-necessity-01a2913b §§1–3 from the raw tables, both wirings. -/
def pop (n : Nat) : Nat := (List.range 8).countP fun i => n.testBit i
structure W where (M L : List Nat)
def w0 : W := ⟨[76,84,59,181,110,156,147,104], [0,0,35,161,98,128,131,0]⟩
def w1 : W := ⟨[206,213,35,161,98,156,147,107], [76,84,0,0,0,28,16,104]⟩
namespace W
def legal (w : W) (s i : Nat) : Bool := s.testBit i && pop (s &&& w.L[i]!) == 1
def nxt (w : W) (s i : Nat) : Nat := s ^^^ w.M[i]!
def viable (w : W) : List Nat := (List.range 100).foldl (fun live _ =>
  live.filter fun s => (List.range 8).any fun i => w.legal s i && live.contains (w.nxt s i)) (List.range 256)
def succ (w : W) (V : List Nat) (s i : Nat) : Option Nat :=
  if w.legal s i && V.contains (w.nxt s i) then some (w.nxt s i) else none
def K (w : W) : List (Nat × Nat) :=
  let V := w.viable
  let K0 := V.flatMap fun x => V.map fun y => (x, y)
  (List.range 8).foldl (fun K _ => K0.filter fun (x, y) => (List.range 8).any fun i =>
    match w.succ V x i, w.succ V y i with
    | some a, some b => K.contains (a, b) | _, _ => false) K0
def classes (w : W) : List (List Nat) :=
  let V := w.viable; let K := w.K
  (V.map fun x => V.filter fun y => K.contains (x, y)).eraseDups
/-- common sends of a class: letters enabled at every member, landing in one class -/
def common (w : W) (c : List Nat) : List Nat :=
  let V := w.viable; let cl := w.classes
  (List.range 8).filter fun i => c.all (fun x => (w.succ V x i).isSome) &&
    ((c.filterMap fun x => w.succ V x i).map fun y => cl.findIdx (·.contains y)).eraseDups.length == 1
def report (w : W) : Nat × Nat × Nat × List Nat × Nat :=
  let cl := w.classes; let ns := cl.map fun c => (w.common c).length
  (w.viable.length, cl.length, ns.countP (· == 1), ns.filter (· ≥ 2), ns.foldl (· * ·) 1)
/-- phase n(s) = |s ∩ Ω| + Σ_{acting i} (3 − d_i) x_i mod 4, where M x = s over GF(2) -/
def solve (w : W) (s : Nat) : Nat :=
  ((List.range 256).find? fun x => (List.range 8).foldl (fun acc i => if x.testBit i then acc ^^^ w.M[i]! else acc) 0 == s).getD 999
def omega (w : W) : Nat := w.L.foldl (· ||| ·) 0
def phase (w : W) (s : Nat) : Nat :=
  let x := w.solve s
  (pop (s &&& w.omega) + (List.range 8).foldl (fun acc i =>
    if w.L[i]! != 0 && x.testBit i then acc + (3 - pop w.L[i]!) else acc) 0) % 4
/-- check on every legal send from all 256 preparations (viable or not) -/
def phaseLaw (w : W) : Nat × Nat :=
  let es := (List.range 256).flatMap fun s => (List.range 8).filterMap fun i =>
    if w.legal s i then some (s, w.nxt s i) else none
  (es.length, es.countP fun (s, t) => w.phase t == (w.phase s + 1) % 4)
def oddDegrees (w : W) : Bool := w.L.all fun l => l == 0 || pop l % 2 == 1
end W

/-! Composed return obligations on wiring 0 (gamma-reciprocal-01a2913b, "Compose the return
obligation through all lengths"), recomputed from the bare graph. Framework session, Dec 24. -/
def letter (i : Nat) : String := ["B","C","E","F","G","H","I","J"][i]!
def fpolicy_val_0 :=
  
  let V := w0.viable
  let nxt := fun (x i : Nat) => w0.succ V x i
  let sends := fun (x : Nat) => (List.range 8).filter fun i => (nxt x i).isSome
  -- all endpoints of length-n paths from x
  let reach := fun (n x : Nat) => (List.range n).foldl (fun S _ =>
      (S.flatMap fun y => (sends y).filterMap fun i => nxt y i).eraseDups) [x]
  let R := (List.range 7).map fun n => V.map fun x => (x, reach n x)
  let srcAt := fun (n y : Nat) => ((R[n]!).filter fun (_, ys) => ys.contains y).map (·.1)
  let opt := fun (n x : Nat) => (((R[n]!).find? (·.1 == x)).map (·.2) |>.getD []).filter fun y => srcAt n y == [x]
  let obl := (List.range 7).drop 1 |>.map fun n => (n, V.filter fun x => !(opt n x).isEmpty)
  let counts := obl.map fun (n, xs) => (n, xs.length)
  -- candidate choices: at x with a depth-1 obligation, keep only sends that meet it
  let choices := fun (x : Nat) =>
    if (opt 1 x).isEmpty then sends x else (sends x).filter fun i => (opt 1 x).contains ((nxt x i).getD 999)
  let free := V.filter fun x => (choices x).length > 1
  let nPol := free.foldl (fun p x => p * (choices x).length) 1
  -- enumerate policies over the free states
  let pols : List (List (Nat × Nat)) := free.foldl (fun acc x =>
      acc.flatMap fun p => (choices x).map fun i => (x, i) :: p) [[]]
  let pick := fun (p : List (Nat × Nat)) (x : Nat) =>
      match p.find? (·.1 == x) with | some (_, i) => i | none => (choices x).head!
  let walk := fun (p : List (Nat × Nat)) (n x : Nat) => (List.range n).foldl (fun y _ => (nxt y (pick p y)).getD y) x
  let ok := fun (p : List (Nat × Nat)) => obl.all fun (n, xs) => xs.all fun x => (opt n x).contains (walk p n x)
  let good := pols.filter ok
  -- operating classes of a policy: distinct sender streams of length 8
  let stream := fun (p : List (Nat × Nat)) (x : Nat) => ((List.range 8).foldl (fun (y, w) _ =>
      let i := pick p y; ((nxt y i).getD y, w ++ [i])) (x, ([] : List Nat))).2
  let classes := fun (p : List (Nat × Nat)) => (V.map (stream p)).eraseDups.length
  let hist := ((good.map classes).eraseDups.mergeSort (· ≤ ·)).map fun k => (k, (good.filter fun p => classes p == k).length)
  -- the permission record R: start from which requests continue, refine under every request
  -- (an unavailable request acts as identity), until stable. Labels stored as concrete lists.
  let req := fun (x i : Nat) => (nxt x i).getD x
  let idx := fun (x : Nat) => V.findIdx (· == x)
  let lab0 : List Nat := let ks := (V.map fun x => (List.range 8).map fun i => if (nxt x i).isSome then 1 else 0)
    ks.map fun k => ks.eraseDups.findIdx (· == k)
  let stepL := fun (lab : List Nat) =>
    let sig := V.map fun x => (lab[idx x]!, (List.range 8).map fun i => lab[idx (req x i)]!)
    sig.map fun g => sig.eraseDups.findIdx (· == g)
  let labs := (List.range 6).foldl (fun acc _ => acc ++ [stepL acc.getLast!]) [lab0]
  let sizes := (labs.map fun l => l.eraseDups.length, labs.getLast!)
  let Rfinal := sizes.2
  let Rlab := fun (x : Nat) => Rfinal[idx x]!
  let joint := fun (p : List (Nat × Nat)) => (V.map fun x => (stream p x, Rlab x)).eraseDups.length
  let min33 := good.filter fun p => classes p == 33
  (counts, counts.foldl (fun s (_, k) => s + k) 0, good.length, hist, sizes.1,
   min33.map fun p => ((p.filter fun (x, _) => x == 77).map fun (_, i) => letter i, joint p),
   ((good.map joint).foldl min 99, (good.filter fun p => joint p == 34).map fun p => (classes p, (p.filter fun (x, _) => x == 77).map fun (_, i) => letter i)))

theorem fpolicy_eval_0 : fpolicy_val_0 = (([(1, 32), (2, 20), (3, 12), (4, 6), (5, 4), (6, 3)],
 77,
 48,
 [(33, 2), (34, 16), (35, 30)],
 [13, 27, 33, 33, 33, 33, 33],
 [(["F"], 34), (["I"], 35)],
 34,
 [(34, ["F"]), (33, ["F"])])) := by decide +kernel
