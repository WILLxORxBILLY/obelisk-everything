import ObeliskV6.Analysis.Information.MemoryDuality

/-! # Guard entries for `ObeliskV6.Analysis.Information.MemoryDuality`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Information.MemoryDuality — `ObeliskV6/Analysis/Information/MemoryDuality.lean` -/

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.gordan' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.gordan

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.gordan.{u_1, u_2} {V : Type u_1} {ι : Type u_2} [AddCommGroup V]
  [Module ℝ V] [Fintype ι] (f : ι → V →ₗ[ℝ] ℝ) :
  (∃ (d : V), ∀ (i : ι), 0 < (f i : V → ℝ) d) ∨
    ∃ (y : ι → ℝ), (∀ (i : ι), 0 ≤ y i) ∧ 0 < ∑ i : ι, y i ∧ ∀ (d : V), ∑ i : ι, y i * (f i : V → ℝ) d = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.gordan

/--
info: def ObeliskV6.Analysis.Information.MemoryDuality.cr : ℂ → ℂ → ℝ :=
fun (z w : ℂ) => z.re * w.im - z.im * w.re
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.MemoryDuality.cr

/--
info: @[reducible] def ObeliskV6.Analysis.Information.MemoryDuality.Contact.{u_2} : ℕ → Type u_2 → Type (max u_2 0) :=
fun (k : ℕ) (ι : Type u_2) => ι × ZMod k × ZMod k
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.MemoryDuality.Contact

/--
info: def ObeliskV6.Analysis.Information.MemoryDuality.G.{u_1} : {k : ℕ} →
  {ι : Type u_1} → (ι → ℂ →ₗ[ℝ] ℂ) → (ZMod k → ℂ) → ℝ → ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι → ℝ :=
fun {k : ℕ} {ι : Type u_1} (σ : ι → ℂ →ₗ[ℝ] ℂ) (v : ZMod k → ℂ) (a : ℝ)
    (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι) =>
  ObeliskV6.Analysis.Information.MemoryDuality.cr (v (c.2.2 + 1) - v c.2.2) (a • (σ c.1 : ℂ → ℂ) (v c.2.1) - v c.2.2)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.MemoryDuality.G

/--
info: def ObeliskV6.Analysis.Information.MemoryDuality.Feasible.{u_1} : {k : ℕ} →
  {ι : Type u_1} → (ι → ℂ →ₗ[ℝ] ℂ) → (ZMod k → ℂ) → ℝ → Prop :=
fun {k : ℕ} {ι : Type u_1} (σ : ι → ℂ →ₗ[ℝ] ℂ) (v : ZMod k → ℂ) (a : ℝ) =>
  ∀ (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι),
    0 ≤ ObeliskV6.Analysis.Information.MemoryDuality.G σ v a c
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.MemoryDuality.Feasible

/--
info: def ObeliskV6.Analysis.Information.MemoryDuality.IsLocalMaxA.{u_1} : {k : ℕ} →
  {ι : Type u_1} → (ι → ℂ →ₗ[ℝ] ℂ) → (ZMod k → ℂ) → ℝ → Prop :=
fun {k : ℕ} {ι : Type u_1} (σ : ι → ℂ →ₗ[ℝ] ℂ) (v : ZMod k → ℂ) (a : ℝ) =>
  ObeliskV6.Analysis.Information.MemoryDuality.Feasible σ v a ∧
    ∀ᶠ (p : (ZMod k → ℂ) × ℝ) in nhds (v, a), ObeliskV6.Analysis.Information.MemoryDuality.Feasible σ p.1 p.2 → p.2 ≤ a
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.MemoryDuality.IsLocalMaxA

/--
info: def ObeliskV6.Analysis.Information.MemoryDuality.DG.{u_1} : {k : ℕ} →
  {ι : Type u_1} →
    (ι → ℂ →ₗ[ℝ] ℂ) →
      (ZMod k → ℂ) → ℝ → ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι → (ZMod k → ℂ) → ℝ → ℝ :=
fun {k : ℕ} {ι : Type u_1} (σ : ι → ℂ →ₗ[ℝ] ℂ) (v : ZMod k → ℂ) (a : ℝ)
    (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι) (u : ZMod k → ℂ) (b : ℝ) =>
  ObeliskV6.Analysis.Information.MemoryDuality.cr (v (c.2.2 + 1) - v c.2.2)
      (b • (σ c.1 : ℂ → ℂ) (v c.2.1) + a • (σ c.1 : ℂ → ℂ) (u c.2.1) - u c.2.2) +
    ObeliskV6.Analysis.Information.MemoryDuality.cr (u (c.2.2 + 1) - u c.2.2) (a • (σ c.1 : ℂ → ℂ) (v c.2.1) - v c.2.2)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.MemoryDuality.DG

/--
info: def ObeliskV6.Analysis.Information.MemoryDuality.DGL.{u_1} : {k : ℕ} →
  {ι : Type u_1} →
    (ι → ℂ →ₗ[ℝ] ℂ) →
      (ZMod k → ℂ) → ℝ → ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι → (ZMod k → ℂ) × ℝ →ₗ[ℝ] ℝ :=
fun {k : ℕ} {ι : Type u_1} (σ : ι → ℂ →ₗ[ℝ] ℂ) (v : ZMod k → ℂ) (a : ℝ)
    (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι) =>
  { toFun := fun (p : (ZMod k → ℂ) × ℝ) => ObeliskV6.Analysis.Information.MemoryDuality.DG σ v a c p.1 p.2,
    map_add' := ⋯, map_smul' := ⋯ }
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.MemoryDuality.DGL

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.G_line' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.G_line

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.G_line.{u_1} {k : ℕ} {ι : Type u_1} (σ : ι → ℂ →ₗ[ℝ] ℂ) (v u : ZMod k → ℂ)
  (a b t : ℝ) (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι) :
  ObeliskV6.Analysis.Information.MemoryDuality.G σ (v + t • u) (a + t * b) c =
    ObeliskV6.Analysis.Information.MemoryDuality.G σ v a c +
          t * ObeliskV6.Analysis.Information.MemoryDuality.DG σ v a c u b +
        t ^ 2 *
          (ObeliskV6.Analysis.Information.MemoryDuality.cr (v (c.2.2 + 1) - v c.2.2) (b • (σ c.1 : ℂ → ℂ) (u c.2.1)) +
            ObeliskV6.Analysis.Information.MemoryDuality.cr (u (c.2.2 + 1) - u c.2.2)
              (b • (σ c.1 : ℂ → ℂ) (v c.2.1) + a • (σ c.1 : ℂ → ℂ) (u c.2.1) - u c.2.2)) +
      t ^ 3 * ObeliskV6.Analysis.Information.MemoryDuality.cr (u (c.2.2 + 1) - u c.2.2) (b • (σ c.1 : ℂ → ℂ) (u c.2.1))
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.G_line

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.cubic_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.cubic_pos

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.cubic_pos (c0 c1 c2 c3 : ℝ) (h0 : 0 ≤ c0) (h : 0 < c0 ∨ 0 < c1) :
  ∀ᶠ (t : ℝ) in nhdsWithin 0 (Set.Ioi 0), 0 < c0 + t * c1 + t ^ 2 * c2 + t ^ 3 * c3
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.cubic_pos

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.sum_dite_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.sum_dite_zero

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.sum_dite_zero.{u_2} {α : Type u_2} [Fintype α] (p : α → Prop)
  [DecidablePred p] (f : (a : α) → p a → ℝ) :
  (∑ c : α, if h : p c then f c h else 0) = ∑ c : { a : α // p a }, f (↑c : α) ⋯
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.sum_dite_zero

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.kkt' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.kkt

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.kkt.{u_1} {k : ℕ} {ι : Type u_1} [Fintype ι] [NeZero k] (σ : ι → ℂ →ₗ[ℝ] ℂ)
  (v : ZMod k → ℂ) (a : ℝ) (hmax : ObeliskV6.Analysis.Information.MemoryDuality.IsLocalMaxA σ v a) :
  ∃ (lam : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι → ℝ),
    (∀ (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι), 0 ≤ lam c) ∧
      (∀ (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι),
          lam c ≠ 0 → ObeliskV6.Analysis.Information.MemoryDuality.G σ v a c = 0) ∧
        0 < ∑ c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι, lam c ∧
          (∀ (u : ZMod k → ℂ),
              ∑ c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι,
                  lam c * ObeliskV6.Analysis.Information.MemoryDuality.DG σ v a c u 0 =
                0) ∧
            ∑ c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι,
                lam c * ObeliskV6.Analysis.Information.MemoryDuality.DG σ v a c 0 1 ≤
              0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.kkt

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.DG_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.DG_scale

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.DG_scale.{u_1} {k : ℕ} {ι : Type u_1} (σ : ι → ℂ →ₗ[ℝ] ℂ) (v : ZMod k → ℂ)
  (a : ℝ) (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι) (w : ZMod k → ℝ)
  (hc : ObeliskV6.Analysis.Information.MemoryDuality.G σ v a c = 0) :
  ObeliskV6.Analysis.Information.MemoryDuality.DG σ v a c (fun (i : ZMod k) => w i • v i) 0 =
    (ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (v (c.2.2 + 1)) -
            ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (a • (σ c.1 : ℂ → ℂ) (v c.2.1) - v c.2.2)) *
          w c.2.2 +
        ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (a • (σ c.1 : ℂ → ℂ) (v c.2.1) - v c.2.2) *
          w (c.2.2 + 1) -
      ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (v (c.2.2 + 1)) * w c.2.1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.DG_scale

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.flow' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.flow

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.flow.{u_1} {k : ℕ} {ι : Type u_1} (σ : ι → ℂ →ₗ[ℝ] ℂ) [Fintype ι]
  [NeZero k] (v : ZMod k → ℂ) (a : ℝ) (lam : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι → ℝ)
  (hsupp :
    ∀ (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι),
      lam c ≠ 0 → ObeliskV6.Analysis.Information.MemoryDuality.G σ v a c = 0)
  (hu :
    ∀ (u : ZMod k → ℂ),
      ∑ c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι,
          lam c * ObeliskV6.Analysis.Information.MemoryDuality.DG σ v a c u 0 =
        0)
  (w : ZMod k → ℝ) :
  ∑ c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι,
      lam c *
        ((ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (v (c.2.2 + 1)) -
                ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (a • (σ c.1 : ℂ → ℂ) (v c.2.1) - v c.2.2)) *
              w c.2.2 +
            ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (a • (σ c.1 : ℂ → ℂ) (v c.2.1) - v c.2.2) *
              w (c.2.2 + 1) -
          ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (v (c.2.2 + 1)) * w c.2.1) =
    0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.flow

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.segment_bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.segment_bounds

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.segment_bounds.{u_1} {k : ℕ} {ι : Type u_1} (σ : ι → ℂ →ₗ[ℝ] ℂ)
  (v : ZMod k → ℂ) (a : ℝ) (hF : ObeliskV6.Analysis.Information.MemoryDuality.Feasible σ v a)
  (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι)
  (hc : ObeliskV6.Analysis.Information.MemoryDuality.G σ v a c = 0)
  (hC : 0 < ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (v (c.2.2 + 1)))
  (hturn₁ :
    0 < ObeliskV6.Analysis.Information.MemoryDuality.cr (v (c.2.2 + 1) - v c.2.2) (v (c.2.2 + 1 + 1) - v (c.2.2 + 1)))
  (hturn₀ : 0 < ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2 - v (c.2.2 - 1)) (v (c.2.2 + 1) - v c.2.2)) :
  0 ≤ ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (a • (σ c.1 : ℂ → ℂ) (v c.2.1) - v c.2.2) ∧
    ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (a • (σ c.1 : ℂ → ℂ) (v c.2.1) - v c.2.2) ≤
      ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (v (c.2.2 + 1))
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.segment_bounds

/--
info: structure ObeliskV6.Analysis.Information.MemoryDuality.StrictCcw {k : ℕ} (v : ZMod k → ℂ) : Prop
number of parameters: 2
fields:
  ObeliskV6.Analysis.Information.MemoryDuality.StrictCcw.ccw : ∀ (l : ZMod k),
      0 < ObeliskV6.Analysis.Information.MemoryDuality.cr (v l) (v (l + 1))
  ObeliskV6.Analysis.Information.MemoryDuality.StrictCcw.turn : ∀ (l : ZMod k),
      0 < ObeliskV6.Analysis.Information.MemoryDuality.cr (v (l + 1) - v l) (v (l + 1 + 1) - v (l + 1))
constructor:
  ObeliskV6.Analysis.Information.MemoryDuality.StrictCcw.mk {k : ℕ} {v : ZMod k → ℂ}
    (ccw : ∀ (l : ZMod k), 0 < ObeliskV6.Analysis.Information.MemoryDuality.cr (v l) (v (l + 1)))
    (turn :
      ∀ (l : ZMod k),
        0 < ObeliskV6.Analysis.Information.MemoryDuality.cr (v (l + 1) - v l) (v (l + 1 + 1) - v (l + 1))) :
    ObeliskV6.Analysis.Information.MemoryDuality.StrictCcw v
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.MemoryDuality.StrictCcw

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.no_source' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.no_source

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.no_source.{u_1} {k : ℕ} {ι : Type u_1} [Fintype ι] [NeZero k]
  (σ : ι → ℂ →ₗ[ℝ] ℂ) (v : ZMod k → ℂ) (a : ℝ) (hF : ObeliskV6.Analysis.Information.MemoryDuality.Feasible σ v a)
  (hv : ObeliskV6.Analysis.Information.MemoryDuality.StrictCcw v)
  (lam : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι → ℝ)
  (hlam0 : ∀ (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι), 0 ≤ lam c)
  (hsupp :
    ∀ (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι),
      lam c ≠ 0 → ObeliskV6.Analysis.Information.MemoryDuality.G σ v a c = 0)
  (hu :
    ∀ (u : ZMod k → ℂ),
      ∑ c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι,
          lam c * ObeliskV6.Analysis.Information.MemoryDuality.DG σ v a c u 0 =
        0)
  (i : ZMod k) (hi : ∀ (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι), c.2.1 = i → lam c = 0)
  (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι) :
  (c.2.2 = i →
      lam c *
          (ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (v (c.2.2 + 1)) -
            ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (a • (σ c.1 : ℂ → ℂ) (v c.2.1) - v c.2.2)) =
        0) ∧
    (c.2.2 + 1 = i →
      lam c * ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (a • (σ c.1 : ℂ → ℂ) (v c.2.1) - v c.2.2) = 0)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.no_source

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.closed_support' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.closed_support

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.closed_support.{u_1} {k : ℕ} {ι : Type u_1} [Fintype ι] [NeZero k]
  (σ : ι → ℂ →ₗ[ℝ] ℂ) (v : ZMod k → ℂ) (a : ℝ) (hF : ObeliskV6.Analysis.Information.MemoryDuality.Feasible σ v a)
  (hv : ObeliskV6.Analysis.Information.MemoryDuality.StrictCcw v)
  (lam : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι → ℝ)
  (hlam0 : ∀ (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι), 0 ≤ lam c)
  (hsupp :
    ∀ (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι),
      lam c ≠ 0 → ObeliskV6.Analysis.Information.MemoryDuality.G σ v a c = 0)
  (hu :
    ∀ (u : ZMod k → ℂ),
      ∑ c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι,
          lam c * ObeliskV6.Analysis.Information.MemoryDuality.DG σ v a c u 0 =
        0)
  (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι) (hc : lam c ≠ 0)
  (hs0 : 0 < ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (a • (σ c.1 : ℂ → ℂ) (v c.2.1) - v c.2.2))
  (hs1 :
    ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (a • (σ c.1 : ℂ → ℂ) (v c.2.1) - v c.2.2) <
      ObeliskV6.Analysis.Information.MemoryDuality.cr (v c.2.2) (v (c.2.2 + 1))) :
  (∃ (c' : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι), c'.2.1 = c.2.2 ∧ lam c' ≠ 0) ∧
    ∃ (c' : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι), c'.2.1 = c.2.2 + 1 ∧ lam c' ≠ 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.closed_support

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.cr_eq_im' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.cr_eq_im

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.cr_eq_im (z w : ℂ) :
  ObeliskV6.Analysis.Information.MemoryDuality.cr z w = ((starRingEnd ℂ : ℂ → ℂ) z * w).im
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.cr_eq_im

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.abs_cr_le' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.abs_cr_le

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.abs_cr_le (z w : ℂ) :
  |ObeliskV6.Analysis.Information.MemoryDuality.cr z w| ≤ ‖z‖ * ‖w‖
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.abs_cr_le

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.translate' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.translate

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.translate.{u_1} {k : ℕ} {ι : Type u_1} [Fintype ι] [NeZero k]
  (σ : ι → ℂ →ₗ[ℝ] ℂ) (v : ZMod k → ℂ) (a : ℝ) (lam : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι → ℝ)
  (hu :
    ∀ (u : ZMod k → ℂ),
      ∑ c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι,
          lam c * ObeliskV6.Analysis.Information.MemoryDuality.DG σ v a c u 0 =
        0)
  (w : ℂ) :
  ∑ c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι,
      lam c * ObeliskV6.Analysis.Information.MemoryDuality.cr (v (c.2.2 + 1) - v c.2.2) (a • (σ c.1 : ℂ → ℂ) w - w) =
    0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.translate

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.not_one_edge' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.not_one_edge

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.not_one_edge.{u_1} {k : ℕ} {ι : Type u_1} [Fintype ι] [NeZero k]
  (σ : ι → ℂ →ₗ[ℝ] ℂ) (hiso : ∀ (g : ι) (z : ℂ), ‖(σ g : ℂ → ℂ) z‖ = ‖z‖) (v : ZMod k → ℂ) (a : ℝ) (ha0 : 0 ≤ a)
  (ha1 : a < 1) (lam : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι → ℝ)
  (hlam0 : ∀ (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι), 0 ≤ lam c)
  (hpos : 0 < ∑ c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι, lam c)
  (hu :
    ∀ (u : ZMod k → ℂ),
      ∑ c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι,
          lam c * ObeliskV6.Analysis.Information.MemoryDuality.DG σ v a c u 0 =
        0)
  (l₀ : ZMod k) (he : v (l₀ + 1) ≠ v l₀)
  (hone : ∀ (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι), lam c ≠ 0 → c.2.2 = l₀) : False
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.not_one_edge

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.homothety' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.homothety

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.homothety.{u_1} {k : ℕ} {ι : Type u_1} [Fintype ι] [NeZero k]
  (σ : ι → ℂ →ₗ[ℝ] ℂ) (v : ZMod k → ℂ) (a : ℝ) (lam : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι → ℝ)
  (hu :
    ∀ (u : ZMod k → ℂ),
      ∑ c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι,
          lam c * ObeliskV6.Analysis.Information.MemoryDuality.DG σ v a c u 0 =
        0)
  (i : ZMod k) :
  ∑ c : ObeliskV6.Analysis.Information.MemoryDuality.Contact k ι,
      lam c *
        (ObeliskV6.Analysis.Information.MemoryDuality.cr (v (c.2.2 + 1) - v c.2.2) (v i - v c.2.2) -
          ObeliskV6.Analysis.Information.MemoryDuality.G σ v a (c.1, i, c.2.2)) =
    0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.homothety

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.pt_far' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.pt_far

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.pt_far (e w X : ℂ)
  (h1 : ObeliskV6.Analysis.Information.MemoryDuality.cr e X = 0)
  (h2 : ObeliskV6.Analysis.Information.MemoryDuality.cr w X = ObeliskV6.Analysis.Information.MemoryDuality.cr w e)
  (hd : ObeliskV6.Analysis.Information.MemoryDuality.cr w e ≠ 0) : X = e
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.pt_far

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.pt_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.pt_zero

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.pt_zero (e w X : ℂ)
  (h1 : ObeliskV6.Analysis.Information.MemoryDuality.cr e X = 0)
  (h2 : ObeliskV6.Analysis.Information.MemoryDuality.cr w X = 0)
  (hd : ObeliskV6.Analysis.Information.MemoryDuality.cr w e ≠ 0) : X = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.pt_zero

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.split_translate' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.split_translate

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.split_translate.{u_1} {k : ℕ} {ι : Type u_1} (σ : ι → ℂ →ₗ[ℝ] ℂ)
  (v : ZMod k → ℂ) (a μ : ℝ) (g : ι) (l m n : ZMod k) :
  ObeliskV6.Analysis.Information.MemoryDuality.cr (v (l + 1) - v l)
      (a • (σ g : ℂ → ℂ) (v m - μ • v n) - (v m - μ • v n)) =
    ObeliskV6.Analysis.Information.MemoryDuality.G σ v a (g, m, l) -
        ObeliskV6.Analysis.Information.MemoryDuality.cr (v (l + 1) - v l) (v m - v l) -
      μ *
        (ObeliskV6.Analysis.Information.MemoryDuality.G σ v a (g, n, l) -
          ObeliskV6.Analysis.Information.MemoryDuality.cr (v (l + 1) - v l) (v n - v l))
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.split_translate

/--
info: 'ObeliskV6.Analysis.Information.MemoryDuality.triangle_no_free_vertex' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.MemoryDuality.triangle_no_free_vertex

/--
info: ObeliskV6.Analysis.Information.MemoryDuality.triangle_no_free_vertex.{u_1} {ι : Type u_1} [Fintype ι]
  (σ : ι → ℂ →ₗ[ℝ] ℂ) (hiso : ∀ (g : ι) (z : ℂ), ‖(σ g : ℂ → ℂ) z‖ = ‖z‖)
  (hinv : ∀ (g : ι) (z : ℂ), (σ g : ℂ → ℂ) ((σ g : ℂ → ℂ) z) = z) (v : ZMod 3 → ℂ) (a : ℝ) (ha0 : 0 ≤ a) (ha1 : a < 1)
  (hF : ObeliskV6.Analysis.Information.MemoryDuality.Feasible σ v a)
  (hv : ObeliskV6.Analysis.Information.MemoryDuality.StrictCcw v)
  (lam : ObeliskV6.Analysis.Information.MemoryDuality.Contact 3 ι → ℝ)
  (hlam0 : ∀ (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact 3 ι), 0 ≤ lam c)
  (hsupp :
    ∀ (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact 3 ι),
      lam c ≠ 0 → ObeliskV6.Analysis.Information.MemoryDuality.G σ v a c = 0)
  (hpos : 0 < ∑ c : ObeliskV6.Analysis.Information.MemoryDuality.Contact 3 ι, lam c)
  (hu :
    ∀ (u : ZMod 3 → ℂ),
      ∑ c : ObeliskV6.Analysis.Information.MemoryDuality.Contact 3 ι,
          lam c * ObeliskV6.Analysis.Information.MemoryDuality.DG σ v a c u 0 =
        0)
  (i : ZMod 3) : ∃ (c : ObeliskV6.Analysis.Information.MemoryDuality.Contact 3 ι), c.2.1 = i ∧ lam c ≠ 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.MemoryDuality.triangle_no_free_vertex
