/-
SignOutcome.lean -- can the sign of two enacted words be read as an outcome, natively? Lean 4.15.0 core only. No `sorry`. No imports.
Agent-written, Jan 1, 2027 (Maldacena session). Step 244. The framework session's audit, section 13: the last signed item still
supplied is "the reading of a sign as an outcome ... the two-sector control of the cover". Asked: can it be done natively, with
one more act and a comparison of held things, as step 282 does for made things?
Part 1, any world (`blind`): a native run makes held things from held things (acts), turns held things by enacted words, and
  reads any comparison of two held things. If two words turn every held thing alike, every such run reads alike.
Part 2, the chart 1, 2, 7, 11 of the linked world (four parents, all other to each other; an element is a list of signed words):
  `collision`: U = e f and V = f e, e = {1, 2}, f = {7, 11}: V = -U, and they turn all 32 held things (signed words) alike.
  `no_native_reading`: so no native run tells V = -U from V = U. 282's reading (same or opposite of the two turn results) says "same".
Part 3, all 16 cross patterns of two disjoint contacts (`exclusive`): whenever the lifts have a sign, the made things are silent,
  so their two orders give the same word; and the cross parents' same-or-opposite is the sign (`parents_carry`, `silent_block`).
Part 4 (`not_held`, `two_sector`): the literal action U h is four words, never a held thing; V h = -U h; the two-sector control's
  outputs (U + V) and (U - V) are 282's same-or-opposite applied to the literal actions.
-/
namespace SignOutcome
set_option maxRecDepth 200000

/-! ## Part 1: a native run reads only what the words do to held things -/
/-- held-thing expressions: a start thing, one more act (made from two), a turn by enacted word number k -/
inductive Ex | start (i : Nat) | make (a b : Ex) | turn (k : Nat) (a : Ex)
def Ex.ev {H : Type} (st : Nat → H) (mk : H → H → H) (ws : Nat → H → H) : Ex → H
  | .start i => st i | .make a b => mk (a.ev st mk ws) (b.ev st mk ws) | .turn k a => ws k (a.ev st mk ws)
theorem ev_same {H : Type} (st : Nat → H) (mk : H → H → H) (ws ws' : Nat → H → H) (h : ∀ k x, ws k x = ws' k x) :
    ∀ e : Ex, e.ev st mk ws = e.ev st mk ws'
  | .start _ => rfl
  | .make a b => by simp only [Ex.ev]; rw [ev_same st mk ws ws' h a, ev_same st mk ws ws' h b]
  | .turn k a => by simp only [Ex.ev]; rw [ev_same st mk ws ws' h a, h]
/-- **Blind.** Any comparison R of any two held things of any native run reads the same for words that turn alike. -/
theorem blind {H : Type} (st : Nat → H) (mk : H → H → H) (ws ws' : Nat → H → H) (h : ∀ k x, ws k x = ws' k x)
    (R : H → H → Bool) (a b : Ex) : R (a.ev st mk ws) (b.ev st mk ws) = R (a.ev st mk ws') (b.ev st mk ws') := by
  rw [ev_same st mk ws ws' h a, ev_same st mk ws ws' h b]

/-! ## Part 2: the chart of four in the linked world -/
/-- the usual form on two pairs (masks 0 to 15) -/
def B2 (u v : Nat) : Bool := xor (xor (u.testBit 0 && v.testBit 1) (u.testBit 1 && v.testBit 0)) (xor (u.testBit 2 && v.testBit 3) (u.testBit 3 && v.testBit 2))
/-- **1, 2, 7, 11 are all other to each other, and no nonempty part of them adds up to nothing.** -/
theorem chart : (B2 1 2 && B2 1 7 && B2 1 11 && B2 2 7 && B2 2 11 && B2 7 11) = true ∧
    (List.range 16).all (fun s => s == 0 || ((if s.testBit 0 then 1 else 0) ^^^ (if s.testBit 1 then 2 else 0) ^^^ (if s.testBit 2 then 7 else 0) ^^^ (if s.testBit 3 then 11 else 0)) != 0) = true := by decide
/-- are parents i and j other? the pairs {0,1} and {2,3} are always; the cross block is the pattern p (bits: 02, 03, 12, 13) -/
def oth (p i j : Nat) : Bool :=
  if i == j then false else if (i, j) == (0, 1) || (i, j) == (1, 0) || (i, j) == (2, 3) || (i, j) == (3, 2) then true
  else p.testBit ((if min i j == 0 then 0 else 2) + (if max i j == 2 then 0 else 1))
/-- the sign of moving the generators of t past those of s -/
def sgn (p s t : Nat) : Bool := (List.range 4).foldl (fun acc i => (List.range 4).foldl (fun acc j => xor acc (t.testBit i && s.testBit j && i < j && oth p i j)) acc) false
/-- an element: a list of (word, coefficient); `dense` adds up like words -/
abbrev E := List (Nat × Int)
def mulE (p : Nat) (a b : E) : E := a.foldr (fun (s, x) acc => b.foldr (fun (t, y) acc => (s ^^^ t, x * y * (if sgn p s t then -1 else 1)) :: acc) acc) []
def dense (a : E) : List Int := (List.range 16).map fun k => a.foldl (fun acc (m, c) => if m == k then acc + c else acc) 0
def mono (m : Nat) (c : Int) : E := [(m, c)]
def one : E := mono 0 1
def prodW (p : Nat) (w : List E) : E := w.foldl (mulE p) one
def neg (a : E) : E := a.map fun (m, c) => (m, -c)
def lift (i j : Nat) : E := [(2 ^ i, 1), (2 ^ j, 1)]
def e : E := lift 0 1
def f : E := lift 2 3
/-- W h W-reversed (4 times W h W⁻¹, the lifts squaring to 2) -/
def act (p : Nat) (w : List E) (h : E) : E := mulE p (mulE p (prodW p w) h) (prodW p w.reverse)
/-- all other: the chart -/
def X1 : Nat := 15
/-- a held thing: a signed word of the chart -/
abbrev Held := Bool × Fin 16
def toE (h : Held) : E := mono h.2.val (if h.1 then -1 else 1)
/-- read a signed word back -/
def ofE (a : E) : Held :=
  let d := dense a
  let k := ((List.range 16).find? (fun k => d.getD k 0 != 0)).getD 0
  (decide (d.getD k 0 < 0), ⟨k % 16, Nat.mod_lt _ (by decide)⟩)
def turnBy (w : List E) (h : Held) : Held := ofE (act X1 w (toE h))
/-- **The collision.** V = -U; each turns every held thing to a held thing (4 times it), and both turn all 32 alike. -/
theorem collision : dense (prodW X1 [e, f]) = dense (neg (prodW X1 [f, e])) ∧
    (∀ b : Bool, ∀ m : Fin 16, dense (act X1 [e, f] (toE (b, m))) = (dense (toE (turnBy [e, f] (b, m)))).map (4 * ·)) ∧
    (∀ b : Bool, ∀ m : Fin 16, turnBy [e, f] (b, m) = turnBy [f, e] (b, m)) := by decide
theorem same_turns : ∀ k (h : Held), (fun _ => turnBy [e, f]) k h = (fun (_ : Nat) => turnBy [f, e]) k h :=
  fun _ h => collision.2.2 h.1 h.2
/-- **No native reading.** However held things are started and made, whatever comparison is read: V = -U reads as V = U. -/
theorem no_native_reading (st : Nat → Held) (mk : Held → Held → Held) (R : Held → Held → Bool) (a b : Ex) :
    R (a.ev st mk fun _ => turnBy [e, f]) (b.ev st mk fun _ => turnBy [e, f]) = R (a.ev st mk fun _ => turnBy [f, e]) (b.ev st mk fun _ => turnBy [f, e]) :=
  blind st mk _ _ same_turns R a b
/-- 282's reading of the two turn results: "same", for every held thing -/
theorem says_same : ∀ b : Bool, ∀ m : Fin 16, (turnBy [e, f] (b, m) == turnBy [f, e] (b, m)) = true :=
  fun b m => by rw [collision.2.2 b m]; exact beq_self_eq_true _

/-! ## Part 3: the made things never carry the sign; the cross parents do -/
def g (i : Nat) : E := mono (2 ^ i) 1
/-- the made things of e and f, as words -/
def me : E := mono 3 1
def mf : E := mono 12 1
def crossSum (p : Nat) : Bool := xor (xor (p.testBit 0) (p.testBit 1)) (xor (p.testBit 2) (p.testBit 3))
/-- **Exclusive.** For all 16 cross patterns: if the lifts commute or anticommute, the cross sum is even, so the made things are
    silent and their two orders give the same word; and they anticommute just when the cross parents x1, x3 are other. -/
theorem exclusive : (List.range 16).all (fun p =>
    let ef := dense (mulE p e f); let fe := dense (mulE p f e); let nfe := dense (neg (mulE p f e))
    (!(ef == fe || ef == nfe)) || (!crossSum p && dense (mulE p me mf) == dense (mulE p mf me) && ((ef == nfe) == oth p 0 2))) = true := by decide
/-- the cross block all other (the chart): [x1, x3] against [x3, x1] is "opposite", and so is f e against e f -/
theorem parents_carry : dense (mulE X1 (g 0) (g 2)) = dense (neg (mulE X1 (g 2) (g 0))) ∧ dense (mulE X1 e f) = dense (neg (mulE X1 f e)) ∧ dense (mulE X1 me mf) = dense (mulE X1 mf me) := by decide
/-- the cross block all silent: both "same" -/
theorem silent_block : dense (mulE 0 (g 0) (g 2)) = dense (mulE 0 (g 2) (g 0)) ∧ dense (mulE 0 e f) = dense (mulE 0 f e) ∧ dense (mulE 0 me mf) = dense (mulE 0 mf me) := by decide

/-! ## Part 4: what is missing is the literal action -/
def nz (a : E) : Nat := ((dense a).filter (· != 0)).length
def addE (a b : E) : E := a ++ b
def subE (a b : E) : E := a ++ neg b
/-- **The literal action U h is four words, never a held thing; V h = -U h.** -/
theorem not_held : ∀ b : Bool, ∀ m : Fin 16, nz (mulE X1 (prodW X1 [e, f]) (toE (b, m))) = 4 ∧
    dense (mulE X1 (prodW X1 [f, e]) (toE (b, m))) = dense (neg (mulE X1 (prodW X1 [e, f]) (toE (b, m)))) := by decide
/-- **The two-sector control is same-or-opposite of U x and V x:** its outputs (U + V) x and (U - V) x; here only the second. -/
theorem two_sector : nz (addE (prodW X1 [e, f]) (prodW X1 [f, e])) = 0 ∧ nz (subE (prodW X1 [e, f]) (prodW X1 [f, e])) = 4 := by decide
#print axioms blind
#print axioms chart
#print axioms collision
#print axioms no_native_reading
#print axioms says_same
#print axioms exclusive
#print axioms parents_carry
#print axioms silent_block
#print axioms not_held
#print axioms two_sector
end SignOutcome
