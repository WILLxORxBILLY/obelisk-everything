import ObeliskV6.Analysis.Information.NonSolvableHolonomyCut

/-! # Guard entries for `ObeliskV6.Analysis.Information.NonSolvableHolonomyCut`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Information.NonSolvableHolonomyCut — `ObeliskV6/Analysis/Information/NonSolvableHolonomyCut.lean` -/

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.delta2At : {d : ℕ} →
  ((Fin d → ZMod 2) → ZMod 2) → (Fin d → ZMod 2) → (Fin d → ZMod 2) → (Fin d → ZMod 2) → ZMod 2 :=
fun {d : ℕ} (F : (Fin d → ZMod 2) → ZMod 2) (x0 u v : Fin d → ZMod 2) => F (x0 + u + v) + F (x0 + u) + F (x0 + v) + F x0
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.delta2At

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.delta2At_zero' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.delta2At_zero

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.delta2At_zero {d : ℕ} (F : (Fin d → ZMod 2) → ZMod 2)
  (u v : Fin d → ZMod 2) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.delta2At F 0 u v =
    ObeliskV6.Analysis.Information.CommutatorHolonomyCut.delta2 F u v
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.delta2At_zero

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.delta2At_eq_zero_of_isAffineOn' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.delta2At_eq_zero_of_isAffineOn

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.delta2At_eq_zero_of_isAffineOn {d : ℕ}
  {W : Submodule (ZMod 2) (Fin d → ZMod 2)} {x0 : Fin d → ZMod 2} {F : (Fin d → ZMod 2) → ZMod 2}
  (hAff : ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn W x0 F) {u v : Fin d → ZMod 2} (hu : u ∈ W)
  (hv : v ∈ W) : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.delta2At F x0 u v = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.delta2At_eq_zero_of_isAffineOn

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.shifted_affine_finrank_le' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.shifted_affine_finrank_le

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.shifted_affine_finrank_le {r : ℕ}
  {F : (Fin (2 * r) → ZMod 2) → ZMod 2}
  (hOmega :
    ∀ (x0 u v : Fin (2 * r) → ZMod 2),
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.delta2At F x0 u v =
        ((ObeliskV6.Analysis.Information.AreaLawN.omega r :
                ObeliskV6.Analysis.Information.AreaLawN.V r →
                  ObeliskV6.Analysis.Information.AreaLawN.V r →ₗ[ZMod 2] ZMod 2)
              ((ObeliskV6.Analysis.Information.CommutatorHolonomyCut.equivV r :
                  (Fin (2 * r) → ZMod 2) → ObeliskV6.Analysis.Information.AreaLawN.V r)
                u) :
            ObeliskV6.Analysis.Information.AreaLawN.V r → ZMod 2)
          ((ObeliskV6.Analysis.Information.CommutatorHolonomyCut.equivV r :
              (Fin (2 * r) → ZMod 2) → ObeliskV6.Analysis.Information.AreaLawN.V r)
            v))
  (x0 : Fin (2 * r) → ZMod 2) (W : Submodule (ZMod 2) (Fin (2 * r) → ZMod 2))
  (hAff : ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn W x0 F) : Module.finrank (ZMod 2) ↥W ≤ r
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.shifted_affine_finrank_le

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.affineCoset : {d : ℕ} →
  (Fin d → ZMod 2) → Submodule (ZMod 2) (Fin d → ZMod 2) → Finset (Fin d → ZMod 2) :=
fun {d : ℕ} (x0 : Fin d → ZMod 2) (W : Submodule (ZMod 2) (Fin d → ZMod 2)) =>
  Finset.image (fun (w : ↥W) => x0 + (↑w : Fin d → ZMod 2)) Finset.univ
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.affineCoset

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.mem_affineCoset_iff' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.mem_affineCoset_iff

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.mem_affineCoset_iff {d : ℕ} (x0 : Fin d → ZMod 2)
  (W : Submodule (ZMod 2) (Fin d → ZMod 2)) (z : Fin d → ZMod 2) :
  z ∈ ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.affineCoset x0 W ↔ ∃ u ∈ W, x0 + u = z
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.mem_affineCoset_iff

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.affineCoset_card_eq' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.affineCoset_card_eq

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.affineCoset_card_eq {d : ℕ} (x0 : Fin d → ZMod 2)
  (W : Submodule (ZMod 2) (Fin d → ZMod 2)) :
  (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.affineCoset x0 W).card = 2 ^ Module.finrank (ZMod 2) ↥W
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.affineCoset_card_eq

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.shifted_affine_coset_card_le' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.shifted_affine_coset_card_le

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.shifted_affine_coset_card_le {r : ℕ}
  {F : (Fin (2 * r) → ZMod 2) → ZMod 2}
  (hOmega :
    ∀ (x0 u v : Fin (2 * r) → ZMod 2),
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.delta2At F x0 u v =
        ((ObeliskV6.Analysis.Information.AreaLawN.omega r :
                ObeliskV6.Analysis.Information.AreaLawN.V r →
                  ObeliskV6.Analysis.Information.AreaLawN.V r →ₗ[ZMod 2] ZMod 2)
              ((ObeliskV6.Analysis.Information.CommutatorHolonomyCut.equivV r :
                  (Fin (2 * r) → ZMod 2) → ObeliskV6.Analysis.Information.AreaLawN.V r)
                u) :
            ObeliskV6.Analysis.Information.AreaLawN.V r → ZMod 2)
          ((ObeliskV6.Analysis.Information.CommutatorHolonomyCut.equivV r :
              (Fin (2 * r) → ZMod 2) → ObeliskV6.Analysis.Information.AreaLawN.V r)
            v))
  (x0 : Fin (2 * r) → ZMod 2) (W : Submodule (ZMod 2) (Fin (2 * r) → ZMod 2))
  (hAff : ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn W x0 F) :
  (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.affineCoset x0 W).card ≤ 2 ^ r
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.shifted_affine_coset_card_le

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.affine_coset_cover_card_ge' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.affine_coset_cover_card_ge

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.affine_coset_cover_card_ge {r M : ℕ}
  {F : (Fin (2 * r) → ZMod 2) → ZMod 2}
  (hOmega :
    ∀ (x0 u v : Fin (2 * r) → ZMod 2),
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.delta2At F x0 u v =
        ((ObeliskV6.Analysis.Information.AreaLawN.omega r :
                ObeliskV6.Analysis.Information.AreaLawN.V r →
                  ObeliskV6.Analysis.Information.AreaLawN.V r →ₗ[ZMod 2] ZMod 2)
              ((ObeliskV6.Analysis.Information.CommutatorHolonomyCut.equivV r :
                  (Fin (2 * r) → ZMod 2) → ObeliskV6.Analysis.Information.AreaLawN.V r)
                u) :
            ObeliskV6.Analysis.Information.AreaLawN.V r → ZMod 2)
          ((ObeliskV6.Analysis.Information.CommutatorHolonomyCut.equivV r :
              (Fin (2 * r) → ZMod 2) → ObeliskV6.Analysis.Information.AreaLawN.V r)
            v))
  (x0s : Fin M → Fin (2 * r) → ZMod 2) (Ws : Fin M → Submodule (ZMod 2) (Fin (2 * r) → ZMod 2))
  (hAff : ∀ (m : Fin M), ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn (Ws m) (x0s m) F)
  (hCover :
    ∀ (z : Fin (2 * r) → ZMod 2),
      ∃ (m : Fin M), z ∈ ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.affineCoset (x0s m) (Ws m)) :
  2 ^ r ≤ M
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.affine_coset_cover_card_ge

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8PrefixProg : (L t : ℕ) →
  (ht : t ≤ L) →
    { R : (M : ℕ) × ObeliskV6.Analysis.Information.SignCircuitCut.Prog (3 * L) M × Fin M × Fin M × Fin M //
      R.snd.1.changeCount = 2 * t ∧
        ∀ (x : Fin (3 * L) → Bool),
          have p :=
            ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8WordProd t fun (i : Fin t) =>
              ObeliskV6.Analysis.Information.CommutatorHolonomyCut.wiresToQ8Word L x ⟨(↑i : ℕ), ⋯⟩;
          ObeliskV6.Analysis.Information.SignCircuitCut.evalProg R.snd.1 x R.snd.2.1 =
              ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8SignBit p ∧
            ObeliskV6.Analysis.Information.SignCircuitCut.evalProg R.snd.1 x R.snd.2.2.1 =
                (ObeliskV6.Bridges.BoundaryCharacters.ab (ObeliskV6.Bridges.QuaternionFourClass.ι p)).2.1 ∧
              ObeliskV6.Analysis.Information.SignCircuitCut.evalProg R.snd.1 x R.snd.2.2.2 =
                (ObeliskV6.Bridges.BoundaryCharacters.ab (ObeliskV6.Bridges.QuaternionFourClass.ι p)).1 } :=
fun (L x : ℕ) (x_1 : x ≤ L) =>
  Nat.brecOn (motive := fun (x : ℕ) =>
    (x_2 : x ≤ L) →
      { R : (M : ℕ) × ObeliskV6.Analysis.Information.SignCircuitCut.Prog (3 * L) M × Fin M × Fin M × Fin M //
        R.snd.1.changeCount = 2 * x ∧
          ∀ (x_3 : Fin (3 * L) → Bool),
            let p :=
              ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8WordProd x fun (i : Fin x) =>
                ObeliskV6.Analysis.Information.CommutatorHolonomyCut.wiresToQ8Word L x_3 ⟨(↑i : ℕ), ⋯⟩;
            ObeliskV6.Analysis.Information.SignCircuitCut.evalProg R.snd.1 x_3 R.snd.2.1 =
                ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8SignBit p ∧
              ObeliskV6.Analysis.Information.SignCircuitCut.evalProg R.snd.1 x_3 R.snd.2.2.1 =
                  (ObeliskV6.Bridges.BoundaryCharacters.ab (ObeliskV6.Bridges.QuaternionFourClass.ι p)).2.1 ∧
                ObeliskV6.Analysis.Information.SignCircuitCut.evalProg R.snd.1 x_3 R.snd.2.2.2 =
                  (ObeliskV6.Bridges.BoundaryCharacters.ab (ObeliskV6.Bridges.QuaternionFourClass.ι p)).1 })
    x (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8PrefixProg._f L) x_1
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8PrefixProg

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordSignDecider : (L : ℕ) →
  ObeliskV6.Analysis.Information.SignCircuitCut.Decider (3 * L) :=
fun (L : ℕ) =>
  match ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8PrefixProg L L ⋯ with
  | ⟨⟨M, (P, wS, fst, snd)⟩, ⋯⟩ => { totalWires := M, prog := P, out := Sum.inr wS }
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordSignDecider

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordSignDecider_eval' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordSignDecider_eval

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordSignDecider_eval (L : ℕ) :
  (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordSignDecider L).changeCount = 2 * L ∧
    ∀ (x : Fin (3 * L) → Bool),
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordSignDecider L).eval x =
        ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8WordSign L x
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordSignDecider_eval

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.closedFourLoopMap : (K : ℕ) →
  (Fin (2 * (3 * K)) → ZMod 2) → Fin (3 * (4 * K)) → Bool :=
fun (K : ℕ) (z : Fin (2 * (3 * K)) → ZMod 2) (idx : Fin (3 * (4 * K))) =>
  let base := 6 * ((↑idx : ℕ) / 12);
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.closedLoopBlock✝
    (ObeliskV6.Analysis.Information.SignCircuitCut.z2b (z ⟨base + 0, ⋯⟩))
    (ObeliskV6.Analysis.Information.SignCircuitCut.z2b (z ⟨base + 1, ⋯⟩))
    (ObeliskV6.Analysis.Information.SignCircuitCut.z2b (z ⟨base + 2, ⋯⟩))
    (ObeliskV6.Analysis.Information.SignCircuitCut.z2b (z ⟨base + 3, ⋯⟩))
    (ObeliskV6.Analysis.Information.SignCircuitCut.z2b (z ⟨base + 4, ⋯⟩))
    (ObeliskV6.Analysis.Information.SignCircuitCut.z2b (z ⟨base + 5, ⋯⟩)) ⟨(↑idx : ℕ) % 12, ⋯⟩
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.closedFourLoopMap

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8ClosedFourLoop_exp_cover_vs_linear_dag' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8ClosedFourLoop_exp_cover_vs_linear_dag

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8ClosedFourLoop_exp_cover_vs_linear_dag (K M : ℕ)
  (x0s : Fin M → Fin (2 * (3 * K)) → ZMod 2) (Ws : Fin M → Submodule (ZMod 2) (Fin (2 * (3 * K)) → ZMod 2))
  (hAff :
    ∀ (m : Fin M),
      ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn (Ws m) (x0s m) fun (z : Fin (2 * (3 * K)) → ZMod 2) =>
        ObeliskV6.Analysis.Information.SignCircuitCut.b2z
          (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8WordSign (4 * K)
            (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.closedFourLoopMap K z)))
  (hCover :
    ∀ (z : Fin (2 * (3 * K)) → ZMod 2),
      ∃ (m : Fin M), z ∈ ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.affineCoset (x0s m) (Ws m)) :
  2 ^ (3 * K) ≤ M ∧
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordSignDecider (4 * K)).changeCount = 8 * K ∧
      ∀ (x : Fin (3 * (4 * K)) → Bool),
        (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordSignDecider (4 * K)).eval x =
          ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8WordSign (4 * K) x
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8ClosedFourLoop_exp_cover_vs_linear_dag

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalSeamCut : {nL ML w nR : ℕ} →
  ObeliskV6.Analysis.Information.SignCircuitCut.Prog nL ML →
    (Fin w → Fin ML) →
      ObeliskV6.Analysis.Information.SignCircuitCut.Decider (w + nR) → (Fin nL → Bool) → (Fin nR → Bool) → Bool :=
fun {nL ML w nR : ℕ} (PL : ObeliskV6.Analysis.Information.SignCircuitCut.Prog nL ML) (cutWires : Fin w → Fin ML)
    (DR : ObeliskV6.Analysis.Information.SignCircuitCut.Decider (w + nR)) (xL : Fin nL → Bool) (xR : Fin nR → Bool) =>
  have wL := ObeliskV6.Analysis.Information.SignCircuitCut.evalProg PL xL;
  DR.eval fun (j : Fin (w + nR)) => if h : (↑j : ℕ) < w then wL (cutWires ⟨(↑j : ℕ), h⟩) else xR ⟨(↑j : ℕ) - w, ⋯⟩
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalSeamCut

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.seam_cut_wires_ge' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.seam_cut_wires_ge

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.seam_cut_wires_ge {nL ML w nR r : ℕ}
  (PL : ObeliskV6.Analysis.Information.SignCircuitCut.Prog nL ML) (cutWires : Fin w → Fin ML)
  (DR : ObeliskV6.Analysis.Information.SignCircuitCut.Decider (w + nR)) (ψL : (Fin r → Bool) → Fin nL → Bool)
  (ψR : (Fin r → Bool) → Fin nR → Bool)
  (hPair :
    ∀ (u v : Fin r → Bool),
      ObeliskV6.Analysis.Information.SignCircuitCut.b2z
          (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalSeamCut PL cutWires DR (ψL u) (ψR v)) =
        ∑ i : Fin r,
          ObeliskV6.Analysis.Information.SignCircuitCut.b2z (u i) *
            ObeliskV6.Analysis.Information.SignCircuitCut.b2z (v i)) :
  r ≤ w
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.seam_cut_wires_ge

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE : (d : ℕ) →
  ℕ → ((Fin d → ZMod 2) → ZMod 2) → Prop :=
fun (d k : ℕ) (f : (Fin d → ZMod 2) → ZMod 2) =>
  ∃ (coeff : Finset (Fin d) → ZMod 2),
    (∀ (S : Finset (Fin d)), k < S.card → coeff S = 0) ∧
      ∀ (z : Fin d → ZMod 2), f z = ∑ S : Finset (Fin d), coeff S * ∏ i ∈ S, z i
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_const' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_const

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_const (d k : ℕ) (c : ZMod 2) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE d k fun (x : Fin d → ZMod 2) => c
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_const

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_var' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_var

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_var {d k : ℕ} (hk : 1 ≤ k) (i : Fin d) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE d k fun (z : Fin d → ZMod 2) => z i
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_var

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_mono' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_mono

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_mono {d k1 k2 : ℕ} (hle : k1 ≤ k2)
  {f : (Fin d → ZMod 2) → ZMod 2} (hf : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE d k1 f) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE d k2 f
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_mono

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_add' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_add

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_add {d k : ℕ} {f g : (Fin d → ZMod 2) → ZMod 2}
  (hf : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE d k f)
  (hg : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE d k g) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE d k fun (z : Fin d → ZMod 2) => f z + g z
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_add

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_mul' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_mul

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_mul {d k1 k2 : ℕ} {f g : (Fin d → ZMod 2) → ZMod 2}
  (hf : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE d k1 f)
  (hg : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE d k2 g) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE d (k1 + k2) fun (z : Fin d → ZMod 2) => f z * g z
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.spanDegLE_mul

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.sum_cube_eq_zero_of_spanDegLE_lt' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.sum_cube_eq_zero_of_spanDegLE_lt

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.sum_cube_eq_zero_of_spanDegLE_lt {d k : ℕ} (hlt : k < d)
  {f : (Fin d → ZMod 2) → ZMod 2} (hf : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE d k f) :
  ∑ z : Fin d → ZMod 2, f z = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.sum_cube_eq_zero_of_spanDegLE_lt

/--
info: @[reducible] def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg.{u_1} : ℕ → Type u_1 → Type u_1 :=
fun (n : ℕ) (G : Type u_1) => List (Option (Fin n) × G × G)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalWordStep.{u_1} : {n : ℕ} →
  {G : Type u_1} → Option (Fin n) × G × G → (Fin n → Bool) → G :=
fun {n : ℕ} {G : Type u_1} (s : Option (Fin n) × G × G) (x : Fin n → Bool) =>
  match s.1 with
  | none => s.2.1
  | some i => if x i = true then s.2.2 else s.2.1
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalWordStep

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalGroupWordProg.{u_1} : {n : ℕ} →
  {G : Type u_1} →
    G → (G → G → G) → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n G → (Fin n → Bool) → G :=
fun {n : ℕ} {G : Type u_1} (e : G) (mulG : G → G → G)
    (x : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n G) (x_1 : Fin n → Bool) =>
  List.brecOn (motive := fun (x : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n G) =>
    (Fin n → Bool) → G) x (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalGroupWordProg._f e mulG) x_1
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalGroupWordProg

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_deg_bounds' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_deg_bounds

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_deg_bounds {d : ℕ}
  (P : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg d ObeliskV6.Bridges.QuaternionClass.Q) :
  (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE d 2 fun (z : Fin d → ZMod 2) =>
      ObeliskV6.Analysis.Information.SignCircuitCut.b2z
        (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8SignBit
          (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalGroupWordProg 0
            ObeliskV6.Bridges.QuaternionClass.mul P fun (i : Fin d) =>
            ObeliskV6.Analysis.Information.SignCircuitCut.z2b (z i)))) ∧
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE d 1 fun (z : Fin d → ZMod 2) =>
        ObeliskV6.Analysis.Information.SignCircuitCut.b2z
          (ObeliskV6.Bridges.BoundaryCharacters.ab
                (ObeliskV6.Bridges.QuaternionFourClass.ι
                  (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalGroupWordProg 0
                    ObeliskV6.Bridges.QuaternionClass.mul P fun (i : Fin d) =>
                    ObeliskV6.Analysis.Information.SignCircuitCut.z2b (z i)))).2.1) ∧
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SpanDegLE d 1 fun (z : Fin d → ZMod 2) =>
        ObeliskV6.Analysis.Information.SignCircuitCut.b2z
          (ObeliskV6.Bridges.BoundaryCharacters.ab
              (ObeliskV6.Bridges.QuaternionFourClass.ι
                (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalGroupWordProg 0
                  ObeliskV6.Bridges.QuaternionClass.mul P fun (i : Fin d) =>
                  ObeliskV6.Analysis.Information.SignCircuitCut.z2b (z i)))).1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_deg_bounds

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_no_conjAll3_recognition' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_no_conjAll3_recognition

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_no_conjAll3_recognition
  (P : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg 3 ObeliskV6.Bridges.QuaternionClass.Q)
  (g_out : ObeliskV6.Bridges.QuaternionClass.Q) (hg : g_out ≠ 0) :
  ¬∀ (x : Fin 3 → Bool),
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalGroupWordProg 0 ObeliskV6.Bridges.QuaternionClass.mul P
          x =
        if ObeliskV6.Analysis.Information.SignCircuitCut.conjAll 3 x = true then g_out else 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_no_conjAll3_recognition

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_no_conjAll5_any_readout' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_no_conjAll5_any_readout

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_no_conjAll5_any_readout
  (P : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg 5 ObeliskV6.Bridges.QuaternionClass.Q)
  (R : ObeliskV6.Bridges.QuaternionClass.Q → Bool) :
  ¬∀ (x : Fin 5 → Bool),
      R
          (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalGroupWordProg 0
            ObeliskV6.Bridges.QuaternionClass.mul P x) =
        ObeliskV6.Analysis.Information.SignCircuitCut.conjAll 5 x
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_no_conjAll5_any_readout

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8And4Prog : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg
  4 ObeliskV6.Bridges.QuaternionClass.Q :=
[(some 0, 0, 1), (some 1, 0, 2), (some 0, 0, 5), (some 1, 0, 6), (some 2, 0, 1), (some 3, 0, 2)]
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8And4Prog

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_conjAll4_achievable' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_conjAll4_achievable

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_conjAll4_achievable (x : Fin 4 → Bool) :
  decide
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalGroupWordProg 0 ObeliskV6.Bridges.QuaternionClass.mul
          ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8And4Prog x =
        7) =
    ObeliskV6.Analysis.Information.SignCircuitCut.conjAll 4 x
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.q8WordProg_conjAll4_achievable

/--
info: @[reducible] def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 : Type :=
Fin 60
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
  Fin 5 → Fin 5 :=
fun (g : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) (i : Fin 5) =>
  have v :=
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CodeAt✝
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5PermCode✝ (↑g : ℕ)) (↑i : ℕ);
  if h : v < 5 then ⟨v, h⟩ else 0
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.permToA5 : (Fin 5 → Fin 5) →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun (f : Fin 5 → Fin 5) =>
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.lehmerTripleToA5✝ (↑(f 0) : ℕ) (↑(f 1) : ℕ) (↑(f 2) : ℕ)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.permToA5

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.isEvenPerm5 : (Fin 5 → Fin 5) → Bool :=
fun (f : Fin 5 → Fin 5) =>
  have p0 := f 0;
  have p1 := f 1;
  have p2 := f 2;
  have p3 := f 3;
  have p4 := f 4;
  decide (p0 ≠ p1 ∧ p0 ≠ p2 ∧ p0 ≠ p3 ∧ p0 ≠ p4 ∧ p1 ≠ p2 ∧ p1 ≠ p3 ∧ p1 ≠ p4 ∧ p2 ≠ p3 ∧ p2 ≠ p4 ∧ p3 ≠ p4) &&
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.invParity5✝ p0 p1 p2 p3 p4
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.isEvenPerm5

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun (a b : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
  have ca := ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5PermCode✝ (↑a : ℕ);
  have cb := ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5PermCode✝ (↑b : ℕ);
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.lehmerTripleToA5✝
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CodeAt✝ ca
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CodeAt✝ cb 0))
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CodeAt✝ ca
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CodeAt✝ cb 1))
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CodeAt✝ ca
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CodeAt✝ cb 2))
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun (a : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
  have c := ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5PermCode✝ (↑a : ℕ);
  have v0 := ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CodeAt✝ c 0;
  have v1 := ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CodeAt✝ c 1;
  have v2 := ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CodeAt✝ c 2;
  have v3 := ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CodeAt✝ c 3;
  have invAt := fun (y : ℕ) =>
    if v0 = y then 0 else if v1 = y then 1 else if v2 = y then 2 else if v3 = y then 3 else 4;
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.lehmerTripleToA5✝ (invAt 0) (invAt 1) (invAt 2)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Comm : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun (u v : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul u v)
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv u)
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv v))
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Comm

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Conj : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun (c g : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul c g)
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv c)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Conj

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_left_inv' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_left_inv

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_left_inv
  (g : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.permToA5
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm g) =
    g
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_left_inv

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm_injective' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm_injective

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm_injective :
  Function.Injective ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm_injective

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm_isEvenPerm5' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm_isEvenPerm5

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm_isEvenPerm5
  (g : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.isEvenPerm5
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm g) =
    true
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm_isEvenPerm5

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm_mul' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm_mul

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm_mul
  (a b : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul a b) =
    fun (i : Fin 5) =>
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm a
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm b i)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToPerm_mul

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_assoc' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_assoc

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_assoc
  (a b c : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul a b) c =
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul a
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul b c)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_assoc

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_zero_left' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_zero_left

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_zero_left
  (a : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul 0 a = a
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_zero_left

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_zero_right' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_zero_right

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_zero_right
  (a : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul a 0 = a
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_zero_right

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_inv_right' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_inv_right

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_inv_right
  (a : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul a
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv a) =
    0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_inv_right

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_inv_left' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_inv_left

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_inv_left
  (a : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv a) a =
    0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul_inv_left

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv_zero' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv_zero

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv_zero :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv 0 = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv_zero

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv_inv' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv_inv

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv_inv
  (a : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv a) =
    a
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv_inv

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv_mul' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv_mul

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv_mul
  (a b : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul a b) =
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv b)
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv a)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv_mul

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CommWitness : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 × ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun (g : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
  if (↑g : ℕ) < 30 then
    if (↑g : ℕ) < 15 then
      if (↑g : ℕ) < 7 then
        if (↑g : ℕ) < 3 then if (↑g : ℕ) < 1 then (0, 0) else if (↑g : ℕ) < 2 then (2, 12) else (1, 12)
        else
          if (↑g : ℕ) < 5 then if (↑g : ℕ) < 4 then (1, 6) else (1, 24) else if (↑g : ℕ) < 6 then (2, 24) else (2, 36)
      else
        if (↑g : ℕ) < 11 then
          if (↑g : ℕ) < 9 then if (↑g : ℕ) < 8 then (1, 36) else (1, 9) else if (↑g : ℕ) < 10 then (1, 48) else (2, 48)
        else
          if (↑g : ℕ) < 13 then if (↑g : ℕ) < 12 then (1, 3) else (7, 37)
          else if (↑g : ℕ) < 14 then (4, 24) else (5, 24)
    else
      if (↑g : ℕ) < 22 then
        if (↑g : ℕ) < 18 then if (↑g : ℕ) < 16 then (3, 12) else if (↑g : ℕ) < 17 then (1, 42) else (2, 54)
        else
          if (↑g : ℕ) < 20 then if (↑g : ℕ) < 19 then (1, 57) else (6, 49)
          else if (↑g : ℕ) < 21 then (2, 30) else (2, 45)
      else
        if (↑g : ℕ) < 26 then
          if (↑g : ℕ) < 24 then if (↑g : ℕ) < 23 then (9, 37) else (1, 33)
          else if (↑g : ℕ) < 25 then (3, 24) else (1, 30)
        else
          if (↑g : ℕ) < 28 then if (↑g : ℕ) < 27 then (2, 33) else (1, 39)
          else if (↑g : ℕ) < 29 then (1, 15) else (2, 15)
  else
    if (↑g : ℕ) < 45 then
      if (↑g : ℕ) < 37 then
        if (↑g : ℕ) < 33 then if (↑g : ℕ) < 31 then (4, 37) else if (↑g : ℕ) < 32 then (6, 25) else (5, 25)
        else
          if (↑g : ℕ) < 35 then if (↑g : ℕ) < 34 then (5, 49) else (9, 26)
          else if (↑g : ℕ) < 36 then (4, 26) else (1, 45)
      else
        if (↑g : ℕ) < 41 then
          if (↑g : ℕ) < 39 then if (↑g : ℕ) < 38 then (4, 48) else (2, 42)
          else if (↑g : ℕ) < 40 then (2, 18) else (1, 18)
        else
          if (↑g : ℕ) < 43 then if (↑g : ℕ) < 42 then (1, 51) else (5, 12)
          else if (↑g : ℕ) < 44 then (4, 13) else (3, 14)
    else
      if (↑g : ℕ) < 52 then
        if (↑g : ℕ) < 48 then if (↑g : ℕ) < 46 then (9, 50) else if (↑g : ℕ) < 47 then (3, 26) else (7, 49)
        else
          if (↑g : ℕ) < 50 then if (↑g : ℕ) < 49 then (2, 57) else (5, 36)
          else if (↑g : ℕ) < 51 then (1, 54) else (1, 21)
      else
        if (↑g : ℕ) < 56 then
          if (↑g : ℕ) < 54 then if (↑g : ℕ) < 53 then (2, 21) else (1, 27)
          else if (↑g : ℕ) < 55 then (4, 12) else (5, 14)
        else
          if (↑g : ℕ) < 58 then if (↑g : ℕ) < 57 then (3, 13) else (6, 38)
          else if (↑g : ℕ) < 59 then (3, 25) else (7, 12)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CommWitness

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_every_elem_is_commutator' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_every_elem_is_commutator

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_every_elem_is_commutator
  (g : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Comm
        (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CommWitness g).1
        (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CommWitness g).2 =
      g ∧
    ∃ (u : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) (v :
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Comm u v = g
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_every_elem_is_commutator

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_hom_to_commGroup_trivial' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_hom_to_commGroup_trivial

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_hom_to_commGroup_trivial.{u_1} {H : Type u_1} [CommGroup H]
  (φ : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 → H)
  (hHom :
    ∀ (a b : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
      φ (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul a b) = φ a * φ b)
  (g : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) : φ g = 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_hom_to_commGroup_trivial

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barAlpha : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
16
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barAlpha

/--
info: inductive ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula : ℕ → Type
number of parameters: 1
constructors:
ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula.const : {n : ℕ} →
  Bool → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n
ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula.var : {n : ℕ} →
  Fin n → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n
ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula.not : {n : ℕ} →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n →
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n
ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula.other : {n : ℕ} →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n →
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n →
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n
ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula.change : {n : ℕ} →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n →
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n →
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula.eval : {n : ℕ} →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n → (Fin n → Bool) → Bool :=
fun {n : ℕ} (x : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n) (x_1 : Fin n → Bool) =>
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula.brecOn (motive :=
    fun (x : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n) => (Fin n → Bool) → Bool) x
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula.eval._f x_1
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula.eval

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.conjA5Prog : {n : ℕ} →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun {n : ℕ} (c : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5)
    (P :
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
  List.map
    (fun
        (s :
          Option (Fin n) ×
            ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
              ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
      (s.1, ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Conj c s.2.1,
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Conj c s.2.2))
    P
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.conjA5Prog

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalA5Prog : {n : ℕ} →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
    (Fin n → Bool) → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun {n : ℕ}
    (P :
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5)
    (x : Fin n → Bool) =>
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalGroupWordProg 0
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul P x
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalA5Prog

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barNotProg : {n : ℕ} →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun {n : ℕ}
    (P :
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.conjA5Prog 11 P ++
    [(none, ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barAlpha,
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barAlpha)]
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barNotProg

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barChangeProg : {n : ℕ} →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun {n : ℕ}
    (P Q :
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.conjA5Prog 3 P ++
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.conjA5Prog 2 Q ++
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.conjA5Prog 8 P ++
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.conjA5Prog 7 Q
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barChangeProg

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barOtherProg : {n : ℕ} →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun {n : ℕ}
    (P Q :
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barNotProg
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barChangeProg
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barNotProg
        (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barChangeProg P
          (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barNotProg Q)))
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barNotProg
        (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barChangeProg
          (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barNotProg P) Q)))
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barOtherProg

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.compileBarrington : {n : ℕ} →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n →
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg n
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun {n : ℕ} (x : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n) =>
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula.brecOn x
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.compileBarrington._f
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.compileBarrington

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.compileBarrington_correct' depends on axioms: [propext,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.compileBarrington_correct

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.compileBarrington_correct {n : ℕ}
  (F : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula n) (x : Fin n → Bool) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalA5Prog
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.compileBarrington F) x =
    if F.eval x = true then ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barAlpha else 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.compileBarrington_correct

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.conjFormula : (d : ℕ) →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula d :=
fun (d : ℕ) =>
  List.foldl
    (fun (acc : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula d) (i : Fin d) =>
      acc.change (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula.var i))
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.SignFormula.const true) (List.finRange d)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.conjFormula

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.conjFormula_eval' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.conjFormula_eval

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.conjFormula_eval (d : ℕ) (x : Fin d → Bool) :
  (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.conjFormula d).eval x =
    ObeliskV6.Analysis.Information.SignCircuitCut.conjAll d x
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.conjFormula_eval

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_computes_conjAll' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_computes_conjAll

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_computes_conjAll (d : ℕ) :
  ∃ (P :
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.GroupWordProg d
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
    ∀ (x : Fin d → Bool),
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalA5Prog P x =
        if ObeliskV6.Analysis.Information.SignCircuitCut.conjAll d x = true then
          ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barAlpha
        else 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_computes_conjAll

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Slice8 : Bool →
  Bool → Bool → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun (b0 b1 b2 : Bool) =>
  match b0, b1, b2 with
  | false, false, false => 0
  | true, false, false => 1
  | false, true, false => 2
  | true, true, false => 3
  | false, false, true => 13
  | true, false, true => 16
  | false, true, true => 23
  | true, true, true => 34
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Slice8

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ChiralComm6 : (Fin 6 → Bool) → Bool :=
fun (x : Fin 6 → Bool) =>
  decide
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Comm
        (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Slice8 (x 0) (x 1) (x 2))
        (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Slice8 (x 3) (x 4) (x 5)) =
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barAlpha)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ChiralComm6

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ChiralComm6_changeCount_ge_five' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ChiralComm6_changeCount_ge_five

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ChiralComm6_changeCount_ge_five
  (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider 6)
  (hComputes : ∀ (x : Fin 6 → Bool), D.eval x = ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ChiralComm6 x) :
  5 ≤ D.changeCount
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ChiralComm6_changeCount_ge_five

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5EvalOrientedEdge : {E : ℕ} →
  (Fin E → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) →
    Fin E × Bool → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun {E : ℕ} (a : Fin E → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) (es : Fin E × Bool) =>
  if es.2 = true then a es.1 else ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv (a es.1)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5EvalOrientedEdge

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5FaceHol : {E F : ℕ} →
  ObeliskV6.Analysis.Information.CommutatorHolonomyCut.TriSystem E F →
    (Fin E → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) →
      Fin F → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun {E F : ℕ} (sys : ObeliskV6.Analysis.Information.CommutatorHolonomyCut.TriSystem E F)
    (a : Fin E → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) (f : Fin F) =>
  have tf := sys f;
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5EvalOrientedEdge a tf.1)
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5EvalOrientedEdge a tf.2.1))
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5EvalOrientedEdge a tf.2.2)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5FaceHol

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5SphereTarget : (N : ℕ) →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
    Fin (2 * N + 4) → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun (N : ℕ) (g : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) (f : Fin (2 * N + 4)) =>
  if (↑f : ℕ) = 2 * N + 3 then g else 0
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5SphereTarget

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_sphereSys_van_kampen_closure' depends on axioms: [propext,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_sphereSys_van_kampen_closure

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_sphereSys_van_kampen_closure (N : ℕ)
  (a : Fin (3 * N + 6) → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) :
  (∀ (f : Fin (2 * N + 4)),
      (↑f : ℕ) < 2 * N + 3 →
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5FaceHol
            (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys N) a f =
          0) →
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5FaceHol
        (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys N) a ⟨2 * N + 3, ⋯⟩ =
      0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_sphereSys_van_kampen_closure

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_sphereSys_defect_unsat' depends on axioms: [propext,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_sphereSys_defect_unsat

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_sphereSys_defect_unsat (N : ℕ)
  (g : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) (hg : g ≠ 0) :
  ¬∃ (a : Fin (3 * N + 6) → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
      ∀ (f : Fin (2 * N + 4)),
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5FaceHol
            (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys N) a f =
          ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5SphereTarget N g f
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_sphereSys_defect_unsat

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_sphereSys_punctured_sat' depends on axioms: [propext,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_sphereSys_punctured_sat

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_sphereSys_punctured_sat (N : ℕ)
  (g : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) (f_skip : Fin (2 * N + 4)) :
  ∃ (a : Fin (3 * N + 6) → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
    ∀ (f : Fin (2 * N + 4)),
      f ≠ f_skip →
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5FaceHol
            (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys N) a f =
          ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5SphereTarget N g f
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_sphereSys_punctured_sat

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.heawoodCommAssign : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
    Fin 21 → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun (u v : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) (e : Fin 21) =>
  match (↑e : ℕ) with
  | 0 => u
  | 1 => ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul u v
  | 2 => ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul u v
  | 7 => v
  | 9 => ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv u
  | 10 =>
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv u)
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv v)
  | 14 =>
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv v)
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv u)
  | 15 => ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv v
  | 17 => ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv v
  | 20 => ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Inv v
  | x => 0
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.heawoodCommAssign

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_heawoodTorus_all_defects_sat' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_heawoodTorus_all_defects_sat

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_heawoodTorus_all_defects_sat
  (g : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) :
  have uv := ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5CommWitness g;
  ∀ (f : Fin 14),
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5FaceHol
        ObeliskV6.Analysis.Information.CommutatorHolonomyCut.heawoodTorusSys
        (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.heawoodCommAssign uv.1 uv.2) f =
      if (↑f : ℕ) = 13 then g else 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_heawoodTorus_all_defects_sat

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5SwapWeight : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
  ℤ :=
fun
    (t :
      ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
          ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
  if t = (0, 0, 13) ∨ t = (4, 30, 15) ∨ t = (6, 24, 0) ∨ t = (13, 6, 4) then 1
  else if t = (4, 6, 13) ∨ t = (6, 30, 4) ∨ t = (13, 24, 15) then -1 else 0
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5SwapWeight

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Swap_supported_on_defect13' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Swap_supported_on_defect13

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Swap_supported_on_defect13 :
  13 ≠ 0 ∧
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
          (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul 0 0) 0 =
        0 ∧
      ∀
        (t :
          ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
            ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
              ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5SwapWeight t ≠ 0 →
          ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
              (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul t.1 t.2.1) t.2.2 =
            13
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Swap_supported_on_defect13

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Swap_exact_Z_marginals' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Swap_exact_Z_marginals

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Swap_exact_Z_marginals :
  ∑ t :
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
          ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
            ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5,
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5SwapWeight t =
      1 ∧
    (∀ (q : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
        (∑ t :
            ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
              ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
                ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5,
            if t.1 = q then ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5SwapWeight t else 0) =
          if q = 0 then 1 else 0) ∧
      (∀ (q : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
          (∑ t :
              ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
                ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
                  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5,
              if t.2.1 = q then ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5SwapWeight t else 0) =
            if q = 0 then 1 else 0) ∧
        ∀ (q : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
          (∑ t :
              ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
                ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
                  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5,
              if t.2.2 = q then ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5SwapWeight t else 0) =
            if q = 0 then 1 else 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Swap_exact_Z_marginals

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Swap_exact_ZMod_marginals' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Swap_exact_ZMod_marginals

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Swap_exact_ZMod_marginals (m : ℕ) :
  ∑ t :
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
          ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
            ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5,
        (↑(ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5SwapWeight t) : ZMod m) =
      1 ∧
    (∀ (q : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
        (∑ t :
            ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
              ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
                ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5,
            if t.1 = q then (↑(ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5SwapWeight t) : ZMod m) else 0) =
          if q = 0 then 1 else 0) ∧
      (∀ (q : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
          (∑ t :
              ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
                ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
                  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5,
              if t.2.1 = q then (↑(ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5SwapWeight t) : ZMod m)
              else 0) =
            if q = 0 then 1 else 0) ∧
        ∀ (q : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
          (∑ t :
              ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
                ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
                  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5,
              if t.2.2 = q then (↑(ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5SwapWeight t) : ZMod m)
              else 0) =
            if q = 0 then 1 else 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Swap_exact_ZMod_marginals

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Defect_uniform_LP_marginals' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Defect_uniform_LP_marginals

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Defect_uniform_LP_marginals
  (g : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) :
  (∑ t :
        ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
          ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
            ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5,
        if
            ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
                (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul t.1 t.2.1) t.2.2 =
              g then
          1 / 3600
        else 0) =
      1 ∧
    (∀ (q : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
        (∑ t :
            ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
              ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
                ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5,
            if
                ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
                      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul t.1 t.2.1) t.2.2 =
                    g ∧
                  t.1 = q then
              1 / 3600
            else 0) =
          1 / 60) ∧
      (∀ (q : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
          (∑ t :
              ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
                ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
                  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5,
              if
                  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
                        (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul t.1 t.2.1) t.2.2 =
                      g ∧
                    t.2.1 = q then
                1 / 3600
              else 0) =
            1 / 60) ∧
        ∀ (q : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
          (∑ t :
              ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
                ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 ×
                  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5,
              if
                  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
                        (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul t.1 t.2.1) t.2.2 =
                      g ∧
                    t.2.2 = q then
                1 / 3600
              else 0) =
            1 / 60
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Defect_uniform_LP_marginals

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Pow5 : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun (x : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul x x)
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul x x))
    x
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Pow5

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5BoolDomainEq : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
  Prop :=
fun (w : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Conj w 13 = 13 ∧
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Pow5
        (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
          ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barAlpha w) =
      0
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5BoolDomainEq

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5BoolDomainEq_iff' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5BoolDomainEq_iff

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5BoolDomainEq_iff
  (w : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) :
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5BoolDomainEq w ↔ w = 0 ∨ w = 30
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5BoolDomainEq_iff

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToAlphaBit : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun (w : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Conj 4
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Comm w 3)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToAlphaBit

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5NotAlpha : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun (v : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Mul
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Conj 11 v)
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barAlpha
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5NotAlpha

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5AndAlpha : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 →
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun (u v : ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) =>
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Comm
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Conj 3 u)
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5Conj 2 v)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5AndAlpha

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5LitAlpha : {n : ℕ} →
  (Fin n → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) →
    Fin n × Bool → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun {n : ℕ} (w : Fin n → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) (lit : Fin n × Bool) =>
  if lit.2 = true then ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToAlphaBit (w lit.1)
  else
    ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5NotAlpha
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ToAlphaBit (w lit.1))
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5LitAlpha

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ClauseAlpha : {n : ℕ} →
  (Fin n → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5) →
    (Fin n × Bool) × (Fin n × Bool) × Fin n × Bool → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5 :=
fun {n : ℕ} (w : Fin n → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5)
    (cl : (Fin n × Bool) × (Fin n × Bool) × Fin n × Bool) =>
  ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5NotAlpha
    (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5AndAlpha
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5AndAlpha
        (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5NotAlpha
          (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5LitAlpha w cl.1))
        (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5NotAlpha
          (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5LitAlpha w cl.2.1)))
      (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5NotAlpha
        (ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5LitAlpha w cl.2.2)))
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ClauseAlpha

/--
info: def ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalClause3 : {n : ℕ} →
  (Fin n → Bool) → (Fin n × Bool) × (Fin n × Bool) × Fin n × Bool → Bool :=
fun {n : ℕ} (x : Fin n → Bool) (cl : (Fin n × Bool) × (Fin n × Bool) × Fin n × Bool) =>
  ((if cl.1.2 = true then x cl.1.1 else !x cl.1.1) || if cl.2.1.2 = true then x cl.2.1.1 else !x cl.2.1.1) ||
    if cl.2.2.2 = true then x cl.2.2.1 else !x cl.2.2.1
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalClause3

/--
info: 'ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_3cnf_equisatisfiable' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_3cnf_equisatisfiable

/--
info: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_3cnf_equisatisfiable {n : ℕ}
  (clauses : List ((Fin n × Bool) × (Fin n × Bool) × Fin n × Bool)) :
  (∃ (x : Fin n → Bool),
      ∀ cl ∈ clauses, ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.evalClause3 x cl = true) ↔
    ∃ (w : Fin n → ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.A5),
      (∀ (i : Fin n), ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5BoolDomainEq (w i)) ∧
        ∀ cl ∈ clauses,
          ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5ClauseAlpha w cl =
            ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.barAlpha
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.NonSolvableHolonomyCut.a5_3cnf_equisatisfiable
