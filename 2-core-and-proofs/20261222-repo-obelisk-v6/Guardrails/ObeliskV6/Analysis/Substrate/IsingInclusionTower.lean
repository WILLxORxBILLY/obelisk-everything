import ObeliskV6.Analysis.Substrate.IsingInclusionTower

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.IsingInclusionTower`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.IsingInclusionTower — `ObeliskV6/Analysis/Substrate/IsingInclusionTower.lean` -/

/--
info: def Obelisk.Substrate.IsingInclusionTower.parityFunctional : (d : ℕ) →
  Obelisk.Substrate.CliffordWordAlgebra.WordSpace d →ₗ[ZMod 2] ZMod 2 :=
fun (d : ℕ) =>
  { toFun := fun (v : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) => ∑ i : Fin d, v i, map_add' := ⋯,
    map_smul' := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.IsingInclusionTower.parityFunctional

/--
info: def Obelisk.Substrate.IsingInclusionTower.evenWordSubspace : (d : ℕ) →
  Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d :=
fun (d : ℕ) => (Obelisk.Substrate.IsingInclusionTower.parityFunctional d).ker
-/
#guard_msgs in
#print Obelisk.Substrate.IsingInclusionTower.evenWordSubspace

/--
info: 'Obelisk.Substrate.IsingInclusionTower.mem_evenWordSubspace_iff' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.IsingInclusionTower.mem_evenWordSubspace_iff

/--
info: Obelisk.Substrate.IsingInclusionTower.mem_evenWordSubspace_iff {d : ℕ}
  (v : Obelisk.Substrate.CliffordWordAlgebra.WordSpace d) :
  v ∈ Obelisk.Substrate.IsingInclusionTower.evenWordSubspace d ↔ ∑ i : Fin d, v i = 0
-/
#guard_msgs in
#check Obelisk.Substrate.IsingInclusionTower.mem_evenWordSubspace_iff

/--
info: 'Obelisk.Substrate.IsingInclusionTower.parityFunctional_surjective' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.IsingInclusionTower.parityFunctional_surjective

/--
info: Obelisk.Substrate.IsingInclusionTower.parityFunctional_surjective {d : ℕ} (hd : 0 < d) :
  Function.Surjective
    (⇑(Obelisk.Substrate.IsingInclusionTower.parityFunctional d) :
      Obelisk.Substrate.CliffordWordAlgebra.WordSpace d → ZMod 2)
-/
#guard_msgs in
#check Obelisk.Substrate.IsingInclusionTower.parityFunctional_surjective

/--
info: 'Obelisk.Substrate.IsingInclusionTower.finrank_evenWordSubspace' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.IsingInclusionTower.finrank_evenWordSubspace

/--
info: Obelisk.Substrate.IsingInclusionTower.finrank_evenWordSubspace {d : ℕ} (hd : 0 < d) :
  Module.finrank (ZMod 2) ↥(Obelisk.Substrate.IsingInclusionTower.evenWordSubspace d) = d - 1
-/
#guard_msgs in
#check Obelisk.Substrate.IsingInclusionTower.finrank_evenWordSubspace

/--
info: def Obelisk.Substrate.IsingInclusionTower.prefixModes : (d : ℕ) → ℕ → Finset (Fin d) :=
fun (d k : ℕ) => {i : Fin d | (↑i : ℕ) < k}
-/
#guard_msgs in
#print Obelisk.Substrate.IsingInclusionTower.prefixModes

/--
info: 'Obelisk.Substrate.IsingInclusionTower.card_prefixModes' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.IsingInclusionTower.card_prefixModes

/--
info: Obelisk.Substrate.IsingInclusionTower.card_prefixModes {d k : ℕ} (hk : k ≤ d) :
  (Obelisk.Substrate.IsingInclusionTower.prefixModes d k).card = k
-/
#guard_msgs in
#check Obelisk.Substrate.IsingInclusionTower.card_prefixModes

/--
info: def Obelisk.Substrate.IsingInclusionTower.prefixEvenSubspace : (d : ℕ) →
  ℕ → Obelisk.Substrate.CliffordWordAlgebra.WordSubspace d :=
fun (d k : ℕ) =>
  Obelisk.Substrate.CharacterNetGluing.modeSubspace (Obelisk.Substrate.IsingInclusionTower.prefixModes d k) ⊓
    Obelisk.Substrate.IsingInclusionTower.evenWordSubspace d
-/
#guard_msgs in
#print Obelisk.Substrate.IsingInclusionTower.prefixEvenSubspace

/--
info: 'Obelisk.Substrate.IsingInclusionTower.prefixEvenSubspace_mono' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.IsingInclusionTower.prefixEvenSubspace_mono

/--
info: Obelisk.Substrate.IsingInclusionTower.prefixEvenSubspace_mono {d k₁ k₂ : ℕ} (h : k₁ ≤ k₂) :
  Obelisk.Substrate.IsingInclusionTower.prefixEvenSubspace d k₁ ≤
    Obelisk.Substrate.IsingInclusionTower.prefixEvenSubspace d k₂
-/
#guard_msgs in
#check Obelisk.Substrate.IsingInclusionTower.prefixEvenSubspace_mono

/--
info: 'Obelisk.Substrate.IsingInclusionTower.finrank_prefixEvenSubspace' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.IsingInclusionTower.finrank_prefixEvenSubspace

/--
info: Obelisk.Substrate.IsingInclusionTower.finrank_prefixEvenSubspace {d k : ℕ} (hk1 : 1 ≤ k) (hkd : k ≤ d) :
  Module.finrank (ZMod 2) ↥(Obelisk.Substrate.IsingInclusionTower.prefixEvenSubspace d k) = k - 1
-/
#guard_msgs in
#check Obelisk.Substrate.IsingInclusionTower.finrank_prefixEvenSubspace

/--
info: 'Obelisk.Substrate.IsingInclusionTower.even_in_full_completeIndex_eq_two' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.IsingInclusionTower.even_in_full_completeIndex_eq_two

/--
info: Obelisk.Substrate.IsingInclusionTower.even_in_full_completeIndex_eq_two.{u} {d : ℕ} {ι : Type u} [Fintype ι]
  [DecidableEq ι] [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (hd : 0 < d) :
  Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F ⊤)
        (Obelisk.Substrate.CliffordWordAlgebra.condExp F (Obelisk.Substrate.IsingInclusionTower.evenWordSubspace d)) =
      2 ∧
    Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F ⊤)
        (Obelisk.Substrate.CliffordWordAlgebra.condExp F (Obelisk.Substrate.IsingInclusionTower.evenWordSubspace d)) =
      (↑(ObeliskV6.Fusion.Ising.dsq ObeliskV6.Fusion.Ising.L.N) : ℝ)
-/
#guard_msgs in
#check Obelisk.Substrate.IsingInclusionTower.even_in_full_completeIndex_eq_two

/--
info: 'Obelisk.Substrate.IsingInclusionTower.ising_tower_step_completeIndex' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.IsingInclusionTower.ising_tower_step_completeIndex

/--
info: Obelisk.Substrate.IsingInclusionTower.ising_tower_step_completeIndex.{u} {d k : ℕ} {ι : Type u} [Fintype ι]
  [DecidableEq ι] [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (hk1 : 1 ≤ k) (hkd : k + 1 ≤ d) :
  Obelisk.Substrate.CliffordWordAlgebra.completeIndex
        (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F
          (Obelisk.Substrate.IsingInclusionTower.prefixEvenSubspace d (k + 1)))
        (Obelisk.Substrate.CliffordWordAlgebra.condExp F
          (Obelisk.Substrate.IsingInclusionTower.prefixEvenSubspace d k)) =
      2 ∧
    Obelisk.Substrate.CliffordWordAlgebra.completeIndex
        (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F
          (Obelisk.Substrate.IsingInclusionTower.prefixEvenSubspace d (k + 1)))
        (Obelisk.Substrate.CliffordWordAlgebra.condExp F
          (Obelisk.Substrate.IsingInclusionTower.prefixEvenSubspace d k)) =
      (↑(ObeliskV6.Fusion.Ising.dsq ObeliskV6.Fusion.Ising.L.N) : ℝ)
-/
#guard_msgs in
#check Obelisk.Substrate.IsingInclusionTower.ising_tower_step_completeIndex

/--
info: 'Obelisk.Substrate.IsingInclusionTower.ising_tower_multi_step_completeIndex' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.IsingInclusionTower.ising_tower_multi_step_completeIndex

/--
info: Obelisk.Substrate.IsingInclusionTower.ising_tower_multi_step_completeIndex.{u} {d k m : ℕ} {ι : Type u} [Fintype ι]
  [DecidableEq ι] [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (hk1 : 1 ≤ k) (hkd : k + m ≤ d) :
  Obelisk.Substrate.CliffordWordAlgebra.completeIndex
      (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F
        (Obelisk.Substrate.IsingInclusionTower.prefixEvenSubspace d (k + m)))
      (Obelisk.Substrate.CliffordWordAlgebra.condExp F (Obelisk.Substrate.IsingInclusionTower.prefixEvenSubspace d k)) =
    2 ^ m
-/
#guard_msgs in
#check Obelisk.Substrate.IsingInclusionTower.ising_tower_multi_step_completeIndex

/--
info: def Obelisk.Substrate.IsingInclusionTower.allOnes : (d : ℕ) → Obelisk.Substrate.CliffordWordAlgebra.WordSpace d :=
fun (d : ℕ) (x : Fin d) => 1
-/
#guard_msgs in
#print Obelisk.Substrate.IsingInclusionTower.allOnes

/--
info: 'Obelisk.Substrate.IsingInclusionTower.wordRadical_evenWordSubspace_of_odd' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.IsingInclusionTower.wordRadical_evenWordSubspace_of_odd

/--
info: Obelisk.Substrate.IsingInclusionTower.wordRadical_evenWordSubspace_of_odd {d : ℕ} (hodd : Odd d) :
  Obelisk.Substrate.CliffordWordAlgebra.wordRadical (Obelisk.Substrate.IsingInclusionTower.evenWordSubspace d) = ⊥ ∧
    Obelisk.Substrate.CliffordWordAlgebra.quantumDim (Obelisk.Substrate.IsingInclusionTower.evenWordSubspace d) = d - 1
-/
#guard_msgs in
#check Obelisk.Substrate.IsingInclusionTower.wordRadical_evenWordSubspace_of_odd

/--
info: 'Obelisk.Substrate.IsingInclusionTower.wordRadical_evenWordSubspace_of_even' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.IsingInclusionTower.wordRadical_evenWordSubspace_of_even

/--
info: Obelisk.Substrate.IsingInclusionTower.wordRadical_evenWordSubspace_of_even {d : ℕ} (hd : 0 < d) (heven : Even d) :
  Obelisk.Substrate.CliffordWordAlgebra.wordRadical (Obelisk.Substrate.IsingInclusionTower.evenWordSubspace d) =
      ZMod 2 ∙ Obelisk.Substrate.IsingInclusionTower.allOnes d ∧
    Module.finrank (ZMod 2)
          ↥(Obelisk.Substrate.CliffordWordAlgebra.wordRadical
              (Obelisk.Substrate.IsingInclusionTower.evenWordSubspace d)) =
        1 ∧
      Obelisk.Substrate.CliffordWordAlgebra.quantumDim (Obelisk.Substrate.IsingInclusionTower.evenWordSubspace d) =
        d - 2
-/
#guard_msgs in
#check Obelisk.Substrate.IsingInclusionTower.wordRadical_evenWordSubspace_of_even

/--
info: 'Obelisk.Substrate.IsingInclusionTower.ising_even_subalgebra_factor_iff_odd' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.IsingInclusionTower.ising_even_subalgebra_factor_iff_odd

/--
info: Obelisk.Substrate.IsingInclusionTower.ising_even_subalgebra_factor_iff_odd.{u} {d : ℕ} {ι : Type u} [Fintype ι]
  [DecidableEq ι] [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData d ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F) (hd : 0 < d) :
  (∀ A ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F (Obelisk.Substrate.IsingInclusionTower.evenWordSubspace d),
      (∀
          B ∈
            Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F
              (Obelisk.Substrate.IsingInclusionTower.evenWordSubspace d),
          A * B = B * A) →
        A ∈ Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F ⊥) ↔
    Odd d
-/
#guard_msgs in
#check Obelisk.Substrate.IsingInclusionTower.ising_even_subalgebra_factor_iff_odd

/--
info: def Obelisk.Substrate.IsingInclusionTower.isingOddToEvenData : (k : ℕ) →
  0 < k → (p : ℝ) → 0 < p → p < 1 → Obelisk.Substrate.FiniteInclusionIndex.InclusionData Unit (Fin 2) :=
fun (k : ℕ) (hk : 0 < k) (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) =>
  { m := fun (x : Unit) => k, m_pos := ⋯, a := fun (x : Unit) (x_1 : Fin 2) => 1,
    col_nonempty := Obelisk.Substrate.IsingInclusionTower.isingOddToEvenData._proof_1,
    row_nonempty := Obelisk.Substrate.IsingInclusionTower.isingOddToEvenData._proof_2,
    t := fun (j : Fin 2) => if j = 0 then p else 1 - p, t_pos := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.IsingInclusionTower.isingOddToEvenData

/--
info: def Obelisk.Substrate.IsingInclusionTower.isingEvenToOddData : (k : ℕ) →
  0 < k → Obelisk.Substrate.FiniteInclusionIndex.InclusionData (Fin 2) Unit :=
fun (k : ℕ) (hk : 0 < k) =>
  { m := fun (x : Fin 2) => k, m_pos := ⋯, a := fun (x : Fin 2) (x_1 : Unit) => 1,
    col_nonempty := Obelisk.Substrate.IsingInclusionTower.isingOddToEvenData._proof_2,
    row_nonempty := Obelisk.Substrate.IsingInclusionTower.isingOddToEvenData._proof_1, t := fun (x : Unit) => 1,
    t_pos := Obelisk.Substrate.IsingInclusionTower.isingEvenToOddData._proof_1 }
-/
#guard_msgs in
#print Obelisk.Substrate.IsingInclusionTower.isingEvenToOddData

/--
info: 'Obelisk.Substrate.IsingInclusionTower.ising_odd_to_even_bratteli_index' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.IsingInclusionTower.ising_odd_to_even_bratteli_index

/--
info: Obelisk.Substrate.IsingInclusionTower.ising_odd_to_even_bratteli_index (k : ℕ) (hk : 0 < k) (p : ℝ) (hp0 : 0 < p)
  (hp1 : p < 1) :
  Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
        (Obelisk.Substrate.IsingInclusionTower.isingOddToEvenData k hk p hp0 hp1) =
      (min p (1 - p))⁻¹ ∧
    (Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
          (Obelisk.Substrate.IsingInclusionTower.isingOddToEvenData k hk p hp0 hp1) =
        (↑(ObeliskV6.Fusion.Ising.dsq ObeliskV6.Fusion.Ising.L.N) : ℝ) ↔
      p = 1 / 2)
-/
#guard_msgs in
#check Obelisk.Substrate.IsingInclusionTower.ising_odd_to_even_bratteli_index

/--
info: 'Obelisk.Substrate.IsingInclusionTower.ising_even_to_odd_bratteli_index' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.IsingInclusionTower.ising_even_to_odd_bratteli_index

/--
info: Obelisk.Substrate.IsingInclusionTower.ising_even_to_odd_bratteli_index (k : ℕ) (hk : 0 < k) :
  Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
        (Obelisk.Substrate.IsingInclusionTower.isingEvenToOddData k hk) =
      2 ∧
    Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
          (Obelisk.Substrate.IsingInclusionTower.isingEvenToOddData k hk) =
        (↑(ObeliskV6.Fusion.Ising.dsq ObeliskV6.Fusion.Ising.L.N) : ℝ) ∧
      ObeliskV6.Fusion.Ising.sumL (ObeliskV6.Fusion.Ising.fus ObeliskV6.Fusion.Ising.L.N ObeliskV6.Fusion.Ising.L.N) = 2
-/
#guard_msgs in
#check Obelisk.Substrate.IsingInclusionTower.ising_even_to_odd_bratteli_index
