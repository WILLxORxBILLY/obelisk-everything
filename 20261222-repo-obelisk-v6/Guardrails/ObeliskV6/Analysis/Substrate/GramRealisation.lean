import ObeliskV6.Analysis.Substrate.GramRealisation

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.GramRealisation`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.GramRealisation — `ObeliskV6/Analysis/Substrate/GramRealisation.lean` -/

/--
info: def ObeliskV6.Analysis.Substrate.GramRealisation.Q.{u_1} : {k : Type u_1} →
  [Fintype k] → [DecidableEq k] → Matrix k k ℝ → QuadraticForm ℝ (k → ℝ) :=
fun {k : Type u_1} [Fintype k] [DecidableEq k] (G : Matrix k k ℝ) =>
  LinearMap.BilinMap.toQuadraticMap ((Matrix.toLinearMap₂' ℝ : Matrix k k ℝ → (k → ℝ) →ₗ[ℝ] (k → ℝ) →ₗ[ℝ] ℝ) G)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Substrate.GramRealisation.Q

/--
info: def ObeliskV6.Analysis.Substrate.GramRealisation.U.{u_1} : {k : Type u_1} →
  [inst : Fintype k] →
    [inst_1 : DecidableEq k] →
      (G : Matrix k k ℝ) → k → CliffordAlgebra (ObeliskV6.Analysis.Substrate.GramRealisation.Q G) :=
fun {k : Type u_1} [Fintype k] [DecidableEq k] (G : Matrix k k ℝ) (i : k) =>
  (CliffordAlgebra.ι (ObeliskV6.Analysis.Substrate.GramRealisation.Q G) :
      (k → ℝ) → CliffordAlgebra (ObeliskV6.Analysis.Substrate.GramRealisation.Q G))
    (Pi.single i 1)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Substrate.GramRealisation.U

/--
info: 'ObeliskV6.Analysis.Substrate.GramRealisation.form_single' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.GramRealisation.form_single

/--
info: ObeliskV6.Analysis.Substrate.GramRealisation.form_single.{u_1} {k : Type u_1} [Fintype k] [DecidableEq k]
  (G : Matrix k k ℝ) (i j : k) :
  (((Matrix.toLinearMap₂' ℝ : Matrix k k ℝ → (k → ℝ) →ₗ[ℝ] (k → ℝ) →ₗ[ℝ] ℝ) G : (k → ℝ) → (k → ℝ) →ₗ[ℝ] ℝ)
          (Pi.single i 1) :
        (k → ℝ) → ℝ)
      (Pi.single j 1) =
    G i j
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.GramRealisation.form_single

/--
info: 'ObeliskV6.Analysis.Substrate.GramRealisation.realise_pair' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.GramRealisation.realise_pair

/--
info: ObeliskV6.Analysis.Substrate.GramRealisation.realise_pair.{u_1} {k : Type u_1} [Fintype k] [DecidableEq k]
  (G : Matrix k k ℝ) (hG : G.transpose = G) (i j : k) :
  ObeliskV6.Analysis.Substrate.GramRealisation.U G i * ObeliskV6.Analysis.Substrate.GramRealisation.U G j +
      ObeliskV6.Analysis.Substrate.GramRealisation.U G j * ObeliskV6.Analysis.Substrate.GramRealisation.U G i =
    (2 * G i j) • 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.GramRealisation.realise_pair

/--
info: 'ObeliskV6.Analysis.Substrate.GramRealisation.realise_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.GramRealisation.realise_sq

/--
info: ObeliskV6.Analysis.Substrate.GramRealisation.realise_sq.{u_1} {k : Type u_1} [Fintype k] [DecidableEq k]
  (G : Matrix k k ℝ) (hd : ∀ (i : k), G i i = 1) (i : k) :
  ObeliskV6.Analysis.Substrate.GramRealisation.U G i * ObeliskV6.Analysis.Substrate.GramRealisation.U G i = 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.GramRealisation.realise_sq

/--
info: 'ObeliskV6.Analysis.Substrate.GramRealisation.not_forced' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.GramRealisation.not_forced

/--
info: ObeliskV6.Analysis.Substrate.GramRealisation.not_forced.{u_1} {k : Type u_1} [Fintype k] [DecidableEq k]
  (G G' : Matrix k k ℝ) (hG : G.transpose = G) (hG' : G'.transpose = G') (hd : ∀ (i : k), G i i = 1)
  (hd' : ∀ (i : k), G' i i = 1) (E : Set (k × k)) (hE : ∀ e ∈ E, G e.1 e.2 = G' e.1 e.2) (p q : k)
  (hpq : G p q ≠ G' p q) :
  have V := fun (i : k) =>
    (ObeliskV6.Analysis.Substrate.GramRealisation.U G i, ObeliskV6.Analysis.Substrate.GramRealisation.U G' i);
  (∀ (i : k), V i * V i = 1) ∧
    (∀ e ∈ E, V e.1 * V e.2 + V e.2 * V e.1 = (2 * G e.1 e.2) • 1) ∧ ¬∃ (c : ℝ), V p * V q + V q * V p = c • 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.GramRealisation.not_forced
