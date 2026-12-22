import ObeliskV6.Analysis.Substrate.OperationalFusionIndex

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.OperationalFusionIndex`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.OperationalFusionIndex — `ObeliskV6/Analysis/Substrate/OperationalFusionIndex.lean` -/

/--
info: structure Obelisk.Substrate.OperationalFusionIndex.DimCharacter
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) : Type
number of parameters: 1
fields:
  Obelisk.Substrate.OperationalFusionIndex.DimCharacter.d : F.Obj → ℝ
  Obelisk.Substrate.OperationalFusionIndex.DimCharacter.d_pos : ∀ (x : F.Obj), 0 < self.d x
  Obelisk.Substrate.OperationalFusionIndex.DimCharacter.d_one : self.d F.one = 1
  Obelisk.Substrate.OperationalFusionIndex.DimCharacter.d_dual : ∀ (x : F.Obj), self.d (F.dual x) = self.d x
  Obelisk.Substrate.OperationalFusionIndex.DimCharacter.d_mul : ∀ (x y : F.Obj),
      ∑ c : F.Obj, (↑(F.N x y c) : ℝ) * self.d c = self.d x * self.d y
constructor:
  Obelisk.Substrate.OperationalFusionIndex.DimCharacter.mk
    {F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData} (d : F.Obj → ℝ)
    (d_pos : ∀ (x : F.Obj), 0 < d x) (d_one : d F.one = 1) (d_dual : ∀ (x : F.Obj), d (F.dual x) = d x)
    (d_mul : ∀ (x y : F.Obj), ∑ c : F.Obj, (↑(F.N x y c) : ℝ) * d c = d x * d y) :
    Obelisk.Substrate.OperationalFusionIndex.DimCharacter F
-/
#guard_msgs in
#print Obelisk.Substrate.OperationalFusionIndex.DimCharacter

/--
info: 'Obelisk.Substrate.OperationalFusionIndex.dim_sq_decomp' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalFusionIndex.dim_sq_decomp

/--
info: Obelisk.Substrate.OperationalFusionIndex.dim_sq_decomp
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData)
  (χ : Obelisk.Substrate.OperationalFusionIndex.DimCharacter F) (a : F.Obj) :
  χ.d a ^ 2 = 1 + ∑ c ∈ Finset.univ.erase F.one, (↑(F.N a (F.dual a) c) : ℝ) * χ.d c
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalFusionIndex.dim_sq_decomp

/--
info: 'Obelisk.Substrate.OperationalFusionIndex.dim_ge_one' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalFusionIndex.dim_ge_one

/--
info: Obelisk.Substrate.OperationalFusionIndex.dim_ge_one
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData)
  (χ : Obelisk.Substrate.OperationalFusionIndex.DimCharacter F) (a : F.Obj) : 1 ≤ χ.d a
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalFusionIndex.dim_ge_one

/--
info: 'Obelisk.Substrate.OperationalFusionIndex.dim_sq_ge_channel_sum' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalFusionIndex.dim_sq_ge_channel_sum

/--
info: Obelisk.Substrate.OperationalFusionIndex.dim_sq_ge_channel_sum
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData)
  (χ : Obelisk.Substrate.OperationalFusionIndex.DimCharacter F) (a : F.Obj) :
  (↑(∑ c : F.Obj, F.N a (F.dual a) c) : ℝ) ≤ χ.d a ^ 2
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalFusionIndex.dim_sq_ge_channel_sum

/--
info: 'Obelisk.Substrate.OperationalFusionIndex.dim_sq_eq_one_iff_invertible' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalFusionIndex.dim_sq_eq_one_iff_invertible

/--
info: Obelisk.Substrate.OperationalFusionIndex.dim_sq_eq_one_iff_invertible
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData)
  (χ : Obelisk.Substrate.OperationalFusionIndex.DimCharacter F) (a : F.Obj) :
  χ.d a ^ 2 = 1 ↔ ∑ c : F.Obj, F.N a (F.dual a) c = 1
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalFusionIndex.dim_sq_eq_one_iff_invertible

/--
info: 'Obelisk.Substrate.OperationalFusionIndex.dim_eq_one_iff_invertible' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalFusionIndex.dim_eq_one_iff_invertible

/--
info: Obelisk.Substrate.OperationalFusionIndex.dim_eq_one_iff_invertible
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData)
  (χ : Obelisk.Substrate.OperationalFusionIndex.DimCharacter F) (a : F.Obj) :
  χ.d a = 1 ↔ ∑ c : F.Obj, F.N a (F.dual a) c = 1
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalFusionIndex.dim_eq_one_iff_invertible

/--
info: 'Obelisk.Substrate.OperationalFusionIndex.dim_sq_ge_two_of_nonInvertible' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalFusionIndex.dim_sq_ge_two_of_nonInvertible

/--
info: Obelisk.Substrate.OperationalFusionIndex.dim_sq_ge_two_of_nonInvertible
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData)
  (χ : Obelisk.Substrate.OperationalFusionIndex.DimCharacter F) (a : F.Obj) (ha : 2 ≤ ∑ c : F.Obj, F.N a (F.dual a) c) :
  2 ≤ χ.d a ^ 2
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalFusionIndex.dim_sq_ge_two_of_nonInvertible

/--
info: 'Obelisk.Substrate.OperationalFusionIndex.pointed_iff_all_dim_eq_one' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalFusionIndex.pointed_iff_all_dim_eq_one

/--
info: Obelisk.Substrate.OperationalFusionIndex.pointed_iff_all_dim_eq_one
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData)
  (χ : Obelisk.Substrate.OperationalFusionIndex.DimCharacter F) : F.IsPointed ↔ ∀ (a : F.Obj), χ.d a = 1
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalFusionIndex.pointed_iff_all_dim_eq_one

/--
info: def Obelisk.Substrate.OperationalFusionIndex.fusionInclusionData : (F :
    ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) →
  Obelisk.Substrate.OperationalFusionIndex.DimCharacter F →
    (m : F.Obj → ℕ) →
      (∀ (i : F.Obj), 0 < m i) →
        F.Obj →
          (t : F.Obj → ℝ) →
            (∀ (j : F.Obj), 0 < t j) → Obelisk.Substrate.FiniteInclusionIndex.InclusionData F.Obj F.Obj :=
fun (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData)
    (χ : Obelisk.Substrate.OperationalFusionIndex.DimCharacter F) (m : F.Obj → ℕ) (hm : ∀ (i : F.Obj), 0 < m i)
    (a : F.Obj) (t : F.Obj → ℝ) (ht : ∀ (j : F.Obj), 0 < t j) =>
  { m := m, m_pos := hm, a := fun (i j : F.Obj) => F.N a i j, col_nonempty := ⋯, row_nonempty := ⋯, t := t,
    t_pos := ht }
-/
#guard_msgs in
#print Obelisk.Substrate.OperationalFusionIndex.fusionInclusionData

/--
info: def Obelisk.Substrate.OperationalFusionIndex.fusionFPData : (F :
    ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData) →
  Obelisk.Substrate.OperationalFusionIndex.DimCharacter F →
    (m : F.Obj → ℕ) →
      (∀ (i : F.Obj), 0 < m i) → F.Obj → Obelisk.Substrate.FiniteInclusionIndex.InclusionData F.Obj F.Obj :=
fun (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData)
    (χ : Obelisk.Substrate.OperationalFusionIndex.DimCharacter F) (m : F.Obj → ℕ) (hm : ∀ (i : F.Obj), 0 < m i)
    (a : F.Obj) =>
  Obelisk.Substrate.OperationalFusionIndex.fusionInclusionData F χ m hm a χ.d ⋯
-/
#guard_msgs in
#print Obelisk.Substrate.OperationalFusionIndex.fusionFPData

/--
info: 'Obelisk.Substrate.OperationalFusionIndex.fusionFP_subalgebra_weight' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalFusionIndex.fusionFP_subalgebra_weight

/--
info: Obelisk.Substrate.OperationalFusionIndex.fusionFP_subalgebra_weight
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData)
  (χ : Obelisk.Substrate.OperationalFusionIndex.DimCharacter F) (m : F.Obj → ℕ) (hm : ∀ (i : F.Obj), 0 < m i)
  (a i : F.Obj) :
  Obelisk.Substrate.FiniteInclusionIndex.s (Obelisk.Substrate.OperationalFusionIndex.fusionFPData F χ m hm a) i =
    χ.d a * χ.d i
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalFusionIndex.fusionFP_subalgebra_weight

/--
info: 'Obelisk.Substrate.OperationalFusionIndex.fusionFP_blockIndex_eq_dim_sq' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalFusionIndex.fusionFP_blockIndex_eq_dim_sq

/--
info: Obelisk.Substrate.OperationalFusionIndex.fusionFP_blockIndex_eq_dim_sq
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData)
  (χ : Obelisk.Substrate.OperationalFusionIndex.DimCharacter F) (m : F.Obj → ℕ) (hm : ∀ (i : F.Obj), 0 < m i)
  (a j : F.Obj) :
  Obelisk.Substrate.FiniteInclusionIndex.blockIndex (Obelisk.Substrate.OperationalFusionIndex.fusionFPData F χ m hm a)
      j =
    χ.d a ^ 2
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalFusionIndex.fusionFP_blockIndex_eq_dim_sq

/--
info: 'Obelisk.Substrate.OperationalFusionIndex.fusionFP_completeIndex_eq_dim_sq' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalFusionIndex.fusionFP_completeIndex_eq_dim_sq

/--
info: Obelisk.Substrate.OperationalFusionIndex.fusionFP_completeIndex_eq_dim_sq
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData)
  (χ : Obelisk.Substrate.OperationalFusionIndex.DimCharacter F) (m : F.Obj → ℕ) (hm : ∀ (i : F.Obj), 0 < m i)
  (a : F.Obj) :
  Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
      (Obelisk.Substrate.OperationalFusionIndex.fusionFPData F χ m hm a) =
    χ.d a ^ 2
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalFusionIndex.fusionFP_completeIndex_eq_dim_sq

/--
info: 'Obelisk.Substrate.OperationalFusionIndex.fusion_completeIndex_ge_dim_sq' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalFusionIndex.fusion_completeIndex_ge_dim_sq

/--
info: Obelisk.Substrate.OperationalFusionIndex.fusion_completeIndex_ge_dim_sq
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData)
  (χ : Obelisk.Substrate.OperationalFusionIndex.DimCharacter F) (m : F.Obj → ℕ) (hm : ∀ (i : F.Obj), 0 < m i)
  (a : F.Obj) (t : F.Obj → ℝ) (ht : ∀ (j : F.Obj), 0 < t j) :
  χ.d a ^ 2 ≤
    Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
      (Obelisk.Substrate.OperationalFusionIndex.fusionInclusionData F χ m hm a t ht)
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalFusionIndex.fusion_completeIndex_ge_dim_sq

/--
info: 'Obelisk.Substrate.OperationalFusionIndex.sumTo_eq_fin_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalFusionIndex.sumTo_eq_fin_sum

/--
info: Obelisk.Substrate.OperationalFusionIndex.sumTo_eq_fin_sum (f : ℕ → ℕ) (m : ℕ) :
  ObeliskV6.Fusion.sumTo f m = ∑ i : Fin m, f (↑i : ℕ)
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalFusionIndex.sumTo_eq_fin_sum

/--
info: def Obelisk.Substrate.OperationalFusionIndex.ofCoreFusionRing : ObeliskV6.Fusion.FusionRing →
  ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData :=
fun (R : ObeliskV6.Fusion.FusionRing) =>
  { Obj := Fin R.size, fintypeObj := Fin.fintype R.size, decEqObj := instDecidableEqFin R.size, one := ⟨0, ⋯⟩,
    dual := fun (a : Fin R.size) => ⟨R.dual (↑a : ℕ), ⋯⟩,
    N := fun (a b c : Fin R.size) => R.N (↑a : ℕ) (↑b : ℕ) (↑c : ℕ), dual_dual := ⋯, N_one_left := ⋯, N_one_right := ⋯,
    N_dual_one := ⋯, N_assoc := ⋯, N_frobenius := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.OperationalFusionIndex.ofCoreFusionRing

/--
info: def Obelisk.Substrate.OperationalFusionIndex.tyDimChar : (n : ℕ) →
  (hn : 0 < n) →
    Obelisk.Substrate.OperationalFusionIndex.DimCharacter
      (Obelisk.Substrate.OperationalFusionIndex.ofCoreFusionRing (ObeliskV6.Fusion.tyRing n hn)) :=
fun (n : ℕ) (hn : 0 < n) =>
  {
    d := fun (x : (Obelisk.Substrate.OperationalFusionIndex.ofCoreFusionRing (ObeliskV6.Fusion.tyRing n hn)).Obj) =>
      if (↑x : ℕ) < n then 1 else √(↑n : ℝ),
    d_pos := ⋯, d_one := ⋯, d_dual := ⋯, d_mul := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.OperationalFusionIndex.tyDimChar

/--
info: 'Obelisk.Substrate.OperationalFusionIndex.ty_line_completeIndex_eq_n' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalFusionIndex.ty_line_completeIndex_eq_n

/--
info: Obelisk.Substrate.OperationalFusionIndex.ty_line_completeIndex_eq_n (n : ℕ) (hn : 0 < n) (m : Fin (n + 1) → ℕ)
  (hm : ∀ (i : Fin (n + 1)), 0 < m i) :
  let F := Obelisk.Substrate.OperationalFusionIndex.ofCoreFusionRing (ObeliskV6.Fusion.tyRing n hn);
  have χ := Obelisk.Substrate.OperationalFusionIndex.tyDimChar n hn;
  have line := ⟨n, ⋯⟩;
  Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
        (Obelisk.Substrate.OperationalFusionIndex.fusionFPData F χ m hm line) =
      (↑n : ℝ) ∧
    (∀ (t : F.Obj → ℝ) (ht : ∀ (j : F.Obj), 0 < t j),
        (↑n : ℝ) ≤
          Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
            (Obelisk.Substrate.OperationalFusionIndex.fusionInclusionData F χ m hm line t ht)) ∧
      ∀ (g : F.Obj),
        (↑g : ℕ) < n →
          Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
              (Obelisk.Substrate.OperationalFusionIndex.fusionFPData F χ m hm g) =
            1
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalFusionIndex.ty_line_completeIndex_eq_n

/--
info: 'Obelisk.Substrate.OperationalFusionIndex.operational_fusion_index_levelA_dichotomy' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalFusionIndex.operational_fusion_index_levelA_dichotomy

/--
info: Obelisk.Substrate.OperationalFusionIndex.operational_fusion_index_levelA_dichotomy
  (F : ObeliskV6.Analysis.Games.FusionCategoryDichotomy.FusionRingData)
  (χ : Obelisk.Substrate.OperationalFusionIndex.DimCharacter F) (m : F.Obj → ℕ) (hm : ∀ (i : F.Obj), 0 < m i) :
  ((∀ (a : F.Obj),
        Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
            (Obelisk.Substrate.OperationalFusionIndex.fusionFPData F χ m hm a) =
          1) ↔
      F.IsPointed) ∧
    ((∃ (a : F.Obj),
        ∀ (t : F.Obj → ℝ) (ht : ∀ (j : F.Obj), 0 < t j),
          2 ≤
            Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
              (Obelisk.Substrate.OperationalFusionIndex.fusionInclusionData F χ m hm a t ht)) ↔
      ¬F.IsPointed)
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalFusionIndex.operational_fusion_index_levelA_dichotomy
