/-
UnmadeSign.lean -- where the literal sign lives. Lean 4.15.0 core only. No `sorry`. No imports.
Agent-written, Jan 1, 2027 (Maldacena session). Step 256. The last signed question (steps 244 and 252): can any native
operation give the literal action? A word of contacts is a sum of terms: one parent from each call, multiplied in order.
A term is made if each step joins the product so far to the next parent and the two are other: that is what acts do.
1. `act_never_nothing`, `made_never_nothing` (any alternating form: a thing is silent to itself): an act never makes a thing
   that means nothing, so no made term is a scalar.
2. The relative sign of two words U, V with one signed action is the scalar of the loop word (V, then U backwards). So every
   term that carries it is unmade: a thing with itself, or two silent things. Decided here for
   `repeat_twins` (e e: the acts make exactly the twins [x1, x2], [x2, x1], which cancel; the value is the squares, +2 or -2),
   `chart_loop` (e f against f e on the chart: scalar -4 from unmade terms, the made ones cancel),
   `braid_loop` (e f e against f e f: -8), `holonomy_loop` (step 236's triangle: -16 and +16).
-/
namespace UnmadeSign
set_option maxRecDepth 400000

/-! ## 1. Any world: an act never makes nothing -/
theorem xor_zero {a b : Nat} (h : a ^^^ b = 0) : a = b := by
  apply Nat.eq_of_testBit_eq; intro i
  have := congrArg (fun n => n.testBit i) h; simp only [Nat.testBit_xor, Nat.zero_testBit] at this
  revert this; cases a.testBit i <;> cases b.testBit i <;> simp
/-- **Two things that are other never make nothing** (the form is alternating: a thing is silent to itself). -/
theorem act_never_nothing (Bf : Nat → Nat → Bool) (alt : ∀ u, Bf u u = false) {u v : Nat} (h : Bf u v = true) : u ^^^ v ≠ 0 := by
  intro h0; rw [xor_zero h0, alt] at h; exact Bool.false_ne_true h
/-- a term from the product so far: made if every step joins two that are other -/
def madeT (Bf : Nat → Nat → Bool) : Nat → List Nat → Bool
  | _, [] => true
  | acc, p :: ps => Bf acc p && madeT Bf (acc ^^^ p) ps
def made (Bf : Nat → Nat → Bool) : List Nat → Bool | [] => false | p :: ps => madeT Bf p ps
def meanT (ps : List Nat) : Nat := ps.foldl (· ^^^ ·) 0
theorem madeT_ne (Bf : Nat → Nat → Bool) (alt : ∀ u, Bf u u = false) :
    ∀ (ps : List Nat) (acc : Nat), acc ≠ 0 → madeT Bf acc ps = true → ps.foldl (· ^^^ ·) acc ≠ 0
  | [], _, h, _ => h
  | p :: ps, acc, _, hm => by
    simp only [madeT, Bool.and_eq_true] at hm
    exact madeT_ne Bf alt ps (acc ^^^ p) (act_never_nothing Bf alt hm.1) hm.2
/-- **A made term never means nothing.** So the scalar part of any word is carried only by terms that no act makes. -/
theorem made_never_nothing (Bf : Nat → Nat → Bool) (alt : ∀ u, Bf u u = false) (ps : List Nat) (h0 : ∀ p ∈ ps, p ≠ 0)
    (hm : made Bf ps = true) : meanT ps ≠ 0 := by
  cases ps with
  | nil => simp [made] at hm
  | cons p ps => simp only [meanT, List.foldl, Nat.zero_xor]; exact madeT_ne Bf alt ps p (h0 p (List.mem_cons_self p ps)) hm

/-! ## 2. The loops, decided -/
/-- the form of a commutation table `oth` on masks of n parents -/
def form (n : Nat) (oth : Nat → Nat → Bool) (u v : Nat) : Bool :=
  (List.range n).foldl (fun acc i => (List.range n).foldl (fun acc j => xor acc (u.testBit i && v.testBit j && oth i j)) acc) false
/-- sign of g_s g_t, parents in increasing order, squares sq -/
def sgn (n : Nat) (oth : Nat → Nat → Bool) (sq : Bool) (s t : Nat) : Bool :=
  xor ((List.range n).foldl (fun acc i => (List.range n).foldl (fun acc j => xor acc (t.testBit i && s.testBit j && i < j && oth i j)) acc) false)
      (sq && (List.range n).foldl (fun acc i => xor acc (s.testBit i && t.testBit i)) false)
/-- a call: its parents as masks with coefficients -/
abbrev Call := List (Nat × Int)
/-- the terms of a word: (parents in order, coefficient) -/
def terms : List Call → List (List Nat × Int)
  | [] => [([], 1)]
  | c :: w => c.foldr (fun (p, a) acc => (terms w).foldr (fun (ps, b) acc => (p :: ps, a * b) :: acc) acc) []
/-- the value of a term: (mask, signed coefficient) -/
def val (n : Nat) (oth : Nat → Nat → Bool) (sq : Bool) (ps : List Nat) (c : Int) : Nat × Int :=
  ps.foldl (fun (m, k) p => (m ^^^ p, if sgn n oth sq m p then -k else k)) (0, c)
/-- the scalar part carried by made and by unmade terms, and the number of made terms that mean nothing -/
def split (n : Nat) (oth : Nat → Nat → Bool) (sq : Bool) (w : List Call) : Int × Int × Nat :=
  (terms w).foldl (fun (sm, su, k) (ps, c) => let (m, v) := val n oth sq ps c; let mk := made (form n oth) ps
    (if mk && m == 0 then sm + v else sm, if !mk && m == 0 then su + v else su, if mk && m == 0 then k + 1 else k)) (0, 0, 0)
/-- the sum of the made terms, by mask -/
def madeSum (n : Nat) (oth : Nat → Nat → Bool) (sq : Bool) (w : List Call) : List Int :=
  (List.range (2 ^ n)).map fun k => (terms w).foldl (fun acc (ps, c) => let (m, v) := val n oth sq ps c
    if made (form n oth) ps && m == k then acc + v else acc) 0
def allOther (i j : Nat) : Bool := i != j
def e2 : Call := [(1, 1), (2, 1)]
/-- **A contact done twice.** Its acts make exactly two terms, the twins [x1, x2] and [x2, x1], which cancel. The value, +2 with
    squares +1 and -2 with squares -1, is carried by the unmade squares x1 x1 and x2 x2. -/
theorem repeat_twins : ((terms [e2, e2]).filter fun (ps, _) => made (form 2 allOther) ps).map Prod.fst = [[1, 2], [2, 1]] ∧
    madeSum 2 allOther false [e2, e2] = [0, 0, 0, 0] ∧ split 2 allOther false [e2, e2] = (0, 2, 0) ∧ split 2 allOther true [e2, e2] = (0, -2, 0) := by decide
def ce : Call := [(1, 1), (2, 1)]
def cf : Call := [(4, 1), (8, 1)]
/-- **The chart pair's loop** (f e, then e f backwards: f e f e): scalar -4 = -1 times 4, all from unmade terms; the made terms cancel. -/
theorem chart_loop : split 4 allOther false [cf, ce, cf, ce] = (0, -4, 0) ∧ madeSum 4 allOther false [cf, ce, cf, ce] = List.replicate 16 0 := by decide
def be : Call := [(1, 1), (2, 1)]
def bf : Call := [(2, 1), (4, 1)]
/-- **The braid loop** (f e f, then e f e backwards): scalar -8 = -1 times 8, all from unmade terms. -/
theorem braid_loop : (split 3 allOther false [bf, be, bf, be, bf, be]).2.2 = 0 ∧ (split 3 allOther false [bf, be, bf, be, bf, be]).1 = 0 ∧
    (split 3 allOther false [bf, be, bf, be, bf, be]).2.1 = -8 := by decide
def t0 : Call := [(1, 1), (2, 1)]
def t1 : Call := [(2, 1), (4, 1)]
def t2 : Call := [(1, 1), (4, 1)]
def t2' : Call := [(1, 1), (4, -1)]
/-- **The holonomy loop** (step 236: W2 = e2 e0 e1 e0, then W1 = e0 e1 e0 e2 backwards): scalar -16 with e2 = x + z and +16 with
    e2 = x - z, all from unmade terms. -/
theorem holonomy_loop : split 3 allOther false [t2, t0, t1, t0, t2, t0, t1, t0] = (0, -16, 0) ∧
    split 3 allOther false [t2', t0, t1, t0, t2', t0, t1, t0] = (0, 16, 0) := by decide
theorem alt_forms : (List.range 16).all (fun u => !form 4 allOther u u) = true ∧ (List.range 8).all (fun u => !form 3 allOther u u) = true := by decide
#print axioms act_never_nothing
#print axioms made_never_nothing
#print axioms repeat_twins
#print axioms chart_loop
#print axioms braid_loop
#print axioms holonomy_loop
#print axioms alt_forms
end UnmadeSign
