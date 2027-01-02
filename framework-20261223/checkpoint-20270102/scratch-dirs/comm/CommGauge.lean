/-! Chain steps 35–41: communication, conservation and gauge through the test. Dec 24. -/
def covers (N : Nat) (R : List Nat) (q : Nat) : Bool :=
  (List.range N).all fun x => (List.range N).all fun y =>
    !(R.all fun c => c.testBit x == c.testBit y) || q.testBit x == q.testBit y
def K (N : Nat) (R : List Nat) : List Nat := (List.range (2^N)).filter (covers N R)
def fibres (N : Nat) (R : List Nat) : Nat :=
  ((List.range N).map fun x => R.map fun c => c.testBit x).eraseDups.length

/-! STEP 35. What one expression can tell another. K(R) is the set of questions a record forces;
|K(R)| = 2^(number of fibres). Sending answers transfers K(A) \ K(B). Sending the record
transfers K(A ∪ B) \ K(B), which can be strictly larger: A holds bit 1, B holds bit 2, and their
XOR is forced only jointly. All records of one column on 4 cases, both directions. -/
#eval (List.range 16).all fun a => (K 4 [a]).length == 2^(fibres 4 [a])
#eval (List.range 16).all fun a => (List.range 16).all fun b =>
  (K 4 [a] ++ K 4 [b]).all (fun q => (K 4 [a, b]).contains q)
def bit1 : Nat := 0b1010   -- cases 0..3 as two bits; bit 1 of the case
def bit2 : Nat := 0b1100
#eval ((K 4 [bit1, bit2]).contains (bit1 ^^^ bit2), (K 4 [bit1]).contains (bit1 ^^^ bit2), (K 4 [bit2]).contains (bit1 ^^^ bit2))
-- asymmetry census: ordered pairs (A,B) of one-column records where answers flow one way only
#eval ((List.range 16).flatMap fun a => (List.range 16).map fun b =>
  let ab := (K 4 [a]).any (!(K 4 [b]).contains ·); let ba := (K 4 [b]).any (!(K 4 [a]).contains ·)
  (ab && ba, ab && !ba, !ab && ba, !ab && !ba)).foldl (fun (w, x, y, z) (p, q, r, s) =>
    (w + if p then 1 else 0, x + if q then 1 else 0, y + if r then 1 else 0, z + if s then 1 else 0)) (0, 0, 0, 0)

/-! STEP 36. The least one-way message is the number of distinct rows. Alice holds l, Bob holds r,
Bob must output F(l, r). A message m(l) works exactly when F(l, ·) is a function of m(l): the
recovery test with the row as the question. Checked: the least k equals the number of distinct
rows for all 512 tables F on 3 × 3. -/
def tableBit (F l r : Nat) : Bool := F.testBit (3*l + r)
def rowOf (F l : Nat) : List Bool := (List.range 3).map (tableBit F l)
def works (F : Nat) (m : List Nat) : Bool :=
  (List.range 3).all fun l => (List.range 3).all fun l' => m[l]! != m[l']! || rowOf F l == rowOf F l'
def minMsg (F : Nat) : Nat :=
  let maps := fun k => (List.range (k^3)).map fun c => (List.range 3).map fun i => (c / k^i) % k
  ((List.range 4).drop 1).find? (fun k => (maps k).any (works F)) |>.getD 99
#eval (List.range 512).all fun F => minMsg F == ((List.range 3).map (rowOf F)).eraseDups.length

/-! STEP 37. Conservation is injectivity with a transcript. An update u on states conserves every
distinction exactly when it is injective. A non-injective update conserves them only if it also
emits a transcript, and the least transcript alphabet is its largest fibre. Checked for every map on
4 states. A turn needs no transcript; the transcript bit B(a, x) is already recoverable. -/
def maps4 : List (List Nat) := (List.range 256).map fun c => (List.range 4).map fun i => (c / 4^i) % 4
def maxFibre (u : List Nat) : Nat := (List.range 4).foldl (fun m y => max m (u.countP (· == y))) 0
def minTranscript (u : List Nat) : Nat :=
  ((List.range 5).drop 1).find? (fun k =>
    ((List.range (k^4)).map fun c => (List.range 4).map fun i => (c / k^i) % k).any fun t =>
      (List.range 4).all fun x => (List.range 4).all fun y => x == y || u[x]! != u[y]! || t[x]! != t[y]!) |>.getD 99
#eval maps4.all fun u => minTranscript u == maxFibre u

/-! STEP 38. Gauge invariants are exactly the loops. Edge labels a(e) in GF(2); a gauge change adds
g(x) ⊕ g(y). Two labellings are gauge-equivalent exactly when every cycle has the same parity
(the Wilson loop). So Wilson loops recover the gauge class, and the number of classes is
2^(E − V + 1). Checked on the triangle, the square with a diagonal, and K4. -/
def gaugeClasses (V : Nat) (E : List (Nat × Nat)) : Nat × Nat :=
  let nE := E.length
  let act := fun (a g : Nat) => (List.range nE).foldl (fun m i =>
    let (x, y) := E[i]!; if xor (g.testBit x) (g.testBit y) then m ^^^ (1 <<< i) else m) a
  let orbit := fun a => ((List.range (2^V)).map (act a)).mergeSort (· ≤ ·)
  let classes := ((List.range (2^nE)).map orbit).eraseDups.length
  -- cycles: all edge subsets with even degree at every vertex (the cycle space)
  let cyc := (List.range (2^nE)).filter fun c => (List.range V).all fun v =>
    ((List.range nE).filter fun i => c.testBit i && (E[i]!.1 == v || E[i]!.2 == v)).length % 2 == 0
  let wil := fun a => cyc.map fun c => ((List.range nE).filter fun i => c.testBit i && a.testBit i).length % 2
  let byLoops := ((List.range (2^nE)).map wil).eraseDups.length
  (classes, byLoops)
#eval [gaugeClasses 3 [(0,1),(1,2),(0,2)], gaugeClasses 4 [(0,1),(1,2),(2,3),(0,3),(0,2)],
       gaugeClasses 4 [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]]   -- expect 2, 4, 8 each, twice

/-! STEP 39. The crossing sign is a nontrivial 2-cocycle. For real words w(x,z) = X^x Z^z on two
qubits, w(a) w(b) = (−1)^{c(a,b)} w(a ⊕ b). Then c satisfies the cocycle law, its antisymmetric
part is the comparison, c(a,b) ⊕ c(b,a) = B(a,b), and it is not a coboundary (coboundaries are
symmetric). So "Their sign is a nontrivial 2-cocycle" is B itself, read as a sign. -/
-- per qubit: (x1 z1)(x2 z2) = X^x1 Z^z1 X^x2 Z^z2 = (−1)^{z1 x2} X^(x1+x2) Z^(z1+z2)
def c (a b : Nat) : Bool := (List.range 2).foldl (fun s i => xor s (a.testBit (2*i+1) && b.testBit (2*i))) false
def Bf (a b : Nat) : Bool := (List.range 2).foldl (fun acc i =>
  xor acc (xor (a.testBit (2*i) && b.testBit (2*i+1)) (a.testBit (2*i+1) && b.testBit (2*i)))) false
#eval (List.range 16).all fun a => (List.range 16).all fun b => (List.range 16).all fun d =>
  xor (c a b) (c (a ^^^ b) d) == xor (c b d) (c a (b ^^^ d))
#eval (List.range 16).all fun a => (List.range 16).all fun b => xor (c a b) (c b a) == Bf a b
#eval (List.range 16).any fun a => (List.range 16).any fun b => c a b != c b a
