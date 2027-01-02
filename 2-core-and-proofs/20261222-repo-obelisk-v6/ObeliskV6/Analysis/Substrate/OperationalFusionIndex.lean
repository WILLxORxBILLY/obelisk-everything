import ObeliskV6.Analysis.Substrate.IsingInclusionTower
import ObeliskV6.Analysis.Games.FusionCategoryDichotomy
import ObeliskV6.Fusion.RingsAll

/-!
# Operational fusion complete index, Frobenius–Perron optimality, and the pointed dichotomy

Mathlib (`ObeliskV6.Analysis.Substrate`).

Joins the multi-matrix inclusion complete-index theory (`FiniteInclusionIndex`) and the Ising
even-parity observable tower (`IsingInclusionTower`) to general finite fusion rings
(`FusionCategoryDichotomy.FusionRingData` and `ObeliskV6.Fusion.RingsAll`):

1. **Quantum-dimension character bounds and invertibility threshold (`dim_ge_one`,
   `dim_sq_eq_one_iff_invertible`, `dim_sq_ge_two_of_nonInvertible`, `pointed_iff_all_dim_eq_one`):**
   Every positive dimension character `χ : DimCharacter F` on a fusion ring `F : FusionRingData`
   satisfies `χ.d a ≥ 1` for all `a : F.Obj`, with `χ.d a = 1` (`χ.d a ^ 2 = 1`) if and only if `a`
   is invertible (`∑ c, F.N a (F.dual a) c = 1`), and `χ.d a ^ 2 ≥ 2` whenever `a` is
   non-invertible (`∑ c, F.N a (F.dual a) c ≥ 2`).
2. **Fusion-action inclusion index and variational trace optimality
   (`fusionFP_completeIndex_eq_dim_sq`, `fusion_completeIndex_ge_dim_sq`):**
   Left tensoring by `a : F.Obj` (`a_ij = F.N a i j`) defines a multi-matrix inclusion
   `fusionInclusionData F χ m hm a t ht` for any block sizes `m i > 0` and trace weights `t j > 0`.
   At Frobenius–Perron trace weights `t = χ.d`, every ambient block `j` has uniform block index
   `χ.d a ^ 2`, giving `finiteCompleteIndex = χ.d a ^ 2`; moreover, for **every** positive trace
   weight vector `t`, `χ.d a ^ 2 ≤ finiteCompleteIndex (fusionInclusionData F χ m hm a t ht)`.
3. **Core `FusionRing` realization, `TY(ℤ/n)` complete index `n`, and Level-A game equivalence
   (`ofCoreFusionRing`, `ty_line_completeIndex_eq_n`, `operational_fusion_index_levelA_dichotomy`):**
   Every `R : ObeliskV6.Fusion.FusionRing` converts to `FusionRingData`; in `TY(ℤ/n)` (`n ≥ 1`),
   every group label has optimal complete index `1` while the duality line `m` has optimal complete
   index `n` (recovering `2` for `TY(ℤ/2)` / Ising). Across any `(F, χ)`, all objects have optimal
   complete index `1` iff `F.IsPointed` (Level-A Magic Square win probability `≤ 8/9`), whereas
   some object has optimal complete index `≥ 2` iff `¬ F.IsPointed` (win probability `1`).
-/

namespace Obelisk.Substrate.OperationalFusionIndex

open Obelisk.Substrate.FiniteInclusionIndex
open ObeliskV6.Analysis.Games.FusionCategoryDichotomy
open scoped BigOperators

noncomputable section

instance instNonemptyFusionObj (F : FusionRingData) : Nonempty F.Obj := ⟨F.one⟩

/-! ## 1. Positive dimension characters and the non-invertibility threshold `d(a)² ≥ 2` -/

/-- A positive real dimension character on a finite fusion ring `F : FusionRingData`. -/
structure DimCharacter (F : FusionRingData) where
  d : F.Obj → ℝ
  d_pos : ∀ x, 0 < d x
  d_one : d F.one = 1
  d_dual : ∀ x, d (F.dual x) = d x
  d_mul : ∀ x y, (∑ c : F.Obj, (F.N x y c : ℝ) * d c) = d x * d y

section CharacterBounds

variable (F : FusionRingData) (χ : DimCharacter F)

theorem dim_sq_decomp (a : F.Obj) :
    χ.d a ^ 2 =
      1 + ∑ c ∈ Finset.univ.erase F.one, (F.N a (F.dual a) c : ℝ) * χ.d c := by
  have h1 : F.N a (F.dual a) F.one = 1 := by simp [F.N_dual_one]
  calc χ.d a ^ 2
      = χ.d a * χ.d (F.dual a) := by rw [sq, χ.d_dual a]
    _ = ∑ c : F.Obj, (F.N a (F.dual a) c : ℝ) * χ.d c := (χ.d_mul a (F.dual a)).symm
    _ = (F.N a (F.dual a) F.one : ℝ) * χ.d F.one +
          ∑ c ∈ Finset.univ.erase F.one, (F.N a (F.dual a) c : ℝ) * χ.d c := by
        rw [← Finset.add_sum_erase Finset.univ _ (Finset.mem_univ F.one)]
    _ = 1 + ∑ c ∈ Finset.univ.erase F.one, (F.N a (F.dual a) c : ℝ) * χ.d c := by
        rw [h1, χ.d_one]; norm_num

/-- Every simple object in a fusion ring with a positive dimension character has `d(a) ≥ 1`. -/
theorem dim_ge_one (a : F.Obj) : 1 ≤ χ.d a := by
  have hsq := dim_sq_decomp F χ a
  have hsum_nonneg :
      0 ≤ ∑ c ∈ Finset.univ.erase F.one, (F.N a (F.dual a) c : ℝ) * χ.d c :=
    Finset.sum_nonneg fun c _ => mul_nonneg (Nat.cast_nonneg _) (χ.d_pos c).le
  have hsq1 : 1 ≤ χ.d a ^ 2 := by linarith
  have hpos : 0 < χ.d a := χ.d_pos a
  nlinarith

theorem dim_sq_ge_channel_sum (a : F.Obj) :
    ((∑ c : F.Obj, F.N a (F.dual a) c : ℕ) : ℝ) ≤ χ.d a ^ 2 := by
  calc ((∑ c : F.Obj, F.N a (F.dual a) c : ℕ) : ℝ)
      = ∑ c : F.Obj, (F.N a (F.dual a) c : ℝ) * 1 := by
          push_cast
          refine Finset.sum_congr rfl fun c _ => (mul_one _).symm
    _ ≤ ∑ c : F.Obj, (F.N a (F.dual a) c : ℝ) * χ.d c := by
          refine Finset.sum_le_sum fun c _ =>
            mul_le_mul_of_nonneg_left (dim_ge_one F χ c) (Nat.cast_nonneg _)
    _ = χ.d a * χ.d (F.dual a) := χ.d_mul a (F.dual a)
    _ = χ.d a ^ 2 := by rw [χ.d_dual a, sq]

theorem dim_sq_eq_one_iff_invertible (a : F.Obj) :
    χ.d a ^ 2 = 1 ↔ ∑ c : F.Obj, F.N a (F.dual a) c = 1 := by
  constructor
  · intro h1
    have hle_r : ((∑ c : F.Obj, F.N a (F.dual a) c : ℕ) : ℝ) ≤ 1 := by
      linarith [dim_sq_ge_channel_sum F χ a]
    have hle : ∑ c : F.Obj, F.N a (F.dual a) c ≤ 1 := by exact_mod_cast hle_r
    have hge : 1 ≤ ∑ c : F.Obj, F.N a (F.dual a) c := F.N_dual_sum_ge_one a
    omega
  · intro hsum
    have hone : F.N a (F.dual a) F.one = 1 := by simp [F.N_dual_one]
    have herase : ∑ c ∈ Finset.univ.erase F.one, F.N a (F.dual a) c = 0 := by
      have hsplit := Finset.add_sum_erase Finset.univ (fun c => F.N a (F.dual a) c)
        (Finset.mem_univ F.one)
      omega
    have hzero : ∀ c ∈ Finset.univ.erase F.one, F.N a (F.dual a) c = 0 :=
      fun c hc => (Nat.eq_zero_of_le_zero
        (le_trans (Finset.single_le_sum (fun _ _ => Nat.zero_le _) hc) herase.le))
    rw [dim_sq_decomp F χ a]
    have hrzero : (∑ c ∈ Finset.univ.erase F.one, (F.N a (F.dual a) c : ℝ) * χ.d c) = 0 := by
      refine Finset.sum_eq_zero fun c hc => ?_
      rw [hzero c hc]
      simp
    linarith

theorem dim_eq_one_iff_invertible (a : F.Obj) :
    χ.d a = 1 ↔ ∑ c : F.Obj, F.N a (F.dual a) c = 1 := by
  rw [← dim_sq_eq_one_iff_invertible F χ a]
  have hpos : 0 < χ.d a := χ.d_pos a
  constructor
  · intro h; rw [h]; norm_num
  · intro h; nlinarith

/-- Every non-invertible simple object (`∑ c, N_{a, a*}^c ≥ 2`) has `d(a)² ≥ 2`, with `2` the
universal Ising / `TY(ℤ/2)` threshold. -/
theorem dim_sq_ge_two_of_nonInvertible (a : F.Obj)
    (ha : 2 ≤ ∑ c : F.Obj, F.N a (F.dual a) c) :
    2 ≤ χ.d a ^ 2 := by
  have ha_r : (2 : ℝ) ≤ ((∑ c : F.Obj, F.N a (F.dual a) c : ℕ) : ℝ) := by exact_mod_cast ha
  exact le_trans ha_r (dim_sq_ge_channel_sum F χ a)

theorem pointed_iff_all_dim_eq_one :
    F.IsPointed ↔ ∀ a : F.Obj, χ.d a = 1 := by
  unfold FusionRingData.IsPointed
  exact ⟨fun h a => (dim_eq_one_iff_invertible F χ a).mpr (h a),
    fun h a => (dim_eq_one_iff_invertible F χ a).mp (h a)⟩

end CharacterBounds

/-! ## 2. Operational fusion-action inclusion and variational trace optimality -/

section FusionInclusion

variable (F : FusionRingData) (χ : DimCharacter F)

/-- Multi-matrix inclusion induced by left fusion with `a : F.Obj` (`a_ij = F.N a i j`), for
arbitrary subalgebra matrix sizes `m i > 0` and ambient trace weights `t j > 0`. -/
def fusionInclusionData (m : F.Obj → Nat) (hm : ∀ i, 0 < m i)
    (a : F.Obj) (t : F.Obj → ℝ) (ht : ∀ j, 0 < t j) :
    InclusionData F.Obj F.Obj where
  m := m
  m_pos := hm
  a := fun i j => F.N a i j
  col_nonempty := fun j => by
    by_contra hnone
    push Not at hnone
    have hzero : ∀ i : F.Obj, F.N (F.dual a) j i = 0 := by
      intro i
      have h0 : F.N a i j ≤ 0 := hnone i
      rw [← F.N_frobenius a i j]
      omega
    have hsum : (∑ i : F.Obj, (F.N (F.dual a) j i : ℝ) * χ.d i) = 0 := by
      refine Finset.sum_eq_zero fun i _ => ?_
      rw [hzero i]; simp
    have hprod : 0 < χ.d (F.dual a) * χ.d j := mul_pos (χ.d_pos _) (χ.d_pos _)
    rw [← χ.d_mul (F.dual a) j, hsum] at hprod
    exact lt_irrefl 0 hprod
  row_nonempty := fun i => by
    by_contra hnone
    push Not at hnone
    have hzero : ∀ j : F.Obj, F.N a i j = 0 := fun j => Nat.eq_zero_of_le_zero (hnone j)
    have hsum : (∑ j : F.Obj, (F.N a i j : ℝ) * χ.d j) = 0 := by
      refine Finset.sum_eq_zero fun j _ => ?_
      rw [hzero j]; simp
    have hprod : 0 < χ.d a * χ.d i := mul_pos (χ.d_pos a) (χ.d_pos i)
    rw [← χ.d_mul a i, hsum] at hprod
    exact lt_irrefl 0 hprod
  t := t
  t_pos := ht

/-- Canonical Frobenius–Perron (Markov) fusion inclusion weighted by `t = χ.d`. -/
def fusionFPData (m : F.Obj → Nat) (hm : ∀ i, 0 < m i) (a : F.Obj) :
    InclusionData F.Obj F.Obj :=
  fusionInclusionData F χ m hm a χ.d χ.d_pos

theorem fusionFP_subalgebra_weight (m : F.Obj → Nat) (hm : ∀ i, 0 < m i)
    (a i : F.Obj) :
    s (fusionFPData F χ m hm a) i = χ.d a * χ.d i :=
  χ.d_mul a i

theorem fusionFP_blockIndex_eq_dim_sq (m : F.Obj → Nat) (hm : ∀ i, 0 < m i)
    (a j : F.Obj) :
    blockIndex (fusionFPData F χ m hm a) j = χ.d a ^ 2 := by
  let D := fusionFPData F χ m hm a
  unfold blockIndex
  have hdj : χ.d j ≠ 0 := (χ.d_pos j).ne'
  calc ∑ i : F.Obj, (D.a i j : ℝ) * (s D i / D.t j)
      = (χ.d a / χ.d j) * ∑ i : F.Obj, (F.N (F.dual a) j i : ℝ) * χ.d i := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [fusionFP_subalgebra_weight F χ m hm a i]
          dsimp [D, fusionFPData, fusionInclusionData]
          rw [F.N_frobenius a i j]
          ring
    _ = (χ.d a / χ.d j) * (χ.d (F.dual a) * χ.d j) := by
          rw [χ.d_mul (F.dual a) j]
    _ = χ.d a ^ 2 := by
          rw [χ.d_dual a]
          field_simp [hdj]

/-- **Exact Frobenius–Perron fusion complete index:** at `t = χ.d`, the complete index of left
fusion by `a` equals `d(a)²`, independent of the subalgebra block sizes `m i`. -/
theorem fusionFP_completeIndex_eq_dim_sq (m : F.Obj → Nat) (hm : ∀ i, 0 < m i)
    (a : F.Obj) :
    finiteCompleteIndex (fusionFPData F χ m hm a) = χ.d a ^ 2 := by
  let D := fusionFPData F χ m hm a
  rw [finiteCompleteIndex_eq D]
  apply le_antisymm
  · refine Finset.sup'_le _ _ fun j _ => ?_
    rw [fusionFP_blockIndex_eq_dim_sq F χ m hm a j]
  · have hle := Finset.le_sup' (blockIndex D) (Finset.mem_univ F.one)
    rwa [fusionFP_blockIndex_eq_dim_sq F χ m hm a F.one] at hle

/-- **Variational optimality of Frobenius–Perron trace weights:** for *every* positive trace weight
vector `t : F.Obj → ℝ`, the complete index of `fusionInclusionData F χ m hm a t ht` is at least
`d(a)²`. -/
theorem fusion_completeIndex_ge_dim_sq (m : F.Obj → Nat) (hm : ∀ i, 0 < m i)
    (a : F.Obj) (t : F.Obj → ℝ) (ht : ∀ j, 0 < t j) :
    χ.d a ^ 2 ≤ finiteCompleteIndex (fusionInclusionData F χ m hm a t ht) := by
  let D := fusionInclusionData F χ m hm a t ht
  rw [finiteCompleteIndex_eq D]
  let R := inclusionIndex D
  have hbj : ∀ j : F.Obj, blockIndex D j * t j = ∑ i : F.Obj, (F.N a i j : ℝ) * s D i := by
    intro j
    unfold blockIndex
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    have htj : t j ≠ 0 := (ht j).ne'
    dsimp [D, fusionInclusionData]
    field_simp [htj]
  have hsum_le :
      (∑ j : F.Obj, (∑ i : F.Obj, (F.N a i j : ℝ) * s D i) * χ.d j) ≤
        R * ∑ j : F.Obj, t j * χ.d j := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun j _ => ?_
    rw [← hbj j]
    have hle_j : blockIndex D j ≤ R :=
      Finset.le_sup' (blockIndex D) (Finset.mem_univ j)
    have hpos_j : 0 ≤ t j * χ.d j := mul_nonneg (ht j).le (χ.d_pos j).le
    calc (blockIndex D j * t j) * χ.d j
        = blockIndex D j * (t j * χ.d j) := by ring
      _ ≤ R * (t j * χ.d j) := mul_le_mul_of_nonneg_right hle_j hpos_j
  have hlhs :
      (∑ j : F.Obj, (∑ i : F.Obj, (F.N a i j : ℝ) * s D i) * χ.d j) =
        χ.d a ^ 2 * ∑ k : F.Obj, t k * χ.d k := by
    calc (∑ j : F.Obj, (∑ i : F.Obj, (F.N a i j : ℝ) * s D i) * χ.d j)
        = ∑ i : F.Obj, s D i * (∑ j : F.Obj, (F.N a i j : ℝ) * χ.d j) := by
            simp_rw [Finset.sum_mul]
            rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [Finset.mul_sum]
            refine Finset.sum_congr rfl fun j _ => by ring
      _ = ∑ i : F.Obj, s D i * (χ.d a * χ.d i) := by
            refine Finset.sum_congr rfl fun i _ => by rw [χ.d_mul a i]
      _ = χ.d a * ∑ i : F.Obj, (∑ k : F.Obj, (F.N a i k : ℝ) * t k) * χ.d i := by
            rw [Finset.mul_sum]
            refine Finset.sum_congr rfl fun i _ => ?_
            dsimp [s, D, fusionInclusionData]
            ring
      _ = χ.d a * ∑ k : F.Obj, t k * (∑ i : F.Obj, (F.N (F.dual a) k i : ℝ) * χ.d i) := by
            congr 1
            simp_rw [Finset.sum_mul]
            rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun k _ => ?_
            rw [Finset.mul_sum]
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [F.N_frobenius a i k]
            ring
      _ = χ.d a * ∑ k : F.Obj, t k * (χ.d (F.dual a) * χ.d k) := by
            congr 1
            refine Finset.sum_congr rfl fun k _ => by rw [χ.d_mul (F.dual a) k]
      _ = χ.d a ^ 2 * ∑ k : F.Obj, t k * χ.d k := by
            simp_rw [χ.d_dual a]
            rw [Finset.mul_sum, Finset.mul_sum]
            refine Finset.sum_congr rfl fun k _ => by ring
  rw [hlhs] at hsum_le
  have hW_pos : 0 < ∑ k : F.Obj, t k * χ.d k := by
    apply Finset.sum_pos'
    · intro k _
      exact mul_nonneg (ht k).le (χ.d_pos k).le
    · exact ⟨F.one, Finset.mem_univ F.one, mul_pos (ht F.one) (χ.d_pos F.one)⟩
  exact le_of_mul_le_mul_right hsum_le hW_pos

end FusionInclusion

/-! ## 3. Join from `ObeliskV6.Fusion.FusionRing`, `TY(ℤ/n)` complete index `n`, and Level-A games -/

theorem sumTo_eq_fin_sum (f : Nat → Nat) (m : Nat) :
    ObeliskV6.Fusion.sumTo f m = ∑ i : Fin m, f i.val := by
  induction m with
  | zero => simp [ObeliskV6.Fusion.sumTo]
  | succ m ih =>
    show ObeliskV6.Fusion.sumTo f m + f m = _
    rw [Fin.sum_univ_castSucc, ih]
    rfl

/-- Canonical realization of any core `R : ObeliskV6.Fusion.FusionRing` as a `FusionRingData`. -/
def ofCoreFusionRing (R : ObeliskV6.Fusion.FusionRing) : FusionRingData where
  Obj := Fin R.size
  one := ⟨0, R.size_pos⟩
  dual := fun a => ⟨R.dual a.val, R.dual_lt a.isLt⟩
  N := fun a b c => R.N a.val b.val c.val
  dual_dual := fun a => Fin.ext (R.dual_dual a.isLt)
  N_one_left := fun a c => by
    rw [R.unit_left a.isLt c.isLt]
    by_cases h : c = a
    · subst h; simp
    · have hne : a.val ≠ c.val := fun hv => h (Fin.ext hv.symm)
      simp [h, hne]
  N_one_right := fun a c => by
    rw [R.unit_right a.isLt c.isLt]
    by_cases h : c = a
    · subst h; simp
    · have hne : a.val ≠ c.val := fun hv => h (Fin.ext hv.symm)
      simp [h, hne]
  N_dual_one := fun a b => by
    rw [R.based a.isLt b.isLt]
    by_cases h : b = ⟨R.dual a.val, R.dual_lt a.isLt⟩
    · subst h; simp
    · have hne : b.val ≠ R.dual a.val := fun hv => h (Fin.ext hv)
      simp [h, hne]
  N_assoc := fun a b c e => by
    rw [← sumTo_eq_fin_sum (fun k => R.N a.val b.val k * R.N k c.val e.val) R.size,
      ← sumTo_eq_fin_sum (fun k => R.N a.val k e.val * R.N b.val c.val k) R.size]
    rw [R.assoc a.isLt b.isLt c.isLt e.isLt]
    exact ObeliskV6.Fusion.sumTo_congr _ _ R.size fun i _ => Nat.mul_comm _ _
  N_frobenius := fun a b c => R.frob a.isLt b.isLt c.isLt

/-- Positive Frobenius–Perron dimension character `d(g) = 1`, `d(m) = √n` on `TY(ℤ/n)` (`n ≥ 1`). -/
def tyDimChar (n : Nat) (hn : 0 < n) :
    DimCharacter (ofCoreFusionRing (ObeliskV6.Fusion.tyRing n hn)) where
  d x := if x.val < n then 1 else Real.sqrt n
  d_pos x := by
    split_ifs
    · exact zero_lt_one
    · exact Real.sqrt_pos.mpr (Nat.cast_pos.mpr hn)
  d_one := by simp [ofCoreFusionRing, hn]
  d_dual x := by
    have hx : x.val < n + 1 := x.isLt
    change (if (ObeliskV6.Fusion.tyTable n).dual x.val < n then (1 : ℝ) else Real.sqrt n) =
      if x.val < n then 1 else Real.sqrt n
    rw [ObeliskV6.Fusion.ty_dual]
    by_cases h : x.val < n
    · by_cases h0 : x.val = 0 <;> simp [h, h0, hn] <;> omega
    · simp [h]
  d_mul x y := by
    have hx : x.val < n + 1 := x.isLt
    have hy : y.val < n + 1 := y.isLt
    change (∑ c : Fin (n + 1),
        ((ObeliskV6.Fusion.tyTable n).N x.val y.val c.val : ℝ) *
          (if c.val < n then 1 else Real.sqrt n)) =
      (if x.val < n then 1 else Real.sqrt n) * (if y.val < n then 1 else Real.sqrt n)
    by_cases h1 : x.val < n ∧ y.val < n
    · let c₀ : Fin (n + 1) := ⟨(x.val + y.val) % n, Nat.lt_succ_of_lt (Nat.mod_lt _ hn)⟩
      rw [Finset.sum_eq_single c₀]
      · have hc0 : c₀.val < n := Nat.mod_lt _ hn
        have hN : (ObeliskV6.Fusion.tyTable n).N x.val y.val c₀.val = 1 := by
          show (if x.val < n ∧ y.val < n then (if c₀.val = (x.val + y.val) % n then 1 else 0)
            else _) = 1
          simp [h1, c₀]
        simp [hN, hc0, h1.1, h1.2]
      · intro c _ hc
        have hne : c.val ≠ (x.val + y.val) % n := fun hv => hc (Fin.ext hv)
        have hN : (ObeliskV6.Fusion.tyTable n).N x.val y.val c.val = 0 := by
          show (if x.val < n ∧ y.val < n then (if c.val = (x.val + y.val) % n then 1 else 0)
            else _) = 0
          simp [h1, hne]
        simp [hN]
      · intro hc0; exact False.elim (hc0 (Finset.mem_univ c₀))
    · by_cases h2 : x.val < n ∨ y.val < n
      · let mObj : Fin (n + 1) := ⟨n, Nat.lt_succ_self n⟩
        rw [Finset.sum_eq_single mObj]
        · have hN : (ObeliskV6.Fusion.tyTable n).N x.val y.val mObj.val = 1 := by
            show (if x.val < n ∧ y.val < n then _
              else if x.val < n ∨ y.val < n then (if mObj.val = n then 1 else 0) else _) = 1
            simp [h1, h2, mObj]
          simp only [hN, Nat.cast_one, one_mul, mObj, lt_self_iff_false, ↓reduceIte]
          rcases h2 with hxl | hyl
          · have hyn : ¬ y.val < n := fun hy' => h1 ⟨hxl, hy'⟩
            simp [hxl, hyn]
          · have hxn : ¬ x.val < n := fun hx' => h1 ⟨hx', hyl⟩
            simp [hxn, hyl]
        · intro c _ hc
          have hne : c.val ≠ n := fun hv => hc (Fin.ext hv)
          have hN : (ObeliskV6.Fusion.tyTable n).N x.val y.val c.val = 0 := by
            show (if x.val < n ∧ y.val < n then _
              else if x.val < n ∨ y.val < n then (if c.val = n then 1 else 0) else _) = 0
            simp [h1, h2, hne]
          simp [hN]
        · intro hm; exact False.elim (hm (Finset.mem_univ mObj))
      · have hxn : ¬ x.val < n := fun hx' => h2 (Or.inl hx')
        have hyn : ¬ y.val < n := fun hy' => h2 (Or.inr hy')
        rw [Fin.sum_univ_castSucc]
        have hlast : (ObeliskV6.Fusion.tyTable n).N x.val y.val n = 0 := by
          show (if x.val < n ∧ y.val < n then _
            else if x.val < n ∨ y.val < n then _ else (if n < n then 1 else 0)) = 0
          simp [h1, h2]
        have hinit : ∀ i : Fin n,
            (ObeliskV6.Fusion.tyTable n).N x.val y.val i.val = 1 := by
          intro i
          show (if x.val < n ∧ y.val < n then _
            else if x.val < n ∨ y.val < n then _ else (if i.val < n then 1 else 0)) = 1
          simp [h1, h2, i.isLt]
        simp only [Fin.val_castSucc, Fin.val_last, hlast, Nat.cast_zero, zero_mul, add_zero,
          hxn, hyn, ↓reduceIte]
        have hsum_n : (∑ i : Fin n,
            ((ObeliskV6.Fusion.tyTable n).N x.val y.val i.val : ℝ) *
              (if i.val < n then 1 else Real.sqrt n)) = (n : ℝ) := by
          simp [hinit, Fin.is_lt]
        rw [hsum_n, Real.mul_self_sqrt (Nat.cast_nonneg n)]

/-- **Exact `TY(ℤ/n)` complete index (`n` on the duality line, `1` on the group):** in `TY(ℤ/n)`
(`n ≥ 1`), left fusion by any group element `g < n` has Frobenius–Perron complete index `1`, while
left fusion by the duality line `m = n` has exact Frobenius–Perron complete index `n` (and `≥ n`
for every positive trace weight vector `t`). -/
theorem ty_line_completeIndex_eq_n (n : Nat) (hn : 0 < n)
    (m : Fin (n + 1) → Nat) (hm : ∀ i, 0 < m i) :
    let F := ofCoreFusionRing (ObeliskV6.Fusion.tyRing n hn)
    let χ := tyDimChar n hn
    let line : F.Obj := ⟨n, Nat.lt_succ_self n⟩
    finiteCompleteIndex (fusionFPData F χ m hm line) = (n : ℝ) ∧
    (∀ (t : F.Obj → ℝ) (ht : ∀ j, 0 < t j),
      (n : ℝ) ≤ finiteCompleteIndex (fusionInclusionData F χ m hm line t ht)) ∧
    (∀ g : F.Obj, g.val < n →
      finiteCompleteIndex (fusionFPData F χ m hm g) = 1) := by
  intro F χ line
  have hline_sq : χ.d line ^ 2 = (n : ℝ) := by
    change (if n < n then (1 : ℝ) else Real.sqrt n) ^ 2 = (n : ℝ)
    simp [Real.sq_sqrt (Nat.cast_nonneg n)]
  refine ⟨?_, ?_, ?_⟩
  · rw [fusionFP_completeIndex_eq_dim_sq F χ m hm line, hline_sq]
  · intro t ht
    rw [← hline_sq]
    exact fusion_completeIndex_ge_dim_sq F χ m hm line t ht
  · intro g hg
    rw [fusionFP_completeIndex_eq_dim_sq F χ m hm g]
    change (if g.val < n then (1 : ℝ) else Real.sqrt n) ^ 2 = 1
    simp [hg]

/-- **Operational fusion complete-index vs. Level-A pointed dichotomy:** for any fusion ring `F`
equipped with a positive dimension character `χ` and block sizes `m i > 0`:
1. Every object `a : F.Obj` has Frobenius–Perron complete index `1` **if and only if** `F.IsPointed`
   (where Level-A Magic Square win probability is bounded by `8 / 9`).
2. There exists an object `a : F.Obj` whose complete index is `≥ 2` for *every* positive trace
   weight vector `t` **if and only if** `¬ F.IsPointed` (where `F` embeds the `4 × 4` Magic Square
   observables with win probability `1`). -/
theorem operational_fusion_index_levelA_dichotomy
    (F : FusionRingData) (χ : DimCharacter F)
    (m : F.Obj → Nat) (hm : ∀ i, 0 < m i) :
    ((∀ a : F.Obj, finiteCompleteIndex (fusionFPData F χ m hm a) = 1) ↔ F.IsPointed) ∧
    ((∃ a : F.Obj, ∀ (t : F.Obj → ℝ) (ht : ∀ j, 0 < t j),
        2 ≤ finiteCompleteIndex (fusionInclusionData F χ m hm a t ht)) ↔ ¬ F.IsPointed) := by
  refine ⟨?_, ?_⟩
  · rw [pointed_iff_all_dim_eq_one F χ]
    constructor
    · intro hall a
      have hsq := hall a
      rw [fusionFP_completeIndex_eq_dim_sq F χ m hm a] at hsq
      have hpos := χ.d_pos a
      nlinarith
    · intro hall a
      rw [fusionFP_completeIndex_eq_dim_sq F χ m hm a, hall a]
      norm_num
  · constructor
    · rintro ⟨a, ha⟩ hP
      have h1 : χ.d a = 1 := (pointed_iff_all_dim_eq_one F χ).mp hP a
      have hfp := ha χ.d χ.d_pos
      change 2 ≤ finiteCompleteIndex (fusionFPData F χ m hm a) at hfp
      rw [fusionFP_completeIndex_eq_dim_sq F χ m hm a, h1] at hfp
      norm_num at hfp
    · intro hNP
      unfold FusionRingData.IsPointed at hNP
      push Not at hNP
      obtain ⟨a, ha_ne⟩ := hNP
      have ha_ge1 : 1 ≤ ∑ c : F.Obj, F.N a (F.dual a) c := F.N_dual_sum_ge_one a
      have ha_ge2 : 2 ≤ ∑ c : F.Obj, F.N a (F.dual a) c := by omega
      have hdsq : 2 ≤ χ.d a ^ 2 := dim_sq_ge_two_of_nonInvertible F χ a ha_ge2
      exact ⟨a, fun t ht => le_trans hdsq (fusion_completeIndex_ge_dim_sq F χ m hm a t ht)⟩

end

end Obelisk.Substrate.OperationalFusionIndex
