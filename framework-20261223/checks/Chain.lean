/-! The chain, checked step by step (framework session, Dec 24). Lean 4 core, no Mathlib. -/

/-! STEP 1 (settles C3). One other pair → the four distinctions.
The smallest otherness: two points, other to each other (D = [[0,1],[1,0]]).
Its profile space is V = GF(2)² with B((a,b),(c,d)) = a·d ⊕ b·c.
Name the four profiles by the FourStates rails: is = 10, isnot = 01, both = 11, neither = 00. -/
abbrev V := Bool × Bool
def B (p q : V) : Bool := xor (p.1 && q.2) (p.2 && q.1)
def isP : V := (true,false)
def isnotP : V := (false,true)
def bothP : V := (true,true)
def neitherP : V := (false,false)
theorem alternating : ∀ a b : Bool, B (a,b) (a,b) = false := by decide
theorem symmetric : ∀ a b c d : Bool, B (a,b) (c,d) = B (c,d) (a,b) := by decide
theorem nondegenerate : ∀ a b : Bool, (a,b) ≠ neitherP → ∃ c d : Bool, B (a,b) (c,d) = true := by decide
-- is, isnot, both are pairwise other; neither is silent to all: the register's D on the profiles.
theorem three_other : B isP isnotP && B isP bothP && B isnotP bothP = true := by decide
theorem neither_silent : ∀ a b : Bool, B neitherP (a,b) = false := by decide
-- The swap s of the two points (the "other") is a duality: it preserves B,
-- exchanges is and isnot, fixes both and neither.
def s (p : V) : V := (p.2, p.1)
theorem s_preserves : ∀ a b c d : Bool, B (s (a,b)) (s (c,d)) = B (a,b) (c,d) := by decide
theorem s_action : s isP = isnotP ∧ s bothP = bothP ∧ s neitherP = neitherP := by decide

/-! STEP 2 (settles C1). The constant. Self-comparison gives 0 for free.
The constant 1 = r ⊕ s r: a separating question compared with its own swap.
In general the all-ones row is in the XOR span of K_n's rows iff n is even;
the basic pair is K_2. -/
def xr (p q : V) : V := (xor p.1 q.1, xor p.2 q.2)
theorem zero_free : ∀ a b : Bool, xr (a,b) (a,b) = neitherP := by decide
theorem one_from_swap : xr isP (s isP) = bothP ∧ xr isnotP (s isnotP) = bothP := by decide
def rowK (n i : Nat) : Nat := (2^n - 1) ^^^ (2^i)
def spanHasOnes (n : Nat) : Bool :=
  (List.range (2^n)).any fun m => ((List.range n).foldl (fun acc i => if m.testBit i then acc ^^^ rowK n i else acc) 0) == 2^n - 1
#eval (List.range 9).drop 2 |>.map fun n => (n, spanHasOnes n)

/-! STEP 3 (settles C5). Crossing = AND. The comparison B is built from AND,
and AND is recovered from B: AND(u,v) = B((u,0),(0,v)).
The turn T_a x = x ⊕ B(a,x)·a obeys the crossing (braid) law T_a T_x = T_{T_a x} T_a. -/
theorem and_from_B : ∀ u v : Bool, B (u,false) (false,v) = (u && v) := by decide
def T (a x : V) : V := if B a x then xr x a else x
theorem crossing_law : ∀ a1 a2 x1 x2 y1 y2 : Bool,
    T (a1,a2) (T (x1,x2) (y1,y2)) = T (T (a1,a2) (x1,x2)) (T (a1,a2) (y1,y2)) := by decide

/-! STEP 4 (settles C6). Charge = otherness on the rails.
In numeric chart labels is=0, neither=1, isnot=2, both=3, fusion is a ⊕ b ⊕ 1.
It is exactly XOR of rails, with unit neither. -/
def rail : Fin 4 → V
  | 0 => isP | 1 => neitherP | 2 => isnotP | 3 => bothP
def fuse (a b : Fin 4) : Fin 4 := ⟨(a.val ^^^ b.val ^^^ 1) % 4, Nat.mod_lt _ (by decide)⟩
theorem fusion_is_xor : ∀ a b : Fin 4, rail (fuse a b) = xr (rail a) (rail b) := by decide

/-! STEP 5 (settles C2). The four Force answers are the four distinctions.
Force of a question over a finite set of worlds returns the rail
(can it answer 1?, can it answer 0?). So is = forced true, isnot = forced false,
both = free, neither = no world. Pooling worlds is OR of rails (join). -/
def force (W : List Bool) : V := (W.any (· == true), W.any (· == false))
theorem force_names : force [true] = isP ∧ force [false] = isnotP ∧ force [true,false] = bothP ∧ force [] = neitherP := by decide
theorem force_pool : ∀ W1 W2 : List Bool, force (W1 ++ W2) = ((force W1).1 || (force W2).1, (force W1).2 || (force W2).2) := by
  intro W1 W2; simp [force, List.any_append]

/-! STEP 6 (settles C7). The turn's form is forced; its firing is free.
Admissible-operations theorem: for a controller q and outputs on active targets,
"no new witness" and "positive comparisons survive" leave exactly two maps:
the identity and the turn. Checked by exhaustive search in dimension 2 and 4. -/
def Bn (a b : Nat) : Bool :=  -- symplectic form on 2 pairs: bits (x1 z1 x2 z2) = bits 0..3
  let ax := a &&& 5; let az := (a >>> 1) &&& 5; let bx := b &&& 5; let bz := (b >>> 1) &&& 5
  (List.range 4).foldl (fun acc i => xor acc (((ax &&& bz) ^^^ (az &&& bx)).testBit i)) false
def admissible (dim : Nat) (q : Nat) : Nat :=
  let N := 2^dim
  let Bd := fun a b => if dim == 2 then B (a.testBit 0, a.testBit 1) (b.testBit 0, b.testBit 1) else Bn a b
  let targets := (List.range N).filter (· != 0)
  let probes := List.range N
  -- test 1: every probe silent on q and x is silent on F x
  let ok1 := fun x u => probes.all fun a => !( !Bd a q && !Bd a x) || !Bd a u
  -- backtracking over targets with test 2 against earlier assignments
  let rec go (ts : List Nat) (acc : List (Nat × Nat)) : Nat :=
    match ts with
    | [] => 1
    | x :: rest => (List.range N).foldl (fun c u =>
        if ok1 x u && acc.all (fun (y, v) => !Bd x y || Bd u v) && (!Bd x x || Bd u u)
        then c + go rest ((x, u) :: acc) else c) 0
  go targets []
#eval ((List.range 4).drop 1).map (admissible 2)     -- expect 2 2 2
#eval ((List.range 16).drop 1).map (admissible 4)    -- expect fifteen 2s

/-! STEP 5b (C2, exact). F16 reads a label as a ROW (its question's values on two points).
Its status is the image of the row: is (0,1) and isn't (1,0) both go to "free",
both (1,1) to forced true, neither (0,0) to forced false. This is F16's table. -/
theorem f16_image : force [false,true] = bothP ∧ force [true,false] = bothP ∧
    force [true,true] = isP ∧ force [false,false] = isnotP := by decide
