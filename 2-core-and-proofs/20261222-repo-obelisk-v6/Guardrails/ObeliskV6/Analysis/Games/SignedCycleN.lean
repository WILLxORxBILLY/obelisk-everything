import ObeliskV6.Analysis.Games.SignedCycleN

/-! # Guard entries for `ObeliskV6.Analysis.Games.SignedCycleN`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Games.SignedCycleN — `ObeliskV6/Analysis/Games/SignedCycleN.lean` -/

/--
info: def ObeliskV6.Analysis.Games.SignedCycleN.θ : ℕ → ℝ :=
fun (m : ℕ) => Real.pi / ((↑m : ℝ) + 2)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.SignedCycleN.θ

/--
info: def ObeliskV6.Analysis.Games.SignedCycleN.ang : ℕ → ℕ → ℝ :=
fun (m j : ℕ) => ((↑j : ℝ) + 1 / 2) * ObeliskV6.Analysis.Games.SignedCycleN.θ m
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.SignedCycleN.ang

/--
info: def ObeliskV6.Analysis.Games.SignedCycleN.s : ℕ → ℕ → ℝ :=
fun (m j : ℕ) => Real.sin (ObeliskV6.Analysis.Games.SignedCycleN.ang m j)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.SignedCycleN.s

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.θ_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.θ_pos

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.θ_pos (m : ℕ) : 0 < ObeliskV6.Analysis.Games.SignedCycleN.θ m
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.θ_pos

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.θ_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.θ_mul

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.θ_mul (m : ℕ) :
  ((↑m : ℝ) + 2) * ObeliskV6.Analysis.Games.SignedCycleN.θ m = Real.pi
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.θ_mul

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.θ_lt_pi' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.θ_lt_pi

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.θ_lt_pi (m : ℕ) : ObeliskV6.Analysis.Games.SignedCycleN.θ m < Real.pi
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.θ_lt_pi

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.s_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.s_pos

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.s_pos (m j : ℕ) (hj : j < m + 2) : 0 < ObeliskV6.Analysis.Games.SignedCycleN.s m j
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.s_pos

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.s_rec' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.s_rec

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.s_rec (m j : ℕ) :
  ObeliskV6.Analysis.Games.SignedCycleN.s m j + ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 2) =
    2 * Real.cos (ObeliskV6.Analysis.Games.SignedCycleN.θ m) * ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.s_rec

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.s_start' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.s_start

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.s_start (m : ℕ) :
  ObeliskV6.Analysis.Games.SignedCycleN.s m 1 - ObeliskV6.Analysis.Games.SignedCycleN.s m 0 =
    2 * Real.cos (ObeliskV6.Analysis.Games.SignedCycleN.θ m) * ObeliskV6.Analysis.Games.SignedCycleN.s m 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.s_start

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.s_last' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.s_last

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.s_last (m : ℕ) :
  ObeliskV6.Analysis.Games.SignedCycleN.s m (m + 1) = ObeliskV6.Analysis.Games.SignedCycleN.s m 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.s_last

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.s_end' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.s_end

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.s_end (m : ℕ) :
  ObeliskV6.Analysis.Games.SignedCycleN.s m (m + 2) = -ObeliskV6.Analysis.Games.SignedCycleN.s m 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.s_end

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.cos_last' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.cos_last

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.cos_last (m : ℕ) :
  Real.cos (ObeliskV6.Analysis.Games.SignedCycleN.ang m (m + 1)) =
    -Real.cos (ObeliskV6.Analysis.Games.SignedCycleN.ang m 0)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.cos_last

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.telescope' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.telescope

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.telescope (m : ℕ) :
  ∑ j ∈ Finset.range (m + 1),
      ObeliskV6.Analysis.Games.SignedCycleN.s m 0 ^ 2 /
        (ObeliskV6.Analysis.Games.SignedCycleN.s m j * ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1)) =
    1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.telescope

/--
info: def ObeliskV6.Analysis.Games.SignedCycleN.cyc.{u_1} : {R : Type u_1} → [Ring R] → ℕ → (ℕ → R) → R :=
fun {R : Type u_1} [Ring R] (m : ℕ) (x : ℕ → R) =>
  ∑ j ∈ Finset.range (m + 1), (x j * x (j + 1) + x (j + 1) * x j) - (x (m + 1) * x 0 + x 0 * x (m + 1))
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.SignedCycleN.cyc

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.weights_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.weights_sum

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.weights_sum (m : ℕ) (p : ℕ → ℝ) :
  ∑ j ∈ Finset.range (m + 1),
          (ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1) / ObeliskV6.Analysis.Games.SignedCycleN.s m j * p j +
            ObeliskV6.Analysis.Games.SignedCycleN.s m j / ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1) *
              p (j + 1)) -
        p 0 -
      p (m + 1) =
    2 * Real.cos (ObeliskV6.Analysis.Games.SignedCycleN.θ m) * ∑ j ∈ Finset.range (m + 2), p j
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.weights_sum

/--
info: def ObeliskV6.Analysis.Games.SignedCycleN.z.{u_1} : {R : Type u_1} →
  [inst : Ring R] → [Algebra ℝ R] → (ℕ → R) → ℕ → ℕ → R :=
fun {R : Type u_1} [Ring R] [Algebra ℝ R] (x : ℕ → R) (m j : ℕ) => (ObeliskV6.Analysis.Games.SignedCycleN.s m j)⁻¹ • x j
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.SignedCycleN.z

/--
info: def ObeliskV6.Analysis.Games.SignedCycleN.d.{u_1} : {R : Type u_1} →
  [inst : Ring R] → [Algebra ℝ R] → (ℕ → R) → ℕ → ℕ → R :=
fun {R : Type u_1} [Ring R] [Algebra ℝ R] (x : ℕ → R) (m j : ℕ) =>
  ObeliskV6.Analysis.Games.SignedCycleN.z x m j - ObeliskV6.Analysis.Games.SignedCycleN.z x m (j + 1)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.SignedCycleN.d

/--
info: def ObeliskV6.Analysis.Games.SignedCycleN.D.{u_1} : {R : Type u_1} →
  [inst : Ring R] → [Algebra ℝ R] → (ℕ → R) → ℕ → R :=
fun {R : Type u_1} [Ring R] [Algebra ℝ R] (x : ℕ → R) (m : ℕ) =>
  ObeliskV6.Analysis.Games.SignedCycleN.z x m 0 - ObeliskV6.Analysis.Games.SignedCycleN.z x m (m + 1)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.SignedCycleN.D

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.sum_d' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.sum_d

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.sum_d.{u_1} {R : Type u_1} [Ring R] [Algebra ℝ R] (x : ℕ → R) (m : ℕ) :
  ∑ j ∈ Finset.range (m + 1), ObeliskV6.Analysis.Games.SignedCycleN.d x m j =
    ObeliskV6.Analysis.Games.SignedCycleN.D x m
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.sum_d

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.gap_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.gap_eq

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.gap_eq.{u_1} {R : Type u_1} [Ring R] [Algebra ℝ R] (φ : R →ₗ[ℝ] ℝ) (x : ℕ → R)
  (m : ℕ) :
  2 * Real.cos (ObeliskV6.Analysis.Games.SignedCycleN.θ m) * ∑ j ∈ Finset.range (m + 2), (φ : R → ℝ) (x j * x j) -
      (φ : R → ℝ) (ObeliskV6.Analysis.Games.SignedCycleN.cyc m x) =
    ∑ j ∈ Finset.range (m + 1),
        ObeliskV6.Analysis.Games.SignedCycleN.s m j * ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1) *
          (φ : R → ℝ) (ObeliskV6.Analysis.Games.SignedCycleN.d x m j * ObeliskV6.Analysis.Games.SignedCycleN.d x m j) -
      ObeliskV6.Analysis.Games.SignedCycleN.s m 0 ^ 2 *
        (φ : R → ℝ) (ObeliskV6.Analysis.Games.SignedCycleN.D x m * ObeliskV6.Analysis.Games.SignedCycleN.D x m)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.gap_eq

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.gap_sos' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.gap_sos

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.gap_sos.{u_1} {R : Type u_1} [Ring R] [Algebra ℝ R] (φ : R →ₗ[ℝ] ℝ) (x : ℕ → R)
  (m : ℕ) :
  ∑ j ∈ Finset.range (m + 1),
      ObeliskV6.Analysis.Games.SignedCycleN.s m j * ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1) *
        (φ : R → ℝ)
          ((ObeliskV6.Analysis.Games.SignedCycleN.d x m j -
              (ObeliskV6.Analysis.Games.SignedCycleN.s m 0 ^ 2 /
                  (ObeliskV6.Analysis.Games.SignedCycleN.s m j * ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1))) •
                ObeliskV6.Analysis.Games.SignedCycleN.D x m) *
            (ObeliskV6.Analysis.Games.SignedCycleN.d x m j -
              (ObeliskV6.Analysis.Games.SignedCycleN.s m 0 ^ 2 /
                  (ObeliskV6.Analysis.Games.SignedCycleN.s m j * ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1))) •
                ObeliskV6.Analysis.Games.SignedCycleN.D x m)) =
    ∑ j ∈ Finset.range (m + 1),
        ObeliskV6.Analysis.Games.SignedCycleN.s m j * ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1) *
          (φ : R → ℝ) (ObeliskV6.Analysis.Games.SignedCycleN.d x m j * ObeliskV6.Analysis.Games.SignedCycleN.d x m j) -
      ObeliskV6.Analysis.Games.SignedCycleN.s m 0 ^ 2 *
        (φ : R → ℝ) (ObeliskV6.Analysis.Games.SignedCycleN.D x m * ObeliskV6.Analysis.Games.SignedCycleN.D x m)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.gap_sos

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.cycle_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.cycle_bound

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.cycle_bound.{u_1} {R : Type u_1} [Ring R] [Algebra ℝ R] {φ : R →ₗ[ℝ] ℝ}
  {S : Submodule ℝ R} {x : ℕ → R} (m : ℕ) (hx : ∀ (j : ℕ), x j ∈ S) (hpos : ∀ v ∈ S, 0 ≤ (φ : R → ℝ) (v * v)) :
  (φ : R → ℝ) (ObeliskV6.Analysis.Games.SignedCycleN.cyc m x) ≤
    2 * Real.cos (Real.pi / ((↑m : ℝ) + 2)) * ∑ j ∈ Finset.range (m + 2), (φ : R → ℝ) (x j * x j)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.cycle_bound

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.cycle_bound_involutions' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.cycle_bound_involutions

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.cycle_bound_involutions.{u_1} {R : Type u_1} [Ring R] [Algebra ℝ R]
  {φ : R →ₗ[ℝ] ℝ} {S : Submodule ℝ R} {x : ℕ → R} (m : ℕ) (hx : ∀ (j : ℕ), x j ∈ S)
  (hpos : ∀ v ∈ S, 0 ≤ (φ : R → ℝ) (v * v)) (hU : ∀ (j : ℕ), x j * x j = 1) (h1 : (φ : R → ℝ) 1 = 1) :
  (φ : R → ℝ) (ObeliskV6.Analysis.Games.SignedCycleN.cyc m x) / 2 ≤ ((↑m : ℝ) + 2) * Real.cos (Real.pi / ((↑m : ℝ) + 2))
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.cycle_bound_involutions

/--
info: def ObeliskV6.Analysis.Games.SignedCycleN.symm.{u_2} : (ι : Type u_2) → [Fintype ι] → Submodule ℝ (Matrix ι ι ℝ) :=
fun (ι : Type u_2) [Fintype ι] =>
  { carrier := {X : Matrix ι ι ℝ | X.transpose = X}, add_mem' := ⋯, zero_mem' := ⋯, smul_mem' := ⋯ }
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.SignedCycleN.symm

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.cycle_bound_matrix' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.cycle_bound_matrix

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.cycle_bound_matrix.{u_2} {ι : Type u_2} [Fintype ι] [DecidableEq ι] (m : ℕ)
  {ρ : Matrix ι ι ℝ} (hρ : ρ.PosSemidef) (htr : ρ.trace = 1) (U : ℕ → Matrix ι ι ℝ)
  (hs : ∀ (j : ℕ), (U j).transpose = U j) (hU : ∀ (j : ℕ), U j * U j = 1) :
  (ρ * ObeliskV6.Analysis.Games.SignedCycleN.cyc m U).trace / 2 ≤ ((↑m : ℝ) + 2) * Real.cos (Real.pi / ((↑m : ℝ) + 2))
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.cycle_bound_matrix

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.pair' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.pair

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.pair.{u_1} {R : Type u_1} [Ring R] [Algebra ℝ R] (X Z : R) (hX : X * X = 1)
  (hZ : Z * Z = 1) (hXZ : X * Z + Z * X = 0) (a b c e : ℝ) :
  (a • X + b • Z) * (c • X + e • Z) + (c • X + e • Z) * (a • X + b • Z) = (2 * (a * c + b * e)) • 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.pair

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.cycle_attained' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.cycle_attained

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.cycle_attained.{u_1} {R : Type u_1} [Ring R] [Algebra ℝ R] (m : ℕ) (X Z : R)
  (hX : X * X = 1) (hZ : Z * Z = 1) (hXZ : X * Z + Z * X = 0) :
  (ObeliskV6.Analysis.Games.SignedCycleN.cyc m fun (j : ℕ) =>
      Real.cos ((↑j : ℝ) * ObeliskV6.Analysis.Games.SignedCycleN.θ m) • X +
        Real.sin ((↑j : ℝ) * ObeliskV6.Analysis.Games.SignedCycleN.θ m) • Z) =
    (2 * ((↑m : ℝ) + 2) * Real.cos (Real.pi / ((↑m : ℝ) + 2))) • 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.cycle_attained

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.deficit_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.deficit_eq

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.deficit_eq.{u_1} {R : Type u_1} [Ring R] [Algebra ℝ R] {φ : R →ₗ[ℝ] ℝ} {x : ℕ → R}
  (m : ℕ) (hU : ∀ (j : ℕ), x j * x j = 1) (h1 : (φ : R → ℝ) 1 = 1) :
  ∑ j ∈ Finset.range (m + 1),
      ObeliskV6.Analysis.Games.SignedCycleN.s m j * ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1) *
        (φ : R → ℝ)
          ((ObeliskV6.Analysis.Games.SignedCycleN.d x m j -
              (ObeliskV6.Analysis.Games.SignedCycleN.s m 0 ^ 2 /
                  (ObeliskV6.Analysis.Games.SignedCycleN.s m j * ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1))) •
                ObeliskV6.Analysis.Games.SignedCycleN.D x m) *
            (ObeliskV6.Analysis.Games.SignedCycleN.d x m j -
              (ObeliskV6.Analysis.Games.SignedCycleN.s m 0 ^ 2 /
                  (ObeliskV6.Analysis.Games.SignedCycleN.s m j * ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1))) •
                ObeliskV6.Analysis.Games.SignedCycleN.D x m)) =
    2 *
      (((↑m : ℝ) + 2) * Real.cos (Real.pi / ((↑m : ℝ) + 2)) -
        (φ : R → ℝ) (ObeliskV6.Analysis.Games.SignedCycleN.cyc m x) / 2)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.deficit_eq

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.deficit_term_le' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.deficit_term_le

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.deficit_term_le.{u_1} {R : Type u_1} [Ring R] [Algebra ℝ R] {φ : R →ₗ[ℝ] ℝ}
  {S : Submodule ℝ R} {x : ℕ → R} (m : ℕ) (hx : ∀ (j : ℕ), x j ∈ S) (hpos : ∀ v ∈ S, 0 ≤ (φ : R → ℝ) (v * v))
  (hU : ∀ (j : ℕ), x j * x j = 1) (h1 : (φ : R → ℝ) 1 = 1) (j : ℕ) (hj : j < m + 1) :
  (φ : R → ℝ)
      ((ObeliskV6.Analysis.Games.SignedCycleN.d x m j -
          (ObeliskV6.Analysis.Games.SignedCycleN.s m 0 ^ 2 /
              (ObeliskV6.Analysis.Games.SignedCycleN.s m j * ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1))) •
            ObeliskV6.Analysis.Games.SignedCycleN.D x m) *
        (ObeliskV6.Analysis.Games.SignedCycleN.d x m j -
          (ObeliskV6.Analysis.Games.SignedCycleN.s m 0 ^ 2 /
              (ObeliskV6.Analysis.Games.SignedCycleN.s m j * ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1))) •
            ObeliskV6.Analysis.Games.SignedCycleN.D x m)) ≤
    2 *
        (((↑m : ℝ) + 2) * Real.cos (Real.pi / ((↑m : ℝ) + 2)) -
          (φ : R → ℝ) (ObeliskV6.Analysis.Games.SignedCycleN.cyc m x) / 2) /
      (ObeliskV6.Analysis.Games.SignedCycleN.s m j * ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1))
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.deficit_term_le

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.weight_cot' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.weight_cot

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.weight_cot (m j : ℕ) (hj : j < m + 1) :
  ObeliskV6.Analysis.Games.SignedCycleN.s m 0 ^ 2 /
      (ObeliskV6.Analysis.Games.SignedCycleN.s m j * ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1)) =
    ObeliskV6.Analysis.Games.SignedCycleN.s m 0 ^ 2 / Real.sin (ObeliskV6.Analysis.Games.SignedCycleN.θ m) *
      (Real.cos (ObeliskV6.Analysis.Games.SignedCycleN.ang m j) / ObeliskV6.Analysis.Games.SignedCycleN.s m j -
        Real.cos (ObeliskV6.Analysis.Games.SignedCycleN.ang m (j + 1)) /
          ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1))
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.weight_cot

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.saturated_d' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.saturated_d

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.saturated_d.{u_1} {R : Type u_1} [Ring R] [Algebra ℝ R] {φ : R →ₗ[ℝ] ℝ}
  {S : Submodule ℝ R} {x : ℕ → R} (m : ℕ) (hx : ∀ (j : ℕ), x j ∈ S) (hpos : ∀ v ∈ S, 0 ≤ (φ : R → ℝ) (v * v))
  (hfaith : ∀ v ∈ S, (φ : R → ℝ) (v * v) = 0 → v = 0)
  (heq :
    (φ : R → ℝ) (ObeliskV6.Analysis.Games.SignedCycleN.cyc m x) =
      2 * Real.cos (Real.pi / ((↑m : ℝ) + 2)) * ∑ j ∈ Finset.range (m + 2), (φ : R → ℝ) (x j * x j))
  (j : ℕ) :
  j < m + 1 →
    ObeliskV6.Analysis.Games.SignedCycleN.d x m j =
      (ObeliskV6.Analysis.Games.SignedCycleN.s m 0 ^ 2 /
          (ObeliskV6.Analysis.Games.SignedCycleN.s m j * ObeliskV6.Analysis.Games.SignedCycleN.s m (j + 1))) •
        ObeliskV6.Analysis.Games.SignedCycleN.D x m
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.saturated_d

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.saturated_form' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.saturated_form

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.saturated_form.{u_1} {R : Type u_1} [Ring R] [Algebra ℝ R] {φ : R →ₗ[ℝ] ℝ}
  {S : Submodule ℝ R} {x : ℕ → R} (m : ℕ) (hx : ∀ (j : ℕ), x j ∈ S) (hpos : ∀ v ∈ S, 0 ≤ (φ : R → ℝ) (v * v))
  (hfaith : ∀ v ∈ S, (φ : R → ℝ) (v * v) = 0 → v = 0)
  (heq :
    (φ : R → ℝ) (ObeliskV6.Analysis.Games.SignedCycleN.cyc m x) =
      2 * Real.cos (Real.pi / ((↑m : ℝ) + 2)) * ∑ j ∈ Finset.range (m + 2), (φ : R → ℝ) (x j * x j)) :
  ∃ (P : R) (Q : R),
    ∀ j ≤ m + 1,
      x j =
        Real.sin (ObeliskV6.Analysis.Games.SignedCycleN.ang m j) • P +
          Real.cos (ObeliskV6.Analysis.Games.SignedCycleN.ang m j) • Q
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.saturated_form

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.saturated_rigid' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.saturated_rigid

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.saturated_rigid.{u_1} {R : Type u_1} [Ring R] [Algebra ℝ R] {φ : R →ₗ[ℝ] ℝ}
  {S : Submodule ℝ R} {x : ℕ → R} (m : ℕ) (hm : 1 ≤ m) (hx : ∀ (j : ℕ), x j ∈ S)
  (hpos : ∀ v ∈ S, 0 ≤ (φ : R → ℝ) (v * v)) (hfaith : ∀ v ∈ S, (φ : R → ℝ) (v * v) = 0 → v = 0)
  (hU : ∀ (j : ℕ), x j * x j = 1)
  (heq :
    (φ : R → ℝ) (ObeliskV6.Analysis.Games.SignedCycleN.cyc m x) =
      2 * Real.cos (Real.pi / ((↑m : ℝ) + 2)) * ∑ j ∈ Finset.range (m + 2), (φ : R → ℝ) (x j * x j)) :
  ∃ (P : R) (Q : R),
    P * P = 1 ∧
      Q * Q = 1 ∧
        P * Q + Q * P = 0 ∧
          ∀ j ≤ m + 1,
            x j =
              Real.sin (ObeliskV6.Analysis.Games.SignedCycleN.ang m j) • P +
                Real.cos (ObeliskV6.Analysis.Games.SignedCycleN.ang m j) • Q
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.saturated_rigid

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.saturated_pairs' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.saturated_pairs

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.saturated_pairs.{u_1} {R : Type u_1} [Ring R] [Algebra ℝ R] {φ : R →ₗ[ℝ] ℝ}
  {S : Submodule ℝ R} {x : ℕ → R} (m : ℕ) (hm : 1 ≤ m) (hx : ∀ (j : ℕ), x j ∈ S)
  (hpos : ∀ v ∈ S, 0 ≤ (φ : R → ℝ) (v * v)) (hfaith : ∀ v ∈ S, (φ : R → ℝ) (v * v) = 0 → v = 0)
  (hU : ∀ (j : ℕ), x j * x j = 1)
  (heq :
    (φ : R → ℝ) (ObeliskV6.Analysis.Games.SignedCycleN.cyc m x) =
      2 * Real.cos (Real.pi / ((↑m : ℝ) + 2)) * ∑ j ∈ Finset.range (m + 2), (φ : R → ℝ) (x j * x j))
  (j k : ℕ) (hj : j ≤ m + 1) (hk : k ≤ m + 1) :
  x j * x k + x k * x j = (2 * Real.cos (((↑j : ℝ) - (↑k : ℝ)) * (Real.pi / ((↑m : ℝ) + 2)))) • 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.saturated_pairs

/--
info: 'ObeliskV6.Analysis.Games.SignedCycleN.saturated_pairs_matrix' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.SignedCycleN.saturated_pairs_matrix

/--
info: ObeliskV6.Analysis.Games.SignedCycleN.saturated_pairs_matrix.{u_2} {ι : Type u_2} [Fintype ι] [DecidableEq ι] (m : ℕ)
  (hm : 1 ≤ m) {ρ : Matrix ι ι ℝ} (hρ : ρ.PosDef) (htr : ρ.trace = 1) (U : ℕ → Matrix ι ι ℝ)
  (hs : ∀ (j : ℕ), (U j).transpose = U j) (hU : ∀ (j : ℕ), U j * U j = 1)
  (heq :
    (ρ * ObeliskV6.Analysis.Games.SignedCycleN.cyc m U).trace / 2 =
      ((↑m : ℝ) + 2) * Real.cos (Real.pi / ((↑m : ℝ) + 2)))
  (j k : ℕ) (hj : j ≤ m + 1) (hk : k ≤ m + 1) :
  U j * U k + U k * U j = (2 * Real.cos (((↑j : ℝ) - (↑k : ℝ)) * (Real.pi / ((↑m : ℝ) + 2)))) • 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.SignedCycleN.saturated_pairs_matrix
