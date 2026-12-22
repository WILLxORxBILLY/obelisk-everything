import ObeliskV6.Analysis.Information.SystemONormalForm

/-! # Guard entries for `ObeliskV6.Analysis.Information.SystemONormalForm`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Information.SystemONormalForm — `ObeliskV6/Analysis/Information/SystemONormalForm.lean` -/

/--
info: 'ObeliskV6.Analysis.Information.SystemONormalForm.systemO_sector_compression_iff_anticomm_kappa' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SystemONormalForm.systemO_sector_compression_iff_anticomm_kappa

/--
info: ObeliskV6.Analysis.Information.SystemONormalForm.systemO_sector_compression_iff_anticomm_kappa.{u_1} {ι : Type u_1}
  [Fintype ι] [DecidableEq ι] (U V : Matrix ι ι ℝ) (hU : U * U = 1) (κ : ℝ) :
  have Pp := (1 / 2) • (1 + U);
  have Pm := (1 / 2) • (1 - U);
  Pp * V * Pp = κ • Pp ∧ Pm * V * Pm = -κ • Pm ↔ U * V + V * U = (2 * κ) • 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SystemONormalForm.systemO_sector_compression_iff_anticomm_kappa

/--
info: 'ObeliskV6.Analysis.Information.SystemONormalForm.systemO_O2_prob_iff_anticomm_kappa' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SystemONormalForm.systemO_O2_prob_iff_anticomm_kappa

/--
info: ObeliskV6.Analysis.Information.SystemONormalForm.systemO_O2_prob_iff_anticomm_kappa.{u_1} {ι : Type u_1} [Fintype ι]
  [DecidableEq ι] (U V : Matrix ι ι ℝ) (hUsym : U.transpose = U) (hVsym : V.transpose = V) (hU : U * U = 1) (κ : ℝ) :
  have Pp := (1 / 2) • (1 + U);
  have Pm := (1 / 2) • (1 - U);
  have Qp := (1 / 2) • (1 + V);
  ((∀ (x : ι → ℝ), Pp.mulVec x = x → x ⬝ᵥ Qp.mulVec x = (1 + κ) / 2 * x ⬝ᵥ x) ∧
      ∀ (y : ι → ℝ), Pm.mulVec y = y → y ⬝ᵥ (1 - Qp).mulVec y = (1 + κ) / 2 * y ⬝ᵥ y) ↔
    U * V + V * U = (2 * κ) • 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SystemONormalForm.systemO_O2_prob_iff_anticomm_kappa

/--
info: 'ObeliskV6.Analysis.Information.SystemONormalForm.systemO_orthogonal_normal_form' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SystemONormalForm.systemO_orthogonal_normal_form

/--
info: ObeliskV6.Analysis.Information.SystemONormalForm.systemO_orthogonal_normal_form.{u_1} {ι : Type u_1} [Fintype ι]
  [DecidableEq ι] (U V : Matrix ι ι ℝ) (hUsym : U.transpose = U) (hVsym : V.transpose = V) (hU : U * U = 1)
  (hV : V * V = 1) (hanti : U * V + V * U = 0) :
  ∃ (m : ℕ) (Q : Matrix ι (Fin 2 × Fin m) ℝ),
    Fintype.card ι = 2 * m ∧
      Q.transpose * Q = 1 ∧
        Q * Q.transpose = 1 ∧
          Q.transpose * U * Q = ObeliskV6.Analysis.Information.SystemOMultiplicity.blockZ m ∧
            Q.transpose * V * Q = ObeliskV6.Analysis.Information.SystemOMultiplicity.blockX m
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SystemONormalForm.systemO_orthogonal_normal_form

/--
info: 'ObeliskV6.Analysis.Information.SystemONormalForm.systemO_even_card' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SystemONormalForm.systemO_even_card

/--
info: ObeliskV6.Analysis.Information.SystemONormalForm.systemO_even_card.{u_1} {ι : Type u_1} [Fintype ι] [DecidableEq ι]
  (U V : Matrix ι ι ℝ) (hUsym : U.transpose = U) (hVsym : V.transpose = V) (hU : U * U = 1) (hV : V * V = 1)
  (hanti : U * V + V * U = 0) : Even (Fintype.card ι)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SystemONormalForm.systemO_even_card

/--
info: 'ObeliskV6.Analysis.Information.SystemONormalForm.block_pauli_commutant_iff' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SystemONormalForm.block_pauli_commutant_iff

/--
info: ObeliskV6.Analysis.Information.SystemONormalForm.block_pauli_commutant_iff {m : ℕ}
  (M : Matrix (Fin 2 × Fin m) (Fin 2 × Fin m) ℝ) :
  M * ObeliskV6.Analysis.Information.SystemOMultiplicity.blockZ m =
        ObeliskV6.Analysis.Information.SystemOMultiplicity.blockZ m * M ∧
      M * ObeliskV6.Analysis.Information.SystemOMultiplicity.blockX m =
        ObeliskV6.Analysis.Information.SystemOMultiplicity.blockX m * M ↔
    ∃ (D : Matrix (Fin m) (Fin m) ℝ), M = ObeliskV6.Analysis.Information.SystemOMultiplicity.multOp D
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SystemONormalForm.block_pauli_commutant_iff

/--
info: 'ObeliskV6.Analysis.Information.SystemONormalForm.systemO_commutant_iff' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SystemONormalForm.systemO_commutant_iff

/--
info: ObeliskV6.Analysis.Information.SystemONormalForm.systemO_commutant_iff.{u_1} {ι : Type u_1} [Fintype ι] [DecidableEq ι]
  {m : ℕ} {U V : Matrix ι ι ℝ} {Q : Matrix ι (Fin 2 × Fin m) ℝ} (hQTQ : Q.transpose * Q = 1)
  (hQQT : Q * Q.transpose = 1) (hQU : Q.transpose * U * Q = ObeliskV6.Analysis.Information.SystemOMultiplicity.blockZ m)
  (hQV : Q.transpose * V * Q = ObeliskV6.Analysis.Information.SystemOMultiplicity.blockX m) (M : Matrix ι ι ℝ) :
  M * U = U * M ∧ M * V = V * M ↔
    ∃ (D : Matrix (Fin m) (Fin m) ℝ), M = Q * ObeliskV6.Analysis.Information.SystemOMultiplicity.multOp D * Q.transpose
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SystemONormalForm.systemO_commutant_iff

/--
info: def ObeliskV6.Analysis.Information.SystemONormalForm.vnEntropyC.{u_1} : {κ : Type u_1} →
  [Fintype κ] → [DecidableEq κ] → {H : Matrix κ κ ℂ} → H.IsHermitian → ℝ :=
fun {κ : Type u_1} [Fintype κ] [DecidableEq κ] {H : Matrix κ κ ℂ} (hH : H.IsHermitian) =>
  ∑ k : κ, ObeliskV6.Analysis.Information.VonNeumannOneBit.eta (hH.eigenvalues k)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SystemONormalForm.vnEntropyC

/--
info: 'ObeliskV6.Analysis.Information.SystemONormalForm.vnEntropyC_eq_neg_log_of_scaled_idem' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SystemONormalForm.vnEntropyC_eq_neg_log_of_scaled_idem

/--
info: ObeliskV6.Analysis.Information.SystemONormalForm.vnEntropyC_eq_neg_log_of_scaled_idem.{u_1} {κ : Type u_1} [Fintype κ]
  [DecidableEq κ] {H : Matrix κ κ ℂ} (hH : H.IsHermitian) {c : ℝ} (_hc : 0 < c) (htr : H.trace.re = 1)
  (hsq : H * H = (↑c : ℂ) • H) : ObeliskV6.Analysis.Information.SystemONormalForm.vnEntropyC hH = -Real.log c
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SystemONormalForm.vnEntropyC_eq_neg_log_of_scaled_idem

/--
info: 'ObeliskV6.Analysis.Information.SystemONormalForm.signedStabiliser_sign_sq_eq_one' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SystemONormalForm.signedStabiliser_sign_sq_eq_one

/--
info: ObeliskV6.Analysis.Information.SystemONormalForm.signedStabiliser_sign_sq_eq_one {n : ℕ}
  {L : Submodule (ZMod 2) (ObeliskV6.Analysis.Information.AreaLawN.V n)}
  (S : ObeliskV6.Analysis.Information.PauliAreaLawN.SignedStabiliser n L) (x : ↥L) : S.sign x = 1 ∨ S.sign x = -1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SystemONormalForm.signedStabiliser_sign_sq_eq_one

/--
info: 'ObeliskV6.Analysis.Information.SystemONormalForm.reduced_stabiliser_isHermitian' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SystemONormalForm.reduced_stabiliser_isHermitian

/--
info: ObeliskV6.Analysis.Information.SystemONormalForm.reduced_stabiliser_isHermitian {n : ℕ}
  {L : Submodule (ZMod 2) (ObeliskV6.Analysis.Information.AreaLawN.V n)} [Fintype ↥L]
  (S : ObeliskV6.Analysis.Information.PauliAreaLawN.SignedStabiliser n L) (A : Finset (Fin n))
  [Fintype ↥(ObeliskV6.Analysis.Information.PauliAreaLawN.subGroupOn L A)] :
  ((ObeliskV6.Analysis.Information.PauliAreaLawN.partialTrace n A :
        Matrix (Fin n → Bool) (Fin n → Bool) ℂ → Matrix (↥A → Bool) (↥A → Bool) ℂ)
      (ObeliskV6.Analysis.Information.StabiliserReduction.proj S.rep)).IsHermitian
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SystemONormalForm.reduced_stabiliser_isHermitian

/--
info: 'ObeliskV6.Analysis.Information.SystemONormalForm.pauliAreaLaw_vonNeumann_entropy_eq' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SystemONormalForm.pauliAreaLaw_vonNeumann_entropy_eq

/--
info: ObeliskV6.Analysis.Information.SystemONormalForm.pauliAreaLaw_vonNeumann_entropy_eq (n : ℕ)
  (L : Submodule (ZMod 2) (ObeliskV6.Analysis.Information.AreaLawN.V n)) [Fintype ↥L]
  (hiso :
    ∀ v ∈ L,
      ∀ w ∈ L,
        ((ObeliskV6.Analysis.Information.AreaLawN.omega n :
                  ObeliskV6.Analysis.Information.AreaLawN.V n →
                    ObeliskV6.Analysis.Information.AreaLawN.V n →ₗ[ZMod 2] ZMod 2)
                v :
              ObeliskV6.Analysis.Information.AreaLawN.V n → ZMod 2)
            w =
          0)
  (hdim : Module.finrank (ZMod 2) ↥L = n) (S : ObeliskV6.Analysis.Information.PauliAreaLawN.SignedStabiliser n L)
  (A : Finset (Fin n)) [Fintype ↥(ObeliskV6.Analysis.Information.PauliAreaLawN.subGroupOn L A)]
  [Fintype ↥(ObeliskV6.Analysis.Information.PauliAreaLawN.subGroupOn L Aᶜ)] :
  have hH := ⋯;
  have hHc := ⋯;
  ObeliskV6.Analysis.Information.SystemONormalForm.vnEntropyC hH =
      ((↑A.card : ℝ) - (↑(Module.finrank (ZMod 2) ↥(L ⊓ ObeliskV6.Analysis.Information.AreaLawN.U n A)) : ℝ)) *
        Real.log 2 ∧
    ObeliskV6.Analysis.Information.SystemONormalForm.vnEntropyC hH =
      ObeliskV6.Analysis.Information.SystemONormalForm.vnEntropyC hHc
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SystemONormalForm.pauliAreaLaw_vonNeumann_entropy_eq
