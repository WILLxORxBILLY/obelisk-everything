/-! # Step 67: "one share per menu" does not give Born's rule for words (framework session, Dec 26)
Lean 4.15.0 core, kernel checked. Exact Gaussian integers.
A sharp answer is a stabilizer projector; a menu is a basis of them. A share table obeying the premise
is p(s) = tr(ρ P_s) with tr ρ = 1; the premise asks only p(s) ≥ 0 (menus then add to 1 by themselves).
* `one_cell`: ρ = (I + X + Y + Z)/2 gives shares 0 or 1 on all six answers, but is not a quantum state.
* `two_cells`: ρ = (I + ½(XI+YI+ZI+IX+IY+IZ) + XX + YZ + ZY)/4 gives a share ≥ 0 on all 60 sharp answers,
  each one-cell part is a quantum state, and still u†ρu < 0 for u = (−2−i, −1+i, −1+i, 3−2i). -/
namespace MenuWords
abbrev G := Int × Int
def gadd (a b : G) : G := (a.1 + b.1, a.2 + b.2)
def gmul (a b : G) : G := (a.1 * b.1 - a.2 * b.2, a.1 * b.2 + a.2 * b.1)
def conj (a : G) : G := (a.1, -a.2)
abbrev M := List (List G)
def col (B : M) (j : Nat) : List G := B.map fun r => r.getD j (0, 0)
def dot (r c : List G) : G := (r.zip c).foldl (fun s p => gadd s (gmul p.1 p.2)) (0, 0)
def mm (A B : M) : M := A.map fun r => (List.range (B.headD []).length).map fun j => dot r (col B j)
def madd (A B : M) : M := (A.zip B).map fun p => (p.1.zip p.2).map fun q => gadd q.1 q.2
def msc (k : Int) (A : M) : M := A.map (·.map fun x => (k * x.1, k * x.2))
def kron (A B : M) : M := A.flatMap fun ra => B.map fun rb => ra.flatMap fun a => rb.map (gmul a)
def tr (A : M) : G := (List.range A.length).foldl (fun s i => gadd s ((A.getD i []).getD i (0, 0))) (0, 0)
def eye (n : Nat) : M := (List.range n).map fun i => (List.range n).map fun j => if i = j then (1, 0) else (0, 0)
def I2 : M := eye 2
def X : M := [[(0,0),(1,0)],[(1,0),(0,0)]]
def Y : M := [[(0,0),(0,-1)],[(0,1),(0,0)]]
def Z : M := [[(1,0),(0,0)],[(0,0),(-1,0)]]
def P1 : List M := [I2, X, Y, Z]
/-- the quadratic form u† A u -/
def qf (A : M) (u : List G) : G := dot (u.map conj) ((A.map fun r => dot r u))

-- one cell
def R1 : M := madd (madd (madd I2 X) Y) Z
theorem one_cell : ([X, Y, Z].all fun a => [1, -1].all fun s =>
      decide ((tr (mm R1 (madd I2 (msc s a)))).1 ≥ 0)) = true ∧
    qf R1 [(1, 0), (-1, -1)] = (-2, 0) := by decide +kernel

-- two cells
def W2 : List M := (P1.flatMap fun a => P1.map fun b => kron a b).drop 1
def I4 : M := eye 4
def comm (A B : M) : Bool := mm A B == mm B A
/-- 4 P for every sharp answer: (I + s g)(I + t h) over commuting independent pairs, without repeats -/
def projs : List M :=
  ((W2.flatMap fun g => W2.flatMap fun h =>
      if comm g h && g != h then [1, -1].flatMap fun s => [1, -1].map fun t =>
        mm (madd I4 (msc s g)) (madd I4 (msc t h)) else []).filter fun P => tr P == (4, 0)).eraseDups
theorem sixty : projs.length = 60 := by decide +kernel
def w (a b : Nat) : M := kron (P1.getD a I2) (P1.getD b I2)
/-- 8ρ -/
def R8 : M := [msc 2 I4, w 1 0, w 2 0, w 3 0, w 0 1, w 0 2, w 0 3, msc 2 (w 1 1), msc 2 (w 2 3), msc 2 (w 3 2)].foldl madd
  ((List.range 4).map fun _ => (List.range 4).map fun _ => (0, 0))
theorem two_cells :
    (projs.all fun P => decide ((tr (mm R8 P)).1 ≥ 0)) = true ∧
    tr R8 = (8, 0) ∧
    qf R8 [(-2, -1), (-1, 1), (-1, 1), (3, -2)] = (-28, 0) := by decide +kernel
/-- each one-cell part has expectations (½, ½, ½): length² = ¾ ≤ 1, a quantum state -/
theorem parts_are_quantum : (1 : Int) * 1 + 1 * 1 + 1 * 1 ≤ 2 * 2 := by decide

/-- the two tables, entry by entry, as used in `TablesNotPools.lean` (Gaussian integers as (re, im)) -/
theorem R1_entries : R1 = [[(2,0),(1,-1)],[(1,1),(0,0)]] := by decide +kernel
theorem R8_entries : R8 = [[(4,0),(1,-3),(1,-3),(2,0)],[(1,3),(2,0),(2,0),(1,1)],[(1,3),(2,0),(2,0),(1,1)],[(2,0),(1,-1),(1,-1),(0,0)]] := by decide +kernel
end MenuWords
#print axioms MenuWords.one_cell
#print axioms MenuWords.sixty
#print axioms MenuWords.two_cells
