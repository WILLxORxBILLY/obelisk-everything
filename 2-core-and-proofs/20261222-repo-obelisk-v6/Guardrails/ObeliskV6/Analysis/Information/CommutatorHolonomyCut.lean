import ObeliskV6.Analysis.Information.CommutatorHolonomyCut

/-! # Guard entries for `ObeliskV6.Analysis.Information.CommutatorHolonomyCut`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Information.CommutatorHolonomyCut — `ObeliskV6/Analysis/Information/CommutatorHolonomyCut.lean` -/

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isotropic_finrank_le' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isotropic_finrank_le

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isotropic_finrank_le {r : ℕ}
  (U : Submodule (ZMod 2) (ObeliskV6.Analysis.Information.AreaLawN.V r))
  (hIso :
    ∀ v ∈ U,
      ∀ w ∈ U,
        ((ObeliskV6.Analysis.Information.AreaLawN.omega r :
                  ObeliskV6.Analysis.Information.AreaLawN.V r →
                    ObeliskV6.Analysis.Information.AreaLawN.V r →ₗ[ZMod 2] ZMod 2)
                v :
              ObeliskV6.Analysis.Information.AreaLawN.V r → ZMod 2)
            w =
          0) :
  Module.finrank (ZMod 2) ↥U ≤ r
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isotropic_finrank_le

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.equivV : (r : ℕ) →
  (Fin (2 * r) → ZMod 2) ≃ₗ[ZMod 2] ObeliskV6.Analysis.Information.AreaLawN.V r :=
fun (r : ℕ) =>
  { toFun := fun (z : Fin (2 * r) → ZMod 2) (i : Fin r) => (z ⟨2 * (↑i : ℕ), ⋯⟩, z ⟨2 * (↑i : ℕ) + 1, ⋯⟩),
    map_add' := ⋯, map_smul' := ⋯,
    invFun := fun (v : ObeliskV6.Analysis.Information.AreaLawN.V r) (j : Fin (2 * r)) =>
      if (↑j : ℕ) % 2 = 0 then (v ⟨(↑j : ℕ) / 2, ⋯⟩).1 else (v ⟨(↑j : ℕ) / 2, ⋯⟩).2,
    left_inv := ⋯, right_inv := ⋯ }
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.equivV

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.exists_affine_subspace_of_prog' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.exists_affine_subspace_of_prog

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.exists_affine_subspace_of_prog {m M : ℕ}
  (P : ObeliskV6.Analysis.Information.SignCircuitCut.Prog m M) {d : ℕ} (S : Submodule (ZMod 2) (Fin d → ZMod 2))
  (w : (Fin d → ZMod 2) → Fin m → Bool)
  (hAff :
    ∀ (i : Fin m),
      ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn S 0 fun (z : Fin d → ZMod 2) =>
        ObeliskV6.Analysis.Information.SignCircuitCut.b2z (w z i)) :
  ∃ W ≤ S,
    Module.finrank (ZMod 2) ↥S ≤ Module.finrank (ZMod 2) ↥W + P.changeCount ∧
      ∀ (j : Fin M),
        ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn W 0 fun (z : Fin d → ZMod 2) =>
          ObeliskV6.Analysis.Information.SignCircuitCut.b2z
            (ObeliskV6.Analysis.Information.SignCircuitCut.evalProg P (w z) j)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.exists_affine_subspace_of_prog

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.exists_affine_subspace_of_decider' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.exists_affine_subspace_of_decider

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.exists_affine_subspace_of_decider {n d : ℕ}
  (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider n) (φ : (Fin d → ZMod 2) → Fin n → Bool)
  (hAff :
    ∀ (i : Fin n),
      ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn ⊤ 0 fun (z : Fin d → ZMod 2) =>
        ObeliskV6.Analysis.Information.SignCircuitCut.b2z (φ z i)) :
  ∃ (W : Submodule (ZMod 2) (Fin d → ZMod 2)),
    d ≤ Module.finrank (ZMod 2) ↥W + D.changeCount ∧
      ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn W 0 fun (z : Fin d → ZMod 2) =>
        ObeliskV6.Analysis.Information.SignCircuitCut.b2z (D.eval (φ z))
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.exists_affine_subspace_of_decider

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.delta2 : {d : ℕ} →
  ((Fin d → ZMod 2) → ZMod 2) → (Fin d → ZMod 2) → (Fin d → ZMod 2) → ZMod 2 :=
fun {d : ℕ} (F : (Fin d → ZMod 2) → ZMod 2) (u v : Fin d → ZMod 2) => F (u + v) + F u + F v + F 0
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.delta2

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.delta2_eq_zero_of_isAffineOn' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.delta2_eq_zero_of_isAffineOn

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.delta2_eq_zero_of_isAffineOn {d : ℕ}
  {W : Submodule (ZMod 2) (Fin d → ZMod 2)} {F : (Fin d → ZMod 2) → ZMod 2}
  (hAff : ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn W 0 F) {u v : Fin d → ZMod 2} (hu : u ∈ W)
  (hv : v ∈ W) : ObeliskV6.Analysis.Information.CommutatorHolonomyCut.delta2 F u v = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.delta2_eq_zero_of_isAffineOn

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.symplectic_pullback_changeCount_ge' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.symplectic_pullback_changeCount_ge

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.symplectic_pullback_changeCount_ge {n r : ℕ}
  (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider n) (φ : (Fin (2 * r) → ZMod 2) → Fin n → Bool)
  (hAff :
    ∀ (i : Fin n),
      ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn ⊤ 0 fun (z : Fin (2 * r) → ZMod 2) =>
        ObeliskV6.Analysis.Information.SignCircuitCut.b2z (φ z i))
  (hOmega :
    ∀ (u v : Fin (2 * r) → ZMod 2),
      ObeliskV6.Analysis.Information.CommutatorHolonomyCut.delta2
          (fun (z : Fin (2 * r) → ZMod 2) => ObeliskV6.Analysis.Information.SignCircuitCut.b2z (D.eval (φ z))) u v =
        ((ObeliskV6.Analysis.Information.AreaLawN.omega r :
                ObeliskV6.Analysis.Information.AreaLawN.V r →
                  ObeliskV6.Analysis.Information.AreaLawN.V r →ₗ[ZMod 2] ZMod 2)
              ((ObeliskV6.Analysis.Information.CommutatorHolonomyCut.equivV r :
                  (Fin (2 * r) → ZMod 2) → ObeliskV6.Analysis.Information.AreaLawN.V r)
                u) :
            ObeliskV6.Analysis.Information.AreaLawN.V r → ZMod 2)
          ((ObeliskV6.Analysis.Information.CommutatorHolonomyCut.equivV r :
              (Fin (2 * r) → ZMod 2) → ObeliskV6.Analysis.Information.AreaLawN.V r)
            v)) :
  r ≤ D.changeCount
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.symplectic_pullback_changeCount_ge

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.toQ_mul_sign_and_ab' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.toQ_mul_sign_and_ab

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.toQ_mul_sign_and_ab (s1 a1 a2 s2 b1 b2 : Bool) :
  ObeliskV6.Bridges.QuaternionClass.mul (ObeliskV6.Bridges.ConeBoundaryGroup.toQ (s1, a1, a2))
        (ObeliskV6.Bridges.ConeBoundaryGroup.toQ (s2, b1, b2)) =
      ObeliskV6.Bridges.ConeBoundaryGroup.toQ
        (ObeliskV6.Analysis.Information.SignCircuitCut.otherOp
            (ObeliskV6.Analysis.Information.SignCircuitCut.otherOp s1 s2)
            (ObeliskV6.Analysis.Information.SignCircuitCut.otherOp
              (ObeliskV6.Analysis.Information.SignCircuitCut.otherOp
                (ObeliskV6.Analysis.Information.SignCircuitCut.changeOp a1 b1)
                (ObeliskV6.Analysis.Information.SignCircuitCut.changeOp a1 b2))
              (ObeliskV6.Analysis.Information.SignCircuitCut.changeOp a2 b2)),
          ObeliskV6.Analysis.Information.SignCircuitCut.otherOp a1 b1,
          ObeliskV6.Analysis.Information.SignCircuitCut.otherOp a2 b2) ∧
    ObeliskV6.Bridges.BoundaryCharacters.ab
        (ObeliskV6.Bridges.QuaternionFourClass.ι (ObeliskV6.Bridges.ConeBoundaryGroup.toQ (s1, a1, a2))) =
      (a2, a1, false)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.toQ_mul_sign_and_ab

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8SignBit : ObeliskV6.Bridges.QuaternionClass.Q → Bool :=
fun (q : ObeliskV6.Bridges.QuaternionClass.Q) => decide (4 ≤ (↑q : ℕ))
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8SignBit

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSign : (Fin 6 → Bool) → Bool :=
fun (x : Fin 6 → Bool) =>
  ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8SignBit
    (ObeliskV6.Bridges.QuaternionClass.mul (ObeliskV6.Bridges.ConeBoundaryGroup.toQ (x 0, x 1, x 2))
      (ObeliskV6.Bridges.ConeBoundaryGroup.toQ (x 3, x 4, x 5)))
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSign

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSignDecider : ObeliskV6.Analysis.Information.SignCircuitCut.Decider
  6 :=
have g0 := ObeliskV6.Analysis.Information.SignCircuitCut.Gate.other 4 5;
have g1 := ObeliskV6.Analysis.Information.SignCircuitCut.Gate.other 6 2;
have g2 := ObeliskV6.Analysis.Information.SignCircuitCut.Gate.change 1 7;
have g3 := ObeliskV6.Analysis.Information.SignCircuitCut.Gate.other 1 5;
have g4 := ObeliskV6.Analysis.Information.SignCircuitCut.Gate.change 2 9;
have g5 := ObeliskV6.Analysis.Information.SignCircuitCut.Gate.other 8 10;
have g6 := ObeliskV6.Analysis.Information.SignCircuitCut.Gate.other 0 3;
have g7 := ObeliskV6.Analysis.Information.SignCircuitCut.Gate.other 12 11;
{ totalWires := 14,
  prog :=
    ObeliskV6.Analysis.Information.SignCircuitCut.Prog.cons g0
      (ObeliskV6.Analysis.Information.SignCircuitCut.Prog.cons g1
        (ObeliskV6.Analysis.Information.SignCircuitCut.Prog.cons g2
          (ObeliskV6.Analysis.Information.SignCircuitCut.Prog.cons g3
            (ObeliskV6.Analysis.Information.SignCircuitCut.Prog.cons g4
              (ObeliskV6.Analysis.Information.SignCircuitCut.Prog.cons g5
                (ObeliskV6.Analysis.Information.SignCircuitCut.Prog.cons g6
                  (ObeliskV6.Analysis.Information.SignCircuitCut.Prog.cons g7
                    (ObeliskV6.Analysis.Information.SignCircuitCut.Prog.nil 14)))))))),
  out := Sum.inr (Fin.last 13) }
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSignDecider

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSign_decider_two' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSign_decider_two

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSign_decider_two :
  ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSignDecider.changeCount = 2 ∧
    ∀ (x : Fin 6 → Bool),
      ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSignDecider.eval x =
        ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSign x
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSign_decider_two

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSign_changeCount_ge_two' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSign_changeCount_ge_two

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSign_changeCount_ge_two
  (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider 6)
  (hComputes : ∀ (x : Fin 6 → Bool), D.eval x = ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSign x) :
  2 ≤ D.changeCount
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8PairSign_changeCount_ge_two

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8WordProd : (L : ℕ) →
  (Fin L → ObeliskV6.Bridges.QuaternionClass.Q) → ObeliskV6.Bridges.QuaternionClass.Q :=
fun (x : ℕ) (x_1 : Fin x → ObeliskV6.Bridges.QuaternionClass.Q) =>
  Nat.brecOn (motive := fun (x : ℕ) =>
    (Fin x → ObeliskV6.Bridges.QuaternionClass.Q) → ObeliskV6.Bridges.QuaternionClass.Q) x
    ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8WordProd._f x_1
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8WordProd

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.wiresToQ8Word : (L : ℕ) →
  (Fin (3 * L) → Bool) → Fin L → ObeliskV6.Bridges.QuaternionClass.Q :=
fun (L : ℕ) (x : Fin (3 * L) → Bool) (t : Fin L) =>
  ObeliskV6.Bridges.ConeBoundaryGroup.toQ (x ⟨3 * (↑t : ℕ), ⋯⟩, x ⟨3 * (↑t : ℕ) + 1, ⋯⟩, x ⟨3 * (↑t : ℕ) + 2, ⋯⟩)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.wiresToQ8Word

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8WordSign : (L : ℕ) → (Fin (3 * L) → Bool) → Bool :=
fun (L : ℕ) (x : Fin (3 * L) → Bool) =>
  ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8SignBit
    (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8WordProd L
      (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.wiresToQ8Word L x))
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8WordSign

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8ClosedFourLoopChain_changeCount_ge' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8ClosedFourLoopChain_changeCount_ge

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8ClosedFourLoopChain_changeCount_ge (K : ℕ)
  (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider (12 * K))
  (hComputes :
    ∀ (x : Fin (12 * K) → Bool),
      D.eval x =
        ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8WordSign (4 * K) fun (idx : Fin (3 * (4 * K))) =>
          x ⟨(↑idx : ℕ), ⋯⟩) :
  3 * K ≤ D.changeCount
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.q8ClosedFourLoopChain_changeCount_ge

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.qInv : ObeliskV6.Bridges.QuaternionClass.Q →
  ObeliskV6.Bridges.QuaternionClass.Q :=
fun (q : ObeliskV6.Bridges.QuaternionClass.Q) => if (↑q : ℕ) % 4 = 0 then q else ⟨((↑q : ℕ) + 4) % 8, ⋯⟩
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.qInv

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.qInv_mul_cancel' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.qInv_mul_cancel

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.qInv_mul_cancel (q : ObeliskV6.Bridges.QuaternionClass.Q) :
  ObeliskV6.Bridges.QuaternionClass.mul q (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.qInv q) = 0 ∧
    ObeliskV6.Bridges.QuaternionClass.mul (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.qInv q) q = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.qInv_mul_cancel

/--
info: @[reducible] def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.TriFace : ℕ → Type :=
fun (E : ℕ) => (Fin E × Bool) × (Fin E × Bool) × Fin E × Bool
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.TriFace

/--
info: @[reducible] def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.TriSystem : ℕ → ℕ → Type :=
fun (E F : ℕ) => Fin F → ObeliskV6.Analysis.Information.CommutatorHolonomyCut.TriFace E
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.TriSystem

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.evalOrientedEdge : {E : ℕ} →
  (Fin E → ObeliskV6.Bridges.QuaternionClass.Q) → Fin E × Bool → ObeliskV6.Bridges.QuaternionClass.Q :=
fun {E : ℕ} (a : Fin E → ObeliskV6.Bridges.QuaternionClass.Q) (es : Fin E × Bool) =>
  if es.2 = true then a es.1 else ObeliskV6.Analysis.Information.CommutatorHolonomyCut.qInv (a es.1)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.evalOrientedEdge

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.faceHol : {E F : ℕ} →
  ObeliskV6.Analysis.Information.CommutatorHolonomyCut.TriSystem E F →
    (Fin E → ObeliskV6.Bridges.QuaternionClass.Q) → Fin F → ObeliskV6.Bridges.QuaternionClass.Q :=
fun {E F : ℕ} (sys : ObeliskV6.Analysis.Information.CommutatorHolonomyCut.TriSystem E F)
    (a : Fin E → ObeliskV6.Bridges.QuaternionClass.Q) (f : Fin F) =>
  have tf := sys f;
  ObeliskV6.Bridges.QuaternionClass.mul
    (ObeliskV6.Bridges.QuaternionClass.mul
      (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.evalOrientedEdge a tf.1)
      (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.evalOrientedEdge a tf.2.1))
    (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.evalOrientedEdge a tf.2.2)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.faceHol

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.tetraSys : ObeliskV6.Analysis.Information.CommutatorHolonomyCut.TriSystem
  6 4 :=
fun (x : Fin 4) =>
  match x with
  | ⟨0, isLt⟩ => ((0, true), (3, true), 1, false)
  | ⟨1, isLt⟩ => ((1, true), (5, true), 2, false)
  | ⟨2, isLt⟩ => ((2, true), (4, false), 0, false)
  | ⟨3, isLt⟩ => ((4, true), (5, false), 3, false)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.tetraSys

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.tetra_van_kampen_closure' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.tetra_van_kampen_closure

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.tetra_van_kampen_closure
  (a : Fin 6 → ObeliskV6.Bridges.QuaternionClass.Q)
  (h0 :
    ObeliskV6.Analysis.Information.CommutatorHolonomyCut.faceHol
        ObeliskV6.Analysis.Information.CommutatorHolonomyCut.tetraSys a 0 =
      0)
  (h1 :
    ObeliskV6.Analysis.Information.CommutatorHolonomyCut.faceHol
        ObeliskV6.Analysis.Information.CommutatorHolonomyCut.tetraSys a 1 =
      0)
  (h2 :
    ObeliskV6.Analysis.Information.CommutatorHolonomyCut.faceHol
        ObeliskV6.Analysis.Information.CommutatorHolonomyCut.tetraSys a 2 =
      0) :
  ObeliskV6.Analysis.Information.CommutatorHolonomyCut.faceHol
      ObeliskV6.Analysis.Information.CommutatorHolonomyCut.tetraSys a 3 =
    0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.tetra_van_kampen_closure

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.subdivideSphere : (N : ℕ) →
  ObeliskV6.Analysis.Information.CommutatorHolonomyCut.TriSystem (3 * N + 6) (2 * N + 4) →
    ObeliskV6.Analysis.Information.CommutatorHolonomyCut.TriSystem (3 * (N + 1) + 6) (2 * (N + 1) + 4) :=
fun (N : ℕ) (sys : ObeliskV6.Analysis.Information.CommutatorHolonomyCut.TriSystem (3 * N + 6) (2 * N + 4)) =>
  have liftEdge := fun (es : Fin (3 * N + 6) × Bool) => (⟨(↑es.1 : ℕ), ⋯⟩, es.2);
  have tf := sys ⟨2 * N + 3, ⋯⟩;
  have d1 := ⟨3 * N + 6, ⋯⟩;
  have d2 := ⟨3 * N + 7, ⋯⟩;
  have d3 := ⟨3 * N + 8, ⋯⟩;
  fun (idx : Fin (2 * (N + 1) + 4)) =>
  if hlt : (↑idx : ℕ) < 2 * N + 3 then
    have old := sys ⟨(↑idx : ℕ), ⋯⟩;
    (liftEdge old.1, liftEdge old.2.1, liftEdge old.2.2)
  else
    if (↑idx : ℕ) = 2 * N + 3 then (liftEdge tf.1, (d2, true), d1, false)
    else
      if (↑idx : ℕ) = 2 * N + 4 then (liftEdge tf.2.1, (d3, true), d2, false)
      else (liftEdge tf.2.2, (d1, true), d3, false)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.subdivideSphere

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys : (N : ℕ) →
  ObeliskV6.Analysis.Information.CommutatorHolonomyCut.TriSystem (3 * N + 6) (2 * N + 4) :=
fun (x : ℕ) => Nat.brecOn x ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys._f
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereTarget : (N : ℕ) →
  Bool → Fin (2 * N + 4) → ObeliskV6.Bridges.QuaternionClass.Q :=
fun (N : ℕ) (twisted : Bool) (f : Fin (2 * N + 4)) => if (twisted && decide ((↑f : ℕ) = 2 * N + 3)) = true then 4 else 0
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereTarget

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_van_kampen_closure' depends on axioms: [propext,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_van_kampen_closure

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_van_kampen_closure (N : ℕ)
  (a : Fin (3 * N + 6) → ObeliskV6.Bridges.QuaternionClass.Q) :
  (∀ (f : Fin (2 * N + 4)),
      (↑f : ℕ) < 2 * N + 3 →
        ObeliskV6.Analysis.Information.CommutatorHolonomyCut.faceHol
            (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys N) a f =
          0) →
    ObeliskV6.Analysis.Information.CommutatorHolonomyCut.faceHol
        (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys N) a ⟨2 * N + 3, ⋯⟩ =
      0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_van_kampen_closure

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_untwisted_sat' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_untwisted_sat

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_untwisted_sat (N : ℕ) :
  ∃ (a : Fin (3 * N + 6) → ObeliskV6.Bridges.QuaternionClass.Q),
    ∀ (f : Fin (2 * N + 4)),
      ObeliskV6.Analysis.Information.CommutatorHolonomyCut.faceHol
          (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys N) a f =
        ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereTarget N false f
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_untwisted_sat

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_twisted_unsat' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_twisted_unsat

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_twisted_unsat (N : ℕ) :
  ¬∃ (a : Fin (3 * N + 6) → ObeliskV6.Bridges.QuaternionClass.Q),
      ∀ (f : Fin (2 * N + 4)),
        ObeliskV6.Analysis.Information.CommutatorHolonomyCut.faceHol
            (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys N) a f =
          ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereTarget N true f
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_twisted_unsat

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_twisted_punctured_sat' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_twisted_punctured_sat

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_twisted_punctured_sat (N : ℕ)
  (f_skip : Fin (2 * N + 4)) :
  ∃ (a : Fin (3 * N + 6) → ObeliskV6.Bridges.QuaternionClass.Q),
    ∀ (f : Fin (2 * N + 4)),
      f ≠ f_skip →
        ObeliskV6.Analysis.Information.CommutatorHolonomyCut.faceHol
            (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys N) a f =
          ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereTarget N true f
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_twisted_punctured_sat

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_abelian_blind' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_abelian_blind

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_abelian_blind (N : ℕ)
  (χ : ObeliskV6.Bridges.QuaternionFourClass.G → Bool) (hχ : ObeliskV6.Bridges.BoundaryCharacters.IsChar χ)
  (f : Fin (2 * N + 4)) :
  χ
        (ObeliskV6.Bridges.QuaternionFourClass.ι
          (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereTarget N true f)) =
      χ
        (ObeliskV6.Bridges.QuaternionFourClass.ι
          (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereTarget N false f)) ∧
    ObeliskV6.Bridges.BoundaryCharacters.ab
        (ObeliskV6.Bridges.QuaternionFourClass.ι
          (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereTarget N true f)) =
      ObeliskV6.Bridges.BoundaryCharacters.ab
        (ObeliskV6.Bridges.QuaternionFourClass.ι
          (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereTarget N false f))
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.sphereSys_abelian_blind

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.heawoodTorusSys : ObeliskV6.Analysis.Information.CommutatorHolonomyCut.TriSystem
  21 14 :=
fun (x : Fin 14) =>
  match x with
  | ⟨0, isLt⟩ => ((0, true), (7, true), 2, false)
  | ⟨1, isLt⟩ => ((6, true), (12, true), 8, false)
  | ⟨2, isLt⟩ => ((11, true), (16, true), 13, false)
  | ⟨3, isLt⟩ => ((15, true), (19, true), 17, false)
  | ⟨4, isLt⟩ => ((18, true), (4, false), 3, true)
  | ⟨5, isLt⟩ => ((20, true), (10, false), 9, true)
  | ⟨6, isLt⟩ => ((5, false), (1, true), 14, true)
  | ⟨7, isLt⟩ => ((2, true), (11, false), 1, false)
  | ⟨8, isLt⟩ => ((8, true), (15, false), 7, false)
  | ⟨9, isLt⟩ => ((13, true), (18, false), 12, false)
  | ⟨10, isLt⟩ => ((17, true), (20, false), 16, false)
  | ⟨11, isLt⟩ => ((3, false), (5, true), 19, false)
  | ⟨12, isLt⟩ => ((9, false), (0, false), 4, true)
  | ⟨13, isLt⟩ => ((14, false), (6, false), 10, true)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.heawoodTorusSys

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagQ8 : ObeliskV6.Bridges.QuaternionClass.Q → Bool :=
fun (q : ObeliskV6.Bridges.QuaternionClass.Q) => decide ((↑q : ℕ) % 4 ≠ 0)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagQ8

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.heawoodTorusWitness : Fin 21 →
  ObeliskV6.Bridges.QuaternionClass.Q :=
![1, 6, 3, 7, 2, 1, 1, 2, 3, 7, 6, 1, 2, 3, 7, 5, 2, 7, 5, 2, 1]
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.heawoodTorusWitness

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.heawoodTorus_twisted_imag_sat' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.heawoodTorus_twisted_imag_sat

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.heawoodTorus_twisted_imag_sat :
  (∀ (e : Fin 21),
      ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagQ8
          (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.heawoodTorusWitness e) =
        true) ∧
    ∀ (f : Fin 14),
      ObeliskV6.Analysis.Information.CommutatorHolonomyCut.faceHol
          ObeliskV6.Analysis.Information.CommutatorHolonomyCut.heawoodTorusSys
          ObeliskV6.Analysis.Information.CommutatorHolonomyCut.heawoodTorusWitness f =
        if (↑f : ℕ) = 13 then 4 else 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.heawoodTorus_twisted_imag_sat

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagMinusTriple : ObeliskV6.Bridges.QuaternionClass.Q ×
    ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q →
  Bool :=
fun
    (t :
      ObeliskV6.Bridges.QuaternionClass.Q ×
        ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q) =>
  ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagQ8 t.1 &&
        ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagQ8 t.2.1 &&
      ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagQ8 t.2.2 &&
    decide (ObeliskV6.Bridges.QuaternionClass.mul (ObeliskV6.Bridges.QuaternionClass.mul t.1 t.2.1) t.2.2 = 4)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagMinusTriple

/--
info: def ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwapWeight : ObeliskV6.Bridges.QuaternionClass.Q ×
    ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q →
  ℤ :=
fun
    (t :
      ObeliskV6.Bridges.QuaternionClass.Q ×
        ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q) =>
  if t = (1, 2, 3) ∨ t = (2, 3, 1) ∨ t = (7, 5, 2) then 1 else if t = (2, 5, 3) ∨ t = (7, 2, 1) then -1 else 0
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwapWeight

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwap_supported_on_minus_triples' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwap_supported_on_minus_triples

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwap_supported_on_minus_triples :
  ObeliskV6.Bridges.QuaternionClass.mul (ObeliskV6.Bridges.QuaternionClass.mul 1 3) 2 = 0 ∧
    ∀
      (t :
        ObeliskV6.Bridges.QuaternionClass.Q ×
          ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q),
      ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwapWeight t ≠ 0 →
        ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagMinusTriple t = true
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwap_supported_on_minus_triples

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwap_exact_Z_marginals' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwap_exact_Z_marginals

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwap_exact_Z_marginals :
  ∑ t : ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q,
        ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwapWeight t =
      1 ∧
    (∀ (q : ObeliskV6.Bridges.QuaternionClass.Q),
        (∑ t :
            ObeliskV6.Bridges.QuaternionClass.Q ×
              ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q,
            if t.1 = q then ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwapWeight t else 0) =
          if q = 1 then 1 else 0) ∧
      (∀ (q : ObeliskV6.Bridges.QuaternionClass.Q),
          (∑ t :
              ObeliskV6.Bridges.QuaternionClass.Q ×
                ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q,
              if t.2.1 = q then ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwapWeight t else 0) =
            if q = 3 then 1 else 0) ∧
        ∀ (q : ObeliskV6.Bridges.QuaternionClass.Q),
          (∑ t :
              ObeliskV6.Bridges.QuaternionClass.Q ×
                ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q,
              if t.2.2 = q then ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwapWeight t else 0) =
            if q = 2 then 1 else 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwap_exact_Z_marginals

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwap_exact_ZMod2_marginals' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwap_exact_ZMod2_marginals

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwap_exact_ZMod2_marginals :
  ∑ t : ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q,
        (↑(ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwapWeight t) : ZMod 2) =
      1 ∧
    (∀ (q : ObeliskV6.Bridges.QuaternionClass.Q),
        (∑ t :
            ObeliskV6.Bridges.QuaternionClass.Q ×
              ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q,
            if t.1 = q then (↑(ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwapWeight t) : ZMod 2)
            else 0) =
          if q = 1 then 1 else 0) ∧
      (∀ (q : ObeliskV6.Bridges.QuaternionClass.Q),
          (∑ t :
              ObeliskV6.Bridges.QuaternionClass.Q ×
                ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q,
              if t.2.1 = q then (↑(ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwapWeight t) : ZMod 2)
              else 0) =
            if q = 3 then 1 else 0) ∧
        ∀ (q : ObeliskV6.Bridges.QuaternionClass.Q),
          (∑ t :
              ObeliskV6.Bridges.QuaternionClass.Q ×
                ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q,
              if t.2.2 = q then (↑(ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwapWeight t) : ZMod 2)
              else 0) =
            if q = 2 then 1 else 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagSwap_exact_ZMod2_marginals

/--
info: 'ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagMinus_uniform_LP_marginals' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagMinus_uniform_LP_marginals

/--
info: ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagMinus_uniform_LP_marginals :
  (∑ t :
        ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q,
        if ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagMinusTriple t = true then 1 / 24 else 0) =
      1 ∧
    (∀ (q : ObeliskV6.Bridges.QuaternionClass.Q),
        (∑ t :
            ObeliskV6.Bridges.QuaternionClass.Q ×
              ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q,
            if
                (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagMinusTriple t && decide (t.1 = q)) =
                  true then
              1 / 24
            else 0) =
          if ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagQ8 q = true then 1 / 6 else 0) ∧
      (∀ (q : ObeliskV6.Bridges.QuaternionClass.Q),
          (∑ t :
              ObeliskV6.Bridges.QuaternionClass.Q ×
                ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q,
              if
                  (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagMinusTriple t && decide (t.2.1 = q)) =
                    true then
                1 / 24
              else 0) =
            if ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagQ8 q = true then 1 / 6 else 0) ∧
        ∀ (q : ObeliskV6.Bridges.QuaternionClass.Q),
          (∑ t :
              ObeliskV6.Bridges.QuaternionClass.Q ×
                ObeliskV6.Bridges.QuaternionClass.Q × ObeliskV6.Bridges.QuaternionClass.Q,
              if
                  (ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagMinusTriple t && decide (t.2.2 = q)) =
                    true then
                1 / 24
              else 0) =
            if ObeliskV6.Analysis.Information.CommutatorHolonomyCut.isImagQ8 q = true then 1 / 6 else 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.CommutatorHolonomyCut.imagMinus_uniform_LP_marginals
