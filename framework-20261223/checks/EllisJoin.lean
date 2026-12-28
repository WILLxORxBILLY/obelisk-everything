/-! # Three edges joined by one member. Lean 4.15.0, core only. Agent-written, Dec 26, 2026; explanations rewritten Dec 27.
Two charge planes with one member between them, the meaning a on both, have four profiles left over, up to that member: neither, J, X, Y
(step 68: this is a disclosure). J is charged; X and Y are uncharged; Y = J + X. Call this an *edge* (`.obl` word 03, `line`, is another thing: it joins two ports). A profile of an edge is written (j, x):
J = (1,0), X = (0,1), Y = (1,1). -/
namespace Join
abbrev W := Bool × Bool
def b1 (u v : W) : Bool := xor (u.1 && v.2) (u.2 && v.1)
/-- the charge of step 23, up to the member: true = charged -/
def q1 (u : W) : Bool := u.1 && !u.2
def add1 (u v : W) : W := (xor u.1 v.1, xor u.2 v.2)
/-- the four profiles of an edge, and also the four meanings of a plane -/
def all1 : List (Bool × Bool) := [(false,false), (true,false), (false,true), (true,true)]
theorem all1_is_all : ∀ a b : Bool, (a, b) ∈ all1 := by decide
/-- the two planes themselves: profiles that are silent to the member (a,a), up to that member -/
abbrev M := Bool × Bool
def bM (u v : M) : Bool := xor (u.1 && v.2) (u.2 && v.1)
def some (u : M) : Bool := u.1 || u.2
/-- read a profile (m, n) of the two planes as a profile of its edge: x = "is m other to a", j = "do m and n differ, up to the member" -/
def toEdge (m n : M) : W := (xor m.1 n.1, m.2)
/-- **two planes with one member are an edge** (step 68)**:** a = (1,0). Comparison, charge and fusion agree, and two profiles give the same profile
of the edge exactly when they differ by the member -/
theorem two_planes_with_one_member_is_an_edge : ∀ m ∈ all1, ∀ n ∈ all1, ∀ m' ∈ all1, ∀ n' ∈ all1,
    xor (bM m (true, false)) (bM n (true, false)) = false → xor (bM m' (true, false)) (bM n' (true, false)) = false →
    (xor (bM m m') (bM n n') = b1 (toEdge m n) (toEdge m' n')) ∧ (xor (some m) (some n) = q1 (toEdge m n)) ∧
    (toEdge m n = toEdge m' n' ↔ ((m, n) = (m', n') ∨ (m, n) = ((!m'.1, m'.2), (!n'.1, n'.2)))) := by decide

/-! ## Three edges -/
abbrev W3 := W × W × W
def B (u v : W3) : Bool := xor (b1 u.1 v.1) (xor (b1 u.2.1 v.2.1) (b1 u.2.2 v.2.2))
def q (u : W3) : Bool := xor (q1 u.1) (xor (q1 u.2.1) (q1 u.2.2))
def add (u v : W3) : W3 := (add1 u.1 v.1, add1 u.2.1 v.2.1, add1 u.2.2 v.2.2)
def o : W := (false, false)
def J : W := (true, false)
def X : W := (false, true)
def Y : W := (true, true)
def zero : W3 := (o, o, o)
/-- the joint member: X on all three edges -/
def g : W3 := (X, X, X)
def all3 : List W3 := all1.flatMap fun a => all1.flatMap fun b => all1.map fun c => (a, b, c)
/-- **1. There are 35 uncharged profiles on three edges, neither apart.** Eight of them treat the three edges alike: X or Y on each. -/
theorem thirty_five : (all3.filter fun w => w != zero && !q w).length = 35 := by decide
/-- the kind of a profile of an edge: neither, J, or uncharged -/
def kind (u : W) : Nat := if u = o then 0 else if u = J then 1 else 2
theorem all3_is_all : ∀ a b c d e f : Bool, ((a, b), (c, d), (e, f)) ∈ all3 := by decide
theorem alike_means_all_uncharged : ∀ w ∈ all3, w ≠ zero → q w = false → kind w.1 = kind w.2.1 → kind w.2.1 = kind w.2.2 →
    kind w.1 = 2 ∧ kind w.2.1 = 2 ∧ kind w.2.2 = 2 := by decide
theorem eight_alike : (all3.filter fun w => w != zero && !q w && kind w.1 == kind w.2.1 && kind w.2.1 == kind w.2.2).length = 8 := by decide
/-- moving the edges round, 1 to 2 to 3 to 1, leaves two of the eight alone: X on all, or Y on all -/
theorem moved_round : ∀ a ∈ all1, ∀ b ∈ all1, ∀ c ∈ all1, kind a = 2 → (a, b, c) = (b, c, a) → (a, b, c) = g ∨ (a, b, c) = (Y, Y, Y) := by decide
/-- the turn of one edge by its own step trades X and Y; so the eight are one, up to those turns -/
def turnJ (u : W) : W := if b1 u J then add1 u J else u
theorem the_eight_are_one : ∀ a ∈ all1, ∀ b ∈ all1, ∀ c ∈ all1, kind a = 2 → kind b = 2 → kind c = 2 →
    ((if a = Y then turnJ a else a), (if b = Y then turnJ b else b), (if c = Y then turnJ c else c)) = g := by decide

/-- **2.** Sums of J alone: only two of them together are uncharged, and that makes two edges one. -/
theorem steps_only_merge : ∀ a b c : Bool, let w : W3 := ((a, false), (b, false), (c, false));
    w ≠ zero → q w = false → (w = (J, J, o) ∨ w = (J, o, J) ∨ w = (o, J, J)) := by decide

/-- **3. With the joint member in the set, the three edges are two charge planes again:** 6 charged and 9 uncharged profiles, up to that member -/
def silent : List W3 := all3.filter fun w => !B w g
theorem again_two_planes : silent.length = 32 ∧ (silent.filter q).length = 2 * 6 ∧ (silent.filter fun w => !q w && w != zero && w != g).length = 2 * 9 := by decide
/-- the two planes are the two ways round: 1 to 2 to 3 to 1, and back -/
def round : Fin 3 → W3
  | 0 => (o, J, Y)
  | 1 => (Y, o, J)
  | 2 => (J, Y, o)
def back : Fin 3 → W3
  | 0 => (o, Y, J)
  | 1 => (J, o, Y)
  | 2 => (Y, J, o)
theorem two_ways_round :
    (∀ k, q (round k) = true ∧ B (round k) g = false ∧ q (back k) = true ∧ B (back k) g = false) ∧
    (∀ i k, i ≠ k → B (round i) (round k) = true ∧ B (back i) (back k) = true) ∧ (∀ i k, B (round i) (back k) = false) ∧
    (∀ w ∈ all3, q w = true → B w g = false →
      w ∈ [round 0, round 1, round 2, back 0, back 1, back 2] ∨ add w g ∈ [round 0, round 1, round 2, back 0, back 1, back 2]) := by decide
/-- **4.** X on two edges, with the joint member, gives X on the third. And X on edge k is the matched member of the two ways round. -/
theorem two_force_the_third : add (add (X, o, o) (o, X, o)) (o, o, X) = g := by decide
theorem x_is_the_matched_member : add (round 0) (back 0) = add (X, o, o) g ∧ add (round 1) (back 1) = add (o, X, o) g ∧ add (round 2) (back 2) = add (o, o, X) g := by decide
/-- **5. J on one edge is other to the joint member; J on two edges is silent to it.** -/
theorem one_step_undoes_it : B (J, o, o) g = true ∧ B (o, J, o) g = true ∧ B (o, o, J) g = true ∧
    B (J, J, o) g = false ∧ B (J, o, J) g = false ∧ B (o, J, J) g = false := by decide

/-- **5b. Two edges with nothing joining them are already two charge planes:** 6 charged profiles, in two halves of three. -/
theorem two_edges_are_two_planes : (all1.flatMap fun a => (all1.filter fun b => xor (q1 a) (q1 b)).map fun b => (a, b)) =
      [(o, J), (J, o), (J, X), (J, Y), (X, J), (Y, J)] ∧
    (∀ u ∈ [(J, o), (X, J), (Y, J)], ∀ v ∈ [(o, J), (J, X), (J, Y)], xor (b1 u.1 v.1) (b1 u.2 v.2) = false) ∧
    (∀ s ∈ [[(J, o), (X, J), (Y, J)], [(o, J), (J, X), (J, Y)]], ∀ u ∈ s, ∀ v ∈ s, u ≠ v → xor (b1 u.1 v.1) (b1 u.2 v.2) = true) := by decide

/-! ## 6. With d edges and the joint member on all of them: how many charged profiles are left, up to that member? -/
def BL : List W → List W → Bool
  | a :: s, b :: t => xor (b1 a b) (BL s t)
  | _, _ => false
def qL : List W → Bool
  | a :: s => xor (q1 a) (qL s)
  | [] => false
def allL : Nat → List (List W)
  | 0 => [[]]
  | n + 1 => all1.flatMap fun a => (allL n).map (a :: ·)
def chargedLeft (d : Nat) : Nat := ((allL d).filter fun w => qL w && !BL w (List.replicate d X)).length / 2
theorem only_three_gives_two_planes : chargedLeft 2 = 1 ∧ chargedLeft 3 = 6 ∧ chargedLeft 4 = 28 := by decide +kernel
end Join
#print axioms Join.two_planes_with_one_member_is_an_edge
#print axioms Join.alike_means_all_uncharged
#print axioms Join.two_ways_round
#print axioms Join.again_two_planes
#print axioms Join.only_three_gives_two_planes
