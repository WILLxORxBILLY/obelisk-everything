/-! Chain steps 44–47: the firing gap, forced as far as the comparison allows. Dec 24.
Profiles of k other pairs: bits (x1 z1 … xk zk), vectors 0 .. 4^k − 1. -/
def Bk (k a b : Nat) : Bool := (List.range k).foldl (fun acc i =>
  xor acc (xor (a.testBit (2*i) && b.testBit (2*i+1)) (a.testBit (2*i+1) && b.testBit (2*i)))) false
def turn (k a x : Nat) : Nat := if Bk k a x then x ^^^ a else x
def nz (k : Nat) : List Nat := (List.range (4^k)).drop 1

/-! STEP 44. The crossing law is name-independence. Relabelling by a turn T_a carries the turn by q
to the turn by T_a q: T_a ∘ T_q ∘ T_a = T_{T_a q}, as maps, for all a, q. So the rule "turn by q"
commutes with every relabelling the comparison allows, and a firing bit e(q) that is also
name-independent must be constant on orbits. -/
#eval [1, 2, 3].map fun k => (nz k).all fun a => (nz k).all fun q => (List.range (4^k)).all fun x =>
  turn k a (turn k q (turn k a x)) == turn k (turn k a q) x

/-- orbit of v under the maps in gens -/
def orbit (gens : List (Nat → Nat)) (v : Nat) : List Nat :=
  let rec go (fuel : Nat) (o : List Nat) : List Nat :=
    match fuel with
    | 0 => o
    | f + 1 => let o' := (o ++ o.flatMap fun x => gens.map (· x)).eraseDups
               if o'.length == o.length then o else go f o'
  go 70 [v]

/-! STEP 45. So the firing freedom is one bit. The turns act transitively on nonzero profiles
(one orbit), in 1, 2 and 3 pairs. A name-independent e is therefore constant: either no turn
ever fires, or every enabled turn can. Per-actor freedom (2^(4^k − 1) menus) collapses to one
global bit: whether anything happens. -/
#eval [1, 2, 3].map fun k => (orbit ((nz k).map (turn k)) 1).length == 4^k - 1

/-! STEP 46. No name-independent rule can choose which enabled actor fires. At a nonzero target x
the enabled actors are A(x) = {a : B(a, x) = 1}, 2^(2k − 1) of them. The turns that fix x
(by actors silent to x) already act transitively on A(x). So every relabelling-invariant choice
must treat all of A(x) alike: no deterministic choice exists, and the only invariant weighting is
uniform, 1/|A(x)|. Checked for every nonzero x in 1, 2 and 3 pairs. -/
def enabled (k x : Nat) : List Nat := (nz k).filter fun a => Bk k a x
def fixers (k x : Nat) : List (Nat → Nat) := ((nz k).filter fun b => !Bk k b x).map (turn k)
#eval [1, 2, 3].map fun k => (nz k).all fun x =>
  let A := enabled k x
  A.length == 2^(2*k - 1) &&
  (fixers k x).all (fun g => g x == x) &&
  (orbit (fixers k x) A.head!).mergeSort (· ≤ ·) == A.mergeSort (· ≤ ·)

/-! STEP 47. A record that breaks the symmetry can force a choice, and only then. Fix one marked
profile m as part of the record (a supplied reference). The turns fixing both x and m split A(x)
into orbits; a deterministic choice is forced exactly where some orbit is a single actor.
Count, over all x, m in 2 pairs, how often the mark leaves a unique invariant choice. -/
def fixers2 (k x m : Nat) : List (Nat → Nat) :=
  ((nz k).filter fun b => !Bk k b x && !Bk k b m).map (turn k)
def singletonOrbits (k x m : Nat) : Nat :=
  let A := enabled k x
  (A.filter fun a => ((orbit (fixers2 k x m) a).filter A.contains).length == 1).length
#eval ((nz 2).flatMap fun x => (nz 2).map fun m => singletonOrbits 2 x m).foldl
  (fun (h : List (Nat × Nat)) c => match h.find? (·.1 == c) with
    | some _ => h.map fun (v, n) => if v == c then (v, n + 1) else (v, n)
    | none => h ++ [(c, 1)]) []

def singles (k x m : Nat) : List Nat :=
  let A := enabled k x
  A.filter fun a => ((orbit (fixers2 k x m) a).filter A.contains).length == 1
-- when the mark is enabled-compatible (B(m,x) = 1) the two fixed actors are m and m ⊕ x; otherwise none
#eval (nz 2).all fun x => (nz 2).all fun m =>
  if Bk 2 m x then (singles 2 x m).mergeSort (· ≤ ·) == [m, m ^^^ x].mergeSort (· ≤ ·) else singles 2 x m == []
-- two marks: the turns fixing x, m1 and m2
def fixers3 (k x m1 m2 : Nat) : List (Nat → Nat) :=
  ((nz k).filter fun b => !Bk k b x && !Bk k b m1 && !Bk k b m2).map (turn k)
def singles3 (k x m1 m2 : Nat) : Nat :=
  let A := enabled k x
  (A.filter fun a => ((orbit (fixers3 k x m1 m2) a).filter A.contains).length == 1).length
#eval ((nz 2).flatMap fun x => (nz 2).flatMap fun m1 => (nz 2).map fun m2 => singles3 2 x m1 m2).foldl
  (fun (h : List (Nat × Nat)) c => match h.find? (·.1 == c) with
    | some _ => h.map fun (v, n) => if v == c then (v, n + 1) else (v, n)
    | none => h ++ [(c, 1)]) []

/-! STEP 47b. Why the count is always even. Every turn that fixes x (by an actor silent to x)
commutes with a ↦ a ⊕ x, and a ↦ a ⊕ x maps A(x) to itself. So whatever profiles are marked,
if a is fixed by all the turns that fix the marks and x, so is a ⊕ x = T_x(a). A record made of
profiles can never single out one actor: one bit, which of a and T_x(a), is always left. -/
#eval [1, 2, 3].map fun k => (nz k).all fun x => (nz k).all fun b => Bk k b x ||
  (List.range (4^k)).all fun a => turn k b (a ^^^ x) == turn k b a ^^^ x
#eval [1, 2, 3].map fun k => (nz k).all fun x => (enabled k x).all fun a => Bk k (a ^^^ x) x && turn k x a == a ^^^ x
