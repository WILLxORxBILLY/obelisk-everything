import ObeliskV6.Analysis.Games.OperationalTransgression

/-! # Guard entries for `ObeliskV6.Analysis.Games.OperationalTransgression`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Games.OperationalTransgression — `ObeliskV6/Analysis/Games/OperationalTransgression.lean` -/

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCocycle3.inv_unit_mod' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCocycle3.inv_unit_mod

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCocycle3.inv_unit_mod {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (a b d : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) : (c.ω a b d)⁻¹ * star (c.ω a b d)⁻¹ = 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCocycle3.inv_unit_mod

/--
info: def ObeliskV6.Analysis.Games.OperationalTransgression.sQuad : {n : ℕ} →
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n →
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n →
      ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n → ℂ :=
fun {n : ℕ} (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
    (g x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) =>
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.gamma c g g x *
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.alpha c g x x
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.OperationalTransgression.sQuad

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.B_unit_mod' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.B_unit_mod

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.B_unit_mod {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y *
      star (ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y) =
    1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.B_unit_mod

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.alpha_zero_flux' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.alpha_zero_flux

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.alpha_zero_flux {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.alpha c 0 x y = 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.alpha_zero_flux

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.alpha_zero_left' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.alpha_zero_left

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.alpha_zero_left {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.alpha c g 0 y = 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.alpha_zero_left

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.alpha_zero_right' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.alpha_zero_right

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.alpha_zero_right {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.alpha c g x 0 = 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.alpha_zero_right

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.gamma_zero_left' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.gamma_zero_left

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.gamma_zero_left {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (h x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.gamma c 0 h x = 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.gamma_zero_left

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.gamma_zero_mid' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.gamma_zero_mid

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.gamma_zero_mid {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.gamma c g 0 x = 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.gamma_zero_mid

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_sq_one' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_sq_one

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_sq_one {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.OperationalTransgression.sQuad c g x ^ 2 = 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_sq_one

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_ne_zero' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_ne_zero

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_ne_zero {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.OperationalTransgression.sQuad c g x ≠ 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_ne_zero

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_inv' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_inv

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_inv {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  (ObeliskV6.Analysis.Games.OperationalTransgression.sQuad c g x)⁻¹ =
    ObeliskV6.Analysis.Games.OperationalTransgression.sQuad c g x
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_inv

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_quadratic_refinement' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_quadratic_refinement

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_quadratic_refinement {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.OperationalTransgression.sQuad c g x *
        ObeliskV6.Analysis.Games.OperationalTransgression.sQuad c g y *
      ObeliskV6.Analysis.Games.OperationalTransgression.sQuad c g (x + y) =
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_quadratic_refinement

/--
info: structure ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2 (n : ℕ) : Type
number of parameters: 1
fields:
  ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2.β : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2
        n →
      ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n → ℂ
  ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2.unit_mod : ∀
      (x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n), self.β x y * star (self.β x y) = 1
  ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2.norm_left : ∀
      (y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n), self.β 0 y = 1
  ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2.norm_right : ∀
      (x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n), self.β x 0 = 1
constructor:
  ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2.mk {n : ℕ}
    (β :
      ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n →
        ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n → ℂ)
    (unit_mod : ∀ (x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n), β x y * star (β x y) = 1)
    (norm_left : ∀ (y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n), β 0 y = 1)
    (norm_right : ∀ (x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n), β x 0 = 1) :
    ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2 n
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2.β_ne_zero' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2.β_ne_zero

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2.β_ne_zero {n : ℕ}
  (b : ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2 n)
  (x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) : b.β x y ≠ 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2.β_ne_zero

/--
info: def ObeliskV6.Analysis.Games.OperationalTransgression.coboundary3 : {n : ℕ} →
  ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2 n →
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n →
      ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n →
        ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n → ℂ :=
fun {n : ℕ} (b : ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2 n)
    (x y z : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) =>
  b.β y z * b.β x (y + z) * (b.β (x + y) z)⁻¹ * (b.β x y)⁻¹
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.OperationalTransgression.coboundary3

/--
info: def ObeliskV6.Analysis.Games.OperationalTransgression.mulCoboundary : {n : ℕ} →
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n →
    ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2 n →
      ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n :=
fun {n : ℕ} (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
    (b : ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2 n) =>
  {
    ω := fun (x y z : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) =>
      c.ω x y z * ObeliskV6.Analysis.Games.OperationalTransgression.coboundary3 b x y z,
    unit_mod := ⋯, cocycle := ⋯, norm_left := ⋯, norm_mid := ⋯, norm_right := ⋯ }
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.OperationalTransgression.mulCoboundary

/--
info: def ObeliskV6.Analysis.Games.OperationalTransgression.gaugeEta : {n : ℕ} →
  ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2 n →
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n →
      ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n → ℂ :=
fun {n : ℕ} (b : ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2 n)
    (g x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) =>
  b.β x g * (b.β g x)⁻¹
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.OperationalTransgression.gaugeEta

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.alpha_gauge' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.alpha_gauge

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.alpha_gauge {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (b : ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2 n)
  (g x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.alpha
      (ObeliskV6.Analysis.Games.OperationalTransgression.mulCoboundary c b) g x y =
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.alpha c g x y *
          ObeliskV6.Analysis.Games.OperationalTransgression.gaugeEta b g x *
        ObeliskV6.Analysis.Games.OperationalTransgression.gaugeEta b g y *
      (ObeliskV6.Analysis.Games.OperationalTransgression.gaugeEta b g (x + y))⁻¹
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.alpha_gauge

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.B_gauge_invariant' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.B_gauge_invariant

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.B_gauge_invariant {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (b : ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2 n)
  (g x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B (ObeliskV6.Analysis.Games.OperationalTransgression.mulCoboundary c b)
      g x y =
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.B_gauge_invariant

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.theta_sq_gauge_invariant' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.theta_sq_gauge_invariant

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.theta_sq_gauge_invariant {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (b : ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2 n)
  (g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.alpha
      (ObeliskV6.Analysis.Games.OperationalTransgression.mulCoboundary c b) g g g =
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.alpha c g g g
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.theta_sq_gauge_invariant

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_gauge_invariant' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_gauge_invariant

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_gauge_invariant {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (b : ObeliskV6.Analysis.Games.OperationalTransgression.NormalizedCochain2 n)
  (g x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.OperationalTransgression.sQuad
      (ObeliskV6.Analysis.Games.OperationalTransgression.mulCoboundary c b) g x =
    ObeliskV6.Analysis.Games.OperationalTransgression.sQuad c g x
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.sQuad_gauge_invariant

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.irred_ribbon_twist' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.irred_ribbon_twist

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.irred_ribbon_twist {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  {g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n} {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (ρ : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ProjRep c g ι)
  (hIrr : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.IsIrreducible c ρ) :
  ∃ (θ : ℂ), θ * star θ = 1 ∧ θ ^ 2 = ObeliskV6.Analysis.Games.MixedFluxMultiplicity.alpha c g g g ∧ ρ.U g = θ • 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.irred_ribbon_twist

/--
info: def ObeliskV6.Analysis.Games.OperationalTransgression.dualRep : {n : ℕ} →
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n) →
    {g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n} →
      {ι : Type} →
        [inst : Fintype ι] →
          [inst_1 : DecidableEq ι] →
            [inst_2 : Nonempty ι] →
              ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ProjRep c g ι →
                ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ProjRep c g ι :=
fun {n : ℕ} (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
    {g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n} {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (ρ : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ProjRep c g ι) =>
  {
    U := fun (x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) =>
      (ObeliskV6.Analysis.Games.MixedFluxMultiplicity.gamma c g g x)⁻¹ • (ρ.U x).map star,
    unitary := ⋯, one_law := ⋯, mul_law := ⋯ }
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.OperationalTransgression.dualRep

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.dualRep_isIrreducible' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.dualRep_isIrreducible

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.dualRep_isIrreducible {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  {g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n} {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (ρ : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ProjRep c g ι)
  (hIrr : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.IsIrreducible c ρ) :
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.IsIrreducible c
    (ObeliskV6.Analysis.Games.OperationalTransgression.dualRep c ρ)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.dualRep_isIrreducible

/--
info: def ObeliskV6.Analysis.Games.OperationalTransgression.vacVec : (ι : Type) → [Fintype ι] → [DecidableEq ι] → ι × ι → ℂ :=
fun (ι : Type) [Fintype ι] [DecidableEq ι] (p : ι × ι) => if p.1 = p.2 then (↑(1 / √(↑(Fintype.card ι) : ℝ)) : ℂ) else 0
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.OperationalTransgression.vacVec

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.vacVec_norm_sq' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.vacVec_norm_sq

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.vacVec_norm_sq (ι : Type) [Fintype ι] [DecidableEq ι] [Nonempty ι] :
  ∑ p : ι × ι,
      ObeliskV6.Analysis.Games.OperationalTransgression.vacVec ι p *
        star (ObeliskV6.Analysis.Games.OperationalTransgression.vacVec ι p) =
    1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.vacVec_norm_sq

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.vacVec_invariant' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.vacVec_invariant

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.vacVec_invariant {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  {g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n} {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (ρ : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ProjRep c g ι)
  (x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ((ObeliskV6.Analysis.Games.MixedFluxMultiplicity.tensorRep c ρ
              (ObeliskV6.Analysis.Games.OperationalTransgression.dualRep c ρ)).U
          x).mulVec
      (ObeliskV6.Analysis.Games.OperationalTransgression.vacVec ι) =
    ObeliskV6.Analysis.Games.OperationalTransgression.vacVec ι
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.vacVec_invariant

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.vacVec_invariant_left' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.vacVec_invariant_left

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.vacVec_invariant_left {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  {g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n} {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  (ρ : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ProjRep c g ι)
  (x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ((ObeliskV6.Analysis.Games.MixedFluxMultiplicity.tensorRep c
              (ObeliskV6.Analysis.Games.OperationalTransgression.dualRep c ρ) ρ).U
          x).mulVec
      (ObeliskV6.Analysis.Games.OperationalTransgression.vacVec ι) =
    ObeliskV6.Analysis.Games.OperationalTransgression.vacVec ι
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.vacVec_invariant_left

/--
info: def ObeliskV6.Analysis.Games.OperationalTransgression.braidMatrix : {n : ℕ} →
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n) →
    {g₁ : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n} →
      {g₂ : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n} →
        {ι₁ ι₂ : Type} →
          [Fintype ι₁] →
            [DecidableEq ι₁] →
              [Nonempty ι₁] →
                [inst : Fintype ι₂] →
                  [inst_1 : DecidableEq ι₂] →
                    [inst_2 : Nonempty ι₂] →
                      ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ProjRep c g₂ ι₂ → Matrix (ι₂ × ι₁) (ι₁ × ι₂) ℂ :=
fun {n : ℕ} (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
    {g₁ g₂ : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n} {ι₁ ι₂ : Type} [Fintype ι₁] [DecidableEq ι₁]
    [Nonempty ι₁] [Fintype ι₂] [DecidableEq ι₂] [Nonempty ι₂]
    (ρ₂ : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ProjRep c g₂ ι₂) =>
  (Matrix.of : (ι₂ × ι₁ → ι₁ × ι₂ → ℂ) → Matrix (ι₂ × ι₁) (ι₁ × ι₂) ℂ) fun (p : ι₂ × ι₁) (q : ι₁ × ι₂) =>
    if p.2 = q.1 then ρ₂.U g₁ p.1 q.2 else 0
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.OperationalTransgression.braidMatrix

/--
info: def ObeliskV6.Analysis.Games.OperationalTransgression.swapMatrix : (ι₁ ι₂ : Type) →
  [Fintype ι₁] → [DecidableEq ι₁] → [Fintype ι₂] → [DecidableEq ι₂] → Matrix (ι₂ × ι₁) (ι₁ × ι₂) ℂ :=
fun (ι₁ ι₂ : Type) [Fintype ι₁] [DecidableEq ι₁] [Fintype ι₂] [DecidableEq ι₂] =>
  (Matrix.of : (ι₂ × ι₁ → ι₁ × ι₂ → ℂ) → Matrix (ι₂ × ι₁) (ι₁ × ι₂) ℂ) fun (p : ι₂ × ι₁) (q : ι₁ × ι₂) =>
    if p.2 = q.1 ∧ p.1 = q.2 then 1 else 0
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.OperationalTransgression.swapMatrix

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.sameFlux_braid_eq_smul_swap' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.sameFlux_braid_eq_smul_swap

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.sameFlux_braid_eq_smul_swap {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  {g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n} {ι₁ ι₂ : Type} [Fintype ι₁] [DecidableEq ι₁]
  [Nonempty ι₁] [Fintype ι₂] [DecidableEq ι₂] [Nonempty ι₂]
  (ρ₂ : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ProjRep c g ι₂)
  (hIrr₂ : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.IsIrreducible c ρ₂) :
  ∃ (θ₂ : ℂ),
    θ₂ * star θ₂ = 1 ∧
      ObeliskV6.Analysis.Games.OperationalTransgression.braidMatrix c ρ₂ =
        θ₂ • ObeliskV6.Analysis.Games.OperationalTransgression.swapMatrix ι₁ ι₂
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.sameFlux_braid_eq_smul_swap

/--
info: def ObeliskV6.Analysis.Games.OperationalTransgression.bForm : {n : ℕ} →
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n →
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n →
      ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n →
        ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n → ZMod 2 :=
fun {n : ℕ} (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
    (g x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) =>
  if ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y = 1 then 0 else 1
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.OperationalTransgression.bForm

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.B_eq_one_or_neg_one' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.B_eq_one_or_neg_one

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.B_eq_one_or_neg_one {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y = 1 ∨
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y = -1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.B_eq_one_or_neg_one

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.bForm_eq_zero_iff' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.bForm_eq_zero_iff

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.bForm_eq_zero_iff {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.OperationalTransgression.bForm c g x y = 0 ↔
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y = 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.bForm_eq_zero_iff

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.bForm_eq_one_iff' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.bForm_eq_one_iff

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.bForm_eq_one_iff {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.OperationalTransgression.bForm c g x y = 1 ↔
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y = -1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.bForm_eq_one_iff

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.bForm_add_right' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.bForm_add_right

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.bForm_add_right {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x y z : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.OperationalTransgression.bForm c g x (y + z) =
    ObeliskV6.Analysis.Games.OperationalTransgression.bForm c g x y +
      ObeliskV6.Analysis.Games.OperationalTransgression.bForm c g x z
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.bForm_add_right

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.bForm_add_left' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.bForm_add_left

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.bForm_add_left {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x y z : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.OperationalTransgression.bForm c g (x + y) z =
    ObeliskV6.Analysis.Games.OperationalTransgression.bForm c g x z +
      ObeliskV6.Analysis.Games.OperationalTransgression.bForm c g y z
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.bForm_add_left

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.bForm_self' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.bForm_self

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.bForm_self {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.OperationalTransgression.bForm c g x x = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.bForm_self

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.bForm_symm' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.bForm_symm

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.bForm_symm {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.OperationalTransgression.bForm c g x y =
    ObeliskV6.Analysis.Games.OperationalTransgression.bForm c g y x
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.bForm_symm

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.bForm_zero_right' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.bForm_zero_right

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.bForm_zero_right {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ObeliskV6.Analysis.Games.OperationalTransgression.bForm c g x 0 = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.bForm_zero_right

/--
info: def ObeliskV6.Analysis.Games.OperationalTransgression.unitSqrt : ℂ → ℂ :=
fun (z : ℂ) => Complex.exp ((↑(z.arg / 2) : ℂ) * Complex.I)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.OperationalTransgression.unitSqrt

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.unitSqrt_sq' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.unitSqrt_sq

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.unitSqrt_sq {z : ℂ} (hz : z * star z = 1) :
  ObeliskV6.Analysis.Games.OperationalTransgression.unitSqrt z ^ 2 = z
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.unitSqrt_sq

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.unitSqrt_unit_mod' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.unitSqrt_unit_mod

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.unitSqrt_unit_mod (z : ℂ) :
  ObeliskV6.Analysis.Games.OperationalTransgression.unitSqrt z *
      star (ObeliskV6.Analysis.Games.OperationalTransgression.unitSqrt z) =
    1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.unitSqrt_unit_mod

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.exists_symm_coboundary' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.exists_symm_coboundary

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.exists_symm_coboundary (n : ℕ)
  (ν :
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n →
      ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n → ℂ) :
  (∀ (x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n), ν x y * star (ν x y) = 1) →
    (∀ (x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n), ν x y = ν y x) →
      (∀ (x y z : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n),
          ν y z * ν x (y + z) = ν (x + y) z * ν x y) →
        (∀ (y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n), ν 0 y = 1) →
          (∀ (x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n), ν x 0 = 1) →
            ∃ (f : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n → ℂ),
              (∀ (x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n), f x * star (f x) = 1) ∧
                f 0 = 1 ∧
                  ∀ (x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n), ν x y = f x * f y * (f (x + y))⁻¹
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.exists_symm_coboundary

/--
info: def ObeliskV6.Analysis.Games.OperationalTransgression.pauliX : Matrix Bool Bool ℂ :=
(Matrix.of : (Bool → Bool → ℂ) → Matrix Bool Bool ℂ) fun (i j : Bool) => if i = j then 0 else 1
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.OperationalTransgression.pauliX

/--
info: def ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ : Matrix Bool Bool ℂ :=
(Matrix.of : (Bool → Bool → ℂ) → Matrix Bool Bool ℂ) fun (i j : Bool) => if i = j then if i = true then -1 else 1 else 0
-/
#guard_msgs in
#print ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.pauliX_unitary' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.pauliX_unitary

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.pauliX_unitary :
  ObeliskV6.Analysis.Games.OperationalTransgression.pauliX *
      ObeliskV6.Analysis.Games.OperationalTransgression.pauliX.conjTranspose =
    1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.pauliX_unitary

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ_unitary' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ_unitary

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ_unitary :
  ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ *
      ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ.conjTranspose =
    1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ_unitary

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.pauliX_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.pauliX_sq

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.pauliX_sq :
  ObeliskV6.Analysis.Games.OperationalTransgression.pauliX * ObeliskV6.Analysis.Games.OperationalTransgression.pauliX =
    1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.pauliX_sq

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ_sq

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ_sq :
  ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ * ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ =
    1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ_sq

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.pauliX_mul_pauliZ' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.pauliX_mul_pauliZ

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.pauliX_mul_pauliZ :
  ObeliskV6.Analysis.Games.OperationalTransgression.pauliX * ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ =
    -1 •
      (ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ *
        ObeliskV6.Analysis.Games.OperationalTransgression.pauliX)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.pauliX_mul_pauliZ

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.pauli_irred' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.pauli_irred

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.pauli_irred (M : Matrix Bool Bool ℂ)
  (hX :
    M * ObeliskV6.Analysis.Games.OperationalTransgression.pauliX =
      ObeliskV6.Analysis.Games.OperationalTransgression.pauliX * M)
  (hZ :
    M * ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ =
      ObeliskV6.Analysis.Games.OperationalTransgression.pauliZ * M) :
  ∃ (lam : ℂ), M = lam • 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.pauli_irred

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.exists_irred_on_subspace' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.exists_irred_on_subspace

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.exists_irred_on_subspace {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) (d : ℕ)
  (V : Submodule (ZMod 2) (ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n)) :
  Module.finrank (ZMod 2) ↥V = d →
    ∃ (ι : Type) (x : Fintype ι) (x_1 : DecidableEq ι) (_ : Nonempty ι) (μ :
      ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n →
        ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n → ℂ)
      (U : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n → Matrix ι ι ℂ),
      (∀ (x y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n), μ x y * star (μ x y) = 1) ∧
        (∀ (y : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n), μ 0 y = 1) ∧
          (∀ (x : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n), μ x 0 = 1) ∧
            (∀ x ∈ V, ∀ y ∈ V, ∀ z ∈ V, μ y z * μ x (y + z) = μ (x + y) z * μ x y) ∧
              (∀ x ∈ V, ∀ y ∈ V, μ x y * (μ y x)⁻¹ = ObeliskV6.Analysis.Games.MixedFluxMultiplicity.B c g x y) ∧
                (∀ (x_3 : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n),
                    U x_3 * (U x_3).conjTranspose = 1) ∧
                  U 0 = 1 ∧
                    (∀ x_3 ∈ V, ∀ y ∈ V, U x_3 * U y = μ x_3 y • U (x_3 + y)) ∧
                      ∀ (M : Matrix ι ι ℂ), (∀ x_3 ∈ V, M * U x_3 = U x_3 * M) → ∃ (lam : ℂ), M = lam • 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.exists_irred_on_subspace

/--
info: 'ObeliskV6.Analysis.Games.OperationalTransgression.exists_irred_projRep' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Games.OperationalTransgression.exists_irred_projRep

/--
info: ObeliskV6.Analysis.Games.OperationalTransgression.exists_irred_projRep {n : ℕ}
  (c : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.NormalizedCocycle3 n)
  (g : ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ElemAb2 n) :
  ∃ (ι : Type) (x : Fintype ι) (x_1 : DecidableEq ι) (x_2 : Nonempty ι) (ρ :
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.ProjRep c g ι),
    ObeliskV6.Analysis.Games.MixedFluxMultiplicity.IsIrreducible c ρ
-/
#guard_msgs in
#check ObeliskV6.Analysis.Games.OperationalTransgression.exists_irred_projRep
