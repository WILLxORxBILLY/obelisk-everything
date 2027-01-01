/-
PastCarrier.lean -- is a thing's past, which holds one twin of a pair, the carrier for the literal action? Lean 4.15.0 core only.
No `sorry`. No imports. Agent-written, Jan 1, 2027 (Maldacena session). Step 252. The framework session's lead (audit 15,
Ellis run 82, its twins count): a past that holds [A, B] but not [B, A] is a held record of which order was done; is it the
carrier that step 244 found missing, tested on the chart 1, 2, 7, 11?
The linked world: meanings are 4 bits (two pairs a1 = 1, b1 = 2, a2 = 4, b2 = 8), made from the start 1, 2, 4, 8, 5 (5 = the
link). Held words are signed monomials of a twisted algebra (squares -1 for a1, b1, a2, b2; a_i b_i = +, b_i a_i = -).
1. `twins_opposite`: two held things are other just when their two products are opposite. So the pick's same-or-opposite of
   [A, B] against [B, A] always reads "opposite": one fixed answer, whenever an order is held at all.
2. `chart_anticommute`, `pair_commute`: the lifts of e = {1, 2} and f = {7, 11} anticommute (V = -U); those of e and f' = {4, 8}
   commute (V = U). One world, one source.
3. `same_pick_two_literals`: both pairs have pasts that hold one twin, [[[1, 2], 1], [[7, 11], 7]] and [[[1, 2], 5], [[4, 8], 4]],
   and in both the swapped past is the opposite word. The pick reads the same; the literal words differ in sign.
4. `pick_depends_on_past`: for the chart pair another past, [[1, 2], 1] with [[7, 11], 4], can not be made (the two are silent),
   so it holds no order at all. What the pick reads depends on the past chosen, not on the words.
5. `local_is_value`: joined only through the contacts' own parents, the pick agrees with the sign: the chart pair's four local
   pasts all hold an order, the commuting pair's none. That is step 244's reading of the cross parents, the value.
6. `braid_not_a_pick` (three parents all other, squares +1, as in the cover): e f e and f e f have one signed action and opposite
   words, but their calls are not one multiset and their made things differ in meaning, so no pick and no same-or-opposite
   compares them.
-/
namespace PastCarrier
set_option maxRecDepth 200000

/-! ## The linked world's held words -/
def B2 (u v : Nat) : Bool := xor (xor (u.testBit 0 && v.testBit 1) (u.testBit 1 && v.testBit 0)) (xor (u.testBit 2 && v.testBit 3) (u.testBit 3 && v.testBit 2))
/-- the cocycle: g_u g_v = (-1)^beta(u,v) g_(u+v) -/
def beta (u v : Nat) : Bool := (List.range 4).foldl (fun acc i => (List.range 4).foldl (fun acc j =>
  xor acc (u.testBit i && v.testBit j && (i == j || (i % 2 == 1 && j + 1 == i)))) acc) false
abbrev E := List (Nat × Int)
def mulE (a b : E) : E := a.foldr (fun (s, p) acc => b.foldr (fun (t, q) acc => (s ^^^ t, p * q * (if beta s t then -1 else 1)) :: acc) acc) []
def dense (a : E) : List Int := (List.range 16).map fun k => a.foldl (fun acc (m, c) => if m == k then acc + c else acc) 0
def neg (a : E) : E := a.map fun (m, c) => (m, -c)
def g (m : Nat) : E := [(m, 1)]
def lift (a b : Nat) : E := [(a, 1), (b, 1)]
/-- **Other just when the two products are opposite** (and silent just when they are the same), for all 16 by 16 meanings. -/
theorem twins_opposite : (List.range 16).all (fun u => (List.range 16).all fun v =>
    if B2 u v then dense (mulE (g u) (g v)) == dense (neg (mulE (g v) (g u))) else dense (mulE (g u) (g v)) == dense (mulE (g v) (g u))) = true := by decide
/-- **The chart pair anticommutes** (V = -U) -/
theorem chart_anticommute : dense (mulE (lift 1 2) (lift 7 11)) = dense (neg (mulE (lift 7 11) (lift 1 2))) := by decide
/-- **The pair 1, 2 and 4, 8 commutes** (V = U) -/
theorem pair_commute : dense (mulE (lift 1 2) (lift 4 8)) = dense (mulE (lift 4 8) (lift 1 2)) := by decide

/-! ## Words and their pasts -/
inductive W | s (m : Nat) | mk (a b : W)
def W.mean : W → Nat | .s m => m | .mk a b => a.mean ^^^ b.mean
/-- the sign of the word's value (true = minus) -/
def W.sign : W → Bool | .s _ => false | .mk a b => xor (xor a.sign b.sign) (beta a.mean b.mean)
/-- an act joins two things that are other; the start is 1, 2, 4, 8 and the link 5 -/
def W.ok : W → Bool | .s m => [1, 2, 4, 8, 5].contains m | .mk a b => a.ok && b.ok && B2 a.mean b.mean
def me : W := .mk (.s 1) (.s 2)
def w7 : W := .mk (.s 2) (.s 5)
def w11 : W := .mk w7 (.mk (.s 4) (.s 8))
def mf : W := .mk w7 w11
def mf' : W := .mk (.s 4) (.s 8)
/-- pasts that hold the order: e's making with one more act, then f's, joined -/
def PU : W := .mk (.mk me (.s 1)) (.mk mf w7)
def PV : W := .mk (.mk mf w7) (.mk me (.s 1))
def QU : W := .mk (.mk me (.s 5)) (.mk mf' (.s 4))
def QV : W := .mk (.mk mf' (.s 4)) (.mk me (.s 5))
/-- **One pick, two literal signs.** Both pairs have pasts that hold one twin; swapped, each past is the opposite word. So the
    pick's reading is "opposite" for the chart pair (V = -U) and for the pair 1, 2 and 4, 8 (V = U) alike. -/
theorem same_pick_two_literals : (w7.ok && w11.ok && mf.ok && mf'.ok && PU.ok && PV.ok && QU.ok && QV.ok) = true ∧
    w7.mean = 7 ∧ w11.mean = 11 ∧ PU.mean = PV.mean ∧ PU.sign ≠ PV.sign ∧ QU.mean = QV.mean ∧ QU.sign ≠ QV.sign := by decide
/-- **The pick depends on the past.** For the chart pair, [[1, 2], 1] and [[7, 11], 4] are silent: no act joins them, so that past
    holds no order of e and f at all. -/
theorem pick_depends_on_past : (W.mk (.mk me (.s 1)) (.mk mf (.s 4))).ok = false ∧ (W.mk mf (.s 4)).ok = true := by decide

/-- **A local past carries the value.** Joined only through the contacts' own parents, every past of the chart pair holds an order
    (all four joins can be made, so the pick reads "opposite", as V = -U), and no past of the pair 1, 2 and 4, 8 does (all four
    joins are silent, so nothing reads a minus, as V = U). This is step 244's reading of the cross parents. -/
theorem local_is_value : ([W.s 1, W.s 2].all fun a => [w7, w11].all fun b => (W.mk (.mk me a) (.mk mf b)).ok) = true ∧
    ([W.s 1, W.s 2].all fun a => [W.s 4, W.s 8].all fun b => !(W.mk (.mk me a) (.mk mf' b)).ok) = true := by decide
/-! ## Braid words: a literal sign that no pick meets (three parents, all other, squares +1) -/
def sgn3 (s t : Nat) : Bool := (List.range 3).foldl (fun acc i => (List.range 3).foldl (fun acc j => xor acc (t.testBit i && s.testBit j && i < j)) acc) false
def mul3 (a b : E) : E := a.foldr (fun (s, p) acc => b.foldr (fun (t, q) acc => (s ^^^ t, p * q * (if sgn3 s t then -1 else 1)) :: acc) acc) []
def dense3 (a : E) : List Int := (List.range 8).map fun k => a.foldl (fun acc (m, c) => if m == k then acc + c else acc) 0
def prod3 (w : List E) : E := w.foldl mul3 [(0, 1)]
def act3 (w : List E) : List (List Int) := [[(1, (1 : Int))], [(2, 1)], [(4, 1)]].map fun p => dense3 (mul3 (mul3 (prod3 w) p) (prod3 w.reverse))
def ee : E := [(1, 1), (2, 1)]
def ff : E := [(2, 1), (4, 1)]
/-- **e f e and f e f: one signed action, opposite words; the made things' meanings differ (3 ^ 6 ^ 3 = 6 against 6 ^ 3 ^ 6 = 3).** -/
theorem braid_not_a_pick : act3 [ee, ff, ee] = act3 [ff, ee, ff] ∧ dense3 (prod3 [ee, ff, ee]) = dense3 (neg (prod3 [ff, ee, ff])) ∧
    (3 ^^^ 6 ^^^ 3) ≠ (6 ^^^ 3 ^^^ 6) := by decide
#print axioms twins_opposite
#print axioms chart_anticommute
#print axioms pair_commute
#print axioms same_pick_two_literals
#print axioms pick_depends_on_past
#print axioms local_is_value
#print axioms braid_not_a_pick
end PastCarrier
