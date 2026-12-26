/-! # The smallest code whose area depends on the state, in integer counts

Agent-written, Dec 26, 2026. Lean 4.15.0 core only, by kernel evaluation (`decide +kernel`).

Cells 1 and 2 carry the shared question: cell 1 on side A, cell 2 on side B. Cells 3 (side A) and
4 (side B) start sharp. A state is a list of 16 integer net counts, one for each row `c₁c₂c₃c₄`
(row number `8c₁ + 4c₂ + 2c₃ + c₄`). `Jb` moves cells 3 and 4 together and squares to −1. `zJ` is the
same move with its sign set by the shared question. A pool with counts (p, q) is `p·ψ + q·J ψ`. -/
namespace PoolCode
abbrev St := List Int
def rows : List Nat := List.range 16
def at' (ψ : St) (r : Nat) : Int := ψ.getD r 0
def ket (r : Nat) : St := rows.map fun s => if s == r then 1 else 0
def Jb (ψ : St) : St := rows.map fun r => (if r.testBit 0 then 1 else -1) * at' ψ (r ^^^ 3)
def Zq (ψ : St) : St := rows.map fun r => (if r.testBit 3 then -1 else 1) * at' ψ r
def Zq2 (ψ : St) : St := rows.map fun r => (if r.testBit 2 then -1 else 1) * at' ψ r
def zJ (ψ : St) : St := Zq (Jb ψ)
def pool (p q : Int) (f : St → St) (ψ : St) : St := List.zipWith (fun a b => p * a + q * b) ψ (f ψ)
/-- the start: the shared question set to `k` on both sides, cells 3 and 4 sharp -/
def start (k : Nat) : St := ket (12 * k)
def norm2 (ψ : St) : Int := (ψ.map fun a => a * a).foldl (· + ·) 0
/-- side A's table of pooled products (cells 1 and 3): 4 × 4 integers, out of `norm2` -/
def tableA (ψ : St) : List (List Int) :=
  let e := fun (x b : Nat) => at' ψ (8 * (x / 2) + 4 * (b / 2) + 2 * (x % 2) + b % 2)
  (List.range 4).map fun x => (List.range 4).map fun y =>
    ((List.range 4).map fun b => e x b * e y b).foldl (· + ·) 0
def neg (ψ : St) : St := ψ.map (- ·)

/-- the moves are quarter turns: twice gives −1 -/
theorem quarter_turns : (rows.all fun r => Jb (Jb (ket r)) == neg (ket r) &&
    zJ (zJ (ket r)) == neg (ket r)) = true := by decide +kernel

/-- **One pool, any place:** the two blocks have the same counts, 4 and 1 out of 5. -/
theorem one_pool_same_area :
    tableA (pool 2 1 zJ (start 0)) = [[4,0,0,0],[0,1,0,0],[0,0,0,0],[0,0,0,0]] ∧
    tableA (pool 2 1 zJ (start 1)) = [[0,0,0,0],[0,0,0,0],[0,0,4,0],[0,0,0,1]] := by decide +kernel

/-- **Two turns:** both blocks end with no pair across the cut. -/
theorem two_turns_same_area :
    tableA (pool 1 1 zJ (pool 1 1 Jb (start 0))) = [[0,0,0,0],[0,4,0,0],[0,0,0,0],[0,0,0,0]] ∧
    tableA (pool 1 1 zJ (pool 1 1 Jb (start 1))) = [[0,0,0,0],[0,0,0,0],[0,0,4,0],[0,0,0,0]] := by
  decide +kernel

def word (k : Nat) : St := pool 2 1 zJ (pool 2 1 Jb (start k))

/-- **Two (2,1) pools: the area depends on the state.** Block 0 has counts 9 and 16 out of 25 across
the cut (0.9427 bits). Block 1 has a single 25 (0 bits). -/
theorem area_responds : tableA (word 0) = [[9,0,0,0],[0,16,0,0],[0,0,0,0],[0,0,0,0]] ∧
    tableA (word 1) = [[0,0,0,0],[0,0,0,0],[0,0,25,0],[0,0,0,0]] := by decide +kernel

/-- Both codewords have the same size, 25, and no overlap: the encoding loses nothing. -/
theorem same_size : norm2 (word 0) = 25 ∧ norm2 (word 1) = 25 ∧
    ((List.zipWith (· * ·) (word 0) (word 1)).foldl (· + ·) 0) = 0 := by decide +kernel

/-- Both sides can read the shared question, before and after: cell 1 on side A, cell 2 on side B. -/
theorem both_sides_read : Zq (word 0) = word 0 ∧ Zq2 (word 0) = word 0 ∧
    Zq (word 1) = neg (word 1) ∧ Zq2 (word 1) = neg (word 1) := by decide +kernel

/-- the ways to write `N = a² + b²` with `a ≤ b` -/
def ways (N : Nat) : List (Nat × Nat) :=
  ((List.range 6).flatMap fun a => (List.range 6).map fun b => (a, b)).filter
    fun x => decide (x.1 ≤ x.2) && x.1 * x.1 + x.2 * x.2 == N

/-- **25 is the smallest.** Two equal-size blocks can differ only if one number is a sum of two squares
in two ways. No number below 25 is; 25 = 0 + 25 = 9 + 16. -/
theorem first_response_is_25 :
    ((List.range 25).all fun N => decide ((ways N).length ≤ 1)) = true ∧ ways 25 = [(0, 5), (3, 4)] := by
  decide +kernel
end PoolCode
#print axioms PoolCode.quarter_turns
#print axioms PoolCode.one_pool_same_area
#print axioms PoolCode.two_turns_same_area
#print axioms PoolCode.area_responds
#print axioms PoolCode.same_size
#print axioms PoolCode.both_sides_read
#print axioms PoolCode.first_response_is_25
