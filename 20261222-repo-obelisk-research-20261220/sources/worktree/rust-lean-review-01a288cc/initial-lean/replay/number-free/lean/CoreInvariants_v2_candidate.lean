/-!
# Obelisk v4 Core Invariants — Kernel-Checked Source Code (Lean 4.36.0 Core Only)

Zero Mathlib, zero `sorry`, zero `admit`, zero `native_decide`, zero `axiom`.
Proves the complete three-pillar foundation:

1. **Combinatorial Pillar**: Polarized boundary screens `(A, R)`, stateful Markov-blanket
   lenses with opaque internal state spaces (`S₁ × S₂` = "two stay two"), serial trace-generating
   composition (`∘`), parallel juxtaposition (`⊗`), derived partial contraction (`∘_K`),
   categorical unit/associativity laws, the **2D Interchange Law** (order-independent timeless
   tiling), bidirectional domain-preservation transport, exact `rfl` unification with
   `SetpointSignal.coupledTick`, and general Markov-blanket screen factorization.

2. **Logical Pillar**: Graded resource transduction (`Mismatch M`, `Flux J`, `Constraint C`,
   `Slack S`) across protected polycausal sectors `Q`: First-Law conservation, Second-Law
   slack monotonicity (`ΔS ≥ 0`), resource preorder transitivity & tensor additivity, free
   `Constraint → Slack` relaxation, impossibility of spontaneous `Slack → Constraint`,
   zero-drive stasis, **Exogenous Boundary Necessity** for unbounded constraint growth,
   **Polycausal Sector Isolation**, constructive finite-step convergence of contractive
   homeostatic traces (Levin TOTE), invariant preservation of non-stationary coherent/recurrent
   traces (quantum games / interferometric memory), strict regime disjointness, Shreesha–Levin
   competency masking & out-of-setpoint unmasking, and non-commutative boundary babbling.

3. **Geometric Pillar**: Conical two-setpoint incidence (`0 < x ≤ y ≤ 1` exterior cells,
   `x = y` interface `Γ₀`, `0 < y < x ≤ 1` strict interior, external apex `A` in neither field),
   acyclic scale ordering of exterior pasting vs. `Γ₀`-crossing feedback cycles, mirror swap
   bijection `Φ`, discrete cohomology on 2-cell plaquettes (`d⁰` gauge invariance, `d¹ ∘ d⁰ = 0`,
   non-zero curvature `Ω ≠ 0` forbidding static potentials, signed cocycle pasting additivity,
   `H⁰` common-mode blindness of pure consistency checks, and `2 × 2` plaquette invisibility
   to 1D endpoint marginals).

4. **Inhabitance & Non-Vacuity**: Concrete witnesses inhabiting every definition and regime.
-/

namespace ObeliskCore

/-! ============================================================================
    PILLAR I: COMBINATORIAL — SCREENS, MARKOV-BLANKET LENSES & 2D TILING
    ============================================================================ -/

/-- A 0-cell boundary screen: forward active alphabet `A` and backward sensory reply alphabet `R`. -/
structure Screen where
  A : Type
  R : Type

namespace Screen

/-- Empty / trivial boundary screen (monoidal unit `I`). -/
def unit : Screen := ⟨Unit, Unit⟩

/-- Parallel tensor of two boundary screens (`X ⊗ Y`). -/
def tensor (X Y : Screen) : Screen := ⟨X.A × Y.A, X.R × Y.R⟩

infixr:70 " ⊗ₛ " => Screen.tensor

/-- Bidirectional domain admissibility predicate on a screen `X`. -/
structure Dom (X : Screen) where
  validA : X.A → Prop
  validR : X.R → Prop

def Dom.tensor {X Y : Screen} (dX : Dom X) (dY : Dom Y) : Dom (X ⊗ₛ Y) where
  validA := fun p => dX.validA p.1 ∧ dY.validA p.2
  validR := fun p => dX.validR p.1 ∧ dY.validR p.2

end Screen

/-- A 1-cell Expression: a stateful Markov-blanket lens between screens `X` and `Y`
    with an opaque internal configuration space `S`. -/
structure Lens (X Y : Screen) where
  S   : Type
  act : S → X.A → Y.A
  upd : S → X.A → Y.R → X.R × S

namespace Lens

/-- Identity lens on screen `X`. -/
def id (X : Screen) : Lens X X where
  S   := Unit
  act := fun _ x => x
  upd := fun _ _ r => (r, ())

/-- Symmetric braiding lens `X ⊗ Y ↔ Y ⊗ X`. -/
def braid (X Y : Screen) : Lens (X ⊗ₛ Y) (Y ⊗ₛ X) where
  S   := Unit
  act := fun _ p => (p.2, p.1)
  upd := fun _ _ r => ((r.2, r.1), ())

/-- Serial composition `e₂ ∘ e₁` across shared screen `K`.
    Internal state space is the factored product `e₁.S × e₂.S` ("two stay two"),
    and internalizing `K` automatically closes the bidirectional feedback trace `Tr_K`:
    `k⁺ = act₁(s₁, x⁺)` feeds `e₂`, and `k⁻ = (upd₂(s₂, k⁺, y⁻)).1` feeds back into `e₁`. -/
def comp {X K Y : Screen} (e₂ : Lens K Y) (e₁ : Lens X K) : Lens X Y where
  S   := e₁.S × e₂.S
  act := fun s x => e₂.act s.2 (e₁.act s.1 x)
  upd := fun s x yr =>
    let ka := e₁.act s.1 x
    let kr_s2 := e₂.upd s.2 ka yr
    let xr_s1 := e₁.upd s.1 x kr_s2.1
    (xr_s1.1, (xr_s1.2, kr_s2.2))

infixr:80 " ∘ₗ " => Lens.comp

/-- Parallel juxtaposition `e₁ ⊗ e₂` (uncoupled side-by-side placement). -/
def tensor {X₁ Y₁ X₂ Y₂ : Screen} (e₁ : Lens X₁ Y₁) (e₂ : Lens X₂ Y₂) :
    Lens (X₁ ⊗ₛ X₂) (Y₁ ⊗ₛ Y₂) where
  S   := e₁.S × e₂.S
  act := fun s x => (e₁.act s.1 x.1, e₂.act s.2 x.2)
  upd := fun s x r =>
    let u₁ := e₁.upd s.1 x.1 r.1
    let u₂ := e₂.upd s.2 x.2 r.2
    ((u₁.1, u₂.1), (u₁.2, u₂.2))

infixr:75 " ⊗ₗ " => Lens.tensor

/-- Associator lens `(X ⊗ Y) ⊗ Z ↔ X ⊗ (Y ⊗ Z)`. -/
def assocR (X Y Z : Screen) : Lens ((X ⊗ₛ Y) ⊗ₛ Z) (X ⊗ₛ (Y ⊗ₛ Z)) where
  S   := Unit
  act := fun _ p => (p.1.1, (p.1.2, p.2))
  upd := fun _ _ r => (((r.1, r.2.1), r.2.2), ())

/-- General partial contraction `e₂ ∘_K e₁` along shared screen `K`, leaving unmatched
    ports `Y₁` and `X₂` open: derived canonically from `⊗ₗ`, `∘ₗ`, `assocR`, and `id`. -/
def wireK {X₁ Y₁ K X₂ Y₂ : Screen}
    (e₁ : Lens X₁ (Y₁ ⊗ₛ K)) (e₂ : Lens (K ⊗ₛ X₂) Y₂) :
    Lens (X₁ ⊗ₛ X₂) (Y₁ ⊗ₛ Y₂) :=
  (Lens.id Y₁ ⊗ₗ e₂) ∘ₗ Lens.assocR Y₁ K X₂ ∘ₗ (e₁ ⊗ₗ Lens.id X₂)

/-- Two lenses are behaviorally isomorphic (`e₁ ≃ₗ e₂`) when a bijection between their
    internal state spaces intertwines both `act` and `upd` identically. -/
structure Iso {X Y : Screen} (e₁ e₂ : Lens X Y) where
  toFun    : e₁.S → e₂.S
  invFun   : e₂.S → e₁.S
  leftInv  : ∀ s, invFun (toFun s) = s
  rightInv : ∀ s, toFun (invFun s) = s
  act_eq   : ∀ s x, e₂.act (toFun s) x = e₁.act s x
  upd_out  : ∀ s x r, (e₂.upd (toFun s) x r).1 = (e₁.upd s x r).1
  upd_st   : ∀ s x r, (e₂.upd (toFun s) x r).2 = toFun (e₁.upd s x r).2

def Iso.refl {X Y : Screen} (e : Lens X Y) : Iso e e where
  toFun    := fun s => s
  invFun   := fun s => s
  leftInv  := fun _ => rfl
  rightInv := fun _ => rfl
  act_eq   := fun _ _ => rfl
  upd_out  := fun _ _ _ => rfl
  upd_st   := fun _ _ _ => rfl

def Iso.symm {X Y : Screen} {e₁ e₂ : Lens X Y} (h : Iso e₁ e₂) : Iso e₂ e₁ where
  toFun    := h.invFun
  invFun   := h.toFun
  leftInv  := h.rightInv
  rightInv := h.leftInv
  act_eq   := fun s x => by
    have h1 := h.act_eq (h.invFun s) x
    rw [h.rightInv s] at h1
    exact h1.symm
  upd_out  := fun s x r => by
    have h1 := h.upd_out (h.invFun s) x r
    rw [h.rightInv s] at h1
    exact h1.symm
  upd_st   := fun s x r => by
    have h1 := h.upd_st (h.invFun s) x r
    rw [h.rightInv s] at h1
    have h2 := congrArg h.invFun h1
    rw [h.leftInv] at h2
    exact h2.symm

def Iso.trans {X Y : Screen} {e₁ e₂ e₃ : Lens X Y} (h₁ : Iso e₁ e₂) (h₂ : Iso e₂ e₃) :
    Iso e₁ e₃ where
  toFun    := fun s => h₂.toFun (h₁.toFun s)
  invFun   := fun s => h₁.invFun (h₂.invFun s)
  leftInv  := fun s => by rw [h₂.leftInv, h₁.leftInv]
  rightInv := fun s => by rw [h₁.rightInv, h₂.rightInv]
  act_eq   := fun s x => by rw [h₂.act_eq, h₁.act_eq]
  upd_out  := fun s x r => by rw [h₂.upd_out, h₁.upd_out]
  upd_st   := fun s x r => by rw [h₂.upd_st, h₁.upd_st]

/-- Right unit law: `e ∘ id_X ≃ e`. -/
def comp_id_right {X Y : Screen} (e : Lens X Y) : Iso (e ∘ₗ Lens.id X) e where
  toFun    := fun s => s.2
  invFun   := fun s => ((), s)
  leftInv  := fun ⟨(), _⟩ => rfl
  rightInv := fun _ => rfl
  act_eq   := fun _ _ => rfl
  upd_out  := fun _ _ _ => rfl
  upd_st   := fun _ _ _ => rfl

/-- Left unit law: `id_Y ∘ e ≃ e`. -/
def comp_id_left {X Y : Screen} (e : Lens X Y) : Iso (Lens.id Y ∘ₗ e) e where
  toFun    := fun s => s.1
  invFun   := fun s => (s, ())
  leftInv  := fun ⟨_, ()⟩ => rfl
  rightInv := fun _ => rfl
  act_eq   := fun _ _ => rfl
  upd_out  := fun _ _ _ => rfl
  upd_st   := fun _ _ _ => rfl

/-- Associativity of trace-generating composition: `(e₃ ∘ e₂) ∘ e₁ ≃ e₃ ∘ (e₂ ∘ e₁)`. -/
def comp_assoc {W X Y Z : Screen} (e₃ : Lens Y Z) (e₂ : Lens X Y) (e₁ : Lens W X) :
    Iso ((e₃ ∘ₗ e₂) ∘ₗ e₁) (e₃ ∘ₗ (e₂ ∘ₗ e₁)) where
  toFun    := fun ⟨s₁, ⟨s₂, s₃⟩⟩ => ⟨⟨s₁, s₂⟩, s₃⟩
  invFun   := fun ⟨⟨s₁, s₂⟩, s₃⟩ => ⟨s₁, ⟨s₂, s₃⟩⟩
  leftInv  := fun ⟨_, ⟨_, _⟩⟩ => rfl
  rightInv := fun ⟨⟨_, _⟩, _⟩ => rfl
  act_eq   := fun _ _ => rfl
  upd_out  := fun _ _ _ => rfl
  upd_st   := fun _ _ _ => rfl

/-- THE 2D INTERCHANGE LAW (Timeless Order-Independent Combinatorial Tiling):
    Composing `f₂ ∘ f₁` and `g₂ ∘ g₁` first and then juxtaposing in parallel is
    canonically isomorphic to juxtaposing `f₁ ⊗ g₁` and `f₂ ⊗ g₂` first and then
    composing across `K₁ ⊗ K₂`. Attachment order cannot change compiled dynamics. -/
def interchange_law {X₁ K₁ Y₁ X₂ K₂ Y₂ : Screen}
    (f₂ : Lens K₁ Y₁) (f₁ : Lens X₁ K₁) (g₂ : Lens K₂ Y₂) (g₁ : Lens X₂ K₂) :
    Iso ((f₂ ∘ₗ f₁) ⊗ₗ (g₂ ∘ₗ g₁)) ((f₂ ⊗ₗ g₂) ∘ₗ (f₁ ⊗ₗ g₁)) where
  toFun    := fun ⟨⟨sf₁, sf₂⟩, ⟨sg₁, sg₂⟩⟩ => ⟨⟨sf₁, sg₁⟩, ⟨sf₂, sg₂⟩⟩
  invFun   := fun ⟨⟨sf₁, sg₁⟩, ⟨sf₂, sg₂⟩⟩ => ⟨⟨sf₁, sf₂⟩, ⟨sg₁, sg₂⟩⟩
  leftInv  := fun ⟨⟨_, _⟩, ⟨_, _⟩⟩ => rfl
  rightInv := fun ⟨⟨_, _⟩, ⟨_, _⟩⟩ => rfl
  act_eq   := fun _ _ => rfl
  upd_out  := fun _ _ _ => rfl
  upd_st   := fun _ _ _ => rfl

/-- Two-Stay-Two Theorem: Composing `e₂ ∘ e₁` retains lossless, non-collapsing projections
    back to both constituent state spaces `e₁.S` and `e₂.S`, and each constituent's local
    state transition factors strictly through its own `upd` on the shared screen `K`. -/
theorem two_stay_two_factorization {X K Y : Screen} (e₂ : Lens K Y) (e₁ : Lens X K)
    (s₁ : e₁.S) (s₂ : e₂.S) (x : X.A) (yr : Y.R) :
    let step := (e₂ ∘ₗ e₁).upd (s₁, s₂) x yr
    let ka := e₁.act s₁ x
    let kr := (e₂.upd s₂ ka yr).1
    step.2.1 = (e₁.upd s₁ x kr).2 ∧ step.2.2 = (e₂.upd s₂ ka yr).2 :=
  ⟨rfl, rfl⟩

/-- Gate 2 (Bidirectional Screen Closure + State Invariant Preservation):
    A lens `e : X ↔ Y` is screen-sound wrt state invariant `inv` and screen domains
    `(dX, dY)` iff valid forward inputs produce valid forward outputs, and valid
    forward inputs + valid backward replies produce valid upstream replies while
    preserving `inv`. -/
structure PreservesScreen {X Y : Screen} (e : Lens X Y)
    (inv : e.S → Prop) (dX : Screen.Dom X) (dY : Screen.Dom Y) : Prop where
  act_closed : ∀ s x, inv s → dX.validA x → dY.validA (e.act s x)
  upd_closed : ∀ s x yr, inv s → dX.validA x → dY.validR yr →
                 dX.validR (e.upd s x yr).1 ∧ inv (e.upd s x yr).2

/-- Compositional Compilation Theorem (HoTT / Bidirectional `PreservesDomain` Transport):
    If `e₁` compiles across `(dX, dK)` and `e₂` compiles across `(dK, dY)`, their
    trace-generating composition `e₂ ∘ e₁` compiles across `(dX, dY)` under the
    product blanket invariant `inv₁ × inv₂`. -/
theorem preservesScreen_comp {X K Y : Screen}
    {e₁ : Lens X K} {e₂ : Lens K Y}
    {inv₁ : e₁.S → Prop} {inv₂ : e₂.S → Prop}
    {dX : Screen.Dom X} {dK : Screen.Dom K} {dY : Screen.Dom Y}
    (h₁ : PreservesScreen e₁ inv₁ dX dK)
    (h₂ : PreservesScreen e₂ inv₂ dK dY) :
    PreservesScreen (e₂ ∘ₗ e₁) (fun s => inv₁ s.1 ∧ inv₂ s.2) dX dY where
  act_closed := fun s x ⟨hi₁, hi₂⟩ hx =>
    h₂.act_closed s.2 (e₁.act s.1 x) hi₂ (h₁.act_closed s.1 x hi₁ hx)
  upd_closed := fun s x yr ⟨hi₁, hi₂⟩ hx hyr => by
    have hka : dK.validA (e₁.act s.1 x) := h₁.act_closed s.1 x hi₁ hx
    have hu₂ := h₂.upd_closed s.2 (e₁.act s.1 x) yr hi₂ hka hyr
    have hu₁ := h₁.upd_closed s.1 x (e₂.upd s.2 (e₁.act s.1 x) yr).1 hi₁ hx hu₂.1
    exact ⟨hu₁.1, ⟨hu₁.2, hu₂.2⟩⟩

/-- Parallel Compilation Theorem: `PreservesScreen` is closed under `⊗ₗ`. -/
theorem preservesScreen_tensor {X₁ Y₁ X₂ Y₂ : Screen}
    {e₁ : Lens X₁ Y₁} {e₂ : Lens X₂ Y₂}
    {inv₁ : e₁.S → Prop} {inv₂ : e₂.S → Prop}
    {dX₁ : Screen.Dom X₁} {dY₁ : Screen.Dom Y₁}
    {dX₂ : Screen.Dom X₂} {dY₂ : Screen.Dom Y₂}
    (h₁ : PreservesScreen e₁ inv₁ dX₁ dY₁)
    (h₂ : PreservesScreen e₂ inv₂ dX₂ dY₂) :
    PreservesScreen (e₁ ⊗ₗ e₂) (fun s => inv₁ s.1 ∧ inv₂ s.2)
      (Screen.Dom.tensor dX₁ dX₂) (Screen.Dom.tensor dY₁ dY₂) where
  act_closed := fun s x ⟨hi₁, hi₂⟩ ⟨hx₁, hx₂⟩ =>
    ⟨h₁.act_closed s.1 x.1 hi₁ hx₁, h₂.act_closed s.2 x.2 hi₂ hx₂⟩
  upd_closed := fun s x yr ⟨hi₁, hi₂⟩ ⟨hx₁, hx₂⟩ ⟨hyr₁, hyr₂⟩ => by
    have hu₁ := h₁.upd_closed s.1 x.1 yr.1 hi₁ hx₁ hyr₁
    have hu₂ := h₂.upd_closed s.2 x.2 yr.2 hi₂ hx₂ hyr₂
    exact ⟨⟨hu₁.1, hu₂.1⟩, ⟨hu₁.2, hu₂.2⟩⟩

/-- Braiding is involutive: `braid Y X ∘ braid X Y ≃ id (X ⊗ Y)`. -/
def braid_involutive (X Y : Screen) :
    Iso (Lens.braid Y X ∘ₗ Lens.braid X Y) (Lens.id (X ⊗ₛ Y)) where
  toFun    := fun _ => ()
  invFun   := fun _ => ((), ())
  leftInv  := fun ⟨(), ()⟩ => rfl
  rightInv := fun () => rfl
  act_eq   := fun _ ⟨_, _⟩ => rfl
  upd_out  := fun _ _ ⟨_, _⟩ => rfl
  upd_st   := fun _ _ _ => rfl

/-- Identity screen preserves any `Screen.Dom`. -/
theorem preservesScreen_id {X : Screen} (dX : Screen.Dom X) :
    PreservesScreen (Lens.id X) (fun _ => True) dX dX where
  act_closed := fun _ _ _ hx => hx
  upd_closed := fun _ _ _ _ _ hyr => ⟨hyr, trivial⟩

/-- Associator lens preserves tensor `Screen.Dom`. -/
theorem preservesScreen_assocR {X Y Z : Screen}
    (dX : Screen.Dom X) (dY : Screen.Dom Y) (dZ : Screen.Dom Z) :
    PreservesScreen (Lens.assocR X Y Z) (fun _ => True)
      (Screen.Dom.tensor (Screen.Dom.tensor dX dY) dZ)
      (Screen.Dom.tensor dX (Screen.Dom.tensor dY dZ)) where
  act_closed := fun _ _ _ ⟨⟨hx, hy⟩, hz⟩ => ⟨hx, ⟨hy, hz⟩⟩
  upd_closed := fun _ _ _ _ _ ⟨hrx, ⟨hry, hrz⟩⟩ => ⟨⟨⟨hrx, hry⟩, hrz⟩, trivial⟩

/-- Partial Contraction Compilation Theorem:
    `wireK e₁ e₂` (`e₂ ∘_K e₁`) automatically preserves bidirectional screen domains
    `(dX₁ ⊗ dX₂) ↔ (dY₁ ⊗ dY₂)` whenever `e₁` and `e₂` preserve their respective boundaries. -/
theorem preservesScreen_wireK {X₁ Y₁ K X₂ Y₂ : Screen}
    {e₁ : Lens X₁ (Y₁ ⊗ₛ K)} {e₂ : Lens (K ⊗ₛ X₂) Y₂}
    {inv₁ : e₁.S → Prop} {inv₂ : e₂.S → Prop}
    {dX₁ : Screen.Dom X₁} {dY₁ : Screen.Dom Y₁} {dK : Screen.Dom K}
    {dX₂ : Screen.Dom X₂} {dY₂ : Screen.Dom Y₂}
    (h₁ : PreservesScreen e₁ inv₁ dX₁ (Screen.Dom.tensor dY₁ dK))
    (h₂ : PreservesScreen e₂ inv₂ (Screen.Dom.tensor dK dX₂) dY₂) :
    ∃ invW : (Lens.wireK e₁ e₂).S → Prop,
      PreservesScreen (Lens.wireK e₁ e₂) invW
        (Screen.Dom.tensor dX₁ dX₂) (Screen.Dom.tensor dY₁ dY₂) := by
  have h_bot := preservesScreen_tensor h₁ (preservesScreen_id dX₂)
  have h_mid := preservesScreen_comp h_bot (preservesScreen_assocR dY₁ dK dX₂)
  have h_top := preservesScreen_tensor (preservesScreen_id dY₁) h₂
  exact ⟨_, preservesScreen_comp h_mid h_top⟩

end Lens

/-! ### Exact Bridge to `SetpointSignal.coupledTick` & General Markov Blanket Factorization -/

/-- Exact reproduction of `Obelisk.coupledTick` from `Obelisk/Readings/SetpointSignal.lean`. -/
def coupledTick {E I P R : Type} (port : E → P) (add : E → E → R → E)
    (ext : E → E) (back : I → R) (inside : I → P → I) (s : E × I) : E × I :=
  (add (ext s.1) s.1 (back s.2), inside s.2 (port s.1))

/-- Standard additive `SetpointSignal.coupledTick` specialization (`add : E → E → E`). -/
def setpointCoupledTick {E I P : Type} (port : E → P) (add : E → E → E)
    (ext : E → E) (back : I → E) (inside : I → P → I) (s : E × I) : E × I :=
  (add (ext s.1) (back s.2), inside s.2 (port s.1))

/-- Exterior Moore lens across boundary screen `⟨P, E⟩`. -/
def exteriorMooreLens {E P : Type} (port : E → P) (add : E → E → E) (ext : E → E) :
    Lens Screen.unit ⟨P, E⟩ where
  S   := E
  act := fun s _ => port s
  upd := fun s _ r => ((), add (ext s) r)

/-- Sealed Interior Moore lens across boundary screen `⟨P, E⟩`. -/
def interiorMooreLens {E I P : Type} (back : I → E) (inside : I → P → I) :
    Lens ⟨P, E⟩ Screen.unit where
  S   := I
  act := fun _ _ => ()
  upd := fun u p _ => (back u, inside u p)

/-- EXACT BRIDGE THEOREM (`rfl`):
    Closing an exterior lens against a sealed interior lens via `Lens.comp` across `Γ₀`
    is DEFINITIONALLY EQUAL (`rfl`) to `SetpointSignal.coupledTick`. -/
theorem lens_comp_eq_setpointCoupledTick {E I P : Type}
    (port : E → P) (add : E → E → E) (ext : E → E) (back : I → E) (inside : I → P → I)
    (s : E × I) :
    ((interiorMooreLens back inside ∘ₗ exteriorMooreLens port add ext).upd s () ()).2 =
      setpointCoupledTick port add ext back inside s :=
  rfl

/-- Iterated autonomous ticks of a closed composite lens `Lens unit unit`. -/
def runClosed (c : Lens Screen.unit Screen.unit) : Nat → c.S → c.S
  | 0,     s => s
  | n + 1, s => (c.upd (runClosed c n s) () ()).2

/-- GENERAL MARKOV-BLANKET CONDITIONAL INDEPENDENCE / SCREEN FACTORIZATION THEOREM:
    Let `e` and `e'` be ANY two exterior lenses coupled across screen `K` to the same
    interior lens `env`. If `R_sim : e.S → e'.S → Prop` is a screen-bisimulation
    (states emit identical active writes on `K` and preserve `R_sim` under identical
    replies from `K`), then for ALL step counts `n`, the interior trajectories are
    BIT-IDENTICAL and their active screen writes remain identical — regardless of how
    arbitrarily `e` and `e'` differ inside their private state spaces `e.S`, `e'.S`! -/
theorem markov_blanket_screen_factorization {K : Screen}
    (e e' : Lens Screen.unit K) (env : Lens K Screen.unit)
    (R_sim : e.S → e'.S → Prop)
    (h_act : ∀ s₁ s₁', R_sim s₁ s₁' → e.act s₁ () = e'.act s₁' ())
    (h_upd : ∀ s₁ s₁' kr, R_sim s₁ s₁' →
               R_sim (e.upd s₁ () kr).2 (e'.upd s₁' () kr).2)
    (s₁ : e.S) (s₁' : e'.S) (u : env.S) (h₀ : R_sim s₁ s₁') (n : Nat) :
    let a := runClosed (env ∘ₗ e) n (s₁, u)
    let b := runClosed (env ∘ₗ e') n (s₁', u)
    R_sim a.1 b.1 ∧ a.2 = b.2 ∧ e.act a.1 () = e'.act b.1 () := by
  induction n with
  | zero =>
    exact ⟨h₀, rfl, h_act s₁ s₁' h₀⟩
  | succ k ih =>
    obtain ⟨hr, hi, ha⟩ := ih
    let ak := runClosed (env ∘ₗ e) k (s₁, u)
    let bk := runClosed (env ∘ₗ e') k (s₁', u)
    have h_env : env.upd ak.2 (e.act ak.1 ()) () = env.upd bk.2 (e'.act bk.1 ()) () := by
      change env.upd ak.2 (e.act ak.1 ()) () = env.upd bk.2 (e'.act bk.1 ()) ()
      rw [hi, ha]
    have h_kr : (env.upd ak.2 (e.act ak.1 ()) ()).1 = (env.upd bk.2 (e'.act bk.1 ()) ()).1 :=
      congrArg Prod.fst h_env
    have h_si : (env.upd ak.2 (e.act ak.1 ()) ()).2 = (env.upd bk.2 (e'.act bk.1 ()) ()).2 :=
      congrArg Prod.snd h_env
    have hr_next : R_sim ((env ∘ₗ e).upd ak () ()).2.1 ((env ∘ₗ e').upd bk () ()).2.1 := by
      change R_sim (e.upd ak.1 () (env.upd ak.2 (e.act ak.1 ()) ()).1).2
                   (e'.upd bk.1 () (env.upd bk.2 (e'.act bk.1 ()) ()).1).2
      rw [h_kr]
      exact h_upd ak.1 bk.1 _ hr
    exact ⟨hr_next, h_si, h_act _ _ hr_next⟩


/-! ============================================================================
    PILLAR II: LOGICAL — GRADED RESOURCE TRANSDUCTION & TRACE CLASSIFICATION
    ============================================================================ -/

/-- Four canonical resource modes indexed over protected polycausal sectors `Q`:
    `M` = Mismatch / Potential, `J` = Flux / Activity, `C` = Constraint / Bound Order,
    `S` = Slack / Dissipated Multiplicity. -/
structure Resource (Q : Type) where
  M : Q → Int
  J : Q → Int
  C : Q → Int
  S : Q → Int

namespace Resource

/-- Non-negativity of all four canonical modes in sector `q`. -/
def NonNeg {Q : Type} (r : Resource Q) (q : Q) : Prop :=
  0 ≤ r.M q ∧ 0 ≤ r.J q ∧ 0 ≤ r.C q ∧ 0 ≤ r.S q

/-- Componentwise parallel sum of resources across uncoupled juxtaposition (`⊗`). -/
def add {Q : Type} (r₁ r₂ : Resource Q) : Resource Q where
  M := fun q => r₁.M q + r₂.M q
  J := fun q => r₁.J q + r₂.J q
  C := fun q => r₁.C q + r₂.C q
  S := fun q => r₁.S q + r₂.S q

/-- Total Sector Capacity `H = M + J + C + S` (First-Law accounting quantity). -/
def total {Q : Type} (r : Resource Q) (q : Q) : Int :=
  r.M q + r.J q + r.C q + r.S q

/-- Structured / Free Capacity (Exergy) `F = M + J + C = H - S`. -/
def free {Q : Type} (r : Resource Q) (q : Q) : Int :=
  r.M q + r.J q + r.C q

/-- Admissible single-sector transition under exogenous boundary inflow `ext ≥ 0`
    and internal cross-sector transduction `trans` (`trans = 0` when uncoupled):
    1. First Law (Conservation): `H' = H + ext + trans`
    2. Second Law (Asymmetric Grade / Monotonicity): `S' ≥ S` (Slack never decreases). -/
structure SectorStep {Q : Type} (r r' : Resource Q) (q : Q) (ext trans : Int) : Prop where
  ext_nonneg : 0 ≤ ext
  first_law  : r'.total q = r.total q + ext + trans
  second_law : r.S q ≤ r'.S q

/-- Transitivity of admissible transitions (Resource Preorder `⪰`):
    Sequential steps compose with additive exogenous inflows, additive cross-sector
    transductions, and monotonic slack accumulation. -/
theorem sectorStep_trans {Q : Type} {r₁ r₂ r₃ : Resource Q} {q : Q}
    {e₁ t₁ e₂ t₂ : Int}
    (h₁ : SectorStep r₁ r₂ q e₁ t₁) (h₂ : SectorStep r₂ r₃ q e₂ t₂) :
    SectorStep r₁ r₃ q (e₁ + e₂) (t₁ + t₂) where
  ext_nonneg := Int.add_nonneg h₁.ext_nonneg h₂.ext_nonneg
  first_law  := by
    have f1 := h₁.first_law
    have f2 := h₂.first_law
    omega
  second_law := Int.le_trans h₁.second_law h₂.second_law

/-- Additivity over parallel juxtaposition (`⊗`): parallel admissible transitions
    satisfy the exact same First- and Second-Law structure on `r₁.add r₂`. -/
theorem sectorStep_tensor {Q : Type} {a a' b b' : Resource Q} {q : Q}
    {ea ta eb tb : Int}
    (ha : SectorStep a a' q ea ta) (hb : SectorStep b b' q eb tb) :
    SectorStep (a.add b) (a'.add b') q (ea + eb) (ta + tb) where
  ext_nonneg := Int.add_nonneg ha.ext_nonneg hb.ext_nonneg
  first_law  := by
    have fa := ha.first_law
    have fb := hb.first_law
    dsimp [total, add] at fa fb ⊢
    omega
  second_law := by
    have sa := ha.second_law
    have sb := hb.second_law
    dsimp [add]
    omega

/-- Free Relaxation (`Constraint → Slack`):
    Dropping structural constraint `δ ≥ 0` into slack is ALWAYS admissible in an
    isolated closed sector (`ext = 0`, `trans = 0`). -/
theorem constraint_to_slack_admissible {Q : Type} [DecidableEq Q] (r : Resource Q) (q : Q)
    (δ : Int) (hδ : 0 ≤ δ) :
    let r' : Resource Q :=
      { M := r.M
        J := r.J
        C := fun q' => if q' = q then r.C q - δ else r.C q'
        S := fun q' => if q' = q then r.S q + δ else r.S q' }
    SectorStep r r' q 0 0 := by
  refine ⟨Int.le_refl 0, ?_, ?_⟩
  · dsimp [total]; simp; omega
  · dsimp; simp; omega

/-- FUNDAMENTAL TRANSDUCTION BOUND (Impossibility of Spontaneous `Slack → Constraint`):
    In any uncoupled (`trans = 0`) step, Constraint growth `C' - C` is bounded above by
    consumed Mismatch + Flux plus exogenous inflow:
    `C' - C ≤ ext - ((M' - M) + (J' - J))`.
    In particular, in a closed step (`ext = 0`) that does not consume Mismatch or Flux
    (`M' ≥ M` and `J' ≥ J`), `C' ≤ C` strictly (`Slack` can NEVER convert back into `Constraint`). -/
theorem constraint_growth_bound {Q : Type} {r r' : Resource Q} {q : Q} {ext : Int}
    (h : SectorStep r r' q ext 0) :
    r'.C q - r.C q ≤ ext - ((r'.M q - r.M q) + (r'.J q - r.J q)) := by
  have f := h.first_law
  have s := h.second_law
  unfold total at f
  omega

theorem no_spontaneous_slack_to_constraint {Q : Type} {r r' : Resource Q} {q : Q}
    (h : SectorStep r r' q 0 0) (hM : r.M q ≤ r'.M q) (hJ : r.J q ≤ r'.J q) :
    r'.C q ≤ r.C q := by
  have b := constraint_growth_bound h
  omega

/-- ZERO-DRIVE STASIS THEOREM (No Perpetual Motion):
    In a closed uncoupled sector (`ext = 0, trans = 0`) with zero driving Mismatch (`M = 0`)
    and zero active Flux (`J = 0`), if `r'` stays non-negative and does not cannibalize
    existing Constraint (`C' ≥ C`), then NOTHING CAN MOVE:
    `M' = 0 ∧ J' = 0 ∧ C' = C ∧ S' = S`. -/
theorem zero_drive_stasis {Q : Type} {r r' : Resource Q} {q : Q}
    (h_step : SectorStep r r' q 0 0) (h_nn : r'.NonNeg q)
    (hM0 : r.M q = 0) (hJ0 : r.J q = 0) (hC_keep : r.C q ≤ r'.C q) :
    r'.M q = 0 ∧ r'.J q = 0 ∧ r'.C q = r.C q ∧ r'.S q = r.S q := by
  obtain ⟨hM', hJ', _, _⟩ := h_nn
  have f := h_step.first_law
  have s := h_step.second_law
  unfold total at f
  refine ⟨by omega, by omega, by omega, by omega⟩

/-- EXOGENOUS BOUNDARY NECESSITY THEOREM:
    Starting from valid state `r₀`, no finite chain of uncoupled transitions can achieve
    Constraint growth `rₙ.C q - r₀.C q > r₀.M q + r₀.J q` unless cumulative exogenous
    boundary inflow across `Γ₀` is strictly positive (`ext_total > 0`). -/
theorem exogenous_necessity_for_constraint_growth {Q : Type} {r₀ rₙ : Resource Q} {q : Q}
    {ext_total : Int}
    (h_chain : SectorStep r₀ rₙ q ext_total 0)
    (h_nn : rₙ.NonNeg q)
    (h_exceeds : r₀.M q + r₀.J q < rₙ.C q - r₀.C q) :
    0 < ext_total := by
  obtain ⟨hMn, hJn, _, _⟩ := h_nn
  have b := constraint_growth_bound h_chain
  omega

/-- POLYCAUSAL SECTOR ISOLATION THEOREM (Why Evolution Does Not Collapse to One Scalar):
    Let `q₁ ≠ q₂` be two uncoupled sectors (`trans(q₂) = 0`). Even if sector `q₁` holds
    arbitrarily large Mismatch surplus `r.M q₁ ≥ K`, if sector `q₂` has zero local drive
    (`M(q₂) = 0, J(q₂) = 0, ext(q₂) = 0`) and valid non-negative output, Constraint in `q₂`
    CANNOT increase (`r'.C q₂ ≤ r.C q₂`). Surplus in one sector never buys structure in an
    uncoupled sector. -/
theorem polycausal_sector_isolation {Q : Type} {r r' : Resource Q} (q₁ q₂ : Q)
    (K : Int) (_h_surplus : K ≤ r.M q₁)
    (h_q2_closed : SectorStep r r' q₂ 0 0) (h_q2_nn : r'.NonNeg q₂)
    (hM2 : r.M q₂ = 0) (hJ2 : r.J q₂ = 0) :
    r'.C q₂ ≤ r.C q₂ := by
  obtain ⟨hM2', hJ2', _, _⟩ := h_q2_nn
  have b := constraint_growth_bound h_q2_closed
  omega

/-- COUPLED TRANSDUCER CONSERVATION & CROSS-SECTOR UNLOCK THEOREM:
    When an explicit 1-cell transducer couples `q₁ ↔ q₂` conservatively (`t₁ + t₂ = 0`,
    `ext₁ = ext₂ = 0`), then:
    1. Joint capacity `H(q₁) + H(q₂)` is strictly conserved.
    2. Joint slack `S(q₁) + S(q₂)` never decreases.
    3. Consuming Mismatch in `q₁` CAN pay for strict Constraint growth `C'(q₂) > C(q₂)`
       even when `M(q₂) = J(q₂) = 0` (impossible without the transducer!). -/
theorem coupled_transducer_conservation {Q : Type} {r r' : Resource Q} {q₁ q₂ : Q}
    {t₁ t₂ : Int}
    (h₁ : SectorStep r r' q₁ 0 t₁) (h₂ : SectorStep r r' q₂ 0 t₂)
    (h_bal : t₁ + t₂ = 0) :
    (r'.total q₁ + r'.total q₂ = r.total q₁ + r.total q₂) ∧
    (r.S q₁ + r.S q₂ ≤ r'.S q₁ + r'.S q₂) ∧
    (r'.C q₂ - r.C q₂ ≤ -((r'.M q₁ - r.M q₁) + (r'.J q₁ - r.J q₁) + (r'.C q₁ - r.C q₁))
                        - ((r'.M q₂ - r.M q₂) + (r'.J q₂ - r.J q₂))) := by
  have f₁ := h₁.first_law
  have f₂ := h₂.first_law
  have s₁ := h₁.second_law
  have s₂ := h₂.second_law
  dsimp [total] at f₁ f₂ ⊢
  refine ⟨by omega, by omega, by omega⟩

end Resource

/-! ### Closed-Trace Compilation Regimes,Masking & Non-Commutative Boundary Babbling -/

/-- Exact dynamical regimes of an autonomous closed trace `T : St → St` wrt a non-negative
    mismatch functional `V : St → Nat` (`V s = 0` = homeostatic attractor). -/
def IsContractiveTrace {St : Type} (T : St → St) (V : St → Nat) : Prop :=
  (∀ s, V s = 0 → V (T s) = 0) ∧ (∀ s, 0 < V s → V (T s) < V s)

def IsCoherentTrace {St W : Type} (T : St → St) (inv : St → W) : Prop :=
  (∀ s, inv (T s) = inv s) ∧ (∀ s, T s ≠ s)

def IsDivergentTrace {St : Type} (T : St → St) (V : St → Nat) : Prop :=
  ∀ s, V s < V (T s)

/-- Iterated trace step `T^[n]`. -/
def iterStep {St : Type} (T : St → St) : Nat → St → St
  | 0,     s => s
  | n + 1, s => T (iterStep T n s)

/-- CONSTRUCTIVE HOMEOSTATIC CONVERGENCE THEOREM (Levin TOTE):
    Every contractive trace reaches zero mismatch `V (T^[k] s) = 0` whenever `V s ≤ k`,
    in particular in at most `N = V s₀` steps, and remains locked at `V = 0` thereafter. -/
theorem contractive_converges_within_bound {St : Type} {T : St → St} {V : St → Nat}
    (h : IsContractiveTrace T V) :
    ∀ k s, V s ≤ k → V (iterStep T k s) = 0 := by
  intro k
  induction k with
  | zero =>
    intro s hs
    exact Nat.eq_zero_of_le_zero hs
  | succ k ih =>
    intro s hs
    have h_iter : ∀ n x, iterStep T (n + 1) x = iterStep T n (T x) := by
      intro n
      induction n with
      | zero => intro _; rfl
      | succ m ihm => intro x; exact congrArg T (ihm x)
    rw [h_iter k s]
    by_cases h0 : V s = 0
    · apply ih (T s)
      rw [h.1 s h0]
      exact Nat.zero_le k
    · have hpos : 0 < V s := Nat.pos_of_ne_zero h0
      have hlt : V (T s) < V s := h.2 s hpos
      apply ih (T s)
      omega

theorem contractive_reaches_attractor {St : Type} {T : St → St} {V : St → Nat}
    (h : IsContractiveTrace T V) (s₀ : St) :
    V (iterStep T (V s₀) s₀) = 0 :=
  contractive_converges_within_bound h (V s₀) s₀ (Nat.le_refl _)

/-- COHERENT ORBIT INVARIANCE WITHOUT STATIC FIXED POINT (Quantum Game / Memory Mode):
    A coherent trace conserves `inv` identically across all `n` ticks while having zero
    static fixed points (`T (T^[n] s₀) ≠ T^[n] s₀` for all `n`) — proving formally why
    naive static point-fixpoint compilation wrongly rejects valid conservative traces. -/
theorem coherent_conserves_without_fixpoint {St W : Type} {T : St → St} {inv : St → W}
    (h : IsCoherentTrace T inv) (s₀ : St) (n : Nat) :
    inv (iterStep T n s₀) = inv s₀ ∧ T (iterStep T n s₀) ≠ iterStep T n s₀ := by
  constructor
  · induction n with
    | zero => rfl
    | succ k ih => rw [iterStep, h.1, ih]
  · exact h.2 (iterStep T n s₀)

/-- RUNAWAY DIVERGENCE GROWTH THEOREM:
    Along a divergent trace, mismatch grows strictly at least linearly (`V s₀ + n ≤ V (T^[n] s₀)`). -/
theorem divergent_unbounded_growth {St : Type} {T : St → St} {V : St → Nat}
    (h : IsDivergentTrace T V) (s₀ : St) (n : Nat) :
    V s₀ + n ≤ V (iterStep T n s₀) := by
  induction n with
  | zero => simp [iterStep]
  | succ k ih =>
    have hstep := h (iterStep T k s₀)
    unfold iterStep
    omega

/-- STRICT REGIME DISJOINTNESS THEOREM:
    Contractive (on active `V s₀ > 0`), Coherent (`V`-conserving), and Divergent traces
    are pairwise mutually exclusive. -/
theorem trace_regimes_disjoint {St : Type} (T : St → St) (V : St → Nat) (s₀ : St)
    (h_active : 0 < V s₀) :
    ¬(IsContractiveTrace T V ∧ IsCoherentTrace T V) ∧
    ¬(IsContractiveTrace T V ∧ IsDivergentTrace T V) ∧
    ¬(IsCoherentTrace T V ∧ IsDivergentTrace T V) := by
  refine ⟨?_, ?_, ?_⟩
  · intro ⟨hc, hcoh⟩
    have h1 := hc.2 s₀ h_active
    have h2 := hcoh.1 s₀
    omega
  · intro ⟨hc, hdiv⟩
    have h1 := hc.2 s₀ h_active
    have h2 := hdiv s₀
    omega
  · intro ⟨hcoh, hdiv⟩
    have h1 := hcoh.1 s₀
    have h2 := hdiv s₀
    omega

/-- SHREESHA–LEVIN COMPETENCY MASKING & OUT-OF-SETPOINT UNMASKING THEOREM:
    Let `e_true` (`y = 2x`) and `e_masked` (`y = x + s`, where internal plastic offset `s`
    adapts toward setpoint `x₀`) share screen `Int ↔ Int`. After one plastic update at
    familiar probe `x₀`, `e_masked` matches `e_true` identically at `x₀` (competency masking!),
    yet an exogenous switched probe `x₁ ≠ x₀` immediately exposes the structural defect. -/
def trueLinearLens : Lens ⟨Int, Int⟩ ⟨Int, Int⟩ where
  S   := Unit
  act := fun _ x => 2 * x
  upd := fun _ _ r => (r, ())

def maskedPlasticLens : Lens ⟨Int, Int⟩ ⟨Int, Int⟩ where
  S   := Int
  act := fun s x => x + s
  upd := fun s x target => (target - (x + s), target - x)

theorem shreesha_levin_masking_and_unmasking (x₀ x₁ s₀ : Int) (hne : x₁ ≠ x₀) :
    let s_adapted := (maskedPlasticLens.upd s₀ x₀ (trueLinearLens.act () x₀)).2
    -- 1. Masked at familiar setpoint `x₀`: outputs are indistinguishable
    maskedPlasticLens.act s_adapted x₀ = trueLinearLens.act () x₀ ∧
    -- 2. Unmasked by out-of-setpoint query `x₁ ≠ x₀` before re-equilibration
    maskedPlasticLens.act s_adapted x₁ ≠ trueLinearLens.act () x₁ := by
  constructor
  · dsimp [maskedPlasticLens, trueLinearLens]; omega
  · dsimp [maskedPlasticLens, trueLinearLens]; omega

/-- NON-COMMUTATIVE BOUNDARY BABBLING & INTERFEROMETRIC MEMORY THEOREM:
    Consider a 2-port boundary screen (`Port0`, `Port1`) backed by a hidden 3-state
    interior (`Rest`, `Primed0`, `Primed1`) vs. a memoryless reset interior.
    1. Single-step marginal replies from `Rest` tie identically (`0 = 0`) on both ports
       and tie with the memoryless interior.
    2. Sequential two-step cross-port babbling `(Port0 → Port1)` vs `(Port1 → Port0)`
       produces STRICTLY DISTINCT replies (`1 ≠ -1`), strictly separating non-Markovian
       interior order from memoryless response (`0`) without ever reading interior state! -/
inductive BabblePort | p0 | p1 deriving DecidableEq
inductive HiddenMode | rest | primed0 | primed1 deriving DecidableEq

def statefulBabbleInterior : Lens ⟨BabblePort, Int⟩ Screen.unit where
  S   := HiddenMode
  act := fun _ _ => ()
  upd := fun m p _ =>
    match m, p with
    | .rest,    .p0 => (0,  .primed0)
    | .rest,    .p1 => (0,  .primed1)
    | .primed0, .p0 => (0,  .primed0)
    | .primed0, .p1 => (1,  .rest)
    | .primed1, .p0 => (-1, .rest)
    | .primed1, .p1 => (0,  .primed1)

def memorylessBabbleInterior : Lens ⟨BabblePort, Int⟩ Screen.unit where
  S   := Unit
  act := fun _ _ => ()
  upd := fun _ _ _ => (0, ())

def twoPulseReply {S : Type} (upd : S → BabblePort → Unit → Int × S)
    (s₀ : S) (first second : BabblePort) : Int × Int :=
  let r₁ := upd s₀ first ()
  let r₂ := upd r₁.2 second ()
  (r₁.1, r₂.1)

theorem quantum_babbling_noncommutative_memory :
    -- (a) 1-step marginals from rest tie across ports and match memoryless noise
    (statefulBabbleInterior.upd .rest .p0 ()).1 = (statefulBabbleInterior.upd .rest .p1 ()).1 ∧
    (statefulBabbleInterior.upd .rest .p0 ()).1 = (memorylessBabbleInterior.upd () .p0 ()).1 ∧
    -- (b) 2-step cross-port babbling is non-commutative (`(0, 1) ≠ (0, -1)`)
    twoPulseReply statefulBabbleInterior.upd .rest .p0 .p1 ≠
      twoPulseReply statefulBabbleInterior.upd .rest .p1 .p0 ∧
    -- (c) and strictly witnesses non-Markovian interior memory against memoryless `(0, 0)`
    twoPulseReply statefulBabbleInterior.upd .rest .p0 .p1 ≠
      twoPulseReply memorylessBabbleInterior.upd () .p0 .p1 := by
  refine ⟨rfl, rfl, by decide, by decide⟩


/-! ============================================================================
    PILLAR III: GEOMETRIC — CONICAL TWO-SETPOINT ORDER, MIRROR `Γ₀` & COHOMOLOGY
    ============================================================================ -/

/-- Setpoint-depth coordinates `(x, y)` on `[0, 1]²` (over `Int`-scaled grid `[0, L]`
    or directly over `Int` / rational numerators with positive scale `L > 0`, keeping
    Lean core arithmetic 100% dependency-free). -/
structure SetpointPair where
  x : Int
  y : Int
  deriving DecidableEq

/-- Exterior 1-cell admissibility (`0 < x ≤ y ≤ L`), matching `Obelisk/ThreeOrders.lean`. -/
def IsExteriorCell (L : Int) (p : SetpointPair) : Prop :=
  0 < p.x ∧ p.x ≤ p.y ∧ p.y ≤ L

/-- Lateral interface `Γ₀` (`0 < x = y ≤ L`). -/
def OnGamma0 (L : Int) (p : SetpointPair) : Prop :=
  0 < p.x ∧ p.x = p.y ∧ p.y ≤ L

/-- Off-axis strict interior (`0 < y < x ≤ L`). -/
def IsStrictInterior (L : Int) (p : SetpointPair) : Prop :=
  0 < p.y ∧ p.y < p.x ∧ p.x ≤ L

/-- External reference Apex `A` at depth `(0, 0)` (`r = 0, h = 1` in `Obelisk/Primitives.lean`). -/
def apexPair : SetpointPair := ⟨0, 0⟩

/-- Mirror setpoint swap `Φ : (x, y) ↦ (y, x)`. -/
def swapPair (p : SetpointPair) : SetpointPair := ⟨p.y, p.x⟩

/-- APEX EXTERNALITY THEOREM (`Apex.lean` invariant):
    `A` lies in NEITHER exterior cells, NOR `Γ₀`, NOR strict interior. -/
theorem apex_in_neither_field (L : Int) :
    ¬IsExteriorCell L apexPair ∧ ¬OnGamma0 L apexPair ∧ ¬IsStrictInterior L apexPair := by
  dsimp [IsExteriorCell, OnGamma0, IsStrictInterior, apexPair]
  refine ⟨?_, ?_, ?_⟩ <;> (intro h; omega)

/-- EXTERIOR SCALE-ORDERED PASTING & ACYCLICITY THEOREM:
    1. Serial exterior cells `(x, k)` and `(k, y)` paste into a valid exterior cell `(x, y)`.
    2. No non-trivial exterior pair `(x, k)` and `(k, x)` with `x ≠ k` can both be exterior:
       closing a non-trivial directed cycle REQUIRES crossing `Γ₀` into the interior `(y < x)`! -/
theorem exterior_serial_pasting (L x k y : Int)
    (h₁ : IsExteriorCell L ⟨x, k⟩) (h₂ : IsExteriorCell L ⟨k, y⟩) :
    IsExteriorCell L ⟨x, y⟩ := by
  dsimp [IsExteriorCell] at *
  exact ⟨h₁.1, Int.le_trans h₁.2.1 h₂.2.1, h₂.2.2⟩

theorem no_nontrivial_exterior_cycle (L x k : Int)
    (h₁ : IsExteriorCell L ⟨x, k⟩) (h₂ : IsExteriorCell L ⟨k, x⟩) :
    x = k := by
  dsimp [IsExteriorCell] at *
  omega

/-- MIRROR DUALITY ACROSS `Γ₀` (`SwapFields` / `ThreeOrders` invariant):
    1. `Φ ∘ Φ = id`.
    2. `Φ` fixes `Γ₀` pointwise.
    3. `Φ` maps strict exterior cells (`x < y`) bijectively onto strict interior sites (`y < x`). -/
theorem swapPair_involutive (p : SetpointPair) : swapPair (swapPair p) = p := by
  cases p; rfl

theorem swapPair_fixes_gamma0 (L : Int) (p : SetpointPair) (h : OnGamma0 L p) :
    swapPair p = p := by
  cases p
  dsimp [OnGamma0] at h
  dsimp [swapPair]
  rw [h.2.1]

theorem swapPair_strict_exterior_iff_interior (L : Int) (p : SetpointPair) :
    (IsExteriorCell L p ∧ p.x < p.y) ↔ IsStrictInterior L (swapPair p) := by
  cases p
  dsimp [IsExteriorCell, IsStrictInterior, swapPair]
  constructor
  · intro ⟨⟨hx, _, hyL⟩, hxy⟩
    exact ⟨hx, hxy, hyL⟩
  · intro ⟨hx, hxy, hyL⟩
    exact ⟨⟨hx, Int.le_of_lt hxy, hyL⟩, hxy⟩

/-! ### Discrete Cohomology on the 2-Cell Plaquette Complex -/

/-- A 1-cochain `α : V → V → Int` evaluated along a finite path of 0-cells `x₀ → x₁ → … → xₙ`. -/
def pathSum {V : Type} (α : V → V → Int) : V → List V → V → Int
  | x, [],        y => α x y
  | x, (k :: ks), y => α x k + pathSum α k ks y

/-- Coboundary `d⁰φ` of a 0-cell potential `φ : V → Int`. -/
def d0 {V : Type} (φ : V → Int) (x y : V) : Int := φ y - φ x

/-- 2-Cell Plaquette Curvature (Signed Holonomy) comparing two parallel or factored
    paths `P₁` (via intermediates `ks₁`) and `P₂` (via intermediates `ks₂`) sharing `(x, y)`. -/
def holonomy {V : Type} (α : V → V → Int) (x : V) (ks₁ ks₂ : List V) (y : V) : Int :=
  pathSum α x ks₁ y - pathSum α x ks₂ y

/-- GAUGE INVARIANCE OF COBOUNDARY (`φ ↦ φ + c` changes nothing). -/
theorem d0_gauge_invariant {V : Type} (φ : V → Int) (c : Int) (x y : V) :
    d0 (fun v => φ v + c) x y = d0 φ x y := by
  dsimp [d0]; omega

/-- Fundamental Telescoping Lemma for `d⁰φ` along any path `x → ks → y`. -/
theorem pathSum_d0 {V : Type} (φ : V → Int) :
    ∀ (x : V) (ks : List V) (y : V), pathSum (d0 φ) x ks y = φ y - φ x := by
  intro x ks
  induction ks generalizing x with
  | nil => intro y; rfl
  | cons k ks ih =>
    intro y
    unfold pathSum
    rw [ih k y]
    unfold d0
    omega

/-- COHOMOLOGICAL EXACTNESS (`d¹ ∘ d⁰ = 0`):
    Every exact 1-cochain `α = d⁰φ` has IDENTICALLY ZERO curvature `Ω = 0` around
    every 2-cell plaquette `(ks₁, ks₂)` of arbitrary path lengths! -/
theorem exact_cochain_zero_holonomy {V : Type} (φ : V → Int)
    (x : V) (ks₁ ks₂ : List V) (y : V) :
    holonomy (d0 φ) x ks₁ ks₂ y = 0 := by
  unfold holonomy
  rw [pathSum_d0, pathSum_d0]
  omega

/-- COHOMOLOGICAL DRIVING THEOREM (Contrapositive of `d² = 0`):
    If ANY 2-cell plaquette `(x, ks₁, ks₂, y)` has non-zero curvature `Ω ≠ 0`, then
    NO static 0-cell potential assignment `φ` can ever balance `α` (`¬∃ φ, α = d⁰φ`). -/
theorem nonzero_holonomy_forbids_potential {V : Type} (α : V → V → Int)
    (x : V) (ks₁ ks₂ : List V) (y : V)
    (h_curv : holonomy α x ks₁ ks₂ y ≠ 0) :
    ¬∃ φ : V → Int, α = d0 φ := by
  intro ⟨φ, hφ⟩
  rw [hφ] at h_curv
  exact h_curv (exact_cochain_zero_holonomy φ x ks₁ ks₂ y)

/-- SIGNED COCYCLE PASTING ADDITIVITY:
    Adjacent 2-cells `(ks₁ ⇒ ks₂)` and `(ks₂ ⇒ ks₃)` sharing outer boundary `(x, y)`
    compose additively: `Ω(ks₁, ks₃) = Ω(ks₁, ks₂) + Ω(ks₂, ks₃)`.
    (Taking absolute value prematurely destroys this cocycle identity.) -/
theorem holonomy_pasting_additive {V : Type} (α : V → V → Int)
    (x : V) (ks₁ ks₂ ks₃ : List V) (y : V) :
    holonomy α x ks₁ ks₃ y = holonomy α x ks₁ ks₂ y + holonomy α x ks₂ ks₃ y := by
  unfold holonomy; omega

/-- `H⁰` COMMON-MODE BLINDNESS THEOREM:
    Adding ANY potential coboundary `d⁰b` (or common endpoint bias `b_end x y` on direct
    parallel arrows) leaves 2-cell holonomy `Ω` IDENTICALLY UNCHANGED — proving that
    internal consistency (`Ω = 0`) has zero power against shared common-mode bias and
    geometrically requires coupling across `Γ₀` to an exogenous interior. -/
theorem holonomy_blind_to_exact_shift {V : Type} (α : V → V → Int) (b : V → Int)
    (x : V) (ks₁ ks₂ : List V) (y : V) :
    holonomy (fun u v => α u v + d0 b u v) x ks₁ ks₂ y = holonomy α x ks₁ ks₂ y := by
  have h_lin : ∀ (u : V) (ks : List V) (v : V),
      pathSum (fun p q => α p q + d0 b p q) u ks v =
        pathSum α u ks v + pathSum (d0 b) u ks v := by
    intro u ks
    induction ks generalizing u with
    | nil => intro v; rfl
    | cons k ks ih =>
      intro v
      unfold pathSum
      rw [ih k v]
      omega
  unfold holonomy
  rw [h_lin, h_lin, pathSum_d0, pathSum_d0]
  omega

/-- `2 × 2` PLAQUETTE INVISIBILITY TO 1D ENDPOINT MARGINALS (`Plaquette.lean` / `EndpointKernel.lean`):
    On any `2 × 2` cell block `(x₀, x₁) × (y₀, y₁)`, an alternating plaquette perturbation `±m`
    has ZERO radial marginal at `x₀` and `x₁` and ZERO vertical marginal at `y₀` and `y₁`,
    while carrying non-zero 2-cell plaquette charge `4m` whenever `m ≠ 0`. -/
def plaquette2x2Delta (m : Int) (i j : Bool) : Int :=
  match i, j with
  | false, false =>  m
  | false, true  => -m
  | true,  false => -m
  | true,  true  =>  m

theorem plaquette2x2_zero_marginals_nonzero_charge (m : Int) (hm : m ≠ 0) :
    -- Radial marginals vanish at both `i = false` and `i = true`
    (plaquette2x2Delta m false false + plaquette2x2Delta m false true = 0) ∧
    (plaquette2x2Delta m true  false + plaquette2x2Delta m true  true  = 0) ∧
    -- Vertical marginals vanish at both `j = false` and `j = true`
    (plaquette2x2Delta m false false + plaquette2x2Delta m true  false = 0) ∧
    (plaquette2x2Delta m false true  + plaquette2x2Delta m true  true  = 0) ∧
    -- Alternating 2-cell plaquette pairing reading equals `4 * m ≠ 0`
    (plaquette2x2Delta m false false - plaquette2x2Delta m false true
      - plaquette2x2Delta m true false + plaquette2x2Delta m true true = 4 * m) ∧
    (4 * m ≠ 0) := by
  dsimp [plaquette2x2Delta]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> omega


/-! ============================================================================
    SECTION IV: CROSS-PILLAR UNIFICATION THEOREMS (COMBINATORIAL × LOGICAL × GEOMETRIC)
    ============================================================================ -/

/-- Scale-indexed exterior expression on the Obelisk cone: binds an exterior coordinate cell
    `0 < x ≤ y ≤ L` directly to a stateful Markov-blanket lens `Γ x ↔ Γ y`. -/
structure ConicalExpr (L : Int) (Γ : Int → Screen) (x y : Int) where
  isCell : IsExteriorCell L ⟨x, y⟩
  lens   : Lens (Γ x) (Γ y)

/-- UNIFICATION THEOREM 1 (Conical Scale Pasting of Stateful Lenses):
    Serial exterior expressions `(x, k)` and `(k, y)` compose into a valid exterior
    expression `(x, y)` with factored internal state `e₁.S × e₂.S` ("two stay two")
    and closed internal feedback trace `Tr_{Γ k}`. -/
def ConicalExpr.paste {L : Int} {Γ : Int → Screen} {x k y : Int}
    (e₂ : ConicalExpr L Γ k y) (e₁ : ConicalExpr L Γ x k) : ConicalExpr L Γ x y where
  isCell := exterior_serial_pasting L x k y e₁.isCell e₂.isCell
  lens   := e₂.lens ∘ₗ e₁.lens

/-- UNIFICATION THEOREM 2 (Closing a Non-Trivial Two-Scale Loop MUST Cross `Γ₀` into the Interior):
    Given any strict multi-scale exterior expression `e : Γ x ↔ Γ y` (`x < y`), any return
    lens `ret : Γ y ↔ Γ x` that closes a feedback cycle `(x → y → x)` CANNOT live on an
    exterior cell — its coordinate pair `⟨y, x⟩` necessarily lies in `IsStrictInterior L`
    (the mirror swap dual `Φ⟨x, y⟩` across `Γ₀`). -/
theorem closed_multiscale_feedback_must_cross_gamma0 (L x y : Int)
    (h_ext : IsExteriorCell L ⟨x, y⟩) (h_distinct : x ≠ y) :
    ¬IsExteriorCell L ⟨y, x⟩ ∧ IsStrictInterior L ⟨y, x⟩ := by
  constructor
  · intro h_back
    exact h_distinct (no_nontrivial_exterior_cycle L x y h_ext h_back)
  · have hlt : x < y := by
      dsimp [IsExteriorCell] at h_ext
      omega
    exact (swapPair_strict_exterior_iff_interior L ⟨x, y⟩).mp ⟨h_ext, hlt⟩

/-- First-class non-destructive 2-cell compilation outcome for two competing parallel lenses
    `P₁, P₂ : X ↔ Y` observed through output chart `z : Y.A → Int`. Neither `P₁` nor `P₂`
    is erased in any branch ("no rulings"). -/
inductive PlaquetteOutcome (X Y : Screen) where
  | glued       (p₁ p₂ : Lens X Y)
  | obstructed  (p₁ p₂ : Lens X Y) (witness : X.A) (signedDefect : Int)

/-- Signed 2-cell plaquette defect between two parallel lenses at state `(s₁, s₂)` and input `x`. -/
def lensDefect {X Y : Screen} (z : Y.A → Int)
    (P₁ P₂ : Lens X Y) (s₁ : P₁.S) (s₂ : P₂.S) (x : X.A) : Int :=
  z (P₁.act s₁ x) - z (P₂.act s₂ x)

/-- Deterministic non-destructive 2-cell compiler at probe `x`: emits `glued` iff `δ = 0`,
    else emits a first-class `obstructed` witness retaining both `P₁` and `P₂` intact. -/
def compilePlaquetteAt {X Y : Screen} (z : Y.A → Int)
    (P₁ P₂ : Lens X Y) (s₁ : P₁.S) (s₂ : P₂.S) (x : X.A) : PlaquetteOutcome X Y :=
  let d := lensDefect z P₁ P₂ s₁ s₂ x
  if d = 0 then .glued P₁ P₂ else .obstructed P₁ P₂ x d

/-- UNIFICATION THEOREM 3 (Lens 2-Cell Cocycle Pasting & `H⁰` Common-Mode Blindness vs. `Γ₀` Oracle):
    1. Across three competing lens paths `P₁, P₂, P₃ : X ↔ Y`, signed lens defects satisfy
       the exact 1-cocycle pasting identity `δ(P₁, P₃) = δ(P₁, P₂) + δ(P₂, P₃)`.
    2. If `P₁` and `P₂` share a common-mode error `bias ≠ 0` against the exogenous `Γ₀`
       truth `y_true`, `compilePlaquetteAt` sees `δ(P₁, P₂) = 0` (`glued`), while the
       exogenous `Γ₀` boundary residual `z(P₁(x)) - y_true = bias ≠ 0` exposes both! -/
theorem lens_plaquette_cocycle_and_H0_necessity {X Y : Screen} (z : Y.A → Int)
    (P₁ P₂ P₃ : Lens X Y) (s₁ : P₁.S) (s₂ : P₂.S) (s₃ : P₃.S) (x : X.A)
    (y_true bias : Int)
    (h_p1 : z (P₁.act s₁ x) = y_true + bias)
    (h_p2 : z (P₂.act s₂ x) = y_true + bias)
    (h_bias : bias ≠ 0) :
    -- (a) General 3-path cocycle additivity
    (lensDefect z P₁ P₃ s₁ s₃ x =
      lensDefect z P₁ P₂ s₁ s₂ x + lensDefect z P₂ P₃ s₂ s₃ x) ∧
    -- (b) Internal 2-cell defect between `P₁` and `P₂` vanishes under shared bias
    (lensDefect z P₁ P₂ s₁ s₂ x = 0) ∧
    -- (c) Exogenous `Γ₀` comparison exposes the shared delusion
    (z (P₁.act s₁ x) - y_true ≠ 0 ∧ z (P₂.act s₂ x) - y_true ≠ 0) := by
  dsimp [lensDefect]
  refine ⟨by omega, by omega, ⟨by omega, by omega⟩⟩


/-! ============================================================================
    SECTION V: INHABITANCE / NON-VACUITY WITNESSES (EVERY REGIME REALIZED)
    ============================================================================ -/

/-- Witness 1: Inhabited contractive homeostatic trace (`s ↦ s - 1` toward `0` on `Nat`). -/
theorem inhabited_contractive_trace :
    ∃ (T : Nat → Nat) (V : Nat → Nat), IsContractiveTrace T V ∧ 0 < V 3 := by
  refine ⟨fun n => n - 1, fun n => n, ⟨?_, ?_⟩, by decide⟩
  · intro s hs; dsimp at *; omega
  · intro s hs; dsimp at *; omega

/-- Witness 2: Inhabited coherent non-stationary trace (non-constant invariant `x²` with
    zero static fixed points across all of `Int`). -/
def coherentStepInt (x : Int) : Int :=
  if x = 0 then 1 else if x = 1 then 0 else -x

def coherentInvInt (x : Int) : Int :=
  if x = 0 then 1 else if x = 1 then 1 else x * x

theorem inhabited_coherent_trace :
    ∃ (T : Int → Int) (inv : Int → Int),
      IsCoherentTrace T inv ∧ inv (-5) ≠ inv 0 := by
  refine ⟨coherentStepInt, coherentInvInt, ⟨?_, ?_⟩, by decide⟩
  · intro s
    by_cases h0 : s = 0
    · subst h0; decide
    · by_cases h1 : s = 1
      · subst h1; decide
      · by_cases hm1 : s = -1
        · subst hm1; decide
        · have hn0 : -s ≠ 0 := by omega
          have hn1 : -s ≠ 1 := by omega
          simp [coherentStepInt, coherentInvInt, h0, h1, hn0, hn1, Int.neg_mul_neg]
  · intro s
    by_cases h0 : s = 0
    · subst h0; decide
    · by_cases h1 : s = 1
      · subst h1; decide
      · simp [coherentStepInt, h0, h1]; omega

/-- Witness 3: Inhabited divergent trace (`s ↦ s + 1` on `Nat`). -/
theorem inhabited_divergent_trace :
    ∃ (T : Nat → Nat) (V : Nat → Nat), IsDivergentTrace T V :=
  ⟨fun n => n + 1, fun n => n, fun s => by dsimp; omega⟩

/-- Witness 4: Inhabited non-exact 2-cell plaquette with `Ω ≠ 0` forbidding any 0-cell potential. -/
theorem inhabited_nonexact_plaquette :
    ∃ (α : Bool → Bool → Int),
      holonomy α false [true] [] true ≠ 0 ∧ ¬∃ φ : Bool → Int, α = d0 φ := by
  let α : Bool → Bool → Int := fun u v =>
    match u, v with
    | false, true  => 5
    | true,  true  => 2
    | _,     _     => 0
  have hcurv : holonomy α false [true] [] true ≠ 0 := by
    dsimp [holonomy, pathSum, α]; decide
  exact ⟨α, hcurv, nonzero_holonomy_forbids_potential α false [true] [] true hcurv⟩

/-- Witness 5: Inhabited exterior cell, `Γ₀` interface point, and strict interior dual. -/
theorem inhabited_conical_domains :
    IsExteriorCell 4 ⟨1, 3⟩ ∧ OnGamma0 4 ⟨2, 2⟩ ∧ IsStrictInterior 4 (swapPair ⟨1, 3⟩) := by
  unfold IsExteriorCell OnGamma0 IsStrictInterior swapPair
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- Witness 6: Inhabited cross-sector transducer unlocking Constraint growth in `q₂ = true`
    by consuming Mismatch in `q₁ = false` while conserving joint capacity `H`. -/
theorem inhabited_cross_sector_transducer :
    let r₀ : Resource Bool :=
      { M := fun q => if q then 0 else 10
        J := fun _ => 0
        C := fun _ => 0
        S := fun _ => 0 }
    let r₁ : Resource Bool :=
      { M := fun q => if q then 0 else 4
        J := fun _ => 0
        C := fun q => if q then 5 else 0
        S := fun q => if q then 1 else 0 }
    Resource.SectorStep r₀ r₁ false 0 (-6) ∧
    Resource.SectorStep r₀ r₁ true  0 6 ∧
    r₀.C true < r₁.C true := by
  refine ⟨⟨by decide, by decide, by decide⟩, ⟨by decide, by decide, by decide⟩, by decide⟩

end ObeliskCore

/-! ============================================================================
    AXIOM AUDIT GATE (`#print axioms` on every flagship theorem)
    ============================================================================ -/
#print axioms ObeliskCore.Lens.interchange_law
#print axioms ObeliskCore.Lens.comp_assoc
#print axioms ObeliskCore.Lens.braid_involutive
#print axioms ObeliskCore.Lens.two_stay_two_factorization
#print axioms ObeliskCore.Lens.preservesScreen_comp
#print axioms ObeliskCore.Lens.preservesScreen_wireK
#print axioms ObeliskCore.lens_comp_eq_setpointCoupledTick
#print axioms ObeliskCore.markov_blanket_screen_factorization
#print axioms ObeliskCore.Resource.sectorStep_trans
#print axioms ObeliskCore.Resource.sectorStep_tensor
#print axioms ObeliskCore.Resource.no_spontaneous_slack_to_constraint
#print axioms ObeliskCore.Resource.zero_drive_stasis
#print axioms ObeliskCore.Resource.exogenous_necessity_for_constraint_growth
#print axioms ObeliskCore.Resource.polycausal_sector_isolation
#print axioms ObeliskCore.Resource.coupled_transducer_conservation
#print axioms ObeliskCore.contractive_reaches_attractor
#print axioms ObeliskCore.coherent_conserves_without_fixpoint
#print axioms ObeliskCore.trace_regimes_disjoint
#print axioms ObeliskCore.shreesha_levin_masking_and_unmasking
#print axioms ObeliskCore.quantum_babbling_noncommutative_memory
#print axioms ObeliskCore.apex_in_neither_field
#print axioms ObeliskCore.no_nontrivial_exterior_cycle
#print axioms ObeliskCore.swapPair_strict_exterior_iff_interior
#print axioms ObeliskCore.exact_cochain_zero_holonomy
#print axioms ObeliskCore.nonzero_holonomy_forbids_potential
#print axioms ObeliskCore.holonomy_pasting_additive
#print axioms ObeliskCore.holonomy_blind_to_exact_shift
#print axioms ObeliskCore.plaquette2x2_zero_marginals_nonzero_charge
#print axioms ObeliskCore.ConicalExpr.paste
#print axioms ObeliskCore.closed_multiscale_feedback_must_cross_gamma0
#print axioms ObeliskCore.lens_plaquette_cocycle_and_H0_necessity
#print axioms ObeliskCore.inhabited_contractive_trace
#print axioms ObeliskCore.inhabited_coherent_trace
#print axioms ObeliskCore.inhabited_nonexact_plaquette
#print axioms ObeliskCore.inhabited_cross_sector_transducer

/-! ============================================================================
    CORE INVARIANTS v2 — CANDIDATE CORE (appended to an unmodified copy of v1)
    Closes the referee witnesses W1–W10 and the three reading gaps.
    ============================================================================ -/
namespace ObeliskV2
open ObeliskCore

/-! ## A. Syntax (diagrams) vs semantics (lenses) -/

/-- Syntax: a wiring diagram. Atoms are the units; `idn` is a bare wire. -/
inductive Diagram : Screen → Screen → Type 1 where
  | atom {X Y : Screen} (e : Lens X Y) : Diagram X Y
  | idn (X : Screen) : Diagram X X
  | seq {X K Y : Screen} (d₂ : Diagram K Y) (d₁ : Diagram X K) : Diagram X Y
  | par {X₁ Y₁ X₂ Y₂ : Screen} (d₁ : Diagram X₁ Y₁) (d₂ : Diagram X₂ Y₂) :
      Diagram (X₁ ⊗ₛ X₂) (Y₁ ⊗ₛ Y₂)

/-- Semantics: compile a diagram to one lens. -/
def Diagram.compile : {X Y : Screen} → Diagram X Y → Lens X Y
  | _, _, .atom e => e
  | _, _, .idn X => Lens.id X
  | _, _, .seq d₂ d₁ => d₂.compile ∘ₗ d₁.compile
  | _, _, .par d₁ d₂ => d₁.compile ⊗ₗ d₂.compile

/-- The number of units in a diagram. Wires count zero. -/
def Diagram.atoms : {X Y : Screen} → Diagram X Y → Nat
  | _, _, .atom _ => 1
  | _, _, .idn _ => 0
  | _, _, .seq d₂ d₁ => d₁.atoms + d₂.atoms
  | _, _, .par d₁ d₂ => d₁.atoms + d₂.atoms

/-- TWO STAY TWO, as a statement about syntax: wiring two units gives exactly two units. -/
theorem two_stay_two {X K Y : Screen} (e₂ : Lens K Y) (e₁ : Lens X K) :
    (Diagram.seq (.atom e₂) (.atom e₁)).atoms = 2 := rfl

/-- The structural rewrites: unit laws, associativity, interchange. -/
inductive Rewrite : {X Y : Screen} → Diagram X Y → Diagram X Y → Prop where
  | unitR {X Y : Screen} (d : Diagram X Y) : Rewrite (.seq d (.idn X)) d
  | unitL {X Y : Screen} (d : Diagram X Y) : Rewrite (.seq (.idn Y) d) d
  | assoc {W X Y Z : Screen} (d₃ : Diagram Y Z) (d₂ : Diagram X Y) (d₁ : Diagram W X) :
      Rewrite (.seq (.seq d₃ d₂) d₁) (.seq d₃ (.seq d₂ d₁))
  | interchange {X₁ K₁ Y₁ X₂ K₂ Y₂ : Screen}
      (f₂ : Diagram K₁ Y₁) (f₁ : Diagram X₁ K₁) (g₂ : Diagram K₂ Y₂) (g₁ : Diagram X₂ K₂) :
      Rewrite (.par (.seq f₂ f₁) (.seq g₂ g₁)) (.seq (.par f₂ g₂) (.par f₁ g₁))

/-- Every structural rewrite keeps the number of units (closes W10). -/
theorem Rewrite.atoms_eq {X Y : Screen} {d d' : Diagram X Y} (h : Rewrite d d') :
    d.atoms = d'.atoms := by
  cases h <;> simp [Diagram.atoms] <;> omega

/-- Every structural rewrite keeps the compiled behaviour, up to `Iso`. -/
theorem Rewrite.compile_iso {X Y : Screen} {d d' : Diagram X Y} (h : Rewrite d d') :
    Nonempty (Lens.Iso d.compile d'.compile) := by
  cases h
  · exact ⟨Lens.comp_id_right _⟩
  · exact ⟨Lens.comp_id_left _⟩
  · exact ⟨Lens.comp_assoc _ _ _⟩
  · exact ⟨Lens.interchange_law _ _ _ _⟩

/-- `Iso` respects serial composition (closes reading gap: congruence). -/
def isoSeq {X K Y : Screen} {e₁ e₁' : Lens X K} {e₂ e₂' : Lens K Y}
    (h₁ : Lens.Iso e₁ e₁') (h₂ : Lens.Iso e₂ e₂') : Lens.Iso (e₂ ∘ₗ e₁) (e₂' ∘ₗ e₁') where
  toFun    := fun s => (h₁.toFun s.1, h₂.toFun s.2)
  invFun   := fun s => (h₁.invFun s.1, h₂.invFun s.2)
  leftInv  := fun ⟨a, b⟩ => by
    show (h₁.invFun (h₁.toFun a), h₂.invFun (h₂.toFun b)) = (a, b)
    rw [h₁.leftInv, h₂.leftInv]
  rightInv := fun ⟨a, b⟩ => by
    show (h₁.toFun (h₁.invFun a), h₂.toFun (h₂.invFun b)) = (a, b)
    rw [h₁.rightInv, h₂.rightInv]
  act_eq   := fun s x => by
    show e₂'.act (h₂.toFun s.2) (e₁'.act (h₁.toFun s.1) x) = e₂.act s.2 (e₁.act s.1 x)
    rw [h₁.act_eq, h₂.act_eq]
  upd_out  := fun s x r => by
    show (e₁'.upd (h₁.toFun s.1) x
            (e₂'.upd (h₂.toFun s.2) (e₁'.act (h₁.toFun s.1) x) r).1).1 =
         (e₁.upd s.1 x (e₂.upd s.2 (e₁.act s.1 x) r).1).1
    rw [h₁.act_eq, h₂.upd_out, h₁.upd_out]
  upd_st   := fun s x r => by
    show ((e₁'.upd (h₁.toFun s.1) x
            (e₂'.upd (h₂.toFun s.2) (e₁'.act (h₁.toFun s.1) x) r).1).2,
          (e₂'.upd (h₂.toFun s.2) (e₁'.act (h₁.toFun s.1) x) r).2) =
         (h₁.toFun (e₁.upd s.1 x (e₂.upd s.2 (e₁.act s.1 x) r).1).2,
          h₂.toFun (e₂.upd s.2 (e₁.act s.1 x) r).2)
    rw [h₁.act_eq, h₂.upd_out, h₁.upd_st, h₂.upd_st]

/-- `Iso` respects parallel juxtaposition. -/
def isoPar {X₁ Y₁ X₂ Y₂ : Screen} {e₁ e₁' : Lens X₁ Y₁} {e₂ e₂' : Lens X₂ Y₂}
    (h₁ : Lens.Iso e₁ e₁') (h₂ : Lens.Iso e₂ e₂') : Lens.Iso (e₁ ⊗ₗ e₂) (e₁' ⊗ₗ e₂') where
  toFun    := fun s => (h₁.toFun s.1, h₂.toFun s.2)
  invFun   := fun s => (h₁.invFun s.1, h₂.invFun s.2)
  leftInv  := fun ⟨a, b⟩ => by
    show (h₁.invFun (h₁.toFun a), h₂.invFun (h₂.toFun b)) = (a, b)
    rw [h₁.leftInv, h₂.leftInv]
  rightInv := fun ⟨a, b⟩ => by
    show (h₁.toFun (h₁.invFun a), h₂.toFun (h₂.invFun b)) = (a, b)
    rw [h₁.rightInv, h₂.rightInv]
  act_eq   := fun s x => by
    show (e₁'.act (h₁.toFun s.1) x.1, e₂'.act (h₂.toFun s.2) x.2) =
         (e₁.act s.1 x.1, e₂.act s.2 x.2)
    rw [h₁.act_eq, h₂.act_eq]
  upd_out  := fun s x r => by
    show ((e₁'.upd (h₁.toFun s.1) x.1 r.1).1, (e₂'.upd (h₂.toFun s.2) x.2 r.2).1) =
         ((e₁.upd s.1 x.1 r.1).1, (e₂.upd s.2 x.2 r.2).1)
    rw [h₁.upd_out, h₂.upd_out]
  upd_st   := fun s x r => by
    show ((e₁'.upd (h₁.toFun s.1) x.1 r.1).2, (e₂'.upd (h₂.toFun s.2) x.2 r.2).2) =
         (h₁.toFun (e₁.upd s.1 x.1 r.1).2, h₂.toFun (e₂.upd s.2 x.2 r.2).2)
    rw [h₁.upd_st, h₂.upd_st]

/-- A POINTED contract: the invariant must hold at a named state (closes W1). -/
def Certified {X Y : Screen} (e : Lens X Y) (s₀ : e.S)
    (dX : Screen.Dom X) (dY : Screen.Dom Y) : Prop :=
  ∃ inv : e.S → Prop, inv s₀ ∧ Lens.PreservesScreen e inv dX dY

/-- What a certificate means in behaviour: along every run of valid inputs,
    every write and every reply is valid. -/
def SafeFor {X Y : Screen} (e : Lens X Y) (dX : Screen.Dom X) (dY : Screen.Dom Y) :
    e.S → List (X.A × Y.R) → Prop
  | _, [] => True
  | s, (x, yr) :: rest =>
      dX.validA x → dY.validR yr →
        dY.validA (e.act s x) ∧ dX.validR (e.upd s x yr).1 ∧
          SafeFor e dX dY (e.upd s x yr).2 rest

theorem certified_safe {X Y : Screen} {e : Lens X Y} {s₀ : e.S}
    {dX : Screen.Dom X} {dY : Screen.Dom Y} (h : Certified e s₀ dX dY) :
    ∀ tr, SafeFor e dX dY s₀ tr := by
  obtain ⟨inv, h0, p⟩ := h
  intro tr
  induction tr generalizing s₀ with
  | nil => exact trivial
  | cons hd rest ih =>
    obtain ⟨x, yr⟩ := hd
    intro hx hyr
    have hu := p.upd_closed s₀ x yr h0 hx hyr
    exact ⟨p.act_closed s₀ x h0 hx, hu.1, ih hu.2⟩

/-- Certificates compose in series, at the paired state. -/
theorem certified_seq {X K Y : Screen} {e₁ : Lens X K} {e₂ : Lens K Y}
    {s₁ : e₁.S} {s₂ : e₂.S}
    {dX : Screen.Dom X} {dK : Screen.Dom K} {dY : Screen.Dom Y}
    (h₁ : Certified e₁ s₁ dX dK) (h₂ : Certified e₂ s₂ dK dY) :
    Certified (e₂ ∘ₗ e₁) (s₁, s₂) dX dY := by
  obtain ⟨i₁, hi₁, p₁⟩ := h₁
  obtain ⟨i₂, hi₂, p₂⟩ := h₂
  exact ⟨_, ⟨hi₁, hi₂⟩, Lens.preservesScreen_comp p₁ p₂⟩

/-- Certificates survive partial wiring, at a named state (the non-vacuous `wireK`). -/
theorem certified_wireK {X₁ Y₁ K X₂ Y₂ : Screen}
    {e₁ : Lens X₁ (Y₁ ⊗ₛ K)} {e₂ : Lens (K ⊗ₛ X₂) Y₂} {s₁ : e₁.S} {s₂ : e₂.S}
    {dX₁ : Screen.Dom X₁} {dY₁ : Screen.Dom Y₁} {dK : Screen.Dom K}
    {dX₂ : Screen.Dom X₂} {dY₂ : Screen.Dom Y₂}
    (h₁ : Certified e₁ s₁ dX₁ (Screen.Dom.tensor dY₁ dK))
    (h₂ : Certified e₂ s₂ (Screen.Dom.tensor dK dX₂) dY₂) :
    Certified (Lens.wireK e₁ e₂) (((s₁, ()), ()), ((), s₂))
      (Screen.Dom.tensor dX₁ dX₂) (Screen.Dom.tensor dY₁ dY₂) := by
  obtain ⟨i₁, hi₁, p₁⟩ := h₁
  obtain ⟨i₂, hi₂, p₂⟩ := h₂
  have h_bot := Lens.preservesScreen_tensor p₁ (Lens.preservesScreen_id dX₂)
  have h_mid := Lens.preservesScreen_comp h_bot (Lens.preservesScreen_assocR dY₁ dK dX₂)
  have h_top := Lens.preservesScreen_tensor (Lens.preservesScreen_id dY₁) p₂
  exact ⟨_, ⟨⟨⟨hi₁, trivial⟩, trivial⟩, ⟨trivial, hi₂⟩⟩, Lens.preservesScreen_comp h_mid h_top⟩

/-- Non-vacuity: a unit that breaks its promise has NO certificate at any state. -/
def decLens : Lens ⟨Int, Unit⟩ ⟨Int, Unit⟩ where
  S   := Unit
  act := fun _ x => x - 1
  upd := fun _ _ r => (r, ())

def nonNegDom : Screen.Dom ⟨Int, Unit⟩ where
  validA := fun x => 0 ≤ x
  validR := fun _ => True

theorem decLens_not_certified : ¬ Certified decLens () nonNegDom nonNegDom := by
  intro ⟨inv, h0, p⟩
  have h := p.act_closed () 0 h0 (Int.le_refl 0)
  have h' : (0 : Int) ≤ 0 - 1 := h
  omega

/-! ## B. The ledger as a move system -/

/-- One sector's ledger. Natural numbers: nothing can go below zero (closes W9). -/
structure Cell where
  M : Nat
  J : Nat
  C : Nat
  S : Nat

/-- The six events. -/
inductive Ev where
  | fail | pass | engage | lock | abandon | relax

/-- Events that take one unit from outside. -/
def Ev.inflow : Ev → Nat
  | .fail => 1 | .pass => 1 | .lock => 1 | _ => 0

def Ev.isFail : Ev → Nat
  | .fail => 1 | _ => 0

/-- The admissible moves. Each one is a named, directed conversion. -/
inductive Move : Cell → Ev → Cell → Prop where
  | fail    (m j c s : Nat) : Move ⟨m, j, c, s⟩     .fail    ⟨m+1, j, c, s⟩
  | pass    (m j c s : Nat) : Move ⟨m, j, c, s⟩     .pass    ⟨m, j, c, s+1⟩
  | engage  (m j c s : Nat) : Move ⟨m+1, j, c, s⟩   .engage  ⟨m, j+1, c, s⟩
  | lock    (m j c s : Nat) : Move ⟨m, j+1, c, s⟩   .lock    ⟨m, j, c+1, s+1⟩
  | abandon (m j c s : Nat) : Move ⟨m, j+1, c, s⟩   .abandon ⟨m, j, c, s+1⟩
  | relax   (m j c s : Nat) : Move ⟨m, j, c+1, s⟩   .relax   ⟨m, j, c, s+1⟩

def Cell.total (a : Cell) : Nat := a.M + a.J + a.C + a.S
def Cell.free (a : Cell) : Nat := a.M + a.J + a.C
/-- The work potential: what can still happen with no inflow. -/
def Cell.phi (a : Cell) : Nat := 2 * a.M + a.J + a.C

theorem Move.first_law {a b : Cell} {e : Ev} (h : Move a e b) :
    b.total = a.total + e.inflow := by
  cases h <;> simp [Cell.total, Ev.inflow] <;> omega

theorem Move.second_law {a b : Cell} {e : Ev} (h : Move a e b) : a.S ≤ b.S := by
  cases h <;> simp

/-- v2 refines v1: every move is an admissible v1 step, so every v1 ledger theorem still applies. -/
def Cell.toResource (a : Cell) : Resource Unit :=
  ⟨fun _ => (a.M : Int), fun _ => (a.J : Int), fun _ => (a.C : Int), fun _ => (a.S : Int)⟩

theorem Move.is_v1_step {a b : Cell} {e : Ev} (h : Move a e b) :
    Resource.SectorStep a.toResource b.toResource () (e.inflow : Int) 0 := by
  cases h <;> refine ⟨by omega, ?_, ?_⟩ <;>
    dsimp only [Resource.total, Cell.toResource, Ev.inflow] <;> omega

/-- ASYMMETRY 1: mismatch rises only by a failed fresh probe. -/
theorem Move.M_rises_only_by_fail {a b : Cell} {e : Ev} (h : Move a e b) (hlt : a.M < b.M) :
    e = .fail := by
  cases h <;> first | rfl | (exfalso; dsimp only at hlt; omega)

/-- ASYMMETRY 2: flux rises only by engaging an open mismatch. -/
theorem Move.J_rises_only_by_engage {a b : Cell} {e : Ev} (h : Move a e b) (hlt : a.J < b.J) :
    e = .engage ∧ b.M + 1 = a.M := by
  cases h <;> first | exact ⟨rfl, rfl⟩ | (exfalso; dsimp only at hlt; omega)

/-- ASYMMETRY 3: constraint rises only by a lock, which spends one flux AND one fresh probe. -/
theorem Move.C_rises_only_by_lock {a b : Cell} {e : Ev} (h : Move a e b) (hlt : a.C < b.C) :
    e = .lock ∧ b.J + 1 = a.J ∧ e.inflow = 1 := by
  cases h <;> first | exact ⟨rfl, rfl, rfl⟩ | (exfalso; dsimp only at hlt; omega)

/-- Inflow reaches the free side only as mismatch (closes W4: the labels are not interchangeable). -/
theorem Move.free_bound {a b : Cell} {e : Ev} (h : Move a e b) :
    b.free ≤ a.free + e.isFail := by
  cases h <;> simp [Cell.free, Ev.isFail] <;> omega

theorem Move.C_bound {a b : Cell} {e : Ev} (h : Move a e b) : b.C ≤ a.C + e.inflow := by
  cases h <;> simp [Ev.inflow]

/-- Every move with no inflow strictly lowers the work potential. -/
theorem Move.quiet_lowers_phi {a b : Cell} {e : Ev} (h : Move a e b) (h0 : e.inflow = 0) :
    b.phi < a.phi := by
  cases h <;> simp [Ev.inflow] at h0 <;> simp [Cell.phi] <;> omega

/-- A run of `n` moves with no inflow. -/
inductive Quiet : Cell → Nat → Cell → Prop where
  | done (a : Cell) : Quiet a 0 a
  | step {a b c : Cell} {e : Ev} {n : Nat} :
      Move a e b → e.inflow = 0 → Quiet b n c → Quiet a (n + 1) c

/-- NO PERPETUAL MOTION (closes W3): with no inflow, at most `2M + J + C` moves can happen. -/
theorem Quiet.bounded {a c : Cell} {n : Nat} (h : Quiet a n c) : n + c.phi ≤ a.phi := by
  induction h with
  | done a => omega
  | step hm h0 _ ih =>
    have := hm.quiet_lowers_phi h0
    omega

/-- STASIS, exact form: with no mismatch, no flux, no constraint and no inflow, no move exists. -/
theorem dead_cell_cannot_move {a b : Cell} {e : Ev}
    (hM : a.M = 0) (hJ : a.J = 0) (hC : a.C = 0) (h : Move a e b) : e.inflow = 1 := by
  cases h <;> first | rfl | (exfalso; simp at hM hJ hC)

/-- A labelled run. -/
inductive Run : Cell → List Ev → Cell → Prop where
  | done (a : Cell) : Run a [] a
  | step {a b c : Cell} {e : Ev} {es : List Ev} : Move a e b → Run b es c → Run a (e :: es) c

def inflowSum : List Ev → Nat
  | [] => 0
  | e :: es => e.inflow + inflowSum es

def failCount : List Ev → Nat
  | [] => 0
  | e :: es => e.isFail + failCount es

/-- First Law along runs. -/
theorem Run.first_law {a c : Cell} {es : List Ev} (h : Run a es c) :
    c.total = a.total + inflowSum es := by
  induction h with
  | done a => simp [inflowSum]
  | step hm _ ih =>
    have := hm.first_law
    simp [inflowSum]; omega

/-- Constraint growth is bounded by the unit's own open work plus its own failures. -/
theorem Run.free_bound {a c : Cell} {es : List Ev} (h : Run a es c) :
    c.free ≤ a.free + failCount es := by
  induction h with
  | done a => simp [failCount]
  | step hm _ ih =>
    have := hm.free_bound
    simp [failCount]; omega

/-- EXOGENOUS NECESSITY, sharp form: ANY growth of constraint needs inflow. -/
theorem Run.C_le {a c : Cell} {es : List Ev} (h : Run a es c) :
    c.C ≤ a.C + inflowSum es := by
  induction h with
  | done a => simp [inflowSum]
  | step hm _ ih =>
    have := hm.C_bound
    simp [inflowSum]; omega

/-! ### Two sectors and a declared coupling -/

inductive Ev2 where
  | L (e : Ev) | R (e : Ev) | xfer

def failsR : List Ev2 → Nat
  | [] => 0
  | .R e :: es => e.isFail + failsR es
  | _ :: es => failsR es

/-- Moves of a pair of sectors. A transfer of flux exists only when the coupling is declared. -/
inductive Move2 (coupled : Bool) : Cell × Cell → Ev2 → Cell × Cell → Prop where
  | left  {a a' : Cell} (r : Cell) {e : Ev} : Move a e a' → Move2 coupled (a, r) (.L e) (a', r)
  | right (l : Cell) {b b' : Cell} {e : Ev} : Move b e b' → Move2 coupled (l, b) (.R e) (l, b')
  | xfer (m j c s : Nat) (r : Cell) : coupled = true →
      Move2 coupled (⟨m, j+1, c, s⟩, r) .xfer (⟨m, j, c, s⟩, ⟨r.M, r.J + 1, r.C, r.S⟩)

inductive Run2 (coupled : Bool) : Cell × Cell → List Ev2 → Cell × Cell → Prop where
  | done (p : Cell × Cell) : Run2 coupled p [] p
  | step {p q r : Cell × Cell} {e : Ev2} {es : List Ev2} :
      Move2 coupled p e q → Run2 coupled q es r → Run2 coupled p (e :: es) r

/-- A transfer conserves the joint total. -/
theorem Move2.xfer_conserves {coupled : Bool} {p q : Cell × Cell}
    (h : Move2 coupled p .xfer q) : q.1.total + q.2.total = p.1.total + p.2.total := by
  cases h <;> simp [Cell.total] <;> omega

/-- SECTOR ISOLATION (closes W2): with no coupling, the right sector's free capacity is bounded
    by its OWN start and its OWN failures, whatever the left sector holds. -/
theorem Run2.isolation {p r : Cell × Cell} {es : List Ev2} (h : Run2 false p es r) :
    r.2.free ≤ p.2.free + failsR es := by
  induction h with
  | done p => simp [failsR]
  | step hm _ ih =>
    cases hm with
    | left r hmv => simp [failsR]; simpa using ih
    | right l hmv =>
      have := hmv.free_bound
      simp [failsR]; simp at ih; omega
    | xfer m j c s r hc => cases hc

/-- COUPLING MATTERS: with the coupling declared, the left sector's mismatch can become the
    right sector's constraint, beyond the isolated bound. The left surplus is used. -/
theorem coupled_run_exceeds_isolated_bound :
    ∃ r : Cell × Cell,
      Run2 true (⟨1, 0, 0, 0⟩, ⟨0, 0, 0, 0⟩) [.L .engage, .xfer, .R .lock] r ∧
      r.2.C = 1 ∧ failsR [.L .engage, .xfer, .R .lock] = 0 :=
  ⟨(⟨0, 0, 0, 0⟩, ⟨0, 0, 1, 1⟩),
   .step (.left _ (.engage 0 0 0 0))
     (.step (.xfer 0 0 0 0 ⟨0, 0, 0, 0⟩ rfl)
       (.step (.right _ (.lock 0 0 0 0)) (.done _))),
   rfl, rfl⟩

/-! ### Grounding in probes: the v1 masking pair under burn-on-use -/

/-- The verdict of one fresh probe `x` with target `t` on a unit in state `s`. -/
def verdict {S : Type} (act : S → Int → Int) (s : S) (x t : Int) : Ev :=
  if act s x = t then .pass else .fail

/-- The true unit passes every fresh probe. -/
theorem true_unit_always_passes (x : Int) :
    verdict trueLinearLens.act () x (2 * x) = .pass := by
  simp [verdict, trueLinearLens]

/-- The masked unit, adapted at `x₀`, FAILS every fresh probe at any other point:
    under burn-on-use it never earns a lock from its adaptation. -/
theorem masked_unit_fails_every_fresh_probe (x₀ x₁ s₀ : Int) (hne : x₁ ≠ x₀) :
    verdict maskedPlasticLens.act
      (maskedPlasticLens.upd s₀ x₀ (2 * x₀)).2 x₁ (2 * x₁) = .fail := by
  have h : x₁ + (2 * x₀ - x₀) ≠ 2 * x₁ := by omega
  simp [verdict, maskedPlasticLens, h]

/-! ## C. Regimes, cone, cochains, scale loops -/

/-- W6 again, against the "non-trivial invariant" fix: this map conserves a NON-constant
    invariant, has no fixed point, and is divergent. Non-triviality does not separate the regimes. -/
theorem nontrivial_invariant_still_overlaps :
    IsCoherentTrace (fun p : Nat × Bool => (p.1 + 1, p.2)) (fun p => p.2) ∧
    IsDivergentTrace (fun p : Nat × Bool => (p.1 + 1, p.2)) (fun p => p.1) := by
  refine ⟨⟨fun _ => rfl, fun s hs => ?_⟩, fun s => ?_⟩
  · have h1 : s.1 + 1 = s.1 := congrArg Prod.fst hs
    omega
  · show s.1 < s.1 + 1
    omega

/-- The orbit returns to its start. -/
def IsRecurrentAt {St : Type} (T : St → St) (s : St) : Prop :=
  ∃ p, 0 < p ∧ iterStep T p s = s

/-- Coherent, v2: conserves the invariant on the orbit, moves, and RETURNS. -/
def IsCoherentAt {St W : Type} (T : St → St) (inv : St → W) (s : St) : Prop :=
  (∀ n, inv (iterStep T n s) = inv s) ∧ T s ≠ s ∧ IsRecurrentAt T s

theorem recurrent_not_divergent {St : Type} {T : St → St} {V : St → Nat} {s : St}
    (hrec : IsRecurrentAt T s) : ¬ IsDivergentTrace T V := by
  intro hdiv
  obtain ⟨p, hp, hret⟩ := hrec
  have h := divergent_unbounded_growth hdiv s p
  rw [hret] at h
  omega

theorem contractive_orbit_le {St : Type} {T : St → St} {V : St → Nat}
    (h : IsContractiveTrace T V) (s : St) : ∀ n, V (iterStep T n s) ≤ V s := by
  intro n
  induction n with
  | zero => exact Nat.le_refl _
  | succ k ih =>
    show V (T (iterStep T k s)) ≤ V s
    by_cases h0 : V (iterStep T k s) = 0
    · rw [h.1 _ h0]; exact Nat.zero_le _
    · have := h.2 _ (Nat.pos_of_ne_zero h0)
      omega

theorem recurrent_not_contractive {St : Type} {T : St → St} {V : St → Nat} {s : St}
    (hrec : IsRecurrentAt T s) (hact : 0 < V s) : ¬ IsContractiveTrace T V := by
  intro hc
  obtain ⟨p, hp, hret⟩ := hrec
  cases p with
  | zero => omega
  | succ k =>
    have hle := contractive_orbit_le hc s k
    have hstep : V (T (iterStep T k s)) < V s := by
      by_cases h0 : V (iterStep T k s) = 0
      · rw [hc.1 _ h0]; exact hact
      · have := hc.2 _ (Nat.pos_of_ne_zero h0)
        omega
    have hret' : T (iterStep T k s) = s := hret
    rw [hret'] at hstep
    omega

/-- REGIMES SEPARATE (closes W6): a coherent orbit is not divergent and, when active,
    not contractive — for EVERY choice of observables, including a free invariant. -/
theorem coherentAt_excludes_other_regimes {St W : Type} {T : St → St} {inv : St → W} {s : St}
    (h : IsCoherentAt T inv s) (V : St → Nat) :
    ¬ IsDivergentTrace T V ∧ (0 < V s → ¬ IsContractiveTrace T V) :=
  ⟨recurrent_not_divergent h.2.2, fun hact => recurrent_not_contractive h.2.2 hact⟩

/-- Non-vacuity: the flip on `Bool` is coherent in the v2 sense. -/
theorem inhabited_coherentAt : IsCoherentAt (fun b : Bool => !b) (fun _ => ()) true :=
  ⟨fun _ => rfl, by decide, ⟨2, by decide, by decide⟩⟩

/-- The closed cone region, and the interior with its axis. -/
def InCone (L : Int) (p : SetpointPair) : Prop := 0 ≤ p.y ∧ p.y ≤ p.x ∧ p.x ≤ L
def InInterior (L : Int) (p : SetpointPair) : Prop := 0 ≤ p.y ∧ p.y < p.x ∧ p.x ≤ L

/-- APEX UNIQUENESS (closes W8): on the closed cone, the apex is the ONLY point that is
    neither interior nor exterior. -/
theorem apex_unique (L : Int) (hL : 0 ≤ L) (p : SetpointPair) :
    (InCone L p ∧ ¬ InInterior L p ∧ ¬ IsExteriorCell L p) ↔ p = apexPair := by
  cases p with
  | mk x y =>
    constructor
    · intro ⟨hc, hni, hne⟩
      dsimp [InCone, InInterior, IsExteriorCell] at hc hni hne
      have hxy : x ≤ y := Int.not_lt.mp (fun h => hni ⟨hc.1, h, hc.2.2⟩)
      have hx0 : x ≤ 0 := Int.not_lt.mp (fun h => hne ⟨h, hxy, by omega⟩)
      have hx : x = 0 := by omega
      have hy : y = 0 := by omega
      subst hx; subst hy; rfl
    · intro h
      have hx : x = 0 := congrArg SetpointPair.x h
      have hy : y = 0 := congrArg SetpointPair.y h
      subst hx; subst hy
      dsimp [InCone, InInterior, IsExteriorCell]
      exact ⟨⟨Int.le_refl 0, Int.le_refl 0, hL⟩,
             fun h' => Int.lt_irrefl 0 h'.2.1, fun h' => Int.lt_irrefl 0 h'.1⟩

/-- THE CONVERSE (closes reading gap): if every one-stop detour agrees with the direct step,
    a potential exists. -/
theorem flat_implies_potential {V : Type} (α : V → V → Int) (v₀ : V)
    (hflat : ∀ x k y, holonomy α x [k] [] y = 0) : ∃ φ : V → Int, α = d0 φ := by
  refine ⟨fun v => α v₀ v, ?_⟩
  funext x y
  have h := hflat v₀ x y
  dsimp [holonomy, pathSum, d0] at h ⊢
  omega

/-- Potential exists exactly when every pair of paths agrees. -/
theorem potential_iff_flat {V : Type} (α : V → V → Int) (v₀ : V) :
    (∃ φ : V → Int, α = d0 φ) ↔ ∀ x ks₁ ks₂ y, holonomy α x ks₁ ks₂ y = 0 := by
  constructor
  · intro ⟨φ, hφ⟩ x ks₁ ks₂ y
    rw [hφ]
    exact exact_cochain_zero_holonomy φ x ks₁ ks₂ y
  · intro h
    exact flat_implies_potential α v₀ (fun x k y => h x [k] [] y)

/-- W5, honest form: if two units agree, their gaps to ANY third unit are equal.
    Agreement fixes nothing about the size of that gap. -/
theorem agreement_says_nothing_about_the_gap {X Y : Screen} (z : Y.A → Int)
    (P₁ P₂ T : Lens X Y) (s₁ : P₁.S) (s₂ : P₂.S) (t : T.S) (x : X.A)
    (h : lensDefect z P₁ P₂ s₁ s₂ x = 0) :
    lensDefect z P₁ T s₁ t x = lensDefect z P₂ T s₂ t x := by
  dsimp [lensDefect] at h ⊢
  omega

def constLens (c : Int) : Lens ⟨Int, Int⟩ ⟨Int, Int⟩ where
  S   := Unit
  act := fun _ _ => c
  upd := fun _ _ r => (r, ())

/-- ...and every gap is realised: for each bias there are two agreeing units, both off by it. -/
theorem agreement_is_compatible_with_any_bias (t bias : Int) :
    lensDefect (fun y => y) (constLens (t + bias)) (constLens (t + bias)) () () 0 = 0 ∧
    lensDefect (fun y => y) (constLens (t + bias)) (constLens t) () () 0 = bias := by
  dsimp [lensDefect, constLens]
  constructor <;> omega

/-- Scale cells that carry units: `up` cells are exterior, `down` cells are interior. -/
inductive ScaleCell (L : Int) (Γ : Int → Screen) : Int → Int → Type 1 where
  | up   {x y : Int} (h : IsExteriorCell L ⟨x, y⟩) (e : Lens (Γ x) (Γ y)) : ScaleCell L Γ x y
  | down {x y : Int} (h : IsStrictInterior L ⟨x, y⟩) (e : Lens (Γ x) (Γ y)) : ScaleCell L Γ x y

def ScaleCell.lens {L : Int} {Γ : Int → Screen} {x y : Int} : ScaleCell L Γ x y → Lens (Γ x) (Γ y)
  | .up _ e => e
  | .down _ e => e

inductive ScalePath (L : Int) (Γ : Int → Screen) : Int → Int → Type 1 where
  | nil (x : Int) : ScalePath L Γ x x
  | cons {x k y : Int} (c : ScaleCell L Γ x k) (p : ScalePath L Γ k y) : ScalePath L Γ x y

/-- A path of cells compiles to one unit between its end screens. -/
def ScalePath.compile {L : Int} {Γ : Int → Screen} :
    {x y : Int} → ScalePath L Γ x y → Lens (Γ x) (Γ y)
  | _, _, .nil x => Lens.id (Γ x)
  | _, _, .cons c p => p.compile ∘ₗ c.lens

def ScalePath.downs {L : Int} {Γ : Int → Screen} : {x y : Int} → ScalePath L Γ x y → Nat
  | _, _, .nil _ => 0
  | _, _, .cons (.up _ _) p => p.downs
  | _, _, .cons (.down _ _) p => p.downs + 1

/-- A path climbs if some `up` cell goes to a strictly higher level. -/
def ScalePath.climbs {L : Int} {Γ : Int → Screen} : {x y : Int} → ScalePath L Γ x y → Prop
  | _, _, .nil _ => False
  | x, _, .cons (k := k) (.up _ _) p => x < k ∨ p.climbs
  | _, _, .cons (.down _ _) p => p.climbs

theorem ScalePath.up_only_order {L : Int} {Γ : Int → Screen} {x y : Int}
    (p : ScalePath L Γ x y) (h0 : p.downs = 0) : x ≤ y ∧ (p.climbs → x < y) := by
  induction p with
  | nil x => exact ⟨Int.le_refl _, fun h => h.elim⟩
  | cons c p ih =>
    cases c with
    | up h e =>
      have ih' := ih h0
      dsimp [IsExteriorCell] at h
      refine ⟨by omega, ?_⟩
      intro hc
      cases hc with
      | inl hlt => omega
      | inr hp => have := ih'.2 hp; omega
    | down h e =>
      simp [ScalePath.downs] at h0

/-- SCALE LOOPS NEED THE INTERIOR (closes W7): a closed path of UNITS that climbs anywhere
    contains at least one interior cell. This is a statement about units, not bare coordinates. -/
theorem scale_loop_needs_interior_cell {L : Int} {Γ : Int → Screen} {x : Int}
    (p : ScalePath L Γ x x) (hclimb : p.climbs) : 0 < p.downs := by
  cases hd : p.downs with
  | zero =>
    have := (p.up_only_order hd).2 hclimb
    omega
  | succ n => omega

/-- THE HANDSHAKE IS NOT A LOOP: an up-only path has no interior cell, yet its compiled unit
    still carries replies from the top screen back to the bottom screen. -/
theorem up_only_path_still_replies {L : Int} {Γ : Int → Screen} {x y : Int}
    (h : IsExteriorCell L ⟨x, y⟩) (e : Lens (Γ x) (Γ y)) :
    (ScalePath.cons (.up h e) (.nil y) : ScalePath L Γ x y).downs = 0 ∧
    ∀ (s : e.S) (a : (Γ x).A) (r : (Γ y).R),
      ((ScalePath.cons (.up h e) (.nil y) : ScalePath L Γ x y).compile.upd (s, ()) a r).1
        = (e.upd s a r).1 :=
  ⟨rfl, fun _ _ _ => rfl⟩

end ObeliskV2

#print axioms ObeliskV2.two_stay_two
#print axioms ObeliskV2.Rewrite.atoms_eq
#print axioms ObeliskV2.Rewrite.compile_iso
#print axioms ObeliskV2.isoSeq
#print axioms ObeliskV2.isoPar
#print axioms ObeliskV2.certified_safe
#print axioms ObeliskV2.certified_seq
#print axioms ObeliskV2.certified_wireK
#print axioms ObeliskV2.decLens_not_certified
#print axioms ObeliskV2.Move.first_law
#print axioms ObeliskV2.Move.second_law
#print axioms ObeliskV2.Move.is_v1_step
#print axioms ObeliskV2.Move.M_rises_only_by_fail
#print axioms ObeliskV2.Move.J_rises_only_by_engage
#print axioms ObeliskV2.Move.C_rises_only_by_lock
#print axioms ObeliskV2.Move.free_bound
#print axioms ObeliskV2.Move.C_bound
#print axioms ObeliskV2.Quiet.bounded
#print axioms ObeliskV2.dead_cell_cannot_move
#print axioms ObeliskV2.Run.first_law
#print axioms ObeliskV2.Run.free_bound
#print axioms ObeliskV2.Run.C_le
#print axioms ObeliskV2.Move2.xfer_conserves
#print axioms ObeliskV2.Run2.isolation
#print axioms ObeliskV2.coupled_run_exceeds_isolated_bound
#print axioms ObeliskV2.true_unit_always_passes
#print axioms ObeliskV2.masked_unit_fails_every_fresh_probe
#print axioms ObeliskV2.nontrivial_invariant_still_overlaps
#print axioms ObeliskV2.coherentAt_excludes_other_regimes
#print axioms ObeliskV2.inhabited_coherentAt
#print axioms ObeliskV2.apex_unique
#print axioms ObeliskV2.flat_implies_potential
#print axioms ObeliskV2.potential_iff_flat
#print axioms ObeliskV2.agreement_says_nothing_about_the_gap
#print axioms ObeliskV2.agreement_is_compatible_with_any_bias
#print axioms ObeliskV2.scale_loop_needs_interior_cell
#print axioms ObeliskV2.up_only_path_still_replies
