import Init
set_option maxRecDepth 100000
set_option maxHeartbeats 0
/-!
Lane claude/charming-lamport-jwhw0a, NEW-RESULTS section 48: the minimum number of counts of an exact F18 selector.
The chain of record B05 / the 7:43 AM contract, in integers: P_t(j) * 2^((m+1) t) evolves by
  from j:  to j-1 with weight (2^j - 1) * 2^(m+1-j),  to j with weight 2^(m-j) + 1,  to j+1 with weight 2^(m-j) - 1.
The target tau = pi(. | J <= m) is proportional to tau_j = prod_{i=j+1}^m (2^i - 1).
Claim checked by the kernel: for m = 3, 4, 5, every determinant det[tau | P_{t_1} .. P_{t_m}] over all sets of m counts
0 <= t_1 < .. < t_m <= 2m is non-zero.  Hence no combination of m counts, even with signed weights, equals tau exactly.
-/
namespace F18MinSupport

def step (m : Nat) (P : List Int) : List Int :=
  (List.range (m + 1)).map fun j =>
    let down : Int := if j + 1 ≤ m then P.getD (j + 1) 0 * ((2 ^ (j + 1) - 1 : Int) * 2 ^ (m - j)) else 0
    let stay : Int := P.getD j 0 * ((2 ^ (m - j) : Int) + 1)
    let up : Int := if j ≥ 1 then P.getD (j - 1) 0 * ((2 ^ (m - (j - 1)) : Int) - 1) else 0
    down + stay + up

def law (m : Nat) : Nat → List Int
  | 0 => (List.range (m + 1)).map fun j => if j = m then 1 else 0
  | t + 1 => step m (law m t)

def tau (m : Nat) : List Int :=
  (List.range (m + 1)).map fun j => ((List.range (m + 1)).filter (fun i => j + 1 ≤ i)).foldl (fun a i => a * ((2 ^ i : Int) - 1)) 1

/-- fraction-free Gaussian elimination (Bareiss); exact determinant of an integer matrix given as rows -/
def bareiss : Nat → List (List Int) → Int → Int → Int
  | 0, _, _, sgn => sgn
  | fuel + 1, rows, prev, sgn =>
    match rows with
    | [] => sgn * prev
    | _ =>
      match rows.findIdx? (fun r => r.headD 0 ≠ 0) with
      | none => 0
      | some i =>
        let piv := rows.getD i []
        let rest := rows.eraseIdx i
        let sgn' := if i % 2 = 0 then sgn else -sgn
        let p := piv.headD 0
        let newRows := rest.map fun r => (List.zipWith (fun a b => (p * a - r.headD 0 * b) / prev) r.tail piv.tail)
        if newRows = [] then sgn' * p else bareiss fuel newRows p sgn'

def det (M : List (List Int)) : Int := bareiss (M.length + 1) M 1 1

def matrix (m : Nat) (S : List Nat) : List (List Int) :=
  (List.range (m + 1)).map fun j => (tau m).getD j 0 :: S.map fun t => (law m t).getD j 0

def subsets : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _ + 1, [] => []
  | k + 1, x :: xs => ((subsets k xs).map (x :: ·)) ++ subsets (k + 1) xs

def allNonzero (m : Nat) : Bool := (subsets m (List.range (2 * m + 1))).all fun S => det (matrix m S) ≠ 0

/-- sanity controls: the determinant routine on known matrices, and the m = 1 exception (one count is exact) -/
theorem det_control : det [[2, 0], [0, 3]] = 6 ∧ det [[1, 2], [3, 4]] = -2 ∧ det [[0, 1], [1, 0]] = -1 ∧
    det [[2, 1, 0], [1, 2, 1], [0, 1, 2]] = 4 := by decide +kernel
theorem m1_exception : det (matrix 1 [1]) = 0 := by decide +kernel
/-- m = 2: the counts {1, 2} do combine to tau exactly, with weights -1/7 and 8/7 (signed); no other pair does -/
theorem m2_control : det (matrix 2 [1, 2]) = 0 ∧ allNonzero 2 = false ∧
    ((subsets 2 (List.range 5)).filter fun S => det (matrix 2 S) = 0) = [[1, 2]] := by decide +kernel
theorem m3 : allNonzero 3 = true := by decide +kernel
theorem m4 : allNonzero 4 = true := by decide +kernel
theorem m5 : allNonzero 5 = true := by decide +kernel

#print axioms m5
end F18MinSupport
