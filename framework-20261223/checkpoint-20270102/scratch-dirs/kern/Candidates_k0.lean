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

/-! Candidate firing laws on the seven-port receiver, wiring 0 (framework session, Dec 24).
Bits: B=0 C=1 E=2 F=3 G=4 H=5 I=6 J=7. -/
def letter (i : Nat) : String := ["B","C","E","F","G","H","I","J"][i]!
def succ0 (V : List Nat) (s i : Nat) : Option Nat := w0.succ V s i
def srcsIn (E : List (Nat × Nat × Nat)) (y : Nat) : List Nat := (E.filter fun (_, _, t) => t == y).map (·.1)
def identifiedIn (V : List Nat) (E : List (Nat × Nat × Nat)) (c : List Nat) (i : Nat) : List Nat :=
  c.filter fun x => match succ0 V x i with
    | some y => srcsIn E y == [x] | none => false
def preferIn (V : List Nat) (E : List (Nat × Nat × Nat)) (c s : List Nat) : String :=
  let a := identifiedIn V E c s[0]!; let b := identifiedIn V E c s[1]!
  if a.all b.contains && !(b.all a.contains) then letter s[1]!
  else if b.all a.contains && !(a.all b.contains) then letter s[0]! else "tie"
def candidates_val_0 :=
  
  let V := w0.viable
  let E := V.flatMap fun s => (List.range 8).filterMap fun i =>
    match succ0 V s i with | some t => some (s, i, t) | none => none
  let K := w0.K
  let cl := (V.map fun x => V.filter fun y => K.contains (x, y)).eraseDups
  let common := fun (c : List Nat) => (List.range 8).filter fun i => c.all (fun x => (succ0 V x i).isSome) &&
    ((c.filterMap fun x => succ0 V x i).map fun y => cl.findIdx (·.contains y)).eraseDups.length == 1
  let ties := (cl.map fun c => (c, common c)).filter fun (_, s) => s.length == 2
  (E.length, cl.length, ties.map fun (c, s) => (c, s.map letter, s.map (identifiedIn V E c), preferIn V E c s),
   ties.all fun (c, s) => s.all fun i => c.all fun x => (succ0 V x i).isSome)

theorem candidates_eval_0 : candidates_val_0 = ((119,
 29,
 [([69, 70, 77, 78, 85, 86, 93, 94], ["E", "I"], [[], [70, 85, 86, 93]], "I"),
  ([150], ["E", "G"], [[150], []], "E"),
  ([164, 172], ["E", "H"], [[172], [164, 172]], "H"),
  ([176, 184], ["G", "H"], [[], [176, 184]], "H"),
  ([200, 204, 216, 220], ["F", "I"], [[], [216]], "I")],
 true)) := by decide +kernel
