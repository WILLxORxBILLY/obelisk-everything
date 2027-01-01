/-
RoundBill.lean -- under H-all, is there one bill, read at a round end? Lean 4.15.0 core only. No `sorry`. No imports.
Agent-written, Jan 1, 2027 (Maldacena session). Step 248. The framework session asked: for hard problem 2, is the common bill
forced to be the acts per round, the count of the register, or the products of step 220; and are linked starts, the cycle
holonomy and the parting at one comparing each one reading of a round end? Round ends are depth classes (audit 14a), under
H-all (every act of two that are other is done, both orders). A round end's record holds each thing's meaning, sign and depth.
1. `round_bill_bare`, `round_bill_linked`, `pairs_alone`: the acts up to round ends 1, 2, 3 are 2, 10, 90 (one pair) and
   8, 80, 3648 (two pairs and one link); the linked start fills all 15 meanings at round end 3, pairs alone stay at 6.
2. `cost_rises`: the register's count of step 220's p1 q1 + p2 q2 on the cases a round end holds is 0, 1, 2 from round end 0,
   1, 2 on the linked start, and 0 at every round end of pairs alone. So it is a reading of the round ends.
3. `record_misses_word`: [[[x, y], x], x] and [[[x, y], x], [y, [x, y]]] have the same meaning, sign and depth, and 3 and 5
   acts. So the bill of a reading's own word (step 240's) is not in the round-end record.
4. `both_signs`, `holonomy_choice`: from round end 2 every meaning is held with both signs, and a triangle of contacts lifted
   from held things can have either holonomy (step 236). So the round end does not fix the holonomy; which acts were lifted does.
-/
namespace RoundBill
set_option maxRecDepth 200000

/-! ## 1. The round bill -/
def B1 (u v : Nat) : Bool := xor (u.testBit 0 && v.testBit 1) (u.testBit 1 && v.testBit 0)
def B2 (u v : Nat) : Bool := xor (B1 u v) (B1 (u / 4) (v / 4))
def addL (a b : List Nat) : List Nat := List.zipWith (· + ·) a b
/-- things of depth exactly d, by meaning (n meanings), from those of depth d - 1 (last), at most d - 1 (cum), at most d - 2 (pre) -/
def step (B : Nat → Nat → Bool) (n : Nat) (pre cum last : List Nat) : List Nat :=
  (List.range n).map fun m => (List.range n).foldl (fun acc u => (List.range n).foldl (fun acc v =>
    if u ^^^ v == m && B u v then acc + last.getD u 0 * cum.getD v 0 + pre.getD u 0 * last.getD v 0 else acc) acc) 0
/-- the count of things at round ends 0, 1, ..., D -/
def things (B : Nat → Nat → Bool) (n : Nat) (start : List Nat) : Nat → List Nat
  | D => (go D (List.replicate n 0) start start).reverse
where go : Nat → List Nat → List Nat → List Nat → List Nat
  | 0, _, cum, _ => [cum.foldl (· + ·) 0]
  | k + 1, pre, cum, last => let nw := step B n pre cum last; go k cum (addL cum nw) nw ++ [cum.foldl (· + ·) 0]
def ind (n : Nat) (s : List Nat) : List Nat := (List.range n).map fun m => if s.contains m then 1 else 0
/-- meanings held at round ends 0, 1, ..., D -/
def meanings (B : Nat → Nat → Bool) (start : List Nat) : Nat → List (List Nat)
  | D => go D start start
where go : Nat → List Nat → List Nat → List (List Nat)
  | 0, M, _ => [M]
  | k + 1, M, N => let nw := ((N.foldr (fun u acc => M.foldr (fun v acc => if B u v then (u ^^^ v) :: acc else acc) acc) []).filter (fun x => !M.contains x)).eraseDups
    M :: go k (M ++ nw) nw
/-- **One pair:** 2, 4, 12, 92 things at round ends 0 to 3, so 2, 10, 90 acts up to round ends 1 to 3. -/
theorem round_bill_bare : things B1 4 (ind 4 [1, 2]) 3 = [2, 4, 12, 92] := by decide
/-- **Two pairs and one link** (a1 + a2): 5, 13, 85, 3653 things, so 8, 80, 3648 acts; 5, 9, 14, 15 meanings (all 15 at round end 3). -/
theorem round_bill_linked : things B2 16 (ind 16 [1, 2, 4, 8, 5]) 3 = [5, 13, 85, 3653] ∧
    (meanings B2 [1, 2, 4, 8, 5] 3).map List.length = [5, 9, 14, 15] := by decide
/-- **Two pairs alone:** 6 meanings at every round end from 1 on. -/
theorem pairs_alone : (meanings B2 [1, 2, 4, 8] 4).map List.length = [4, 6, 6, 6, 6] := by decide

/-! ## 2. The register's count is a reading of the round ends -/
def par (v : Nat) : Bool := (List.range 4).foldl (fun acc i => xor acc (v.testBit i)) false
def aff (a : Nat) (c : Bool) (x : Nat) : Bool := xor (par (x &&& a)) c
/-- step 220's reading for two pairs: p1 q1 + p2 q2, the answers to a1, b1, a2, b2 -/
def f220 (x : Nat) : Bool := xor (B2 x 1 && B2 x 2) (B2 x 4 && B2 x 8)
/-- a function on the cases X, as a bit mask (bit k for the k-th case) -/
def mask (X : List Nat) (h : Nat → Bool) : Nat := (X.zip (List.range X.length)).foldl (fun acc (x, k) => if h x then acc + 2 ^ k else acc) 0
/-- the plain questions and constants, on X -/
def affs (X : List Nat) : List Nat := (List.range 16).foldr (fun a acc => mask X (aff a false) :: mask X (aff a true) :: acc) []
/-- no products: a plain question and a constant agree with the reading on the cases X -/
def free (X : List Nat) : Bool := (affs X).contains (mask X f220)
/-- one product: a plain question plus one product of two plain questions -/
def one (X : List Nat) : Bool := let A := affs X; let F := mask X f220
  A.any fun p => A.any fun q => A.contains (F ^^^ (p &&& q))
/-- **The count rises with the round ends** (it is at most 2, the sum of two products). -/
theorem cost_rises : free ((meanings B2 [1, 2, 4, 8, 5] 2).getD 0 []) = true ∧ free ((meanings B2 [1, 2, 4, 8, 5] 2).getD 1 []) = false ∧
    one ((meanings B2 [1, 2, 4, 8, 5] 2).getD 1 []) = true ∧ one ((meanings B2 [1, 2, 4, 8, 5] 2).getD 2 []) = false := by decide
theorem alone_free : (meanings B2 [1, 2, 4, 8] 3).all free = true := by decide

/-! ## 3. The round-end record misses the word's own bill -/
inductive W | x | y | mk (a b : W)
def W.mean : W → Nat | .x => 1 | .y => 2 | .mk a b => a.mean ^^^ b.mean
/-- the cocycle of one pair with squares -1: x x = -1, y y = -1, x y = +(x+y), y x = -(x+y) -/
def beta (u v : Nat) : Bool := xor (xor (u.testBit 0 && v.testBit 0) (u.testBit 1 && v.testBit 1)) (u.testBit 1 && v.testBit 0)
def W.sign : W → Bool | .x => false | .y => false | .mk a b => xor (xor a.sign b.sign) (beta a.mean b.mean)
def W.ok : W → Bool | .x => true | .y => true | .mk a b => a.ok && b.ok && B1 a.mean b.mean
def W.depth : W → Nat | .x => 0 | .y => 0 | .mk a b => max a.depth b.depth + 1
def W.acts : W → Nat | .x => 0 | .y => 0 | .mk a b => a.acts + b.acts + 1
def xy : W := .mk .x .y
def w3 : W := .mk (.mk xy .x) .x
def w5 : W := .mk (.mk xy .x) (.mk .y xy)
/-- **Same meaning, sign and depth; 3 acts and 5.** -/
theorem record_misses_word : (w3.ok && w5.ok) = true ∧ w3.mean = w5.mean ∧ w3.sign = w5.sign ∧ w3.depth = 3 ∧ w5.depth = 3 ∧
    w3.acts = 3 ∧ w5.acts = 5 := by decide
/-- **Both signs of x and of y at round end 2** (and of x + y at round end 1: [x, y] and [y, x]). -/
theorem both_signs : ((W.mk xy .y).ok && (W.mk .y xy).ok && (W.mk xy .x).ok && (W.mk .x xy).ok && (W.mk .y .x).ok) = true ∧
    (W.mk xy .y).mean = 1 ∧ (W.mk .y xy).mean = 1 ∧ (W.mk xy .y).sign ≠ (W.mk .y xy).sign ∧
    (W.mk xy .x).mean = 2 ∧ (W.mk .x xy).mean = 2 ∧ (W.mk xy .x).sign ≠ (W.mk .x xy).sign ∧
    (W.mk xy .y).depth = 2 ∧ (W.mk .y xy).depth = 2 ∧ xy.sign ≠ (W.mk .y .x).sign := by decide

/-! ## 4. The holonomy is a choice of acts, not a reading of the round end (three parents, squares +1, as in the cover) -/
def sgn3 (s t : Nat) : Bool := (List.range 3).foldl (fun acc i => (List.range 3).foldl (fun acc j => xor acc (t.testBit i && s.testBit j && i < j)) acc) false
abbrev E := List (Nat × Int)
def mulE (a b : E) : E := a.foldr (fun (s, p) acc => b.foldr (fun (t, q) acc => (s ^^^ t, p * q * (if sgn3 s t then -1 else 1)) :: acc) acc) []
def dense (a : E) : List Int := (List.range 8).map fun k => a.foldl (fun acc (m, c) => if m == k then acc + c else acc) 0
def prodW (w : List E) : E := w.foldl mulE [(0, 1)]
def g (i : Nat) : E := [(2 ^ i, 1)]
def addE (a b : E) : E := a ++ b
def neg (a : E) : E := a.map fun (m, c) => (m, -c)
/-- the held thing [x, [z, x]]: it is -z -/
def zminus : E := mulE (g 0) (mulE (g 2) (g 0))
/-- the signed action on the three parents, W g W-reversed -/
def action (w : List E) : List (List Int) := [g 0, g 1, g 2].map fun p => dense (mulE (mulE (prodW w) p) (prodW w.reverse))
def e0 : E := addE (g 0) (g 1)
def e1 : E := addE (g 1) (g 2)
def e2 : E := addE (g 0) (g 2)
def e2' : E := addE (g 0) zminus
/-- **The contact x, z lifted from z or from the held -z = [x, [z, x]]: the words e0 e1 e0 e2 and e2 e0 e1 e0 have one signed
    action in both cases, and differ by -1 in the first, +1 in the second.** The round end holds z and -z alike. -/
theorem holonomy_choice : dense zminus = dense (neg (g 2)) ∧
    action [e0, e1, e0, e2] = action [e2, e0, e1, e0] ∧ dense (prodW [e0, e1, e0, e2]) = dense (neg (prodW [e2, e0, e1, e0])) ∧
    action [e0, e1, e0, e2'] = action [e2', e0, e1, e0] ∧ dense (prodW [e0, e1, e0, e2']) = dense (prodW [e2', e0, e1, e0]) := by decide
#print axioms round_bill_bare
#print axioms round_bill_linked
#print axioms pairs_alone
#print axioms cost_rises
#print axioms alone_free
#print axioms record_misses_word
#print axioms both_signs
#print axioms holonomy_choice
end RoundBill
