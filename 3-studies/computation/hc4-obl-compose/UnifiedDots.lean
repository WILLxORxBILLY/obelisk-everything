import Obelisk.Primitives
import Obelisk.Recovery
import Obelisk.SharedPorts
import Obelisk.Readings.Games.PortGraph
import Obelisk.Readings.Games.Triangle
import ObeliskV6.Forms.Traceless
import ObeliskV6.Forms.SharedPort
import Fundamental

/-!
# Unified Mathematical & Language Bridges for Obelisk (`UnifiedDots.lean`)

Kernel-checked Lean 4.36.0 theorems uniting all five layers of Obelisk and closing
the open bridges identified across Codex sessions `01a288cc`, `01a289f0`, and `obelisk-v7`:

1. **Transvectant–Commutator Exact Bridge (`SharedPorts.lean:41`):**
   `fixPoly (el E) = -2 · form E` and `fixPoly [el E, el F] = -2 · cross E F` over any `CommRing`.
2. **Universal Commutator-Square Trichotomy & Witnessing Theorem (`01a288cc` final question):**
   `sq [X, Y] = (tr(XY))² - 4 · sq X · sq Y`. Consequently, for any shared-port encounter
   `N = [A, B]` (`N ≠ 0, sq N = 0`) and any third agent `C`:
   `sq [C, [A, B]] = (tr(C [A, B]))² ≥ 0` (never interior!), vanishing iff `C` attaches to
   the shared boundary port `ker [A, B]` (3-star hyperedge vs. 3-triangle exterior curl).
3. **Borel Trap & Quadratic Port Compilation:**
   Linear combinations and commutators of agents sharing port `q` stay trapped in the 2D
   Borel subalgebra fixing `q` (cannot eliminate `q` to compile `E_pr`); eliminating `q`
   factors through the degree-4 nonlinear product `2 [p,r] · form(p,q) · form(q,r) = cross(p,q)(q,r) · form(p,r)`.
4. **Exterior Cone Port-Wires & Four-Mark Rewiring = Paid `change` (`x && z`):**
   `Primitives.IsCell p ↔ 0 < 1 - h ≤ r ≤ 1`; on four ordered marks `0 < a < b < c < d ≤ 1`,
   end-exchange exterior-admissibility failure across the four matchings is literally `x && z`.
5. **Single-Judgment `Covers`, Zero-Record Word Memory, & Reversible `E ⊆ W ⊆ F` Criterion:**
   Unifies `recover`, `force`, refusal-aware `reuse`, zero-archive operative words, and
   forward-and-backward reversible congruence.
-/

set_option autoImplicit false

namespace ObeliskUnified

open Obelisk
open Obelisk.ExteriorField
open Obelisk.SharedPorts
open Obelisk.Games
open ObeliskV6.Forms.Traceless
open ObeliskV6.Forms.Traceless.Traceless
open ObeliskV6.Forms.SharedPort
open ObeliskV6.Forms.BinaryForm (Same)

/-! ## 1. Exact Bridge: `ExteriorField.form` / `SharedPorts.cross` ↔ `Triangle.el` / `comm` -/

/-- Fixed-direction polynomial on metric-free `TL α` over any `Lean.Grind.CommRing α`. -/
def tlFixPoly {α : Type} [Lean.Grind.CommRing α] (A : TL α) (w : ExteriorField.Port α) : α :=
  A.c * (w.u * w.u) - 2 * A.a * (w.u * w.v) - A.b * (w.v * w.v)

/-- `tlFixPoly` of an agent `el E` is `-2` times its metric-free binary quadratic `form E`. -/
theorem el_fixPoly_eq_neg_two_form {α : Type} [Lean.Grind.CommRing α]
    (E : Excitation α) (w : ExteriorField.Port α) :
    tlFixPoly (el E) w = -(2 * form E w) := by
  simp only [tlFixPoly, el, form, bracket]
  grind

/-- Proves the unproved reading note in `core/Obelisk/SharedPorts.lean:41`:
    the fixed-direction polynomial of `[el E, el F]` is `-2` times the Jacobian `cross E F`. -/
theorem comm_el_fixPoly_eq_neg_two_cross {α : Type} [Lean.Grind.CommRing α]
    (E F : Excitation α) (w : ExteriorField.Port α) :
    tlFixPoly (Obelisk.Games.comm (el E) (el F)) w = -(2 * cross E F w) := by
  simp only [tlFixPoly, Obelisk.Games.comm, el, cross, bracket]
  grind

/-- Metric-free polynomial square on `TL α` over any `CommRing α` (zero division, zero inner product). -/
def tlSq {α : Type} [Lean.Grind.CommRing α] (A : TL α) : α :=
  A.a * A.a + A.b * A.c

/-- An excitation `el E` has `tlSq (el E) = [E.p, E.q]²` over any `CommRing α`. -/
theorem tlSq_el {α : Type} [Lean.Grind.CommRing α] (E : Excitation α) :
    tlSq (el E) = bracket E.p E.q * bracket E.p E.q := by
  simp only [tlSq, el, bracket]
  grind

/-- Universal metric-free `CommRing` commutator-square identity on `TL α`. -/
theorem tl_comm_sq_identity {α : Type} [Lean.Grind.CommRing α] (X Y : TL α) :
    tlSq (Obelisk.Games.comm X Y) =
      Obelisk.Games.trMul X Y * Obelisk.Games.trMul X Y - 4 * tlSq X * tlSq Y := by
  simp only [tlSq, Obelisk.Games.comm, Obelisk.Games.trMul]
  grind

/-- **Metric-Free `CommRing` Junction Witnessing Identity:**
    Over any `CommRing α` (zero Euclidean transpose, norm, or division), witnessing the
    shared-port junction `comm (el ⟨p, q⟩) (el ⟨q, s⟩)` by any third excitation `C` gives
    `triple (el C) (el ⟨p, q⟩) (el ⟨q, s⟩) = -8 · [p, s] · form C q` and
    `tlSq [el C, [el ⟨p, q⟩, el ⟨q, s⟩]] = 64 · [p, s]² · (form C q)²`,
    which vanishes over any integral domain with `[p, s] ≠ 0` iff `Wired C q` (`form C q = 0`). -/
theorem commring_witness_shared_port_discriminant {α : Type} [Lean.Grind.CommRing α]
    (C : Excitation α) (p q s : ExteriorField.Port α) :
    Obelisk.Games.triple (el C) (el ⟨p, q⟩) (el ⟨q, s⟩) = -(8 * bracket p s * form C q) ∧
      tlSq (Obelisk.Games.comm (el C) (Obelisk.Games.comm (el ⟨p, q⟩) (el ⟨q, s⟩))) =
        64 * (bracket p s * bracket p s) * (form C q * form C q) := by
  refine ⟨?_, ?_⟩
  · simp only [Obelisk.Games.triple, Obelisk.Games.trMul, Obelisk.Games.comm, el, form, bracket]
    grind
  · simp only [tlSq, Obelisk.Games.comm, el, form, bracket]
    grind

/-! ## 2. Universal Commutator-Square Identity & Shared-Port Witnessing Theorem -/

/-- Universal polynomial identity in `sl(2, ℚ)`:
    `sq [X, Y] = (tr(XY))² - 4 · sq X · sq Y`. -/
theorem comm_sq_identity (X Y : Traceless) :
    (Traceless.comm X Y).sq = (Traceless.trMul X Y) * (Traceless.trMul X Y) - 4 * X.sq * Y.sq := by
  simp only [Traceless.comm, Traceless.sq, Traceless.trMul]
  grind

/-- **Commutator Witnessing Identity:** For ANY boundary element `N` (`N.sq = 0`, such as
    `N = [A, B]` for exterior `A, B` sharing one port) and ANY witness `C`,
    `sq [C, N] = (tr(C N))² ≥ 0` — witnessing a boundary interaction never enters the interior! -/
theorem witness_comm_sq_eq_tr_sq (C N : Traceless) (hN : N.sq = 0) :
    (Traceless.comm C N).sq = (Traceless.trMul C N) * (Traceless.trMul C N) ∧
      0 ≤ (Traceless.comm C N).sq := by
  have hId := comm_sq_identity C N
  rw [hN] at hId
  have hEq : (Traceless.comm C N).sq = (Traceless.trMul C N) * (Traceless.trMul C N) := by grind
  refine ⟨hEq, ?_⟩
  rw [hEq]
  exact ObeliskV6.Forms.BinaryForm.sq_nn (Traceless.trMul C N)

/-- For a shared-port pair `(A, B)`, `[C, [A, B]]` has square equal to the square of the
    Cartan triple invariant `tr(C [A, B])`, and vanishes on the boundary iff `tr(C [A, B]) = 0`. -/
theorem witness_shared_port_boundary_iff (A B C : Traceless) (hA : Exterior A)
    (hs : SharesOne A B) :
    (Traceless.comm C (Traceless.comm A B)).sq =
        (Traceless.trMul C (Traceless.comm A B)) * (Traceless.trMul C (Traceless.comm A B)) ∧
      ((Traceless.comm C (Traceless.comm A B)).sq = 0 ↔
        Traceless.trMul C (Traceless.comm A B) = 0) := by
  obtain ⟨_, hsq⟩ := shares_one_forward A B hA hs
  obtain ⟨hEq, _⟩ := witness_comm_sq_eq_tr_sq C (Traceless.comm A B) hsq
  refine ⟨hEq, ?_⟩
  rw [hEq]
  constructor
  · intro h0
    rcases Rat.mul_eq_zero.mp h0 with h | h <;> exact h
  · intro h0
    rw [h0]
    grind

/-- Direct port characterization of `tr(C N) = 0`: when `N = ⟨s·(-k₁k₂), s·k₁², s·(-k₂²)⟩` is the
    canonical square-zero boundary element at port `(k₁, k₂)` (`SharedPort.nil_param`),
    `tr(C N)` is literally `s * C.fixPoly k₁ k₂`! Thus `tr(C N) = 0` iff `(k₁, k₂)` is a port of `C`! -/
theorem trMul_nilpotent_eq_fixPoly (C : Traceless) (s k1 k2 : Rat) :
    let N : Traceless := ⟨s * (-(k1 * k2)), s * (k1 * k1), s * (-(k2 * k2))⟩
    Traceless.trMul C N = s * C.fixPoly k1 k2 := by
  intro N
  simp only [N, Traceless.trMul, fixPoly]
  grind

/-- **Complete Shared-Port Witnessing Dichotomy:**
    For any nonzero square-zero boundary commutator `N` (`N ≠ 0, N.sq = 0`) and any `C`,
    there exists a kernel port `(k₁, k₂)` of `N` such that:
    `sq [C, N] = 0 ↔ tr(C N) = 0 ↔ Port C k₁ k₂`!
    - Common-port 3-star (`Port C k₁ k₂`): `tr(C N) = 0` and `[C, N]` stays on the boundary (`sq = 0`).
    - Non-incident witness (`¬ Port C k₁ k₂`, e.g. 3-triangle): `tr(C N) ≠ 0` and `[C, N]` is strictly exterior (`sq > 0`). -/
theorem witness_boundary_iff_port_attached (C N : Traceless)
    (hN : N ≠ Traceless.zero) (hsq : N.sq = 0) :
    ∃ k1 k2 : Rat, ObeliskV6.Forms.SharedPort.Port N k1 k2 ∧
      ((Traceless.comm C N).sq = 0 ↔ ObeliskV6.Forms.SharedPort.Port C k1 k2) := by
  obtain ⟨s, k1, k2, hk, rfl⟩ := nil_param N hN hsq
  have hs0 : s ≠ 0 := by
    intro hs
    subst hs
    exact hN (by simp [Traceless.zero])
  have hPortN : ObeliskV6.Forms.SharedPort.Port
      ⟨s * (-(k1 * k2)), s * (k1 * k1), s * (-(k2 * k2))⟩ k1 k2 := by
    refine ⟨hk, ?_⟩
    simp only [fixPoly]
    grind
  refine ⟨k1, k2, hPortN, ?_⟩
  obtain ⟨hEq, _⟩ := witness_comm_sq_eq_tr_sq C _ hsq
  have hTr := trMul_nilpotent_eq_fixPoly C s k1 k2
  dsimp at hTr
  rw [hEq, hTr]
  constructor
  · intro h0
    refine ⟨hk, ?_⟩
    have hsf : s * C.fixPoly k1 k2 = 0 := by
      rcases Rat.mul_eq_zero.mp h0 with h | h <;> exact h
    rcases Rat.mul_eq_zero.mp hsf with h | h
    · exact absurd h hs0
    · exact h
  · rintro ⟨_, hfix⟩
    rw [hfix]
    grind

/-! ## 3. The Borel Trap & Nonlinear Quadratic Port Compilation -/

/-- Linear addition of traceless operators. -/
def tlAdd (X Y : Traceless) : Traceless := ⟨X.a + Y.a, X.b + Y.b, X.c + Y.c⟩

/-- **Borel Linear Trap:** Any linear combination of operators fixing port `(u, w)` still fixes `(u, w)`. -/
theorem borel_linear_preserves_port (X Y : Traceless) (α β u w : Rat)
    (hX : X.fixPoly u w = 0) (hY : Y.fixPoly u w = 0) :
    (tlAdd (smul α X) (smul β Y)).fixPoly u w = 0 := by
  have hlin : (tlAdd (smul α X) (smul β Y)).fixPoly u w = α * X.fixPoly u w + β * Y.fixPoly u w := by
    simp only [tlAdd, smul, fixPoly]
    grind
  rw [hlin, hX, hY]
  grind

/-- **Borel Commutator Trap:** The commutator `[X, Y]` of two operators fixing port `(u, w)`
    not only fixes `(u, w)`, it **annihilates** `(u, w)` (`[X, Y] (u, w) = (0, 0)`), so `(u, w)` remains a port!
    Consequently, no linear or Lie-algebraic combination of agents sharing port `q` can EVER
    eliminate `q` to produce a composed exterior wire `E_pr` that does not fix `q`. -/
theorem borel_comm_preserves_port (X Y : Traceless) (u w : Rat)
    (hX : ObeliskV6.Forms.SharedPort.Port X u w) (hY : ObeliskV6.Forms.SharedPort.Port Y u w) :
    (Traceless.comm X Y).app u w = (0, 0) ∧ (Traceless.comm X Y).fixPoly u w = 0 := by
  have hkill := comm_kills_common X Y u w hX hY
  refine ⟨hkill, ?_⟩
  rw [fixPoly_wedge, hkill]
  grind

/-- **Nonlinear Quadratic Port Compilation Identity:**
    Eliminating shared port `q` from `A = ⟨p, q⟩` and `B = ⟨q, r⟩` to compile `E_pr = ⟨p, r⟩`
    holds via degree-4 nonlinear product across the shared-port boundary cross form (`cross_shared`):
    `2 [p, r] · form ⟨p, q⟩ w · form ⟨q, r⟩ w = cross ⟨p, q⟩ ⟨q, r⟩ w · form ⟨p, r⟩ w`. -/
theorem quadratic_port_compilation {α : Type} [Lean.Grind.CommRing α]
    (p q r w : ExteriorField.Port α) :
    2 * bracket p r * (form ⟨p, q⟩ w * form ⟨q, r⟩ w) =
      cross ⟨p, q⟩ ⟨q, r⟩ w * form ⟨p, r⟩ w := by
  rw [cross_shared]
  simp only [form, bracket]
  grind

/-! ## 4. Exterior Cone Wires & Four-Mark Rewiring Obstruction = Paid `change` (`x && z`) -/

/-- Under `a = 1 - p.h` and `b = p.r`, `Primitives.IsCell p` over `ℚ` is bijectively an ordered
    boundary port-wire `0 < a ≤ b ≤ 1`, and `OnLateralInterface p` is the diagonal `0 < a ≤ 1 ∧ a = b`. -/
theorem exterior_cell_wire_iff {Θ : Type} (p : Pt Rat Θ) :
    (IsCell p ↔ (0 < 1 - p.h ∧ 1 - p.h ≤ p.r ∧ p.r ≤ 1)) ∧
    (OnLateralInterface p ↔ (0 < 1 - p.h ∧ 1 - p.h ≤ 1 ∧ p.r = 1 - p.h)) := by
  simp only [IsCell, IsExteriorSite, TwoSetpointAdmissible, InCone, radialSetpoint,
    verticalSetpoint, OnLateralInterface]
  constructor <;> constructor <;> intro h <;> grind

/-- Given four ordered marks `a, b, c, d` on one meridian, the four 2-wire states indexed by
    `(x, z) : Bool × Bool` after end-exchange:
    - `(false, false)` → reference exterior pair `(a, c)` and `(b, d)`
    - `(true,  false)` → end-exchanged `(a, d)` and `(b, c)`
    - `(false, true)`  → end-exchanged `(a, c)` and `(b, d)`
    - `(true,  true)`  → end-exchanged `(a, d)` and `(c, b)` (from `(a, b) | (c, d)`!) -/
def endExchangeAdmissible (a b c d : Rat) : Bool → Bool → Prop
  | false, false => (0 < a ∧ a ≤ c ∧ c ≤ 1) ∧ (0 < b ∧ b ≤ d ∧ d ≤ 1)
  | true,  false => (0 < a ∧ a ≤ d ∧ d ≤ 1) ∧ (0 < b ∧ b ≤ c ∧ c ≤ 1)
  | false, true  => (0 < a ∧ a ≤ c ∧ c ≤ 1) ∧ (0 < b ∧ b ≤ d ∧ d ≤ 1)
  | true,  true  => (0 < a ∧ a ≤ d ∧ d ≤ 1) ∧ (0 < c ∧ c ≤ b ∧ b ≤ 1)

/-- **Four-Mark Rewiring Theorem:** For any strictly ordered meridian marks `0 < a < b < c < d ≤ 1`,
    end-exchange fails exterior admissibility **if and only if `(x && z) = true`**!
    This connects the geometric 4-mark matching obstruction directly to the paid nonlinear
    `change` (`AND`) gate of `Cut.lean` and `Calculus.lean`. -/
theorem four_mark_rewiring_failure_iff_and (a b c d : Rat)
    (ha : 0 < a) (hab : a < b) (hbc : b < c) (hcd : c < d) (hd : d ≤ 1)
    (x z : Bool) :
    (¬ endExchangeAdmissible a b c d x z) ↔ (x && z) = true := by
  cases x <;> cases z <;> simp only [endExchangeAdmissible, Bool.and_self, Bool.and_false,
    Bool.false_and] <;> constructor <;> intro h <;> grind

/-! ## 5. Unified Preservation (`Covers`), Zero-Record Word Memory, & Reversible `E ⊆ W ⊆ F` -/

/-- Universal single checker predicate (`stripped-01a288cc/Cut.lean`). -/
def Covers {X Y Z : Type} (r : X → Y) (q : X → Z) : Prop :=
  ∀ x y, r x = r y → q x = q y

/-- `Covers` is definitionally the fibre condition of `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem covers_iff_recovery {X Y Z : Type} (r : X → Y) (q : X → Z) :
    Covers r q ↔ ∃ decode : { y : Y // ∃ x, r x = y } → Z, ∀ x, decode ⟨r x, x, rfl⟩ = q x :=
  (Obelisk.recovery_iff_constant_on_fibres r q).symm

/-- Action continuation trajectory (`word-memory-01a288cc/Word.lean`). -/
def futureView {H Act Out : Type} (step : H → Act → H) (view : H → Out) (h : H) :
    List Act → Out
  | [] => view h
  | act :: rest => futureView step view (step h act) rest

/-- **Zero-Record Operative Word Memory + Reversible Compression Dichotomy (`E ⊆ W ⊆ F`):**
    For bijective actions `step · act`, an operative word `W : H → Code` simultaneously:
    1. Needs **zero auxiliary historical archive** for all future observations (`Covers W (futureView step view)`), AND
    2. Realizes every action `act` as an **injective (reversible) transition** on attained codes
       (`∀ x y, W (step x act) = W (step y act) → W x = W y`)
    **if and only if** `Covers W view` and `W` is a two-sided action congruence
    (`∀ act x y, W x = W y ↔ W (step x act) = W (step y act)`). -/
theorem zero_record_reversible_iff {H Act Code Out : Type}
    (step : H → Act → H) (view : H → Out) (W : H → Code) :
    (Covers W (futureView step view) ∧
      (∀ act x y, Covers W (fun h => W (step h act)) ∧ (W (step x act) = W (step y act) → W x = W y))) ↔
      (Covers W view ∧ ∀ act x y, W x = W y ↔ W (step x act) = W (step y act)) := by
  constructor
  · rintro ⟨hFut, hBi⟩
    refine ⟨?_, ?_⟩
    · intro x y hW
      exact congrFun (hFut x y hW) []
    · intro act x y
      constructor
      · intro hW
        exact (hBi act x y).1 x y hW
      · intro hStep
        exact (hBi act x y).2 hStep
  · rintro ⟨hView, hCong⟩
    refine ⟨?_, ?_⟩
    · intro x y hW
      funext acts
      induction acts generalizing x y with
      | nil => exact hView x y hW
      | cons act rest ih => exact ih (step x act) (step y act) ((hCong act x y).mp hW)
    · intro act x y
      refine ⟨fun u v hW => (hCong act u v).mp hW, fun hStep => (hCong act x y).mpr hStep⟩

/-! ## 6. State Exists Iff Active Calculation Across At Least Two Distinct Ends of a Line -/

/-- On `Primitives.Pt`, an admissible cell has **two distinct boundary ends**
    (`radialSetpoint p ≠ verticalSetpoint p`) if and only if it lies strictly off the
    1-point boundary collapse (`0 < 1 - p.h < p.r ≤ 1`). When `p.r = 1 - p.h`, both ends
    collapse into a single boundary point (`radialSetpoint p = verticalSetpoint p`). -/
theorem cell_two_distinct_ends_iff {Θ : Type} (p : Pt Rat Θ) :
    (IsCell p ∧ radialSetpoint p ≠ verticalSetpoint p) ↔
      (0 < 1 - p.h ∧ 1 - p.h < p.r ∧ p.r ≤ 1) := by
  have hCell := (exterior_cell_wire_iff p).1
  rw [hCell]
  simp only [radialSetpoint, verticalSetpoint, ne_eq, Pt.mk.injEq]
  constructor <;> intro h <;> grind

/-- An excitation `E = ⟨p, q⟩` defines a strict exterior line (`norm E < 0`) **if and only if**
    its two boundary ends are distinct directions (`¬ Coincide E.p E.q`). -/
theorem excitation_strict_line_iff (E : Excitation Rat) :
    norm E < 0 ↔ ¬ Coincide E.p E.q := by
  have hle := norm_nonpos E
  have hzero := norm_eq_zero_iff E
  constructor
  · intro hlt hcoin
    have hz : norm E = 0 := hzero.mpr hcoin
    grind
  · intro hne
    have hnz : norm E ≠ 0 := fun hz => hne (hzero.mp hz)
    grind

/-- **No Idle State Theorem (`State Exists ↔ Active Calculation Across Two Distinct Ends`):**
    Suppose `A : Traceless` has two distinct boundary ends `(u, w)` and `(u', w')` (`¬ Same u w u' w'`)
    with eigenvalues `l₁, l₂` (`A (u, w) = l₁ (u, w)` and `A (u', w') = l₂ (u', w')`).
    1. Tracelessness forces `l₂ = -l₁` and `A.sq = l₁ * l₁`.
    2. If there is **no differential calculation** between the two ends (`l₁ = l₂`, i.e., idle),
       then `A = Traceless.zero` — **no state exists**.
    3. A nonzero state `A ≠ Traceless.zero` exists across those two ends **if and only if**
       `l₁ ≠ l₂` (active opposition `l₁ ≠ 0`, equivalently `0 < A.sq`). -/
theorem state_exists_iff_active_two_ends (A : Traceless) (l₁ l₂ u w u' w' : Rat)
    (h1 : A.app u w = (l₁ * u, l₁ * w))
    (h2 : A.app u' w' = (l₂ * u', l₂ * w'))
    (hd : ¬ Same u w u' w') :
    l₂ = -l₁ ∧ A.sq = l₁ * l₁ ∧
      (l₁ = l₂ → A = Traceless.zero) ∧
      (A ≠ Traceless.zero ↔ (l₁ ≠ l₂ ∧ 0 < A.sq)) := by
  simp only [Traceless.app, Prod.mk.injEq] at h1 h2
  simp only [Same] at hd
  have hsum : (l₁ + l₂) * (u * w' - w * u') = 0 := by grind
  have hl2 : l₂ = -l₁ := by
    rcases Rat.mul_eq_zero.mp hsum with h0 | h0
    · grind
    · exact absurd h0 hd
  have hdet : u * w' - w * u' ≠ 0 := hd
  have ha_eq : (A.a * (u * w' - w * u') - l₁ * (u * w' + w * u')) = 0 := by grind
  have hb_eq : (A.b * (u * w' - w * u') + 2 * l₁ * (u * u')) = 0 := by grind
  have hc_eq : (A.c * (u * w' - w * u') - 2 * l₁ * (w * w')) = 0 := by grind
  have hsq_mul : (A.sq - l₁ * l₁) * ((u * w' - w * u') * (u * w' - w * u')) = 0 := by
    simp only [Traceless.sq]
    grind
  have hsq : A.sq = l₁ * l₁ := by
    rcases Rat.mul_eq_zero.mp hsq_mul with h0 | h0
    · grind
    · rcases Rat.mul_eq_zero.mp h0 with h | h <;> exact absurd h hdet
  have hidle : l₁ = l₂ → A = Traceless.zero := by
    intro heq
    have hl1_zero : l₁ = 0 := by grind
    have ha0 : A.a * (u * w' - w * u') = 0 := by grind
    have hb0 : A.b * (u * w' - w * u') = 0 := by grind
    have hc0 : A.c * (u * w' - w * u') = 0 := by grind
    obtain ⟨a, b, c⟩ := A
    simp only [Traceless.zero, Traceless.mk.injEq]
    refine ⟨?_, ?_, ?_⟩
    · rcases Rat.mul_eq_zero.mp ha0 with e | e; exact e; exact absurd e hdet
    · rcases Rat.mul_eq_zero.mp hb0 with e | e; exact e; exact absurd e hdet
    · rcases Rat.mul_eq_zero.mp hc0 with e | e; exact e; exact absurd e hdet
  refine ⟨hl2, hsq, hidle, ?_⟩
  constructor
  · intro hne
    have hneq : l₁ ≠ l₂ := fun heq => hne (hidle heq)
    have hl1_nz : l₁ ≠ 0 := by grind
    have hpos : 0 < l₁ * l₁ := ObeliskV6.Forms.BinaryForm.sq_pos l₁ hl1_nz
    exact ⟨hneq, by rw [hsq]; exact hpos⟩
  · rintro ⟨_, hpos⟩ hzero
    subst hzero
    simp only [Traceless.zero, Traceless.sq] at hpos
    grind

#print axioms el_fixPoly_eq_neg_two_form
#print axioms comm_el_fixPoly_eq_neg_two_cross
#print axioms tlSq_el
#print axioms tl_comm_sq_identity
#print axioms commring_witness_shared_port_discriminant
#print axioms comm_sq_identity
#print axioms witness_comm_sq_eq_tr_sq
#print axioms witness_shared_port_boundary_iff
#print axioms witness_boundary_iff_port_attached
#print axioms borel_linear_preserves_port
#print axioms borel_comm_preserves_port
#print axioms quadratic_port_compilation
#print axioms exterior_cell_wire_iff
#print axioms four_mark_rewiring_failure_iff_and
#print axioms covers_iff_recovery
#print axioms zero_record_reversible_iff
#print axioms cell_two_distinct_ends_iff
#print axioms excitation_strict_line_iff
#print axioms state_exists_iff_active_two_ends

end ObeliskUnified
