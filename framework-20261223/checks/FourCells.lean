/-! # Two crossing areas that are not silent: four cells, and the 3-4-5 model

Agent-written, Dec 26, 2026. Lean 4.15.0 core only, by kernel evaluation (`decide +kernel`).

Four cells, one at each vertex. The code is every state that does not change when all four cells make the
same turn. `u` pairs the cells as 12|34 and `v` pairs them as 23|41; each pair is |01⟩ - |10⟩. All numbers
are integers, so nothing is rounded. Cell 1 is the top bit of the index. -/
namespace FourCells
abbrev Vec := List Int
def at' (f : Vec) (i : Nat) : Int := f.getD i 0
def bit (i c : Nat) : Nat := (i / 2 ^ (4 - c)) % 2
def pair (a b : Nat) : Int := if a == 0 && b == 1 then 1 else if a == 1 && b == 0 then -1 else 0
def u : Vec := (List.range 16).map fun i => pair (bit i 1) (bit i 2) * pair (bit i 3) (bit i 4)
def v : Vec := (List.range 16).map fun i => pair (bit i 2) (bit i 3) * pair (bit i 4) (bit i 1)
def code : List Vec := [u, v]

def sumL (l : List Int) : Int := l.foldl (· + ·) 0
/-- sum over the four cells of the word X, and of the word Z -/
def allX (f : Vec) : Vec := (List.range 16).map fun i => sumL ([1, 2, 4, 8].map fun m => at' f (i ^^^ m))
def allZ (f : Vec) : Vec := (List.range 16).map fun i =>
  sumL ([1, 2, 3, 4].map fun c => if bit i c == 0 then 1 else -1) * at' f i
def zero (f : Vec) : Bool := f.all (· == 0)
/-- **The shared rule.** The X words add to zero on the code, and so do the Z words. So the shared turns by X
and by Z change nothing. -/
theorem shared_rule : (code.all fun f => zero (allX f) && zero (allZ f)) = true := by decide +kernel

/-- rows mod 5, by elimination -/
def lead (r : List Nat) : Nat := (r.takeWhile (· == 0)).length
def red (b r : List Nat) : List Nat :=
  let c := r.getD (lead b) 0
  let q := (5 - c * [0, 1, 3, 2, 4].getD (b.getD (lead b) 0) 0 % 5) % 5
  List.zipWith (fun x y => (x + q * y) % 5) r b
def rank5 (rows : List (List Nat)) : Nat := (rows.foldl (fun bs r =>
  let w := bs.foldl (fun r b => red b r) r; if w.all (· == 0) then bs else bs ++ [w]) []).length
def unit (j : Nat) : Vec := (List.range 16).map fun i => if i == j then 1 else 0
def mod5 (f : Vec) : List Nat := f.map fun x => (x % 5).toNat
/-- **The code has no other states.** The rule leaves at most 16 - 14 = 2 dimensions (rank mod 5 is at most
the true rank), and `u, v` are independent. -/
theorem code_is_all : rank5 ((List.range 16).map fun j => mod5 (allX (unit j) ++ allZ (unit j))) = 14 ∧
    rank5 (code.map mod5) = 2 := by decide +kernel

/-- exchange the contents of cells `a` and `b` -/
def swapIx (a b i : Nat) : Nat :=
  if bit i a == bit i b then i else i ^^^ (2 ^ (4 - a) + 2 ^ (4 - b))
def swap (a b : Nat) (f : Vec) : Vec := (List.range 16).map fun i => at' f (swapIx a b i)
def addV (f g : Vec) : Vec := List.zipWith (· + ·) f g

/-- the same reading from both sides of each of the three crossing cuts -/
theorem both_sides_read : (code.all fun f =>
    swap 1 2 f == swap 3 4 f && swap 1 3 f == swap 2 4 f && swap 1 4 f == swap 2 3 f) = true := by
  decide +kernel
/-- **The crossing readings are not silent.** -/
theorem crossing_not_silent : swap 1 2 (swap 1 4 u) ≠ swap 1 4 (swap 1 2 u) := by decide +kernel
/-- the three readings add to zero, and each squares to 1: three directions 120 degrees apart -/
theorem triangle_222 : (code.all fun f =>
    zero (addV (swap 1 2 f) (addV (swap 1 3 f) (swap 1 4 f))) &&
    swap 1 2 (swap 1 2 f) == f && swap 1 4 (swap 1 4 f) == f &&
    zero (addV (addV (swap 1 2 (swap 1 4 f)) (swap 1 4 (swap 1 2 f))) f)) = true := by decide +kernel

/-! ## Exact recovery on every cut
`rho a b f g` is what cells `a, b` keep of |f⟩⟨g|. It is always a mix of two fixed blocks: the pair
|01⟩ - |10⟩ (size 1) and everything symmetric (size 3), each with equal weights. The other side gives the
same two numbers. So both sides read which block, neither reads more, and the area is log₂ 1 or log₂ 3. -/
def put (a b p r : Nat) : Nat :=
  let rest := [1, 2, 3, 4].filter fun c => c != a && c != b
  (p / 2) * 2 ^ (4 - a) + (p % 2) * 2 ^ (4 - b) + (r / 2) * 2 ^ (4 - rest.getD 0 0) + (r % 2) * 2 ^ (4 - rest.getD 1 0)
def rho (a b : Nat) (f g : Vec) (p q : Nat) : Int :=
  sumL ((List.range 4).map fun r => at' f (put a b p r) * at' g (put a b q r))
def S0 (p q : Nat) : Int := pair (p / 2) (p % 2) * pair (q / 2) (q % 2)
def S1 (p q : Nat) : Int := (if p == q then 2 else 0) - S0 p q
def tr (M N : Nat → Nat → Int) : Int :=
  sumL ((List.range 4).map fun p => sumL ((List.range 4).map fun q => M p q * N q p))
theorem two_blocks : ([(1, 2), (3, 4), (1, 3), (2, 4), (1, 4), (2, 3)].all fun c =>
    code.all fun f => code.all fun g => (List.range 4).all fun p => (List.range 4).all fun q =>
      12 * rho c.1 c.2 f g p q ==
        3 * tr (rho c.1 c.2 f g) S0 * S0 p q + tr (rho c.1 c.2 f g) S1 * S1 p q) = true := by decide +kernel
theorem same_blocks : ([((1, 2), (3, 4)), ((1, 3), (2, 4)), ((1, 4), (2, 3))].all fun c =>
    code.all fun f => code.all fun g =>
      tr (rho c.1.1 c.1.2 f g) S0 == tr (rho c.2.1 c.2.2 f g) S0 &&
      tr (rho c.1.1 c.1.2 f g) S1 == tr (rho c.2.1 c.2.2 f g) S1) = true := by decide +kernel
/-- a single cell is always evenly mixed, so the other three recover everything -/
def one (a : Nat) (f g : Vec) (p q : Nat) : Int :=
  sumL (((List.range 16).filter fun i => bit i a == 0).map fun i =>
    at' f (i + p * 2 ^ (4 - a)) * at' g (i + q * 2 ^ (4 - a)))
theorem single_cell : ([1, 2, 3, 4].all fun a => code.all fun f => code.all fun g =>
    one a f g 0 1 == 0 && one a f g 1 0 == 0 && one a f g 0 0 == one a f g 1 1) = true := by decide +kernel

/-! ## The 3-4-5 model
Ten cells: 1, 2, 4 and 3 at the four vertices, each vertex kept symmetric (2, 3, 5, 4 levels). A state is
listed by the number of 1s at each vertex: index ((b·3 + k₂)·5 + k₃)·4 + k₄. -/
def m (w : Nat) : Nat := [1, 2, 4, 3].getD w 0
def step (w : Nat) : Nat := [60, 20, 4, 1].getD w 0
def lev (i w : Nat) : Nat := (i / step w) % (m w + 1)
def rows : List Nat := List.range 120
def allX' (f : Vec) : Vec := rows.map fun i => sumL ((List.range 4).map fun w =>
  (if lev i w == 0 then 0 else (lev i w : Int) * at' f (i - step w)) +
  (if lev i w == m w then 0 else ((m w - lev i w : Nat) : Int) * at' f (i + step w)))
def allZ' (f : Vec) : Vec := rows.map fun i =>
  (10 - 2 * ((lev i 0 + lev i 1 + lev i 2 + lev i 3 : Nat) : Int)) * at' f i
/-- twice the reading `K` of cell 1 with vertex `w`: 2 × (sum of exchanges) + 1 - (cells at `w`) -/
def K (w : Nat) (f : Vec) : Vec := rows.map fun i =>
  let b := lev i 0; let k := lev i w; let o := i - b * 60 - k * step w
  2 * ((if k == 0 then 0 else (k : Int) * at' f (o + 60 + (k - 1 + b) * step w)) +
       (if k == m w then 0 else ((m w - k : Nat) : Int) * at' f (o + (k + b) * step w)))
    + (1 - (m w : Int)) * at' f i
def smul (c : Int) (f : Vec) : Vec := f.map (c * ·)
def p' : Vec := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -3, 0, 0, 2, 0, 0, -3,
  0, 0, 12, 0, 0, 0, 0, 0, 0, 24, 0, 0, -6, 0, 0, 4, 0, 0, -6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  6, 0, 0, -4, 0, 0, 6, 0, 0, -24, 0, 0, 0, 0, 0, 0, -12, 0, 0, 3, 0, 0, -2, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def q' : Vec := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -3, 0, 0, 3, 0, 0, -6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -3,
  0, 0, 18, 0, 0, 0, 0, 0, 0, 18, 0, 0, -6, 0, 0, 5, 0, 0, -9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  9, 0, 0, -5, 0, 0, 6, 0, 0, -18, 0, 0, 0, 0, 0, 0, -18, 0, 0, 3, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 6, 0, 0, -3, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def code' : List Vec := [p', q']
theorem shared_rule_345 : (code'.all fun f => zero (allX' f) && zero (allZ' f)) = true := by decide +kernel
/-- **A right angle.** The readings square to 3², 5², 4², add to zero, and the first and third are "other":
the products in the two orders differ exactly by a sign. -/
theorem three_four_five : (code'.all fun f =>
    zero (addV (K 1 f) (addV (K 2 f) (K 3 f))) &&
    K 1 (K 1 f) == smul 9 f && K 2 (K 2 f) == smul 25 f && K 3 (K 3 f) == smul 16 f &&
    K 1 (K 3 f) == smul (-1) (K 3 (K 1 f)) && !zero (K 1 (K 3 f))) = true := by decide +kernel
end FourCells
#print axioms FourCells.shared_rule
#print axioms FourCells.code_is_all
#print axioms FourCells.both_sides_read
#print axioms FourCells.crossing_not_silent
#print axioms FourCells.triangle_222
#print axioms FourCells.two_blocks
#print axioms FourCells.same_blocks
#print axioms FourCells.single_cell
#print axioms FourCells.shared_rule_345
#print axioms FourCells.three_four_five
