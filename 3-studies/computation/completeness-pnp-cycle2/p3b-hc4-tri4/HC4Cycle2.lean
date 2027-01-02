import ObeliskV6.Analysis.Complexity.HC4Nine
import Mathlib.LinearAlgebra.Basis.VectorSpace

open SinkTwo Nine Nine.Target Finset
open scoped Classical

noncomputable section

namespace SinkTwo.Dag
variable {s n : ℕ} (D : Dag n s)

/-- Mod-16 truncation of the signed omission series `D.series t = W_D(t) / 2^(n - s)`:
    retains `|m| = 0, 1, 2, 3` and drops `|m| ≥ 4` since `16 ∣ 2^|m|`. -/
theorem logFour (t : X n) :
    16 ∣ D.series t - (D.layer t ∅ +
      2 * ∑ i : Fin s, D.layer t {i} +
      4 * ∑ m ∈ (univ : Finset (Fin s)).powersetCard 2, D.layer t m +
      8 * ∑ m ∈ (univ : Finset (Fin s)).powersetCard 3, D.layer t m) := by
  let u := (univ : Finset (Fin s)).powerset
  let g (m : Finset (Fin s)) :=
    (if m = ∅ then D.layer t ∅ else 0) +
    2 * (∑ i : Fin s, if m = {i} then D.layer t {i} else 0) +
    4 * (if m.card = 2 then D.layer t m else 0) +
    8 * (if m.card = 3 then D.layer t m else 0)
  have h2 : u.filter (fun m => m.card = 2) = (univ : Finset (Fin s)).powersetCard 2 := by
    ext; simp [u]
  have h3 : u.filter (fun m => m.card = 3) = (univ : Finset (Fin s)).powersetCard 3 := by
    ext; simp [u]
  have eq : (∑ m ∈ u, g m) = D.layer t ∅ + 2 * (∑ i : Fin s, D.layer t {i}) +
      4 * ∑ m ∈ (univ : Finset (Fin s)).powersetCard 2, D.layer t m +
      8 * ∑ m ∈ (univ : Finset (Fin s)).powersetCard 3, D.layer t m := by
    unfold g
    rw [sum_add_distrib, sum_add_distrib, sum_add_distrib,
      ← mul_sum, ← mul_sum, ← mul_sum,
      ← sum_filter (fun m : Finset (Fin s) => m.card = 2), h2,
      ← sum_filter (fun m : Finset (Fin s) => m.card = 3), h3,
      sum_comm (s := u)]
    simp [u]
  rw [← eq, series, ← sum_sub_distrib]
  apply dvd_sum
  intro m _
  by_cases e : m = ∅
  · subst m; simp [g]
  by_cases d1 : m.card = 1
  · obtain ⟨i, rfl⟩ := card_eq_one.mp d1
    simp [g]
  have ne1 : ∀ i, m ≠ {i} := fun i hi => d1 (by simp [hi])
  by_cases d2 : m.card = 2
  · simp [g, e, ne1, d2]
  by_cases d3 : m.card = 3
  · simp [g, e, ne1, d3]
  simp only [g, e, ne1, d2, d3, ↓reduceIte, sum_const_zero, mul_zero, add_zero, sub_zero]
  have hpos := card_pos.mpr (nonempty_iff_ne_empty.mpr e)
  exact dvd_mul_of_dvd_left (show (16 : ℤ) ∣ 2 ^ m.card from
    pow_dvd_pow (2 : ℤ) (show 4 ≤ m.card by omega)) _

end SinkTwo.Dag

namespace HC4Cycle2

/-!
## Part 1: Coupled Two-Triangle Cubic `tri2` (`9` variables)
-/

def tri1 (x : X 9) : K :=
  x 0 * x 1 * x 6 + x 1 * x 2 * x 7 + x 2 * x 0 * x 8

def tri2 (x : X 9) : K :=
  x 0 * x 1 * x 6 + x 1 * x 2 * x 7 + x 2 * x 0 * x 8 +
  x 3 * x 4 * x 6 + x 4 * x 5 * x 7 + x 5 * x 3 * x 8

/-- Difference-ideal factorization in `(a+d, b+e, c+f)` coordinates:
    `tri2` vanishes identically on the 6D subspace `a=d, b=e, c=f`. -/
theorem tri2_diff_ideal (x : X 9) :
    tri2 x = (x 0 + x 3) * (x 1 * x 6 + x 5 * x 8) +
             (x 1 + x 4) * (x 2 * x 7 + x 3 * x 6) +
             (x 2 + x 5) * (x 0 * x 8 + x 4 * x 7) := by
  unfold tri2
  ring_nf
  simp [show (2 : K) = 0 by decide +kernel]

/-- The coupled shear `(a,b,c,d,e,f) ↦ (a+y, b+z, c+x, d+y, e+z, f+x)` shifts a single
    triangle by `x*y*z`, so two coupled triangles cancel `x*y*z + x*y*z = 0`, doubling
    the `GL(9, F_2)` stabilizer from `|S_3 × C_2| = 12` to `24`. -/
def coupledShear (x : X 9) : X 9 :=
  ![x 0 + x 7, x 1 + x 8, x 2 + x 6,
    x 3 + x 7, x 4 + x 8, x 5 + x 6,
    x 6, x 7, x 8]

theorem tri1_shear_residual (x : X 9) :
    tri1 (coupledShear x) = tri1 x + x 6 * x 7 * x 8 := by
  unfold tri1 coupledShear
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring_nf
  simp only [show (2 : K) = 0 by decide +kernel, show (3 : K) = 1 by decide +kernel]
  ring_nf

theorem tri2_coupled_shear (x : X 9) :
    tri2 (coupledShear x) = tri2 x := by
  unfold tri2 coupledShear
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring_nf
  simp only [show (2 : K) = 0 by decide +kernel, show (6 : K) = 0 by decide +kernel]
  ring_nf

/-- Embedding of the 3 shared coordinates `(x, y, z)` into `X 9`. -/
def embShared (u : X 3) : X 9 :=
  ![0, 0, 0, 0, 0, 0, u 0, u 1, u 2]

/-- Every nonzero direction in `span(x, y, z)` induces a non-constant (degree-2) derivative
    of `tri2`, forcing every XOR-AND DAG computing `tri2` to read all 3 independent linear
    directions of `(x, y, z)` across its AND gates. -/
theorem tri2_shared_dir_nontrivial (u : X 3) (hu : u ≠ 0) :
    ∃ x : X 9, tri2 (x + embShared u) + tri2 x ≠ tri2 (embShared u) + tri2 0 := by
  have h0 : tri2 (embShared u) + tri2 0 = 0 := by
    simp [tri2, embShared]
  rw [h0]
  by_cases h01 : u 0 = 1
  · refine ⟨![1, 1, 0, 0, 0, 0, 0, 0, 0], ?_⟩
    simp [tri2, embShared, h01]
  · have hu0 : u 0 = 0 := (bit (u 0)).resolve_right h01
    by_cases h11 : u 1 = 1
    · refine ⟨![0, 1, 1, 0, 0, 0, 0, 0, 0], ?_⟩
      simp [tri2, embShared, hu0, h11]
    · have hu1 : u 1 = 0 := (bit (u 1)).resolve_right h11
      have hu2 : u 2 = 1 := by
        rcases bit (u 2) with h20 | h21
        · exfalso; apply hu; funext i
          have hi : i = 0 ∨ i = 1 ∨ i = 2 := by omega
          rcases hi with rfl | rfl | rfl <;> simp [hu0, hu1, h20]
        · exact h21
      refine ⟨![1, 0, 1, 0, 0, 0, 0, 0, 0], ?_⟩
      simp [tri2, embShared, hu0, hu1, hu2]

theorem dag_run_shift_eq {n s : ℕ} (D : Dag n s) (v : X n)
    (hrow : ∀ i : Fin s, D.row i (v, 0) = 0) (x : X n) :
    D.run (x + v) = D.run x := by
  funext i
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    rw [D.ok (x + v) i, D.ok x i]
    have htri : D.row i (x + v, D.run (x + v)) = D.row i (x + v, D.run x) :=
      D.tri i (x + v) (D.run (x + v)) (D.run x) ih
    have split : (x + v, D.run x) = (x, D.run x) + (v, (0 : X s)) := by
      ext j <;> simp
    rw [htri, split, map_add, hrow i, add_zero]

theorem tri2_needs_all_three_shared_dirs {s : ℕ} (D : Dag 9 s)
    (hc : ∀ x : X 9, D.e + D.base 0 (x, D.run x) = tri2 x)
    (u : X 3) (hu : u ≠ 0)
    (hblind : ∀ i : Fin s, D.row i (embShared u, 0) = 0) : False := by
  obtain ⟨x, hx⟩ := tri2_shared_dir_nontrivial u hu
  apply hx
  have hshift (z : X 9) : tri2 (z + embShared u) + tri2 z = dot D.p (embShared u) := by
    rw [← hc (z + embShared u), ← hc z, dag_run_shift_eq D (embShared u) hblind z]
    simp only [Dag.base, zero_add, dotRight]
    abel_nf
    simp [show (2 : K) = 0 by decide +kernel]
  rw [hshift x, ← hshift 0, zero_add]

/-- Explicit 8-AND DAG for `tri2` (two 4-AND `tri4` blocks sharing `(x, y, z)`). -/
private def mkHom9 (f : V 9 8 → Pair) (h0 : f 0 = 0)
    (ha : ∀ u v, f (u + v) = f u + f v) : V 9 8 →+ Pair where
  toFun := f
  map_zero' := h0
  map_add' := ha

private def tri2RowFun (i : Fin 8) (w : V 9 8) : Pair :=
  let x := w.1
  let y := w.2
  match i with
  | ⟨0, _⟩ => (x 2 + x 6 + x 8, x 0 + x 6 + x 8)
  | ⟨1, _⟩ => (x 0 + x 1 + x 2 + x 6 + x 7, x 0 + x 6 + x 7)
  | ⟨2, _⟩ => (x 0 + x 1, x 2 + x 6 + y 0 + y 1)
  | ⟨3, _⟩ => (x 1 + y 2, x 1 + x 6 + y 0 + y 1)
  | ⟨4, _⟩ => (x 5 + x 6 + x 8, x 3 + x 6 + x 8)
  | ⟨5, _⟩ => (x 3 + x 4 + x 5 + x 6 + x 7, x 3 + x 6 + x 7)
  | ⟨6, _⟩ => (x 3 + x 4, x 5 + x 6 + y 4 + y 5)
  | ⟨7, _⟩ => (x 4 + y 6, x 4 + x 6 + y 4 + y 5)

private theorem tri2RowFun_zero (i : Fin 8) : tri2RowFun i 0 = 0 := by
  fin_cases i <;> simp [tri2RowFun]

private theorem tri2RowFun_add (i : Fin 8) (u v : V 9 8) :
    tri2RowFun i (u + v) = tri2RowFun i u + tri2RowFun i v := by
  fin_cases i <;> refine Prod.ext ?_ ?_ <;> simp [tri2RowFun] <;> ring

private def tri2RunFun (x : X 9) : X 8 :=
  let g0 := (x 2 + x 6 + x 8) * (x 0 + x 6 + x 8)
  let g1 := (x 0 + x 1 + x 2 + x 6 + x 7) * (x 0 + x 6 + x 7)
  let g2 := (x 0 + x 1) * (x 2 + x 6 + g0 + g1)
  let g3 := (x 1 + g2) * (x 1 + x 6 + g0 + g1)
  let g4 := (x 5 + x 6 + x 8) * (x 3 + x 6 + x 8)
  let g5 := (x 3 + x 4 + x 5 + x 6 + x 7) * (x 3 + x 6 + x 7)
  let g6 := (x 3 + x 4) * (x 5 + x 6 + g4 + g5)
  let g7 := (x 4 + g6) * (x 4 + x 6 + g4 + g5)
  ![g0, g1, g2, g3, g4, g5, g6, g7]

def tri2Dag8 : Dag 9 8 where
  row i := mkHom9 (tri2RowFun i) (tri2RowFun_zero i) (tri2RowFun_add i)
  d := 0
  p := ![0, 1, 0, 0, 1, 0, 0, 0, 0]
  b := ![0, 0, 1, 1, 0, 0, 1, 1]
  e := 0
  tri i x y z h := by
    fin_cases i
    · rfl
    · rfl
    · simp only [mkHom9, AddMonoidHom.coe_mk, ZeroHom.coe_mk, tri2RowFun]
      rw [h 0 (by decide), h 1 (by decide)]
    · simp only [mkHom9, AddMonoidHom.coe_mk, ZeroHom.coe_mk, tri2RowFun]
      rw [h 0 (by decide), h 1 (by decide), h 2 (by decide)]
    · rfl
    · rfl
    · simp only [mkHom9, AddMonoidHom.coe_mk, ZeroHom.coe_mk, tri2RowFun]
      rw [h 4 (by decide), h 5 (by decide)]
    · simp only [mkHom9, AddMonoidHom.coe_mk, ZeroHom.coe_mk, tri2RowFun]
      rw [h 4 (by decide), h 5 (by decide), h 6 (by decide)]
  run := tri2RunFun
  ok x i := by
    fin_cases i <;>
      simp [mkHom9, tri2RowFun, tri2RunFun, Matrix.cons_val_zero, Matrix.cons_val_one]

private theorem tri4_id (a b c x y z : K) :
    let g0 := (c + x + z) * (a + x + z)
    let g1 := (a + b + c + x + y) * (a + x + y)
    let g2 := (a + b) * (c + x + g0 + g1)
    let g3 := (b + g2) * (b + x + g0 + g1)
    b + g2 + g3 = a * b * x + b * c * y + c * a * z := by
  rcases bit a with rfl | rfl <;> rcases bit b with rfl | rfl <;>
    rcases bit c with rfl | rfl <;> rcases bit x with rfl | rfl <;>
    rcases bit y with rfl | rfl <;> rcases bit z with rfl | rfl <;> decide +kernel

theorem tri2_in_8_ands :
    ∃ D : Dag 9 8, ∀ x : X 9, D.e + D.base 0 (x, D.run x) = tri2 x := by
  refine ⟨tri2Dag8, fun x => ?_⟩
  unfold tri2
  simp only [tri2Dag8, Dag.base, zero_add, dot, tri2RunFun]
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, add_zero]
  norm_num [Matrix.cons_val_zero, Matrix.cons_val_one]
  have h1 := tri4_id (x 0) (x 1) (x 2) (x 6) (x 7) (x 8)
  have h2 := tri4_id (x 3) (x 4) (x 5) (x 6) (x 7) (x 8)
  dsimp only at h1 h2
  trans (x 0 * x 1 * x 6 + x 1 * x 2 * x 7 + x 2 * x 0 * x 8) +
        (x 3 * x 4 * x 6 + x 4 * x 5 * x 7 + x 5 * x 3 * x 8)
  · rw [← h1, ← h2]; ring
  · ring

/-!
## Part 2: `Dag 12 9` Mod-16 Layer Equation & Structural Exclusions for `HC_4`
-/

/-- Generalization of `Nine.Target.flipWalsh` to arbitrary circuit size `s`. -/
theorem flipWalshAny {s : ℕ} (D : Dag 12 s)
    (hcalc : ∀ x, D.e + D.base 0 (x, D.run x) = hc4 x) (t : E) :
    tr t 0 cycles = sg (dot t (fun _ => 1)) * D.walsh t := by
  have eq := Equiv.sum_comp (Equiv.addRight (fun _ : Fin 12 => (1 : K)))
    (fun x => sg (D.e + D.base t (x, D.run x)))
  unfold Dag.walsh
  rw [← eq, mul_sum]
  apply sum_congr rfl
  intro x _
  have b (y : E) : D.e + D.base t (y, D.run y) = dot t y + hc4 y := by
    rw [← hcalc y]
    simp only [Dag.base, dotAdd, zero_add]
    abel
  have f : flip x = x + (fun _ => 1) := rfl
  have g0 : cyl 0 x = 1 := by simp [cyl]
  change _ = _ * sg (D.e + D.base t (flip x, D.run (flip x)))
  rw [g0, mul_one, b, sgAdd, f, dotRight, sgAdd]
  rcases Dag.sgUnit (dot t (fun _ => 1)) with h | h <;> rw [h] <;> unfold hc4 <;> ring

/-- Exact mod-16 series specification for any 9-gate DAG computing `hc4`:
    `W_D(t) / 8 = D.series t ≡ 2 * (sg (phase t) + 4 * val (high t)) (mod 16)`. -/
theorem hc4NineMod16 (D : Dag 12 9)
    (hc : ∀ x, D.e + D.base 0 (x, D.run x) = hc4 x) (t : E) :
    16 ∣ D.series t - 2 * (sg (Target.phase t) + 4 * SinkTwo.val (Target.high t)) := by
  have e := walshCertificate t
  rw [flipWalshAny D hc, D.normalized (by decide +kernel : 9 ≤ 12),
    show (2 : ℤ) ^ (12 - 9) = 8 by decide +kernel] at e
  have f := modelEq t
  unfold Target.phase Target.linear Res at *
  rw [sgAdd]
  generalize dot t (fun _ => 1) = a at *
  obtain ⟨z, he⟩ := e
  obtain ⟨k, hf⟩ := f
  rcases Dag.sgUnit a with h | h <;> rw [h] at he ⊢ <;> omega

theorem hc4NineLayersMod16 (D : Dag 12 9)
    (hc : ∀ x, D.e + D.base 0 (x, D.run x) = hc4 x) (t : E) :
    16 ∣ (D.layer t ∅ +
      2 * ∑ i : Fin 9, D.layer t {i} +
      4 * ∑ m ∈ (univ : Finset (Fin 9)).powersetCard 2, D.layer t m +
      8 * ∑ m ∈ (univ : Finset (Fin 9)).powersetCard 3, D.layer t m) -
      2 * (sg (Target.phase t) + 4 * SinkTwo.val (Target.high t)) := by
  have h1 := D.logFour t
  have h2 := hc4NineMod16 D hc t
  obtain ⟨a, ha⟩ := h1
  obtain ⟨b, hb⟩ := h2
  refine ⟨b - a, ?_⟩
  omega

theorem hc4NineTwoModFour (D : Dag 12 9)
    (hc : ∀ x, D.e + D.base 0 (x, D.run x) = hc4 x) (t : E) :
    4 ∣ D.series t - 2 := by
  obtain ⟨z, hz⟩ := hc4NineMod16 D hc t
  rcases Dag.sgUnit (Target.phase t) with hp | hp <;>
    rcases bit (Target.high t) with hh | hh <;>
    simp [hp, hh, SinkTwo.val] at hz <;> omega

/-!
### Universal Exclusion 1: `dim(ker D.M) ≥ 3` is impossible for every `Dag 12 9` computing `hc4`
-/

private def e3 (j : Fin 3) : X 3 := fun i => if i = j then 1 else 0

private theorem x3_decomp (u : X 3) :
    u = (fun i => u 0 * e3 0 i) + (fun i => u 1 * e3 1 i) + (fun i => u 2 * e3 2 i) := by
  funext i
  have hi : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  rcases hi with rfl | rfl | rfl <;> simp [e3]

private theorem quadThreeFinite (p0 a0 a1 a2 b01 b02 b12 : K) :
    4 ∣ ∑ u : X 3, sg (p0 + (u 0 * a0 + u 1 * a1 + u 2 * a2 +
      u 0 * u 1 * b01 + u 0 * u 2 * b02 + u 1 * u 2 * b12)) := by
  rcases bit p0 with rfl | rfl <;>
    rcases bit a0 with rfl | rfl <;>
    rcases bit a1 with rfl | rfl <;>
    rcases bit a2 with rfl | rfl <;>
    rcases bit b01 with rfl | rfl <;>
    rcases bit b02 with rfl | rfl <;>
    rcases bit b12 with rfl | rfl <;> decide +kernel

theorem quadThreeSumDivFour {n s : ℕ} (D : Dag n s) (l0 : L s) (κ : X 3 →+ L s) :
    4 ∣ ∑ u : X 3, sg (D.phase (l0 + κ u)) := by
  let g (u : X 3) : K := D.phase (l0 + κ u) + D.phase l0
  have hg_step (u v : X 3) : g (u + v) = g u + g v + sp (κ u) (κ v) := by
    have pd := D.phaseDiff (κ v) l0 (κ u)
    -- phaseDiff (κ v) l0 (κ u):
    -- D.phase (l0 + κ u + κ v) + D.phase (l0 + κ u) =
    --   (D.phase (l0 + κ v) + D.phase l0) + (D.phase (κ u + κ v) + D.phase (κ u)) + (D.phase (κ v) + D.phase 0)
    have aux_sp (a b : L s) :
        D.phase (a + b) + D.phase a + (D.phase b + D.phase 0) = sp a b := by
      simp only [Dag.phase, sp, inner, Pi.add_apply, Prod.fst_add, Prod.snd_add,
        Pi.zero_apply, Prod.fst_zero, Prod.snd_zero, zero_mul, add_mul, mul_add,
        sum_add_distrib, sum_const_zero, add_zero]
      ring_nf
      simp [show (2 : K) = 0 by decide +kernel, show (4 : K) = 0 by decide +kernel]
    have eq1 : l0 + κ (u + v) = l0 + κ u + κ v := by rw [map_add, add_assoc]
    unfold g
    rw [eq1]
    have hsp := aux_sp (κ u) (κ v)
    -- Solve in characteristic 2: x = y iff x + y = 0
    apply add_right_cancel (b := g u + g v + sp (κ u) (κ v))
    rw [two]
    dsimp only [g]
    rw [← hsp]
    -- Use pd to cancel!
    have pd0 : (D.phase (l0 + κ u + κ v) + D.phase (l0 + κ u)) +
        ((D.phase (l0 + κ v) + D.phase l0) + (D.phase (κ u + κ v) + D.phase (κ u)) +
          (D.phase (κ v) + D.phase 0)) = 0 := by
      rw [pd, two]
    rw [← pd0]
    ring_nf
    simp [show (3 : K) = 1 by decide +kernel]
  have hg_sc (c : K) (w : X 3) : g (fun i => c * w i) = c * g w := by
    have hg0 : g 0 = 0 := by simp [g]
    rcases bit c with rfl | rfl
    · have h0 : (fun i : Fin 3 => (0 : K) * w i) = 0 := funext fun _ => zero_mul _
      rw [h0, hg0, zero_mul]
    · simp
  have hκ_sc (c : K) (w : X 3) : κ (fun i => c * w i) = if c = 0 then 0 else κ w := by
    rcases bit c with rfl | rfl
    · have h0 : (fun i : Fin 3 => (0 : K) * w i) = 0 := funext fun _ => zero_mul _
      rw [h0, map_zero, ite_eq_left rfl]
    · simp
  have hsp_sc (c d : K) (w1 w2 : X 3) :
      sp (κ (fun i => c * w1 i)) (κ (fun i => d * w2 i)) = c * d * sp (κ w1) (κ w2) := by
    rw [hκ_sc c w1, hκ_sc d w2]
    rcases bit c with rfl | rfl <;> rcases bit d with rfl | rfl <;> simp [sp]
  have hform (u : X 3) :
      D.phase (l0 + κ u) = D.phase l0 + (u 0 * g (e3 0) + u 1 * g (e3 1) + u 2 * g (e3 2) +
        u 0 * u 1 * sp (κ (e3 0)) (κ (e3 1)) +
        u 0 * u 2 * sp (κ (e3 0)) (κ (e3 2)) +
        u 1 * u 2 * sp (κ (e3 1)) (κ (e3 2))) := by
    have hd : D.phase (l0 + κ u) = D.phase l0 + g u := by
      dsimp only [g]; rw [← add_assoc, add_comm (D.phase l0) (D.phase (l0 + κ u)),
        add_assoc, two, add_zero]
    rw [hd]
    congr 1
    conv_lhs => rw [x3_decomp u]
    rw [hg_step, hg_step, map_add, spAdd]
    rw [hg_sc (u 0) (e3 0), hg_sc (u 1) (e3 1), hg_sc (u 2) (e3 2)]
    rw [hsp_sc (u 0) (u 1) (e3 0) (e3 1),
        hsp_sc (u 0) (u 2) (e3 0) (e3 2),
        hsp_sc (u 1) (u 2) (e3 1) (e3 2)]
    ring
  simp_rw [hform]
  exact quadThreeFinite (D.phase l0) (g (e3 0)) (g (e3 1)) (g (e3 2))
    (sp (κ (e3 0)) (κ (e3 1))) (sp (κ (e3 0)) (κ (e3 2))) (sp (κ (e3 1)) (κ (e3 2)))

/-- Every nonzero vector in `L s` has a 1-bit linear functional taking value `1` on it. -/
private theorem exists_functional {s : ℕ} (v : L s) (hv : v ≠ 0) :
    ∃ ρ : L s →+ K, ρ v = 1 := by
  obtain ⟨j, hj⟩ : ∃ j : Fin s, v j ≠ 0 := by
    by_contra! h; exact hv (funext h)
  by_cases h1 : (v j).1 = 1
  · exact ⟨{ toFun := fun q => (q j).1, map_zero' := rfl, map_add' := fun _ _ => rfl }, h1⟩
  · have h10 : (v j).1 = 0 := (bit (v j).1).resolve_right h1
    have h21 : (v j).2 = 1 := by
      rcases bit (v j).2 with h20 | h21
      · exact absurd (Prod.ext h10 h20) hj
      · exact h21
    exact ⟨{ toFun := fun q => (q j).2, map_zero' := rfl, map_add' := fun _ _ => rfl }, h21⟩

private def linComb {s : ℕ} (f g : L s →+ K) (c : K) : L s →+ K where
  toFun q := f q + c * g q
  map_zero' := by simp
  map_add' a b := by simp only [map_add, mul_add]; ring

/-- Elementary dual-basis left inverse for any injective `κ : X 3 →+ L s`. -/
private theorem exists_leftInverse_X3 {s : ℕ} (κ : X 3 →+ L s) (hκ : Function.Injective κ) :
    ∃ π : L s →+ X 3, ∀ u : X 3, π (κ u) = u := by
  let v0 := κ (e3 0)
  let v1 := κ (e3 1)
  let v2 := κ (e3 2)
  have hv0 : v0 ≠ 0 := fun h => by
    have h0 := hκ (h.trans κ.map_zero.symm)
    have := congrFun h0 0
    simp [e3] at this
  obtain ⟨f0, hf0⟩ := exists_functional v0 hv0
  let w1 := v1 + if f0 v1 = 1 then v0 else 0
  have hw1_ne : w1 ≠ 0 := by
    have hw1_eq : w1 = κ (e3 1 + if f0 v1 = 1 then e3 0 else 0) := by
      dsimp only [w1, v0, v1]
      rcases bit (f0 (κ (e3 1))) with h | h <;> simp [h, map_add]
    intro h
    have h0 := hκ ((hw1_eq.symm.trans h).trans κ.map_zero.symm)
    have := congrFun h0 1
    rcases bit (f0 v1) with hb | hb <;> simp [hb, e3] at this
  obtain ⟨g1, hg1⟩ := exists_functional w1 hw1_ne
  let f1 := linComb g1 f0 (g1 v0)
  have hf10 : f1 v0 = 0 := by simp [f1, linComb, hf0, two]
  have hf11 : f1 v1 = 1 := by
    have : f1 v1 = g1 w1 := by
      dsimp only [f1, linComb, w1]
      rcases bit (f0 v1) with h | h <;> simp [h, map_add]
    rw [this, hg1]
  let f0' := linComb f0 f1 (f0 v1)
  have hf0'0 : f0' v0 = 1 := by simp [f0', linComb, hf0, hf10]
  have hf0'1 : f0' v1 = 0 := by simp [f0', linComb, hf11, two]
  let w2 := v2 + (if f0' v2 = 1 then v0 else 0) + (if f1 v2 = 1 then v1 else 0)
  have hw2_ne : w2 ≠ 0 := by
    have hw2_eq : w2 = κ (e3 2 + (if f0' v2 = 1 then e3 0 else 0) + (if f1 v2 = 1 then e3 1 else 0)) := by
      dsimp only [w2, v0, v1, v2]
      rcases bit (f0' (κ (e3 2))) with h1 | h1 <;>
        rcases bit (f1 (κ (e3 2))) with h2 | h2 <;> simp [h1, h2, map_add]
    intro h
    have h0 := hκ ((hw2_eq.symm.trans h).trans κ.map_zero.symm)
    have := congrFun h0 2
    rcases bit (f0' v2) with h1 | h1 <;> rcases bit (f1 v2) with h2 | h2 <;> simp [h1, h2, e3] at this
  obtain ⟨g2, hg2⟩ := exists_functional w2 hw2_ne
  let f2 := linComb (linComb g2 f0' (g2 v0)) f1 (g2 v1)
  have hf20 : f2 v0 = 0 := by simp [f2, linComb, hf0'0, hf10, two]
  have hf21 : f2 v1 = 0 := by simp [f2, linComb, hf0'1, hf11, two]
  have hf22 : f2 v2 = 1 := by
    have : f2 v2 = g2 w2 := by
      dsimp only [f2, linComb, w2]
      rcases bit (f0' v2) with h1 | h1 <;> rcases bit (f1 v2) with h2 | h2 <;> simp [h1, h2, map_add]
    rw [this, hg2]
  let f0'' := linComb f0' f2 (f0' v2)
  let f1'' := linComb f1 f2 (f1 v2)
  have hf0''0 : f0'' v0 = 1 := by simp [f0'', linComb, hf0'0, hf20]
  have hf0''1 : f0'' v1 = 0 := by simp [f0'', linComb, hf0'1, hf21]
  have hf0''2 : f0'' v2 = 0 := by simp [f0'', linComb, hf22, two]
  have hf1''0 : f1'' v0 = 0 := by simp [f1'', linComb, hf10, hf20]
  have hf1''1 : f1'' v1 = 1 := by simp [f1'', linComb, hf11, hf21]
  have hf1''2 : f1'' v2 = 0 := by simp [f1'', linComb, hf22, two]
  let π : L s →+ X 3 := {
    toFun := fun q => ![f0'' q, f1'' q, f2 q]
    map_zero' := by funext i; fin_cases i <;> simp
    map_add' := fun a b => by funext i; fin_cases i <;> simp [map_add]
  }
  refine ⟨π, fun u => ?_⟩
  have hsc (c : K) (i : Fin 3) :
      π (κ (fun j => c * e3 i j)) = fun j => c * e3 i j := by
    rcases bit c with rfl | rfl
    · have h0 : (fun j : Fin 3 => (0 : K) * e3 i j) = 0 := funext fun _ => zero_mul _
      rw [h0, map_zero, map_zero]
    · have h1 : (fun j : Fin 3 => (1 : K) * e3 i j) = e3 i := funext fun _ => one_mul _
      rw [h1]
      funext j
      fin_cases i <;> fin_cases j <;>
        simp [π, e3, v0, v1, v2, hf0''0, hf0''1, hf0''2, hf1''0, hf1''1, hf1''2, hf20, hf21, hf22]
  conv_lhs => rw [x3_decomp u]
  rw [map_add, map_add, map_add, map_add, hsc (u 0) 0, hsc (u 1) 1, hsc (u 2) 2]
  exact (x3_decomp u).symm

/-- A single nonzero vector `v ∈ ker D.M` with `v_i = 0` forces `2 ∣ D.layer t {i}`. -/
theorem evenSingleOfKernelVec {n s : ℕ} (D : Dag n s) (t : X n) (i : Fin s)
    (v : L s) (hv_ne : v ≠ 0) (hv_ker : D.M v = 0) (hv_i : v i = 0) :
    2 ∣ D.layer t {i} := by
  -- Extract a 1-bit linear functional ρ : L s →+ K with ρ v = 1
  obtain ⟨j, hj⟩ : ∃ j : Fin s, v j ≠ 0 := by
    by_contra! h; exact hv_ne (funext h)
  obtain ⟨ρ, hρv⟩ : ∃ ρ : L s →+ K, ρ v = 1 := by
    by_cases h1 : (v j).1 = 1
    · refine ⟨{ toFun := fun q => (q j).1, map_zero' := rfl, map_add' := fun _ _ => rfl }, h1⟩
    · have h10 : (v j).1 = 0 := (bit (v j).1).resolve_right h1
      have h21 : (v j).2 = 1 := by
        rcases bit (v j).2 with h20 | h21
        · exact absurd (Prod.ext h10 h20) hj
        · exact h21
      refine ⟨{ toFun := fun q => (q j).2, map_zero' := rfl, map_add' := fun _ _ => rfl }, h21⟩
  -- Split `univ : Finset (L s)` into `H0 = univ.filter (ρ q = 0)` and `H0.map (addRight v)`
  let H0 := (univ : Finset (L s)).filter (fun q => ρ q = 0)
  have hpart : (∑ q : L s, D.coeff t {i} q) =
      ∑ q ∈ H0, (D.coeff t {i} q + D.coeff t {i} (q + v)) := by
    let H1 := (univ : Finset (L s)).filter (fun q => ρ q = 1)
    have hunion : (univ : Finset (L s)) = H0 ∪ H1 := by
      ext q; simp only [H0, H1, mem_univ, mem_union, mem_filter, true_and]
      exact ⟨fun _ => bit (ρ q), fun _ => trivial⟩
    have hdisj : Disjoint H0 H1 := by
      rw [disjoint_left]
      intro q h0 h1
      simp only [H0, H1, mem_filter] at h0 h1
      exact absurd (h0.2.symm.trans h1.2) (by decide +kernel)
    have himg : H1 = H0.image (fun q => q + v) := by
      ext q
      simp only [H0, H1, mem_filter, mem_image, mem_univ, true_and]
      constructor
      · intro hq1
        refine ⟨q + v, ?_, ?_⟩
        · rw [map_add, hq1, hρv, two]
        · rw [add_assoc, show v + v = 0 from funext fun _ => Prod.ext (two _) (two _), add_zero]
      · rintro ⟨r, hr0, rfl⟩
        rw [map_add, hr0, hρv, zero_add]
    rw [hunion, sum_union hdisj, himg, sum_image (fun a _ b _ hab => add_right_cancel hab),
      ← sum_add_distrib]
  unfold Dag.layer
  rw [hpart]
  apply dvd_sum
  intro q _
  have hpass : Dag.passes {i} (q + v) ↔ Dag.passes {i} q := by
    simp [Dag.passes, hv_i]
  have hm : D.M (q + v) = D.M q := by rw [D.MAdd, hv_ker, add_zero]
  simp only [Dag.coeff, hpass, hm]
  split
  · rcases Dag.sgUnit (D.phase q) with h1 | h1 <;>
      rcases Dag.sgUnit (D.phase (q + v)) with h2 | h2 <;> omega
  · simp

/-- Universal exclusion of `dim(ker D.M) ≥ 3` for any `Dag 12 9` computing `hc4`. -/
theorem noKernelThree (D : Dag 12 9)
    (hc : ∀ x, D.e + D.base 0 (x, D.run x) = hc4 x)
    (κ : X 3 →+ L 9) (hκ : Function.Injective κ)
    (hker : ∀ u : X 3, D.M (κ u) = 0) : False := by
  -- 1. Left inverse π : L 9 →+ X 3 via elementary dual basis over ZMod 2
  obtain ⟨π, hπ⟩ := exists_leftInverse_X3 κ hκ
  -- 2. Top layer `4 ∣ D.layer 0 ∅` via coset decomposition `(H0 × X 3) ≃ L 9`
  have htop4 : 4 ∣ D.layer 0 ∅ := by
    let H0 := {q : L 9 // π q = 0}
    let eqv : H0 × X 3 ≃ L 9 := {
      toFun := fun p => p.1.val + κ p.2
      invFun := fun l => (⟨l + κ (π l), by
        rw [map_add, hπ]; funext _; exact two _⟩, π l)
      left_inv := fun ⟨⟨q, hq⟩, u⟩ => by
        have hpu : π (q + κ u) = u := by rw [map_add, hq, hπ, zero_add]
        ext1
        · apply Subtype.ext
          dsimp only
          rw [hpu, add_assoc, show κ u + κ u = 0 from by rw [← map_add]; simp [show u + u = 0 from funext fun _ => two _], add_zero]
        · exact hpu
      right_inv := fun l => by
        dsimp only
        rw [add_assoc, show κ (π l) + κ (π l) = 0 from by rw [← map_add]; simp [show π l + π l = 0 from funext fun _ => two _], add_zero]
    }
    unfold Dag.layer
    rw [← Equiv.sum_comp eqv, Fintype.sum_prod_type]
    apply dvd_sum
    intro q _
    by_cases hMq : D.M q.val = D.rhs 0 ∅
    · have hcoeff (u : X 3) : D.coeff 0 ∅ (eqv (q, u)) = sg (D.phase (q.val + κ u)) := by
        dsimp only [eqv, Equiv.coe_fn_mk]
        have hm : D.M (q.val + κ u) = D.rhs 0 ∅ := by rw [D.MAdd, hMq, hker u, add_zero]
        simp [Dag.coeff, Dag.passes, hm]
      simp_rw [hcoeff]
      exact quadThreeSumDivFour D q.val κ
    · have hcoeff0 (u : X 3) : D.coeff 0 ∅ (eqv (q, u)) = 0 := by
        dsimp only [eqv, Equiv.coe_fn_mk]
        have hm : D.M (q.val + κ u) ≠ D.rhs 0 ∅ := by rw [D.MAdd, hker u, add_zero]; exact hMq
        simp [Dag.coeff, hm]
      simp [hcoeff0]
  -- 3. Every single omission `2 ∣ D.layer 0 {i}` since `|X 3| = 8 > 4 = |Pair|`
  have hsing2 (i : Fin 9) : 2 ∣ D.layer 0 {i} := by
    let proj_i : X 3 → Pair := fun u => (κ u) i
    have not_inj : ¬ Function.Injective proj_i := by
      intro hinj
      have hle := Fintype.card_le_of_injective proj_i hinj
      have hc3 : Fintype.card (X 3) = 8 := by decide +kernel
      have hcp : Fintype.card Pair = 4 := by decide +kernel
      omega
    unfold Function.Injective at not_inj
    push Not at not_inj
    obtain ⟨u1, u2, heq, hne⟩ := not_inj
    let v := κ (u1 + u2)
    have hv_ne : v ≠ 0 := by
      intro hv0
      apply hne
      have hu0 : u1 + u2 = 0 := hκ (hv0.trans κ.map_zero.symm)
      exact add_right_cancel (hu0.trans (funext fun _ => (two _).symm))
    have hv_ker : D.M v = 0 := hker (u1 + u2)
    have hv_i : v i = 0 := by
      dsimp only [v]
      rw [map_add, Pi.add_apply]
      change proj_i u1 + proj_i u2 = 0
      rw [heq]
      exact Prod.ext (two _) (two _)
    exact evenSingleOfKernelVec D 0 i v hv_ne hv_ker hv_i
  -- 4. Contradict `D.series 0 ≡ 2 (mod 4)`
  have hlog2 := D.logTwo 0
  have hsum2 : 2 ∣ ∑ i : Fin 9, D.layer 0 {i} := dvd_sum fun i _ => hsing2 i
  obtain ⟨a, ha⟩ := hlog2
  obtain ⟨b, hb⟩ := htop4
  obtain ⟨c, hc2⟩ := hsum2
  obtain ⟨d, hd⟩ := hc4NineTwoModFour D hc 0
  omega

/-!
### Universal Exclusion 2: Character-Orthogonality Excess at `L 9` (`tooLarge9`) &
    Complete Mod-16 Exclusion of the `d = 1` Uniform-Line Structural Class Across All `(u, 9 - u)`
-/

/-- At 9 gates (`|L 9| = 4^9 = 262,144 = 2^12 * 2^6`), any injective `B : X 12 →+ L 9` isotropic
    on the 6D radical `g : X 6 →+ X 12` already saturates the entire character-orthogonality mass
    `262,144`. Even a SINGLE extra vector `w0 ∉ range B` orthogonal to `B (g x)` forces `262,208 ≤ 262,144`. -/
theorem tooLarge9 (B : X 12 →+ L 9) (inj : Function.Injective B)
    (g : X 6 →+ X 12) (gi : Function.Injective g)
    (iso : ∀ x y, sp (B (g x)) (B y) = 0)
    (w0 : L 9) (hout : ∀ y : X 12, B y ≠ w0)
    (hiso0 : ∀ x : X 6, sp (B (g x)) w0 = 0) : False := by
  let f (w : L 9) : ℤ := ∑ x : X 6, sg (sp (B (g x)) w)
  have pos (w : L 9) : 0 ≤ f w := by
    unfold f
    rw [SinkTwo.orth (fun x => sp (B (g x)) w) (fun x y => by rw [map_add, map_add, spAdd])]
    split <;> simp
  have tot : (∑ w : L 9, f w) = 262144 := by
    unfold f
    rw [sum_comm, sum_eq_single (0 : X 6)]
    · simp [sp, sg, L, Pair, K, ZMod.card]
    · intro x _ hx
      exact spOrt _ (fun he => hx (gi (inj (by simpa using he))))
    · simp
  have hmem : w0 ∉ (univ : Finset (X 12)).image B := by
    simp only [mem_image, mem_univ, true_and]
    rintro ⟨y, hy⟩
    exact hout y hy
  have hle : (∑ w ∈ insert w0 ((univ : Finset (X 12)).image B), f w) ≤ ∑ w : L 9, f w :=
    sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun w _ _ => pos w)
  rw [sum_insert hmem, sum_image inj.injOn, tot] at hle
  have ey (y : X 12) : f (B y) = 64 := by simp [f, iso, sg, X, K, ZMod.card]
  have ew0 : f w0 = 64 := by simp [f, hiso0, sg, X, K, ZMod.card]
  simp [ey, ew0, X, K, ZMod.card] at hle

/-- Helper: two elements of `L s` on a 1D kernel `{0, k*}` exhaust all solutions of `D.M q = A`. -/
private theorem lineFibre {n s : ℕ} (D : Dag n s) (k0 : L s) (_hk0_ne : k0 ≠ 0)
    (hker : ∀ v : L s, D.M v = 0 ↔ v = 0 ∨ v = k0)
    (q0 : L s) (A : V n s → K) (hq0 : D.M q0 = A) :
    ∀ q : L s, D.M q = A ↔ q = q0 ∨ q = q0 + k0 := by
  intro q
  constructor
  · intro hq
    have hd : D.M (q + q0) = 0 := by
      rw [D.MAdd, hq, hq0]; funext w; exact two _
    rcases (hker (q + q0)).mp hd with h0 | hk
    · left
      exact add_right_cancel (h0.trans (show q0 + q0 = 0 from funext fun _ => Prod.ext (two _) (two _)).symm)
    · right
      have := congrArg (· + q0) hk
      rw [add_assoc, show q0 + q0 = 0 from funext fun _ => Prod.ext (two _) (two _), add_zero, add_comm k0 q0] at this
      exact this
  · rintro (rfl | rfl)
    · exact hq0
    · rw [D.MAdd, hq0, (hker k0).mpr (Or.inr rfl), add_zero]

/-- Complete mod-16 exclusion of the `d = 1` uniform-line `Dag 12 9` structural class
    (containing `gauss.py` Witness 1 and all its `(u, 9 - u)` unit/non-unit partitions,
    including `u = 0`). -/
theorem noNineUniformLine (D : Dag 12 9)
    (hc : ∀ x, D.e + D.base 0 (x, D.run x) = hc4 x)
    (k0 : L 9) (hk0_ne : k0 ≠ 0)
    (hker : ∀ v : L 9, D.M v = 0 ↔ v = 0 ∨ v = k0)
    (l : X 12 → L 9) (top : D.Top l)
    (hphase_k0 : ∀ t : X 12, D.phase (l t + k0) = D.phase (l t))
    (hpass_k0 : ∀ (m : Finset (Fin 9)), 1 ≤ m.card → m.card ≤ 3 →
      (∃ w : L 9, Nine.feasible D m w) → Dag.passes m k0) : False := by
  -- 1. Extract a 1-bit coordinate functional ρ : L 9 →+ K with ρ k0 = 1 to normalize representatives
  obtain ⟨j0, hj0⟩ : ∃ j : Fin 9, k0 j ≠ 0 := by
    by_contra! h; exact hk0_ne (funext h)
  obtain ⟨ρ, hρk⟩ : ∃ ρ : L 9 →+ K, ρ k0 = 1 := by
    by_cases h1 : (k0 j0).1 = 1
    · refine ⟨{ toFun := fun q => (q j0).1, map_zero' := rfl, map_add' := fun _ _ => rfl }, h1⟩
    · have h10 : (k0 j0).1 = 0 := (bit (k0 j0).1).resolve_right h1
      have h21 : (k0 j0).2 = 1 := by
        rcases bit (k0 j0).2 with h20 | h21
        · exact absurd (Prod.ext h10 h20) hj0
        · exact h21
      refine ⟨{ toFun := fun q => (q j0).2, map_zero' := rfl, map_add' := fun _ _ => rfl }, h21⟩
  have h2z (w : L 9) : w + w = 0 := funext fun _ => Prod.ext (two _) (two _)
  -- Normalize `l0 t` into `ker ρ` so `l0 (x + y) + l0 0` is strictly additive!
  let l0 (t : X 12) : L 9 := l t + (if ρ (l t) = 1 then k0 else 0)
  have hρ_l0 (t : X 12) : ρ (l0 t) = 0 := by
    dsimp only [l0]
    rcases bit (ρ (l t)) with h | h <;> simp [h, map_add, hρk, two]
  have top0 : D.Top l0 := by
    intro t; dsimp only [l0]
    split
    · rw [D.MAdd, top t, (hker k0).mpr (Or.inr rfl), add_zero]
    · rw [add_zero]; exact top t
  have hphase_l0_eq (t : X 12) : D.phase (l0 t) = D.phase (l t) := by
    dsimp only [l0]; split
    · exact hphase_k0 t
    · rw [add_zero]
  have hphase_l0_k0 (t : X 12) : D.phase (l0 t + k0) = D.phase (l0 t) := by
    rw [hphase_l0_eq]
    dsimp only [l0]
    split
    · rw [add_assoc, h2z k0, add_zero]
    · rw [add_zero]; exact hphase_k0 t
  -- Prove centered additivity of `A t := l0 t + l0 0` via uniqueness in `ker ρ`!
  have inj_kerρ (a b : L 9) (hM : D.M a = D.M b) (hρ : ρ a = ρ b) : a = b := by
    have hd : D.M (a + b) = 0 := by rw [D.MAdd, hM]; funext w; exact two _
    rcases (hker (a + b)).mp hd with h0 | hk
    · exact add_right_cancel (h0.trans (h2z b).symm)
    · exfalso
      have hr : ρ (a + b) = 1 := by rw [hk, hρk]
      rw [map_add, hρ, two] at hr
      exact absurd hr (by decide +kernel)
  let A : X 12 →+ L 9 := {
    toFun := fun t => l0 t + l0 0
    map_zero' := h2z (l0 0)
    map_add' := fun x y => by
      apply inj_kerρ
      · rw [D.MAdd (l0 (x + y)) (l0 0), D.MAdd (l0 x + l0 0) (l0 y + l0 0),
          D.MAdd (l0 x) (l0 0), D.MAdd (l0 y) (l0 0), top0, top0, top0, top0]
        funext w
        have aux (t : X 12) : D.rhs t ∅ w + D.rhs 0 ∅ w = dot t w.1 := by
          have e : D.rhs t ∅ w = dot t w.1 + D.rhs 0 ∅ w := by
            simp only [Dag.rhs, Dag.base, zero_add, dotAdd, add_assoc]
          rw [e, add_assoc, two, add_zero]
        simp only [Pi.add_apply, aux, dotAdd]
      · simp [map_add, hρ_l0]
  }
  have eA (t : X 12) : A t = l0 t + l0 0 := rfl
  -- Orthogonality `sp (A z) k0 = 0` for all `z : X 12` from `D.phase (l0 t + k0) = D.phase (l0 t)`
  have hsp_Ak0 (z : X 12) : sp (A z) k0 = 0 := by
    have pd := D.phaseDiff k0 (l0 0) (A z)
    have hlz : l0 0 + A z = l0 z := by
      rw [eA z, ← add_assoc, add_comm (l0 0) (l0 z), add_assoc, h2z (l0 0), add_zero]
    rw [hlz, hphase_l0_k0 z, hphase_l0_k0 0, two, two, zero_add] at pd
    have aux_sp (a b : L 9) :
        D.phase (a + b) + D.phase a + (D.phase b + D.phase 0) = sp a b := by
      simp only [Dag.phase, sp, inner, Pi.add_apply, Prod.fst_add, Prod.snd_add,
        Pi.zero_apply, Prod.fst_zero, Prod.snd_zero, zero_mul, add_mul, mul_add,
        sum_add_distrib, sum_const_zero, add_zero]
      ring_nf
      simp [show (2 : K) = 0 by decide +kernel, show (4 : K) = 0 by decide +kernel]
    rw [← aux_sp (A z) k0, pd]
  -- 2. Effective shifts `v m` (normalized to `ρ (v m) = 0`) and effective feasibility `c m`
  -- Notice `D.phase (l0 t + v m + k0) + D.phase (l0 t + v m) = sp (v m) k0`!
  -- When `sp (v m) k0 = 0`, the two points `{l0 t + v m, l0 t + v m + k0}` ADD to `2 * ...`;
  -- when `sp (v m) k0 = 1`, they CANCEL to `0`!
  have hshift_phase (t : X 12) (vm : L 9) :
      D.phase (l0 t + vm + k0) + D.phase (l0 t + vm) = sp vm k0 := by
    have pd := D.phaseDiff k0 (l0 t) vm
    rw [hphase_l0_k0 t, two, zero_add] at pd
    have aux_sp (a b : L 9) :
        D.phase (a + b) + D.phase a + (D.phase b + D.phase 0) = sp a b := by
      simp only [Dag.phase, sp, inner, Pi.add_apply, Prod.fst_add, Prod.snd_add,
        Pi.zero_apply, Prod.fst_zero, Prod.snd_zero, zero_mul, add_mul, mul_add,
        sum_add_distrib, sum_const_zero, add_zero]
      ring_nf
      simp [show (2 : K) = 0 by decide +kernel, show (4 : K) = 0 by decide +kernel]
    rw [pd, aux_sp vm k0]
  have hfeas_norm (m : Masks 9) :
      (∃ w, Nine.feasible D m w) → ∃ vm, Nine.feasible D m vm ∧ ρ vm = 0 := by
    rintro ⟨w, hw⟩
    let vm := w + (if ρ w = 1 then k0 else 0)
    refine ⟨vm, ?_, ?_⟩
    · intro u
      dsimp only [vm]
      split
      · rw [D.MAdd, Pi.add_apply, hw u, (hker k0).mpr (Or.inr rfl), Pi.zero_apply, add_zero]
      · rw [add_zero]; exact hw u
    · dsimp only [vm]
      rcases bit (ρ w) with h | h <;> simp [h, map_add, hρk, two]
  -- Define `v : Masks 9 → L 9` and `c : Masks 9 → K` (`c m = 1` iff feasible AND `sp (v m) k0 = 0`)
  let v (m : Masks 9) : L 9 :=
    if h : ∃ w, Nine.feasible D m w then Classical.choose (hfeas_norm m h) else 0
  let c (m : Masks 9) : K :=
    if (∃ w, Nine.feasible D m w) ∧ sp (v m) k0 = 0 then 1 else 0
  have hv_prop (m : Masks 9) (h : ∃ w, Nine.feasible D m w) :
      Nine.feasible D m (v m) ∧ ρ (v m) = 0 := by
    dsimp only [v]; rw [dite_eq_left h]; exact Classical.choose_spec (hfeas_norm m h)
  -- Evaluate `D.layer t ∅ = 2 * sg (D.phase (l0 t))`
  have hlayer0 (t : X 12) : D.layer t ∅ = 2 * sg (D.phase (l0 t)) := by
    have hfib := lineFibre D k0 hk0_ne hker (l0 t) (D.rhs t ∅) (top0 t)
    have hne_pair : l0 t ≠ l0 t + k0 := by
      intro heq
      have hk := add_left_cancel (a := l0 t) (b := 0) (c := k0) (by simpa using heq)
      exact hk0_ne hk.symm
    unfold Dag.layer
    rw [sum_eq_add (l0 t) (l0 t + k0) hne_pair]
    · simp [Dag.coeff, Dag.passes, top0 t, (hfib (l0 t + k0)).mpr (Or.inr rfl), hphase_l0_k0 t]
      ring
    · intro q _ ⟨hq1, hq2⟩
      have hnot : D.M q ≠ D.rhs t ∅ := fun hM => by
        rcases (hfib q).mp hM with rfl | rfl
        · exact hq1 rfl
        · exact hq2 rfl
      simp [Dag.coeff, hnot]
    · intro h; exact absurd (mem_univ _) h
    · intro h; exact absurd (mem_univ _) h
  -- Evaluate `D.layer t m` for `1 ≤ m.card ≤ 2`: equals `2 * sg (D.phase (l0 t + v m)) * val (omission l0 v c m t)`!
  have hlayer12 (m : Masks 9) (hlo : 1 ≤ m.card) (hhi : m.card ≤ 2) (t : X 12) :
      D.layer t m = 2 * (sg (D.phase (l0 t + v m)) * SinkTwo.val (omission l0 v c m t)) := by
    by_cases hf : ∃ w, Nine.feasible D m w
    · obtain ⟨hfeas, _⟩ := hv_prop m hf
      have hM_vm : D.M (l0 t + v m) = D.rhs t m := by
        rw [D.MAdd, top0 t]
        funext w; simp [Dag.rhs, Dag.mask, hfeas w]
      have hfib := lineFibre D k0 hk0_ne hker (l0 t + v m) (D.rhs t m) hM_vm
      have hpk0 : Dag.passes m k0 := hpass_k0 m hlo (by omega) hf
      have hpass_eq : Dag.passes m (l0 t + v m + k0) ↔ Dag.passes m (l0 t + v m) := by
        simp only [Dag.passes, Pi.add_apply]
        exact forall₂_congr fun i hi => by rw [hpk0 i hi, add_zero]
      have hne_pair : l0 t + v m ≠ l0 t + v m + k0 := by
        intro heq
        have hk := add_left_cancel (a := l0 t + v m) (b := 0) (c := k0) (by simpa using heq)
        exact hk0_ne hk.symm
      unfold Dag.layer
      rw [sum_eq_add (l0 t + v m) (l0 t + v m + k0) hne_pair]
      · simp only [Dag.coeff, hM_vm, (hfib (l0 t + v m + k0)).mpr (Or.inr rfl), and_true, hpass_eq]
        have hph := hshift_phase t (v m)
        rcases bit (sp (v m) k0) with hsp0 | hsp1
        · have hc1 : c m = 1 := by simp [c, hf, hsp0]
          have hpeq : D.phase (l0 t + v m + k0) = D.phase (l0 t + v m) :=
            add_right_cancel ((hph.trans hsp0).trans (two _).symm)
          rw [hpeq, omission, hc1, one_mul]
          have eq_ind (j : Pair) : (j.1 + 1) * (j.2 + 1) = if j = 0 then 1 else 0 := by
            rcases j with ⟨a, b⟩
            rcases bit a with rfl | rfl <;> rcases bit b with rfl | rfl <;> decide +kernel
          simp_rw [eq_ind]
          split
          · rename_i hyes
            rw [prod_eq_one (fun i hi => by simp [hyes i hi])]
            simp [SinkTwo.val]; ring
          · rename_i hno
            unfold Dag.passes at hno; push Not at hno
            obtain ⟨j, hj, hne⟩ := hno
            rw [prod_eq_zero hj (ite_eq_right hne)]
            simp [SinkTwo.val]
        · have hc0 : c m = 0 := by simp [c, hsp1]
          have hpne : D.phase (l0 t + v m + k0) = D.phase (l0 t + v m) + 1 := by
            apply add_right_cancel (b := D.phase (l0 t + v m))
            rw [hph, hsp1, add_assoc, add_comm 1 (D.phase (l0 t + v m)), ← add_assoc, two, zero_add]
          rw [hpne, sgAdd, show sg 1 = -1 by decide +kernel, omission, hc0, zero_mul]
          split <;> simp [SinkTwo.val]
      · intro q _ ⟨hq1, hq2⟩
        have hnot : D.M q ≠ D.rhs t m := fun hM => by
          rcases (hfib q).mp hM with rfl | rfl
          · exact hq1 rfl
          · exact hq2 rfl
        simp [Dag.coeff, hnot]
      · intro h; exact absurd (mem_univ _) h
      · intro h; exact absurd (mem_univ _) h
    · have hc0 : c m = 0 := by simp [c, hf]
      rw [omission, hc0, zero_mul, show SinkTwo.val 0 = 0 by decide +kernel, mul_zero, mul_zero]
      apply sum_eq_zero
      intro q _
      have hnot : D.M q ≠ D.rhs t m := by
        intro hq; apply hf
        refine ⟨l0 t + q, ?_⟩
        intro w
        rw [D.MAdd, top0 t, hq, Pi.add_apply]
        simp only [Dag.rhs, Dag.mask, sum_empty, add_zero]
        rw [← add_assoc, two, zero_add]
      simp [Dag.coeff, hnot]
  -- Evaluate `2 ∣ D.layer t m` for `m.card = 3` (so `16 ∣ 8 * ∑_{|m|=3} D.layer t m`!)
  have hlayer3_even (m : Masks 9) (hm3 : m.card = 3) (t : X 12) :
      2 ∣ D.layer t m := by
    by_cases hf : ∃ w, Nine.feasible D m w
    · obtain ⟨hfeas, _⟩ := hv_prop m hf
      have hM_vm : D.M (l0 t + v m) = D.rhs t m := by
        rw [D.MAdd, top0 t]; funext w; simp [Dag.rhs, Dag.mask, hfeas w]
      have hfib := lineFibre D k0 hk0_ne hker (l0 t + v m) (D.rhs t m) hM_vm
      have hpk0 : Dag.passes m k0 := hpass_k0 m (by omega) (by omega) hf
      have hpass_eq : Dag.passes m (l0 t + v m + k0) ↔ Dag.passes m (l0 t + v m) := by
        simp only [Dag.passes, Pi.add_apply]
        exact forall₂_congr fun i hi => by rw [hpk0 i hi, add_zero]
      have hne_pair : l0 t + v m ≠ l0 t + v m + k0 := by
        intro heq
        have hk := add_left_cancel (a := l0 t + v m) (b := 0) (c := k0) (by simpa using heq)
        exact hk0_ne hk.symm
      unfold Dag.layer
      rw [sum_eq_add (l0 t + v m) (l0 t + v m + k0) hne_pair]
      · simp only [Dag.coeff, hM_vm, (hfib (l0 t + v m + k0)).mpr (Or.inr rfl), and_true, hpass_eq]
        split
        · rcases Dag.sgUnit (D.phase (l0 t + v m)) with h1 | h1 <;>
            rcases Dag.sgUnit (D.phase (l0 t + v m + k0)) with h2 | h2 <;> omega
        · simp
      · intro q _ ⟨hq1, hq2⟩
        have hnot : D.M q ≠ D.rhs t m := fun hM => by
          rcases (hfib q).mp hM with rfl | rfl
          · exact hq1 rfl
          · exact hq2 rfl
        simp [Dag.coeff, hnot]
      · intro h; exact absurd (mem_univ _) h
      · intro h; exact absurd (mem_univ _) h
    · have hz : D.layer t m = 0 := by
        apply sum_eq_zero; intro q _
        have hnot : D.M q ≠ D.rhs t m := by
          intro hq; apply hf
          refine ⟨l0 t + q, ?_⟩; intro w
          rw [D.MAdd, top0 t, hq, Pi.add_apply]
          simp only [Dag.rhs, Dag.mask, sum_empty, add_zero]
          rw [← add_assoc, two, zero_add]
        simp [Dag.coeff, hnot]
      rw [hz]; exact dvd_zero 2
  -- 3. Combine via `singles` + `doubles` + `hc4NineLayersMod16` to identify `Target.phase = bottom D l0 v c` and `Target.high = upper D l0 v c`!
  have hdigits (t : X 12) :
      Target.phase t = bottom D l0 v c t ∧ Target.high t = upper D l0 v c t := by
    have hmod16 := hc4NineLayersMod16 D hc t
    rw [hlayer0 t] at hmod16
    have hs1 : (∑ i : Fin 9, D.layer t {i}) =
        2 * ∑ i : Fin 9, sg (D.phase (l0 t + v {i})) * SinkTwo.val (omission l0 v c {i} t) := by
      rw [mul_sum]
      exact sum_congr rfl fun i _ => hlayer12 {i} (by simp) (by simp) t
    have hs2 : (∑ m ∈ (univ : Masks 9).powersetCard 2, D.layer t m) =
        2 * ∑ m ∈ (univ : Masks 9).powersetCard 2,
          sg (D.phase (l0 t + v m)) * SinkTwo.val (omission l0 v c m t) := by
      rw [mul_sum]
      exact sum_congr rfl fun m hm =>
        hlayer12 m (by have := (mem_powersetCard.mp hm).2; omega)
                   (by have := (mem_powersetCard.mp hm).2; omega) t
    have hs3 : 2 ∣ ∑ m ∈ (univ : Masks 9).powersetCard 3, D.layer t m :=
      dvd_sum fun m hm => hlayer3_even m (mem_powersetCard.mp hm).2 t
    rw [hs1, hs2] at hmod16
    obtain ⟨q3, hq3⟩ := hs3
    rw [hq3] at hmod16
    -- Divide `hmod16` by 2 to get `8 ∣ halfSeries - (sg (Target.phase t) + 4 * val (Target.high t))`
    let halfS : ℤ := sg (D.phase (l0 t)) +
      2 * (∑ i : Fin 9, sg (D.phase (l0 t + v {i})) * SinkTwo.val (omission l0 v c {i} t)) +
      4 * (∑ m ∈ (univ : Masks 9).powersetCard 2,
        sg (D.phase (l0 t + v m)) * SinkTwo.val (omission l0 v c m t))
    have h8_target : Res halfS (Target.phase t) (Target.high t) := by
      unfold Res
      obtain ⟨z, hz⟩ := hmod16
      refine ⟨z - q3, ?_⟩
      dsimp only [halfS]
      omega
    have a := Nine.singles univ (D.phase (l0 t)) (fun i => D.phase (l0 t + v {i}))
      (fun i => omission l0 v c {i} t)
    have b := Nine.doubles (univ.powersetCard 2) _ _ (fun m => D.phase (l0 t + v m))
      (fun m => omission l0 v c m t) _ a
    exact resUnique h8_target b (by dsimp only [halfS]; simp)
  have ep : Target.phase = bottom D l0 v c := funext fun t => (hdigits t).1
  have eh : Target.high = upper D l0 v c := funext fun t => (hdigits t).2
  -- 4. Effective `pairStatus` holds for `c` (`c {i} = 1 → c {i, j} = c {j}`)!
  have hpair_eff (i j : Fin 9) (hne : i ≠ j) (hi : c {i} = 1) : c {i, j} = c {j} := by
    have hci : (∃ w, Nine.feasible D {i} w) ∧ sp (v {i}) k0 = 0 := by
      by_contra hno; simp [c, hno] at hi
    obtain ⟨hfi, hspi⟩ := hci
    obtain ⟨hfeasi, hρi⟩ := hv_prop {i} hfi
    have hiff : ((∃ w, Nine.feasible D {i, j} w) ∧ sp (v {i, j}) k0 = 0) ↔
                ((∃ w, Nine.feasible D {j} w) ∧ sp (v {j}) k0 = 0) := by
      constructor
      · rintro ⟨hfij, hspij⟩
        obtain ⟨hfeasij, hρij⟩ := hv_prop {i, j} hfij
        have hfj : ∃ w, Nine.feasible D {j} w := ⟨v {i} + v {i, j}, fun w => by
          rw [D.MAdd, Pi.add_apply, hfeasi, hfeasij]
          simp only [Dag.mask, sum_pair hne, sum_singleton]
          rw [← add_assoc, two, zero_add]⟩
        obtain ⟨hfeasj, hρj⟩ := hv_prop {j} hfj
        have veq : v {j} = v {i} + v {i, j} := by
          apply inj_kerρ
          · funext w
            rw [D.MAdd, Pi.add_apply, hfeasj, hfeasi, hfeasij]
            simp only [Dag.mask, sum_pair hne, sum_singleton]
            rw [← add_assoc, two, zero_add]
          · rw [map_add, hρj, hρi, hρij, add_zero]
        refine ⟨hfj, ?_⟩
        rw [veq, spAdd, hspi, hspij, add_zero]
      · rintro ⟨hfj, hspj⟩
        obtain ⟨hfeasj, hρj⟩ := hv_prop {j} hfj
        have hfij : ∃ w, Nine.feasible D {i, j} w := ⟨v {i} + v {j}, fun w => by
          rw [D.MAdd, Pi.add_apply, hfeasi, hfeasj]
          simp [Dag.mask, hne]⟩
        obtain ⟨hfeasij, hρij⟩ := hv_prop {i, j} hfij
        have veq : v {i, j} = v {i} + v {j} := by
          apply inj_kerρ
          · funext w
            rw [D.MAdd, Pi.add_apply, hfeasij, hfeasi, hfeasj]
            simp [Dag.mask, hne]
          · rw [map_add, hρij, hρi, hρj, add_zero]
        refine ⟨hfij, ?_⟩
        rw [veq, spAdd, hspi, hspj, add_zero]
    by_cases hr : (∃ w, Nine.feasible D {j} w) ∧ sp (v {j}) k0 = 0
    · have hl := hiff.mpr hr
      simp [c, hl, hr]
    · have hl : ¬ ((∃ w, Nine.feasible D {i, j} w) ∧ sp (v {i, j}) k0 = 0) :=
        fun h => hr (hiff.mp h)
      simp [c, hl, hr]
  -- 5. Projected map `B = proj A c : X 12 →+ L 9` satisfies `pol phase x y = sp (B x) (B y)` and `ker B = {0}`!
  let B := proj A c
  have hbpol (x y : X 12) : pol Target.phase x y = sp (B x) (B y) := by
    rw [ep]; exact bottomPol D l0 v c A eA x y
  have hunitRad (x : X 12) (hsupp : ∀ i, c {i} = 0 → A x i = 0) (y z w : X 12) :
      Nine.four (upper D l0 v c) x y z w = 0 := by
    have sing (i : Fin 9) : Nine.four (fun t => omission l0 v c {i} t *
        (1 + D.phase (l0 t) + D.phase (l0 t + v {i}))) x y z w = 0 := by
      obtain ⟨f, b0, r⟩ := affinePhase D l0 A eA (v {i})
      simp_rw [r]
      rcases bit (c {i}) with hi | hi
      · apply invariant; simp [omission, hi]
      · simp only [omission, hi, one_mul, prod_singleton]
        have t0 := testEq l0 A eA (v {i}) i
        have a0 := cancelSingle (left A i) (right A i) f
          (((l0 0 + v {i}) i).1 + 1) (((l0 0 + v {i}) i).2 + 1) b0 x y z w
        rw [← t0] at a0; exact a0
    let P (m : Masks 9) (t : X 12) := (∏ i ∈ m, omission l0 v c {i} t) + omission l0 v c m t
    have pr (i j : Fin 9) (hne : i ≠ j) (hi : c {i} = 1) :
        Nine.four (P {i, j}) x y z w = 0 := by
      have cp := hpair_eff i j hne hi
      rcases bit (c {j}) with hj | hj
      · apply invariant; simp [P, omission, hne, cp, hj]
      · have a0 := cancelPair (left A i) (right A i) (left A j) (right A j)
          (((l0 0 + v {i}) i).1 + 1) (((l0 0 + v {i}) i).2 + 1)
          (((l0 0 + v {j}) j).1 + 1) (((l0 0 + v {j}) j).2 + 1)
          (((l0 0 + v {i, j}) i).1 + 1) (((l0 0 + v {i, j}) i).2 + 1)
          (((l0 0 + v {i, j}) j).1 + 1) (((l0 0 + v {i, j}) j).2 + 1) x y z w
        rw [← testEq l0 A eA (v {i}) i, ← testEq l0 A eA (v {j}) j,
          ← testEq l0 A eA (v {i, j}) i, ← testEq l0 A eA (v {i, j}) j] at a0
        simp only [P, omission, hi, hj, cp, one_mul, prod_pair hne, prod_singleton]
        exact a0
    have pair (m : Masks 9) (hm : m ∈ (univ : Masks 9).powersetCard 2) :
        Nine.four (P m) x y z w = 0 := by
      obtain ⟨i, j, hne, rfl⟩ := card_eq_two.mp (mem_powersetCard.mp hm).2
      rcases bit (c {i}) with hi | hi
      · rcases bit (c {j}) with hj | hj
        · apply invariant; intro t
          have qk (k : Fin 9) (hk : c {k} = 0) : l0 (t + x) k = l0 t k := by
            have u := congrFun (show A (t + x) = A t + A x from map_add _ _ _) k
            rw [Pi.add_apply, hsupp k hk, add_zero, eA, eA, Pi.add_apply, Pi.add_apply] at u
            exact add_right_cancel u
          simp only [P, omission, hi, hj, prod_pair hne, zero_mul, Pi.add_apply, qk i hi, qk j hj]
        · rw [pair_comm i j]; exact pr j i hne.symm hj
      · exact pr i j hne hi
    have ee : upper D l0 v c = fun t =>
        (∑ i, omission l0 v c {i} t * (1 + D.phase (l0 t) + D.phase (l0 t + v {i}))) +
        ∑ m ∈ (univ : Masks 9).powersetCard 2, P m t := by
      funext t; simp only [upper, P, sum_add_distrib, add_assoc]
    rw [ee, fourAdd, fourSum, fourSum, sum_eq_zero (fun i _ => sing i), sum_eq_zero pair, zero_add]
  have hBinj : Function.Injective B := by
    have kerB (x : X 12) (hx : B x = 0) : x = 0 := by
      apply Target.detect
      · intro y; rw [hbpol, hx]; simp [sp]
      · rw [eh]
        apply hunitRad
        intro i hi
        have q := congrFun hx i
        simpa [B, proj, hi] using q
    intro x y hxy
    have zx (u : X 12) : u + u = 0 := funext fun _ => two _
    have hyy : B y + B y = 0 := by rw [← map_add, zx, map_zero]
    exact add_right_cancel ((kerB (x + y) (by rw [map_add, hxy, hyy])).trans (zx y).symm)
  -- 6. Apply `tooLarge9`: either some active unit `c {i0} = 1` supplies `w0 = single (1, 0) at i0`,
  --    or `∀ i, c {i} = 0` (`B = A`) and `w0 = k0` supplies the orthogonal vector outside `range A`!
  by_cases hhas : ∃ i0 : Fin 9, c {i0} = 1
  · obtain ⟨i0, hi0⟩ := hhas
    let w0 : L 9 := fun j => if j = i0 then (1, 0) else 0
    refine tooLarge9 B hBinj Target.g Target.gi
      (fun x y => (hbpol (Target.g x) y).symm.trans (Target.isotropic x y)) w0 ?_ ?_
    · intro y hy
      have h1 : (B y i0).1 = 0 := by simp [B, proj, hi0]
      have h2 : (w0 i0).1 = 1 := by simp [w0]
      rw [hy] at h1
      exact absurd (h1.symm.trans h2) (by decide +kernel)
    · intro x
      unfold sp
      apply sum_eq_zero
      intro j _
      by_cases hj : j = i0
      · subst j; simp [B, proj, hi0]
      · simp [w0, hj]
  · push Not at hhas
    have hc_zero (i : Fin 9) : c {i} = 0 := (bit (c {i})).resolve_right (hhas i)
    have hBA : B = A := by
      apply AddMonoidHom.ext; intro x; funext i
      simp [B, proj, hc_zero i]
    refine tooLarge9 B hBinj Target.g Target.gi
      (fun x y => (hbpol (Target.g x) y).symm.trans (Target.isotropic x y)) k0 ?_ ?_
    · intro y hy
      rw [hBA] at hy
      -- `ρ (A y) = 0` whereas `ρ k0 = 1`!
      have h1 : ρ (A y) = 0 := by rw [eA y, map_add, hρ_l0, hρ_l0, add_zero]
      rw [hy, hρk] at h1
      exact absurd h1 (by decide +kernel)
    · intro x
      rw [hBA]
      exact hsp_Ak0 (Target.g x)

/-- Exclusion of separable/block-blind high digits (covering `gauss.py` Witness 0 `z1*z2 + z3*z4 + z5*z6 + G(r)`
    and every circuit of arbitrary gate count whose mod-16 high digit `H` is invariant along any
    paired frequency difference `e_2 + e_9`? Wait: `G(r)` depends ONLY on `r`, i.e., `H(t)` only reads
    `t · r_j`, so shifting `t` by a `z`-dual frequency vector such as `e_2` + `e_9`? Check: `r_1 = 516 = 2^2 + 2^9`,
    so `t ↦ t + e_2` changes `t · r_1` identically to `t ↦ t + e_9`, i.e. `e_2 + e_9` is orthogonal to ALL `r`?
    No: `(e_2 + e_9) · (e_2 + e_9) = 1 + 1 = 0`! Every `r_j` has EVEN intersection with `e_2 + e_9`, so
    `H(t + e_2 + e_9) = H(t)` — wait: `e_2 + e_9` IS a radical vector (`g (e_0)`)!!
    If `H(t + e_2 + e_9) = H(t)` identically (as holds for Witness 0 since `H = 0`, AND for ANY `q(z) + G(r)`
    since `e_2 + e_9` is orthogonal to ALL six primal `r`-masks!), then `four H (g e_0) y z w = 0`,
    immediately contradicting `Target.detect`!). -/
theorem noRadicalBlindHigh (H : E → K) (hEq : H = Target.high)
    (x : E) (hx_ne : x ≠ 0) (hpar : Target.parallel x)
    (hinv : ∀ t : E, H (t + x) = H t) : False := by
  apply hx_ne
  apply Target.detect x
  · intro y
    have e (t : E) : Target.low (t + x) = Target.low t := by
      obtain ⟨a, b, c⟩ := Target.constP x hpar t
      rw [Target.low, Target.low, a, b, c]
    have z := e 0
    rw [zero_add] at z
    rw [Target.pl, pol, add_comm x y, e, z, add_assoc (Target.low y + Target.low 0), two]
  · intro y z w
    rw [← hEq]
    exact Nine.invariant H x y z w hinv

#print axioms SinkTwo.Dag.logFour
#print axioms tri2_diff_ideal
#print axioms tri1_shear_residual
#print axioms tri2_coupled_shear
#print axioms tri2_needs_all_three_shared_dirs
#print axioms tri2_in_8_ands
#print axioms hc4NineMod16
#print axioms hc4NineLayersMod16
#print axioms hc4NineTwoModFour
#print axioms quadThreeSumDivFour
#print axioms noKernelThree
#print axioms tooLarge9
#print axioms noNineUniformLine
#print axioms noRadicalBlindHigh
#print axioms tri2_shared_dir_nontrivial
#print axioms dag_run_shift_eq
#print axioms flipWalshAny
#print axioms evenSingleOfKernelVec

end HC4Cycle2
end
