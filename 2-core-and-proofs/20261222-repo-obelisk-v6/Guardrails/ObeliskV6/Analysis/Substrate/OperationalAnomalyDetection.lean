import ObeliskV6.Analysis.Substrate.OperationalAnomalyDetection

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.OperationalAnomalyDetection`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.OperationalAnomalyDetection — `ObeliskV6/Analysis/Substrate/OperationalAnomalyDetection.lean` -/

/--
info: def Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex : {n : ℕ} →
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n →
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n → ℝ :=
fun {n : ℕ} (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
    (g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) =>
  2 ^ (n - Module.finrank (ZMod 2) ↥(ObeliskV6.Analysis.Games.MixedFluxMultiplicity.rad c g))
-/
#guard_msgs in
#print Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.finrank_rad_le' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.finrank_rad_le

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.finrank_rad_le {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  Module.finrank (ZMod 2) ↥(ObeliskV6.Analysis.Games.MixedFluxMultiplicity.rad c g) ≤ n
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.finrank_rad_le

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex_eq_clifford_completeIndex' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex_eq_clifford_completeIndex

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex_eq_clifford_completeIndex.{u} {n : ℕ} {ι : Type u}
  [Fintype ι] [DecidableEq ι] [Nonempty ι] (F : Obelisk.Substrate.CliffordCarrier.BalancedData n ι)
  (hF : Obelisk.Substrate.CliffordSign.WordTraceless F)
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  Obelisk.Substrate.CliffordWordAlgebra.completeIndex (Obelisk.Substrate.CliffordWordAlgebra.wordAlgebra F ⊤)
      (Obelisk.Substrate.CliffordWordAlgebra.condExp F (ObeliskV6.Analysis.Games.MixedFluxMultiplicity.rad c g)) =
    Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex c g
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex_eq_clifford_completeIndex

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.rad_gauge_invariant' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.rad_gauge_invariant

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.rad_gauge_invariant {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (b : ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2 n)
  (g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.rad
      (ObeliskV6.Analysis.Games.OperationalTransgression.mulCoboundary c b) g =
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.rad c g
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.rad_gauge_invariant

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex_gauge_invariant' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex_gauge_invariant

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex_gauge_invariant {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (b : ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2 n)
  (g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex
      (ObeliskV6.Analysis.Games.OperationalTransgression.mulCoboundary c b) g =
    Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex c g
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex_gauge_invariant

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.irred_carrier_index_eq_fluxCompleteIndex' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.irred_carrier_index_eq_fluxCompleteIndex

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.irred_carrier_index_eq_fluxCompleteIndex {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  {g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n} {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (ρ : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ProjRep c g ι)
  (hIrr : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.IsIrreducible c ρ) :
  Fintype.card ι ^ 2 = 2 ^ (n - Module.finrank (ZMod 2) ↥(ObeliskV6.Analysis.Games.MixedFluxMultiplicity.rad c g)) ∧
    (↑(Fintype.card ι) : ℝ) ^ 2 = Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex c g ∧
      Obelisk.Substrate.FiniteInclusionIndex.finiteCompleteIndex
          (Obelisk.Substrate.FiniteInclusionIndex.singleMatrixData (Fintype.card ι) ⋯) =
        Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex c g
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.irred_carrier_index_eq_fluxCompleteIndex

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.B_eq_one_or_neg_one_of_cocycle' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.B_eq_one_or_neg_one_of_cocycle

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.B_eq_one_or_neg_one_of_cocycle {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y = 1 ∨
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y = -1
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.B_eq_one_or_neg_one_of_cocycle

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex_eq_one_iff' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex_eq_one_iff

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex_eq_one_iff {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex c g = 1 ↔
    ∀ (x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n),
      ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y = 1
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex_eq_one_iff

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.anomalous_pair_anticommute' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.anomalous_pair_anticommute

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.anomalous_pair_anticommute {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  {g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n} {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (ρ : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ProjRep c g ι)
  {x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n}
  (hB : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y = -1) : ρ.U x * ρ.U y + ρ.U y * ρ.U x = 0
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.anomalous_pair_anticommute

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.anomalous_flux_threshold_ge_four' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.anomalous_flux_threshold_ge_four

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.anomalous_flux_threshold_ge_four {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  (∃ (x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) (y :
      ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n),
      ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y = -1) ↔
    4 ≤ Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex c g
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.anomalous_flux_threshold_ge_four

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.real_anomalous_pair_systemO_normal_form' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.real_anomalous_pair_systemO_normal_form

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.real_anomalous_pair_systemO_normal_form.{u_1} {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n)
  (hB : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y = -1) {ι : Type u_1} [Fintype ι] [DecidableEq ι]
  [Nonempty ι] (Ux Uy : Matrix ι ι ℝ) (hUxsym : Ux.transpose = Ux) (hUysym : Uy.transpose = Uy) (hUx : Ux * Ux = 1)
  (hUy : Uy * Uy = 1)
  (hcomm : Ux * Uy = (if ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y = -1 then -1 else 1) • (Uy * Ux)) :
  Even (Fintype.card ι) ∧
    ∃ (m : ℕ) (_ : 0 < m),
      Fintype.card ι = 2 * m ∧
        ∃ (Q : Matrix ι (Fin 2 × Fin m) ℝ),
          Q.transpose * Q = 1 ∧
            Q * Q.transpose = 1 ∧
              Q.transpose * Ux * Q = ObeliskV6.Analysis.Information.SystemOMultiplicity.blockZ m ∧
                Q.transpose * Uy * Q = ObeliskV6.Analysis.Information.SystemOMultiplicity.blockX m
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.real_anomalous_pair_systemO_normal_form

/--
info: def Obelisk.Substrate.OperationalAnomalyDetection.trivialCocycle3 : (n : ℕ) →
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n :=
fun (n : ℕ) =>
  { ω := fun (x x_1 x_2 : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) => 1, unit_mod := ⋯, cocycle := ⋯,
    norm_left := ⋯, norm_mid := ⋯, norm_right := ⋯ }
-/
#guard_msgs in
#print Obelisk.Substrate.OperationalAnomalyDetection.trivialCocycle3

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.trivialCocycle3_fluxCompleteIndex_eq_one' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.trivialCocycle3_fluxCompleteIndex_eq_one

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.trivialCocycle3_fluxCompleteIndex_eq_one (n : ℕ)
  (g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex
      (Obelisk.Substrate.OperationalAnomalyDetection.trivialCocycle3 n) g =
    1
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.trivialCocycle3_fluxCompleteIndex_eq_one

/--
info: def Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign : ZMod 2 → ℂ :=
fun (t : ZMod 2) => if t = 1 then -1 else 1
-/
#guard_msgs in
#print Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_zero' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_zero

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_zero :
  Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign 0 = 1
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_zero

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_one' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_one

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_one :
  Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign 1 = -1
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_one

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_add' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_add

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_add (s t : ZMod 2) :
  Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign (s + t) =
    Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign s *
      Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign t
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_add

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_inv' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_inv

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_inv (t : ZMod 2) :
  (Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign t)⁻¹ =
    Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign t
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_inv

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_unit' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_unit

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_unit (t : ZMod 2) :
  Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign t *
      star (Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign t) =
    1
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign_unit

/--
info: def Obelisk.Substrate.OperationalAnomalyDetection.typeIIIPhase : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2
    3 →
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 3 →
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 3 → ZMod 2 :=
fun (a b d : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 3) => a 0 * b 1 * d 2
-/
#guard_msgs in
#print Obelisk.Substrate.OperationalAnomalyDetection.typeIIIPhase

/--
info: def Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3 : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3
  3 :=
{
  ω := fun (a b d : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 3) =>
    Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign
      (Obelisk.Substrate.OperationalAnomalyDetection.typeIIIPhase a b d),
  unit_mod := Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3._proof_1,
  cocycle := Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3._proof_2,
  norm_left := Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3._proof_3,
  norm_mid := Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3._proof_4,
  norm_right := Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3._proof_5 }
-/
#guard_msgs in
#print Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3_B_eq' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3_B_eq

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3_B_eq
  (g x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 3) :
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3 g x y =
    Obelisk.Substrate.OperationalAnomalyDetection.zmod2Sign
      (g 0 * (x 1 * y 2 + y 1 * x 2) + g 1 * (x 0 * y 2 + y 0 * x 2) + g 2 * (x 0 * y 1 + y 0 * x 1))
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3_B_eq

/--
info: 'Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3_anomalous_flux_index_eq_four' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3_anomalous_flux_index_eq_four

/--
info: Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3_anomalous_flux_index_eq_four :
  have e₀ := Pi.single 0 1;
  have e₁ := Pi.single 1 1;
  have e₂ := Pi.single 2 1;
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3 e₀ e₁
        e₂ =
      -1 ∧
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.rad Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3
          e₀ =
        ZMod 2 ∙ e₀ ∧
      Module.finrank (ZMod 2)
            ↥(ObeliskV6.Analysis.Games.MixedFluxMultiplicity.rad
                Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3 e₀) =
          1 ∧
        Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex
              Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3 e₀ =
            4 ∧
          Obelisk.Substrate.OperationalAnomalyDetection.fluxCompleteIndex
              (Obelisk.Substrate.OperationalAnomalyDetection.trivialCocycle3 3) e₀ =
            1
-/
#guard_msgs in
#check Obelisk.Substrate.OperationalAnomalyDetection.typeIIICocycle3_anomalous_flux_index_eq_four
