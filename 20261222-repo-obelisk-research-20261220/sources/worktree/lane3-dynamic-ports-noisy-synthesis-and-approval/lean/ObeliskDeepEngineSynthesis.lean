import DynamicPortMediatedWitnessing
import NoisyUseSynthesisAndImpurityBounds
import StatefulApprovalAutomaton
import ObeliskAlgorithmForcedSynthesis

set_option autoImplicit false

namespace Lane3.ObeliskDeepEngine

/-!
# Breakthrough 6: Deep Obelisk Engine Synthesis (`science_transport`, `projective`, `science_pencil`, `science_ports`, `science_information`, & `Approval` Syntactic Monoids)

Kernelizes five Wave-2 discoveries obtained by forcibly driving the full 18-operation `obelisk-core`
and 84-tool `obelisk-local` algorithmic engines across Breakthrough Lane 3:

1. **Exact `SL₂(k)` Parallel-Transport Spinor Holonomy & `PGL₂(k)` 3-Reflection Golden-Ratio Dichotomy**
   (`science_transport` + `Projective.swift` + `T110`):
   - Around any 3-step common-port star loop `(p₀, q₁) → (p₀, q₂) → (p₀, q₃) → (p₀, q₁)`, Obelisk's
     parallel-transport holonomy `H_star` is identically `+I₂` (`tr = 2`, `det = 1`, `projectively_flat = true`).
   - Around any 3-step oriented triangle loop `(a, b) → (b, c) → (c, a) → (a, b)`, `H_tri` satisfies
     `tr(H_tri) = 0`, `det(H_tri) = 1`, and **`H_tri² = -I₂ ≠ +I₂`** (`quarter_turn = true`, exact spinor
     quarter-turn holonomy of order `4` in `SL₂(k)`), completely independent of projective port coordinates!
   - Under `obelisk-core`'s `projective` reflection composition `M = A₀ A₁ A₂` (`det = -1`),
     `2 * M.tr = cartanTriple A₀ A₁ A₂`: on every star `M² = +I₂` (the 6-step doubled star chain is
     the exact identity on `ℙ¹(k)`), whereas on every oriented triangle `M.tr = 4`, `M² = 4 M + I₂`,
     and over `ℚ` **`M` has ZERO rational fixed ports anywhere in `ℙ¹(ℚ)`** (`(μ - 2)² = 5` obstruction).

2. **`BM-012` Pencil Memory Invariant & Cross-Ratio Port-Alignment Factorization** (`science_pencil` × `Traceless2`):
   - Factorizes `sepDet A B = det(B - A)` and `bm012MemoryInv A B = ([A, B]).sq / det(B - A)` as
     `sepDet A B = 2(t - 1)` and `bm012MemoryInv A B = 2(t + 1)` (`t = ½ tr(AB)`), proving that on
     `agentTracelessOp`, `sepDet = 0 ↔` aligned shared port (`p₁ = p₂ ∨ q₁ = q₂`),
     `sepDet ≠ 0 ∧ bm012MemoryInv = 0 ↔` anti-aligned shared port (`p₁ = q₂ ∨ q₁ = p₂`), and
     `sepDet ≠ 0 ∧ bm012MemoryInv ≠ 0 ↔` 4 disjoint ports.

3. **Port Congestion & Replicator Game Pairwise-Graph Blindness** (`science_ports` × `T110`):
   - Proves the universal `m`-agent replicator half-mix theorem: uniform port share `x_i = 1/2` has
     `congestionField_i(1/2) = (deg(q_i) - deg(p_i)) / 8`, so `half_mix_rest = true ↔ ∀ i, deg(p_i) = deg(q_i)`.
   - Across all schedule times `t : ℕ` (identical `K₃` pairwise `Meet` graphs), `starSchedule t` has
     `congestionField = (-1/4, -1/4, -1/4)` and **`4` pure Nash equilibria**, whereas `triangleSchedule t`
     has `congestionField = (0, 0, 0)` and **`2` pure Nash equilibria**.

4. **Exact Pearson `χ²`–Impurity Conservation & Two-Sided Bayes Sandwich** (`science_information` × `NoisySynthesis`):
   - Proves that for every balanced `n`-tag stochastic record kernel (`∀ i, P(Q = i) = 1/n`, `∀ o, p(o) > 0`),
     `chiSquaredDivergence K Q + n * globalCrossImpurity K Q = n - 1`, bounding `0 ≤ χ² ≤ n - 1`,
     characterizing both `χ² = 0` (independence) and `χ² = n - 1` (`Bayes error = 0` / fiber constancy),
     and sandwiching `((n - 1) - χ²) / (2n) ≤ globalBayesError K Q ≤ ((n - 1) - χ²) / n`.

5. **`Approval` Syntactic Monoid Dichotomy (`4` Commutative vs `19` Non-Commutative Aperiodic Star-Free `T³ = T²`)**
   (`composition` + `memory_cut` × `StatefulApproval`):
   - Proves the pure state-transition monoid of `Comp10.Approval` over ANY `Scope` factors through the
     `4`-element commutative idempotent Boolean join-semilattice `(consumed, refreshed) ∈ (Bool × Bool, ||)`.
   - Proves the minimal `12`-state Moore execution automaton `(Comp10.Approval × Bool)` generates a
     syntactic transformation monoid of **exact order `19`** (`15` idempotents + `4` index-2 maps):
     strictly **non-commutative** (`[0, 2]` vs `[2, 0]`), yet **universally aperiodic (`∀ w, T_w³ = T_w²`)**
     — certifying **Krohn-Rhodes group-complexity `0` (Schützenberger star-free authority dynamics)**.
-/

/-! ## Section 1: `2 × 2` Matrix Geometry, `SL₂(k)` Parallel-Transport Spinor Holonomy, & Golden-Ratio Drift -/

/-- Explicit `2 × 2` matrix over `k` for `GL₂(k)` / `SL₂(k)` holonomy and reflection products. -/
@[ext]
structure Mat2 (k : Type*) where
  m00 : k
  m01 : k
  m10 : k
  m11 : k
  deriving DecidableEq, Repr

namespace Mat2

def zero {k : Type*} [Zero k] : Mat2 k := ⟨0, 0, 0, 0⟩
def id {k : Type*} [Zero k] [One k] : Mat2 k := ⟨1, 0, 0, 1⟩
def negId {k : Type*} [Ring k] : Mat2 k := ⟨-1, 0, 0, -1⟩

def add {k : Type*} [Add k] (A B : Mat2 k) : Mat2 k :=
  ⟨A.m00 + B.m00, A.m01 + B.m01, A.m10 + B.m10, A.m11 + B.m11⟩

def sub {k : Type*} [Sub k] (A B : Mat2 k) : Mat2 k :=
  ⟨A.m00 - B.m00, A.m01 - B.m01, A.m10 - B.m10, A.m11 - B.m11⟩

def scale {k : Type*} [Mul k] (c : k) (A : Mat2 k) : Mat2 k :=
  ⟨c * A.m00, c * A.m01, c * A.m10, c * A.m11⟩

def mul {k : Type*} [Ring k] (A B : Mat2 k) : Mat2 k :=
  ⟨A.m00 * B.m00 + A.m01 * B.m10, A.m00 * B.m01 + A.m01 * B.m11,
   A.m10 * B.m00 + A.m11 * B.m10, A.m10 * B.m01 + A.m11 * B.m11⟩

def tr {k : Type*} [Add k] (A : Mat2 k) : k :=
  A.m00 + A.m11

def det {k : Type*} [Ring k] (A : Mat2 k) : k :=
  A.m00 * A.m11 - A.m01 * A.m10

def app {k : Type*} [Ring k] (A : Mat2 k) (v : k × k) : k × k :=
  (A.m00 * v.1 + A.m01 * v.2, A.m10 * v.1 + A.m11 * v.2)

def ofTraceless {k : Type*} [Ring k] (A : Comp13.Traceless2 k) : Mat2 k :=
  ⟨A.a, A.b, A.c, -A.a⟩

lemma app_mul {k : Type*} [CommRing k] (A B : Mat2 k) (v : k × k) :
    (A.mul B).app v = A.app (B.app v) := by
  ext <;> dsimp [mul, app] <;> ring

lemma app_smul {k : Type*} [CommRing k] (A : Mat2 k) (c : k) (v : k × k) :
    A.app (c * v.1, c * v.2) = (c * (A.app v).1, c * (A.app v).2) := by
  ext <;> dsimp [app] <;> ring

lemma det_mul {k : Type*} [CommRing k] (A B : Mat2 k) :
    (A.mul B).det = A.det * B.det := by
  dsimp [mul, det]
  ring

lemma cayley_hamilton {k : Type*} [CommRing k] (M : Mat2 k) :
    M.mul M = (M.scale M.tr).sub (Mat2.id.scale M.det) := by
  ext <;> dsimp [mul, scale, tr, sub, id, det] <;> ring

end Mat2

/-- Symplectic `2 × 2` determinant bracket `br u v = u₁ v₂ - u₂ v₁` (`science_transport.py:br`). -/
def br {k : Type*} [Ring k] (u v : k × k) : k :=
  u.1 * v.2 - u.2 * v.1

private lemma br_app {k : Type*} [CommRing k] (A : Mat2 k) (u v : k × k) :
    br (A.app u) (A.app v) = A.det * br u v := by
  dsimp [br, Mat2.app, Mat2.det]
  ring

private lemma mat2_eq_of_basis {k : Type*} [Field k] (A B : Mat2 k) (v₁ v₂ : k × k)
    (hind : br v₁ v₂ ≠ 0) (h1 : A.app v₁ = B.app v₁) (h2 : A.app v₂ = B.app v₂) :
    A = B := by
  have h1x : (A.m00 - B.m00) * v₁.1 + (A.m01 - B.m01) * v₁.2 = 0 := by
    have hx := congrArg Prod.fst h1
    dsimp [Mat2.app] at hx
    linear_combination hx
  have h2x : (A.m00 - B.m00) * v₂.1 + (A.m01 - B.m01) * v₂.2 = 0 := by
    have hx := congrArg Prod.fst h2
    dsimp [Mat2.app] at hx
    linear_combination hx
  have h1y : (A.m10 - B.m10) * v₁.1 + (A.m11 - B.m11) * v₁.2 = 0 := by
    have hy := congrArg Prod.snd h1
    dsimp [Mat2.app] at hy
    linear_combination hy
  have h2y : (A.m10 - B.m10) * v₂.1 + (A.m11 - B.m11) * v₂.2 = 0 := by
    have hy := congrArg Prod.snd h2
    dsimp [Mat2.app] at hy
    linear_combination hy
  have hm00 : (A.m00 - B.m00) * br v₁ v₂ = 0 := by
    dsimp [br]; linear_combination v₂.2 * h1x - v₁.2 * h2x
  have hm01 : (A.m01 - B.m01) * br v₁ v₂ = 0 := by
    dsimp [br]; linear_combination v₁.1 * h2x - v₂.1 * h1x
  have hm10 : (A.m10 - B.m10) * br v₁ v₂ = 0 := by
    dsimp [br]; linear_combination v₂.2 * h1y - v₁.2 * h2y
  have hm11 : (A.m11 - B.m11) * br v₁ v₂ = 0 := by
    dsimp [br]; linear_combination v₁.1 * h2y - v₂.1 * h1y
  have e00 : A.m00 = B.m00 := sub_eq_zero.mp ((mul_eq_zero.mp hm00).resolve_right hind)
  have e01 : A.m01 = B.m01 := sub_eq_zero.mp ((mul_eq_zero.mp hm01).resolve_right hind)
  have e10 : A.m10 = B.m10 := sub_eq_zero.mp ((mul_eq_zero.mp hm10).resolve_right hind)
  have e11 : A.m11 = B.m11 := sub_eq_zero.mp ((mul_eq_zero.mp hm11).resolve_right hind)
  ext
  · exact e00
  · exact e01
  · exact e10
  · exact e11

/-- Exact Obelisk shared-port parallel-transport connection `T(x, s, y) ∈ SL₂(k)`
    (`science_transport.py:transport_matrix`). -/
def transportOp {Port k : Type*} [Field k] (E : DynamicPorts.ProjPortEmbedding Port k)
    (x s y : Port) : Mat2 k :=
  let vx := E.vec x
  let vs := E.vec s
  let vy := E.vec y
  let dys := br vy vs
  let dxs := br vx vs
  ⟨(vs.2 / dys) * vy.1 + (-vx.2 / dxs) * vs.1,
   (-vs.1 / dys) * vy.1 + (vx.1 / dxs) * vs.1,
   (vs.2 / dys) * vy.2 + (-vx.2 / dxs) * vs.2,
   (-vs.1 / dys) * vy.2 + (vx.1 / dxs) * vs.2⟩

private lemma transportOp_app {Port k : Type*} [Field k]
    (E : DynamicPorts.ProjPortEmbedding Port k) (x s y : Port) (v : k × k) :
    (transportOp E x s y).app v =
      ((br v (E.vec s) / br (E.vec y) (E.vec s)) * (E.vec y).1 +
         (br (E.vec x) v / br (E.vec x) (E.vec s)) * (E.vec s).1,
       (br v (E.vec s) / br (E.vec y) (E.vec s)) * (E.vec y).2 +
         (br (E.vec x) v / br (E.vec x) (E.vec s)) * (E.vec s).2) := by
  ext <;> dsimp [transportOp, Mat2.app, br] <;> ring

private lemma transportOp_fixes_shared_and_maps_x {Port k : Type*} [Field k]
    (E : DynamicPorts.ProjPortEmbedding Port k) (x s y : Port)
    (hxs : x ≠ s) (hys : y ≠ s) :
    (transportOp E x s y).app (E.vec s) = E.vec s ∧
    (transportOp E x s y).app (E.vec x) =
      ((br (E.vec x) (E.vec s) / br (E.vec y) (E.vec s)) * (E.vec y).1,
       (br (E.vec x) (E.vec s) / br (E.vec y) (E.vec s)) * (E.vec y).2) ∧
    (transportOp E x s y).det = 1 := by
  have hdxs : br (E.vec x) (E.vec s) ≠ 0 := E.indep x s hxs
  have hdys : br (E.vec y) (E.vec s) ≠ 0 := E.indep y s hys
  have hbr_ss : br (E.vec s) (E.vec s) = 0 := by dsimp [br]; ring
  have hbr_xx : br (E.vec x) (E.vec x) = 0 := by dsimp [br]; ring
  have hs : (transportOp E x s y).app (E.vec s) = E.vec s := by
    rw [transportOp_app, hbr_ss, zero_div, zero_mul, zero_mul, zero_add, zero_add, div_self hdxs,
        one_mul, one_mul]
  have hx : (transportOp E x s y).app (E.vec x) =
      ((br (E.vec x) (E.vec s) / br (E.vec y) (E.vec s)) * (E.vec y).1,
       (br (E.vec x) (E.vec s) / br (E.vec y) (E.vec s)) * (E.vec y).2) := by
    rw [transportOp_app, hbr_xx, zero_div, zero_mul, zero_mul, add_zero, add_zero]
  refine ⟨hs, hx, ?_⟩
  have hdet_eq := br_app (transportOp E x s y) (E.vec x) (E.vec s)
  rw [hx, hs] at hdet_eq
  have hlhs : br ((br (E.vec x) (E.vec s) / br (E.vec y) (E.vec s)) * (E.vec y).1,
                  (br (E.vec x) (E.vec s) / br (E.vec y) (E.vec s)) * (E.vec y).2) (E.vec s) =
              br (E.vec x) (E.vec s) := by
    have hmul : br ((br (E.vec x) (E.vec s) / br (E.vec y) (E.vec s)) * (E.vec y).1,
                    (br (E.vec x) (E.vec s) / br (E.vec y) (E.vec s)) * (E.vec y).2) (E.vec s) =
                (br (E.vec x) (E.vec s) / br (E.vec y) (E.vec s)) * br (E.vec y) (E.vec s) := by
      dsimp [br]; ring
    rw [hmul, div_mul_cancel₀ _ hdys]
  rw [hlhs] at hdet_eq
  exact mul_right_cancel₀ hdxs (by rw [one_mul]; exact hdet_eq.symm)

/-- Closed-loop parallel-transport holonomy around a common-port star `(p₀, q₁) → (p₀, q₂) → (p₀, q₃) → (p₀, q₁)`. -/
def starTransportHolonomy {Port k : Type*} [Field k] (E : DynamicPorts.ProjPortEmbedding Port k)
    (p₀ q₁ q₂ q₃ : Port) : Mat2 k :=
  ((transportOp E q₃ p₀ q₁).mul (transportOp E q₂ p₀ q₃)).mul (transportOp E q₁ p₀ q₂)

/-- Closed-loop parallel-transport holonomy around an oriented triangle `(a, b) → (b, c) → (c, a) → (a, b)`. -/
def triangleTransportHolonomy {Port k : Type*} [Field k] (E : DynamicPorts.ProjPortEmbedding Port k)
    (a b c : Port) : Mat2 k :=
  ((transportOp E c a b).mul (transportOp E b c a)).mul (transportOp E a b c)

/-- **Universal `SL₂(k)` Parallel-Transport Spinor Holonomy Theorem (`science_transport` × `T110`)**:
    Over ANY field `k` with `(2 : k) ≠ 0` and ANY projective port embedding `E : ProjPortEmbedding Port k`:
    1. **Star Holonomy = Exact Identity (`+I₂`):** `starTransportHolonomy E p₀ q₁ q₂ q₃ = Mat2.id`
       (`tr = 2`, `det = 1`, `projectively_flat = true`, `quarter_turn = false`).
    2. **Triangle Holonomy = Exact Spinor Quarter-Turn (`H² = -I₂ ≠ +I₂`):** For any three distinct ports
       `a, b, c`, `H := triangleTransportHolonomy E a b c` satisfies `H.det = 1`, `H.tr = 0`,
       `H.mul H = Mat2.negId`, `(H.mul H).mul (H.mul H) = Mat2.id`, and `H ≠ Mat2.id ∧ H ≠ Mat2.negId`
       (`projectively_flat = false`, `quarter_turn = true`), completely independent of port coordinates! -/
theorem star_vs_triangle_parallel_transport_holonomy
    {Port k : Type*} [Field k] (h2 : (2 : k) ≠ 0)
    (E : DynamicPorts.ProjPortEmbedding Port k) :
    (∀ (p₀ q₁ q₂ q₃ : Port), p₀ ≠ q₁ → p₀ ≠ q₂ → p₀ ≠ q₃ →
      starTransportHolonomy E p₀ q₁ q₂ q₃ = Mat2.id ∧
      (starTransportHolonomy E p₀ q₁ q₂ q₃).tr = 2 ∧
      (starTransportHolonomy E p₀ q₁ q₂ q₃).det = 1) ∧
    (∀ (a b c : Port), a ≠ b → b ≠ c → c ≠ a →
      let H := triangleTransportHolonomy E a b c
      H.det = 1 ∧
      H.tr = 0 ∧
      H.mul H = Mat2.negId ∧
      (H.mul H).mul (H.mul H) = Mat2.id ∧
      H ≠ Mat2.id ∧
      H ≠ Mat2.negId ∧
      Mat2.negId ≠ (Mat2.id : Mat2 k)) := by
  have hneg_ne_id : (Mat2.negId : Mat2 k) ≠ Mat2.id := by
    intro h
    have h00 := congrArg Mat2.m00 h
    dsimp [Mat2.negId, Mat2.id] at h00
    apply h2
    linear_combination -h00
  constructor
  · intro p₀ q₁ q₂ q₃ h1 h2p h3
    have t1 := transportOp_fixes_shared_and_maps_x E q₁ p₀ q₂ h1.symm h2p.symm
    have t2 := transportOp_fixes_shared_and_maps_x E q₂ p₀ q₃ h2p.symm h3.symm
    have t3 := transportOp_fixes_shared_and_maps_x E q₃ p₀ q₁ h3.symm h1.symm
    have hd1 : br (E.vec q₁) (E.vec p₀) ≠ 0 := E.indep q₁ p₀ h1.symm
    have hd2 : br (E.vec q₂) (E.vec p₀) ≠ 0 := E.indep q₂ p₀ h2p.symm
    have hd3 : br (E.vec q₃) (E.vec p₀) ≠ 0 := E.indep q₃ p₀ h3.symm
    have hid : starTransportHolonomy E p₀ q₁ q₂ q₃ = Mat2.id := by
      apply mat2_eq_of_basis _ _ (E.vec p₀) (E.vec q₁) (E.indep p₀ q₁ h1)
      · dsimp [starTransportHolonomy]
        rw [Mat2.app_mul, Mat2.app_mul, t1.1, t2.1, t3.1]
        dsimp [Mat2.id, Mat2.app]; ext <;> ring
      · dsimp [starTransportHolonomy]
        rw [Mat2.app_mul, Mat2.app_mul, t1.2.1, Mat2.app_smul, t2.2.1, Mat2.app_smul,
            Mat2.app_smul, t3.2.1]
        have htel : (br (E.vec q₁) (E.vec p₀) / br (E.vec q₂) (E.vec p₀)) *
                    ((br (E.vec q₂) (E.vec p₀) / br (E.vec q₃) (E.vec p₀)) *
                     (br (E.vec q₃) (E.vec p₀) / br (E.vec q₁) (E.vec p₀))) = 1 := by
          field_simp [hd1, hd2, hd3]
        ext <;> dsimp [Mat2.id, Mat2.app]
        · linear_combination (E.vec q₁).1 * htel
        · linear_combination (E.vec q₁).2 * htel
    rw [hid]
    refine ⟨rfl, ?_, ?_⟩
    · dsimp [Mat2.id, Mat2.tr]; norm_num
    · dsimp [Mat2.id, Mat2.det]; ring
  · intro a b c hab hbc hca
    dsimp only
    have s1 := transportOp_fixes_shared_and_maps_x E a b c hab hbc.symm
    have s2 := transportOp_fixes_shared_and_maps_x E b c a hbc hca.symm
    have s3 := transportOp_fixes_shared_and_maps_x E c a b hca hab.symm
    have hab_br : br (E.vec a) (E.vec b) ≠ 0 := E.indep a b hab
    have hbc_br : br (E.vec b) (E.vec c) ≠ 0 := E.indep b c hbc
    have hca_br : br (E.vec c) (E.vec a) ≠ 0 := E.indep c a hca
    have hdet : (triangleTransportHolonomy E a b c).det = 1 := by
      dsimp [triangleTransportHolonomy]
      rw [Mat2.det_mul, Mat2.det_mul, s3.2.2, s2.2.2, s1.2.2, mul_one, mul_one]
    have hHa : (triangleTransportHolonomy E a b c).app (E.vec a) =
        ((br (E.vec c) (E.vec a) / br (E.vec b) (E.vec c)) * (E.vec b).1,
         (br (E.vec c) (E.vec a) / br (E.vec b) (E.vec c)) * (E.vec b).2) := by
      dsimp [triangleTransportHolonomy]
      rw [Mat2.app_mul, Mat2.app_mul, s1.2.1, Mat2.app_smul, s2.1, Mat2.app_smul, s3.2.1]
      have hskew1 : br (E.vec c) (E.vec b) = -br (E.vec b) (E.vec c) := by dsimp [br]; ring
      have hskew2 : br (E.vec b) (E.vec a) = -br (E.vec a) (E.vec b) := by dsimp [br]; ring
      rw [hskew1, hskew2]
      have hrat : (br (E.vec a) (E.vec b) / -br (E.vec b) (E.vec c)) *
                  (br (E.vec c) (E.vec a) / -br (E.vec a) (E.vec b)) =
                  br (E.vec c) (E.vec a) / br (E.vec b) (E.vec c) := by
        field_simp [hab_br, hbc_br]
      ext <;> dsimp
      · linear_combination (E.vec b).1 * hrat
      · linear_combination (E.vec b).2 * hrat
    have hHb : (triangleTransportHolonomy E a b c).app (E.vec b) =
        ((-(br (E.vec b) (E.vec c) / br (E.vec c) (E.vec a))) * (E.vec a).1,
         (-(br (E.vec b) (E.vec c) / br (E.vec c) (E.vec a))) * (E.vec a).2) := by
      dsimp [triangleTransportHolonomy]
      rw [Mat2.app_mul, Mat2.app_mul, s1.1, s2.2.1, Mat2.app_smul, s3.1]
      have hskew : br (E.vec a) (E.vec c) = -br (E.vec c) (E.vec a) := by dsimp [br]; ring
      rw [hskew, div_neg]
    have hsq : (triangleTransportHolonomy E a b c).mul (triangleTransportHolonomy E a b c) = Mat2.negId := by
      apply mat2_eq_of_basis _ _ (E.vec a) (E.vec b) hab_br
      · rw [Mat2.app_mul, hHa, Mat2.app_smul, hHb]
        have hcancel : (br (E.vec c) (E.vec a) / br (E.vec b) (E.vec c)) *
                       (-(br (E.vec b) (E.vec c) / br (E.vec c) (E.vec a))) = -1 := by
          field_simp [hbc_br, hca_br]
        ext <;> dsimp [Mat2.negId, Mat2.app]
        · linear_combination (E.vec a).1 * hcancel
        · linear_combination (E.vec a).2 * hcancel
      · rw [Mat2.app_mul, hHb, Mat2.app_smul, hHa]
        have hcancel : (-(br (E.vec b) (E.vec c) / br (E.vec c) (E.vec a))) *
                       (br (E.vec c) (E.vec a) / br (E.vec b) (E.vec c)) = -1 := by
          field_simp [hbc_br, hca_br]
        ext <;> dsimp [Mat2.negId, Mat2.app]
        · linear_combination (E.vec b).1 * hcancel
        · linear_combination (E.vec b).2 * hcancel
    have htr : (triangleTransportHolonomy E a b c).tr = 0 := by
      have hch := Mat2.cayley_hamilton (triangleTransportHolonomy E a b c)
      rw [hsq, hdet] at hch
      have h00 := congrArg Mat2.m00 hch
      have h11 := congrArg Mat2.m11 hch
      dsimp [Mat2.negId, Mat2.scale, Mat2.sub, Mat2.id, Mat2.tr] at h00 h11 ⊢
      have hsq0 : ((triangleTransportHolonomy E a b c).m00 + (triangleTransportHolonomy E a b c).m11) *
                  ((triangleTransportHolonomy E a b c).m00 + (triangleTransportHolonomy E a b c).m11) = 0 := by
        linear_combination -h00 - h11
      exact mul_self_eq_zero.mp hsq0
    have h4 : ((triangleTransportHolonomy E a b c).mul (triangleTransportHolonomy E a b c)).mul
              ((triangleTransportHolonomy E a b c).mul (triangleTransportHolonomy E a b c)) = Mat2.id := by
      rw [hsq]
      ext <;> dsimp [Mat2.negId, Mat2.mul, Mat2.id] <;> ring
    have hne_id : triangleTransportHolonomy E a b c ≠ Mat2.id := by
      intro heq
      rw [heq] at hsq
      have h00 := congrArg Mat2.m00 hsq
      dsimp [Mat2.mul, Mat2.id, Mat2.negId] at h00
      apply h2; linear_combination h00
    have hne_neg : triangleTransportHolonomy E a b c ≠ Mat2.negId := by
      intro heq
      rw [heq] at hsq
      have h00 := congrArg Mat2.m00 hsq
      dsimp [Mat2.mul, Mat2.negId] at h00
      apply h2; linear_combination h00
    exact ⟨hdet, htr, hsq, h4, hne_id, hne_neg, hneg_ne_id⟩

/-- Elementary 3-adic obstruction `(r : ℚ)² ≠ 5` (`5 ≡ 2 (mod 3)` is a non-residue mod `3`),
    blocking rational golden-ratio fixed ports for triangle reflection chains over `ℙ¹(ℚ)`. -/
theorem not_exists_rat_sq_eq_five : ¬ ∃ r : ℚ, r ^ 2 = 5 := by
  rintro ⟨r, hr⟩
  have hd_q : (r.den : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr r.den_nz
  have hdiv : ((r.num : ℚ) / (r.den : ℚ)) ^ 2 = 5 := by
    rw [Rat.num_div_den]; exact hr
  rw [div_pow, div_eq_iff (pow_ne_zero 2 hd_q)] at hdiv
  have hnum_abs : ((r.num.natAbs : ℚ) ^ 2) = (r.num : ℚ) ^ 2 := by
    rcases Int.natAbs_eq r.num with h | h
    · have hq : (r.num : ℚ) = ((r.num.natAbs : ℤ) : ℚ) := congrArg Int.cast h
      rw [hq, Int.cast_natCast]
    · have hq : (r.num : ℚ) = ((- (r.num.natAbs : ℤ) : ℤ) : ℚ) := congrArg Int.cast h
      rw [hq, Int.cast_neg, Int.cast_natCast]; ring
  rw [← hnum_abs] at hdiv
  have hnat : r.num.natAbs ^ 2 = 5 * r.den ^ 2 := by
    exact_mod_cast hdiv
  let a := r.num.natAbs
  let b := r.den
  have hmod : ((a % 3) * (a % 3)) % 3 = (5 * ((b % 3) * (b % 3))) % 3 := by
    calc ((a % 3) * (a % 3)) % 3 = (a * a) % 3 := (Nat.mul_mod a a 3).symm
      _ = (5 * (b * b)) % 3 := by
        have hmul_eq : a * a = 5 * (b * b) := by simpa [sq] using hnat
        rw [hmul_eq]
      _ = (5 * ((b % 3) * (b % 3))) % 3 := by
        rw [Nat.mul_mod 5 (b * b) 3, Nat.mul_mod b b 3, ← Nat.mul_mod 5 ((b % 3) * (b % 3)) 3]
  have ha3 : a % 3 = 0 ∨ a % 3 = 1 ∨ a % 3 = 2 := by omega
  have hb3 : b % 3 = 0 ∨ b % 3 = 1 ∨ b % 3 = 2 := by omega
  have hab0 : a % 3 = 0 ∧ b % 3 = 0 := by
    rcases ha3 with h1 | h1 | h1 <;> rcases hb3 with h2 | h2 | h2
    · exact ⟨h1, h2⟩
    all_goals { rw [h1, h2] at hmod; simp at hmod }
  have hdvd_a : 3 ∣ a := Nat.dvd_of_mod_eq_zero hab0.1
  have hdvd_b : 3 ∣ b := Nat.dvd_of_mod_eq_zero hab0.2
  have hdvd_gcd : 3 ∣ Nat.gcd a b := Nat.dvd_gcd hdvd_a hdvd_b
  rw [r.reduced.gcd_eq_one] at hdvd_gcd
  omega

private lemma tr_three_traceless_eq_half_cartan {k : Type*} [CommRing k]
    (A B C : Comp13.Traceless2 k) :
    2 * (((Mat2.ofTraceless A).mul (Mat2.ofTraceless B)).mul (Mat2.ofTraceless C)).tr =
      ObeliskAlgorithm.cartanTriple A B C := by
  dsimp [Mat2.ofTraceless, Mat2.mul, Mat2.tr, ObeliskAlgorithm.cartanTriple,
         ObeliskAlgorithm.trMul, Comp13.Traceless2.comm]
  ring

private lemma det_ofTraceless {k : Type*} [CommRing k] (A : Comp13.Traceless2 k) :
    (Mat2.ofTraceless A).det = -A.sq := by
  dsimp [Mat2.ofTraceless, Mat2.det, Comp13.Traceless2.sq]
  ring

/-- **Projective 3-Reflection Involution vs Golden-Ratio Drift (`Projective.swift` × `CartanTriple`)**:
    1. **Universal Trace-Cartan Bridge:** `2 * tr(A B C) = cartanTriple A B C` for all `A, B, C ∈ Traceless2 k`.
    2. **Star 3-Reflection Involution (`M_star² = +I₂`):** Over any field `k` (`char ≠ 2`), the 3-agent
       star reflection product `M_star` satisfies `M_star.tr = 0`, `M_star.det = -1`, and `M_star² = Mat2.id`
       (so the 6-step doubled star chain in `obelisk-core projective` is the exact identity on `k²`).
    3. **Triangle 3-Reflection Golden-Ratio Drift (`tr = 4`, Zero `ℚ`-Fixed Ports):** On any oriented
       triangle `(a, b), (b, c), (c, a)`, `M_tri` satisfies `M_tri.tr = 4`, `M_tri.det = -1`, and
       `M_tri² = 4 M_tri + I₂`; over `ℚ`, `M_tri` has **zero rational eigenlines** (`∀ v ≠ 0, ∀ μ : ℚ, M_tri v ≠ μ v`),
       so **no rational port in `ℙ¹(ℚ)` is fixed** by a 3-step triangle reflection cycle! -/
theorem projective_three_reflection_involution_vs_golden_irrational :
    (∀ {k : Type*} [CommRing k] (A B C : Comp13.Traceless2 k),
      2 * (((Mat2.ofTraceless A).mul (Mat2.ofTraceless B)).mul (Mat2.ofTraceless C)).tr =
        ObeliskAlgorithm.cartanTriple A B C) ∧
    (∀ {Port k : Type*} [Field k] (_ : (2 : k) ≠ 0) (E : DynamicPorts.ProjPortEmbedding Port k)
       (p₀ q₁ q₂ q₃ : Port) (h₁ : p₀ ≠ q₁) (h₂ : p₀ ≠ q₂) (h₃ : p₀ ≠ q₃),
      let M := ((Mat2.ofTraceless (DynamicPorts.agentTracelessOp E ⟨p₀, q₁, h₁⟩)).mul
                (Mat2.ofTraceless (DynamicPorts.agentTracelessOp E ⟨p₀, q₂, h₂⟩))).mul
                (Mat2.ofTraceless (DynamicPorts.agentTracelessOp E ⟨p₀, q₃, h₃⟩))
      M.tr = 0 ∧ M.det = -1 ∧ M.mul M = Mat2.id) ∧
    (∀ {Port : Type*} (E : DynamicPorts.ProjPortEmbedding Port ℚ)
       (a b c : Port) (hab : a ≠ b) (hbc : b ≠ c) (hca : c ≠ a),
      let M := ((Mat2.ofTraceless (DynamicPorts.agentTracelessOp E ⟨a, b, hab⟩)).mul
                (Mat2.ofTraceless (DynamicPorts.agentTracelessOp E ⟨b, c, hbc⟩))).mul
                (Mat2.ofTraceless (DynamicPorts.agentTracelessOp E ⟨c, a, hca⟩))
      M.tr = 4 ∧ M.det = -1 ∧ M.mul M = (M.scale 4).add Mat2.id ∧
      (∀ (v : ℚ × ℚ) (μ : ℚ), v ≠ (0, 0) → M.app v ≠ (μ * v.1, μ * v.2))) := by
  refine ⟨fun A B C => tr_three_traceless_eq_half_cartan A B C, ?_, ?_⟩
  · intro Port k _ h2 E p₀ q₁ q₂ q₃ h₁ h₂ h₃
    dsimp only
    let A₁ := DynamicPorts.agentTracelessOp E ⟨p₀, q₁, h₁⟩
    let A₂ := DynamicPorts.agentTracelessOp E ⟨p₀, q₂, h₂⟩
    let A₃ := DynamicPorts.agentTracelessOp E ⟨p₀, q₃, h₃⟩
    let M := ((Mat2.ofTraceless A₁).mul (Mat2.ofTraceless A₂)).mul (Mat2.ofTraceless A₃)
    have hcart := (ObeliskAlgorithm.cartan_triple_star_zero_vs_triangle_eight h2 E).1 p₀ q₁ q₂ q₃ h₁ h₂ h₃
    have h2tr : 2 * M.tr = 0 := (tr_three_traceless_eq_half_cartan A₁ A₂ A₃).trans hcart
    have htr : M.tr = 0 := (mul_eq_zero.mp h2tr).resolve_left h2
    have hdet : M.det = -1 := by
      change (((Mat2.ofTraceless A₁).mul (Mat2.ofTraceless A₂)).mul (Mat2.ofTraceless A₃)).det = -1
      rw [Mat2.det_mul, Mat2.det_mul, det_ofTraceless, det_ofTraceless, det_ofTraceless,
          show A₁.sq = 1 from DynamicPorts.agentTracelessOp_sq E ⟨p₀, q₁, h₁⟩,
          show A₂.sq = 1 from DynamicPorts.agentTracelessOp_sq E ⟨p₀, q₂, h₂⟩,
          show A₃.sq = 1 from DynamicPorts.agentTracelessOp_sq E ⟨p₀, q₃, h₃⟩]
      norm_num
    have hsq : M.mul M = Mat2.id := by
      have hch := Mat2.cayley_hamilton M
      rw [htr, hdet] at hch
      rw [hch]
      ext <;> dsimp [Mat2.scale, Mat2.sub, Mat2.id] <;> ring
    exact ⟨htr, hdet, hsq⟩
  · intro Port E a b c hab hbc hca
    dsimp only
    let A₁ := DynamicPorts.agentTracelessOp E ⟨a, b, hab⟩
    let A₂ := DynamicPorts.agentTracelessOp E ⟨b, c, hbc⟩
    let A₃ := DynamicPorts.agentTracelessOp E ⟨c, a, hca⟩
    let M := ((Mat2.ofTraceless A₁).mul (Mat2.ofTraceless A₂)).mul (Mat2.ofTraceless A₃)
    have hcart := ((ObeliskAlgorithm.cartan_triple_star_zero_vs_triangle_eight (by norm_num : (2 : ℚ) ≠ 0) E).2.1
                    a b c hab hbc hca).1
    have h2tr : 2 * M.tr = 8 := (tr_three_traceless_eq_half_cartan A₁ A₂ A₃).trans hcart
    have htr : M.tr = 4 := by linarith
    have hdet : M.det = -1 := by
      change (((Mat2.ofTraceless A₁).mul (Mat2.ofTraceless A₂)).mul (Mat2.ofTraceless A₃)).det = -1
      rw [Mat2.det_mul, Mat2.det_mul, det_ofTraceless, det_ofTraceless, det_ofTraceless,
          show A₁.sq = 1 from DynamicPorts.agentTracelessOp_sq E ⟨a, b, hab⟩,
          show A₂.sq = 1 from DynamicPorts.agentTracelessOp_sq E ⟨b, c, hbc⟩,
          show A₃.sq = 1 from DynamicPorts.agentTracelessOp_sq E ⟨c, a, hca⟩]
      norm_num
    have hsq : M.mul M = (M.scale 4).add Mat2.id := by
      have hch := Mat2.cayley_hamilton M
      rw [htr, hdet] at hch
      rw [hch]
      ext <;> dsimp [Mat2.scale, Mat2.sub, Mat2.add, Mat2.id] <;> ring
    refine ⟨htr, hdet, hsq, ?_⟩
    intro v μ hv heig
    have hsq_v : (M.mul M).app v = (μ ^ 2 * v.1, μ ^ 2 * v.2) := by
      rw [Mat2.app_mul, heig, Mat2.app_smul, heig]
      ext <;> dsimp <;> ring
    have hrhs_v : ((M.scale 4).add Mat2.id).app v = ((4 * μ + 1) * v.1, (4 * μ + 1) * v.2) := by
      have h1 := congrArg Prod.fst heig
      have h2v := congrArg Prod.snd heig
      dsimp [Mat2.app, Mat2.scale, Mat2.add, Mat2.id] at h1 h2v ⊢
      ext <;> dsimp
      · linear_combination 4 * h1
      · linear_combination 4 * h2v
    rw [hsq] at hsq_v
    have heq_v := hrhs_v.symm.trans hsq_v
    have hchar : μ ^ 2 - 4 * μ - 1 = 0 := by
      by_cases hv1 : v.1 ≠ 0
      · have hx := congrArg Prod.fst heq_v
        dsimp at hx
        have hmul : (μ ^ 2 - 4 * μ - 1) * v.1 = 0 := by linear_combination -hx
        exact (mul_eq_zero.mp hmul).resolve_right hv1
      · push Not at hv1
        have hv2 : v.2 ≠ 0 := by
          intro hv2
          exact hv (Prod.ext hv1 hv2)
        have hy := congrArg Prod.snd heq_v
        dsimp at hy
        have hmul : (μ ^ 2 - 4 * μ - 1) * v.2 = 0 := by linear_combination -hy
        exact (mul_eq_zero.mp hmul).resolve_right hv2
    apply not_exists_rat_sq_eq_five
    refine ⟨μ - 2, ?_⟩
    linear_combination hchar

/-! ## Section 2: `BM-012` Pencil Memory Invariant & Cross-Ratio Port Alignment (`science_pencil`) -/

/-- Half-trace inner product `½ tr(A B) = A.a B.a + ½ (A.b B.c + A.c B.b)` on `Comp13.Traceless2 k`. -/
def pencilInner {k : Type*} [Field k] (A B : Comp13.Traceless2 k) : k :=
  A.a * B.a + (A.b * B.c + A.c * B.b) / 2

/-- Separation determinant `det(B - A)` (`science_pencil.py:det2(sub(B, A))`). -/
def sepDet {k : Type*} [Ring k] (A B : Comp13.Traceless2 k) : k :=
  -(B.a - A.a) ^ 2 - (B.b - A.b) * (B.c - A.c)

/-- `BM-012` pencil memory invariant `tr([A, B]²) / (2 det(B - A)) = ([A, B]).sq / sepDet A B`
    (`science_pencil.py:inv`). -/
def bm012MemoryInv {k : Type*} [Field k] (A B : Comp13.Traceless2 k) : k :=
  (Comp13.Traceless2.comm A B).sq / sepDet A B

/-- **`BM-012` Pencil Factorization & Port-Alignment Theorem (`science_pencil` × `Comp13.Traceless2`)**:
    Over any field `k` with `(2 : k) ≠ 0`:
    1. For any exterior `A, B ∈ Traceless2 k` (`A.sq = 1`, `B.sq = 1`), letting `t := pencilInner A B`:
       `sepDet A B = 2 * (t - 1)`, `([A, B]).sq = 4 * (t - 1) * (t + 1)`, and whenever `sepDet A B ≠ 0`,
       `bm012MemoryInv A B = 2 * (t + 1)` with `sepDet A B * bm012MemoryInv A B = ([A, B]).sq`.
    2. For `A = agentTracelessOp E ag₁` and `B = agentTracelessOp E ag₂`:
       - `sepDet A B = 0 ↔ ag₁.p = ag₂.p ∨ ag₁.q = ag₂.q` (aligned shared port),
       - `sepDet A B ≠ 0 ∧ bm012MemoryInv A B = 0 ↔ (ag₁.p ≠ ag₂.p ∧ ag₁.q ≠ ag₂.q) ∧ (ag₁.p = ag₂.q ∨ ag₁.q = ag₂.p)`
         (anti-aligned shared port). -/
theorem bm012_pencil_factorization_and_port_alignment
    {Port k : Type*} [Field k] (h2 : (2 : k) ≠ 0)
    (E : DynamicPorts.ProjPortEmbedding Port k) :
    (∀ (A B : Comp13.Traceless2 k), A.sq = 1 → B.sq = 1 →
      sepDet A B = 2 * (pencilInner A B - 1) ∧
      (Comp13.Traceless2.comm A B).sq = 4 * (pencilInner A B - 1) * (pencilInner A B + 1) ∧
      (sepDet A B ≠ 0 →
        bm012MemoryInv A B = 2 * (pencilInner A B + 1) ∧
        sepDet A B * bm012MemoryInv A B = (Comp13.Traceless2.comm A B).sq)) ∧
    (∀ (ag₁ ag₂ : Comp13.PortAgent Port),
      let A := DynamicPorts.agentTracelessOp E ag₁
      let B := DynamicPorts.agentTracelessOp E ag₂
      (sepDet A B = 0 ↔ ag₁.p = ag₂.p ∨ ag₁.q = ag₂.q) ∧
      (sepDet A B ≠ 0 ∧ bm012MemoryInv A B = 0 ↔
        (ag₁.p ≠ ag₂.p ∧ ag₁.q ≠ ag₂.q) ∧ (ag₁.p = ag₂.q ∨ ag₁.q = ag₂.p))) := by
  have h4ne : (-4 : k) ≠ 0 := by
    have h4 : (2 : k) * 2 ≠ 0 := mul_ne_zero h2 h2
    intro h0
    apply h4
    linear_combination -h0
  have hpart1 : ∀ (A B : Comp13.Traceless2 k), A.sq = 1 → B.sq = 1 →
      sepDet A B = 2 * (pencilInner A B - 1) ∧
      (Comp13.Traceless2.comm A B).sq = 4 * (pencilInner A B - 1) * (pencilInner A B + 1) ∧
      (sepDet A B ≠ 0 →
        bm012MemoryInv A B = 2 * (pencilInner A B + 1) ∧
        sepDet A B * bm012MemoryInv A B = (Comp13.Traceless2.comm A B).sq) := by
    intro A B hA hB
    dsimp [Comp13.Traceless2.sq] at hA hB
    have hsep : sepDet A B = 2 * (pencilInner A B - 1) := by
      dsimp [sepDet, pencilInner]
      apply mul_left_cancel₀ h2
      have h2div : 2 * (2 * (A.a * B.a + (A.b * B.c + A.c * B.b) / 2 - 1)) =
                   4 * A.a * B.a + 2 * (A.b * B.c + A.c * B.b) - 4 := by
        field_simp [h2]; ring
      rw [h2div]
      linear_combination -2 * hA - 2 * hB
    have hcomm : (Comp13.Traceless2.comm A B).sq =
        4 * (pencilInner A B - 1) * (pencilInner A B + 1) := by
      dsimp [Comp13.Traceless2.comm, Comp13.Traceless2.sq, pencilInner]
      have hrhs : 4 * (A.a * B.a + (A.b * B.c + A.c * B.b) / 2 - 1) *
                  (A.a * B.a + (A.b * B.c + A.c * B.b) / 2 + 1) =
                  (2 * A.a * B.a + (A.b * B.c + A.c * B.b)) ^ 2 - 4 := by
        field_simp [h2]; ring
      rw [hrhs]
      linear_combination (-4 * B.a ^ 2 - 4 * B.b * B.c) * hA - 4 * hB
    refine ⟨hsep, hcomm, ?_⟩
    intro hsep_ne
    refine ⟨?_, mul_div_cancel₀ _ hsep_ne⟩
    dsimp [bm012MemoryInv]
    rw [div_eq_iff hsep_ne, hcomm, hsep]
    ring
  refine ⟨hpart1, ?_⟩
  intro ag₁ ag₂
  dsimp only
  let A := DynamicPorts.agentTracelessOp E ag₁
  let B := DynamicPorts.agentTracelessOp E ag₂
  have hAsq : A.sq = 1 := DynamicPorts.agentTracelessOp_sq E ag₁
  have hBsq : B.sq = 1 := DynamicPorts.agentTracelessOp_sq E ag₂
  have hp1 := hpart1 A B hAsq hBsq
  have hΔ₁ : br (E.vec ag₁.p) (E.vec ag₁.q) ≠ 0 := E.indep ag₁.p ag₁.q ag₁.distinct
  have hΔ₂ : br (E.vec ag₂.p) (E.vec ag₂.q) ≠ 0 := E.indep ag₂.p ag₂.q ag₂.distinct
  have hden_ne : br (E.vec ag₁.p) (E.vec ag₁.q) * br (E.vec ag₂.p) (E.vec ag₂.q) ≠ 0 :=
    mul_ne_zero hΔ₁ hΔ₂
  have hbilin : ∀ (x₁ x₂ x₃ y₁ y₂ y₃ d₁ d₂ : k),
      2 * (x₁ / d₁) * (y₁ / d₂) + (x₂ / d₁) * (y₂ / d₂) + (x₃ / d₁) * (y₃ / d₂) =
        (2 * x₁ * y₁ + x₂ * y₂ + x₃ * y₃) / (d₁ * d₂) := by
    intro x₁ x₂ x₃ y₁ y₂ y₃ d₁ d₂
    rw [mul_assoc 2 (x₁ / d₁) (y₁ / d₂), div_mul_div_comm, div_mul_div_comm, div_mul_div_comm]
    ring
  have h2tr_form : 2 * A.a * B.a + A.b * B.c + A.c * B.b =
      (2 * ((E.vec ag₁.p).1 * (E.vec ag₁.q).2 + (E.vec ag₁.q).1 * (E.vec ag₁.p).2) *
           ((E.vec ag₂.p).1 * (E.vec ag₂.q).2 + (E.vec ag₂.q).1 * (E.vec ag₂.p).2) +
       (-2 * (E.vec ag₁.p).1 * (E.vec ag₁.q).1) * (2 * (E.vec ag₂.p).2 * (E.vec ag₂.q).2) +
       (2 * (E.vec ag₁.p).2 * (E.vec ag₁.q).2) * (-2 * (E.vec ag₂.p).1 * (E.vec ag₂.q).1)) /
      (br (E.vec ag₁.p) (E.vec ag₁.q) * br (E.vec ag₂.p) (E.vec ag₂.q)) := by
    dsimp [A, B, DynamicPorts.agentTracelessOp, br]
    exact hbilin _ _ _ _ _ _ _ _
  have hpencil2 : 2 * pencilInner A B = 2 * A.a * B.a + A.b * B.c + A.c * B.b := by
    dsimp [pencilInner]
    field_simp [h2]; ring
  have hsep_form : sepDet A B =
      (-4 * br (E.vec ag₁.p) (E.vec ag₂.p) * br (E.vec ag₁.q) (E.vec ag₂.q)) /
      (br (E.vec ag₁.p) (E.vec ag₁.q) * br (E.vec ag₂.p) (E.vec ag₂.q)) := by
    rw [hp1.1]
    have hlhs : 2 * (pencilInner A B - 1) = 2 * pencilInner A B - 2 := by ring
    rw [hlhs, hpencil2, h2tr_form, eq_div_iff hden_ne]
    have hmul := sub_mul
      ((2 * ((E.vec ag₁.p).1 * (E.vec ag₁.q).2 + (E.vec ag₁.q).1 * (E.vec ag₁.p).2) *
           ((E.vec ag₂.p).1 * (E.vec ag₂.q).2 + (E.vec ag₂.q).1 * (E.vec ag₂.p).2) +
       (-2 * (E.vec ag₁.p).1 * (E.vec ag₁.q).1) * (2 * (E.vec ag₂.p).2 * (E.vec ag₂.q).2) +
       (2 * (E.vec ag₁.p).2 * (E.vec ag₁.q).2) * (-2 * (E.vec ag₂.p).1 * (E.vec ag₂.q).1)) /
       (br (E.vec ag₁.p) (E.vec ag₁.q) * br (E.vec ag₂.p) (E.vec ag₂.q)))
      2 (br (E.vec ag₁.p) (E.vec ag₁.q) * br (E.vec ag₂.p) (E.vec ag₂.q))
    rw [hmul, div_mul_cancel₀ _ hden_ne]
    dsimp [br]; ring
  have hinv_form : sepDet A B ≠ 0 →
      bm012MemoryInv A B =
        (-4 * br (E.vec ag₁.p) (E.vec ag₂.q) * br (E.vec ag₁.q) (E.vec ag₂.p)) /
        (br (E.vec ag₁.p) (E.vec ag₁.q) * br (E.vec ag₂.p) (E.vec ag₂.q)) := by
    intro hsep_ne
    rw [(hp1.2.2 hsep_ne).1]
    have hlhs : 2 * (pencilInner A B + 1) = 2 * pencilInner A B + 2 := by ring
    rw [hlhs, hpencil2, h2tr_form, eq_div_iff hden_ne]
    have hmul := add_mul
      ((2 * ((E.vec ag₁.p).1 * (E.vec ag₁.q).2 + (E.vec ag₁.q).1 * (E.vec ag₁.p).2) *
           ((E.vec ag₂.p).1 * (E.vec ag₂.q).2 + (E.vec ag₂.q).1 * (E.vec ag₂.p).2) +
       (-2 * (E.vec ag₁.p).1 * (E.vec ag₁.q).1) * (2 * (E.vec ag₂.p).2 * (E.vec ag₂.q).2) +
       (2 * (E.vec ag₁.p).2 * (E.vec ag₁.q).2) * (-2 * (E.vec ag₂.p).1 * (E.vec ag₂.q).1)) /
       (br (E.vec ag₁.p) (E.vec ag₁.q) * br (E.vec ag₂.p) (E.vec ag₂.q)))
      2 (br (E.vec ag₁.p) (E.vec ag₁.q) * br (E.vec ag₂.p) (E.vec ag₂.q))
    rw [hmul, div_mul_cancel₀ _ hden_ne]
    dsimp [br]; ring
  have hbr_zero : ∀ p q : Port, br (E.vec p) (E.vec q) = 0 ↔ p = q := by
    intro p q
    constructor
    · intro h0
      by_contra hne
      exact E.indep p q hne h0
    · rintro rfl
      dsimp [br]; ring
  have hsep_iff : sepDet A B = 0 ↔ ag₁.p = ag₂.p ∨ ag₁.q = ag₂.q := by
    rw [hsep_form, div_eq_zero_iff]
    simp only [hden_ne, or_false, mul_eq_zero, h4ne, false_or, hbr_zero]
  refine ⟨hsep_iff, ?_⟩
  constructor
  · rintro ⟨hsep_ne, hinv0⟩
    have hnot_align : ag₁.p ≠ ag₂.p ∧ ag₁.q ≠ ag₂.q := by
      have h := mt hsep_iff.mpr hsep_ne
      exact ⟨fun hp => h (Or.inl hp), fun hq => h (Or.inr hq)⟩
    refine ⟨hnot_align, ?_⟩
    rw [hinv_form hsep_ne, div_eq_zero_iff] at hinv0
    simp only [hden_ne, or_false, mul_eq_zero, h4ne, false_or, hbr_zero] at hinv0
    exact hinv0
  · rintro ⟨⟨hp_ne, hq_ne⟩, hanti⟩
    have hsep_ne : sepDet A B ≠ 0 := by
      intro h0
      rcases hsep_iff.mp h0 with hp | hq
      · exact hp_ne hp
      · exact hq_ne hq
    refine ⟨hsep_ne, ?_⟩
    rw [hinv_form hsep_ne, div_eq_zero_iff]
    left
    rcases hanti with hpq | hqp
    · rw [(hbr_zero ag₁.p ag₂.q).mpr hpq]; ring
    · rw [(hbr_zero ag₁.q ag₂.p).mpr hqp]; ring

/-! ## Section 3: Port Congestion & Replicator Game Blindness (`science_ports` × `T110`) -/

/-- Instantaneous hypergraph port degree `|H_v| = |{j | v ∈ cfg(j)}|` (`science.py:ports`). -/
def portDegree {Agent Port : Type*} [Fintype Agent] [DecidableEq Port]
    (cfg : Agent → Comp13.PortAgent Port) (v : Port) : ℕ :=
  (Finset.univ.filter (fun j : Agent => v = (cfg j).p ∨ v = (cfg j).q)).card

/-- Expected load placed on port `v` by all agents other than `i` under mixed share `x : Agent → ℚ`
    (`science_game.py:ecost`). -/
def expectedOtherLoad {Agent Port : Type*} [Fintype Agent] [DecidableEq Agent] [DecidableEq Port]
    (cfg : Agent → Comp13.PortAgent Port) (x : Agent → ℚ) (i : Agent) (v : Port) : ℚ :=
  ∑ j ∈ Finset.univ.erase i,
    (x j * (if v = (cfg j).p then 1 else 0) + (1 - x j) * (if v = (cfg j).q then 1 else 0))

/-- Replicator congestion vector field `F_i(x) = x_i(1 - x_i)(ecost_i(q_i) - ecost_i(p_i))`
    (`science_game.py:rep`). -/
def congestionField {Agent Port : Type*} [Fintype Agent] [DecidableEq Agent] [DecidableEq Port]
    (cfg : Agent → Comp13.PortAgent Port) (x : Agent → ℚ) (i : Agent) : ℚ :=
  x i * (1 - x i) * (expectedOtherLoad cfg x i (cfg i).q - expectedOtherLoad cfg x i (cfg i).p)

/-- Uniform half-mix port strategy `x_i = 1/2` (`science.py:ports` default `shares`). -/
def halfMix (Agent : Type*) : Agent → ℚ := fun _ => 1 / 2

/-- **Universal `m`-Agent Port-Replicator Half-Mix Theorem (`science_ports`)**:
    For ANY finite agent set `Agent` and 2-port configuration `cfg : Agent → Comp13.PortAgent Port`:
    1. Every agent's replicator drift at `halfMix` equals `((portDegree q_i : ℚ) - (portDegree p_i : ℚ)) / 8`.
    2. `halfMix` is a replicator rest point (`∀ i, congestionField cfg halfMix i = 0`) **if and only if**
       every agent connects two ports of equal hypergraph degree (`∀ i, portDegree p_i = portDegree q_i`). -/
theorem port_replicator_half_mix_rest_iff_equal_degrees
    {Agent Port : Type*} [Fintype Agent] [DecidableEq Agent] [DecidableEq Port]
    (cfg : Agent → Comp13.PortAgent Port) :
    (∀ i : Agent,
      congestionField cfg (halfMix Agent) i =
        ((portDegree cfg (cfg i).q : ℚ) - (portDegree cfg (cfg i).p : ℚ)) / 8) ∧
    ((∀ i : Agent, congestionField cfg (halfMix Agent) i = 0) ↔
     (∀ i : Agent, portDegree cfg (cfg i).p = portDegree cfg (cfg i).q)) := by
  have hterm : ∀ (j : Agent) (v : Port),
      (1 / 2 : ℚ) * (if v = (cfg j).p then 1 else 0) +
      (1 - (1 / 2 : ℚ)) * (if v = (cfg j).q then 1 else 0) =
      (1 / 2 : ℚ) * (if v = (cfg j).p ∨ v = (cfg j).q then 1 else 0) := by
    intro j v
    split
    · next hp =>
      split
      · next hq => exact absurd (hp.symm.trans hq) (cfg j).distinct
      · split
        · norm_num
        · next hor => exact absurd (Or.inl hp) hor
    · next hp =>
      split
      · next hq =>
        split
        · norm_num
        · next hor => exact absurd (Or.inr hq) hor
      · next hq =>
        split
        · next hor => exact absurd hor (not_or.mpr ⟨hp, hq⟩)
        · norm_num
  have hload : ∀ (i : Agent) (v : Port), (v = (cfg i).p ∨ v = (cfg i).q) →
      expectedOtherLoad cfg (halfMix Agent) i v = ((portDegree cfg v : ℚ) - 1) / 2 := by
    intro i v hvi
    dsimp [expectedOtherLoad, halfMix]
    simp_rw [hterm]
    have hadd := Finset.sum_erase_add Finset.univ
      (fun j : Agent => (1 / 2 : ℚ) * (if v = (cfg j).p ∨ v = (cfg j).q then 1 else 0))
      (Finset.mem_univ i)
    have hi_val : (1 / 2 : ℚ) * (if v = (cfg i).p ∨ v = (cfg i).q then 1 else 0) = 1 / 2 := by
      simp [hvi]
    have hfull : (∑ j : Agent, (1 / 2 : ℚ) * (if v = (cfg j).p ∨ v = (cfg j).q then 1 else 0)) =
        (1 / 2 : ℚ) * (portDegree cfg v : ℚ) := by
      rw [← Finset.mul_sum]
      congr 1
      dsimp [portDegree]
      rw [Finset.card_filter]
      push_cast
      rfl
    linarith
  have hfield : ∀ i : Agent,
      congestionField cfg (halfMix Agent) i =
        ((portDegree cfg (cfg i).q : ℚ) - (portDegree cfg (cfg i).p : ℚ)) / 8 := by
    intro i
    dsimp [congestionField, halfMix]
    rw [hload i (cfg i).q (Or.inr rfl), hload i (cfg i).p (Or.inl rfl)]
    ring
  refine ⟨hfield, ?_⟩
  constructor
  · intro h0 i
    have hi := h0 i
    rw [hfield i] at hi
    have hq : (portDegree cfg (cfg i).p : ℚ) = (portDegree cfg (cfg i).q : ℚ) := by linarith
    exact Nat.cast_injective hq
  · intro heq i
    rw [hfield i, heq i]
    ring

/-- Pure port-choice profile `Fin 8` for 3 agents (bit `k` selects `(cfg k).q` when `true`, `(cfg k).p` when `false`). -/
def chosenPort3 {Port : Type*} (cfg : Fin 3 → Comp13.PortAgent Port) (prof : Fin 8) (i : Fin 3) : Port :=
  if ((prof.val >>> i.val) &&& 1) == 1 then (cfg i).q else (cfg i).p

/-- Realized integer load on port `p` under pure 3-agent profile `prof : Fin 8`. -/
def profilePortLoad4 (cfg : Fin 3 → Comp13.PortAgent (Fin 4)) (prof : Fin 8) (p : Fin 4) : ℕ :=
  (decide (chosenPort3 cfg prof 0 = p)).toNat +
  (decide (chosenPort3 cfg prof 1 = p)).toNat +
  (decide (chosenPort3 cfg prof 2 = p)).toNat

/-- Rosenthal quadratic congestion potential `∑_{p=0}^3 load(p)²` (`science.py:ports`). -/
def squaredLoadCost4 (cfg : Fin 3 → Comp13.PortAgent (Fin 4)) (prof : Fin 8) : ℕ :=
  (profilePortLoad4 cfg prof 0) ^ 2 + (profilePortLoad4 cfg prof 1) ^ 2 +
  (profilePortLoad4 cfg prof 2) ^ 2 + (profilePortLoad4 cfg prof 3) ^ 2

/-- Executable pure Nash equilibrium check `∀ i, load(chosen_i) ≤ 1 + load(alt_i)` (`science.py:ports` line 124). -/
def isPureNash4 (cfg : Fin 3 → Comp13.PortAgent (Fin 4)) (prof : Fin 8) : Bool :=
  ObeliskAlgorithm.allFin 3 (fun i =>
    let chosen := chosenPort3 cfg prof i
    let alt := if ((prof.val >>> i.val) &&& 1) == 1 then (cfg i).p else (cfg i).q
    decide (profilePortLoad4 cfg prof chosen ≤ 1 + profilePortLoad4 cfg prof alt))

/-- Number of pure Nash equilibria across all `2³ = 8` pure port-choice profiles (`pure_nash_count`). -/
def pureNashCount4 (cfg : Fin 3 → Comp13.PortAgent (Fin 4)) : ℕ :=
  (List.finRange 8).foldl (fun acc prof => acc + (isPureNash4 cfg prof).toNat) 0

/-- Number of global Rosenthal potential minimizers attaining `squaredLoadCost4 = 3` (`minimizers`). -/
def minCost3Count4 (cfg : Fin 3 → Comp13.PortAgent (Fin 4)) : ℕ :=
  (List.finRange 8).foldl (fun acc prof => acc + (decide (squaredLoadCost4 cfg prof = 3)).toNat) 0

/-- **Dynamic Port Congestion & Pure-Nash Pairwise-Graph Blindness (`science_ports` × `T110`)**:
    At EVERY schedule step `t : ℕ`, `starSchedule t` and `triangleSchedule t` share the exact same
    `K₃` pairwise `Meet` graph, yet:
    - `starSchedule t` has `congestionField = (-1/4, -1/4, -1/4)` (not a half-mix rest) and
      **`4` pure Nash equilibria** (`4` minimum-squared-load profiles),
    - `triangleSchedule t` has `congestionField = (0, 0, 0)` (exact half-mix rest) and
      **`2` pure Nash equilibria** (`2` minimum-squared-load profiles). -/
theorem star_vs_triangle_congestion_and_nash_blindness (t : ℕ) :
    (∀ i j : Fin 3,
      DynamicPorts.MeetAt DynamicPorts.starSchedule t i j ↔
      DynamicPorts.MeetAt DynamicPorts.triangleSchedule t i j) ∧
    (∀ i : Fin 3,
      congestionField (DynamicPorts.starSchedule t) (halfMix (Fin 3)) i = -1 / 4 ∧
      congestionField (DynamicPorts.triangleSchedule t) (halfMix (Fin 3)) i = 0) ∧
    (pureNashCount4 (DynamicPorts.starSchedule t) = 4 ∧
     minCost3Count4 (DynamicPorts.starSchedule t) = 4 ∧
     pureNashCount4 (DynamicPorts.triangleSchedule t) = 2 ∧
     minCost3Count4 (DynamicPorts.triangleSchedule t) = 2) := by
  have hrot_mod : ∀ p : ℕ, DynamicPorts.rotPort4 t p = DynamicPorts.rotPort4 (t % 4) p := by
    intro p
    ext
    dsimp [DynamicPorts.rotPort4]
    omega
  have hpa_ext : ∀ {a b : Comp13.PortAgent (Fin 4)}, a.p = b.p → a.q = b.q → a = b := by
    rintro ⟨ap, aq, _⟩ ⟨bp, bq, _⟩ hp hq
    dsimp at hp hq
    subst hp hq
    rfl
  have hstar_mod : DynamicPorts.starSchedule t = DynamicPorts.starSchedule (t % 4) := by
    funext i
    fin_cases i <;> (apply hpa_ext <;> dsimp [DynamicPorts.starSchedule] <;> exact hrot_mod _)
  have htri_mod : DynamicPorts.triangleSchedule t = DynamicPorts.triangleSchedule (t % 4) := by
    funext i
    fin_cases i <;> (apply hpa_ext <;> dsimp [DynamicPorts.triangleSchedule] <;> exact hrot_mod _)
  refine ⟨fun i j => (DynamicPorts.dynamic_pairwise_graph_blindness).1 t i j, ?_, ?_⟩
  · intro i
    rw [hstar_mod, htri_mod,
        (port_replicator_half_mix_rest_iff_equal_degrees (DynamicPorts.starSchedule (t % 4))).1 i,
        (port_replicator_half_mix_rest_iff_equal_degrees (DynamicPorts.triangleSchedule (t % 4))).1 i]
    have hm : t % 4 < 4 := Nat.mod_lt t (by omega)
    let r : Fin 4 := ⟨t % 4, hm⟩
    have hdeg_star : ∀ (r0 : Fin 4) (i0 : Fin 3),
        portDegree (DynamicPorts.starSchedule r0.val) (DynamicPorts.starSchedule r0.val i0).q = 1 ∧
        portDegree (DynamicPorts.starSchedule r0.val) (DynamicPorts.starSchedule r0.val i0).p = 3 := by
      decide
    have hdeg_tri : ∀ (r0 : Fin 4) (i0 : Fin 3),
        portDegree (DynamicPorts.triangleSchedule r0.val) (DynamicPorts.triangleSchedule r0.val i0).q = 2 ∧
        portDegree (DynamicPorts.triangleSchedule r0.val) (DynamicPorts.triangleSchedule r0.val i0).p = 2 := by
      decide
    rw [(hdeg_star r i).1, (hdeg_star r i).2, (hdeg_tri r i).1, (hdeg_tri r i).2]
    norm_num
  · rw [hstar_mod, htri_mod]
    have hm : t % 4 < 4 := Nat.mod_lt t (by omega)
    have hnash : ∀ r0 : Fin 4,
        pureNashCount4 (DynamicPorts.starSchedule r0.val) = 4 ∧
        minCost3Count4 (DynamicPorts.starSchedule r0.val) = 4 ∧
        pureNashCount4 (DynamicPorts.triangleSchedule r0.val) = 2 ∧
        minCost3Count4 (DynamicPorts.triangleSchedule r0.val) = 2 := by
      decide
    exact hnash ⟨t % 4, hm⟩

/-! ## Section 4: Pearson `χ²`–Impurity Conservation & Bayes Sandwich (`science_information` × `NoisySynthesis`) -/

/-- Prior target marginal `q_i = P(Q = i) = ∑_o tagObsWeight K Q o i` (`science.py:information`). -/
def tagMarginal {H O : Type*} [Fintype H] [Fintype O] {n : ℕ}
    (K : NoisySynthesis.WeightedRecordKernel H O) (Q : H → Fin n) (i : Fin n) : ℚ :=
  ∑ o : O, NoisySynthesis.tagObsWeight K Q o i

/-- Exact Pearson `χ²`-divergence from independent marginals (`science.py:information` line 381). -/
def chiSquaredDivergence {H O : Type*} [Fintype H] [Fintype O] {n : ℕ}
    (K : NoisySynthesis.WeightedRecordKernel H O) (Q : H → Fin n) : ℚ :=
  ∑ o : O, ∑ i : Fin n,
    (NoisySynthesis.tagObsWeight K Q o i - tagMarginal K Q i * NoisySynthesis.obsWeight K o) ^ 2 /
      (tagMarginal K Q i * NoisySynthesis.obsWeight K o)

/-- **Exact Pearson `χ²`–Impurity Conservation & Bayes Sandwich (`science_information` × `NoisySynthesis`)**:
    For any finite stochastic record kernel `K : WeightedRecordKernel H O` and target `Q : H → Fin n` (`0 < n`)
    with strictly positive observation marginals (`∀ o, 0 < obsWeight K o`) and balanced target prior
    (`∀ i, tagMarginal K Q i = 1 / n`):
    1. **Exact Conservation Law:** `chiSquaredDivergence K Q + n * globalCrossImpurity K Q = n - 1`.
    2. **Sharp Range:** `0 ≤ chiSquaredDivergence K Q ≤ n - 1`.
    3. **Endpoint Characterizations:**
       - `chiSquaredDivergence K Q = 0 ↔ ∀ o i, tagObsWeight K Q o i = obsWeight K o / n` (independence),
       - `chiSquaredDivergence K Q = n - 1 ↔ globalBayesError hn K Q = 0` (`Comp10` support-fiber constancy).
    4. **Universal Two-Sided `χ²`–Bayes Error Sandwich:**
       `((n - 1) - chiSquaredDivergence K Q) / (2 * n) ≤ globalBayesError hn K Q ≤ ((n - 1) - chiSquaredDivergence K Q) / n`. -/
theorem balanced_chi_squared_impurity_conservation
    {H O : Type*} [Fintype H] [Fintype O] {n : ℕ} (hn : 0 < n)
    (K : NoisySynthesis.WeightedRecordKernel H O) (Q : H → Fin n)
    (hobs_pos : ∀ o : O, 0 < NoisySynthesis.obsWeight K o)
    (hbal : ∀ i : Fin n, tagMarginal K Q i = 1 / (n : ℚ)) :
    (chiSquaredDivergence K Q + (n : ℚ) * NoisySynthesis.globalCrossImpurity K Q = (n : ℚ) - 1) ∧
    (0 ≤ chiSquaredDivergence K Q ∧ chiSquaredDivergence K Q ≤ (n : ℚ) - 1) ∧
    ((chiSquaredDivergence K Q = 0 ↔
        ∀ (o : O) (i : Fin n), NoisySynthesis.tagObsWeight K Q o i = NoisySynthesis.obsWeight K o / (n : ℚ)) ∧
     (chiSquaredDivergence K Q = (n : ℚ) - 1 ↔
        NoisySynthesis.globalBayesError hn K Q = 0)) ∧
    ((((n : ℚ) - 1) - chiSquaredDivergence K Q) / (2 * (n : ℚ)) ≤ NoisySynthesis.globalBayesError hn K Q ∧
     NoisySynthesis.globalBayesError hn K Q ≤ (((n : ℚ) - 1) - chiSquaredDivergence K Q) / (n : ℚ)) := by
  have hn_q : (0 : ℚ) < (n : ℚ) := Nat.cast_pos.mpr hn
  have hn_ne : (n : ℚ) ≠ 0 := ne_of_gt hn_q
  have hfiber_chi : ∀ o : O,
      (∑ i : Fin n,
        (NoisySynthesis.tagObsWeight K Q o i - tagMarginal K Q i * NoisySynthesis.obsWeight K o) ^ 2 /
          (tagMarginal K Q i * NoisySynthesis.obsWeight K o)) =
      NoisySynthesis.obsWeight K o *
        (((n : ℚ) - 1) - (n : ℚ) * NoisySynthesis.crossMomentImpurity (NoisySynthesis.posterior K Q o)) := by
    intro o
    have hpo_pos : 0 < NoisySynthesis.obsWeight K o := hobs_pos o
    have hpo_ne : NoisySynthesis.obsWeight K o ≠ 0 := ne_of_gt hpo_pos
    have hpost_sum : ∑ i : Fin n, NoisySynthesis.posterior K Q o i = 1 :=
      NoisySynthesis.posterior_sum_one K Q o hpo_pos
    have hterm : ∀ i : Fin n,
        (NoisySynthesis.tagObsWeight K Q o i - tagMarginal K Q i * NoisySynthesis.obsWeight K o) ^ 2 /
          (tagMarginal K Q i * NoisySynthesis.obsWeight K o) =
        NoisySynthesis.obsWeight K o * ((n : ℚ) * (NoisySynthesis.posterior K Q o i) ^ 2 -
                       2 * NoisySynthesis.posterior K Q o i + 1 / (n : ℚ)) := by
      intro i
      have hj : NoisySynthesis.tagObsWeight K Q o i =
          NoisySynthesis.obsWeight K o * NoisySynthesis.posterior K Q o i := by
        dsimp [NoisySynthesis.posterior]
        rw [mul_div_cancel₀ _ hpo_ne]
      rw [hbal i, hj]
      field_simp [hpo_ne, hn_ne]
      ring
    simp_rw [hterm, ← Finset.mul_sum]
    congr 1
    have hsum_inner : (∑ i : Fin n,
        ((n : ℚ) * (NoisySynthesis.posterior K Q o i) ^ 2 -
         2 * NoisySynthesis.posterior K Q o i + 1 / (n : ℚ))) =
        (n : ℚ) * (∑ i : Fin n, (NoisySynthesis.posterior K Q o i) ^ 2) -
        2 * (∑ i : Fin n, NoisySynthesis.posterior K Q o i) +
        (∑ _i : Fin n, (1 / (n : ℚ))) := by
      simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
    have hsum_const : (∑ _i : Fin n, (1 / (n : ℚ))) = 1 := by
      rw [Finset.sum_const, Finset.card_fin, nsmul_eq_mul, mul_one_div_cancel hn_ne]
    have himp_eq : NoisySynthesis.crossMomentImpurity (NoisySynthesis.posterior K Q o) =
        1 - ∑ i : Fin n, (NoisySynthesis.posterior K Q o i) ^ 2 :=
      ((NoisySynthesis.fiber_collision_error_eq_cross_moment_impurity K Q o hpo_pos).2).symm
    rw [hsum_inner, hpost_sum, hsum_const, himp_eq]
    ring
  have hgimp_uncond : NoisySynthesis.globalCrossImpurity K Q =
      ∑ o : O, NoisySynthesis.obsWeight K o *
        NoisySynthesis.crossMomentImpurity (NoisySynthesis.posterior K Q o) := by
    dsimp [NoisySynthesis.globalCrossImpurity]
    refine Finset.sum_congr rfl ?_
    intro o _
    split_ifs with ho
    · rfl
    · exfalso; exact ho (hobs_pos o)
  have hcons : chiSquaredDivergence K Q + (n : ℚ) * NoisySynthesis.globalCrossImpurity K Q = (n : ℚ) - 1 := by
    dsimp [chiSquaredDivergence]
    rw [hgimp_uncond]
    simp_rw [hfiber_chi]
    have hsplit : (∑ o : O, NoisySynthesis.obsWeight K o *
        (((n : ℚ) - 1) - (n : ℚ) * NoisySynthesis.crossMomentImpurity (NoisySynthesis.posterior K Q o))) =
        ((n : ℚ) - 1) * (∑ o : O, NoisySynthesis.obsWeight K o) -
        (n : ℚ) * (∑ o : O, NoisySynthesis.obsWeight K o *
          NoisySynthesis.crossMomentImpurity (NoisySynthesis.posterior K Q o)) := by
      have h1 : ∀ o : O,
          NoisySynthesis.obsWeight K o *
            (((n : ℚ) - 1) - (n : ℚ) * NoisySynthesis.crossMomentImpurity (NoisySynthesis.posterior K Q o)) =
          ((n : ℚ) - 1) * NoisySynthesis.obsWeight K o -
            (n : ℚ) * (NoisySynthesis.obsWeight K o *
              NoisySynthesis.crossMomentImpurity (NoisySynthesis.posterior K Q o)) := by
        intro o; ring
      simp_rw [h1, Finset.sum_sub_distrib, ← Finset.mul_sum]
    rw [hsplit, NoisySynthesis.sum_obsWeight_eq_one K]
    ring
  have hterm_nonneg : ∀ (o : O) (i : Fin n),
      0 ≤ (NoisySynthesis.tagObsWeight K Q o i - tagMarginal K Q i * NoisySynthesis.obsWeight K o) ^ 2 /
            (tagMarginal K Q i * NoisySynthesis.obsWeight K o) := by
    intro o i
    rw [hbal i]
    exact div_nonneg (sq_nonneg _) (mul_nonneg (by positivity) (le_of_lt (hobs_pos o)))
  have hchi_nonneg : 0 ≤ chiSquaredDivergence K Q :=
    Finset.sum_nonneg (fun o _ => Finset.sum_nonneg (fun i _ => hterm_nonneg o i))
  have hsand := NoisySynthesis.global_noisy_use_synthesis_sandwich hn K Q
  have himp_nonneg : 0 ≤ NoisySynthesis.globalCrossImpurity K Q := hsand.1
  have hchi_le : chiSquaredDivergence K Q ≤ (n : ℚ) - 1 := by
    have hpos_prod : 0 ≤ (n : ℚ) * NoisySynthesis.globalCrossImpurity K Q :=
      mul_nonneg (le_of_lt hn_q) himp_nonneg
    linarith
  have himp_from_chi : NoisySynthesis.globalCrossImpurity K Q =
      (((n : ℚ) - 1) - chiSquaredDivergence K Q) / (n : ℚ) := by
    rw [eq_div_iff hn_ne]
    linarith
  refine ⟨hcons, ⟨hchi_nonneg, hchi_le⟩, ⟨?_, ?_⟩, ?_⟩
  · -- χ² = 0 ↔ statistical independence
    constructor
    · intro h0 o i
      have hsum_o0 : ∀ o' ∈ Finset.univ,
          (∑ i' : Fin n,
            (NoisySynthesis.tagObsWeight K Q o' i' - tagMarginal K Q i' * NoisySynthesis.obsWeight K o') ^ 2 /
              (tagMarginal K Q i' * NoisySynthesis.obsWeight K o')) = 0 :=
        (Finset.sum_eq_zero_iff_of_nonneg (fun o' _ =>
          Finset.sum_nonneg (fun i' _ => hterm_nonneg o' i'))).mp h0
      have hsum_i0 := (Finset.sum_eq_zero_iff_of_nonneg (fun i' _ => hterm_nonneg o i')).mp
        (hsum_o0 o (Finset.mem_univ o)) i (Finset.mem_univ i)
      rw [hbal i] at hsum_i0
      have hden_pos : (0 : ℚ) < (1 / (n : ℚ)) * NoisySynthesis.obsWeight K o :=
        mul_pos (one_div_pos.mpr hn_q) (hobs_pos o)
      have hsq0 : (NoisySynthesis.tagObsWeight K Q o i - (1 / (n : ℚ)) * NoisySynthesis.obsWeight K o) ^ 2 = 0 :=
        (div_eq_zero_iff.mp hsum_i0).resolve_right (ne_of_gt hden_pos)
      have hsub0 : NoisySynthesis.tagObsWeight K Q o i - (1 / (n : ℚ)) * NoisySynthesis.obsWeight K o = 0 :=
        mul_self_eq_zero.mp (by simpa [sq] using hsq0)
      linarith [show (1 / (n : ℚ)) * NoisySynthesis.obsWeight K o = NoisySynthesis.obsWeight K o / (n : ℚ) by ring]
    · intro hind
      dsimp [chiSquaredDivergence]
      apply Finset.sum_eq_zero
      intro o _
      apply Finset.sum_eq_zero
      intro i _
      rw [hind o i, hbal i]
      have hsub : NoisySynthesis.obsWeight K o / (n : ℚ) - 1 / (n : ℚ) * NoisySynthesis.obsWeight K o = 0 := by ring
      rw [hsub, sq, zero_mul, zero_div]
  · -- χ² = n - 1 ↔ globalBayesError = 0
    have hzero := (NoisySynthesis.global_zero_error_iff_support_fiber_constancy hn K Q).1
    constructor
    · intro hmax
      have himp0 : NoisySynthesis.globalCrossImpurity K Q = 0 := by
        rw [himp_from_chi, hmax, sub_self, zero_div]
      exact hzero.mpr himp0
    · intro herr0
      have himp0 : NoisySynthesis.globalCrossImpurity K Q = 0 := hzero.mp herr0
      linarith [show (n : ℚ) * NoisySynthesis.globalCrossImpurity K Q = 0 by rw [himp0, mul_zero]]
  · -- Two-sided χ²-Bayes sandwich
    constructor
    · have h1 := hsand.2.1
      rw [himp_from_chi] at h1
      linarith [show (1 / 2 : ℚ) * ((((n : ℚ) - 1) - chiSquaredDivergence K Q) / (n : ℚ)) =
                     (((n : ℚ) - 1) - chiSquaredDivergence K Q) / (2 * (n : ℚ)) by ring]
    · have h2s := hsand.2.2
      rw [himp_from_chi] at h2s
      exact h2s

/-! ## Section 5: `Approval` Syntactic Monoids (`4` Commutative vs `19` Non-Commutative Aperiodic Star-Free) -/

/-- Whether an `ApprovalEvent` trace contains at least one user-confirmed tool call (`consumes askOnce`). -/
def traceHasConfirmedCall {Scope : Type*} : List (StatefulApproval.ApprovalEvent Scope) → Bool
  | [] => false
  | (.call _ conf) :: rest => conf || traceHasConfirmedCall rest
  | .refresh :: rest => traceHasConfirmedCall rest

/-- Whether an `ApprovalEvent` trace contains at least one `.refresh` event (`refreshes expired`). -/
def traceHasRefresh {Scope : Type*} : List (StatefulApproval.ApprovalEvent Scope) → Bool
  | [] => false
  | (.call _ _) :: rest => traceHasRefresh rest
  | .refresh :: _ => true

/-- Canonical 4-element Boolean join-semilattice `(consumed, refreshed)` action on `Comp10.Approval`. -/
def stateMonoidAction (consumed refreshed : Bool) : Comp10.Approval → Comp10.Approval
  | .allow => .allow
  | .deny => .deny
  | .askOnce => if consumed then .deny else .askOnce
  | .askAlways => .askAlways
  | .scoped => .scoped
  | .expired => if refreshed then .allow else .expired

/-- **`Approval` Pure State-Transition Monoid = Order-`4` Boolean Join-Semilattice (`composition`)**:
    Over ANY `[DecidableEq Scope]` and `s₀ : Scope`:
    1. Every event trace `w` of arbitrary length induces `stateMonoidAction (traceHasConfirmedCall w) (traceHasRefresh w)`.
    2. `stateMonoidAction` is a faithful homomorphism from `(Bool × Bool, ||)` into `Approval → Approval`:
       all `4` endomorphisms `(false,false), (true,false), (false,true), (true,true)` are pairwise distinct,
       **commutative** (`f ∘ g = g ∘ f`), and **idempotent** (`f ∘ f = f`)! -/
theorem approval_state_monoid_order_four_boolean_semilattice :
    (∀ {Scope : Type*} [DecidableEq Scope] (s₀ : Scope)
       (w : List (StatefulApproval.ApprovalEvent Scope)) (st : Comp10.Approval),
      StatefulApproval.finalState s₀ st w =
        stateMonoidAction (traceHasConfirmedCall w) (traceHasRefresh w) st) ∧
    (∀ (c₁ r₁ c₂ r₂ : Bool) (st : Comp10.Approval),
      stateMonoidAction c₂ r₂ (stateMonoidAction c₁ r₁ st) =
        stateMonoidAction (c₁ || c₂) (r₁ || r₂) st) ∧
    (∀ (c₁ r₁ c₂ r₂ : Bool),
      (fun st => stateMonoidAction c₁ r₁ st) = (fun st => stateMonoidAction c₂ r₂ st) ↔
        (c₁ = c₂ ∧ r₁ = r₂)) ∧
    (∀ (c₁ r₁ c₂ r₂ : Bool) (st : Comp10.Approval),
      stateMonoidAction c₂ r₂ (stateMonoidAction c₁ r₁ st) =
        stateMonoidAction c₁ r₁ (stateMonoidAction c₂ r₂ st)) ∧
    (∀ (c r : Bool) (st : Comp10.Approval),
      stateMonoidAction c r (stateMonoidAction c r st) = stateMonoidAction c r st) := by
  have hcomp : ∀ (c₁ r₁ c₂ r₂ : Bool) (st : Comp10.Approval),
      stateMonoidAction c₂ r₂ (stateMonoidAction c₁ r₁ st) =
        stateMonoidAction (c₁ || c₂) (r₁ || r₂) st := by
    intro c₁ r₁ c₂ r₂ st
    cases c₁ <;> cases r₁ <;> cases c₂ <;> cases r₂ <;> cases st <;> rfl
  refine ⟨?_, hcomp, ?_, ?_, ?_⟩
  · intro Scope _ s₀ w
    induction w with
    | nil =>
      intro st
      cases st <;> rfl
    | cons ev rest ih =>
      intro st
      have hstep : StatefulApproval.finalState s₀ st (ev :: rest) =
          StatefulApproval.finalState s₀ (StatefulApproval.approvalStep s₀ st ev).2 rest := rfl
      rw [hstep, ih]
      cases ev with
      | call _ conf =>
        dsimp [StatefulApproval.approvalStep, traceHasConfirmedCall, traceHasRefresh]
        cases conf <;> cases st <;>
          cases (traceHasConfirmedCall rest) <;> cases (traceHasRefresh rest) <;> rfl
      | refresh =>
        dsimp [StatefulApproval.approvalStep, traceHasConfirmedCall, traceHasRefresh]
        cases st <;> cases (traceHasConfirmedCall rest) <;> cases (traceHasRefresh rest) <;> rfl
  · intro c₁ r₁ c₂ r₂
    constructor
    · intro heq
      have h_once := congrFun heq .askOnce
      have h_exp := congrFun heq .expired
      revert h_once h_exp
      cases c₁ <;> cases r₁ <;> cases c₂ <;> cases r₂ <;> decide
    · rintro ⟨rfl, rfl⟩; rfl
  · intro c₁ r₁ c₂ r₂ st
    rw [hcomp, hcomp, Bool.or_comm c₁ c₂, Bool.or_comm r₁ r₂]
  · intro c r st
    rw [hcomp, Bool.or_self, Bool.or_self]

/-- Single-event transition on the packed `Fin 12` (`(Comp10.Approval × Bool)`) minimal Moore machine. -/
def moore12Step (e : Fin 5) (idx : Fin 12) : Fin 12 :=
  let stIdx : Fin 6 := ⟨idx.val / 2, by omega⟩
  let r := StatefulApproval.rustPackedTable stIdx e
  ⟨r.2.val * 2 + r.1.toNat, by
    have h2 : r.2.val < 6 := r.2.isLt
    cases r.1 <;> dsimp <;> omega⟩

/-- Multi-step left-to-right word transformation `T_w : Fin 12 → Fin 12` on the 12-state Moore machine. -/
def moore12Trans : List (Fin 5) → Fin 12 → Fin 12
  | [], x => x
  | e :: rest, x => moore12Trans rest (moore12Step e x)

/-- The 19 canonical syntactic transformation words of diameter `≤ 3` discovered by Obelisk `composition`. -/
def moore19Word : Fin 19 → List (Fin 5)
  | 0  => []
  | 1  => [0]
  | 2  => [1]
  | 3  => [2]
  | 4  => [3]
  | 5  => [4]
  | 6  => [0, 0]
  | 7  => [0, 1]
  | 8  => [0, 2]
  | 9  => [0, 3]
  | 10 => [0, 4]
  | 11 => [4, 0]
  | 12 => [4, 1]
  | 13 => [4, 2]
  | 14 => [4, 3]
  | 15 => [0, 4, 0]
  | 16 => [0, 4, 1]
  | 17 => [0, 4, 2]
  | _  => [0, 4, 3]

/-- Executable check whether transformations `w₁, w₂` agree across all `12` Moore states. -/
def moore12TransEqB (f g : Fin 12 → Fin 12) : Bool :=
  ObeliskAlgorithm.allFin 12 (fun x => f x == g x)

/-- Lookup index in `Fin 19` of the right-multiplied generator `T_{moore19Word k} ⊳ e`. -/
def moore19RightStep (k : Fin 19) (e : Fin 5) : Fin 19 :=
  let target : Fin 12 → Fin 12 := fun x => moore12Step e (moore12Trans (moore19Word k) x)
  if moore12TransEqB target (moore12Trans (moore19Word 0)) then 0
  else if moore12TransEqB target (moore12Trans (moore19Word 1)) then 1
  else if moore12TransEqB target (moore12Trans (moore19Word 2)) then 2
  else if moore12TransEqB target (moore12Trans (moore19Word 3)) then 3
  else if moore12TransEqB target (moore12Trans (moore19Word 4)) then 4
  else if moore12TransEqB target (moore12Trans (moore19Word 5)) then 5
  else if moore12TransEqB target (moore12Trans (moore19Word 6)) then 6
  else if moore12TransEqB target (moore12Trans (moore19Word 7)) then 7
  else if moore12TransEqB target (moore12Trans (moore19Word 8)) then 8
  else if moore12TransEqB target (moore12Trans (moore19Word 9)) then 9
  else if moore12TransEqB target (moore12Trans (moore19Word 10)) then 10
  else if moore12TransEqB target (moore12Trans (moore19Word 11)) then 11
  else if moore12TransEqB target (moore12Trans (moore19Word 12)) then 12
  else if moore12TransEqB target (moore12Trans (moore19Word 13)) then 13
  else if moore12TransEqB target (moore12Trans (moore19Word 14)) then 14
  else if moore12TransEqB target (moore12Trans (moore19Word 15)) then 15
  else if moore12TransEqB target (moore12Trans (moore19Word 16)) then 16
  else if moore12TransEqB target (moore12Trans (moore19Word 17)) then 17
  else 18

/-- Count of idempotent elements (`T ∘ T = T`) among the `19` syntactic monoid elements. -/
def moore19IdempotentCount : ℕ :=
  (List.finRange 19).foldl (fun acc k =>
    let T := moore12Trans (moore19Word k)
    acc + (moore12TransEqB (fun x => T (T x)) T).toNat) 0

private lemma moore12Trans_append (w₁ w₂ : List (Fin 5)) (x : Fin 12) :
    moore12Trans (w₁ ++ w₂) x = moore12Trans w₂ (moore12Trans w₁ x) := by
  induction w₁ generalizing x with
  | nil => rfl
  | cons e rest ih =>
    dsimp [moore12Trans]
    exact ih (moore12Step e x)

/-- **`Approval` Moore-12 Syntactic Monoid = Order-`19` Non-Commutative Aperiodic Star-Free Monoid
    (`composition` × Krohn-Rhodes Complexity `0`)**:
    1. **Exact Cardinality `19`:** All `19` canonical transformations `moore12Trans (moore19Word k)`
       are pairwise distinct on `Fin 12`, and **every** event word `w : List (Fin 5)` of arbitrary
       length equals `moore12Trans (moore19Word k)` for a unique `k : Fin 19`.
    2. **Strict Non-Commutativity:** `moore12Trans [0, 2] ≠ moore12Trans [2, 0]` (explaining why
       `((0,2),(4,3))` fails while `((2,0),(4,3))` succeeds in `Approval` 2-probe SOS-DP!).
    3. **`15 / 19` Idempotents & Universal Index-2 Aperiodicity (`T³ = T²`):**
       `moore19IdempotentCount = 15`, and for **every** event word `w : List (Fin 5)` of arbitrary
       horizon length, `T_w ∘ T_w ∘ T_w = T_w ∘ T_w` — proving Krohn-Rhodes group-complexity `= 0`
       (zero cyclic modulo-counting subgroups anywhere in `Approval` authority dynamics)! -/
theorem approval_moore12_syntactic_monoid_nineteen_aperiodic :
    -- 1. All 19 canonical transformations are pairwise distinct
    (∀ i j : Fin 19,
      moore12Trans (moore19Word i) = moore12Trans (moore19Word j) → i = j) ∧
    -- 2. Every arbitrary-length word w ∈ (Fin 5)* maps into the 19 canonical transformations
    (∀ w : List (Fin 5), ∃ k : Fin 19, moore12Trans w = moore12Trans (moore19Word k)) ∧
    -- 3. Strict non-commutativity of execution-observing transitions
    (moore12Trans [0, 2] ≠ moore12Trans [2, 0] ∧ moore12Trans [0, 1] ≠ moore12Trans [1, 0]) ∧
    -- 4. Exact 15/19 idempotents + universal index-2 aperiodicity T_w^3 = T_w^2 across all words w
    (moore19IdempotentCount = 15 ∧
     ∀ (w : List (Fin 5)) (x : Fin 12),
       moore12Trans w (moore12Trans w (moore12Trans w x)) =
         moore12Trans w (moore12Trans w x)) := by
  have hdistinct_b : ObeliskAlgorithm.allFin 19 (fun i =>
      ObeliskAlgorithm.allFin 19 (fun j =>
        (i == j) || !(moore12TransEqB (moore12Trans (moore19Word i)) (moore12Trans (moore19Word j))))) = true := by
    decide
  have hclosed_b : ObeliskAlgorithm.allFin 19 (fun k =>
      ObeliskAlgorithm.allFin 5 (fun e =>
        moore12TransEqB
          (fun x => moore12Step e (moore12Trans (moore19Word k) x))
          (moore12Trans (moore19Word (moore19RightStep k e))))) = true := by
    decide
  have haper_b : ObeliskAlgorithm.allFin 19 (fun k =>
      let T := moore12Trans (moore19Word k)
      moore12TransEqB (fun x => T (T (T x))) (fun x => T (T x))) = true := by
    decide
  have heqB_iff : ∀ f g : Fin 12 → Fin 12, moore12TransEqB f g = true ↔ f = g := by
    intro f g
    dsimp [moore12TransEqB]
    rw [ObeliskAlgorithm.allFin_iff]
    constructor
    · intro hall; funext x; exact beq_iff_eq.mp (hall x)
    · rintro rfl _; exact beq_self_eq_true _
  have hdistinct : ∀ i j : Fin 19,
      moore12Trans (moore19Word i) = moore12Trans (moore19Word j) → i = j := by
    intro i j heq
    have hij := (ObeliskAlgorithm.allFin_iff _).mp
      ((ObeliskAlgorithm.allFin_iff _).mp hdistinct_b i) j
    have hb : moore12TransEqB (moore12Trans (moore19Word i)) (moore12Trans (moore19Word j)) = true :=
      (heqB_iff _ _).mpr heq
    rw [hb] at hij
    simpa using hij
  have hsurj : ∀ w : List (Fin 5), ∃ k : Fin 19, moore12Trans w = moore12Trans (moore19Word k) := by
    intro w
    induction w using List.reverseRecOn with
    | nil =>
      exact ⟨0, rfl⟩
    | append_singleton init e ih =>
      rcases ih with ⟨k, hk⟩
      refine ⟨moore19RightStep k e, ?_⟩
      have hstep_eq : (fun x => moore12Step e (moore12Trans (moore19Word k) x)) =
          moore12Trans (moore19Word (moore19RightStep k e)) :=
        (heqB_iff _ _).mp
          ((ObeliskAlgorithm.allFin_iff _).mp ((ObeliskAlgorithm.allFin_iff _).mp hclosed_b k) e)
      funext x
      rw [moore12Trans_append, hk]
      exact congrFun hstep_eq x
  refine ⟨hdistinct, hsurj, ⟨?_, ?_⟩, ⟨by decide, ?_⟩⟩
  · intro h
    have h4 := congrFun h 8  -- state 8 = (.scoped, false): [0,2] -> (true,false) -> 8, [2,0] -> (false,true) -> 9
    revert h4; decide
  · intro h
    have h4 := congrFun h 4  -- state 4 = (.askOnce, false): [0,1] -> 2 (.deny,false), [1,0] -> 3 (.deny,true)
    revert h4; decide
  · intro w x
    rcases hsurj w with ⟨k, hk⟩
    rw [hk]
    have h19 := (heqB_iff _ _).mp ((ObeliskAlgorithm.allFin_iff _).mp haper_b k)
    exact congrFun h19 x

end Lane3.ObeliskDeepEngine

#print axioms Lane3.ObeliskDeepEngine.star_vs_triangle_parallel_transport_holonomy
#print axioms Lane3.ObeliskDeepEngine.not_exists_rat_sq_eq_five
#print axioms Lane3.ObeliskDeepEngine.projective_three_reflection_involution_vs_golden_irrational
#print axioms Lane3.ObeliskDeepEngine.bm012_pencil_factorization_and_port_alignment
#print axioms Lane3.ObeliskDeepEngine.port_replicator_half_mix_rest_iff_equal_degrees
#print axioms Lane3.ObeliskDeepEngine.star_vs_triangle_congestion_and_nash_blindness
#print axioms Lane3.ObeliskDeepEngine.balanced_chi_squared_impurity_conservation
#print axioms Lane3.ObeliskDeepEngine.approval_state_monoid_order_four_boolean_semilattice
#print axioms Lane3.ObeliskDeepEngine.approval_moore12_syntactic_monoid_nineteen_aperiodic
