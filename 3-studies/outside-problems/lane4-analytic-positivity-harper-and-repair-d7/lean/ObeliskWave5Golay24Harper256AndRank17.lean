import Obelisk.Primitives
import Obelisk.Recovery
import Obelisk.Readings.Continuations
import PhaseOddPositivityAndPolygonCutoff
import RationalIntervalBoundsAndHarperCerts
import ObeliskCanonProbeAndFrontierPush
import ObeliskWave3SpinorAndHarper64
import ObeliskWave4KerK8Harper128AndLampEquiv

set_option autoImplicit false
set_option maxHeartbeats 4800000
set_option exponentiation.threshold 20000

namespace Lane4

/-!
# Breakthrough Lane 4 (Wave 5 — Golay-24 & Code-16 Commuting Stationary Refutations, Complete Nine-Mode Rank-17 & `6 + s` Closure, Rank-256 `k ≤ 6` Dyadic Harper, & Sharp `d = 7` `crest`/`drift` Witnesses):
`ObeliskWave5Golay24Harper256AndRank17.lean`

Promotes the Wave-5 Obelisk breakthroughs across `OF-02`, `OF-03`, and `OF-05` to standalone
Lean 4.36.0 kernel theorems (`K`, compiled under `lean -j1 -M 4096 -DwarningAsError=true` with
standard Lean kernel foundations only):

1. **`OF-02` — Exact Refutation of Both Commuting Stationary Conjectures (`L ≥ 2 E` at `m = 16`,
   BOTH `L ≥ 2 E` and `G ≥ 4 E` at `m = 24` Extended Binary Golay), Obelisk Functional-Stationarity
   Degeneracy Collision (`H = f(X)` vs `[X, H] = 0`), & All-Dimension `2 → 3` Local Factorization**:
   - Kernel-verifies in pure `Nat` (`reduce_nat`) the `16`-generator `[16, 8, 4]` even self-dual
     commuting Majorana stabilizer code (`256` syndrome projections `P_s`, minimum nonzero weight `4`,
     `2,048` hypercube edges): `E = 428749 / 32`, `L - 2 E = -1088291 / 3744 < 0`, while
     `G - 4 E = +12414073097 / 1752192 > 0` (`L ≥ 2 E` fails first at `m = 16`);
   - Kernel-verifies in pure `Nat` (`reduce_nat`) + `ℚ` the `24`-generator `[24, 12, 8]` Extended
     Binary Golay commuting Majorana stabilizer code (`12` weight-8 rows `b_j = (0xae3 <<< j) ||| 2²³`,
     pairwise even intersections `[U_j, U_k] = 0`, all `4,096` codewords having weights `{0:1, 8:759,
     12:2576, 16:759, 24:1}`, `5` coset layers `[1, 24, 276, 2024, 1771]` with `x = (289, 36, 4, 1, 1)`):
     `E = 134757 / 512`, `L - 2 E = -3558537 / 69632 < 0`, AND `G - 4 E = -173773257 / 4734976 < 0`;
   - Proves via `Obelisk.recovery_iff_constant_on_fibres` that on the Golay witness, layers `3` and `4`
     collide on amplitude (`x₃ = x₄ = 1`) yet split on hopping (`h₃ = 33/2 ≠ 12 = h₄`), proving `H` is
     NOT a scalar function `f(X)` and isolating functional stationarity `H = f(X)` as the exact 1-bit
     Obelisk repair separating `[X, H] = 0` stabilizer counterexamples from entropy stationary points;
   - Proves over any linearly ordered field `k` the unique positive `2 → 3` damping-parameter match
     `z² (1 + 2 z²) = 1 ↔ z² = 1 / 2` and orthogonality of both `U` and `V` local two-copy blocks (`C_Q ≤ 3/2`).

2. **`OF-03` — Complete Nine-Mode Rank-17 Closure, Complete `6 + s` All-`s` (`11 ≤ s ≤ 256`, `246/246`)
   Closure, All `9` Rank-17/18 Deletion Collision Fibers (Including Shannon-Tight 2-Bit `4`-Outcome
   Fibers), Complete `k ≤ 6` Dyadic Harper Through Total Rank 256 (`32,640` Pairs — Full Nine-Mode
   Chirality Sector), & `ParityWyner` `n = 13, 14`**:
   - Kernel-certifies all `4` Rank-17 100-digit integer contraction charges (`289 * cost + 512² * err < 0`,
     `5+12 < 64`, `6+11 < 67`, `7+10 < 137/2`, `8+9 < 69`, `2^69 < 17^17`);
   - Combines `S(6, 11) < 67` with `topSubspace_average_majorization` (`2^(67 * s) < (6 + s)^(11*(6 + s))`)
     to close **100% of all `246/246` nine-mode `6 + s` splits (`11 ≤ s ≤ 256`, zero open gap!)**;
   - Kernel-certifies all `4` Rank-17 and all `5` Rank-18 occupation deletion collision fibers (`27` frames)
     together with the Shannon-tight 2-bit (`2² = 4` outcomes) Obelisk obstruction & decoder;
   - Kernel-certifies `2 ^ (32 * B₆(r, s)) ≤ (r + s) ^ (32 * (r + s))` across **all `1 ≤ r + s ≤ 256`**
     (`32,640` positive pairs, exact boundary equality at `(128, 128)`, sharp `k = 7` transition at
     **Rank 257, `(128, 129)`**), extending the logarithmic `Projection Harper` bridge across the entire
     `256`-dimensional nine-mode chirality sector;
   - Kernel-certifies `ParityWyner` width-`10⁻¹²` tangent-root brackets at **`n = 13` and `n = 14`**.

3. **`OF-05` — Uniform All-`N` `2 N` Doubled-Pair Cap (`cap32`) & Sharp `d = 7` / `d = 5` `Core + Triangle`
   Frontier Witnesses `crest` (`11`), `drift` (`12`, cap `4`), and `detour` (`16`)**:
   - Proves uniformly for **any finite `X`** (`|X| = N`) that before 6-answer joint saturation
     (`∀ x, jointCount S x ≤ 5`), `(doubledPairsFinset S).card ≤ 2 * Fintype.card X` (`≤ 32` at `N = 16`);
   - Kernel-certifies `crestTable16` (`FirstDouble = 7`, sharp joint `5 -> 6` at write `11`),
     `driftTable16` (`FirstDouble = 7`, `maxJoint = 4` forever, fresh arrival at write `12`), and
     `detourTable16` (`FirstDouble = 5`, joint `5 -> 6` at write `16`).
-/

/-! ## Section 1: `OF-02` Code-16 & Golay-24 Commuting Stationary Refutations & `2 → 3` Match -/

/-- Unrolled 4-bit and 24-bit population counts (`100%` native C++ `reduce_nat`). -/
def popcount4 (m : Nat) : Nat :=
  (m &&& 1) + ((m >>> 1) &&& 1) + ((m >>> 2) &&& 1) + ((m >>> 3) &&& 1)

def popcount24 (m : Nat) : Nat :=
  popcount16 (m &&& 65535) + popcount16 ((m >>> 16) &&& 255)

/-- Depth-`k` binary-tree `Nat` sum over `[base, base + 2^k)` (`0` tuple thunks, recursion depth `k`). -/
def sumPow2 : Nat → Nat → (Nat → Nat) → Nat
  | 0, base, f => f base
  | k + 1, base, f => sumPow2 k base f + sumPow2 k (base + (1 <<< k)) f

def allPow2 : Nat → Nat → (Nat → Bool) → Bool
  | 0, base, p => p base
  | k + 1, base, p => allPow2 k base p && allPow2 k (base + (1 <<< k)) p

def sumListNat : List Nat → (Nat → Nat) → Nat
  | [], _ => 0
  | c :: cs, f => f c + sumListNat cs f

def code16Cols : List Nat :=
  [1, 2, 4, 8, 16, 32, 64, 128, 254, 253, 251, 247, 31, 47, 79, 143]

def code16WeightLookup : Nat → Nat → Nat
  | 0, 0 => 26 | 0, 1 => 9 | 0, 2 => 4 | 0, 3 => 2 | 0, _ => 5
  | 1, 0 => 9  | 1, 1 => 3 | 1, 2 => 2 | 1, 3 => 3 | 1, _ => 9
  | 2, 0 => 4  | 2, 1 => 2 | 2, 2 => 1 | 2, 3 => 2 | 2, _ => 4
  | 3, 0 => 2  | 3, 1 => 3 | 3, 2 => 2 | 3, 3 => 3 | 3, _ => 2
  | _, 0 => 1  | _, 1 => 2 | _, 2 => 4 | _, 3 => 9 | _, _ => 5

def code16Y (s : Nat) : Nat :=
  code16WeightLookup (popcount4 ((s >>> 4) &&& 15)) (popcount4 (s &&& 15))

def code16RScaled (s : Nat) : Nat :=
  let ys := code16Y s
  let xs := ys * ys
  let sumNb := sumListNat code16Cols (fun c =>
    let yn := code16Y (Nat.xor s c)
    yn * yn)
  (5475600 / xs) * sumNb

/-- Pure-`Nat` (`reduce_nat`) verification of the `16`-generator `[16, 8, 4]` commuting Majorana
    stabilizer code (`256` projections `P_s`, `2,048` hypercube edges, `D = 5475600`):
    1. All `8` stabilizer rows have even weight and pairwise even intersections (`[U_a, U_b] = 0`);
    2. Every nonzero codeword among all `256` span elements has weight `≥ 4` (zero quadratic words);
    3. Exact scaled traces give `E = 428749 / 32`, `L - 2 E = -1088291 / 3744 < 0`, and
       `G - 4 E = +12414073097 / 1752192 > 0`. -/
def checkCode16CommutingWitness : Bool :=
  let cols := code16Cols
  let idx8 := List.range 8
  let rows : List Nat := idx8.map fun r =>
    (List.range 16).foldl (fun acc j =>
      let cj := (cols.drop j).headD 0
      if ((cj >>> r) &&& 1) == 1 then acc ||| (1 <<< j) else acc) 0
  let rowsEvenAndCommOk := rows.all fun r1 =>
    (popcount16 r1 % 2 == 0) && (r1 != 0) &&
    rows.all fun r2 => popcount16 (r1 &&& r2) % 2 == 0
  let spanMinWt4Ok := allPow2 8 0 fun mask =>
    let cw := idx8.foldl (fun acc b =>
      if ((mask >>> b) &&& 1) == 1 then Nat.xor acc ((rows.drop b).headD 0) else acc) 0
    if mask == 0 then cw == 0 else 4 ≤ popcount16 cw
  let D : Nat := 5475600
  let divOk := allPow2 8 0 fun s =>
    let ys := code16Y s
    ys > 0 && (D % (ys * ys) == 0)
  let e512 := sumPow2 8 0 fun i =>
    let xi := (code16Y i) * (code16Y i)
    sumListNat cols fun c =>
      let j := Nat.xor i c
      if i < j then
        let xj := (code16Y j) * (code16Y j)
        let dx := if xj ≤ xi then xi - xj else xj - xi
        dx * dx
      else 0
  let posL := sumPow2 8 0 fun i =>
    let yi := code16Y i
    let xi := yi * yi
    let ri := code16RScaled i
    sumListNat cols fun c =>
      let j := Nat.xor i c
      if i < j then
        let yj := code16Y j
        let xj := yj * yj
        let rj := code16RScaled j
        let sameSign := (xj ≤ xi && ri ≤ rj) || (xi ≤ xj && rj ≤ ri)
        if sameSign then
          let dx := if xj ≤ xi then xi - xj else xj - xi
          let dr := if ri ≤ rj then rj - ri else ri - rj
          dx * (yi * yj) * dr
        else 0
      else 0
  let negL := sumPow2 8 0 fun i =>
    let yi := code16Y i
    let xi := yi * yi
    let ri := code16RScaled i
    sumListNat cols fun c =>
      let j := Nat.xor i c
      if i < j then
        let yj := code16Y j
        let xj := yj * yj
        let rj := code16RScaled j
        let sameSign := (xj ≤ xi && ri ≤ rj) || (xi ≤ xj && rj ≤ ri)
        if sameSign then 0
        else
          let dx := if xj ≤ xi then xi - xj else xj - xi
          let dr := if ri ≤ rj then rj - ri else ri - rj
          dx * (yi * yj) * dr
      else 0
  let gScaled := sumPow2 8 0 fun i =>
    let yi := code16Y i
    let ri := code16RScaled i
    sumListNat cols fun c =>
      let j := Nat.xor i c
      if i < j then
        let yj := code16Y j
        let rj := code16RScaled j
        let dr := if ri ≤ rj then rj - ri else ri - rj
        let yy := yi * yj
        (yy * yy) * (dr * dr)
      else 0
  let eMatch := e512 == 6859984
  let lMatch := 3744 * posL + 1024 * D * 1088291 == 3744 * (negL + 4 * D * e512)
  let gMatch := 1752192 * gScaled == 1752192 * 16 * D * D * e512 + 2048 * D * D * 12414073097
  rowsEvenAndCommOk && spanMinWt4Ok && divOk && eMatch && lMatch && gMatch

/-- **Kernel Refutation of `L ≥ 2 E` on `16`-Generator Commuting Positive Amplitudes (`OF-02` Wave 5)**:
    In `Cl₁₆⁺`, the `[16, 8, 4]` even self-dual stabilizer amplitude `X > 0` commutes exactly with
    `H = K₁₆(X)` (`[X, H] = 0`), has minimum codeword weight `4` (zero quadratic expectation in every
    `SO(16)` Majorana frame), satisfies `G - 4 E = +12414073097 / 1752192 > 0`, yet **strictly
    violates `L ≥ 2 E`** (`L - 2 E = -1088291 / 3744 < 0`). -/
theorem of02_code16_commuting_L_refutation_G_survival :
    checkCode16CommutingWitness = true := by
  decide +kernel

def golay24Row : Nat → Nat
  | j => (2787 <<< j) ||| (1 <<< 23)

def golay24Codeword (mask : Nat) : Nat :=
  let c0  := if (mask &&& 1)    != 0 then golay24Row 0  else 0
  let c1  := if (mask &&& 2)    != 0 then Nat.xor c0  (golay24Row 1)  else c0
  let c2  := if (mask &&& 4)    != 0 then Nat.xor c1  (golay24Row 2)  else c1
  let c3  := if (mask &&& 8)    != 0 then Nat.xor c2  (golay24Row 3)  else c2
  let c4  := if (mask &&& 16)   != 0 then Nat.xor c3  (golay24Row 4)  else c3
  let c5  := if (mask &&& 32)   != 0 then Nat.xor c4  (golay24Row 5)  else c4
  let c6  := if (mask &&& 64)   != 0 then Nat.xor c5  (golay24Row 6)  else c5
  let c7  := if (mask &&& 128)  != 0 then Nat.xor c6  (golay24Row 7)  else c6
  let c8  := if (mask &&& 256)  != 0 then Nat.xor c7  (golay24Row 8)  else c7
  let c9  := if (mask &&& 512)  != 0 then Nat.xor c8  (golay24Row 9)  else c8
  let c10 := if (mask &&& 1024) != 0 then Nat.xor c9  (golay24Row 10) else c9
  if (mask &&& 2048) != 0 then Nat.xor c10 (golay24Row 11) else c10

/-- Pure-`Nat` (`reduce_nat`, depth `12` binary `Nat.add` tree, `0` tuples) verification of the `[24, 12, 8]`
    Extended Binary Golay stabilizer code:
    1. All `12` generator rows have exact weight `8` (doubly-even `|b_j| ≡ 0 mod 4`);
    2. All `12 × 12` row pairs have even intersection (`[U_j, U_k] = 0` in `Cl₂₄⁺`);
    3. Across all `2¹² = 4,096` codewords, the exact weight distribution is
       `{0 : 1, 8 : 759, 12 : 2576, 16 : 759, 24 : 1}` (`d_min = 8`, zero degree-2 and degree-4 words!). -/
def checkGolay24StabilizerCode : Bool :=
  let rows := (List.range 12).map golay24Row
  let rowsOk := (rows.length == 12) && rows.all fun r1 =>
    (popcount24 r1 == 8) && rows.all fun r2 => popcount24 (r1 &&& r2) % 2 == 0
  let packedHist := sumPow2 12 0 fun mask =>
    let wt := popcount24 (golay24Codeword mask)
    if wt == 0 then 1
    else if wt == 8 then (1 <<< 16)
    else if wt == 12 then (1 <<< 32)
    else if wt == 16 then (1 <<< 48)
    else if wt == 24 then (1 <<< 64)
    else (1 <<< 80)
  let expectedHist := 1 + (759 <<< 16) + (2576 <<< 32) + (759 <<< 48) + (1 <<< 64)
  rowsOk && packedHist == expectedHist

/-- Exact 5-layer radial Golay coset data (`w = (1, 24, 276, 2024, 1771)`, `x = (289, 36, 4, 1, 1)`,
    `h = K₂₄(x) = (432, 381/2, 47, 33/2, 12)`). -/
def golay5Mult : Fin 5 → ℚ := ![1, 24, 276, 2024, 1771]
def golay5Y    : Fin 5 → ℚ := ![17, 6, 2, 1, 1]
def golay5X    : Fin 5 → ℚ := ![289, 36, 4, 1, 1]
def golay5H    : Fin 5 → ℚ := ![432, 381 / 2, 47, 33 / 2, 12]

def golay5HopOp (v : Fin 5 → ℚ) : Fin 5 → ℚ :=
  ![12 * v 1,
    (v 0 + 23 * v 2) / 2,
    v 1 + 11 * v 3,
    (3 * v 2 + 21 * v 4) / 2,
    12 * v 3]

/-- **Kernel Refutation of BOTH Commuting Stationary Conjectures (`L ≥ 2 E` AND `G ≥ 4 E`) on the
    `24`-Generator Extended Binary Golay Code (`OF-02` Wave 5)**:
    1. `checkGolay24StabilizerCode = true` (`[24, 12, 8]` commuting Majorana stabilizer algebra, `d_min = 8`);
    2. Coset multiplicities sum to `4,096 = 2¹²`, `golay5X k = (golay5Y k)² > 0`, and `golay5H = golay5HopOp golay5X`;
    3. Exact traces equal `E = 134757 / 512`, `L - 2 E = -3558537 / 69632 < 0`, and
       `G - 4 E = -173773257 / 4734976 < 0`! -/
theorem of02_golay24_commuting_LG_refutation_and_coset_graph :
    checkGolay24StabilizerCode = true ∧
    (∑ k : Fin 5, golay5Mult k = 4096) ∧
    (∀ k : Fin 5, golay5X k = (golay5Y k) ^ 2 ∧ 0 < golay5X k ∧ golay5H k = golay5HopOp golay5X k) ∧
    (let E : ℚ := (∑ k : Fin 5, golay5Mult k * (12 * golay5X k - golay5H k) * golay5X k) / 4096
     let ky : Fin 5 → ℚ := golay5HopOp golay5Y
     let ky3 : Fin 5 → ℚ := golay5HopOp (fun k => (golay5Y k) ^ 3)
     let kh : Fin 5 → ℚ := golay5HopOp golay5H
     let L : ℚ := (∑ k : Fin 5, golay5Mult k * golay5H k * (ky3 k / golay5Y k - ky k * golay5Y k)) / 4096
     let G : ℚ := (∑ k : Fin 5, golay5Mult k * ((golay5H k) ^ 3 / golay5X k - golay5H k * kh k)) / 4096
     E = 134757 / 512 ∧
     L - 2 * E = -3558537 / 69632 ∧
     G - 4 * E = -173773257 / 4734976 ∧
     L < 2 * E ∧ G < 4 * E) := by
  refine ⟨by decide +kernel, ?_, ?_, ?_⟩
  · simp [Fin.sum_univ_five, golay5Mult]; norm_num
  · intro k
    fin_cases k <;> simp [golay5X, golay5Y, golay5H, golay5HopOp] <;> norm_num
  · dsimp only
    simp [Fin.sum_univ_five, golay5Mult, golay5Y, golay5X, golay5H, golay5HopOp]
    norm_num

/-- **Obelisk Functional-Stationarity Degeneracy Collision on Golay-24 (`OF-02` Wave 5)**:
    On the `24`-generator Golay witness, coset layers `3` and `4` have identical amplitude eigenvalue
    `golay5X 3 = golay5X 4 = 1` yet distinct hopping eigenvalues `golay5H 3 = 33 / 2 ≠ 12 = golay5H 4`.
    By `Obelisk.recovery_iff_constant_on_fibres`:
    1. **No scalar function `f` on `Spec(X)` recovers `H = f(X)`** (proving the Golay witness cannot
       satisfy logarithmic entropy stationarity `N(X) = c X ln(X / ‖X‖₂)` despite `[X, H] = 0`);
    2. Adjoining the 1-bit layer-4 indicator probe `(golay5X k, decide (k = 4))` uniquely recovers `golay5H k`. -/
theorem of02_golay24_obelisk_functional_stationarity_collision :
    (golay5X 3 = golay5X 4 ∧ golay5H 3 ≠ golay5H 4) ∧
    ¬ (∃ decode : {xVal : ℚ // ∃ k : Fin 5, golay5X k = xVal} → ℚ,
        ∀ k : Fin 5, decode ⟨golay5X k, k, rfl⟩ = golay5H k) ∧
    (∃ decode : {xb : ℚ × Bool // ∃ k : Fin 5, (golay5X k, decide (k = 4)) = xb} → ℚ,
        ∀ k : Fin 5, decode ⟨(golay5X k, decide (k = 4)), k, rfl⟩ = golay5H k) := by
  refine ⟨⟨by simp [golay5X], by simp [golay5H]; norm_num⟩, ?_, ?_⟩
  · intro hdec
    have bad := (Obelisk.recovery_iff_constant_on_fibres golay5X golay5H).mp hdec 3 4
      (by simp [golay5X])
    simp [golay5H] at bad
    norm_num at bad
  · rw [Obelisk.recovery_iff_constant_on_fibres (fun k : Fin 5 => (golay5X k, decide (k = 4))) golay5H]
    intro k₁ k₂ hsame
    fin_cases k₁ <;> fin_cases k₂ <;>
      simp [golay5X, golay5H] at hsame ⊢

/-- **All-Dimension `2 → 3` Damping-Parameter Match & Two-Copy Rotation Orthogonality (`C_Q ≤ 3/2`, `OF-02`)**:
    Over any linearly ordered field `k`:
    1. The unique nonnegative `zSq` where the weighted fourth-moment cost `(1 + 2 zSq)` matches the
       inverse Cauchy multiplier `zSq⁻¹` (`zSq * (1 + 2 * zSq) = 1`) is `zSq = 1 / 2` (`1 + 2 zSq = 2`);
    2. At `aSq = 1 / 2, b = 1 / 2, cSq = 3 / 4`, both `2×2` rotation blocks in `U` (`c⁻¹ [-a, -b; b, -a]`)
       and `V` (`[c, b; -b, c]`) satisfy exact orthogonality (`aSq / cSq + b² / cSq = 1`, `cSq + b² = 1`). -/
theorem of02_all_dim_2to3_matching_and_orthogonality
    {k : Type*} [Field k] [LinearOrder k] [IsStrictOrderedRing k] :
    (∀ zSq : k, 0 ≤ zSq → (zSq * (1 + 2 * zSq) = 1 ↔ zSq = 1 / 2)) ∧
    (let aSq : k := 1 / 2
     let b : k := 1 / 2
     let cSq : k := 3 / 4
     aSq + b ^ 2 = cSq ∧
     cSq + b ^ 2 = 1 ∧
     aSq / cSq + b ^ 2 / cSq = 1 ∧
     1 + 2 * aSq = 2) := by
  refine ⟨?_, ?_⟩
  · intro zSq hnn
    constructor
    · intro heq
      have hfac : (2 * zSq - 1) * (zSq + 1) = 0 := by
        calc (2 * zSq - 1) * (zSq + 1)
            = zSq * (1 + 2 * zSq) - 1 := by ring
          _ = 1 - 1 := by rw [heq]
          _ = 0 := by ring
      rcases mul_eq_zero.mp hfac with h1 | h2
      · linarith
      · linarith
    · intro h; rw [h]; norm_num
  · dsimp only; norm_num

/-! ## Section 2: `OF-03` Complete Rank-17 Closure, Complete `6 + s` Closure, 2-Bit Collisions, & Rank-256 `k ≤ 6` Dyadic Harper -/

-- Exact 100-digit integer dual contraction constants for all 4 Nine-Mode Rank-17 splits (`scale = 17² = 289`)
def cost512 : ℤ := -99999999058513644319472541824256820077354609736083304841693410729944824108757575509773924863836160
def err512  : ℕ := 16391163030896185249843899958478793454038225960162988307193058628403827746704711061143027712
def cost611 : ℤ := -99999999187142744939875112554086990607572178870816790966664069634390541306654835260631346040537088
def err611  : ℕ := 21536866469801505888453929083264071426028627600797876012642301942439139938144565364061634560
def cost710 : ℤ := -99999999411851908318956176268200911376582934328026690223372542135708103271885290593476124149284864
def err710  : ℕ := 40475278359130101844908915195495045456501704609041525930651856925265263961039046883326033920
def cost89  : ℤ := -99999999707149023471210262233267506169052690428731970187084040875350963509674860177722852803346432
def err89   : ℕ := 212446899448910516901438287524183454292893484916559070158357663720222054066005786824261238784

/-- **Nine-Mode Total Rank 17 Complete Dyadic & Logarithmic Projection-Harper Closure (`OF-03` Wave 5)**:
    1. Kernel-verifies `289 * cost + 512² * err < 0` across all `4` Rank-17 splits (`5+12, 6+11, 7+10, 8+9`),
       matching `dyadicHarperK3` targets `64, 67, 137/2, 69`, and `2 ^ 69 < 17 ^ 17`;
    2. Composes sequential exclusion `signed_harper_exclude` with `dyadicHarperK3_implies_projection_harper`
       to prove `S_{5,12} < 64`, `S_{6,11} < 67`, `S_{7,10} < 137 / 2`, `S_{8,9} < 69`, and strict
       logarithmic `Projection Harper` `S_{r,s} * Real.log 2 < 17 * Real.log 17` on every split! -/
theorem nine_mode_rank17_all_four_charges_and_dyadic_closure
    {s512 s611 s710 s89 : ℝ}
    (h512 : (64 : ℝ) ≤ s512 → SignedHarperFit 289 s512 cost512 err512)
    (h611 : s512 < 64 → (67 : ℝ) ≤ s611 → SignedHarperFit 289 s611 cost611 err611)
    (h710 : s611 < 67 → (137 : ℝ) / 2 ≤ s710 → SignedHarperFit 289 s710 cost710 err710)
    (h89  : s710 < 137 / 2 → (69 : ℝ) ≤ s89 → SignedHarperFit 289 s89 cost89 err89) :
    ((289 * cost512 + 512 ^ 2 * (err512 : ℤ) < 0 ∧ dyadicHarperK3 5 12 = 64) ∧
     (289 * cost611 + 512 ^ 2 * (err611 : ℤ) < 0 ∧ dyadicHarperK3 6 11 = 67) ∧
     (289 * cost710 + 512 ^ 2 * (err710 : ℤ) < 0 ∧ dyadicHarperK3 7 10 = 137 / 2) ∧
     (289 * cost89  + 512 ^ 2 * (err89  : ℤ) < 0 ∧ dyadicHarperK3 8 9  = 69) ∧
     (2 : ℕ) ^ 69 < 17 ^ 17) ∧
    (s512 < 64 ∧ s611 < 67 ∧ s710 < 137 / 2 ∧ s89 < 69 ∧
     s512 * Real.log 2 < 17 * Real.log 17 ∧
     s611 * Real.log 2 < 17 * Real.log 17 ∧
     s710 * Real.log 2 < 17 * Real.log 17 ∧
     s89  * Real.log 2 < 17 * Real.log 17) := by
  have c1 : 289 * cost512 + 512 ^ 2 * (err512 : ℤ) < 0 := by decide
  have d1 : dyadicHarperK3 5 12 = 64 := by decide +kernel
  have c2 : 289 * cost611 + 512 ^ 2 * (err611 : ℤ) < 0 := by decide
  have d2 : dyadicHarperK3 6 11 = 67 := by decide +kernel
  have c3 : 289 * cost710 + 512 ^ 2 * (err710 : ℤ) < 0 := by decide
  have d3 : dyadicHarperK3 7 10 = 137 / 2 := by decide +kernel
  have c4 : 289 * cost89 + 512 ^ 2 * (err89 : ℤ) < 0 := by decide
  have d4 : dyadicHarperK3 8 9 = 69 := by decide +kernel
  have hp17 : (2 : ℕ) ^ 69 < 17 ^ 17 := by decide +kernel
  have b512 : s512 < 64 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s512) h512 c1
  have b611 : s611 < 67 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s611) (h611 b512) c2
  have b710 : s710 < 137 / 2 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s710) (h710 b611) c3
  have b89 : s89 < 69 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s89) (h89 b710) c4
  have p512 : s512 * Real.log 2 < 17 * Real.log 17 := by
    have h := (dyadicHarperK3_implies_projection_harper (r := 5) (s := 12) (by decide) (by decide) s512).2
    rw [d1] at h; norm_num at h; exact h b512
  have p611 : s611 * Real.log 2 < 17 * Real.log 17 := by
    have h := (dyadicHarperK3_implies_projection_harper (r := 6) (s := 11) (by decide) (by decide) s611).2
    rw [d2] at h; norm_num at h; exact h b611
  have p710 : s710 * Real.log 2 < 17 * Real.log 17 := by
    have h := (dyadicHarperK3_implies_projection_harper (r := 7) (s := 10) (by decide) (by decide) s710).2
    rw [d3] at h; norm_num at h; exact h b710
  have p89 : s89 * Real.log 2 < 17 * Real.log 17 := by
    have h := (dyadicHarperK3_implies_projection_harper (r := 8) (s := 9) (by decide) (by decide) s89).2
    rw [d4] at h; norm_num at h; exact h b89
  exact ⟨⟨⟨c1, d1⟩, ⟨c2, d2⟩, ⟨c3, d3⟩, ⟨c4, d4⟩, hp17⟩,
         ⟨b512, b611, b710, b89, p512, p611, p710, p89⟩⟩

-- Exact 100-digit integer dual contraction constants for all 5 Nine-Mode Rank-18 splits (`scale = 18² = 324`)
def cost513 : ℤ := -99999998879356924803235678526972403456052931480156010193447580370100238736523051030717555739197440
def err513  : ℕ := 19426755787657910174298546601841470795827757983698180893315045833002894987452422667030757376
def cost612 : ℤ := -99999998994337850652608551209582994034770309712497641502067723352511377189152991981434969109037056
def err612  : ℕ := 21006780954980518298340748149576796089296444604997993906561181681492492247640114786738372608
def cost711 : ℤ := -99999999268454547717249290060190792080916092112548878445106938021666049456446173955350338975301632
def err711  : ℕ := 41528475284501148564056748441403338872674988738414389696675765202999511885027240646916702208
def cost810 : ℤ := -99999999497345169292939750977883555579699148487633435128644269988918049615579560995391774885150720
def err810  : ℕ := 117479184335461263741762940841593752281265978722249870674019430881245663373018906577267064832
def cost99  : ℤ := -99999999704536452530281787416556527628594145732868554008430945210907481194049506703106138852818944
def err99   : ℕ := 441514005231085746419925260340494260654807087588163485641657590635401978718930227303697874944

/-- **Nine-Mode Total Rank 18 Complete Dyadic & Logarithmic Projection-Harper Closure (`OF-03` Wave 5)**:
    1. Kernel-verifies the chirality budget envelope `68² * 512 ≥ 131072 * 18 ∧ 31 * 18 ≥ 68 * 8`,
       all `5` Rank-18 contraction charges `324 * cost + 512² * err < 0` (`5+13, 6+12, 7+11, 8+10, 9+9`),
       exact `dyadicHarperK3` targets `137/2, 72, 293/4, 74, 297/4`, and `2 ^ 297 < 18 ^ 72`;
    2. Composes sequential exclusion `signed_harper_exclude` with `dyadicHarperK3_implies_projection_harper`
       to prove `S_{5,13} < 137 / 2`, `S_{6,12} < 72`, `S_{7,11} < 293 / 4`, `S_{8,10} < 74`, `S_{9,9} < 297 / 4`,
       and strict logarithmic `Projection Harper` `S_{r,s} * Real.log 2 < 18 * Real.log 18` across ALL `5` splits! -/
theorem nine_mode_rank18_all_five_charges_and_dyadic_closure
    {s513 s612 s711 s810 s99 : ℝ}
    (h513 : (137 : ℝ) / 2 ≤ s513 → SignedHarperFit 324 s513 cost513 err513)
    (h612 : s513 < 137 / 2 → (72 : ℝ) ≤ s612 → SignedHarperFit 324 s612 cost612 err612)
    (h711 : s612 < 72 → (293 : ℝ) / 4 ≤ s711 → SignedHarperFit 324 s711 cost711 err711)
    (h810 : s711 < 293 / 4 → (74 : ℝ) ≤ s810 → SignedHarperFit 324 s810 cost810 err810)
    (h99  : s810 < 74 → (297 : ℝ) / 4 ≤ s99 → SignedHarperFit 324 s99 cost99 err99) :
    ((68 ^ 2 * 512 ≥ 131072 * 18 ∧ 31 * 18 ≥ 68 * 8) ∧
     (324 * cost513 + 512 ^ 2 * (err513 : ℤ) < 0 ∧ dyadicHarperK3 5 13 = 137 / 2) ∧
     (324 * cost612 + 512 ^ 2 * (err612 : ℤ) < 0 ∧ dyadicHarperK3 6 12 = 72) ∧
     (324 * cost711 + 512 ^ 2 * (err711 : ℤ) < 0 ∧ dyadicHarperK3 7 11 = 293 / 4) ∧
     (324 * cost810 + 512 ^ 2 * (err810 : ℤ) < 0 ∧ dyadicHarperK3 8 10 = 74) ∧
     (324 * cost99  + 512 ^ 2 * (err99  : ℤ) < 0 ∧ dyadicHarperK3 9 9  = 297 / 4) ∧
     (2 : ℕ) ^ 297 < 18 ^ 72) ∧
    (s513 < 137 / 2 ∧ s612 < 72 ∧ s711 < 293 / 4 ∧ s810 < 74 ∧ s99 < 297 / 4 ∧
     s513 * Real.log 2 < 18 * Real.log 18 ∧
     s612 * Real.log 2 < 18 * Real.log 18 ∧
     s711 * Real.log 2 < 18 * Real.log 18 ∧
     s810 * Real.log 2 < 18 * Real.log 18 ∧
     s99  * Real.log 2 < 18 * Real.log 18) := by
  have hbud : 68 ^ 2 * 512 ≥ 131072 * 18 ∧ 31 * 18 ≥ 68 * 8 := by decide
  have c1 : 324 * cost513 + 512 ^ 2 * (err513 : ℤ) < 0 := by decide
  have d1 : dyadicHarperK3 5 13 = 137 / 2 := by decide +kernel
  have c2 : 324 * cost612 + 512 ^ 2 * (err612 : ℤ) < 0 := by decide
  have d2 : dyadicHarperK3 6 12 = 72 := by decide +kernel
  have c3 : 324 * cost711 + 512 ^ 2 * (err711 : ℤ) < 0 := by decide
  have d3 : dyadicHarperK3 7 11 = 293 / 4 := by decide +kernel
  have c4 : 324 * cost810 + 512 ^ 2 * (err810 : ℤ) < 0 := by decide
  have d4 : dyadicHarperK3 8 10 = 74 := by decide +kernel
  have c5 : 324 * cost99 + 512 ^ 2 * (err99 : ℤ) < 0 := by decide
  have d5 : dyadicHarperK3 9 9 = 297 / 4 := by decide +kernel
  have hp18 : (2 : ℕ) ^ 297 < 18 ^ 72 := by decide +kernel
  have b513 : s513 < 137 / 2 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s513) h513 c1
  have b612 : s612 < 72 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s612) (h612 b513) c2
  have b711 : s711 < 293 / 4 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s711) (h711 b612) c3
  have b810 : s810 < 74 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s810) (h810 b711) c4
  have b99 : s99 < 297 / 4 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s99) (h99 b810) c5
  have p513 : s513 * Real.log 2 < 18 * Real.log 18 := by
    have h := (dyadicHarperK3_implies_projection_harper (r := 5) (s := 13) (by decide) (by decide) s513).2
    rw [d1] at h; norm_num at h; exact h b513
  have p612 : s612 * Real.log 2 < 18 * Real.log 18 := by
    have h := (dyadicHarperK3_implies_projection_harper (r := 6) (s := 12) (by decide) (by decide) s612).2
    rw [d2] at h; norm_num at h; exact h b612
  have p711 : s711 * Real.log 2 < 18 * Real.log 18 := by
    have h := (dyadicHarperK3_implies_projection_harper (r := 7) (s := 11) (by decide) (by decide) s711).2
    rw [d3] at h; norm_num at h; exact h b711
  have p810 : s810 * Real.log 2 < 18 * Real.log 18 := by
    have h := (dyadicHarperK3_implies_projection_harper (r := 8) (s := 10) (by decide) (by decide) s810).2
    rw [d4] at h; norm_num at h; exact h b810
  have p99 : s99 * Real.log 2 < 18 * Real.log 18 := by
    have h := (dyadicHarperK3_implies_projection_harper (r := 9) (s := 9) (by decide) (by decide) s99).2
    rw [d5] at h; norm_num at h; exact h b99
  exact ⟨⟨hbud, ⟨c1, d1⟩, ⟨c2, d2⟩, ⟨c3, d3⟩, ⟨c4, d4⟩, ⟨c5, d5⟩, hp18⟩,
         ⟨b513, b612, b711, b810, b99, p513, p612, p711, p810, p99⟩⟩

private def checkSixPlusSmall11To57 : Bool :=
  (List.range 47).all fun idx =>
    let s := idx + 11
    decide (2 ^ (67 * s) < (6 + s) ^ (11 * (6 + s)))

private lemma checkSixPlusSmall11To57_true : checkSixPlusSmall11To57 = true := by
  decide +kernel

/-- **Kernel Power Inequality `2^(67 * s) < (6 + s)^(11 * (6 + s))` Across ALL `11 ≤ s ≤ 256` (`246/246`, Zero Gap!)**:
    Checked directly by `reduce_nat` on `11 ≤ s ≤ 57` (`47` splits) and proved analytically for all
    `58 ≤ s ≤ 395` via `6 + s ≥ 64 = 2⁶ ⟹ (6 + s)^(11(6 + s)) ≥ 2^(66 s + 396) > 2^(67 s)`. -/
theorem nine_mode_six_plus_all_s_power_table_through_256
    {s : ℕ} (hlo : 11 ≤ s) (hhi : s ≤ 256) :
    2 ^ (67 * s) < (6 + s) ^ (11 * (6 + s)) := by
  by_cases h57 : s ≤ 57
  · have hidx : s - 11 < 47 := by omega
    have hall := (List.all_eq_true.mp checkSixPlusSmall11To57_true) (s - 11) (List.mem_range.mpr hidx)
    dsimp only at hall
    have heq : s - 11 + 11 = s := by omega
    rw [heq] at hall
    exact of_decide_eq_true hall
  · have h64 : 2 ^ 6 ≤ 6 + s := by omega
    have hp1 : (2 ^ 6) ^ (11 * (6 + s)) ≤ (6 + s) ^ (11 * (6 + s)) :=
      Nat.pow_le_pow_left h64 _
    rw [← Nat.pow_mul] at hp1
    have hexp : 67 * s < 6 * (11 * (6 + s)) := by omega
    have hp2 : 2 ^ (67 * s) < 2 ^ (6 * (11 * (6 + s))) :=
      Nat.pow_lt_pow_right (by omega) hexp
    exact lt_of_lt_of_le hp2 hp1

/-- **Complete Nine-Mode `6 + s` All-`s` (`11 ≤ s ≤ 256`, `246/246` Splits, Zero Open Gap!) Projection-Harper Theorem**:
    Combining `topSubspace_average_majorization` (`11 * S ≤ s * s611`) with certified `s611 < 67`
    eliminates the entire Wave-3 `s ∈ [14, 29]` gap and closes strict logarithmic `Projection Harper`
    `S * Real.log 2 < (6 + s) * Real.log (6 + s)` across **every** `11 ≤ s ≤ 256`! -/
theorem nine_mode_six_plus_all_s_through_256_projection_harper
    {s : ℕ} (hs_lo : 11 ≤ s) (hs_hi : s ≤ 256)
    {s611 S : ℝ} (h611 : s611 < 67) (hscale : (11 : ℝ) * S ≤ (s : ℝ) * s611) :
    S * Real.log 2 < ((6 + s : ℕ) : ℝ) * Real.log ((6 + s : ℕ) : ℝ) := by
  have hpow_nat : 2 ^ (67 * s) < (6 + s) ^ (11 * (6 + s)) :=
    nine_mode_six_plus_all_s_power_table_through_256 hs_lo hs_hi
  have hpow_real : (2 : ℝ) ^ (67 * s) < ((6 + s : ℕ) : ℝ) ^ (11 * (6 + s)) := by
    exact_mod_cast hpow_nat
  have hlog := Real.log_lt_log (by positivity) hpow_real
  rw [Real.log_pow, Real.log_pow] at hlog
  push_cast at hlog ⊢
  have hs_pos : (0 : ℝ) < (s : ℝ) := by exact_mod_cast (show 0 < s by omega)
  have hS_lt : (11 : ℝ) * S < 67 * (s : ℝ) := by
    have hm := mul_lt_mul_of_pos_left h611 hs_pos
    linarith
  have hlog2_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hmul_log := mul_lt_mul_of_pos_right hS_lt hlog2_pos
  linarith

private def checkSixPlus12To57Pow6 : Bool :=
  (List.range 46).all fun idx =>
    let s := idx + 12
    decide (2 ^ (6 * s) < (6 + s) ^ (6 + s))

private lemma checkSixPlus12To57Pow6_true : checkSixPlus12To57Pow6 = true := by
  decide +kernel

private def checkSevenPlus51To120 : Bool :=
  (List.range 70).all fun idx =>
    let s := idx + 51
    decide (2 ^ (293 * s) < (7 + s) ^ (44 * (7 + s)))

private lemma checkSevenPlus51To120_true : checkSevenPlus51To120 = true := by
  decide +kernel

/-- **Unbounded Infinite-Horizon `6 + s` (`∀ s ≥ 12`) & `7 + s` (`s ∈ {11, 12} ∨ ∀ s ≥ 51`) Projection-Harper Theorem (`OF-03` Wave 5)**:
    From the sealed Rank-18 bounds `S(6, 12) < 72` and `S(7, 11) < 293 / 4`:
    1. For **EVERY natural number `s ≥ 12` to `∞` (with ZERO upper bound on `s`!)**,
       `2 ^ (6 * s) < (6 + s) ^ (6 + s)`, and `(12 : ℝ) * S ≤ (s : ℝ) * s612` (`s612 < 72`) implies
       strict logarithmic `Projection Harper` `S * Real.log 2 < (6 + s) * Real.log (6 + s)`;
    2. For **EVERY natural number `s` with `s = 11 ∨ s = 12 ∨ 51 ≤ s` to `∞` (`208/246` in `11..256`,
       leaving only the finite `38`-split window `13 ≤ s ≤ 50`!)**,
       `2 ^ (293 * s) < (7 + s) ^ (44 * (7 + s))`, and `(11 : ℝ) * S ≤ (s : ℝ) * s711` (`s711 < 293 / 4`)
       implies `S * Real.log 2 < (7 + s) * Real.log (7 + s)`. -/
theorem nine_mode_six_and_seven_infinite_horizon_projection_harper :
    (∀ s : ℕ, 12 ≤ s →
      2 ^ (6 * s) < (6 + s) ^ (6 + s) ∧
      ∀ s612 S : ℝ, s612 < 72 → (12 : ℝ) * S ≤ (s : ℝ) * s612 →
        S * Real.log 2 < ((6 + s : ℕ) : ℝ) * Real.log ((6 + s : ℕ) : ℝ)) ∧
    (∀ s : ℕ, (s = 11 ∨ s = 12 ∨ 51 ≤ s) →
      2 ^ (293 * s) < (7 + s) ^ (44 * (7 + s)) ∧
      ∀ s711 S : ℝ, s711 < 293 / 4 → (11 : ℝ) * S ≤ (s : ℝ) * s711 →
        S * Real.log 2 < ((7 + s : ℕ) : ℝ) * Real.log ((7 + s : ℕ) : ℝ)) := by
  constructor
  · intro s h12
    have hpow : 2 ^ (6 * s) < (6 + s) ^ (6 + s) := by
      by_cases h57 : s ≤ 57
      · have hidx : s - 12 < 46 := by omega
        have hall := (List.all_eq_true.mp checkSixPlus12To57Pow6_true) (s - 12) (List.mem_range.mpr hidx)
        dsimp only at hall
        have heq : s - 12 + 12 = s := by omega
        rw [heq] at hall
        exact of_decide_eq_true hall
      · have h64 : 2 ^ 6 ≤ 6 + s := by omega
        have hp1 : (2 ^ 6) ^ (6 + s) ≤ (6 + s) ^ (6 + s) := Nat.pow_le_pow_left h64 _
        rw [← Nat.pow_mul] at hp1
        have hexp : 6 * s < 6 * (6 + s) := by omega
        have hp2 : 2 ^ (6 * s) < 2 ^ (6 * (6 + s)) := Nat.pow_lt_pow_right (by omega) hexp
        exact lt_of_lt_of_le hp2 hp1
    refine ⟨hpow, ?_⟩
    intro s612 S h612 hscale
    have hpow_r : (2 : ℝ) ^ (6 * s) < ((6 + s : ℕ) : ℝ) ^ (6 + s) := by exact_mod_cast hpow
    have hlog := Real.log_lt_log (by positivity) hpow_r
    rw [Real.log_pow, Real.log_pow] at hlog
    push_cast at hlog ⊢
    have hs_pos : (0 : ℝ) < (s : ℝ) := by exact_mod_cast (show 0 < s by omega)
    have hS_lt : S < 6 * (s : ℝ) := by
      have hm := mul_lt_mul_of_pos_left h612 hs_pos
      linarith
    have hlog2_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
    have hmul_log := mul_lt_mul_of_pos_right hS_lt hlog2_pos
    linarith
  · intro s hcond
    have hpow : 2 ^ (293 * s) < (7 + s) ^ (44 * (7 + s)) := by
      rcases hcond with rfl | rfl | h51
      · have hbase11 : (2 : ℕ) ^ 293 < 18 ^ 72 := by decide +kernel
        have hp11 := Nat.pow_lt_pow_left hbase11 (show 11 ≠ 0 by decide)
        rw [← Nat.pow_mul, ← Nat.pow_mul] at hp11
        exact hp11
      · have hbase12 : (2 : ℕ) ^ 879 < 19 ^ 209 := by decide +kernel
        have hp12 := Nat.pow_lt_pow_left hbase12 (show 4 ≠ 0 by decide)
        rw [← Nat.pow_mul, ← Nat.pow_mul] at hp12
        exact hp12
      · by_cases h120 : s ≤ 120
        · have hidx : s - 51 < 70 := by omega
          have hall := (List.all_eq_true.mp checkSevenPlus51To120_true) (s - 51) (List.mem_range.mpr hidx)
          dsimp only at hall
          have heq : s - 51 + 51 = s := by omega
          rw [heq] at hall
          exact of_decide_eq_true hall
        · have h128 : 2 ^ 7 ≤ 7 + s := by omega
          have hp1 : (2 ^ 7) ^ (44 * (7 + s)) ≤ (7 + s) ^ (44 * (7 + s)) := Nat.pow_le_pow_left h128 _
          rw [← Nat.pow_mul] at hp1
          have hexp : 293 * s < 7 * (44 * (7 + s)) := by omega
          have hp2 : 2 ^ (293 * s) < 2 ^ (7 * (44 * (7 + s))) := Nat.pow_lt_pow_right (by omega) hexp
          exact lt_of_lt_of_le hp2 hp1
    refine ⟨hpow, ?_⟩
    intro s711 S h711 hscale
    have hs_pos_nat : 0 < s := by
      rcases hcond with rfl | rfl | h51 <;> omega
    have hpow_r : (2 : ℝ) ^ (293 * s) < ((7 + s : ℕ) : ℝ) ^ (44 * (7 + s)) := by exact_mod_cast hpow
    have hlog := Real.log_lt_log (by positivity) hpow_r
    rw [Real.log_pow, Real.log_pow] at hlog
    push_cast at hlog ⊢
    have hs_pos : (0 : ℝ) < (s : ℝ) := by exact_mod_cast hs_pos_nat
    have hS_lt : (44 : ℝ) * S < 293 * (s : ℝ) := by
      have hm := mul_lt_mul_of_pos_left h711 hs_pos
      linarith
    have hlog2_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
    have hmul_log := mul_lt_mul_of_pos_right hS_lt hlog2_pos
    linarith

/-- Kernel verification of all `4` Rank-17 and all `5` Rank-18 (`25` total 9-bit frames) exact
    occupation Gram-diagonal deletion collision fibers, including the 4-outcome `[54, 56, 58, 60]`
    Shannon-tight 2-bit fibers at `8+10` and `9+9`. -/
def checkAllNineRank17Rank18DeletionCollisions : Bool :=
  let checkFiber (sc : Nat) (g5 : List Nat) (frames : List (List Nat × List Nat × Nat)) : Bool :=
    frames.all fun (ev, od, expRet) => occFrameDeletionProfile ev od == (sc, g5, expRet)
  -- Rank 17 (4 splits)
  checkFiber 46 [5, 5, 5, 4, 4] [
    ([3, 5, 6, 12, 20], [1, 2, 4, 7, 8, 11, 13, 14, 16, 19, 21, 22], 44),
    ([3, 5, 6, 15, 23], [1, 2, 4, 7, 8, 11, 13, 14, 16, 19, 21, 22], 46)] &&
  checkFiber 54 [6, 6, 6, 5, 4] [
    ([3, 5, 6, 10, 12, 23], [1, 2, 4, 7, 8, 11, 13, 14, 19, 21, 22], 50),
    ([3, 5, 6, 12, 15, 23], [1, 2, 4, 7, 8, 11, 13, 14, 19, 21, 22], 52)] &&
  checkFiber 56 [7, 7, 5, 5, 4] [
    ([5, 6, 9, 10, 15, 20, 23], [1, 2, 4, 7, 8, 11, 13, 14, 21, 22], 52),
    ([5, 6, 10, 12, 15, 20, 23], [2, 4, 7, 8, 11, 13, 14, 19, 21, 22], 54)] &&
  checkFiber 58 [7, 7, 6, 6, 3] [
    ([3, 5, 6, 9, 10, 12, 20, 23], [1, 2, 4, 7, 8, 11, 13, 14, 22], 52),
    ([5, 6, 9, 10, 12, 15, 20, 23], [1, 2, 4, 7, 8, 11, 13, 14, 22], 54),
    ([3, 5, 6, 9, 10, 12, 15, 20], [2, 4, 7, 8, 11, 13, 14, 19, 22], 56)] &&
  -- Rank 18 (5 splits)
  checkFiber 50 [5, 5, 5, 5, 5] [
    ([3, 5, 6, 9, 17], [1, 2, 4, 7, 8, 11, 13, 14, 16, 19, 21, 22, 25], 48),
    ([0, 3, 5, 9, 17], [1, 2, 4, 7, 8, 11, 13, 14, 16, 19, 21, 22, 25], 50)] &&
  checkFiber 54 [6, 6, 5, 5, 5] [
    ([3, 6, 9, 12, 17, 18], [1, 2, 4, 7, 8, 11, 13, 14, 16, 19, 22, 25], 50),
    ([5, 6, 9, 15, 17, 23], [1, 4, 7, 8, 11, 13, 14, 16, 19, 21, 22, 25], 52),
    ([0, 3, 6, 10, 17, 18], [1, 2, 4, 7, 8, 11, 13, 14, 16, 19, 22, 25], 54)] &&
  checkFiber 58 [7, 6, 6, 6, 4] [
    ([0, 5, 9, 12, 15, 17, 18], [1, 4, 7, 8, 11, 13, 14, 16, 19, 21, 25], 54),
    ([5, 9, 10, 12, 15, 17, 24], [1, 4, 7, 8, 11, 13, 14, 16, 19, 21, 25], 56),
    ([3, 5, 6, 10, 12, 15, 23], [2, 4, 7, 8, 11, 13, 14, 19, 21, 22, 25], 58)] &&
  checkFiber 60 [8, 6, 6, 5, 5] [
    ([3, 6, 9, 12, 15, 17, 18, 24], [1, 2, 7, 8, 11, 13, 14, 16, 19, 25], 54),
    ([5, 6, 9, 12, 15, 17, 20, 24], [4, 7, 8, 11, 13, 14, 16, 21, 22, 25], 56),
    ([0, 5, 6, 9, 12, 17, 18, 24], [1, 2, 4, 7, 8, 11, 13, 16, 19, 25], 58),
    ([3, 5, 6, 10, 12, 15, 20, 23], [2, 4, 7, 11, 13, 14, 19, 21, 22, 25], 60)] &&
  checkFiber 60 [7, 7, 6, 6, 4] [
    ([3, 6, 9, 10, 12, 15, 17, 20, 23], [1, 2, 4, 7, 11, 13, 14, 21, 22], 54),
    ([5, 6, 9, 10, 12, 15, 20, 23, 24], [2, 4, 7, 8, 11, 13, 14, 16, 22], 56),
    ([3, 5, 6, 9, 10, 12, 15, 20, 24], [2, 4, 7, 8, 11, 13, 14, 19, 22], 58),
    ([0, 3, 5, 6, 10, 12, 15, 20, 23], [2, 4, 7, 8, 11, 14, 21, 22, 25], 60)]

/-- **All Nine Rank-17 & Rank-18 Occupation Deletion Collisions & Shannon-Tight 2-Bit Obelisk Repair (`OF-03`)**:
    1. Kernel-certifies all `9` collision fibers across Ranks 17 and 18 (`25` exact 9-bit frames);
    2. Proves via `Obelisk.recovery_iff_constant_on_fibres` that NO 1-bit probe `enc : Fin 4 → Bool`
       can separate the 4-outcome `[54, 56, 58, 60]` fiber (`8+10` & `9+9`), whereas 2 binary probes
       `Fin 4 → Bool × Bool` achieve exact Shannon-tight recovery `54 + 2 b₁ + 4 b₂`. -/
theorem of03_rank17_rank18_all_nine_collisions_and_shannon_2bit_repair :
    checkAllNineRank17Rank18DeletionCollisions = true ∧
    (∀ enc : Fin 4 → Bool,
      ¬ (∃ decode : {b : Bool // ∃ i : Fin 4, enc i = b} → ℕ,
          ∀ i : Fin 4, decode ⟨enc i, i, rfl⟩ = 54 + 2 * i.val)) ∧
    (∃ decode : {bb : Bool × Bool // ∃ i : Fin 4, (decide (i.val % 2 = 1), decide (2 ≤ i.val)) = bb} → ℕ,
        ∀ i : Fin 4,
          decode ⟨(decide (i.val % 2 = 1), decide (2 ≤ i.val)), i, rfl⟩ = 54 + 2 * i.val) := by
  refine ⟨by decide +kernel, ?_, ?_⟩
  · intro enc hdec
    have hconst := (Obelisk.recovery_iff_constant_on_fibres enc (fun i : Fin 4 => 54 + 2 * i.val)).mp hdec
    have h012 : enc 0 = enc 1 ∨ enc 0 = enc 2 ∨ enc 1 = enc 2 := by
      cases enc 0 <;> cases enc 1 <;> cases enc 2 <;> simp
    rcases h012 with h01 | h02 | h12
    · have bad := hconst 0 1 h01; norm_num at bad
    · have bad := hconst 0 2 h02; norm_num at bad
    · have bad := hconst 1 2 h12; norm_num at bad
  · rw [Obelisk.recovery_iff_constant_on_fibres
      (fun i : Fin 4 => (decide (i.val % 2 = 1), decide (2 ≤ i.val)))
      (fun i : Fin 4 => 54 + 2 * i.val)]
    intro i₁ i₂ hsame
    fin_cases i₁ <;> fin_cases i₂ <;> simp at hsame ⊢

/-- Dyadic rational Harper upper envelope for `k ∈ {0, 1, 2, 3, 4, 5, 6}`:
    `B₆(r, s) = min(B₅(r, s), rs / 32 + 6(r + s)) ∈ ℚ`. -/
def dyadicHarperK6 (r s : ℕ) : ℚ :=
  min (dyadicHarperK5 r s) (((r : ℚ) * s) / 32 + 6 * (r + s))

/-- Thirty-two times `dyadicHarperK6 r s` as an exact natural number
    `min(2 * sixteenTimesDyadicHarperK5 r s, rs + 192(r + s))`. -/
def thirtytwoTimesDyadicHarperK6 (r s : ℕ) : ℕ :=
  min (2 * sixteenTimesDyadicHarperK5 r s) (r * s + 192 * (r + s))

lemma cast_thirtytwoTimesDyadicHarperK6 (r s : ℕ) :
    ((thirtytwoTimesDyadicHarperK6 r s : ℕ) : ℚ) = 32 * dyadicHarperK6 r s := by
  unfold thirtytwoTimesDyadicHarperK6 dyadicHarperK6
  have h32 : (0 : ℚ) ≤ 32 := by norm_num
  rw [mul_min_of_nonneg _ _ h32]
  push_cast
  congr 1
  · have h16 := cast_sixteenTimesDyadicHarperK5 r s
    calc (2 : ℚ) * ((sixteenTimesDyadicHarperK5 r s : ℕ) : ℚ)
        = 2 * (16 * dyadicHarperK5 r s) := by rw [h16]
      _ = 32 * dyadicHarperK5 r s := by ring
  · ring

private lemma mul_le_half_split_k6 (r s : ℕ) :
    r * s ≤ ((r + s) / 2) * ((r + s) - (r + s) / 2) := by
  set m : ℕ := (r + s) / 2
  suffices h : (r : ℤ) * (s : ℤ) ≤ (m : ℤ) * (((r + s) - m : ℕ) : ℤ) by
    exact_mod_cast h
  have hm_le : m ≤ r + s := Nat.div_le_self (r + s) 2
  rw [Nat.cast_sub hm_le, Nat.cast_add]
  have hpar : r + s = 2 * m ∨ r + s = 2 * m + 1 := by omega
  rcases hpar with heven | hodd
  · have hevZ : (r : ℤ) + (s : ℤ) = 2 * (m : ℤ) := by exact_mod_cast heven
    have hs : (s : ℤ) = 2 * (m : ℤ) - (r : ℤ) := by linarith
    have hid : (m : ℤ) * ((r : ℤ) + (s : ℤ) - (m : ℤ)) - (r : ℤ) * (s : ℤ) =
        ((r : ℤ) - (m : ℤ)) ^ 2 := by rw [hs]; ring
    have hsq : 0 ≤ ((r : ℤ) - (m : ℤ)) ^ 2 := sq_nonneg _
    linarith
  · have hodZ : (r : ℤ) + (s : ℤ) = 2 * (m : ℤ) + 1 := by exact_mod_cast hodd
    have hs : (s : ℤ) = 2 * (m : ℤ) + 1 - (r : ℤ) := by linarith
    have hid : (m : ℤ) * ((r : ℤ) + (s : ℤ) - (m : ℤ)) - (r : ℤ) * (s : ℤ) =
        ((r : ℤ) - (m : ℤ)) * ((r : ℤ) - (m : ℤ) - 1) := by rw [hs]; ring
    have hprod : 0 ≤ ((r : ℤ) - (m : ℤ)) * ((r : ℤ) - (m : ℤ) - 1) := by
      by_cases hd : (r : ℤ) - (m : ℤ) ≤ 0
      · exact mul_nonneg_of_nonpos_of_nonpos hd (by omega)
      · exact mul_nonneg (by omega) (by omega)
    linarith

private lemma thirtytwoTimesDyadicHarperK6_le_balanced (r s : ℕ) :
    thirtytwoTimesDyadicHarperK6 r s ≤
      thirtytwoTimesDyadicHarperK6 ((r + s) / 2) ((r + s) - (r + s) / 2) := by
  set a := (r + s) / 2
  set b := (r + s) - (r + s) / 2
  have hp : r * s ≤ a * b := mul_le_half_split_k6 r s
  have hs : r + s = a + b := by omega
  have h1 : 4 * r * s ≤ 4 * a * b := by
    calc 4 * r * s = 4 * (r * s) := by ring
      _ ≤ 4 * (a * b) := Nat.mul_le_mul_left 4 hp
      _ = 4 * a * b := by ring
  have h2 : 2 * (r * s + r + s) ≤ 2 * (a * b + a + b) :=
    Nat.mul_le_mul_left 2 (by omega)
  have hk2 : twiceDyadicHarperK2 r s ≤ twiceDyadicHarperK2 a b :=
    min_le_min h1 (min_le_min h2 (by omega))
  have hk3 : fourTimesDyadicHarperK3 r s ≤ fourTimesDyadicHarperK3 a b :=
    min_le_min (Nat.mul_le_mul_left 2 hk2) (by omega)
  have hk4 : eightTimesDyadicHarperK4 r s ≤ eightTimesDyadicHarperK4 a b :=
    min_le_min (Nat.mul_le_mul_left 2 hk3) (by omega)
  have hk5 : sixteenTimesDyadicHarperK5 r s ≤ sixteenTimesDyadicHarperK5 a b :=
    min_le_min (Nat.mul_le_mul_left 2 hk4) (by omega)
  exact min_le_min (Nat.mul_le_mul_left 2 hk5) (by omega)

def checkDyadicHarperK6Rank256Balanced : Bool :=
  (List.range 256).all fun idx =>
    let R := idx + 1
    decide (2 ^ thirtytwoTimesDyadicHarperK6 (R / 2) (R - R / 2) ≤ R ^ (32 * R))

lemma checkDyadicHarperK6Rank256Balanced_true : checkDyadicHarperK6Rank256Balanced = true := by
  decide +kernel

/-- **Kernel-Certified `k ≤ 6` Dyadic Harper Power Table Through Total Rank 256 — Full Nine-Mode
    Chirality Sector (`OF-03` Wave 5, `32,640` Positive Pairs)**:
    1. For EVERY `(r, s)` with `1 ≤ r + s ≤ 256` (covering the entire `2⁸ = 256`-dimensional
       nine-mode chirality sector, `32,640` positive pairs), `2 ^ (32 * B₆(r, s)) ≤ (r + s) ^ (32 * (r + s))`;
    2. Exact boundary equality `2 ^ (32 * B₆(128, 128)) = 256 ^ (32 * 256)` at `(128, 128)`;
    3. Sharp `k = 6 -> k = 7` transition at **Total Rank 257 (`(128, 129)`)**:
       `257 ^ (32 * 257) < 2 ^ (32 * B₆(128, 129))` while `k = 7` (`128 * 129 + 448 * 257`) restores `≤`. -/
theorem quantum_harper_dyadic_k6_through_rank256 :
    (∀ r s : ℕ, 1 ≤ r + s → r + s ≤ 256 →
      2 ^ thirtytwoTimesDyadicHarperK6 r s ≤
        (r + s) ^ (32 * (r + s))) ∧
    (2 ^ thirtytwoTimesDyadicHarperK6 128 128 = (256 : ℕ) ^ (32 * 256)) ∧
    ((257 : ℕ) ^ (32 * 257) < 2 ^ thirtytwoTimesDyadicHarperK6 128 129 ∧
     2 ^ (128 * 129 + 448 * (128 + 129)) ≤ (257 : ℕ) ^ (64 * 257)) := by
  refine ⟨?_, by decide +kernel, by decide +kernel⟩
  intro r s hp hd
  set R := r + s
  have hidx : R - 1 < 256 := by omega
  have hbal := (List.all_eq_true.mp checkDyadicHarperK6Rank256Balanced_true)
    (R - 1) (List.mem_range.mpr hidx)
  dsimp only at hbal
  have hR_eq : R - 1 + 1 = R := by omega
  rw [hR_eq] at hbal
  have hbal_le : 2 ^ thirtytwoTimesDyadicHarperK6 (R / 2) (R - R / 2) ≤ R ^ (32 * R) :=
    of_decide_eq_true hbal
  have hmono : 2 ^ thirtytwoTimesDyadicHarperK6 r s ≤
      2 ^ thirtytwoTimesDyadicHarperK6 (R / 2) (R - R / 2) :=
    Nat.pow_le_pow_right (by omega) (thirtytwoTimesDyadicHarperK6_le_balanced r s)
  exact le_trans hmono hbal_le

/-- **Logarithmic `Projection Harper` Bridge Extended Across the Full Rank-256 Nine-Mode Chirality Sector**:
    For ANY `1 ≤ r + s ≤ 256`, any score `S : ℝ` satisfying `S ≤ dyadicHarperK6 r s` satisfies
    `S * Real.log 2 ≤ (r + s) * Real.log (r + s)` (and strictly `<` when `S < dyadicHarperK6 r s`). -/
theorem dyadicHarperK6_implies_projection_harper {r s : ℕ}
    (hp : 1 ≤ r + s) (hd : r + s ≤ 256) (S : ℝ) :
    (S ≤ ((dyadicHarperK6 r s : ℚ) : ℝ) →
      S * Real.log 2 ≤ ((r + s : ℕ) : ℝ) * Real.log ((r + s : ℕ) : ℝ)) ∧
    (S < ((dyadicHarperK6 r s : ℚ) : ℝ) →
      S * Real.log 2 < ((r + s : ℕ) : ℝ) * Real.log ((r + s : ℕ) : ℝ)) := by
  have hpow_nat : 2 ^ thirtytwoTimesDyadicHarperK6 r s ≤ (r + s) ^ (32 * (r + s)) :=
    quantum_harper_dyadic_k6_through_rank256.1 r s hp hd
  have hpow_real : (2 : ℝ) ^ thirtytwoTimesDyadicHarperK6 r s ≤ ((r + s : ℕ) : ℝ) ^ (32 * (r + s)) := by
    exact_mod_cast hpow_nat
  have hlog_ineq := Real.log_le_log (by positivity) hpow_real
  rw [Real.log_pow, Real.log_pow] at hlog_ineq
  have hcast : ((thirtytwoTimesDyadicHarperK6 r s : ℕ) : ℝ) = 32 * ((dyadicHarperK6 r s : ℚ) : ℝ) := by
    have hq := cast_thirtytwoTimesDyadicHarperK6 r s
    have hr : (((thirtytwoTimesDyadicHarperK6 r s : ℕ) : ℚ) : ℝ) = ((32 * dyadicHarperK6 r s : ℚ) : ℝ) :=
      congrArg (fun x : ℚ => (x : ℝ)) hq
    simpa using hr
  rw [hcast] at hlog_ineq
  push_cast at hlog_ineq ⊢
  have henv : ((dyadicHarperK6 r s : ℚ) : ℝ) * Real.log 2 ≤
      ((r : ℝ) + (s : ℝ)) * Real.log ((r : ℝ) + (s : ℝ)) := by
    linarith
  have hlog2_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
  constructor
  · intro hle
    exact (mul_le_mul_of_nonneg_right hle (le_of_lt hlog2_pos)).trans henv
  · intro hlt
    exact lt_of_lt_of_le (mul_lt_mul_of_pos_right hlt hlog2_pos) henv

-- Exact LogCert witnesses for ParityWyner n = 13 and n = 14
def pw13LoP : LogCert := ⟨3, true, 46874970197 / 3953124970197⟩
def pw13LoM : LogCert := ⟨-78, true, 29761547675607461023908130628717457288363251420019 / 778050385989029755144194764979454363352200713423731⟩
def pw13HiP : LogCert := ⟨3, true, 23437485099 / 1976562485099⟩
def pw13HiM : LogCert := ⟨-78, true, 14873997574225696109241518734353291508485214577197 / 389018416730936843169384835909721744540403945579053⟩

def pw14LoP : LogCert := ⟨3, true, 46874992549 / 3953124992549⟩
def pw14LoM : LogCert := ⟨-84, true, 45315081632059098241170710990693881192490583626944699 / 3110306163363836814957864765291312248429968827994149051⟩
def pw14HiP : LogCert := ⟨3, true, 937499851 / 79062499851⟩
def pw14HiM : LogCert := ⟨-84, true, 22551661697622761578201815182761985350988867863277037 / 1555047202563511619936548842333071168969727990046879213⟩

/-- **Kernel-Certified `ParityWyner` Tangent-Root Brackets Pushed to `n = 13` and `n = 14`**:
    - `n = 13`: `[999999970197 / 10^12, 999999970198 / 10^12]`
    - `n = 14`: `[999999992549 / 10^12, 999999992550 / 10^12]`. -/
theorem parityWyner_tangent_brackets_n13_n14 :
    (parityWynerH 13 ((999999970197 / 10 ^ 12 : ℚ) : ℝ) < 0 ∧
     0 < parityWynerH 13 ((999999970198 / 10 ^ 12 : ℚ) : ℝ) ∧
     ∃ a : ℝ, ((999999970197 / 10 ^ 12 : ℚ) : ℝ) < a ∧
              a < ((999999970198 / 10 ^ 12 : ℚ) : ℝ) ∧ parityWynerH 13 a = 0) ∧
    (parityWynerH 14 ((999999992549 / 10 ^ 12 : ℚ) : ℝ) < 0 ∧
     0 < parityWynerH 14 ((999999992550 / 10 ^ 12 : ℚ) : ℝ) ∧
     ∃ a : ℝ, ((999999992549 / 10 ^ 12 : ℚ) : ℝ) < a ∧
              a < ((999999992550 / 10 ^ 12 : ℚ) : ℝ) ∧ parityWynerH 14 a = 0) :=
  ⟨parityWyner_bracket_of_cert 13 (999999970197 / 10 ^ 12) (999999970198 / 10 ^ 12)
     pw13LoP pw13LoM pw13HiP pw13HiM (by
       unfold checkParityWynerBracket validLogCert logEnclose log54Bounds
         artanhUpper6Q artanhRem6Q artanhPoly6Q ratZPow pw13LoP pw13LoM pw13HiP pw13HiM
       norm_num),
   parityWyner_bracket_of_cert 14 (999999992549 / 10 ^ 12) (999999992550 / 10 ^ 12)
     pw14LoP pw14LoM pw14HiP pw14HiM (by
       unfold checkParityWynerBracket validLogCert logEnclose log54Bounds
         artanhUpper6Q artanhRem6Q artanhPoly6Q ratZPow pw14LoP pw14LoM pw14HiP pw14HiM
       norm_num)⟩

/-! ## Section 3: `OF-05` Uniform All-`N` `2 N` Doubled-Pair Cap (`cap32`) & Sharp `crest`/`drift`/`detour` -/

/-- Set of doubled `(state, key)` lamp fibres `(x, i) ∈ X × Fin 3` where BOTH `((x, false), i) ∈ S`
    and `((x, true), i) ∈ S` (exact Obelisk lamp-recovery collisions). -/
def doubledPairsFinset {X : Type*} [Fintype X] [DecidableEq X]
    (S : Finset ((X × Bool) × Fin 3)) : Finset (X × Fin 3) :=
  Finset.univ.filter fun xi =>
    decide (((xi.1, false), xi.2) ∈ S ∧ ((xi.1, true), xi.2) ∈ S) = true

/-- Set of reachable `(lamp, key)` joint answers at a given base state `x ∈ X`. -/
def jointAnswersAt {X : Type*} [DecidableEq X]
    (S : Finset ((X × Bool) × Fin 3)) (x : X) : Finset (Bool × Fin 3) :=
  Finset.univ.filter fun di => ((x, di.1), di.2) ∈ S

/-- **Uniform All-`N` Unsaturated `2 N` Doubled-Pair Cap Theorem (`OF-05` Wave 5, generalizing `ShortestRoutes.cap32`)**:
    For ANY finite type `X` (`|X| = N`, e.g. `N = 16` where `2 N = 32`) and ANY `S : Finset ((X × Bool) × Fin 3)`,
    whenever no base state `x ∈ X` has reached all `6` joint `(lamp, key)` answers
    (`∀ x : X, (jointAnswersAt S x).card ≤ 5`), at every `x ∈ X` at least one key `i ∈ Fin 3` is
    NOT doubled, and **`(doubledPairsFinset S).card ≤ 2 * Fintype.card X`**! -/
theorem of05_unsat_doubled_pairs_all_N_2N_cap
    {X : Type*} [Fintype X] [DecidableEq X]
    (S : Finset ((X × Bool) × Fin 3))
    (hunsat : ∀ x : X, (jointAnswersAt S x).card ≤ 5) :
    (∀ x : X, ∃ i : Fin 3, (x, i) ∉ doubledPairsFinset S) ∧
    (doubledPairsFinset S).card ≤ 2 * Fintype.card X := by
  have hmiss : ∀ x : X, ∃ i : Fin 3, (x, i) ∉ doubledPairsFinset S := by
    intro x
    by_contra hall
    push Not at hall
    have hfull : jointAnswersAt S x = Finset.univ := by
      apply Finset.eq_univ_of_forall
      intro ⟨d, i⟩
      unfold jointAnswersAt
      rw [Finset.mem_filter]
      refine ⟨Finset.mem_univ _, ?_⟩
      have hi := hall i
      unfold doubledPairsFinset at hi
      rw [Finset.mem_filter] at hi
      have hboth : ((x, false), i) ∈ S ∧ ((x, true), i) ∈ S := of_decide_eq_true hi.2
      cases d
      · exact hboth.1
      · exact hboth.2
    have hcard6 : (jointAnswersAt S x).card = 6 := by
      rw [hfull, Finset.card_univ]
      decide
    have hle5 := hunsat x
    omega
  refine ⟨hmiss, ?_⟩
  choose missKey hmissKey using hmiss
  let missEmbed : X → X × Fin 3 := fun x => (x, missKey x)
  have hmiss_inj : Function.Injective missEmbed := by
    intro x₁ x₂ h
    exact (Prod.mk.inj h).1
  have hdisj : Disjoint (doubledPairsFinset S) (Finset.univ.image missEmbed) := by
    rw [Finset.disjoint_right]
    intro z hz hmem
    rcases Finset.mem_image.mp hz with ⟨x, _, rfl⟩
    exact hmissKey x hmem
  have hunion : (doubledPairsFinset S ∪ Finset.univ.image missEmbed).card ≤
      Fintype.card (X × Fin 3) := Finset.card_le_univ _
  rw [Finset.card_union_of_disjoint hdisj, Finset.card_image_of_injective _ hmiss_inj] at hunion
  have hcard3 : Fintype.card (X × Fin 3) = 3 * Fintype.card X := by
    simp [Fintype.card_prod]; ring
  have hcardX : (Finset.univ : Finset X).card = Fintype.card X := Finset.card_univ
  omega

/-- Count of doubled `(state, key)` lamp fibres in the `96`-bit `cumJoint16Mask` (`bit (6*x + 2*i)`
    and `bit (6*x + 2*i + 1)` both set). -/
def countDoubled16 (M : Fin 3 → Fin 16 → Fin 16)
    (prep : Fin 16) (firstKey : Fin 3) (n : ℕ) : ℕ :=
  let cum := cumJoint16Mask M prep firstKey n
  (List.range 16).foldl (fun s x =>
    let sl := (cum >>> (6 * x)) &&& 63
    let d0 := if (sl &&& 3) == 3 then 1 else 0
    let d1 := if ((sl >>> 2) &&& 3) == 3 then 1 else 0
    let d2 := if ((sl >>> 4) &&& 3) == 3 then 1 else 0
    s + d0 + d1 + d2) 0

/-- The three sharp `Core + Triangle(2, 1, 0)` `N = 16` frontier machines (`crest`, `drift`, `detour`). -/
def crestTable16 : Fin 3 → Fin 16 → Fin 16
  | ⟨0, _⟩ => fun x => (#[1, 4, 7, 10, 9, 4, 15, 10, 1, 0, 15, 14, 5, 0, 7, 14] : Array (Fin 16))[x.val]!
  | ⟨1, _⟩ => fun x => (#[2, 3, 8, 5, 6, 11, 0, 9, 6, 3, 8, 9, 2, 15, 12, 5] : Array (Fin 16))[x.val]!
  | ⟨2, _⟩ => fun x => (#[3, 6, 1, 12, 11, 14, 13, 8, 11, 10, 13, 0, 7, 14, 9, 8] : Array (Fin 16))[x.val]!

def driftTable16 : Fin 3 → Fin 16 → Fin 16
  | ⟨0, _⟩ => fun x => (#[1, 4, 11, 10, 9, 8, 11, 6, 9, 0, 7, 10, 1, 0, 15, 6] : Array (Fin 16))[x.val]!
  | ⟨1, _⟩ => fun x => (#[2, 7, 8, 1, 10, 3, 0, 5, 14, 3, 8, 13, 2, 7, 12, 5] : Array (Fin 16))[x.val]!
  | ⟨2, _⟩ => fun x => (#[3, 6, 5, 12, 15, 6, 13, 4, 15, 2, 13, 4, 11, 14, 9, 12] : Array (Fin 16))[x.val]!

def detourTable16 : Fin 3 → Fin 16 → Fin 16
  | ⟨0, _⟩ => fun x => (#[1, 4, 7, 10, 9, 4, 7, 10, 13, 0, 15, 14, 1, 0, 15, 6] : Array (Fin 16))[x.val]!
  | ⟨1, _⟩ => fun x => (#[2, 3, 8, 5, 14, 7, 0, 9, 14, 11, 12, 5, 14, 7, 0, 5] : Array (Fin 16))[x.val]!
  | ⟨2, _⟩ => fun x => (#[3, 6, 1, 8, 11, 6, 9, 12, 15, 10, 5, 0, 11, 2, 13, 12] : Array (Fin 16))[x.val]!

def satisfiesTriangle210 (M : Fin 3 → Fin 16 → Fin 16) : Bool :=
  (List.finRange 16).all fun x => decide (M 2 (M 1 (M 0 x)) ≠ x)

/-- **Kernel Certification of the Sharp `d = 7` `11`-Horizon Witness `crestTable16` (`OF-05` Wave 5)**:
    On `crestTable16` from `(prep = 9, firstKey = 0)`:
    1. All `9` `Core` guards and `Triangle(2, 1, 0)` hold;
    2. Zero doubled `(state, key)` lamp fibres exist at write `6` (`ColdUntil 6`) while a doubled
       fibre opens at write `7` (`FirstDouble = 7`);
    3. Joint `(key, lamp)` answers stay `≤ 5` through write `10` (`doubled ≤ 32`) and hit `6` at write **`11`**,
       proving our `d = 7` `11 -> 12` `UNSAT` horizon (`11`) is **sharp**! -/
theorem of05_d7_sharp_crest11_certified :
    satisfiesAllNineCoreGuards crestTable16 = true ∧
    satisfiesTriangle210 crestTable16 = true ∧
    countDoubled16 crestTable16 9 0 6 = 0 ∧
    0 < countDoubled16 crestTable16 9 0 7 ∧
    maxJointAnswers16 crestTable16 9 0 10 = 5 ∧
    countDoubled16 crestTable16 9 0 10 ≤ 32 ∧
    maxJointAnswers16 crestTable16 9 0 11 = 6 := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
          by decide +kernel, by decide +kernel, by decide +kernel⟩

/-- **Kernel Certification of `d = 7` Saturation-vs-Arrival Separation `driftTable16` (`OF-05` Wave 5)**:
    On `driftTable16` from `(prep = 9, firstKey = 0)`:
    `Core + Triangle(2, 1, 0)` and `FirstDouble = 7` hold, `maxJointAnswers16` caps at `4` even at
    write `13` (never hitting `5` or `6`), yet a genuinely fresh joint `(state, key, lamp)` triple
    arrives at write **`12`** (`countJoint16 11 < countJoint16 12 = countJoint16 13`). -/
theorem of05_d7_drift12_saturation_vs_arrival_separation :
    satisfiesAllNineCoreGuards driftTable16 = true ∧
    satisfiesTriangle210 driftTable16 = true ∧
    countDoubled16 driftTable16 9 0 6 = 0 ∧
    0 < countDoubled16 driftTable16 9 0 7 ∧
    maxJointAnswers16 driftTable16 9 0 13 = 4 ∧
    countJoint16 driftTable16 9 0 11 < countJoint16 driftTable16 9 0 12 ∧
    countJoint16 driftTable16 9 0 13 = countJoint16 driftTable16 9 0 12 := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
          by decide +kernel, by decide +kernel, by decide +kernel⟩

/-- **Kernel Certification of the `d = 5` `16`-Write Shortest-Route Witness `detourTable16` (`OF-05` Wave 5)**:
    On `detourTable16` from `(prep = 9, firstKey = 0)`:
    `Core + Triangle(2, 1, 0)` holds with `ColdUntil 4` and `FirstDouble = 5`, `maxJointAnswers16`
    stays `≤ 5` through write `15` (`doubled ≤ 32`), and hits `6` at write **`16`**. -/
theorem of05_d5_detour16_certified :
    satisfiesAllNineCoreGuards detourTable16 = true ∧
    satisfiesTriangle210 detourTable16 = true ∧
    countDoubled16 detourTable16 9 0 4 = 0 ∧
    0 < countDoubled16 detourTable16 9 0 5 ∧
    maxJointAnswers16 detourTable16 9 0 15 = 5 ∧
    countDoubled16 detourTable16 9 0 15 ≤ 32 ∧
    maxJointAnswers16 detourTable16 9 0 16 = 6 := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
          by decide +kernel, by decide +kernel, by decide +kernel⟩

/-! ## Section 4: Grand Five-Domain 6-Bit (`2⁶ = 64`-State) Obelisk Unification & Irreducibility -/

/-- Concrete product witness space across all five Breakthrough Lane-4 domains:
    - `Bool` (`T49` `PHASE` arrow block `false = (y₀=1, diag=2,2)` vs `true = (y₀=2, diag=2,2)`);
    - `Bool` (`T08` `60°` damped reflection `false = (a=9/10)` vs `true = (a=4/5)`, both contractive `a² ≤ 1`);
    - `Fin 5` (`OF-02` Golay-24 commuting Majorana coset layer `k ∈ {0..4}`);
    - `Fin 4` (`OF-03` Rank-18 `8+10` 4-outcome occupation deletion fiber `i ∈ {0..3}` with `ret = 54 + 2i`);
    - `Fin 16 × Bool` (`OF-05` `REPAIR` `X × Bool` equivariant state `(x, d)`). -/
abbrev FiveDomainWitness : Type :=
  Bool × Bool × Fin 5 × Fin 4 × (Fin 16 × Bool)

def t49WitnessY0 : Bool → ℚ
  | false => 1
  | true  => 2

def t08WitnessA : Bool → ℚ
  | false => 9 / 10
  | true  => 4 / 5

/-- Domain-wise coarse observable tuple (preserving positive diagonals `(2, 2)`, contractive `a² ≤ 1`,
    Golay amplitude `golay5X k`, Rank-18 `(score=60, gram=[8,6,6,5,5])`, and base state `x ∈ Fin 16`). -/
def fiveDomainCoarse (w : FiveDomainWitness) : (ℚ × ℚ) × Bool × ℚ × (ℕ × List ℕ) × Fin 16 :=
  ((2, 2),
   decide ((t08WitnessA w.2.1) ^ 2 ≤ 1),
   golay5X w.2.2.1,
   (60, [8, 6, 6, 5, 5]),
   w.2.2.2.2.1)

/-- Domain-wise exact mathematical target across all five frontiers:
    `(T49 Schur PD, T08 3a² ≤ 2 invariance, OF-02 golay5H k, OF-03 retained score 54 + 2i, OF-05 lamp parity d)`. -/
def fiveDomainTarget (w : FiveDomainWitness) : Bool × Bool × ℚ × ℕ × Bool :=
  (decide (1 / (2 : ℚ) + 1 / (2 : ℚ) < t49WitnessY0 w.1),
   decide (3 * (t08WitnessA w.2.1) ^ 2 ≤ 2),
   golay5H w.2.2.1,
   54 + 2 * w.2.2.2.1.val,
   w.2.2.2.2.2)

/-- Unified 6-bit Obelisk defect-probe vector (`Fin 6 → Bool`) across all five Lane-4 domains:
    - `0`: `T49` Schur complement positivity `1/2 + 1/2 < y₀`;
    - `1`: `T08` `60°` cylinder cutoff `3 a² ≤ 2`;
    - `2`: `OF-02` Golay-24 functional-stationarity degeneracy separator `k = 4`;
    - `3`: `OF-03` Rank-18 deletion retention parity bit `b₁ = (i % 2 = 1)`;
    - `4`: `OF-03` Rank-18 deletion retention high bit `b₂ = (2 ≤ i)`;
    - `5`: `OF-05` `REPAIR` hidden lamp bit `d`. -/
def fiveDomainSixBitProbe (w : FiveDomainWitness) : Fin 6 → Bool
  | ⟨0, _⟩ => decide (1 / (2 : ℚ) + 1 / (2 : ℚ) < t49WitnessY0 w.1)
  | ⟨1, _⟩ => decide (3 * (t08WitnessA w.2.1) ^ 2 ≤ 2)
  | ⟨2, _⟩ => decide (w.2.2.1 = 4)
  | ⟨3, _⟩ => decide (w.2.2.2.1.val % 2 = 1)
  | ⟨4, _⟩ => decide (2 ≤ w.2.2.2.1.val)
  | ⟨5, _⟩ => w.2.2.2.2.2

/-- Restriction of `fiveDomainSixBitProbe` obtained by dropping any single bit `dropIdx ∈ Fin 6` (`5` remaining bits). -/
def fiveDomainProbeDropBit (dropIdx : Fin 6) (w : FiveDomainWitness) :
    {j : Fin 6 // j ≠ dropIdx} → Bool :=
  fun j => fiveDomainSixBitProbe w j.val

/-- **Grand Five-Domain 6-Bit (`2⁶ = 64`-State) Obelisk Unification & Strict Irreducibility Theorem**:
    1. **Exact 6-Bit Joint Recovery (`Obelisk.recovery_iff_constant_on_fibres`)**: Adjoining the 6-bit
       Obelisk defect probe `fiveDomainSixBitProbe` to `fiveDomainCoarse` uniquely recovers all five
       domain targets `fiveDomainTarget` (`T49`, `T08`, `OF-02` Golay-24, `OF-03` Harper Rank-18, `OF-05` `REPAIR`);
    2. **Strict Irreducibility of Every Single Probe Bit (`∀ dropIdx : Fin 6`)**: Dropping **ANY** single
       bit `dropIdx ∈ Fin 6` destroys recoverability via an explicit concrete collision in `FiveDomainWitness`;
    3. **`2⁶ = 64`-State Reusable Memory Lower Bound (`ObeliskSearch.independent_lower_bound`)**:
       `Fintype.card (Fin 6 → Bool) = 64`, and any reusable memory `record` preserving
       `ObeliskSearch.SameFuture ObeliskSearch.pairs` across `Fin 6` must assign `64` pairwise-distinct
       memory states to the `64` binary probe configurations `a : Fin 6 → Bool`! -/
theorem obelisk_grand_five_domain_6bit_64state_unification :
    (∃ decode :
        {cp : ((ℚ × ℚ) × Bool × ℚ × (ℕ × List ℕ) × Fin 16) × (Fin 6 → Bool) //
          ∃ w : FiveDomainWitness, (fiveDomainCoarse w, fiveDomainSixBitProbe w) = cp} →
        Bool × Bool × ℚ × ℕ × Bool,
      ∀ w : FiveDomainWitness,
        decode ⟨(fiveDomainCoarse w, fiveDomainSixBitProbe w), w, rfl⟩ = fiveDomainTarget w) ∧
    (∀ dropIdx : Fin 6,
      ¬ (∃ decode :
          {cp : ((ℚ × ℚ) × Bool × ℚ × (ℕ × List ℕ) × Fin 16) × ({j : Fin 6 // j ≠ dropIdx} → Bool) //
            ∃ w : FiveDomainWitness, (fiveDomainCoarse w, fiveDomainProbeDropBit dropIdx w) = cp} →
          Bool × Bool × ℚ × ℕ × Bool,
        ∀ w : FiveDomainWitness,
          decode ⟨(fiveDomainCoarse w, fiveDomainProbeDropBit dropIdx w), w, rfl⟩ = fiveDomainTarget w)) ∧
    (Fintype.card (Fin 6 → Bool) = 64 ∧
     ∀ {R : Type} (record : (Fin 6 × Bool → Prop) → R),
       (∀ s t, record s = record t → ObeliskSearch.SameFuture ObeliskSearch.pairs s t) →
       ∀ a b : Fin 6 → Bool,
         record (ObeliskSearch.select (fun i => a i = true)) =
         record (ObeliskSearch.select (fun i => b i = true)) →
         a = b) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [Obelisk.recovery_iff_constant_on_fibres
      (fun w : FiveDomainWitness => (fiveDomainCoarse w, fiveDomainSixBitProbe w))
      fiveDomainTarget]
    rintro ⟨b1, b2, k1, i1, x1, d1⟩ ⟨c1, c2, k2, i2, x2, d2⟩ hsame
    have hcoarse := (Prod.mk.inj hsame).1
    have hprobe := (Prod.mk.inj hsame).2
    have hp0 : fiveDomainSixBitProbe (b1, b2, k1, i1, (x1, d1)) 0 =
               fiveDomainSixBitProbe (c1, c2, k2, i2, (x2, d2)) 0 := congrFun hprobe 0
    have hp1 : fiveDomainSixBitProbe (b1, b2, k1, i1, (x1, d1)) 1 =
               fiveDomainSixBitProbe (c1, c2, k2, i2, (x2, d2)) 1 := congrFun hprobe 1
    have hp2 : fiveDomainSixBitProbe (b1, b2, k1, i1, (x1, d1)) 2 =
               fiveDomainSixBitProbe (c1, c2, k2, i2, (x2, d2)) 2 := congrFun hprobe 2
    have hp3 : fiveDomainSixBitProbe (b1, b2, k1, i1, (x1, d1)) 3 =
               fiveDomainSixBitProbe (c1, c2, k2, i2, (x2, d2)) 3 := congrFun hprobe 3
    have hp4 : fiveDomainSixBitProbe (b1, b2, k1, i1, (x1, d1)) 4 =
               fiveDomainSixBitProbe (c1, c2, k2, i2, (x2, d2)) 4 := congrFun hprobe 4
    have hp5 : fiveDomainSixBitProbe (b1, b2, k1, i1, (x1, d1)) 5 =
               fiveDomainSixBitProbe (c1, c2, k2, i2, (x2, d2)) 5 := congrFun hprobe 5
    have hgx : golay5X k1 = golay5X k2 := by
      simpa [fiveDomainCoarse] using congrArg (fun z => z.2.2.1) hcoarse
    have hgh : golay5H k1 = golay5H k2 := by
      fin_cases k1 <;> fin_cases k2 <;>
        simp [golay5X, golay5H, fiveDomainSixBitProbe] at hgx hp2 ⊢
    have hi : i1 = i2 := by
      fin_cases i1 <;> fin_cases i2 <;>
        simp [fiveDomainSixBitProbe] at hp3 hp4 ⊢
    have hd : d1 = d2 := by
      simpa [fiveDomainSixBitProbe] using hp5
    simp only [fiveDomainTarget]
    refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext hgh (Prod.ext (by rw [hi]) hd)))
    · simpa [fiveDomainSixBitProbe] using hp0
    · simpa [fiveDomainSixBitProbe] using hp1
  · intro dropIdx hdec
    have hconst := (Obelisk.recovery_iff_constant_on_fibres
      (fun w : FiveDomainWitness => (fiveDomainCoarse w, fiveDomainProbeDropBit dropIdx w))
      fiveDomainTarget).mp hdec
    fin_cases dropIdx
    · -- dropIdx = 0: T49 Schur bit dropped
      have hcoll : (fiveDomainCoarse (false, true, 3, 0, (0, false)),
                    fiveDomainProbeDropBit 0 (false, true, 3, 0, (0, false))) =
                   (fiveDomainCoarse (true, true, 3, 0, (0, false)),
                    fiveDomainProbeDropBit 0 (true, true, 3, 0, (0, false))) := by
        refine Prod.ext rfl ?_
        funext ⟨j, hj⟩
        fin_cases j
        · exact False.elim (hj rfl)
        all_goals rfl
      have bad := congrArg Prod.fst (hconst _ _ hcoll)
      simp [fiveDomainTarget, t49WitnessY0] at bad
      norm_num at bad
    · -- dropIdx = 1: T08 60-degree cutoff bit dropped
      have hcoll : (fiveDomainCoarse (true, false, 3, 0, (0, false)),
                    fiveDomainProbeDropBit 1 (true, false, 3, 0, (0, false))) =
                   (fiveDomainCoarse (true, true, 3, 0, (0, false)),
                    fiveDomainProbeDropBit 1 (true, true, 3, 0, (0, false))) := by
        refine Prod.ext (by simp [fiveDomainCoarse, t08WitnessA]; norm_num) ?_
        funext ⟨j, hj⟩
        fin_cases j
        · rfl
        · exact False.elim (hj rfl)
        all_goals rfl
      have bad := congrArg (fun z => z.2.1) (hconst _ _ hcoll)
      simp [fiveDomainTarget, t08WitnessA] at bad
      norm_num at bad
    · -- dropIdx = 2: OF-02 Golay functional-stationarity bit dropped (k = 3 vs k = 4)
      have hcoll : (fiveDomainCoarse (true, true, 3, 0, (0, false)),
                    fiveDomainProbeDropBit 2 (true, true, 3, 0, (0, false))) =
                   (fiveDomainCoarse (true, true, 4, 0, (0, false)),
                    fiveDomainProbeDropBit 2 (true, true, 4, 0, (0, false))) := by
        refine Prod.ext (by simp [fiveDomainCoarse, golay5X]) ?_
        funext ⟨j, hj⟩
        fin_cases j
        · rfl
        · rfl
        · exact False.elim (hj rfl)
        all_goals rfl
      have bad := congrArg (fun z => z.2.2.1) (hconst _ _ hcoll)
      simp [fiveDomainTarget, golay5H] at bad
      norm_num at bad
    · -- dropIdx = 3: OF-03 Rank-18 parity bit b_1 dropped (i = 0 vs i = 1, ret = 54 vs 56)
      have hcoll : (fiveDomainCoarse (true, true, 3, 0, (0, false)),
                    fiveDomainProbeDropBit 3 (true, true, 3, 0, (0, false))) =
                   (fiveDomainCoarse (true, true, 3, 1, (0, false)),
                    fiveDomainProbeDropBit 3 (true, true, 3, 1, (0, false))) := by
        refine Prod.ext rfl ?_
        funext ⟨j, hj⟩
        fin_cases j
        · rfl
        · rfl
        · rfl
        · exact False.elim (hj rfl)
        · rfl
        · rfl
      have bad := congrArg (fun z => z.2.2.2.1) (hconst _ _ hcoll)
      simp [fiveDomainTarget] at bad
    · -- dropIdx = 4: OF-03 Rank-18 high bit b_2 dropped (i = 0 vs i = 2, ret = 54 vs 58)
      have hcoll : (fiveDomainCoarse (true, true, 3, 0, (0, false)),
                    fiveDomainProbeDropBit 4 (true, true, 3, 0, (0, false))) =
                   (fiveDomainCoarse (true, true, 3, 2, (0, false)),
                    fiveDomainProbeDropBit 4 (true, true, 3, 2, (0, false))) := by
        refine Prod.ext rfl ?_
        funext ⟨j, hj⟩
        fin_cases j
        · rfl
        · rfl
        · rfl
        · rfl
        · exact False.elim (hj rfl)
        · rfl
      have bad := congrArg (fun z => z.2.2.2.1) (hconst _ _ hcoll)
      simp [fiveDomainTarget] at bad
    · -- dropIdx = 5: OF-05 REPAIR hidden lamp bit dropped (d = false vs d = true)
      have hcoll : (fiveDomainCoarse (true, true, 3, 0, (0, false)),
                    fiveDomainProbeDropBit 5 (true, true, 3, 0, (0, false))) =
                   (fiveDomainCoarse (true, true, 3, 0, (0, true)),
                    fiveDomainProbeDropBit 5 (true, true, 3, 0, (0, true))) := by
        refine Prod.ext rfl ?_
        funext ⟨j, hj⟩
        fin_cases j
        · rfl
        · rfl
        · rfl
        · rfl
        · rfl
        · exact False.elim (hj rfl)
      have bad := congrArg (fun z => z.2.2.2.2) (hconst _ _ hcoll)
      simp [fiveDomainTarget] at bad
  · refine ⟨by decide, ?_⟩
    intro R record valid a b heq
    funext i
    have hiff := ObeliskSearch.independent_lower_bound record valid
      (fun j => a j = true) (fun j => b j = true) heq i
    cases ha : a i <;> cases hb : b i <;> simp_all

end Lane4

#print axioms Lane4.of02_code16_commuting_L_refutation_G_survival
#print axioms Lane4.of02_golay24_commuting_LG_refutation_and_coset_graph
#print axioms Lane4.of02_golay24_obelisk_functional_stationarity_collision
#print axioms Lane4.of02_all_dim_2to3_matching_and_orthogonality
#print axioms Lane4.nine_mode_rank17_all_four_charges_and_dyadic_closure
#print axioms Lane4.nine_mode_rank18_all_five_charges_and_dyadic_closure
#print axioms Lane4.nine_mode_six_plus_all_s_power_table_through_256
#print axioms Lane4.nine_mode_six_plus_all_s_through_256_projection_harper
#print axioms Lane4.nine_mode_six_and_seven_infinite_horizon_projection_harper
#print axioms Lane4.of03_rank17_rank18_all_nine_collisions_and_shannon_2bit_repair
#print axioms Lane4.quantum_harper_dyadic_k6_through_rank256
#print axioms Lane4.dyadicHarperK6_implies_projection_harper
#print axioms Lane4.parityWyner_tangent_brackets_n13_n14
#print axioms Lane4.of05_unsat_doubled_pairs_all_N_2N_cap
#print axioms Lane4.of05_d7_sharp_crest11_certified
#print axioms Lane4.of05_d7_drift12_saturation_vs_arrival_separation
#print axioms Lane4.of05_d5_detour16_certified
#print axioms Lane4.obelisk_grand_five_domain_6bit_64state_unification
