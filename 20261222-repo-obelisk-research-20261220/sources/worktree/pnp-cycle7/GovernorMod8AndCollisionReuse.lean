import ForceDictionary
import QueryMixingDepth
import MultiCutReuse
import FeedbackRankFibre
import V8Core
import Width
import HC4Nine
import Obelisk.Recovery
import StandaloneComplexityBridge
import Mathlib.Data.Fintype.Perm
import Mathlib.GroupTheory.OrderOfElement

/-!
# Cycle 7: Universal Mod-8 Super-Symplectic Radical Detection, Constructive Exceptional-Block
# Wire-Dependent Gate Elimination (Super-`n` `PanelCost.J 1` Bounds), `# governor` Collision-Chromatic
# & Reversible-Predictive Unification, and Dead-Routes C5–C6 Kernel Certification

Workspace: `/Users/will/Developer/obelisk-v6-wt/pnp-cycle7/`
Built strictly through Obelisk's force logic and native algorithms (`Obelisk.Recovery`,
`ForceDictionary`, `PanelCost`, `SignCircuitCut`, `SinkTwo.Dag`, `Nine`, `Width`, `V8`,
`StandaloneComplexityBridge` / `UnifiedComplexityDuality`), folding in the 219-page `# governor`
synthesis (`Untitled 10.pdf`). Compiled single-core with `-j1 -DwarningAsError=true`,
`set_option autoImplicit false`, zero `sorry`, zero `native_decide`, and standard axioms
`[propext, Classical.choice, Quot.sound]` only.
-/

set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace ObeliskPvsNP.Cycle7

open Finset BigOperators Matrix
open ObeliskV6.Analysis.Information.SignCircuitCut

/-- Single-output Boolean evaluation of `D_dag : SinkTwo.Dag n s` in `ZMod 2`. -/
def dagEval {n s : ℕ} (D_dag : SinkTwo.Dag n s) (x : SinkTwo.X n) : ZMod 2 :=
  D_dag.e + SinkTwo.dot D_dag.p x + SinkTwo.dot D_dag.b (D_dag.run x)

/-- Parity (`XOR`) of `len` consecutive coordinates starting at `offset`. -/
def xorSlice (N offset : ℕ) : (len : ℕ) → (offset + len ≤ N) → (Fin N → Bool) → Bool
  | 0, _, _ => false
  | m + 1, h, x => xor (xorSlice N offset m (Nat.le_of_succ_le h) x) (x ⟨offset + m, h⟩)

@[simp] private lemma b2z_xor (a b : Bool) : b2z (xor a b) = b2z a + b2z b := by
  cases a <;> cases b <;> rfl

@[simp] private lemma b2z_and (a b : Bool) : b2z (a && b) = b2z a * b2z b := by
  cases a <;> cases b <;> rfl

/-! ## 1. Universal All-`(n, s, k)` Super-Symplectic Mod-8 Radical Detection & `Res` Homomorphism -/

/-- **1.1 Multiplicative Group-Homomorphism Law for Mod-8 Odd Residues (`resMul`, Choice-Free)**:
    Under integer multiplication of normalized Walsh coefficients (corresponding to direct sums of
    Boolean functions on disjoint input blocks), `Nine.Res` adds both the mod-4 sign phase `p` and
    the mod-8 residue digit `h` in `ZMod 2 × ZMod 2`. -/
private lemma zmod2_cases_choiceFree (x : ZMod 2) : x = 0 ∨ x = 1 := by
  match x with
  | ⟨0, _⟩ => exact Or.inl rfl
  | ⟨1, _⟩ => exact Or.inr rfl

theorem resMul {u v : ℤ} {p₁ h₁ p₂ h₂ : SinkTwo.K}
    (hu : Nine.Res u p₁ h₁) (hv : Nine.Res v p₂ h₂) :
    Nine.Res (u * v) (p₁ + p₂) (h₁ + h₂) := by
  unfold Nine.Res at *
  obtain ⟨q₁, hq₁⟩ := hu
  obtain ⟨q₂, hq₂⟩ := hv
  let a₁ : ℤ := SinkTwo.sg p₁ + 4 * SinkTwo.val h₁
  let a₂ : ℤ := SinkTwo.sg p₂ + 4 * SinkTwo.val h₂
  have huEq : u = a₁ + 8 * q₁ := by dsimp [a₁]; omega
  have hvEq : v = a₂ + 8 * q₂ := by dsimp [a₂]; omega
  have hBase : 8 ∣ a₁ * a₂ - (SinkTwo.sg (p₁ + p₂) + 4 * SinkTwo.val (h₁ + h₂)) := by
    dsimp [a₁, a₂]
    rcases zmod2_cases_choiceFree p₁ with rfl | rfl <;>
      rcases zmod2_cases_choiceFree h₁ with rfl | rfl <;>
      rcases zmod2_cases_choiceFree p₂ with rfl | rfl <;>
      rcases zmod2_cases_choiceFree h₂ with rfl | rfl <;>
      decide
  obtain ⟨q₀, hq₀⟩ := hBase
  have hq₀Eq : a₁ * a₂ - (SinkTwo.sg (p₁ + p₂) + 4 * SinkTwo.val (h₁ + h₂)) = 8 * q₀ := hq₀
  refine ⟨q₀ + a₁ * q₂ + a₂ * q₁ + 8 * q₁ * q₂, ?_⟩
  calc u * v - (SinkTwo.sg (p₁ + p₂) + 4 * SinkTwo.val (h₁ + h₂))
      = (a₁ * a₂ - (SinkTwo.sg (p₁ + p₂) + 4 * SinkTwo.val (h₁ + h₂))) +
          8 * (a₁ * q₂ + a₂ * q₁ + 8 * q₁ * q₂) := by rw [huEq, hvEq]; ring
    _ = 8 * (q₀ + a₁ * q₂ + a₂ * q₁ + 8 * q₁ * q₂) := by rw [hq₀Eq]; ring

private lemma resProd_finset {ι : Type} (S : Finset ι)
    (valF : ι → ℤ) (pF hF : ι → SinkTwo.K)
    (hEach : ∀ i ∈ S, Nine.Res (valF i) (pF i) (hF i)) :
    Nine.Res (∏ i ∈ S, valF i) (∑ i ∈ S, pF i) (∑ i ∈ S, hF i) := by
  classical
  induction S using Finset.induction_on with
  | empty =>
      simp [Nine.Res, SinkTwo.sg, SinkTwo.val]
  | @insert a S ha ih =>
      rw [Finset.prod_insert ha, Finset.sum_insert ha, Finset.sum_insert ha]
      exact resMul (hEach a (Finset.mem_insert_self a S))
        (ih fun i hi => hEach i (Finset.mem_insert_of_mem hi))

private lemma resNegSign {v : ℤ} {p h a : SinkTwo.K}
    (hv : Nine.Res v p h) :
    Nine.Res (SinkTwo.sg a * v) (p + a) h := by
  have hSign : Nine.Res (SinkTwo.sg a) a 0 := by
    unfold Nine.Res
    rcases SinkTwo.bit a with rfl | rfl <;> decide
  have hMul := resMul hSign hv
  rwa [add_comm a p, zero_add] at hMul

/-- **1.2 Universal Symplectic Isotropic-Image Dimension Inequality (`n + k ≤ 2 * s`)**:
    Universalizes `Nine.tooLarge` from `(12, 8, 6)` to **all** `(n, s, k : ℕ)`: if an additive
    homomorphism `B : SinkTwo.X n →+ SinkTwo.L s` is injective and maps an injective `k`-dimensional
    subgroup `g : SinkTwo.X k →+ SinkTwo.X n` into the `Nine.sp`-orthogonal complement of `range B`,
    then `n + k ≤ 2 * s`. -/
theorem universal_symplectic_isotropic_image_bound {n s k : ℕ}
    (B : SinkTwo.X n →+ SinkTwo.L s) (inj : Function.Injective B)
    (g : SinkTwo.X k →+ SinkTwo.X n) (gi : Function.Injective g)
    (iso : ∀ x y, Nine.sp (B (g x)) (B y) = 0) :
    n + k ≤ 2 * s := by
  let f : SinkTwo.L s → ℤ := fun w => ∑ x : SinkTwo.X k, SinkTwo.sg (Nine.sp (B (g x)) w)
  have pos : ∀ w : SinkTwo.L s, 0 ≤ f w := by
    intro w
    dsimp only [f]
    rw [SinkTwo.orth (fun x => Nine.sp (B (g x)) w)
      (fun x y => by rw [map_add, map_add, Nine.spAdd])]
    split
    · exact Nat.cast_nonneg _
    · exact le_rfl
  have cardX : ∀ m : ℕ, (Fintype.card (SinkTwo.X m) : ℤ) = (2 : ℤ) ^ m := by
    intro m
    rw [Fintype.card_fun, ZMod.card 2, Fintype.card_fin]
    simp
  have cardL : (Fintype.card (SinkTwo.L s) : ℤ) = (2 : ℤ) ^ (2 * s) := by
    rw [Fintype.card_fun, Fintype.card_prod, ZMod.card 2, Fintype.card_fin]
    push_cast
    rw [show (4 : ℤ) = 2 ^ 2 by decide, ← pow_mul]
  have tot : (∑ w : SinkTwo.L s, f w) = (2 : ℤ) ^ (2 * s) := by
    dsimp only [f]
    rw [Finset.sum_comm, Finset.sum_eq_single (0 : SinkTwo.X k)]
    · have h0 : ∀ w : SinkTwo.L s, SinkTwo.sg (Nine.sp (B (g 0)) w) = 1 := by
        intro w
        rw [map_zero, map_zero]
        have hsp0 : Nine.sp (0 : SinkTwo.L s) w = 0 := by simp [Nine.sp]
        rw [hsp0]; rfl
      simp_rw [h0]
      rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one, cardL]
    · intro x _ hx
      refine Nine.spOrt (B (g x)) fun h0 => hx (gi (inj ?_))
      rw [h0, map_zero, map_zero]
    · intro hAbs
      exact False.elim (hAbs (Finset.mem_univ 0))
  have fOnB : ∀ y : SinkTwo.X n, f (B y) = (2 : ℤ) ^ k := by
    intro y
    dsimp only [f]
    have h1 : ∀ x : SinkTwo.X k, SinkTwo.sg (Nine.sp (B (g x)) (B y)) = 1 := by
      intro x; rw [iso x y]; rfl
    simp_rw [h1]
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one, cardX k]
  have hSubLe : (∑ y : SinkTwo.X n, f (B y)) ≤ ∑ w : SinkTwo.L s, f w := by
    rw [← Finset.sum_image inj.injOn]
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun w _ _ => pos w)
  simp_rw [fOnB] at hSubLe
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, cardX n, ← pow_add, tot] at hSubLe
  have hNatPow : (2 : ℕ) ^ (n + k) ≤ 2 ^ (2 * s) := by exact_mod_cast hSubLe
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hNatPow

/-- **1.3 Universal All-`(n, s, k)` Super-Symplectic Mod-8 Radical-Detection Lower Bound**:
    Universalizes `Nine.fail` to **all** `(n, s, k : ℕ)`: for any `D : SinkTwo.Dag n s` whose
    normalized series `D.series` admits `Nine.Res` mod-8 digits `(p, h)` such that `pol p` has an
    injective `k`-dimensional isotropic subgroup `g : SinkTwo.X k →+ SinkTwo.X n` AND `(pol p, Nine.four h)`
    jointly detect every nonzero vector (`x = 0`), we have **`n + k ≤ 2 * s`**.
    Whenever `k > n - 2 * r` (where `2 * r` is the mod-4 polar rank, so `n = 2 * r + k`!), this gives
    `2 * n - 2 * r ≤ 2 * s`, i.e., `n - r ≤ s`, strictly beating Cycle 6's `r ≤ s` whenever `2 * r < n`! -/
theorem universal_mod8_radical_detection_dag_bound {n s k : ℕ}
    (D : SinkTwo.Dag n s) (p h : SinkTwo.X n → SinkTwo.K)
    (spec : ∀ t, Nine.Res (D.series t) (p t) (h t))
    (g : SinkTwo.X k →+ SinkTwo.X n) (gi : Function.Injective g)
    (iso : ∀ x y, SinkTwo.pol p (g x) y = 0)
    (detect : ∀ x, (∀ y, SinkTwo.pol p x y = 0) → (∀ y z w, Nine.four h x y z w = 0) → x = 0) :
    n + k ≤ 2 * s := by
  have st : ∀ t : SinkTwo.X n, Function.Injective D.M ∧ ∃ l, D.M l = D.rhs t ∅ := fun t =>
    D.singleton t (by
      have a := spec t
      unfold Nine.Res at a
      rcases SinkTwo.Dag.sgUnit (p t) with e | e <;> omega)
  have inj : Function.Injective D.M := (st 0).1
  classical
  choose l hl using fun t => (st t).2
  obtain ⟨v, c, hc, r⟩ := Nine.logDigits D l hl inj
  have eq : ∀ t : SinkTwo.X n, p t = Nine.bottom D l v c t ∧ h t = Nine.upper D l v c t :=
    fun t => Nine.resUnique (spec t) (r t) (by simp)
  have ep : p = Nine.bottom D l v c := funext fun t => (eq t).1
  have eh : h = Nine.upper D l v c := funext fun t => (eq t).2
  let A := Nine.center D l hl inj
  have e : ∀ t : SinkTwo.X n, A t = l t + l 0 := fun _ => rfl
  let B := Nine.proj A c
  have b : ∀ x y : SinkTwo.X n, SinkTwo.pol p x y = Nine.sp (B x) (B y) := by
    intro x y; rw [ep]; exact Nine.bottomPol D l v c A e x y
  have ker : ∀ x : SinkTwo.X n, B x = 0 → x = 0 := by
    intro x hx
    apply detect
    · intro y; rw [b, hx]; simp [Nine.sp]
    · intro y z w
      rw [eh]
      refine Nine.unitRadical D l v c hc A e x ?_ y z w
      intro i hi
      have q := congrFun hx i
      simpa [B, Nine.proj, hi] using q
  have hBinj : Function.Injective B := by
    intro x y he
    have z : ∀ u : SinkTwo.X n, u + u = 0 := fun u => funext fun _ => SinkTwo.two _
    have yy : B y + B y = 0 := by rw [← map_add, z, map_zero]
    exact add_right_cancel ((ker (x + y) (by rw [map_add, he, yy])).trans (z y).symm)
  exact universal_symplectic_isotropic_image_bound B hBinj g gi
    (fun x y => (b (g x) y).symm.trans (iso x y))

/-- Universal wire-truncation projection `V n (s + 1) →+ V n s`. -/
def universalCut (n s : ℕ) : SinkTwo.V n (s + 1) →+ SinkTwo.V n s where
  toFun w := (w.1, fun i => w.2 i.castSucc)
  map_add' _ _ := rfl
  map_zero' := rfl

/-- Universal output product of an appended `(s + 1)`-th AND gate. -/
def universalLastProd {n s : ℕ} (D : SinkTwo.Dag n s)
    (F : SinkTwo.V n s →+ SinkTwo.Pair) (d : SinkTwo.Pair) (x : SinkTwo.X n) : SinkTwo.K :=
  let z := F (x, D.run x) + d
  z.1 * z.2

/-- Universalization of `Nine.Target.appendGate` from `(12, 7)` to all `(n, s)`. -/
noncomputable def universalAppendGate {n s : ℕ} (D : SinkTwo.Dag n s)
    (F : SinkTwo.V n s →+ SinkTwo.Pair) (d : SinkTwo.Pair) (e : SinkTwo.K) :
    SinkTwo.Dag n (s + 1) where
  row := Fin.snoc (fun i => (D.row i).comp (universalCut n s)) (F.comp (universalCut n s))
  d := Fin.snoc D.d d
  p := 0
  b := SinkTwo.unit (Fin.last s)
  e := e
  run x := Fin.snoc (D.run x) (universalLastProd D F d x)
  tri := by
    intro i x y z h
    induction i using Fin.lastCases with
    | last =>
        have q : universalCut n s (x, y) = universalCut n s (x, z) :=
          Prod.ext rfl (funext fun j => h j.castSucc (Fin.castSucc_lt_last j))
        simp only [Fin.snoc_last, AddMonoidHom.comp_apply, q]
    | cast j =>
        simp only [Fin.snoc_castSucc, AddMonoidHom.comp_apply]
        exact D.tri j x _ _ fun i hi => h i.castSucc (Fin.castSucc_lt_castSucc_iff.mpr hi)
  ok := by
    intro x i
    have q : universalCut n s (x, Fin.snoc (D.run x) (universalLastProd D F d x)) = (x, D.run x) :=
      Prod.ext rfl (funext fun j => by simp [universalCut])
    induction i using Fin.lastCases with
    | last =>
        simp only [Fin.snoc_last, AddMonoidHom.comp_apply, q]
        rfl
    | cast j =>
        simp only [Fin.snoc_castSucc, AddMonoidHom.comp_apply, q]
        exact D.ok x j

/-- **1.4 Universal 2-Wire Unrestricted-Decoder Reduction (`universal_two_wire_panel_to_dag_succ`)**:
    For **every** `(n, s : ℕ)`, any `s`-AND `SinkTwo.Dag n s` feeding two affine output wires
    `out (x, D.run x) + bias` into an **arbitrary** 2-bit Boolean decoder `dec : SinkTwo.Pair → SinkTwo.K`
    compiles into a single-output `SinkTwo.Dag n (s + 1)` with at most `s + 1` AND gates. -/
theorem universal_two_wire_panel_to_dag_succ {n s : ℕ}
    (D : SinkTwo.Dag n s) (out : SinkTwo.V n s →+ SinkTwo.Pair)
    (bias : SinkTwo.Pair) (dec : SinkTwo.Pair → SinkTwo.K) :
    ∃ D' : SinkTwo.Dag n (s + 1),
      ∀ x : SinkTwo.X n, dagEval D' x = dec (out (x, D.run x) + bias) := by
  obtain ⟨L, d, e, hDec⟩ := Nine.Target.decoder dec
  let D' := universalAppendGate D (L.comp out) (L bias + d) e
  refine ⟨D', fun x => ?_⟩
  have hLast : (Fin.snoc (α := fun _ : Fin (s + 1) => SinkTwo.K)
      (D.run x) (universalLastProd D (L.comp out) (L bias + d) x)) (Fin.last s) =
      universalLastProd D (L.comp out) (L bias + d) x := Fin.snoc_last _ _
  unfold dagEval
  dsimp only [D', universalAppendGate]
  have hDot0 : SinkTwo.dot (0 : SinkTwo.X n) x = 0 := by simp [SinkTwo.dot]
  have hDotUnit : SinkTwo.dot (SinkTwo.unit (Fin.last s))
      (Fin.snoc (D.run x) (universalLastProd D (L.comp out) (L bias + d) x)) =
      universalLastProd D (L.comp out) (L bias + d) x := by
    unfold SinkTwo.dot SinkTwo.unit
    rw [Finset.sum_eq_single (Fin.last s)]
    · simp [hLast]
    · intro b _ hb
      have hne : Fin.last s ≠ b := Ne.symm hb
      simp [hne]
    · intro hAbs; exact False.elim (hAbs (Finset.mem_univ _))
  rw [hDot0, add_zero, hDotUnit, hDec (out (x, D.run x) + bias), map_add, add_assoc]
  rfl

/-- Canonical block coordinate equivalence `SinkTwo.X (12 * r) ≃ (Fin r → SinkTwo.X 12)`. -/
def hc4BlockEquiv (r : ℕ) : SinkTwo.X (12 * r) ≃ (Fin r → SinkTwo.X 12) where
  toFun x b j := x ⟨12 * b.val + j.val, by omega⟩
  invFun y idx :=
    y ⟨idx.val / 12, by have := idx.isLt; omega⟩
      ⟨idx.val % 12, Nat.mod_lt _ (by decide)⟩
  left_inv x := by
    funext idx
    dsimp only
    exact congrArg x (Fin.ext (Nat.div_add_mod idx.val 12))
  right_inv y := by
    funext b j
    dsimp only
    have hb : (12 * b.val + j.val) / 12 = b.val := by omega
    have hj : (12 * b.val + j.val) % 12 = j.val := by omega
    exact congrArg₂ y (Fin.ext hb) (Fin.ext hj)

/-- Direct-sum Boolean function `HC_4^{\oplus r}` on `12 * r` inputs (`ZMod 2` sum of `r` disjoint
    copies of `Nine.Target.hc4`). -/
def hc4DirectSum (r : ℕ) (x : SinkTwo.X (12 * r)) : SinkTwo.K :=
  ∑ b : Fin r, Nine.Target.hc4 (hc4BlockEquiv r x b)

/-- Pure mathematical Walsh transform of a single copy of `Nine.Target.hc4` on `SinkTwo.X 12`. -/
def walshHC4 (u : SinkTwo.X 12) : ℤ :=
  ∑ y : SinkTwo.X 12, SinkTwo.sg (Nine.Target.hc4 y + SinkTwo.dot u y)

private lemma walshHC4_div16_and_res (u : SinkTwo.X 12) :
    ∃ s1 : ℤ,
      walshHC4 u = 16 * s1 ∧
      Nine.Res s1 (Nine.Target.phase u) (Nine.Target.high u) := by
  have hTrEq : Nine.Target.tr u 0 Nine.Target.cycles =
      SinkTwo.sg (Nine.Target.linear u) * walshHC4 u := by
    have eq := Equiv.sum_comp (Equiv.addRight (fun _ : Fin 12 => (1 : SinkTwo.K)))
      (fun y : SinkTwo.X 12 => SinkTwo.sg (Nine.Target.hc4 y + SinkTwo.dot u y))
    unfold walshHC4 Nine.Target.tr
    rw [← eq, Finset.mul_sum]
    refine Finset.sum_congr rfl fun x _ => ?_
    have f : Nine.Target.flip x = x + (fun _ => 1) := rfl
    have g0 : Nine.Target.cyl 0 x = 1 := by simp [Nine.Target.cyl]
    change SinkTwo.sg (SinkTwo.dot u x) * Nine.Target.cyl 0 x *
        SinkTwo.sg (Nine.Target.hc4 (Nine.Target.flip x)) =
      SinkTwo.sg (Nine.Target.linear u) *
        SinkTwo.sg (Nine.Target.hc4 (Nine.Target.flip x) + SinkTwo.dot u (Nine.Target.flip x))
    rw [g0, mul_one, f, SinkTwo.dotRight, SinkTwo.sgAdd, SinkTwo.sgAdd]
    unfold Nine.Target.linear
    rcases SinkTwo.Dag.sgUnit (SinkTwo.dot u (fun _ => 1)) with h | h <;> rw [h] <;> ring
  obtain ⟨z, hz⟩ := Nine.Target.walshCertificate u
  rw [hTrEq] at hz
  let ε : ℤ := SinkTwo.sg (Nine.Target.linear u)
  have hεSq : ε * ε = 1 := by
    dsimp [ε]
    unfold Nine.Target.linear
    rcases SinkTwo.Dag.sgUnit (SinkTwo.dot u (fun _ => 1)) with h | h <;> rw [h] <;> ring
  let s1 : ℤ := ε * Nine.Target.model u + 8 * (ε * z)
  have hWalshEq : walshHC4 u = 16 * s1 := by
    have h1 : ε * Nine.Target.tr u 0 Nine.Target.cycles = walshHC4 u := by
      rw [hTrEq, ← mul_assoc]
      change (ε * ε) * walshHC4 u = walshHC4 u
      rw [hεSq, one_mul]
    have h2 : Nine.Target.tr u 0 Nine.Target.cycles = 16 * Nine.Target.model u + 128 * z := by
      linarith
    have h3 : walshHC4 u = ε * (16 * Nine.Target.model u + 128 * z) := by
      rw [← h1, h2]
    dsimp [s1]
    linarith
  have hModelRes : Nine.Res (ε * Nine.Target.model u)
      (Nine.Target.low u + Nine.Target.linear u) (Nine.Target.high u) :=
    resNegSign (Nine.Target.modelEq u)
  have hS1Res : Nine.Res s1 (Nine.Target.phase u) (Nine.Target.high u) := by
    unfold Nine.Target.phase
    unfold Nine.Res at hModelRes ⊢
    obtain ⟨q, hq⟩ := hModelRes
    refine ⟨q + ε * z, ?_⟩
    dsimp [s1]
    linarith
  exact ⟨s1, hWalshEq, hS1Res⟩

private lemma dot_hc4BlockEquiv (r : ℕ) (t x : SinkTwo.X (12 * r)) :
    SinkTwo.dot t x =
      ∑ b : Fin r, SinkTwo.dot (hc4BlockEquiv r t b) (hc4BlockEquiv r x b) := by
  unfold SinkTwo.dot
  let pairEquiv : (Fin r × Fin 12) ≃ Fin (12 * r) :=
    { toFun := fun p => ⟨12 * p.1.val + p.2.val, by omega⟩
      invFun := fun idx =>
        (⟨idx.val / 12, by have := idx.isLt; omega⟩,
         ⟨idx.val % 12, Nat.mod_lt _ (by decide)⟩)
      left_inv := fun ⟨b, j⟩ => by
        apply Prod.ext
        · exact Fin.ext (by dsimp; omega)
        · exact Fin.ext (by dsimp; omega)
      right_inv := fun idx => Fin.ext (Nat.div_add_mod idx.val 12) }
  rw [← Fintype.sum_equiv pairEquiv
    (fun p : Fin r × Fin 12 => t (pairEquiv p) * x (pairEquiv p))
    (fun idx => t idx * x idx)
    (fun _ => rfl)]
  rw [Fintype.sum_prod_type]
  rfl

private lemma walsh_hc4DirectSum_eq_prod (r : ℕ) (t : SinkTwo.X (12 * r)) :
    (∑ x : SinkTwo.X (12 * r), SinkTwo.sg (hc4DirectSum r x + SinkTwo.dot t x)) =
      ∏ b : Fin r, walshHC4 (hc4BlockEquiv r t b) := by
  have hPoint : ∀ x : SinkTwo.X (12 * r),
      SinkTwo.sg (hc4DirectSum r x + SinkTwo.dot t x) =
        ∏ b : Fin r, SinkTwo.sg (Nine.Target.hc4 (hc4BlockEquiv r x b) +
          SinkTwo.dot (hc4BlockEquiv r t b) (hc4BlockEquiv r x b)) := by
    intro x
    unfold hc4DirectSum
    rw [dot_hc4BlockEquiv r t x, ← Finset.sum_add_distrib, SinkTwo.sgSum]
  simp_rw [hPoint]
  rw [Fintype.sum_equiv (hc4BlockEquiv r) _
    (fun y : Fin r → SinkTwo.X 12 =>
      ∏ b : Fin r, SinkTwo.sg (Nine.Target.hc4 (y b) + SinkTwo.dot (hc4BlockEquiv r t b) (y b)))
    (fun _ => rfl)]
  exact (Fintype.prod_sum (fun (b : Fin r) (yb : SinkTwo.X 12) =>
    SinkTwo.sg (Nine.Target.hc4 yb + SinkTwo.dot (hc4BlockEquiv r t b) yb))).symm

private def singleBlock12 (r : ℕ) (b₀ : Fin r) (u : SinkTwo.X 12) : SinkTwo.X (12 * r) :=
  (hc4BlockEquiv r).symm (fun b => if b = b₀ then u else 0)

private lemma hc4BlockEquiv_singleBlock12 (r : ℕ) (b₀ b : Fin r) (u : SinkTwo.X 12) :
    hc4BlockEquiv r (singleBlock12 r b₀ u) b = if b = b₀ then u else 0 := by
  unfold singleBlock12
  rw [Equiv.apply_symm_apply]

private lemma hc4BlockEquiv_add (r : ℕ) (x y : SinkTwo.X (12 * r)) (b : Fin r) :
    hc4BlockEquiv r (x + y) b = hc4BlockEquiv r x b + hc4BlockEquiv r y b := rfl

private lemma hc4BlockEquiv_zero (r : ℕ) (b : Fin r) :
    hc4BlockEquiv r 0 b = 0 := rfl

/-- **1.5 All-`r` Direct-Sum `HC_4^{\oplus r}` Super-Symplectic Mod-8 Lower Bound (`8r + 1` & `8r`)**:
    For **every** copy count `r ≥ 1`, using `resMul` and `universal_mod8_radical_detection_dag_bound`
    on `(n = 12 * r, k = 6 * r)`:
    1. Every `D : SinkTwo.Dag (12 * r) s` computing `hc4DirectSum r` satisfies **`8 * r + 1 ≤ s`**
       (strictly exceeding Cycle 6's `3 * r` quadratic bound and `6 * r = n / 2` for all `r ≥ 1`,
       recovering `9 ≤ s` at `r = 1`).
    2. Every 2-wire unrestricted-decoder panel `(D : SinkTwo.Dag (12 * r) s_two, out, bias, dec)`
       computing `hc4DirectSum r` satisfies **`8 * r ≤ s_two`** (recovering `8 ≤ s_two` at `r = 1`). -/
theorem hc4_direct_sum_mod8_bound {r : ℕ} (hr : 1 ≤ r) :
    (∀ {s : ℕ} (D : SinkTwo.Dag (12 * r) s),
      (∀ x : SinkTwo.X (12 * r), dagEval D x = hc4DirectSum r x) →
      8 * r + 1 ≤ s) ∧
    (∀ {s_two : ℕ} (D : SinkTwo.Dag (12 * r) s_two)
      (out : SinkTwo.V (12 * r) s_two →+ SinkTwo.Pair)
      (bias : SinkTwo.Pair) (dec : SinkTwo.Pair → SinkTwo.K),
      (∀ x : SinkTwo.X (12 * r), dec (out (x, D.run x) + bias) = hc4DirectSum r x) →
      8 * r ≤ s_two) := by
  classical
  choose s1HC4 hs1Eq hs1Res using walshHC4_div16_and_res
  have hWalshFact : ∀ {s : ℕ} (D : SinkTwo.Dag (12 * r) s),
      (∀ x, dagEval D x = hc4DirectSum r x) →
      ∀ t : SinkTwo.X (12 * r),
        D.walsh t = (2 : ℤ) ^ (4 * r) * ∏ b : Fin r, s1HC4 (hc4BlockEquiv r t b) := by
    intro s D hEval t
    have hEqW : D.walsh t =
        ∑ x : SinkTwo.X (12 * r), SinkTwo.sg (hc4DirectSum r x + SinkTwo.dot t x) := by
      unfold SinkTwo.Dag.walsh
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [← hEval x]
      unfold dagEval SinkTwo.Dag.base
      rw [SinkTwo.dotAdd]
      congr 1; abel
    rw [hEqW, walsh_hc4DirectSum_eq_prod r t]
    simp_rw [hs1Eq]
    rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
    have h16 : (16 : ℤ) ^ r = (2 : ℤ) ^ (4 * r) := by
      rw [show (16 : ℤ) = 2 ^ 4 by decide, ← pow_mul]
    rw [h16]
  have hMainDag : ∀ {s : ℕ} (D : SinkTwo.Dag (12 * r) s),
      (∀ x : SinkTwo.X (12 * r), dagEval D x = hc4DirectSum r x) → 8 * r + 1 ≤ s := by
    intro s D hEval
    -- Step A: `s < 8 * r` is impossible by 2-adic valuation at `t = 0`:
    by_cases hlt8 : s < 8 * r
    · exfalso
      have hsLe : s ≤ 12 * r := by omega
      have hNorm0 := D.normalized hsLe 0
      rw [hWalshFact D hEval 0] at hNorm0
      have hProdRes0 : Nine.Res (∏ b : Fin r, s1HC4 (hc4BlockEquiv r 0 b))
          (∑ b : Fin r, Nine.Target.phase (hc4BlockEquiv r 0 b))
          (∑ b : Fin r, Nine.Target.high (hc4BlockEquiv r 0 b)) :=
        resProd_finset Finset.univ _ _ _ (fun b _ => hs1Res _)
      have hExpSplit : 12 * r - s = 4 * r + (8 * r - s) := by omega
      rw [hExpSplit, pow_add, mul_assoc] at hNorm0
      have hCancel := mul_left_cancel₀
        (show (2 : ℤ) ^ (4 * r) ≠ 0 from pow_ne_zero _ (by decide)) hNorm0
      have hPos : 1 ≤ 8 * r - s := by omega
      obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le' hPos
      have hEvenProd : 2 ∣ (∏ b : Fin r, s1HC4 (hc4BlockEquiv r 0 b)) := by
        rw [hCancel, hm, pow_succ']
        exact ⟨(2 : ℤ) ^ m * D.series 0, by ring⟩
      obtain ⟨kEv, hkEv⟩ := hEvenProd
      unfold Nine.Res at hProdRes0
      obtain ⟨q, hq⟩ := hProdRes0
      rw [hkEv] at hq
      rcases SinkTwo.bit (∑ b : Fin r, Nine.Target.phase (hc4BlockEquiv r 0 b)) with hp | hp <;>
        rcases SinkTwo.bit (∑ b : Fin r, Nine.Target.high (hc4BlockEquiv r 0 b)) with hh | hh <;>
        (rw [hp, hh] at hq; dsimp [SinkTwo.sg, SinkTwo.val] at hq; omega)
    · -- Step B: Now `8 * r ≤ s`. If `s = 8 * r`, apply `universal_mod8_radical_detection_dag_bound`!
      by_cases hEq8 : s = 8 * r
      · exfalso
        subst hEq8
        have hsLe : 8 * r ≤ 12 * r := by omega
        let p_r : SinkTwo.X (12 * r) → SinkTwo.K :=
          fun t => ∑ b : Fin r, Nine.Target.phase (hc4BlockEquiv r t b)
        let h_r : SinkTwo.X (12 * r) → SinkTwo.K :=
          fun t => ∑ b : Fin r, Nine.Target.high (hc4BlockEquiv r t b)
        have hSeriesEq : ∀ t : SinkTwo.X (12 * r),
            D.series t = ∏ b : Fin r, s1HC4 (hc4BlockEquiv r t b) := by
          intro t
          have hNorm := D.normalized hsLe t
          rw [hWalshFact D hEval t, show 12 * r - 8 * r = 4 * r by omega] at hNorm
          exact (mul_left_cancel₀
            (show (2 : ℤ) ^ (4 * r) ≠ 0 from pow_ne_zero _ (by decide)) hNorm).symm
        have hSpec : ∀ t : SinkTwo.X (12 * r), Nine.Res (D.series t) (p_r t) (h_r t) := by
          intro t
          rw [hSeriesEq t]
          exact resProd_finset Finset.univ _ _ _ (fun b _ => hs1Res _)
        -- Block-diagonal `6 * r`-dimensional isotropic subgroup `g_r : X (6 * r) →+ X (12 * r)`:
        let gBlockEquiv : SinkTwo.X (6 * r) ≃ (Fin r → SinkTwo.X 6) :=
          { toFun := fun u b j => u ⟨6 * b.val + j.val, by omega⟩
            invFun := fun v idx =>
              v ⟨idx.val / 6, by have := idx.isLt; omega⟩
                ⟨idx.val % 6, Nat.mod_lt _ (by decide)⟩
            left_inv := fun u => funext fun idx =>
              congrArg u (Fin.ext (Nat.div_add_mod idx.val 6))
            right_inv := fun v => funext fun b => funext fun j => by
              dsimp only
              have hb : (⟨(6 * b.val + j.val) / 6, by omega⟩ : Fin r) = b :=
                Fin.ext (by dsimp; omega)
              have hj : (⟨(6 * b.val + j.val) % 6, Nat.mod_lt _ (by decide)⟩ : Fin 6) = j :=
                Fin.ext (by dsimp; omega)
              exact congrArg₂ v hb hj }
        let g_r : SinkTwo.X (6 * r) →+ SinkTwo.X (12 * r) :=
          { toFun := fun u => (hc4BlockEquiv r).symm (fun b => Nine.Target.g (gBlockEquiv u b))
            map_zero' := by
              have h0 : (fun _ : Fin r => Nine.Target.g 0) = (hc4BlockEquiv r 0) := by
                funext b; rw [map_zero, hc4BlockEquiv_zero]
              change (hc4BlockEquiv r).symm (fun _ => Nine.Target.g 0) = 0
              rw [h0, Equiv.symm_apply_apply]
            map_add' := fun u₁ u₂ => by
              apply (hc4BlockEquiv r).injective
              funext b
              rw [Equiv.apply_symm_apply, hc4BlockEquiv_add, Equiv.apply_symm_apply,
                Equiv.apply_symm_apply]
              exact map_add Nine.Target.g (gBlockEquiv u₁ b) (gBlockEquiv u₂ b) }
        have hgi_r : Function.Injective g_r := by
          intro u₁ u₂ hEq
          apply gBlockEquiv.injective
          funext b
          apply Nine.Target.gi
          have h1 := congrFun (congrArg (hc4BlockEquiv r) hEq) b
          dsimp [g_r] at h1
          rwa [Equiv.apply_symm_apply, Equiv.apply_symm_apply] at h1
        have hPolSum : ∀ x y : SinkTwo.X (12 * r),
            SinkTwo.pol p_r x y =
              ∑ b : Fin r, SinkTwo.pol Nine.Target.phase (hc4BlockEquiv r x b)
                (hc4BlockEquiv r y b) := by
          intro x y
          unfold SinkTwo.pol
          dsimp only [p_r]
          simp_rw [hc4BlockEquiv_add, hc4BlockEquiv_zero]
          rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
        have hIso_r : ∀ (u : SinkTwo.X (6 * r)) (y : SinkTwo.X (12 * r)),
            SinkTwo.pol p_r (g_r u) y = 0 := by
          intro u y
          rw [hPolSum]
          refine Finset.sum_eq_zero fun b _ => ?_
          have hgb : hc4BlockEquiv r (g_r u) b = Nine.Target.g (gBlockEquiv u b) := by
            dsimp [g_r]; rw [Equiv.apply_symm_apply]
          rw [hgb]
          exact Nine.Target.isotropic (gBlockEquiv u b) (hc4BlockEquiv r y b)
        have hFourBlock : ∀ (b : Fin r) (x y z w : SinkTwo.X (12 * r)),
            Nine.four (fun t : SinkTwo.X (12 * r) => Nine.Target.high (hc4BlockEquiv r t b))
              x y z w =
            Nine.four Nine.Target.high (hc4BlockEquiv r x b) (hc4BlockEquiv r y b)
              (hc4BlockEquiv r z b) (hc4BlockEquiv r w b) := by
          intro b x y z w
          rfl
        have hDetect_r : ∀ x : SinkTwo.X (12 * r),
            (∀ y, SinkTwo.pol p_r x y = 0) →
            (∀ y z w, Nine.four h_r x y z w = 0) → x = 0 := by
          intro x hPol0 hFour0
          apply (hc4BlockEquiv r).injective
          funext b₀
          rw [hc4BlockEquiv_zero]
          apply Nine.Target.detect (hc4BlockEquiv r x b₀)
          · intro yb
            have h := hPol0 (singleBlock12 r b₀ yb)
            rw [hPolSum, Finset.sum_eq_single b₀] at h
            · simpa [hc4BlockEquiv_singleBlock12] using h
            · intro b _ hbNe
              rw [hc4BlockEquiv_singleBlock12]
              simp only [hbNe, ↓reduceIte]
              unfold SinkTwo.pol
              rw [add_zero, SinkTwo.two, zero_add, SinkTwo.two]
            · intro hAbs; exact False.elim (hAbs (Finset.mem_univ b₀))
          · intro yb zb wb
            have h := hFour0 (singleBlock12 r b₀ yb) (singleBlock12 r b₀ zb)
              (singleBlock12 r b₀ wb)
            dsimp only [h_r] at h
            rw [Nine.fourSum] at h
            rw [Finset.sum_eq_single b₀] at h
            · rw [hFourBlock] at h
              simpa [hc4BlockEquiv_singleBlock12] using h
            · intro b _ hbNe
              rw [hFourBlock, hc4BlockEquiv_singleBlock12]
              simp only [hbNe, ↓reduceIte]
              -- `four f x 0 z w = 0` because `diff 0 _ = 0`:
              unfold Nine.four Nine.diff
              simp
            · intro hAbs; exact False.elim (hAbs (Finset.mem_univ b₀))
        have hBound := universal_mod8_radical_detection_dag_bound D p_r h_r hSpec
          g_r hgi_r hIso_r hDetect_r
        omega
      · omega
  refine ⟨hMainDag, ?_⟩
  intro s_two D out bias dec hDec
  obtain ⟨D', hD'⟩ := universal_two_wire_panel_to_dag_succ D out bias dec
  have hSucc := hMainDag D' fun x => (hD' x).trans (hDec x)
  omega

/-! ## 2. Constructive Exceptional-Block Wire-Dependent Gate Elimination & Super-`n` Bounds -/

/-- Affine `ZMod 2` form over `m` exceptional `x`-variables, `q` residual `y`-variables, and `s`
    internal AND-gate wires. -/
structure AffForm (m q s : ℕ) where
  c  : ZMod 2
  cx : Fin m → ZMod 2
  cy : Fin q → ZMod 2
  cg : Fin s → ZMod 2

namespace AffForm

def zero (m q s : ℕ) : AffForm m q s :=
  ⟨0, fun _ => 0, fun _ => 0, fun _ => 0⟩

def constBit (m q s : ℕ) (b : ZMod 2) : AffForm m q s :=
  ⟨b, fun _ => 0, fun _ => 0, fun _ => 0⟩

def add {m q s : ℕ} (a b : AffForm m q s) : AffForm m q s :=
  ⟨a.c + b.c, fun i => a.cx i + b.cx i, fun j => a.cy j + b.cy j, fun k => a.cg k + b.cg k⟩

def smulBit {m q s : ℕ} (α : ZMod 2) (a : AffForm m q s) : AffForm m q s :=
  ⟨α * a.c, fun i => α * a.cx i, fun j => α * a.cy j, fun k => α * a.cg k⟩

def eval {m q s : ℕ} (a : AffForm m q s)
    (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) (g : Fin s → ZMod 2) : ZMod 2 :=
  a.c + (∑ i : Fin m, a.cx i * x i) + (∑ j : Fin q, a.cy j * y j) + (∑ k : Fin s, a.cg k * g k)

def TriAt {m q s : ℕ} (a : AffForm m q s) (idx : Fin s) : Prop :=
  ∀ k : Fin s, idx.val ≤ k.val → a.cg k = 0

def liftGate {m q s : ℕ} (a : AffForm m q s) : AffForm m q (s + 1) where
  c  := a.c
  cx := a.cx
  cy := a.cy
  cg := Fin.snoc a.cg 0

theorem eval_add {m q s : ℕ} (a b : AffForm m q s)
    (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) (g : Fin s → ZMod 2) :
    (a.add b).eval x y g = a.eval x y g + b.eval x y g := by
  simp only [add, eval, add_mul, Finset.sum_add_distrib]
  abel

theorem eval_smulBit {m q s : ℕ} (α : ZMod 2) (a : AffForm m q s)
    (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) (g : Fin s → ZMod 2) :
    (a.smulBit α).eval x y g = α * a.eval x y g := by
  simp only [smulBit, eval, mul_add, Finset.mul_sum, mul_assoc]

theorem eval_liftGate {m q s : ℕ} (a : AffForm m q s)
    (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) (g : Fin (s + 1) → ZMod 2) :
    a.liftGate.eval x y g = a.eval x y (fun k => g k.castSucc) := by
  unfold liftGate eval
  rw [Fin.sum_univ_castSucc]
  simp

theorem triAt_liftGate_last {m q s : ℕ} (a : AffForm m q s) :
    a.liftGate.TriAt (Fin.last s) := by
  intro k hk
  have hLast : (Fin.last s).val = s := Fin.val_last s
  have hkEq : k = Fin.last s := Fin.ext (by have := k.isLt; omega)
  subst hkEq
  simp [liftGate]

theorem triAt_liftGate_castSucc {m q s : ℕ} {a : AffForm m q s} {idx : Fin s}
    (h : a.TriAt idx) : a.liftGate.TriAt idx.castSucc := by
  intro k hk
  induction k using Fin.lastCases with
  | last => simp [liftGate]
  | cast j =>
      simp only [liftGate, Fin.snoc_castSucc]
      exact h j hk

def castGates {m q s₁ s₂ : ℕ} (h : s₁ = s₂) (a : AffForm m q s₁) : AffForm m q s₂ where
  c  := a.c
  cx := a.cx
  cy := a.cy
  cg := fun k => a.cg (k.cast h.symm)

theorem eval_castGates {m q s₁ s₂ : ℕ} (h : s₁ = s₂) (a : AffForm m q s₁)
    (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) (g : Fin s₂ → ZMod 2) :
    (a.castGates h).eval x y g = a.eval x y (fun k => g (k.cast h)) := by
  subst h
  rfl

theorem triAt_castGates {m q s₁ s₂ : ℕ} (h : s₁ = s₂) {a : AffForm m q s₁}
    {idx : Fin s₂} (ha : a.TriAt (idx.cast h.symm)) :
    (a.castGates h).TriAt idx := by
  intro k hk
  exact ha (k.cast h.symm) hk

end AffForm

/-- Strictly acyclic `s`-AND-gate `{⊕, ∧, 1}` circuit on `m` `x`-wires and `q` `y`-wires. -/
structure XorAndDag (m q s : ℕ) where
  leftOp  : Fin s → AffForm m q s
  rightOp : Fin s → AffForm m q s
  outForm : AffForm m q s
  triL    : ∀ idx : Fin s, (leftOp idx).TriAt idx
  triR    : ∀ idx : Fin s, (rightOp idx).TriAt idx

namespace XorAndDag

def runPrefix {m q s : ℕ} (C : XorAndDag m q s)
    (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) : ℕ → (Fin s → ZMod 2)
  | 0 => fun _ => 0
  | t + 1 => fun k =>
      if k.val = t then
        if ht : t < s then
          (C.leftOp ⟨t, ht⟩).eval x y (runPrefix C x y t) *
            (C.rightOp ⟨t, ht⟩).eval x y (runPrefix C x y t)
        else 0
      else runPrefix C x y t k

def runWires {m q s : ℕ} (C : XorAndDag m q s)
    (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) : Fin s → ZMod 2 :=
  C.runPrefix x y s

def eval {m q s : ℕ} (C : XorAndDag m q s)
    (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) : ZMod 2 :=
  C.outForm.eval x y (C.runWires x y)

private lemma runPrefix_stable {m q s : ℕ} (C : XorAndDag m q s)
    (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) (k : Fin s) :
    ∀ t : ℕ, k.val < t → C.runPrefix x y t k = C.runPrefix x y (k.val + 1) k
  | 0, h => absurd h (Nat.not_lt_zero _)
  | t + 1, h => by
      by_cases hEq : k.val = t
      · subst hEq; rfl
      · have hlt : k.val < t := by omega
        have hStep : C.runPrefix x y (t + 1) k = C.runPrefix x y t k := by
          dsimp only [runPrefix]
          simp only [hEq, ↓reduceIte]
        rw [hStep]
        exact runPrefix_stable C x y k t hlt

private lemma eval_triAt_congr {m q s : ℕ} {a : AffForm m q s} {idx : Fin s}
    (hTri : a.TriAt idx) (x : Fin m → ZMod 2) (y : Fin q → ZMod 2)
    (g₁ g₂ : Fin s → ZMod 2) (hAgree : ∀ j : Fin s, j.val < idx.val → g₁ j = g₂ j) :
    a.eval x y g₁ = a.eval x y g₂ := by
  unfold AffForm.eval
  congr 1
  refine Finset.sum_congr rfl fun j _ => ?_
  by_cases hlt : j.val < idx.val
  · rw [hAgree j hlt]
  · rw [hTri j (by omega), zero_mul, zero_mul]

theorem runWires_spec {m q s : ℕ} (C : XorAndDag m q s)
    (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) (idx : Fin s) :
    C.runWires x y idx =
      (C.leftOp idx).eval x y (C.runWires x y) * (C.rightOp idx).eval x y (C.runWires x y) := by
  unfold runWires
  rw [runPrefix_stable C x y idx s idx.isLt]
  dsimp only [runPrefix]
  simp only [↓reduceIte, idx.isLt, ↓reduceDIte]
  have hAgree : ∀ j : Fin s, j.val < idx.val → C.runPrefix x y idx.val j = C.runPrefix x y s j := by
    intro j hj
    rw [runPrefix_stable C x y j idx.val hj, runPrefix_stable C x y j s (lt_trans hj idx.isLt)]
  rw [eval_triAt_congr (C.triL idx) x y _ _ hAgree,
      eval_triAt_congr (C.triR idx) x y _ _ hAgree]

theorem runWires_unique {m q s : ℕ} (C : XorAndDag m q s)
    (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) (g : Fin s → ZMod 2)
    (hg : ∀ idx : Fin s, g idx = (C.leftOp idx).eval x y g * (C.rightOp idx).eval x y g) :
    g = C.runWires x y := by
  suffices ∀ n : ℕ, ∀ idx : Fin s, idx.val < n → g idx = C.runWires x y idx by
    funext idx; exact this s idx idx.isLt
  intro n
  induction n with
  | zero => intro _ h; exact absurd h (Nat.not_lt_zero _)
  | succ n ih =>
      intro idx hlt
      by_cases hltN : idx.val < n
      · exact ih idx hltN
      · have hEqN : idx.val = n := by omega
        have hAgree : ∀ j : Fin s, j.val < idx.val → g j = C.runWires x y j :=
          fun j hj => ih j (by omega)
        rw [hg idx, runWires_spec C x y idx,
          eval_triAt_congr (C.triL idx) x y _ _ hAgree,
          eval_triAt_congr (C.triR idx) x y _ _ hAgree]

def empty (m q : ℕ) : XorAndDag m q 0 where
  leftOp  := Fin.elim0
  rightOp := Fin.elim0
  outForm := AffForm.zero m q 0
  triL    := fun idx => Fin.elim0 idx
  triR    := fun idx => Fin.elim0 idx

def castGates {m q s₁ s₂ : ℕ} (h : s₁ = s₂) (C : XorAndDag m q s₁) : XorAndDag m q s₂ where
  leftOp  := fun idx => (C.leftOp (idx.cast h.symm)).castGates h
  rightOp := fun idx => (C.rightOp (idx.cast h.symm)).castGates h
  outForm := C.outForm.castGates h
  triL    := fun idx => AffForm.triAt_castGates h (C.triL (idx.cast h.symm))
  triR    := fun idx => AffForm.triAt_castGates h (C.triR (idx.cast h.symm))

theorem runWires_castGates {m q s₁ s₂ : ℕ} (h : s₁ = s₂) (C : XorAndDag m q s₁)
    (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) :
    (C.castGates h).runWires x y = fun idx => C.runWires x y (idx.cast h.symm) := by
  subst h
  rfl

theorem eval_castGates {m q s₁ s₂ : ℕ} (h : s₁ = s₂) (C : XorAndDag m q s₁)
    (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) :
    (C.castGates h).eval x y = C.eval x y := by
  subst h
  rfl

theorem runWires_congr_ops {m q s : ℕ} (C₁ C₂ : XorAndDag m q s)
    (hL : C₁.leftOp = C₂.leftOp) (hR : C₁.rightOp = C₂.rightOp)
    (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) :
    C₁.runWires x y = C₂.runWires x y := by
  apply runWires_unique
  intro idx
  rw [← hL, ← hR, ← runWires_spec C₁ x y idx]

end XorAndDag

/-- Concatenate `x : Fin m → Bool` and `y : Fin q → Bool` into `PanelCost.Input (m + q)`. -/
def joinInputs {m q : ℕ} (x : Fin m → Bool) (y : Fin q → Bool) : PanelCost.Input (m + q) :=
  fun idx => if h : idx.val < m then x ⟨idx.val, h⟩ else y ⟨idx.val - m, by omega⟩

private def appendGateDag {m q s : ℕ} (C : XorAndDag m q s)
    (L R : AffForm m q s) : XorAndDag m q (s + 1) where
  leftOp  := Fin.snoc (fun i => (C.leftOp i).liftGate) L.liftGate
  rightOp := Fin.snoc (fun i => (C.rightOp i).liftGate) R.liftGate
  outForm := C.outForm.liftGate
  triL := fun idx => by
    induction idx using Fin.lastCases with
    | last => simpa only [Fin.snoc_last] using AffForm.triAt_liftGate_last L
    | cast i => simpa only [Fin.snoc_castSucc] using AffForm.triAt_liftGate_castSucc (C.triL i)
  triR := fun idx => by
    induction idx using Fin.lastCases with
    | last => simpa only [Fin.snoc_last] using AffForm.triAt_liftGate_last R
    | cast i => simpa only [Fin.snoc_castSucc] using AffForm.triAt_liftGate_castSucc (C.triR i)

private lemma appendGateDag_runWires {m q s : ℕ} (C : XorAndDag m q s)
    (L R : AffForm m q s) (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) :
    (appendGateDag C L R).runWires x y =
      Fin.snoc (C.runWires x y)
        (L.eval x y (C.runWires x y) * R.eval x y (C.runWires x y)) := by
  symm
  apply XorAndDag.runWires_unique
  intro idx
  induction idx using Fin.lastCases with
  | last =>
      simp only [appendGateDag, Fin.snoc_last, AffForm.eval_liftGate, Fin.snoc_castSucc]
  | cast i =>
      simp only [appendGateDag, Fin.snoc_castSucc, AffForm.eval_liftGate]
      exact C.runWires_spec x y i

private lemma appendGateDag_eval {m q s : ℕ} (C : XorAndDag m q s)
    (L R : AffForm m q s) (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) :
    (appendGateDag C L R).eval x y = C.eval x y := by
  unfold XorAndDag.eval
  rw [appendGateDag_runWires]
  change C.outForm.liftGate.eval x y _ = _
  rw [AffForm.eval_liftGate]
  simp only [Fin.snoc_castSucc]

private theorem compileProg_to_xorAndDag {m q : ℕ} :
    ∀ {n₀ M s₀ : ℕ} (P : Prog n₀ M) (C₀ : XorAndDag m q s₀)
      (wf₀ : Fin n₀ → AffForm m q s₀),
      ∃ (C₁ : XorAndDag m q (s₀ + P.changeCount))
        (wf₁ : Fin M → AffForm m q (s₀ + P.changeCount)),
        ∀ (x : Fin m → ZMod 2) (y : Fin q → ZMod 2) (inp : Fin n₀ → Bool),
          (∀ r : Fin n₀, b2z (inp r) = (wf₀ r).eval x y (C₀.runWires x y)) →
          ∀ w : Fin M, b2z (evalProg P inp w) = (wf₁ w).eval x y (C₁.runWires x y)
  | _, _, s₀, .nil _, C₀, wf₀ =>
      ⟨C₀, wf₀, fun _ _ _ h r => h r⟩
  | n₀, _, s₀, .cons (.const b) rest, C₀, wf₀ => by
      let wf' : Fin (n₀ + 1) → AffForm m q s₀ :=
        Fin.snoc wf₀ (AffForm.constBit m q s₀ (b2z b))
      obtain ⟨C₁, wf₁, hRest⟩ := compileProg_to_xorAndDag rest C₀ wf'
      refine ⟨C₁, wf₁, fun x y inp hIn w => ?_⟩
      apply hRest x y (snocWire inp b)
      intro r
      induction r using Fin.lastCases with
      | last => simp [wf', snocWire_last, AffForm.constBit, AffForm.eval]
      | cast i => simp [wf', snocWire_castSucc, hIn i]
  | n₀, _, s₀, .cons (.other u v) rest, C₀, wf₀ => by
      let wf' : Fin (n₀ + 1) → AffForm m q s₀ :=
        Fin.snoc wf₀ ((wf₀ u).add (wf₀ v))
      obtain ⟨C₁, wf₁, hRest⟩ := compileProg_to_xorAndDag rest C₀ wf'
      refine ⟨C₁, wf₁, fun x y inp hIn w => ?_⟩
      apply hRest x y (snocWire inp (otherOp (inp u) (inp v)))
      intro r
      induction r using Fin.lastCases with
      | last =>
          simp only [wf', snocWire_last, Fin.snoc_last, b2z_other, AffForm.eval_add, hIn u, hIn v]
      | cast i =>
          simp [wf', snocWire_castSucc, hIn i]
  | n₀, _, s₀, .cons (.change u v) rest, C₀, wf₀ => by
      let C_next : XorAndDag m q (s₀ + 1) := appendGateDag C₀ (wf₀ u) (wf₀ v)
      let newGateForm : AffForm m q (s₀ + 1) :=
        ⟨0, fun _ => 0, fun _ => 0, fun k => if k = Fin.last s₀ then 1 else 0⟩
      let wf' : Fin (n₀ + 1) → AffForm m q (s₀ + 1) :=
        Fin.snoc (fun i => (wf₀ i).liftGate) newGateForm
      obtain ⟨C₁, wf₁, hRest⟩ := compileProg_to_xorAndDag rest C_next wf'
      have hEqS : (s₀ + 1) + rest.changeCount =
          s₀ + (Prog.cons (.change u v) rest).changeCount := by
        simp [Prog.changeCount]; omega
      refine ⟨C₁.castGates hEqS, fun w => (wf₁ w).castGates hEqS, fun x y inp hIn w => ?_⟩
      have hStep : ∀ r : Fin (n₀ + 1),
          b2z (snocWire inp (changeOp (inp u) (inp v)) r) =
            (wf' r).eval x y (C_next.runWires x y) := by
        intro r
        have hRun := appendGateDag_runWires C₀ (wf₀ u) (wf₀ v) x y
        induction r using Fin.lastCases with
        | last =>
            simp only [wf', snocWire_last, Fin.snoc_last, b2z_change, hIn u, hIn v, C_next, hRun]
            unfold AffForm.eval
            dsimp only [newGateForm]
            have h1 : (∑ i : Fin m, (0 : ZMod 2) * x i) = 0 := Finset.sum_eq_zero fun _ _ => zero_mul _
            have h2 : (∑ j : Fin q, (0 : ZMod 2) * y j) = 0 := Finset.sum_eq_zero fun _ _ => zero_mul _
            rw [h1, h2, add_zero, add_zero, zero_add, Finset.sum_eq_single (Fin.last s₀)]
            · simp
            · intro k _ hk; simp [hk]
            · intro hAbs; exact False.elim (hAbs (Finset.mem_univ _))
        | cast i =>
            simp only [wf', snocWire_castSucc, Fin.snoc_castSucc, C_next, hRun,
              AffForm.eval_liftGate, hIn i]
      rw [AffForm.eval_castGates, XorAndDag.runWires_castGates]
      have hCastEq : (fun k => C₁.runWires x y ((k.cast hEqS).cast hEqS.symm)) =
          C₁.runWires x y := funext fun _ => congrArg (C₁.runWires x y) (Fin.ext rfl)
      rw [hCastEq]
      exact hRest x y (snocWire inp (changeOp (inp u) (inp v))) hStep w

/-- **2.1 Native Obelisk `SignCircuitCut.Decider` → `XorAndDag` Compilation Bridge**:
    Every `D : SignCircuitCut.Decider (m + q)` compiles constructively into an
    `XorAndDag m q D.changeCount` with identical `ZMod 2` evaluation on all `(x, y)`. -/
theorem decider_to_xorAndDag {m q : ℕ} (D : Decider (m + q)) :
    ∃ C : XorAndDag m q D.changeCount,
      ∀ (x : Fin m → Bool) (y : Fin q → Bool),
        C.eval (fun i => b2z (x i)) (fun j => b2z (y j)) = b2z (D.eval (joinInputs x y)) := by
  let C₀ : XorAndDag m q 0 := XorAndDag.empty m q
  let wf₀ : Fin (m + q) → AffForm m q 0 := fun idx =>
    if h : idx.val < m then
      ⟨0, fun i => if i = ⟨idx.val, h⟩ then 1 else 0, fun _ => 0, Fin.elim0⟩
    else
      ⟨0, fun _ => 0, fun j => if j = ⟨idx.val - m, by omega⟩ then 1 else 0, Fin.elim0⟩
  obtain ⟨C₁, wf₁, hProg⟩ := compileProg_to_xorAndDag D.prog C₀ wf₀
  have h0Add : 0 + D.prog.changeCount = D.changeCount := Nat.zero_add _
  let C_ : XorAndDag m q D.changeCount := C₁.castGates h0Add
  let wf_base : Fin D.totalWires → AffForm m q D.changeCount := fun w => (wf₁ w).castGates h0Add
  let outForm : AffForm m q D.changeCount :=
    match D.out with
    | .inl b => AffForm.constBit m q D.changeCount (b2z b)
    | .inr w => wf_base w
  refine ⟨⟨C_.leftOp, C_.rightOp, outForm, C_.triL, C_.triR⟩, fun x y => ?_⟩
  let xZ : Fin m → ZMod 2 := fun i => b2z (x i)
  let yZ : Fin q → ZMod 2 := fun j => b2z (y j)
  have hBase : ∀ r : Fin (m + q),
      b2z (joinInputs x y r) = (wf₀ r).eval xZ yZ (C₀.runWires xZ yZ) := by
    intro r
    dsimp only [joinInputs, wf₀]
    by_cases hr : r.val < m
    · simp only [hr, ↓reduceDIte, AffForm.eval, zero_mul, Finset.sum_const_zero, add_zero, zero_add]
      rw [Finset.sum_eq_single ⟨r.val, hr⟩]
      · simp [xZ]
      · intro i _ hi; simp [hi]
      · intro hAbs; exact False.elim (hAbs (Finset.mem_univ _))
    · simp only [hr, ↓reduceDIte, AffForm.eval, zero_mul, Finset.sum_const_zero, add_zero, zero_add]
      rw [Finset.sum_eq_single ⟨r.val - m, by omega⟩]
      · simp [yZ]
      · intro j _ hj; simp [hj]
      · intro hAbs; exact False.elim (hAbs (Finset.mem_univ _))
  have hEvalW : ∀ w : Fin D.totalWires,
      b2z (evalProg D.prog (joinInputs x y) w) = (wf_base w).eval xZ yZ (C_.runWires xZ yZ) := by
    intro w
    dsimp only [C_, wf_base]
    rw [AffForm.eval_castGates, XorAndDag.runWires_castGates]
    have hCastEq : (fun k => C₁.runWires xZ yZ ((k.cast h0Add).cast h0Add.symm)) =
        C₁.runWires xZ yZ := funext fun _ => congrArg (C₁.runWires xZ yZ) (Fin.ext rfl)
    rw [hCastEq]
    exact hProg xZ yZ (joinInputs x y) hBase w
  unfold XorAndDag.eval Decider.eval
  rw [XorAndDag.runWires_congr_ops ⟨C_.leftOp, C_.rightOp, outForm, C_.triL, C_.triR⟩ C_ rfl rfl]
  dsimp only [outForm]
  cases hOut : D.out with
  | inl b =>
      simp [AffForm.constBit, AffForm.eval]
  | inr w =>
      dsimp only
      exact (hEvalW w).symm

/-- Substitute `x r₀ := subX` (an `AffForm m q s_old`) into `a : AffForm (m + 1) q s_old`. -/
private def substXCoord {m q s_old : ℕ} (r₀ : Fin (m + 1))
    (subX : AffForm m q s_old) (a : AffForm (m + 1) q s_old) : AffForm m q s_old :=
  (AffForm.mk a.c (fun k => a.cx (r₀.succAbove k)) a.cy a.cg).add (subX.smulBit (a.cx r₀))

private lemma eval_substXCoord {m q s_old : ℕ} (r₀ : Fin (m + 1))
    (subX : AffForm m q s_old) (a : AffForm (m + 1) q s_old)
    (x' : Fin m → ZMod 2) (y : Fin q → ZMod 2) (g : Fin s_old → ZMod 2)
    (xFull : Fin (m + 1) → ZMod 2)
    (hOther : ∀ k : Fin m, xFull (r₀.succAbove k) = x' k)
    (hAtR0 : xFull r₀ = subX.eval x' y g) :
    (substXCoord r₀ subX a).eval x' y g = a.eval xFull y g := by
  unfold substXCoord
  rw [AffForm.eval_add, AffForm.eval_smulBit]
  unfold AffForm.eval at *
  rw [Fin.sum_univ_succAbove (fun i => a.cx i * xFull i) r₀]
  simp_rw [hOther]
  rw [hAtR0]
  ring

/-- Substitute `g i₀ := subG` (where `subG.TriAt i₀`) and drop wire `i₀` from `AffForm m q (s + 1)`. -/
private def substAndDropG {m q s : ℕ} (i₀ : Fin (s + 1))
    (subG : AffForm m q (s + 1)) (a : AffForm m q (s + 1)) : AffForm m q s :=
  let baseDrop : AffForm m q s := ⟨a.c, a.cx, a.cy, fun k => a.cg (i₀.succAbove k)⟩
  let subDrop  : AffForm m q s := ⟨subG.c, subG.cx, subG.cy, fun k => subG.cg (i₀.succAbove k)⟩
  baseDrop.add (subDrop.smulBit (a.cg i₀))

private lemma eval_substAndDropG {m q s : ℕ} (i₀ : Fin (s + 1))
    (subG : AffForm m q (s + 1)) (hSubTri : subG.TriAt i₀)
    (a : AffForm m q (s + 1))
    (x' : Fin m → ZMod 2) (y : Fin q → ZMod 2) (gFull : Fin (s + 1) → ZMod 2)
    (hAtI0 : gFull i₀ = subG.eval x' y gFull) :
    (substAndDropG i₀ subG a).eval x' y (fun k => gFull (i₀.succAbove k)) =
      a.eval x' y gFull := by
  have hSubEval : (AffForm.mk subG.c subG.cx subG.cy (fun k => subG.cg (i₀.succAbove k))).eval
      x' y (fun k => gFull (i₀.succAbove k)) = subG.eval x' y gFull := by
    unfold AffForm.eval
    dsimp only
    congr 1
    rw [Fin.sum_univ_succAbove (fun u => subG.cg u * gFull u) i₀,
      hSubTri i₀ le_rfl, zero_mul, zero_add]
  unfold substAndDropG
  rw [AffForm.eval_add, AffForm.eval_smulBit, hSubEval, ← hAtI0]
  dsimp only [AffForm.eval]
  rw [Fin.sum_univ_succAbove (fun u => a.cg u * gFull u) i₀]
  ring

private lemma succAbove_lt_iff {s : ℕ} (i₀ : Fin (s + 1)) (j k : Fin s) :
    (i₀.succAbove k).val < (i₀.succAbove j).val ↔ k.val < j.val := by
  exact i₀.strictMono_succAbove.lt_iff_lt

private lemma triAt_substAndDropG {m q s : ℕ} (i₀ : Fin (s + 1))
    (subG : AffForm m q (s + 1)) (hSubTri : subG.TriAt i₀)
    (a : AffForm m q (s + 1)) (j : Fin s)
    (haTri : a.TriAt (i₀.succAbove j)) :
    (substAndDropG i₀ subG a).TriAt j := by
  intro k hjk
  unfold substAndDropG AffForm.add AffForm.smulBit
  dsimp only
  have h1 : a.cg (i₀.succAbove k) = 0 := by
    apply haTri (i₀.succAbove k)
    exact i₀.strictMono_succAbove.monotone hjk
  rw [h1, zero_add]
  by_cases hji0 : (i₀.succAbove j).val ≤ i₀.val
  · have hai0 : a.cg i₀ = 0 := haTri i₀ hji0
    rw [hai0, zero_mul]
  · have hi0lt : i₀.val < (i₀.succAbove j).val := by omega
    have hi0leK : i₀.val ≤ (i₀.succAbove k).val :=
      le_trans (Nat.le_of_lt hi0lt) (i₀.strictMono_succAbove.monotone hjk)
    rw [hSubTri (i₀.succAbove k) hi0leK, mul_zero]

private lemma not_affine_prod_two_or_more {m : ℕ} (hm : 1 ≤ m)
    (c₀ : ZMod 2) (cx : Fin (m + 1) → ZMod 2) :
    ¬ ∀ x : Fin (m + 1) → ZMod 2,
      c₀ + (∑ i : Fin (m + 1), cx i * x i) = c₀ + ∏ i : Fin (m + 1), x i := by
  intro hAll
  let i₀ : Fin (m + 1) := ⟨0, by omega⟩
  let i₁ : Fin (m + 1) := ⟨1, by omega⟩
  have h01Ne : i₀ ≠ i₁ := ne_of_apply_ne Fin.val (by dsimp [i₀, i₁]; omega)
  let p11 : Fin (m + 1) → ZMod 2 := fun _ => 1
  let p01 : Fin (m + 1) → ZMod 2 := fun i => if i = i₀ then 0 else 1
  let p10 : Fin (m + 1) → ZMod 2 := fun i => if i = i₁ then 0 else 1
  let p00 : Fin (m + 1) → ZMod 2 := fun i => if i = i₀ ∨ i = i₁ then 0 else 1
  have hLinZero :
      (c₀ + ∑ i, cx i * p11 i) + (c₀ + ∑ i, cx i * p01 i) +
      (c₀ + ∑ i, cx i * p10 i) + (c₀ + ∑ i, cx i * p00 i) = 0 := by
    have hPtSum : ∀ i : Fin (m + 1), p11 i + p01 i + p10 i + p00 i = 0 := by
      intro i
      by_cases h0 : i = i₀
      · subst h0; simp [p11, p01, p10, p00, h01Ne]
      · by_cases h1 : i = i₁
        · subst h1; simp [p11, p01, p10, p00, h01Ne.symm]
        · simp [p11, p01, p10, p00, h0, h1]
    have hGroup :
        (c₀ + ∑ i, cx i * p11 i) + (c₀ + ∑ i, cx i * p01 i) +
        (c₀ + ∑ i, cx i * p10 i) + (c₀ + ∑ i, cx i * p00 i) =
        (c₀ + c₀) + (c₀ + c₀) + ∑ i, cx i * (p11 i + p01 i + p10 i + p00 i) := by
      simp only [mul_add, Finset.sum_add_distrib]
      abel
    rw [hGroup, CharTwo.add_self_eq_zero, zero_add]
    simp [hPtSum]
  have hProd11 : (∏ i : Fin (m + 1), p11 i) = 1 := Finset.prod_eq_one fun _ _ => rfl
  have hProd01 : (∏ i : Fin (m + 1), p01 i) = 0 :=
    Finset.prod_eq_zero (Finset.mem_univ i₀) (by simp [p01])
  have hProd10 : (∏ i : Fin (m + 1), p10 i) = 0 :=
    Finset.prod_eq_zero (Finset.mem_univ i₁) (by simp [p10])
  have hProd00 : (∏ i : Fin (m + 1), p00 i) = 0 :=
    Finset.prod_eq_zero (Finset.mem_univ i₀) (by simp [p00])
  rw [hAll p11, hAll p01, hAll p10, hAll p00, hProd11, hProd01, hProd10, hProd00] at hLinZero
  have hOne : (c₀ + 1) + (c₀ + 0) + (c₀ + 0) + (c₀ + 0) = (1 : ZMod 2) := by
    have hGroup : (c₀ + 1) + (c₀ + 0) + (c₀ + 0) + (c₀ + 0) = (c₀ + c₀) + (c₀ + c₀) + 1 := by abel
    simp only [hGroup, CharTwo.add_self_eq_zero, zero_add]
  rw [hOne] at hLinZero
  exact one_ne_zero hLinZero

/-- **2.2 Constructive Single-Step Wire-Dependent Conjunction Gate Elimination (`eliminateOneConjGate`)**:
    Given `1 ≤ m` (`m + 1 ≥ 2` exceptional `x`-variables) and any `C : XorAndDag (m + 1) q s`
    computing `g_func y + (∏ i : Fin (m + 1), x i) * h_func y` where `h_func y₀ = 1`, there exists
    `1 ≤ s` and an explicit `(s - 1)`-gate `C' : XorAndDag m q (s - 1)` together with `h'_func`
    (`h'_func y₀ = 1`) computing `g_func y + (∏ k : Fin m, x' k) * h'_func y` for ALL `(x', y)`. -/
theorem eliminateOneConjGate {m q s : ℕ} (hm : 1 ≤ m)
    (C : XorAndDag (m + 1) q s)
    (g_func h_func : (Fin q → ZMod 2) → ZMod 2)
    (y₀ : Fin q → ZMod 2) (hy₀ : h_func y₀ = 1)
    (hComputes : ∀ (x : Fin (m + 1) → ZMod 2) (y : Fin q → ZMod 2),
      C.eval x y = g_func y + (∏ i : Fin (m + 1), x i) * h_func y) :
    1 ≤ s ∧
    ∃ (C' : XorAndDag m q (s - 1)) (h'_func : (Fin q → ZMod 2) → ZMod 2),
      h'_func y₀ = 1 ∧
      ∀ (x' : Fin m → ZMod 2) (y : Fin q → ZMod 2),
        C'.eval x' y = g_func y + (∏ k : Fin m, x' k) * h'_func y := by
  classical
  let touchesX (idx : Fin s) : Prop :=
    (∃ r : Fin (m + 1), (C.leftOp idx).cx r ≠ 0) ∨
    (∃ r : Fin (m + 1), (C.rightOp idx).cx r ≠ 0)
  have hExTouch : ∃ idx : Fin s, touchesX idx := by
    by_contra hNone
    push Not at hNone
    have hRunConst : ∀ x : Fin (m + 1) → ZMod 2, C.runWires x y₀ = C.runWires 0 y₀ := by
      intro x
      symm
      apply XorAndDag.runWires_unique
      intro idx
      have hNoL : ∀ r, (C.leftOp idx).cx r = 0 := by
        intro r; by_contra hne; exact hNone idx (Or.inl ⟨r, hne⟩)
      have hNoR : ∀ r, (C.rightOp idx).cx r = 0 := by
        intro r; by_contra hne; exact hNone idx (Or.inr ⟨r, hne⟩)
      have hL : (C.leftOp idx).eval 0 y₀ (C.runWires 0 y₀) =
          (C.leftOp idx).eval x y₀ (C.runWires 0 y₀) := by
        simp [AffForm.eval, hNoL]
      have hR : (C.rightOp idx).eval 0 y₀ (C.runWires 0 y₀) =
          (C.rightOp idx).eval x y₀ (C.runWires 0 y₀) := by
        simp [AffForm.eval, hNoR]
      rw [C.runWires_spec 0 y₀ idx, hL, hR]
    let cAff : ZMod 2 :=
      C.outForm.c + (∑ j : Fin q, C.outForm.cy j * y₀ j) +
        (∑ k : Fin s, C.outForm.cg k * C.runWires 0 y₀ k)
    have hAt0 : cAff = g_func y₀ := by
      have h0 := hComputes 0 y₀
      unfold XorAndDag.eval AffForm.eval at h0
      have hProd0 : (∏ i : Fin (m + 1), (0 : Fin (m + 1) → ZMod 2) i) = 0 :=
        Finset.prod_eq_zero (Finset.mem_univ ⟨0, by omega⟩) rfl
      rw [hProd0, zero_mul, add_zero] at h0
      simpa [cAff] using h0
    apply not_affine_prod_two_or_more hm (g_func y₀) C.outForm.cx
    intro x
    have hx := hComputes x y₀
    rw [hy₀, mul_one] at hx
    unfold XorAndDag.eval at hx
    rw [hRunConst x] at hx
    unfold AffForm.eval at hx
    rw [← hx, ← hAt0]
    dsimp [cAff]
    abel
  have hsPos : 1 ≤ s := by rcases hExTouch with ⟨idx, _⟩; have := idx.isLt; omega
  refine ⟨hsPos, ?_⟩
  obtain ⟨s', rfl⟩ := Nat.exists_eq_add_of_le' hsPos
  -- Pick the FIRST gate `i₀ : Fin (s' + 1)` touching `x`:
  have hExNat : ∃ n : ℕ, ∃ hn : n < s' + 1, touchesX ⟨n, hn⟩ := by
    rcases hExTouch with ⟨idx, hidx⟩
    exact ⟨idx.val, idx.isLt, hidx⟩
  let n₀ : ℕ := Nat.find hExNat
  have hn₀Spec := Nat.find_spec hExNat
  let i₀ : Fin (s' + 1) := ⟨n₀, hn₀Spec.1⟩
  have hi₀Touch : touchesX i₀ := hn₀Spec.2
  have hBeforeNoX : ∀ j : Fin (s' + 1), j.val < i₀.val →
      (∀ r, (C.leftOp j).cx r = 0) ∧ (∀ r, (C.rightOp j).cx r = 0) := by
    intro j hj
    have hNot : ¬ (∃ hn : j.val < s' + 1, touchesX ⟨j.val, hn⟩) := Nat.find_min hExNat hj
    refine ⟨fun r => ?_, fun r => ?_⟩
    · by_contra hne; exact hNot ⟨j.isLt, Or.inl ⟨r, hne⟩⟩
    · by_contra hne; exact hNot ⟨j.isLt, Or.inr ⟨r, hne⟩⟩
  -- Normalize gate `i₀` so operand `A₀` touches `x`, and `B₀` is the partner operand:
  have hAB : ∃ (A₀ B₀ : AffForm (m + 1) q (s' + 1)),
      A₀.TriAt i₀ ∧ B₀.TriAt i₀ ∧
      (∀ x y g, (C.leftOp i₀).eval x y g * (C.rightOp i₀).eval x y g =
        A₀.eval x y g * B₀.eval x y g) ∧
      ∃ r₀ : Fin (m + 1), A₀.cx r₀ = 1 := by
    have h1OfNe0 : ∀ z : ZMod 2, z ≠ 0 → z = 1 := by
      intro z hz; rcases SinkTwo.bit z with rfl | rfl; exact False.elim (hz rfl); rfl
    rcases hi₀Touch with ⟨r₀, hr₀⟩ | ⟨r₀, hr₀⟩
    · exact ⟨C.leftOp i₀, C.rightOp i₀, C.triL i₀, C.triR i₀,
        fun _ _ _ => rfl, r₀, h1OfNe0 _ hr₀⟩
    · exact ⟨C.rightOp i₀, C.leftOp i₀, C.triR i₀, C.triL i₀,
        fun _ _ _ => mul_comm _ _, r₀, h1OfNe0 _ hr₀⟩
  rcases hAB with ⟨A₀, B₀, hATri, hBTri, hProdEq, r₀, hr₀1⟩
  let ones : Fin (m + 1) → ZMod 2 := fun _ => 1
  -- Key property: all gates `< i₀` have wire values completely independent of `x`!
  have hWiresBeforeIndep : ∀ (x : Fin (m + 1) → ZMod 2) (y : Fin q → ZMod 2)
      (j : Fin (s' + 1)), j.val < i₀.val → C.runWires x y j = C.runWires ones y j := by
    intro x y
    suffices ∀ t : ℕ, t ≤ i₀.val → ∀ j : Fin (s' + 1), j.val < t →
        C.runWires x y j = C.runWires ones y j from
      fun j hj => this i₀.val le_rfl j hj
    intro t
    induction t with
    | zero => intro _ _ hj; exact absurd hj (Nat.not_lt_zero _)
    | succ t ih =>
        intro ht j hj
        by_cases hltT : j.val < t
        · exact ih (Nat.le_of_succ_le ht) j hltT
        · have hjEqT : j.val = t := by omega
          have hjLtI0 : j.val < i₀.val := by omega
          have hAgree : ∀ u : Fin (s' + 1), u.val < j.val →
              C.runWires x y u = C.runWires ones y u :=
            fun u hu => ih (Nat.le_of_succ_le ht) u (by omega)
          have hNoX := hBeforeNoX j hjLtI0
          rw [C.runWires_spec x y j, C.runWires_spec ones y j,
            XorAndDag.eval_triAt_congr (C.triL j) x y _ _ hAgree,
            XorAndDag.eval_triAt_congr (C.triR j) x y _ _ hAgree]
          have hLx : (C.leftOp j).eval x y (C.runWires ones y) =
              (C.leftOp j).eval ones y (C.runWires ones y) := by
            simp [AffForm.eval, hNoX.1]
          have hRx : (C.rightOp j).eval x y (C.runWires ones y) =
              (C.rightOp j).eval ones y (C.runWires ones y) := by
            simp [AffForm.eval, hNoX.2]
          rw [hLx, hRx]
  -- Anchor value `b := A₀.eval ones y₀ (C.runWires ones y₀)`:
  let b : ZMod 2 := A₀.eval ones y₀ (C.runWires ones y₀)
  let subX : AffForm m q (s' + 1) :=
    ⟨b + A₀.c, fun k => A₀.cx (r₀.succAbove k), A₀.cy, A₀.cg⟩
  have hSubXTri : subX.TriAt i₀ := hATri
  let B₀_sub : AffForm m q (s' + 1) := substXCoord r₀ subX B₀
  have hB0SubTri : B₀_sub.TriAt i₀ := by
    intro u hu
    simp [B₀_sub, subX, substXCoord, AffForm.add, AffForm.smulBit, hBTri u hu, hATri u hu]
  let subG : AffForm m q (s' + 1) := B₀_sub.smulBit b
  have hSubGTri : subG.TriAt i₀ := by
    intro u hu
    simp [subG, AffForm.smulBit, hB0SubTri u hu]
  -- Build the `(s')`-gate circuit `C' : XorAndDag m q s'` deleting gate `i₀`:
  let C' : XorAndDag m q s' :=
    { leftOp  := fun j => substAndDropG i₀ subG (substXCoord r₀ subX (C.leftOp (i₀.succAbove j)))
      rightOp := fun j => substAndDropG i₀ subG (substXCoord r₀ subX (C.rightOp (i₀.succAbove j)))
      outForm := substAndDropG i₀ subG (substXCoord r₀ subX C.outForm)
      triL := fun j => by
        refine triAt_substAndDropG i₀ subG hSubGTri _ j ?_
        intro u hu
        have h1 : (C.leftOp (i₀.succAbove j)).cg u = 0 := C.triL (i₀.succAbove j) u hu
        by_cases hjlt : (i₀.succAbove j).val < i₀.val
        · have hNoX : (C.leftOp (i₀.succAbove j)).cx r₀ = 0 := (hBeforeNoX _ hjlt).1 r₀
          simp [substXCoord, AffForm.add, AffForm.smulBit, h1, hNoX]
        · have hi0lt : i₀.val ≤ u.val := le_trans (by omega) hu
          simp [subX, substXCoord, AffForm.add, AffForm.smulBit, h1, hATri u hi0lt]
      triR := fun j => by
        refine triAt_substAndDropG i₀ subG hSubGTri _ j ?_
        intro u hu
        have h1 : (C.rightOp (i₀.succAbove j)).cg u = 0 := C.triR (i₀.succAbove j) u hu
        by_cases hjlt : (i₀.succAbove j).val < i₀.val
        · have hNoX : (C.rightOp (i₀.succAbove j)).cx r₀ = 0 := (hBeforeNoX _ hjlt).2 r₀
          simp [substXCoord, AffForm.add, AffForm.smulBit, h1, hNoX]
        · have hi0lt : i₀.val ≤ u.val := le_trans (by omega) hu
          simp [subX, substXCoord, AffForm.add, AffForm.smulBit, h1, hATri u hi0lt] }
  -- Define the substituted full input `xSubst x' y : Fin (m + 1) → ZMod 2`:
  let xSubst (x' : Fin m → ZMod 2) (y : Fin q → ZMod 2) : Fin (m + 1) → ZMod 2 :=
    r₀.insertNth (subX.eval x' y (C.runWires ones y)) x'
  have hxSubstAtR0 : ∀ x' y,
      xSubst x' y r₀ = subX.eval x' y (C.runWires (xSubst x' y) y) := by
    intro x' y
    have h1 : xSubst x' y r₀ = subX.eval x' y (C.runWires ones y) := by
      simp [xSubst]
    rw [h1]
    exact XorAndDag.eval_triAt_congr hSubXTri x' y _ _
      (fun j hj => (hWiresBeforeIndep (xSubst x' y) y j hj).symm)
  have hxSubstOther : ∀ x' y (k : Fin m), xSubst x' y (r₀.succAbove k) = x' k := by
    intro x' y k; simp [xSubst]
  -- Check `A₀` collapses identically to `b` along `xSubst x' y`:
  have hA0EqB : ∀ x' y,
      A₀.eval (xSubst x' y) y (C.runWires (xSubst x' y) y) = b := by
    intro x' y
    unfold AffForm.eval
    rw [Fin.sum_univ_succAbove (fun i => A₀.cx i * xSubst x' y i) r₀]
    simp_rw [hxSubstOther x' y]
    rw [hr₀1, one_mul, hxSubstAtR0 x' y]
    unfold AffForm.eval
    dsimp only [subX]
    -- Group matching terms in characteristic 2:
    have hGroup :
        A₀.c + ((b + A₀.c + ∑ i, A₀.cx (r₀.succAbove i) * x' i +
          ∑ j, A₀.cy j * y j + ∑ k, A₀.cg k * C.runWires (xSubst x' y) y k) +
          ∑ i, A₀.cx (r₀.succAbove i) * x' i) +
          ∑ j, A₀.cy j * y j + ∑ k, A₀.cg k * C.runWires (xSubst x' y) y k =
        b + (A₀.c + A₀.c) +
          ((∑ i, A₀.cx (r₀.succAbove i) * x' i) + (∑ i, A₀.cx (r₀.succAbove i) * x' i)) +
          ((∑ j, A₀.cy j * y j) + (∑ j, A₀.cy j * y j)) +
          ((∑ k, A₀.cg k * C.runWires (xSubst x' y) y k) +
            (∑ k, A₀.cg k * C.runWires (xSubst x' y) y k)) := by abel
    rw [hGroup]
    simp only [CharTwo.add_self_eq_zero, add_zero]
  -- Check wire `i₀` equals `subG.eval x' y (C.runWires (xSubst x' y) y)`:
  have hGateI0 : ∀ x' y,
      C.runWires (xSubst x' y) y i₀ = subG.eval x' y (C.runWires (xSubst x' y) y) := by
    intro x' y
    rw [C.runWires_spec (xSubst x' y) y i₀, hProdEq, hA0EqB x' y]
    dsimp only [subG, B₀_sub]
    rw [AffForm.eval_smulBit,
      eval_substXCoord r₀ subX B₀ x' y (C.runWires (xSubst x' y) y) (xSubst x' y)
        (hxSubstOther x' y) (hxSubstAtR0 x' y)]
  -- By `runWires_unique`, `C'.runWires x' y = fun j => C.runWires (xSubst x' y) y (i₀.succAbove j)`!
  have hRunC' : ∀ x' y,
      C'.runWires x' y = fun j => C.runWires (xSubst x' y) y (i₀.succAbove j) := by
    intro x' y
    symm
    apply XorAndDag.runWires_unique
    intro j
    dsimp only [C']
    rw [eval_substAndDropG i₀ subG hSubGTri _ x' y _ (hGateI0 x' y),
        eval_substAndDropG i₀ subG hSubGTri _ x' y _ (hGateI0 x' y),
        eval_substXCoord r₀ subX _ x' y _ _ (hxSubstOther x' y) (hxSubstAtR0 x' y),
        eval_substXCoord r₀ subX _ x' y _ _ (hxSubstOther x' y) (hxSubstAtR0 x' y),
        ← C.runWires_spec (xSubst x' y) y (i₀.succAbove j)]
  have hEvalC' : ∀ x' y, C'.eval x' y = C.eval (xSubst x' y) y := by
    intro x' y
    unfold XorAndDag.eval
    rw [hRunC' x' y]
    dsimp only [C']
    rw [eval_substAndDropG i₀ subG hSubGTri _ x' y _ (hGateI0 x' y),
        eval_substXCoord r₀ subX _ x' y _ _ (hxSubstOther x' y) (hxSubstAtR0 x' y)]
  let ones' : Fin m → ZMod 2 := fun _ => 1
  let h'_func : (Fin q → ZMod 2) → ZMod 2 := fun y => xSubst ones' y r₀ * h_func y
  refine ⟨C', h'_func, ?_, ?_⟩
  · -- Verify `h'_func y₀ = 1` (`xSubst ones' y₀ r₀ = 1`!):
    dsimp only [h'_func]
    have hxR0AtY0 : xSubst ones' y₀ r₀ = 1 := by
      have hA0Exp : A₀.eval ones y₀ (C.runWires ones y₀) =
          A₀.c + 1 + (∑ k : Fin m, A₀.cx (r₀.succAbove k) * 1) +
            (∑ j : Fin q, A₀.cy j * y₀ j) +
            (∑ u : Fin (s' + 1), A₀.cg u * C.runWires ones y₀ u) := by
        unfold AffForm.eval
        rw [Fin.sum_univ_succAbove (fun i => A₀.cx i * ones i) r₀]
        dsimp [ones]
        rw [hr₀1, mul_one]
        abel
      dsimp only [xSubst]
      rw [Fin.insertNth_apply_same]
      dsimp only [subX, AffForm.eval, ones']
      dsimp only [b]
      rw [hA0Exp]
      have hCancel :
          (A₀.c + 1 + (∑ k : Fin m, A₀.cx (r₀.succAbove k) * 1) +
            (∑ j : Fin q, A₀.cy j * y₀ j) +
            (∑ u : Fin (s' + 1), A₀.cg u * C.runWires ones y₀ u) + A₀.c) +
            (∑ k : Fin m, A₀.cx (r₀.succAbove k) * 1) +
            (∑ j : Fin q, A₀.cy j * y₀ j) +
            (∑ u : Fin (s' + 1), A₀.cg u * C.runWires ones y₀ u) =
          1 + (A₀.c + A₀.c) +
            ((∑ k : Fin m, A₀.cx (r₀.succAbove k) * 1) + (∑ k : Fin m, A₀.cx (r₀.succAbove k) * 1)) +
            ((∑ j : Fin q, A₀.cy j * y₀ j) + (∑ j : Fin q, A₀.cy j * y₀ j)) +
            ((∑ u : Fin (s' + 1), A₀.cg u * C.runWires ones y₀ u) +
              (∑ u : Fin (s' + 1), A₀.cg u * C.runWires ones y₀ u)) := by abel
      rw [hCancel]
      simp only [CharTwo.add_self_eq_zero, add_zero]
    rw [hxR0AtY0, hy₀, mul_one]
  · intro x' y
    rw [hEvalC' x' y, hComputes (xSubst x' y) y]
    congr 1
    rw [Fin.prod_univ_succAbove (fun i => xSubst x' y i) r₀]
    simp_rw [hxSubstOther x' y]
    dsimp only [h'_func]
    by_cases hAll1 : ∀ k : Fin m, x' k = 1
    · have hx'Eq : x' = ones' := funext hAll1
      subst hx'Eq
      ring
    · push Not at hAll1
      rcases hAll1 with ⟨k₀, hk₀Ne⟩
      have hk₀0 : x' k₀ = 0 := by
        rcases SinkTwo.bit (x' k₀) with h0 | h1
        · exact h0
        · exact False.elim (hk₀Ne h1)
      have hProd0 : (∏ k : Fin m, x' k) = 0 :=
        Finset.prod_eq_zero (Finset.mem_univ k₀) hk₀0
      rw [hProd0]
      ring

/-- **2.3 Multi-Step Exceptional-Block Direct-Sum Gate Elimination Theorem (`xorAndDag_conj_direct_sum_elim`)**:
    For **every** `t : ℕ` (`t + 1` exceptional `x`-bits), any `s`-AND `XorAndDag (t + 1) q s`
    computing `g_func y + (∏ i : Fin (t + 1), x i) * h_func y` (with `∃ y₀, h_func y₀ = 1`) satisfies
    `t ≤ s` and induces an explicit `(s - t)`-AND `XorAndDag 0 q (s - t)` computing `g_func y` on
    all `y : Fin q → ZMod 2`. -/
theorem xorAndDag_conj_direct_sum_elim :
    ∀ (t : ℕ) {q s : ℕ} (C : XorAndDag (t + 1) q s)
      (g_func h_func : (Fin q → ZMod 2) → ZMod 2)
      (y₀ : Fin q → ZMod 2),
      h_func y₀ = 1 →
      (∀ (x : Fin (t + 1) → ZMod 2) (y : Fin q → ZMod 2),
        C.eval x y = g_func y + (∏ i : Fin (t + 1), x i) * h_func y) →
      t ≤ s ∧ ∃ C_res : XorAndDag 0 q (s - t), ∀ y : Fin q → ZMod 2, C_res.eval Fin.elim0 y = g_func y
  | 0, q, s, C, g_func, h_func, _, _, hComp => by
      refine ⟨Nat.zero_le s, ?_⟩
      let dropX1 (a : AffForm 1 q s) : AffForm 0 q s := ⟨a.c, Fin.elim0, a.cy, a.cg⟩
      let C_res : XorAndDag 0 q s :=
        { leftOp  := fun i => dropX1 (C.leftOp i)
          rightOp := fun i => dropX1 (C.rightOp i)
          outForm := dropX1 C.outForm
          triL    := fun i => C.triL i
          triR    := fun i => C.triR i }
      have hDropEval : ∀ (a : AffForm 1 q s) (y : Fin q → ZMod 2) (g : Fin s → ZMod 2),
          (dropX1 a).eval Fin.elim0 y g = a.eval 0 y g := by
        intro a y g; simp [dropX1, AffForm.eval]
      have hRunEq : ∀ y : Fin q → ZMod 2, C_res.runWires Fin.elim0 y = C.runWires 0 y := by
        intro y
        symm
        apply XorAndDag.runWires_unique
        intro i
        dsimp only [C_res]
        rw [hDropEval, hDropEval, ← C.runWires_spec 0 y i]
      refine ⟨C_res, fun y => ?_⟩
      unfold XorAndDag.eval
      rw [hRunEq y]
      dsimp only [C_res]
      rw [hDropEval]
      have h0 := hComp 0 y
      have hProd0 : (∏ i : Fin 1, (0 : Fin 1 → ZMod 2) i) = 0 := by simp
      rw [hProd0, zero_mul, add_zero] at h0
      exact h0
  | t + 1, q, s, C, g_func, h_func, y₀, hy₀, hComp => by
      have hm : 1 ≤ t + 1 := by omega
      obtain ⟨hs1, C', h'_func, hy₀', hComp'⟩ :=
        eliminateOneConjGate hm C g_func h_func y₀ hy₀ hComp
      obtain ⟨htLe, C_res, hRes⟩ :=
        xorAndDag_conj_direct_sum_elim t C' g_func h'_func y₀ hy₀' hComp'
      have hSubEq : s - 1 - t = s - (t + 1) := by omega
      exact ⟨by omega, C_res.castGates hSubEq,
        fun y => (XorAndDag.eval_castGates hSubEq C_res Fin.elim0 y).trans (hRes y)⟩

/-- **2.4 Constant-Free Operand Normal Form (`xorAndDag_strip_gate_constants`)**:
    Every `C : XorAndDag 0 q k` is functionally equivalent to a constant-free `C_cf : XorAndDag 0 q k`
    with `(C_cf.leftOp i).c = 0` and `(C_cf.rightOp i).c = 0` at every gate `i : Fin k`. -/
theorem xorAndDag_strip_gate_constants {q k : ℕ} (C : XorAndDag 0 q k) :
    ∃ C_cf : XorAndDag 0 q k,
      (∀ i : Fin k, (C_cf.leftOp i).c = 0 ∧ (C_cf.rightOp i).c = 0) ∧
      ∀ y : Fin q → ZMod 2, C_cf.eval Fin.elim0 y = C.eval Fin.elim0 y := by
  -- Forward gate-by-gate invariant over the first `t ≤ k` gates of `C`:
  have hBuild : ∀ (t : ℕ) (ht : t ≤ k),
      ∃ (C_t : XorAndDag 0 q t) (wireMap : Fin t → AffForm 0 q t),
        (∀ i : Fin t, (C_t.leftOp i).c = 0 ∧ (C_t.rightOp i).c = 0) ∧
        ∀ (y : Fin q → ZMod 2) (i : Fin t),
          (wireMap i).eval Fin.elim0 y (C_t.runWires Fin.elim0 y) =
            C.runWires Fin.elim0 y ⟨i.val, lt_of_lt_of_le i.isLt ht⟩ := by
    intro t
    induction t with
    | zero =>
        intro _
        exact ⟨XorAndDag.empty 0 q, Fin.elim0, fun i => Fin.elim0 i, fun _ i => Fin.elim0 i⟩
    | succ t ih =>
        intro ht
        obtain ⟨C_t, wireMap, hCF_t, hMap_t⟩ := ih (Nat.le_of_succ_le ht)
        let idxCur : Fin k := ⟨t, ht⟩
        -- Rewrite any `a : AffForm 0 q k` with `a.TriAt idxCur` into `AffForm 0 q t` via `wireMap`:
        let rewriteAtT (a : AffForm 0 q k) : AffForm 0 q t :=
          (List.finRange t).foldl
            (fun acc (j : Fin t) => acc.add ((wireMap j).smulBit (a.cg ⟨j.val, lt_of_lt_of_le j.isLt (Nat.le_of_succ_le ht)⟩)))
            ⟨a.c, Fin.elim0, a.cy, fun _ => 0⟩
        have hRewriteEval : ∀ (a : AffForm 0 q k), a.TriAt idxCur →
            ∀ y : Fin q → ZMod 2,
              (rewriteAtT a).eval Fin.elim0 y (C_t.runWires Fin.elim0 y) =
                a.eval Fin.elim0 y (C.runWires Fin.elim0 y) := by
          intro a haTri y
          have hFold : ∀ (xs : List (Fin t)) (acc : AffForm 0 q t),
              (xs.foldl (fun ac (j : Fin t) =>
                ac.add ((wireMap j).smulBit (a.cg ⟨j.val, lt_of_lt_of_le j.isLt (Nat.le_of_succ_le ht)⟩))) acc).eval
                Fin.elim0 y (C_t.runWires Fin.elim0 y) =
              acc.eval Fin.elim0 y (C_t.runWires Fin.elim0 y) +
                (xs.map (fun j : Fin t =>
                  a.cg ⟨j.val, lt_of_lt_of_le j.isLt (Nat.le_of_succ_le ht)⟩ *
                    C.runWires Fin.elim0 y ⟨j.val, lt_of_lt_of_le j.isLt (Nat.le_of_succ_le ht)⟩)).sum := by
            intro xs
            induction xs with
            | nil => intro acc; simp
            | cons j rest ihL =>
                intro acc
                rw [List.foldl_cons, ihL]
                simp only [AffForm.eval_add, AffForm.eval_smulBit, hMap_t y j, List.map_cons,
                  List.sum_cons]
                abel
          dsimp only [rewriteAtT]
          rw [hFold]
          have hListEq : ((List.finRange t).map (fun j : Fin t =>
              a.cg ⟨j.val, lt_of_lt_of_le j.isLt (Nat.le_of_succ_le ht)⟩ *
                C.runWires Fin.elim0 y ⟨j.val, lt_of_lt_of_le j.isLt (Nat.le_of_succ_le ht)⟩)).sum =
              ∑ u : Fin k, a.cg u * C.runWires Fin.elim0 y u := by
            let emb : Fin t ↪ Fin k :=
              ⟨fun j => ⟨j.val, lt_of_lt_of_le j.isLt (Nat.le_of_succ_le ht)⟩,
               fun j₁ j₂ h => Fin.ext (congrArg (@Fin.val k) h)⟩
            rw [← Fin.sum_univ_def]
            change (∑ j : Fin t, (fun u => a.cg u * C.runWires Fin.elim0 y u) (emb j)) = _
            rw [← Finset.sum_map Finset.univ emb (fun u => a.cg u * C.runWires Fin.elim0 y u)]
            refine Finset.sum_subset (Finset.subset_univ _) fun u _ huNot => ?_
            have hge : t ≤ u.val := by
              by_contra hlt
              exact huNot (Finset.mem_map.mpr ⟨⟨u.val, Nat.lt_of_not_le hlt⟩, Finset.mem_univ _, Fin.ext rfl⟩)
            rw [haTri u hge, zero_mul]
          rw [hListEq]
          unfold AffForm.eval
          simp
        let L_full := rewriteAtT (C.leftOp idxCur)
        let R_full := rewriteAtT (C.rightOp idxCur)
        let L_lin : AffForm 0 q t := ⟨0, Fin.elim0, L_full.cy, L_full.cg⟩
        let R_lin : AffForm 0 q t := ⟨0, Fin.elim0, R_full.cy, R_full.cg⟩
        let C_next : XorAndDag 0 q (t + 1) := appendGateDag C_t L_lin R_lin
        let newPureG : AffForm 0 q (t + 1) :=
          ⟨0, Fin.elim0, fun _ => 0, fun u => if u = Fin.last t then 1 else 0⟩
        let curWireForm : AffForm 0 q (t + 1) :=
          (((AffForm.constBit 0 q (t + 1) (L_full.c * R_full.c)).add
            ((L_lin.liftGate).smulBit R_full.c)).add
            ((R_lin.liftGate).smulBit L_full.c)).add newPureG
        let wireMapNext : Fin (t + 1) → AffForm 0 q (t + 1) :=
          Fin.snoc (fun j => (wireMap j).liftGate) curWireForm
        refine ⟨C_next, wireMapNext, ?_, ?_⟩
        · intro i
          induction i using Fin.lastCases with
          | last => simp [C_next, appendGateDag, L_lin, R_lin, AffForm.liftGate]
          | cast j =>
              simp only [C_next, appendGateDag, Fin.snoc_castSucc, AffForm.liftGate]
              exact hCF_t j
        · intro y i
          have hRunNext := appendGateDag_runWires C_t L_lin R_lin Fin.elim0 y
          induction i using Fin.lastCases with
          | last =>
              simp only [wireMapNext, Fin.snoc_last, C_next, hRunNext]
              have hNewG : newPureG.eval Fin.elim0 y
                  (Fin.snoc (C_t.runWires Fin.elim0 y)
                    (L_lin.eval Fin.elim0 y (C_t.runWires Fin.elim0 y) *
                      R_lin.eval Fin.elim0 y (C_t.runWires Fin.elim0 y))) =
                  L_lin.eval Fin.elim0 y (C_t.runWires Fin.elim0 y) *
                    R_lin.eval Fin.elim0 y (C_t.runWires Fin.elim0 y) := by
                unfold AffForm.eval
                dsimp only [newPureG]
                simp only [Finset.univ_eq_empty, Finset.sum_empty, zero_mul, Finset.sum_const_zero,
                  add_zero, zero_add]
                rw [Finset.sum_eq_single (Fin.last t)]
                · simp
                · intro u _ hu; simp [hu]
                · intro hAbs; exact False.elim (hAbs (Finset.mem_univ _))
              dsimp only [curWireForm]
              simp only [AffForm.eval_add, AffForm.eval_smulBit, AffForm.eval_liftGate,
                Fin.snoc_castSucc, hNewG]
              have hConst : (AffForm.constBit 0 q (t + 1) (L_full.c * R_full.c)).eval Fin.elim0 y
                  (Fin.snoc (C_t.runWires Fin.elim0 y)
                    (L_lin.eval Fin.elim0 y (C_t.runWires Fin.elim0 y) *
                      R_lin.eval Fin.elim0 y (C_t.runWires Fin.elim0 y))) =
                  L_full.c * R_full.c := by
                simp [AffForm.constBit, AffForm.eval]
              rw [hConst]
              have hLsplit : L_full.eval Fin.elim0 y (C_t.runWires Fin.elim0 y) =
                  L_full.c + L_lin.eval Fin.elim0 y (C_t.runWires Fin.elim0 y) := by
                simp [L_lin, AffForm.eval, add_assoc]
              have hRsplit : R_full.eval Fin.elim0 y (C_t.runWires Fin.elim0 y) =
                  R_full.c + R_lin.eval Fin.elim0 y (C_t.runWires Fin.elim0 y) := by
                simp [R_lin, AffForm.eval, add_assoc]
              have hSpecCur := C.runWires_spec Fin.elim0 y idxCur
              rw [← hRewriteEval (C.leftOp idxCur) (C.triL idxCur) y,
                  ← hRewriteEval (C.rightOp idxCur) (C.triR idxCur) y] at hSpecCur
              change _ = C.runWires Fin.elim0 y idxCur
              rw [hSpecCur]
              change _ = L_full.eval Fin.elim0 y (C_t.runWires Fin.elim0 y) *
                R_full.eval Fin.elim0 y (C_t.runWires Fin.elim0 y)
              rw [hLsplit, hRsplit]
              ring
          | cast j =>
              simp only [wireMapNext, Fin.snoc_castSucc, C_next, hRunNext,
                AffForm.eval_liftGate, hMap_t y j]
              rfl
  obtain ⟨C_k, wireMapK, hCF_k, hMap_k⟩ := hBuild k le_rfl
  -- Rewrite `C.outForm` using `wireMapK`:
  let outCF : AffForm 0 q k :=
    (List.finRange k).foldl
      (fun acc (j : Fin k) => acc.add ((wireMapK j).smulBit (C.outForm.cg j)))
      ⟨C.outForm.c, Fin.elim0, C.outForm.cy, fun _ => 0⟩
  refine ⟨⟨C_k.leftOp, C_k.rightOp, outCF, C_k.triL, C_k.triR⟩, hCF_k, fun y => ?_⟩
  have hFoldOut : ∀ (xs : List (Fin k)) (acc : AffForm 0 q k),
      (xs.foldl (fun ac (j : Fin k) => ac.add ((wireMapK j).smulBit (C.outForm.cg j))) acc).eval
        Fin.elim0 y (C_k.runWires Fin.elim0 y) =
      acc.eval Fin.elim0 y (C_k.runWires Fin.elim0 y) +
        (xs.map (fun j : Fin k => C.outForm.cg j * C.runWires Fin.elim0 y j)).sum := by
    intro xs
    induction xs with
    | nil => intro acc; simp
    | cons j rest ihL =>
        intro acc
        rw [List.foldl_cons, ihL]
        simp only [AffForm.eval_add, AffForm.eval_smulBit, hMap_k y j, List.map_cons, List.sum_cons]
        have hjEta : (⟨j.val, lt_of_lt_of_le j.isLt le_rfl⟩ : Fin k) = j := Fin.ext rfl
        rw [hjEta, add_assoc]
  unfold XorAndDag.eval
  rw [XorAndDag.runWires_congr_ops ⟨C_k.leftOp, C_k.rightOp, outCF, C_k.triL, C_k.triR⟩ C_k rfl rfl]
  dsimp only [outCF]
  rw [hFoldOut, ← Fin.sum_univ_def]
  unfold AffForm.eval
  simp [add_assoc]

/-- Exact `(k^2 + 2*q*k + q + 1)`-bit index type parameterizing all constant-free `XorAndDag 0 q k`:
    - `Fin k × Fin k`: `(i, j)` with `j < i` stores `(leftOp i).cg j`, `(j, i)` with `j < i` stores
      `(rightOp i).cg j`, and `(i, i)` stores `outForm.cg i`;
    - `Bool × Fin q × Fin k`: `(false, r, i)` stores `(leftOp i).cy r`, `(true, r, i)` stores `(rightOp i).cy r`;
    - `Fin q`: stores `outForm.cy`;
    - `Unit`: stores `outForm.c`. -/
abbrev DagSpecIdx (q k : ℕ) : Type :=
  (Fin k × Fin k) ⊕ (Bool × Fin q × Fin k) ⊕ Fin q ⊕ Unit

private lemma card_dagSpecIdx (q k : ℕ) :
    Fintype.card (DagSpecIdx q k) = k * k + 2 * q * k + q + 1 := by
  simp only [DagSpecIdx, Fintype.card_sum, Fintype.card_prod, Fintype.card_fin,
    Fintype.card_bool, Fintype.card_unit]
  ring

private def decodeConstFreeDag {q k : ℕ} (code : DagSpecIdx q k → ZMod 2) : XorAndDag 0 q k where
  leftOp i :=
    { c  := 0
      cx := Fin.elim0
      cy := fun r => code (.inr (.inl (false, r, i)))
      cg := fun j => if j.val < i.val then code (.inl (i, j)) else 0 }
  rightOp i :=
    { c  := 0
      cx := Fin.elim0
      cy := fun r => code (.inr (.inl (true, r, i)))
      cg := fun j => if j.val < i.val then code (.inl (j, i)) else 0 }
  outForm :=
    { c  := code (.inr (.inr (.inr ())))
      cx := Fin.elim0
      cy := fun r => code (.inr (.inr (.inl r)))
      cg := fun i => code (.inl (i, i)) }
  triL := fun i j h => by
    have hNot : ¬ (j.val < i.val) := by omega
    dsimp only
    simp [hNot]
  triR := fun i j h => by
    have hNot : ¬ (j.val < i.val) := by omega
    dsimp only
    simp [hNot]

private def encodeConstFreeDag {q k : ℕ} (C : XorAndDag 0 q k) : DagSpecIdx q k → ZMod 2
  | .inl (a, b) =>
      if b.val < a.val then (C.leftOp a).cg b
      else if a.val < b.val then (C.rightOp b).cg a
      else C.outForm.cg a
  | .inr (.inl (false, r, i)) => (C.leftOp i).cy r
  | .inr (.inl (true, r, i))  => (C.rightOp i).cy r
  | .inr (.inr (.inl r))      => C.outForm.cy r
  | .inr (.inr (.inr ()))     => C.outForm.c

private lemma decode_encode_constFreeDag {q k : ℕ} (C : XorAndDag 0 q k)
    (hCF : ∀ i : Fin k, (C.leftOp i).c = 0 ∧ (C.rightOp i).c = 0) :
    decodeConstFreeDag (encodeConstFreeDag C) = C := by
  have hCxEq : ∀ f : Fin 0 → ZMod 2, (Fin.elim0 : Fin 0 → ZMod 2) = f :=
    fun f => funext fun i => Fin.elim0 i
  cases C with
  | mk lOp rOp oForm hTL hTR =>
      dsimp only [decodeConstFreeDag, encodeConstFreeDag] at hCF ⊢
      congr 1
      · funext i
        cases hLi : lOp i with
        | mk c cx cy cg =>
            have hc0 : c = 0 := by have := (hCF i).1; rwa [hLi] at this
            subst hc0
            congr 1
            · exact hCxEq cx
            · funext j
              by_cases hji : j.val < i.val
              · simp [hji]
              · have hTri0 : cg j = 0 := by
                  have h := hTL i j (by omega)
                  rwa [hLi] at h
                simp [hji, hTri0]
      · funext i
        cases hRi : rOp i with
        | mk c cx cy cg =>
            have hc0 : c = 0 := by have := (hCF i).2; rwa [hRi] at this
            subst hc0
            congr 1
            · exact hCxEq cx
            · funext j
              by_cases hji : j.val < i.val
              · have hNot : ¬ (i.val < j.val) := by omega
                simp [hji, hNot]
              · have hTri0 : cg j = 0 := by
                  have h := hTR i j (by omega)
                  rwa [hRi] at h
                simp [hji, hTri0]
      · cases oForm with
        | mk c cx cy cg =>
            congr 1
            · exact hCxEq cx
            · funext i; simp

/-- **2.5 Exact `(k^2 + 2*q*k + q + 1 < 2^q)` Leaf Hardness Theorem (`exists_leaf_function_exceeding_k_gates`)**:
    Whenever `k * k + 2 * q * k + q + 1 < 2 ^ q`, there exists a Boolean function
    `g_hard : (Fin q → Bool) → Bool` such that **no** `k`-AND `XorAndDag 0 q k` (and no `≤ k`-AND
    `XorAndDag 0 q s`) computes `g_hard`. -/
theorem exists_leaf_function_exceeding_k_gates {q k : ℕ}
    (hSpec : k * k + 2 * q * k + q + 1 < 2 ^ q) :
    ∃ g_hard : (Fin q → Bool) → Bool,
      ∀ {s : ℕ}, s ≤ k → ∀ C : XorAndDag 0 q s,
        ¬ ∀ y : Fin q → Bool, C.eval Fin.elim0 (fun j => b2z (y j)) = b2z (g_hard y) := by
  let evalCode : (DagSpecIdx q k → ZMod 2) → ((Fin q → Bool) → Bool) :=
    fun code y => z2b ((decodeConstFreeDag code).eval Fin.elim0 (fun j => b2z (y j)))
  have hCardCode : Fintype.card (DagSpecIdx q k → ZMod 2) = 2 ^ (k * k + 2 * q * k + q + 1) := by
    rw [Fintype.card_fun, ZMod.card 2, card_dagSpecIdx]
  have hCardFunc : Fintype.card ((Fin q → Bool) → Bool) = 2 ^ (2 ^ q) := by
    rw [Fintype.card_fun, Fintype.card_bool, Fintype.card_fun, Fintype.card_bool, Fintype.card_fin]
  have hNotSurj : ¬ Function.Surjective evalCode := by
    intro hSurj
    have hLe := Fintype.card_le_of_surjective evalCode hSurj
    rw [hCardFunc, hCardCode] at hLe
    have hExpLe := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hLe
    omega
  unfold Function.Surjective at hNotSurj
  push Not at hNotSurj
  rcases hNotSurj with ⟨g_hard, hMiss⟩
  refine ⟨g_hard, fun {s} hsLe C hAll => ?_⟩
  -- Pad `C : XorAndDag 0 q s` with `k - s` dummy `(0, 0)` gates to `XorAndDag 0 q k`:
  have hPad : ∀ d : ℕ, ∃ C_pad : XorAndDag 0 q (s + d),
      ∀ y : Fin q → ZMod 2, C_pad.eval Fin.elim0 y = C.eval Fin.elim0 y := by
    intro d
    induction d with
    | zero => exact ⟨C, fun _ => rfl⟩
    | succ d ih =>
        rcases ih with ⟨C_d, hEq_d⟩
        refine ⟨appendGateDag C_d (AffForm.zero 0 q (s + d)) (AffForm.zero 0 q (s + d)), fun y => ?_⟩
        exact (appendGateDag_eval C_d _ _ Fin.elim0 y).trans (hEq_d y)
  obtain ⟨C_pad0, hPadEq⟩ := hPad (k - s)
  have hAddEq : s + (k - s) = k := by omega
  let C_k : XorAndDag 0 q k := C_pad0.castGates hAddEq
  have hCkEq : ∀ y : Fin q → ZMod 2, C_k.eval Fin.elim0 y = C.eval Fin.elim0 y := by
    intro y
    exact (XorAndDag.eval_castGates hAddEq C_pad0 Fin.elim0 y).trans (hPadEq y)
  obtain ⟨C_cf, hCF, hCFEq⟩ := xorAndDag_strip_gate_constants C_k
  apply hMiss (encodeConstFreeDag C_cf)
  funext y
  dsimp only [evalCode]
  rw [decode_encode_constFreeDag C_cf hCF, hCFEq, hCkEq, hAll y, z2b_b2z]

private lemma decider_split_to_xorAndDag {m q n : ℕ} (hEq : m + q = n) (D : Decider n) :
    ∃ C : XorAndDag m q D.changeCount,
      ∀ (x : Fin m → Bool) (y : Fin q → Bool),
        C.eval (fun i => b2z (x i)) (fun j => b2z (y j)) =
          b2z (D.eval (fun idx => (joinInputs x y) (idx.cast hEq.symm))) := by
  subst hEq
  exact decider_to_xorAndDag D

/-- **2.6 General Super-`n` (`n + (k - q) ≤ PanelCost.J 1`) Direct-Sum Conjunction Theorem**:
    Whenever `q ≤ k`, `q + 1 ≤ n`, and `k * k + 2 * q * k + q + 1 < 2 ^ q`, there exists an explicit
    hard residual core `g_hard : (Fin q → Bool) → Bool` such that the `n`-input function
    `F_n(z) = xor (g_hard y) (∀ i < n - q, x_i = true)` satisfies:
    1. `n + (k - q) ≤ D.changeCount` for **every** `D : SignCircuitCut.Decider n` computing `F_n`, and
    2. **`n + (k - q) ≤ PanelCost.J 1 F_n`**. -/
theorem superlinear_conj_direct_sum_panelCost_bound {q k n : ℕ}
    (hqk : q ≤ k) (hn : q + 1 ≤ n)
    (hSpec : k * k + 2 * q * k + q + 1 < 2 ^ q) :
    ∃ (g_hard : (Fin q → Bool) → Bool),
      let F_n : Perp.Question (PanelCost.Input n) := fun z =>
        xor (g_hard (fun j : Fin q => z ⟨(n - q) + j.val, by omega⟩))
          (decide (∀ i : Fin (n - q), z ⟨i.val, by omega⟩ = true))
      (∀ D : Decider n, (∀ z : PanelCost.Input n, D.eval z = F_n z) →
        n + (k - q) ≤ D.changeCount) ∧
      n + (k - q) ≤ PanelCost.J 1 F_n := by
  obtain ⟨g_hard, hHard⟩ := exists_leaf_function_exceeding_k_gates hSpec
  refine ⟨g_hard, ?_⟩
  intro F_n
  let t : ℕ := n - q - 1
  have hSplitN : (t + 1) + q = n := by dsimp [t]; omega
  have hPerDec : ∀ D : Decider n, (∀ z : PanelCost.Input n, D.eval z = F_n z) →
      n + (k - q) ≤ D.changeCount := by
    intro D hDEval
    obtain ⟨C, hCEval⟩ := decider_split_to_xorAndDag hSplitN D
    let g_func : (Fin q → ZMod 2) → ZMod 2 := fun yZ => b2z (g_hard (fun j => z2b (yZ j)))
    let h_func : (Fin q → ZMod 2) → ZMod 2 := fun _ => 1
    have hCompZ : ∀ (xZ : Fin (t + 1) → ZMod 2) (yZ : Fin q → ZMod 2),
        C.eval xZ yZ = g_func yZ + (∏ i : Fin (t + 1), xZ i) * h_func yZ := by
      intro xZ yZ
      let xB : Fin (t + 1) → Bool := fun i => z2b (xZ i)
      let yB : Fin q → Bool := fun j => z2b (yZ j)
      let zIn : PanelCost.Input n := fun idx => (joinInputs xB yB) (idx.cast hSplitN.symm)
      have hxEq : (fun i => b2z (xB i)) = xZ := funext fun i => b2z_z2b (xZ i)
      have hyEq : (fun j => b2z (yB j)) = yZ := funext fun j => b2z_z2b (yZ j)
      rw [← hxEq, ← hyEq, hCEval xB yB]
      change b2z (D.eval zIn) = _
      rw [hDEval zIn]
      dsimp only [F_n, g_func, h_func]
      rw [b2z_xor, mul_one]
      congr 1
      · congr 2; funext j
        have hCast : zIn ⟨(n - q) + j.val, by omega⟩ = yB j := by
          dsimp only [zIn, joinInputs, Fin.cast]
          have hnot : ¬ ((n - q) + j.val < t + 1) := by omega
          simp only [hnot, ↓reduceDIte]
          congr 1; ext; dsimp; omega
        rw [hCast]; simp [yB]
      · have hAllX : (∀ i : Fin (n - q), zIn ⟨i.val, by omega⟩ = true) ↔
            (∀ i : Fin (t + 1), xB i = true) := by
          constructor
          · intro hAll i
            have hi := hAll ⟨i.val, by omega⟩
            dsimp only [zIn, joinInputs, Fin.cast] at hi
            simp only [i.isLt, ↓reduceDIte] at hi
            exact hi
          · intro hAll i
            have hlt : i.val < t + 1 := by omega
            dsimp only [zIn, joinInputs, Fin.cast]
            simp only [hlt, ↓reduceDIte]
            exact hAll ⟨i.val, hlt⟩
        by_cases hAll : ∀ i : Fin (t + 1), xB i = true
        · rw [decide_eq_true (hAllX.mpr hAll), show b2z true = 1 from rfl]
          symm
          exact Finset.prod_eq_one fun i _ => by rw [hAll i]; rfl
        · have hNotN : ¬ ∀ i : Fin (n - q), zIn ⟨i.val, by omega⟩ = true :=
            fun h => hAll (hAllX.mp h)
          rw [decide_eq_false hNotN, show b2z false = 0 from rfl]
          push Not at hAll
          rcases hAll with ⟨i₀, hi₀⟩
          have hi₀F : xB i₀ = false := Bool.eq_false_iff.mpr hi₀
          symm
          exact Finset.prod_eq_zero (Finset.mem_univ i₀) (by rw [hi₀F]; rfl)
    obtain ⟨htLe, C_res, hC_res⟩ :=
      xorAndDag_conj_direct_sum_elim t C g_func h_func 0 rfl hCompZ
    have hGtK : k < D.changeCount - t := by
      by_contra hLeK
      push Not at hLeK
      refine hHard hLeK C_res fun yB => ?_
      rw [hC_res (fun j => b2z (yB j))]
      dsimp [g_func]
      congr 2; funext j; exact z2b_b2z (yB j)
    omega
  refine ⟨hPerDec, ?_⟩
  rw [PanelCost.one F_n]
  have hEx : (PanelCost.costs F_n).Nonempty := by
    obtain ⟨D₀, hD₀⟩ := decider_universal n F_n
    exact ⟨D₀.changeCount, D₀, rfl, hD₀⟩
  obtain ⟨D₀, hD₀C, hD₀E⟩ := Nat.sInf_mem hEx
  change D₀.changeCount = PanelCost.andCost F_n at hD₀C
  rw [← hD₀C]
  exact hPerDec D₀ hD₀E

/-- **2.7 Kernel-Verified Super-`n` Lower-Bound Corollaries (`n + 1` for `n ≥ 9`, `n + 7` for `n ≥ 11`,
    `n + 27` for `n ≥ 13`)**:
    Instantiates `superlinear_conj_direct_sum_panelCost_bound` at `(q = 8, k = 9: 234 < 256)`,
    `(q = 10, k = 17: 640 < 1024)`, and `(q = 12, k = 39: 2470 < 4096)`, breaking the `n`-gate
    multiplicative barrier cleanly inside Lean 4.36.0. -/
theorem superlinear_n_plus_1_7_27_panelCost_corollaries :
    (∀ n : ℕ, 9 ≤ n → ∃ F_n : Perp.Question (PanelCost.Input n), n + 1 ≤ PanelCost.J 1 F_n) ∧
    (∀ n : ℕ, 11 ≤ n → ∃ F_n : Perp.Question (PanelCost.Input n), n + 7 ≤ PanelCost.J 1 F_n) ∧
    (∀ n : ℕ, 13 ≤ n → ∃ F_n : Perp.Question (PanelCost.Input n), n + 27 ≤ PanelCost.J 1 F_n) := by
  refine ⟨?_, ?_, ?_⟩
  · intro n hn
    obtain ⟨g_hard, _, hJ⟩ := superlinear_conj_direct_sum_panelCost_bound
      (q := 8) (k := 9) (n := n) (by decide) hn (by decide : 9 * 9 + 2 * 8 * 9 + 8 + 1 < 2 ^ 8)
    exact ⟨_, hJ⟩
  · intro n hn
    obtain ⟨g_hard, _, hJ⟩ := superlinear_conj_direct_sum_panelCost_bound
      (q := 10) (k := 17) (n := n) (by decide) hn (by decide : 17 * 17 + 2 * 10 * 17 + 10 + 1 < 2 ^ 10)
    exact ⟨_, hJ⟩
  · intro n hn
    obtain ⟨g_hard, _, hJ⟩ := superlinear_conj_direct_sum_panelCost_bound
      (q := 12) (k := 39) (n := n) (by decide) hn (by decide : 39 * 39 + 2 * 12 * 39 + 12 + 1 < 2 ^ 12)
    exact ⟨_, hJ⟩

/-! ## 3. `# governor` Collision-Chromatic Shared-Tag Theorem & Pages 218–219 Final Synthesis -/

/-- Simultaneous collision graph across an indexed family of non-injective merges `{f_i}_{i : ι}`. -/
def CollisionEdge {ι α β : Type} (f : ι → α → β) (x y : α) : Prop :=
  x ≠ y ∧ ∃ i : ι, f i x = f i y

/-- **3.1 `# governor` Shared-Tag Collision-Graph Chromatic Equivalence (`governor` pp. 51–52)**:
    A single shared tag `tag : α → T` enables exact `Obelisk.recovery_iff_constant_on_fibres`
    input recovery across **every** merge `f i` (`i : ι`) **if and only if** `tag` is a proper
    graph coloring of `CollisionEdge f` (`∀ x y, CollisionEdge f x y → tag x ≠ tag y`). -/
theorem obelisk_shared_tag_chromatic_iff {ι α β T : Type}
    (f : ι → α → β) (tag : α → T) :
    (∀ i : ι, ∃ dec : { p : β × T // ∃ x : α, (f i x, tag x) = p } → α,
      ∀ x : α, dec ⟨(f i x, tag x), x, rfl⟩ = x) ↔
    (∀ x y : α, CollisionEdge f x y → tag x ≠ tag y) := by
  constructor
  · intro hAll x y ⟨hne, i, hfi⟩ hTagEq
    obtain ⟨dec, hDec⟩ := hAll i
    have hConst := (Obelisk.recovery_iff_constant_on_fibres (fun z => (f i z, tag z)) id).mp
      ⟨dec, hDec⟩
    exact hne (hConst x y (Prod.ext hfi hTagEq))
  · intro hColor i
    refine (Obelisk.recovery_iff_constant_on_fibres (fun z => (f i z, tag z)) id).mpr ?_
    intro x y hEq
    by_contra hne
    exact hColor x y ⟨hne, i, congrArg Prod.fst hEq⟩ (congrArg Prod.snd hEq)

/-- Elementary pairwise merge collapsing `p.1.2` onto `p.1.1` on `Fin (2 ^ k)`. -/
def pairMerge (k : ℕ) (p : { uv : Fin (2 ^ k) × Fin (2 ^ k) // uv.1 ≠ uv.2 })
    (x : Fin (2 ^ k)) : Fin (2 ^ k) :=
  if x = p.1.2 then p.1.1 else x

/-- **3.2 Exponential Separation Between Single-Merge and Simultaneous Shared-Tag Recovery**:
    On `Fin (2 ^ k)` (`1 ≤ k`):
    1. **Single Merge (`1` Bit / `2` Tags)**: Every individual pairwise merge `pairMerge k p` is
       repaired to exact `Obelisk.recovery_iff_constant_on_fibres` recovery by a `1`-bit `Bool` tag.
    2. **Simultaneous Merges (`2 ^ k` Tags / `k` Bits)**: Across all pairwise merges simultaneously,
       `CollisionEdge (pairMerge k)` is the complete graph `K_{2^k}`, forcing **every** shared tag
       `tag : Fin (2 ^ k) → T` `[Fintype T]` to be injective (`2 ^ k ≤ Fintype.card T`). -/
theorem shared_tag_pairwise_merge_exponential_separation (k : ℕ) :
    (∀ p : { uv : Fin (2 ^ k) × Fin (2 ^ k) // uv.1 ≠ uv.2 },
      ∃ tag₁ : Fin (2 ^ k) → Bool,
        ∃ dec : { y : Fin (2 ^ k) × Bool // ∃ x, (pairMerge k p x, tag₁ x) = y } → Fin (2 ^ k),
          ∀ x : Fin (2 ^ k), dec ⟨(pairMerge k p x, tag₁ x), x, rfl⟩ = x) ∧
    (∀ {T : Type} [Fintype T] (tag : Fin (2 ^ k) → T),
      (∀ p, ∃ dec : { y : Fin (2 ^ k) × T // ∃ x, (pairMerge k p x, tag x) = y } → Fin (2 ^ k),
        ∀ x : Fin (2 ^ k), dec ⟨(pairMerge k p x, tag x), x, rfl⟩ = x) →
      Function.Injective tag ∧ 2 ^ k ≤ Fintype.card T) := by
  refine ⟨?_, ?_⟩
  · intro p
    let tag₁ : Fin (2 ^ k) → Bool := fun x => decide (x = p.1.2)
    refine ⟨tag₁, (Obelisk.recovery_iff_constant_on_fibres (fun x => (pairMerge k p x, tag₁ x)) id).mpr ?_⟩
    intro x y hEq
    have h1 := congrArg Prod.fst hEq
    have h2 := congrArg Prod.snd hEq
    dsimp only [pairMerge, tag₁] at h1 h2
    by_cases hx : x = p.1.2 <;> by_cases hy : y = p.1.2
    · exact hx.trans hy.symm
    · simp [hx, hy] at h2
    · simp [hx, hy] at h2
    · simpa [hx, hy] using h1
  · intro T _ tag hAll
    have hColor := (obelisk_shared_tag_chromatic_iff (pairMerge k) tag).mp hAll
    have hInj : Function.Injective tag := by
      intro x y hTagEq
      by_contra hne
      let p : { uv : Fin (2 ^ k) × Fin (2 ^ k) // uv.1 ≠ uv.2 } := ⟨(x, y), hne⟩
      have hEdge : CollisionEdge (pairMerge k) x y := by
        refine ⟨hne, p, ?_⟩
        dsimp [pairMerge, p]
        simp only [hne, ↓reduceIte]
      exact hColor x y hEdge hTagEq
    have hCard := Fintype.card_le_of_injective tag hInj
    rw [Fintype.card_fin] at hCard
    exact ⟨hInj, hCard⟩

/-- Future-word response law `F x w` generated by an underlying deterministic transition `δ` and
    instantaneous answer readout `readAns`. -/
def futureProfile {X Act Ans : Type} (δ : Act → X → X) (readAns : X → Ans)
    (x : X) (w : List Act) : Ans :=
  readAns (w.foldl (fun z a => δ a z) x)

private lemma perm_foldl_replicate_eq_pow {Q Act : Type}
    (step : Act → Equiv.Perm Q) (a : Act) :
    ∀ (m : ℕ) (q : Q),
      (List.replicate m a).foldl (fun z b => step b z) q = ((step a) ^ m) q
  | 0, _ => rfl
  | m + 1, q => by
      dsimp only [List.replicate, List.foldl]
      rw [perm_foldl_replicate_eq_pow step a m (step a q),
        ← Equiv.Perm.mul_apply, ← pow_succ]

/-- **3.3 `# governor` Pages 218–219 Final Reversible-Predictive Synthesis Theorem**:
    Closes the final synthesis replay of `governor` (p. 219): for any finite state space `X`
    (`[Fintype X]`, `[Nonempty X]`), two-port acquisition `(r : X → R, s : X → S)`, transition
    `δ : Act → X → X`, and answer readout `readAns : X → Ans` defining `F := futureProfile δ readAns`:
    1. **Exact Bidirectional Reversible Realizability**: There exists a finite carrier `Q`
       (`[Fintype Q]`), encoder `enc : R × S → Q`, **reversible permutation dynamics**
       `step : Act → Equiv.Perm Q`, and readout `out : Q → Ans` reproducing `F x w` for **all** `x`
       and **all** finite action words `w : List Act` **if and only if**:
       - **(Acquisition Sufficiency)**: `∀ x y : X, r x = r y → s x = s y → F x = F y`, AND
       - **(Predictive Non-Merging)**: `∀ (a : Act) (x y : X), (fun w => F x (a :: w)) = (fun w => F y (a :: w)) → F x = F y`.
    2. **Sharp Minimum State Count**: Whenever (1) holds, `Q = Set.range F` realizes `F` reversibly
       with `Fintype.card Q = Fintype.card (Set.range F)`, and *every* finite realization `(Q', ...)`
       satisfies `Fintype.card (Set.range F) ≤ Fintype.card Q'`. -/
theorem governor_reversible_predictive_synthesis_iff
    {X R S Act Ans : Type} [Fintype X] [Nonempty X]
    (r : X → R) (s : X → S) (δ : Act → X → X) (readAns : X → Ans) :
    let F := futureProfile δ readAns
    open Classical in
    ((∃ (Q : Type) (_ : Fintype Q) (enc : R × S → Q) (step : Act → Equiv.Perm Q) (out : Q → Ans),
        ∀ (x : X) (w : List Act),
          out (w.foldl (fun q a => step a q) (enc (r x, s x))) = F x w) ↔
      ((∀ x y : X, r x = r y → s x = s y → F x = F y) ∧
       (∀ (a : Act) (x y : X), (fun w => F x (a :: w)) = (fun w => F y (a :: w)) → F x = F y))) ∧
    (∀ (Q' : Type) [Fintype Q'] (enc' : R × S → Q') (step' : Act → Q' → Q') (out' : Q' → Ans),
      (∀ (x : X) (w : List Act),
        out' (w.foldl (fun q a => step' a q) (enc' (r x, s x))) = F x w) →
      Fintype.card (Set.range F) ≤ Fintype.card Q') := by
  classical
  intro F
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · -- `(→)` Poincaré recurrence / Lagrange's theorem on the finite group `Equiv.Perm Q`:
    rintro ⟨Q, fQ, enc, step, out, hSim⟩
    have : Fintype Q := fQ
    refine ⟨?_, ?_⟩
    · intro x y hr hs
      funext w
      rw [← hSim x w, ← hSim y w, hr, hs]
    · intro a x y hAfterA
      let M : ℕ := Fintype.card (Equiv.Perm Q)
      have hMPos : 1 ≤ M := Fintype.card_pos
      obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le' hMPos
      have hPow1 : (step a) ^ (k + 1) = 1 := by
        rw [← hk]; exact pow_card_eq_one
      have hReturn : ∀ (z : X) (u : List Act),
          F z (List.replicate (k + 1) a ++ u) = F z u := by
        intro z u
        rw [← hSim z (List.replicate (k + 1) a ++ u), List.foldl_append,
          perm_foldl_replicate_eq_pow step a (k + 1) (enc (r z, s z)), hPow1,
          Equiv.Perm.one_apply, hSim z u]
      funext u
      have hStepEq := congrFun hAfterA (List.replicate k a ++ u)
      have hCons : a :: (List.replicate k a ++ u) = List.replicate (k + 1) a ++ u := rfl
      rw [hCons, hReturn x u, hReturn y u] at hStepEq
      exact hStepEq
  · -- `(←)` Construct the minimal finite reversible machine directly on `Q := Set.range F`:
    rintro ⟨hAcq, hNoMerge⟩
    let Q := Set.range F
    obtain ⟨x₀⟩ := ‹Nonempty X›
    let enc : R × S → Q := fun rs =>
      if h : ∃ x : X, (r x, s x) = rs then
        ⟨F (Classical.choose h), Classical.choose h, rfl⟩
      else
        ⟨F x₀, x₀, rfl⟩
    have hEncSpec : ∀ x : X, enc (r x, s x) = ⟨F x, x, rfl⟩ := by
      intro x
      have hex : ∃ x' : X, (r x', s x') = (r x, s x) := ⟨x, rfl⟩
      dsimp only [enc]
      simp only [hex, ↓reduceDIte]
      apply Subtype.ext
      have hSpec := Classical.choose_spec hex
      exact hAcq (Classical.choose hex) x (congrArg Prod.fst hSpec) (congrArg Prod.snd hSpec)
    have hShiftEq : ∀ (a : Act) (x : X), (fun w => F x (a :: w)) = F (δ a x) := by
      intro a x; funext w; rfl
    let stepFun (a : Act) (q : Q) : Q :=
      ⟨fun w => q.1 (a :: w), by
        let xq := Classical.choose q.2
        have hxq : F xq = q.1 := Classical.choose_spec q.2
        refine ⟨δ a xq, ?_⟩
        rw [← hShiftEq a xq, hxq]⟩
    have hStepBij : ∀ a : Act, Function.Bijective (stepFun a) := by
      intro a
      refine (Fintype.bijective_iff_injective_and_card (stepFun a)).mpr ⟨?_, rfl⟩
      intro q₁ q₂ hEq
      obtain ⟨x₁, hx₁⟩ := q₁.2
      obtain ⟨x₂, hx₂⟩ := q₂.2
      apply Subtype.ext
      rw [← hx₁, ← hx₂]
      apply hNoMerge a x₁ x₂
      have hVal := congrArg Subtype.val hEq
      dsimp only [stepFun] at hVal
      rwa [← hx₁, ← hx₂] at hVal
    let step : Act → Equiv.Perm Q := fun a => Equiv.ofBijective (stepFun a) (hStepBij a)
    let out : Q → Ans := fun q => q.1 []
    refine ⟨Q, inferInstance, enc, step, out, fun x w => ?_⟩
    rw [hEncSpec x]
    have hFold : ∀ (u : List Act) (z : X),
        (u.foldl (fun q a => step a q) (⟨F z, z, rfl⟩ : Q)) =
          ⟨F (u.foldl (fun y a => δ a y) z), u.foldl (fun y a => δ a y) z, rfl⟩ := by
      intro u
      induction u with
      | nil => intro _; rfl
      | cons a rest ih =>
          intro z
          rw [List.foldl_cons, List.foldl_cons]
          have h1 : step a ⟨F z, z, rfl⟩ = ⟨F (δ a z), δ a z, rfl⟩ := by
            apply Subtype.ext
            change (fun v => F z (a :: v)) = F (δ a z)
            exact hShiftEq a z
          rw [h1, ih (δ a z)]
    rw [hFold w x]
    rfl
  · -- Sharp minimum state lower bound `Fintype.card (Set.range F) ≤ Fintype.card Q'` for ANY machine:
    intro Q' _ enc' step' out' hSim'
    let pickX : Set.range F → X := fun q => Classical.choose q.2
    let emb : Set.range F → Q' := fun q => enc' (r (pickX q), s (pickX q))
    refine Fintype.card_le_of_injective emb ?_
    intro q₁ q₂ hEq
    have h1 : F (pickX q₁) = q₁.1 := Classical.choose_spec q₁.2
    have h2 : F (pickX q₂) = q₂.1 := Classical.choose_spec q₂.2
    apply Subtype.ext
    rw [← h1, ← h2]
    funext w
    rw [← hSim' (pickX q₁) w, ← hSim' (pickX q₂) w]
    change out' (w.foldl (fun q a => step' a q) (emb q₁)) = out' (w.foldl (fun q a => step' a q) (emb q₂))
    rw [hEq]

/-- Explicit 6-charge receiver-merger transition (`governor` p. 219): states `4` and `5` produce
    opposite answers after action `true` (`B`), yet merge into state `1` under action `false` (`A`). -/
def sixChargeStep : Bool → Fin 6 → Fin 6
  | false => ![0, 1, 4, 5, 1, 1]
  | true  => ![2, 3, 0, 1, 2, 3]

def sixChargeAns : Fin 6 → Bool :=
  ![false, false, true, false, false, false]

/-- **3.4 `# governor` Rigid 6-Charge Receiver-Merger Impossibility Corollary (`governor` p. 219)**:
    Even under full state visibility (`r = id`, `s = id`), the 6-charge receiver-merger system
    admits **no** finite reversible predictive realization of **any** finite state cardinality. -/
theorem governor_six_charge_nonreversible_obstruction :
    ¬ ∃ (Q : Type) (_ : Fintype Q) (enc : Fin 6 × Fin 6 → Q)
        (step : Bool → Equiv.Perm Q) (out : Q → Bool),
        ∀ (x : Fin 6) (w : List Bool),
          out (w.foldl (fun q a => step a q) (enc (x, x))) =
            futureProfile sixChargeStep sixChargeAns x w := by
  intro hEx
  have hIff := (governor_reversible_predictive_synthesis_iff
    (X := Fin 6) (r := id) (s := id) sixChargeStep sixChargeAns).1
  have hNoMerge := (hIff.mp hEx).2
  have hAfterFalseEq :
      (fun w => futureProfile sixChargeStep sixChargeAns 4 (false :: w)) =
      (fun w => futureProfile sixChargeStep sixChargeAns 5 (false :: w)) := by
    funext w
    rfl
  have hEq45 := hNoMerge false 4 5 hAfterFalseEq
  have hAtTrue := congrFun hEq45 [true]
  -- `futureProfile ... 4 [true] = true ≠ false = futureProfile ... 5 [true]`:
  have h4 : futureProfile sixChargeStep sixChargeAns 4 [true] = true := rfl
  have h5 : futureProfile sixChargeStep sixChargeAns 5 [true] = false := rfl
  rw [h4, h5] at hAtTrue
  exact Bool.noConfusion hAtTrue

/-- **3.5 `# governor` Unique-Factorization Self-Calibration Equivalence (`governor` p. 219)**:
    Simultaneous calibration of apparatus twist `t : Twist` and hidden structure `g : Law` from
    a single observation `obs (t, g)` via `Obelisk.recovery_iff_constant_on_fibres` holds **iff**
    `obs` uniquely factors `(t, g)`. -/
theorem governor_unique_factorization_calibration_iff {Twist Law Obs : Type}
    (obs : Twist × Law → Obs) :
    (∃ dec : { y : Obs // ∃ p : Twist × Law, obs p = y } → Twist × Law,
      ∀ p : Twist × Law, dec ⟨obs p, p, rfl⟩ = p) ↔
    (∀ (t₁ t₂ : Twist) (g₁ g₂ : Law), obs (t₁, g₁) = obs (t₂, g₂) → t₁ = t₂ ∧ g₁ = g₂) := by
  have hIff := Obelisk.recovery_iff_constant_on_fibres obs id
  dsimp only [id] at hIff
  rw [hIff]
  constructor
  · intro h t₁ t₂ g₁ g₂ hEq
    have hp : (t₁, g₁) = (t₂, g₂) := h (t₁, g₁) (t₂, g₂) hEq
    exact ⟨congrArg Prod.fst hp, congrArg Prod.snd hp⟩
  · intro h ⟨t₁, g₁⟩ ⟨t₂, g₂⟩ hEq
    obtain ⟨ht, hg⟩ := h t₁ t₂ g₁ g₂ hEq
    exact Prod.ext ht hg

/-- Simple undirected even-degree graphs on `2 * (k + 1)` vertices (`4, 6, 8, ...`). -/
structure EvenDegGraph (k : ℕ) where
  adj   : Fin (2 * (k + 1)) → Fin (2 * (k + 1)) → Bool
  loopless : ∀ u, adj u u = false
  symm  : ∀ u v, adj u v = adj v u
  even  : ∀ u : Fin (2 * (k + 1)), (∑ v : Fin (2 * (k + 1)), b2z (adj u v)) = 0

/-- Edge-complementation apparatus twist `t : Bool` on `Fin (2 * (k + 1))` (`false` = identity,
    `true` = off-diagonal graph complement). -/
def graphTwistObs (k : ℕ) (p : Bool × EvenDegGraph k)
    (u v : Fin (2 * (k + 1))) : Bool :=
  if u = v then false else xor p.1 (p.2.adj u v)

/-- **3.6 Even-Vertex `EvenDegGraph` Complement-Free Unique-Factorization Self-Calibration**:
    For **every** even vertex count `2 * (k + 1)` (`k = 1 ⇒ 4` vertices, `16` `(t, g)` states as
    verified in `obelisk-core` + `obelisk-local`), complementing edges flips every vertex degree by
    `2 * k + 1 ≡ 1 (mod 2)`, so `EvenDegGraph k` is 100% complement-free and `graphTwistObs k`
    compiles an exact self-calibrating decoder via `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem evenDeg_complement_free_self_calibration (k : ℕ) :
    (∀ (t₁ t₂ : Bool) (g₁ g₂ : EvenDegGraph k),
      graphTwistObs k (t₁, g₁) = graphTwistObs k (t₂, g₂) → t₁ = t₂ ∧ g₁ = g₂) ∧
    (∃ dec : { y // ∃ p : Bool × EvenDegGraph k, graphTwistObs k p = y } → Bool × EvenDegGraph k,
      ∀ p : Bool × EvenDegGraph k, dec ⟨graphTwistObs k p, p, rfl⟩ = p) := by
  have hUF : ∀ (t₁ t₂ : Bool) (g₁ g₂ : EvenDegGraph k),
      graphTwistObs k (t₁, g₁) = graphTwistObs k (t₂, g₂) → t₁ = t₂ ∧ g₁ = g₂ := by
    intro t₁ t₂ g₁ g₂ hEq
    let v₀ : Fin (2 * (k + 1)) := ⟨0, by omega⟩
    have hDegObs : ∀ (t : Bool) (g : EvenDegGraph k),
        (∑ v : Fin (2 * (k + 1)), b2z (graphTwistObs k (t, g) v₀ v)) = b2z t := by
      intro t g
      have hTerm : ∀ v : Fin (2 * (k + 1)),
          b2z (graphTwistObs k (t, g) v₀ v) =
            (if v = v₀ then (0 : ZMod 2) else b2z t) + b2z (g.adj v₀ v) := by
        intro v
        unfold graphTwistObs
        by_cases hv : v = v₀
        · subst hv; simp [g.loopless, b2z]
        · have hne : v₀ ≠ v := Ne.symm hv
          simp only [hne, hv, ↓reduceIte, b2z_xor]
      simp_rw [hTerm, Finset.sum_add_distrib, g.even v₀, add_zero]
      cases t with
      | false =>
          simp [b2z]
      | true =>
          have hCardCompl : (Finset.univ.filter (fun v : Fin (2 * (k + 1)) => v ≠ v₀)).card =
              2 * k + 1 := by
            have hEqErase : Finset.univ.filter (fun v : Fin (2 * (k + 1)) => v ≠ v₀) =
                Finset.univ.erase v₀ := by
              ext v; simp [Finset.mem_erase, and_comm]
            rw [hEqErase, Finset.card_erase_of_mem (Finset.mem_univ v₀),
              Finset.card_univ, Fintype.card_fin]
            omega
          have hSum1 : (∑ v : Fin (2 * (k + 1)), if v = v₀ then (0 : ZMod 2) else b2z true) =
              ∑ v ∈ Finset.univ.filter (fun v : Fin (2 * (k + 1)) => v ≠ v₀), (1 : ZMod 2) := by
            rw [Finset.sum_filter]
            refine Finset.sum_congr rfl fun v _ => ?_
            by_cases hv : v = v₀ <;> simp [hv, b2z]
          rw [hSum1, Finset.sum_const, nsmul_eq_mul, mul_one, hCardCompl]
          push_cast
          have h2 : (2 : ZMod 2) = 0 := by decide
          simp [h2, b2z]
    have htEqB2z : b2z t₁ = b2z t₂ := by
      rw [← hDegObs t₁ g₁, ← hDegObs t₂ g₂, hEq]
    have htEq : t₁ = t₂ := by
      have hz := congrArg z2b htEqB2z
      simpa only [z2b_b2z] using hz
    subst htEq
    refine ⟨rfl, ?_⟩
    cases g₁ with
    | mk adj1 loop1 symm1 even1 =>
        cases g₂ with
        | mk adj2 loop2 symm2 even2 =>
            congr 1
            funext u v
            by_cases huv : u = v
            · subst huv; rw [loop1, loop2]
            · have hCell := congrFun (congrFun hEq u) v
              dsimp only [graphTwistObs] at hCell
              simp only [huv, ↓reduceIte] at hCell
              cases t₁ <;> simpa using hCell
  exact ⟨hUF, (governor_unique_factorization_calibration_iff (graphTwistObs k)).mpr hUF⟩

/-! ## 4. Dead-Routes C5 & C6 Kernel Certificates & Cycle-7 Master Synthesis -/

/-- Three-block parity-product witness on `3 * m` primary wires (`m = 6 ⇒ triple18`):
    `tripleBlockFunc m x = (⨁_{i < m} x_i) && (⨁_{m ≤ j < 2m} x_j) && (⨁_{2m ≤ k < 3m} x_k)`. -/
def tripleBlockFunc (m : ℕ) (x : Fin (3 * m) → Bool) : Bool :=
  (xorSlice (3 * m) 0 m (by omega) x && xorSlice (3 * m) m m (by omega) x) &&
    xorSlice (3 * m) (2 * m) m (by omega) x

private theorem xorSliceProg_c7 (N offset : ℕ) :
    ∀ (len : ℕ) (h : offset + len ≤ N),
      ∃ (M : ℕ) (P : Prog N M) (out : Fin M),
        P.changeCount = 0 ∧
        ∀ x : Fin N → Bool, evalProg P x out = xorSlice N offset len h x
  | 0, _ =>
      ⟨N + 1, .cons (.const false) (.nil (N + 1)), Fin.last N, rfl,
        fun _ => by simp [evalProg, evalGate, xorSlice]⟩
  | len + 1, h => by
      obtain ⟨M₀, P₀, w₀, hcc₀, hev₀⟩ := xorSliceProg_c7 N offset len (Nat.le_of_succ_le h)
      let nextW : Fin M₀ := ⟨offset + len, lt_of_lt_of_le h P₀.le⟩
      let Pstep : Prog M₀ (M₀ + 1) := .cons (.other w₀ nextW) (.nil (M₀ + 1))
      refine ⟨M₀ + 1, P₀.trans Pstep, Fin.last M₀, ?_, fun x => ?_⟩
      · simp [Pstep, Prog.changeCount_trans, Prog.changeCount, hcc₀]
      · simp only [Pstep, evalProg_trans, evalProg, snocWire_last, evalGate, otherOp, xorSlice]
        rw [hev₀ x, evalProg_prefix P₀ x ⟨offset + len, h⟩]

private lemma b2z_xorSlice_eq_sum (N offset : ℕ) :
    ∀ (len : ℕ) (h : offset + len ≤ N) (x : Fin N → Bool),
      b2z (xorSlice N offset len h x) =
        ∑ r : Fin len, b2z (x ⟨offset + r.val, by omega⟩)
  | 0, _, _ => by simp [xorSlice, b2z]
  | len + 1, h, x => by
      dsimp only [xorSlice]
      rw [b2z_xor, b2z_xorSlice_eq_sum N offset len (Nat.le_of_succ_le h) x,
        Fin.sum_univ_castSucc]
      rfl

private def basisZ2 (N : ℕ) (idx : Fin N) : Fin N → ZMod 2 :=
  fun r => if r = idx then 1 else 0

/-- **4.1 Dead-Route C5 Kernel Theorem (`dead_route_C5_two_gate_three_block_cube`)**:
    For every block size `m ≥ 1` (`m = 6 ⇒ triple18` on `18` inputs):
    1. `tripleBlockFunc m` is computed by an explicit `D_c5 : SignCircuitCut.Decider (3 * m)` with
       **`D_c5.changeCount = 2`** (`PanelCost.J 1 (tripleBlockFunc m) ≤ 2` for ALL `m`!).
    2. Across **every** cross-block triple `(i, j, k) : Fin m × Fin m × Fin m` (`m^3` triples;
       `216` triples at `m = 6`) and **every** basepoint `z : Fin (3 * m) → ZMod 2`, the 8-point
       three-cube XOR derivative sums to **`1 ∈ ZMod 2`**.
    This certifies **Dead-Route C5**: raw 8-point three-cube XOR counts grow unboundedly (`m^3`) on
    circuits of constant multiplicative cost **`2`**. -/
theorem dead_route_C5_two_gate_three_block_cube (m : ℕ) :
    (∃ D_c5 : Decider (3 * m),
      D_c5.changeCount = 2 ∧
      ∀ x : Fin (3 * m) → Bool, D_c5.eval x = tripleBlockFunc m x) ∧
    PanelCost.J 1 (tripleBlockFunc m) ≤ 2 ∧
    (∀ (i j k : Fin m) (z : Fin (3 * m) → ZMod 2),
      let e₁ := basisZ2 (3 * m) ⟨i.val, by omega⟩
      let e₂ := basisZ2 (3 * m) ⟨m + j.val, by omega⟩
      let e₃ := basisZ2 (3 * m) ⟨2 * m + k.val, by omega⟩
      (∑ a : ZMod 2, ∑ b : ZMod 2, ∑ c : ZMod 2,
        b2z (tripleBlockFunc m (fun r => z2b ((z + a • e₁ + b • e₂ + c • e₃) r)))) = 1) := by
  -- Part 1: Explicit 2-`.change`-gate `Decider (3 * m)` computing `tripleBlockFunc m`:
  obtain ⟨M₁, P₁, w₁, hcc₁, hev₁⟩ := xorSliceProg_c7 (3 * m) 0 m (by omega)
  obtain ⟨M₂, P₂, w₂, hcc₂, hev₂⟩ := xorSliceProg_c7 M₁ m m (by have := P₁.le; omega)
  obtain ⟨M₃, P₃, w₃, hcc₃, hev₃⟩ := xorSliceProg_c7 M₂ (2 * m) m
    (by have := P₁.le; have := P₂.le; omega)
  let w₁' : Fin M₃ := ⟨w₁.val, lt_of_lt_of_le w₁.isLt (le_trans P₂.le P₃.le)⟩
  let w₂' : Fin M₃ := ⟨w₂.val, lt_of_lt_of_le w₂.isLt P₃.le⟩
  let P_and2 : Prog M₃ (M₃ + 2) :=
    .cons (.change w₁' w₂')
      (.cons (.change (Fin.last M₃) w₃.castSucc) (.nil (M₃ + 2)))
  let D_c5 : Decider (3 * m) :=
    ⟨M₃ + 2, ((P₁.trans P₂).trans P₃).trans P_and2, .inr (Fin.last (M₃ + 1))⟩
  have hCC : D_c5.changeCount = 2 := by
    simp [D_c5, Decider.changeCount, P_and2, Prog.changeCount_trans, Prog.changeCount,
      hcc₁, hcc₂, hcc₃]
  have hSliceLift : ∀ {A B : ℕ} (P : Prog A B) (off : ℕ) (t : ℕ) (hA : off + t ≤ A)
      (x : Fin A → Bool),
      xorSlice B off t (le_trans hA P.le) (evalProg P x) = xorSlice A off t hA x := by
    intro A B P off t
    induction t with
    | zero => intro _ _; rfl
    | succ t ih =>
        intro hA x
        dsimp only [xorSlice]
        rw [ih (Nat.le_of_succ_le hA) x, evalProg_prefix P x ⟨off + t, hA⟩]
  have hEval : ∀ x : Fin (3 * m) → Bool, D_c5.eval x = tripleBlockFunc m x := by
    intro x
    simp only [D_c5, Decider.eval, P_and2, evalProg_trans, evalProg, snocWire_last,
      snocWire_castSucc, evalGate, changeOp, tripleBlockFunc]
    have h1 : evalProg P₃ (evalProg P₂ (evalProg P₁ x)) w₁' =
        xorSlice (3 * m) 0 m (by omega) x := by
      rw [evalProg_prefix P₃ _ ⟨w₁.val, lt_of_lt_of_le w₁.isLt P₂.le⟩,
          evalProg_prefix P₂ _ w₁, hev₁ x]
    have h2 : evalProg P₃ (evalProg P₂ (evalProg P₁ x)) w₂' =
        xorSlice (3 * m) m m (by omega) x := by
      rw [evalProg_prefix P₃ _ w₂, hev₂ (evalProg P₁ x), hSliceLift P₁ m m (by omega) x]
    have h3 : evalProg P₃ (evalProg P₂ (evalProg P₁ x)) w₃ =
        xorSlice (3 * m) (2 * m) m (by omega) x := by
      rw [hev₃, hSliceLift P₂ (2 * m) m (by have := P₁.le; omega) (evalProg P₁ x),
          hSliceLift P₁ (2 * m) m (by omega) x]
    rw [h1, h2, h3]
  have hJ1 : PanelCost.J 1 (tripleBlockFunc m) ≤ 2 := by
    rw [PanelCost.one, ← hCC]
    exact Nat.sInf_le ⟨D_c5, rfl, hEval⟩
  refine ⟨⟨D_c5, hCC, hEval⟩, hJ1, ?_⟩
  -- Part 2: Every cross-block triple `(i, j, k)` has 8-point 3-cube XOR sum `= 1`:
  intro i j k z e₁ e₂ e₃
  let p₁ : ZMod 2 := ∑ r : Fin m, z ⟨r.val, by omega⟩
  let p₂ : ZMod 2 := ∑ r : Fin m, z ⟨m + r.val, by omega⟩
  let p₃ : ZMod 2 := ∑ r : Fin m, z ⟨2 * m + r.val, by omega⟩
  have hTerm : ∀ a b c : ZMod 2,
      b2z (tripleBlockFunc m (fun r => z2b ((z + a • e₁ + b • e₂ + c • e₃) r))) =
        (p₁ + a) * (p₂ + b) * (p₃ + c) := by
    intro a b c
    unfold tripleBlockFunc
    rw [b2z_and, b2z_and, b2z_xorSlice_eq_sum, b2z_xorSlice_eq_sum, b2z_xorSlice_eq_sum]
    simp_rw [b2z_z2b]
    have hS1 : (∑ r : Fin m, (z + a • e₁ + b • e₂ + c • e₃) ⟨0 + r.val, by omega⟩) = p₁ + a := by
      have hEach : ∀ r : Fin m,
          (z + a • e₁ + b • e₂ + c • e₃) ⟨0 + r.val, by omega⟩ =
            z ⟨r.val, by omega⟩ + (if r = i then a else 0) := by
        intro r
        have h0r : (⟨0 + r.val, by omega⟩ : Fin (3 * m)) = ⟨r.val, by omega⟩ :=
          Fin.ext (Nat.zero_add r.val)
        rw [h0r]
        dsimp [e₁, e₂, e₃, basisZ2]
        have hne2 : (⟨r.val, by omega⟩ : Fin (3 * m)) ≠ ⟨m + j.val, by omega⟩ :=
          ne_of_apply_ne Fin.val (by dsimp; omega)
        have hne3 : (⟨r.val, by omega⟩ : Fin (3 * m)) ≠ ⟨2 * m + k.val, by omega⟩ :=
          ne_of_apply_ne Fin.val (by dsimp; omega)
        have hEq1 : ((⟨r.val, by omega⟩ : Fin (3 * m)) = ⟨i.val, by omega⟩) ↔ r = i :=
          ⟨fun h => Fin.ext (by have := congrArg Fin.val h; dsimp at this; exact this),
           fun h => by subst h; rfl⟩
        simp [hne2, hne3, hEq1]
      simp_rw [hEach, Finset.sum_add_distrib]
      congr 1
      rw [Finset.sum_eq_single i (fun r _ hr => by simp [hr])
        (fun h => False.elim (h (Finset.mem_univ i)))]
      simp
    have hS2 : (∑ r : Fin m, (z + a • e₁ + b • e₂ + c • e₃) ⟨m + r.val, by omega⟩) = p₂ + b := by
      have hEach : ∀ r : Fin m,
          (z + a • e₁ + b • e₂ + c • e₃) ⟨m + r.val, by omega⟩ =
            z ⟨m + r.val, by omega⟩ + (if r = j then b else 0) := by
        intro r
        dsimp [e₁, e₂, e₃, basisZ2]
        have hne1 : (⟨m + r.val, by omega⟩ : Fin (3 * m)) ≠ ⟨i.val, by omega⟩ :=
          ne_of_apply_ne Fin.val (by dsimp; omega)
        have hne3 : (⟨m + r.val, by omega⟩ : Fin (3 * m)) ≠ ⟨2 * m + k.val, by omega⟩ :=
          ne_of_apply_ne Fin.val (by dsimp; omega)
        have hEq2 : ((⟨m + r.val, by omega⟩ : Fin (3 * m)) = ⟨m + j.val, by omega⟩) ↔ r = j :=
          ⟨fun h => Fin.ext (by have := congrArg Fin.val h; dsimp at this; omega),
           fun h => by subst h; rfl⟩
        simp [hne1, hne3, hEq2]
      simp_rw [hEach, Finset.sum_add_distrib]
      congr 1
      rw [Finset.sum_eq_single j (fun r _ hr => by simp [hr])
        (fun h => False.elim (h (Finset.mem_univ j)))]
      simp
    have hS3 : (∑ r : Fin m, (z + a • e₁ + b • e₂ + c • e₃) ⟨2 * m + r.val, by omega⟩) = p₃ + c := by
      have hEach : ∀ r : Fin m,
          (z + a • e₁ + b • e₂ + c • e₃) ⟨2 * m + r.val, by omega⟩ =
            z ⟨2 * m + r.val, by omega⟩ + (if r = k then c else 0) := by
        intro r
        dsimp [e₁, e₂, e₃, basisZ2]
        have hne1 : (⟨2 * m + r.val, by omega⟩ : Fin (3 * m)) ≠ ⟨i.val, by omega⟩ :=
          ne_of_apply_ne Fin.val (by dsimp; omega)
        have hne2 : (⟨2 * m + r.val, by omega⟩ : Fin (3 * m)) ≠ ⟨m + j.val, by omega⟩ :=
          ne_of_apply_ne Fin.val (by dsimp; omega)
        have hEq3 : ((⟨2 * m + r.val, by omega⟩ : Fin (3 * m)) = ⟨2 * m + k.val, by omega⟩) ↔ r = k :=
          ⟨fun h => Fin.ext (by have := congrArg Fin.val h; dsimp at this; omega),
           fun h => by subst h; rfl⟩
        simp [hne1, hne2, hEq3]
      simp_rw [hEach, Finset.sum_add_distrib]
      congr 1
      rw [Finset.sum_eq_single k (fun r _ hr => by simp [hr])
        (fun h => False.elim (h (Finset.mem_univ k)))]
      simp
    rw [hS1, hS2, hS3]
  simp_rw [hTerm]
  have hFactor :
      (∑ a : ZMod 2, ∑ b : ZMod 2, ∑ c : ZMod 2, (p₁ + a) * (p₂ + b) * (p₃ + c)) =
        (∑ a : ZMod 2, (p₁ + a)) * (∑ b : ZMod 2, (p₂ + b)) * (∑ c : ZMod 2, (p₃ + c)) := by
    simp only [← Finset.mul_sum, ← Finset.sum_mul, mul_assoc]
  have hOneSum : ∀ p : ZMod 2, (∑ a : ZMod 2, (p + a)) = 1 := by
    intro p; rcases SinkTwo.bit p with rfl | rfl <;> decide
  rw [hFactor, hOneSum p₁, hOneSum p₂, hOneSum p₃, one_mul, one_mul]

/-- Disjoint quadratic inner product `∑_{i < k} z_{2i} * z_{2i + 1}` on `2 * k` bits over `ZMod 2`. -/
def innerProdZ2 (k : ℕ) (z : Fin (2 * k) → ZMod 2) : ZMod 2 :=
  ∑ i : Fin k, z ⟨2 * i.val, by omega⟩ * z ⟨2 * i.val + 1, by omega⟩

/-- **4.2 Dead-Route C6 Kernel Theorem (`dead_route_C6_translation_pair_realization`)**:
    For every `k : ℕ` (dimension `2 * k`):
    1. **Half-Cost `k`-Gate Realization**: `innerProdZ2 k` is computed by an explicit `k`-AND
       `XorAndDag 0 (2 * k) k` (i.e. `k = (2 * k) / 2` gates, vs `2 * k - 1` gates for
       `subsetIncidenceZ2 k`).
    2. **Maximal Translation-Conflict Saturation (`L = {0}` & `L₀ = {0}`)**: Every nonzero shift
       `h ≠ 0` in `Fin (2 * k) → ZMod 2` produces a **nonconstant** directional derivative
       `z ↦ innerProdZ2 k (z + h) + innerProdZ2 k z` (so `Width.Aperiodic (innerProdZ2 k)` holds AND
       every pair of distinct inputs is translation-conflict separated, matching the full translation
       conflict pair `(L, L₀) = ({0}, {0})` of `subsetIncidenceZ2 k` at half the gates!). -/
theorem dead_route_C6_translation_pair_realization (k : ℕ) :
    (∃ C_ip : XorAndDag 0 (2 * k) k,
      ∀ z : Fin (2 * k) → ZMod 2, C_ip.eval Fin.elim0 z = innerProdZ2 k z) ∧
    (∀ h : Fin (2 * k) → ZMod 2, h ≠ 0 →
      ∃ z : Fin (2 * k) → ZMod 2,
        innerProdZ2 k (z + h) + innerProdZ2 k z ≠ innerProdZ2 k h + innerProdZ2 k 0) ∧
    Width.Aperiodic (innerProdZ2 k) := by
  -- Part 1: Explicit `k`-gate `XorAndDag 0 (2 * k) k` with zero inter-gate dependencies:
  let C_ip : XorAndDag 0 (2 * k) k :=
    { leftOp  := fun i => ⟨0, Fin.elim0, fun r => if r = ⟨2 * i.val, by omega⟩ then 1 else 0, fun _ => 0⟩
      rightOp := fun i => ⟨0, Fin.elim0, fun r => if r = ⟨2 * i.val + 1, by omega⟩ then 1 else 0, fun _ => 0⟩
      outForm := ⟨0, Fin.elim0, fun _ => 0, fun _ => 1⟩
      triL    := fun _ _ _ => rfl
      triR    := fun _ _ _ => rfl }
  have hRunIP : ∀ z : Fin (2 * k) → ZMod 2,
      C_ip.runWires Fin.elim0 z = fun i : Fin k =>
        z ⟨2 * i.val, by omega⟩ * z ⟨2 * i.val + 1, by omega⟩ := by
    intro z
    symm
    apply XorAndDag.runWires_unique
    intro i
    dsimp only [C_ip]
    unfold AffForm.eval
    simp only [Finset.univ_eq_empty, Finset.sum_empty, zero_mul, Finset.sum_const_zero,
      add_zero, zero_add]
    congr 1
    · rw [Finset.sum_eq_single ⟨2 * i.val, by omega⟩
        (fun r _ hr => by simp [hr]) (fun h => False.elim (h (Finset.mem_univ _)))]
      simp
    · rw [Finset.sum_eq_single ⟨2 * i.val + 1, by omega⟩
        (fun r _ hr => by simp [hr]) (fun h => False.elim (h (Finset.mem_univ _)))]
      simp
  have hEvalIP : ∀ z : Fin (2 * k) → ZMod 2, C_ip.eval Fin.elim0 z = innerProdZ2 k z := by
    intro z
    unfold XorAndDag.eval
    rw [hRunIP z]
    dsimp only [C_ip]
    unfold AffForm.eval innerProdZ2
    simp
  -- Part 2: Nonconstant directional derivative for every `h ≠ 0`:
  have hBilin : ∀ z h : Fin (2 * k) → ZMod 2,
      (innerProdZ2 k (z + h) + innerProdZ2 k z) + (innerProdZ2 k h + innerProdZ2 k 0) =
        ∑ i : Fin k,
          (z ⟨2 * i.val, by omega⟩ * h ⟨2 * i.val + 1, by omega⟩ +
            z ⟨2 * i.val + 1, by omega⟩ * h ⟨2 * i.val, by omega⟩) := by
    intro z h
    have h0 : innerProdZ2 k 0 = 0 := by simp [innerProdZ2]
    rw [h0, add_zero]
    unfold innerProdZ2
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    dsimp only [Pi.add_apply]
    have hExp (a b c d : ZMod 2) :
        (a + c) * (b + d) + a * b + c * d = a * d + b * c := by
      calc (a + c) * (b + d) + a * b + c * d
          = (a * d + b * c) + (a * b + a * b) + (c * d + c * d) := by ring
        _ = a * d + b * c := by
            rw [CharTwo.add_self_eq_zero, CharTwo.add_self_eq_zero, add_zero, add_zero]
    exact hExp _ _ _ _
  have hNonConst : ∀ h : Fin (2 * k) → ZMod 2, h ≠ 0 →
      ∃ z : Fin (2 * k) → ZMod 2,
        innerProdZ2 k (z + h) + innerProdZ2 k z ≠ innerProdZ2 k h + innerProdZ2 k 0 := by
    intro h hhNe
    have hEx : ∃ idx : Fin (2 * k), h idx ≠ 0 := by
      by_contra hAll0; push Not at hAll0; exact hhNe (funext hAll0)
    rcases hEx with ⟨idx, hIdxNe⟩
    have hIdx1 : h idx = 1 := by
      rcases SinkTwo.bit (h idx) with h0 | h1; exact False.elim (hIdxNe h0); exact h1
    let i₀ : Fin k := ⟨idx.val / 2, by have := idx.isLt; omega⟩
    let partner : Fin (2 * k) :=
      if idx.val % 2 = 0 then ⟨2 * i₀.val + 1, by omega⟩ else ⟨2 * i₀.val, by omega⟩
    refine ⟨basisZ2 (2 * k) partner, fun hEq => ?_⟩
    have hDiff0 : (innerProdZ2 k (basisZ2 (2 * k) partner + h) +
        innerProdZ2 k (basisZ2 (2 * k) partner)) + (innerProdZ2 k h + innerProdZ2 k 0) = 0 := by
      rw [hEq, CharTwo.add_self_eq_zero]
    rw [hBilin, Finset.sum_eq_single i₀] at hDiff0
    · by_cases hEven : idx.val % 2 = 0
      · have hIdxEq : (⟨2 * i₀.val, by omega⟩ : Fin (2 * k)) = idx :=
          Fin.ext (by dsimp [i₀]; omega)
        have hPartEq : partner = ⟨2 * i₀.val + 1, by omega⟩ := by simp [partner, hEven]
        have hNeSymm : idx ≠ ⟨2 * i₀.val + 1, by omega⟩ :=
          ne_of_apply_ne Fin.val (by dsimp [i₀]; omega)
        rw [hIdxEq, hIdx1] at hDiff0
        simp [basisZ2, hPartEq, hNeSymm] at hDiff0
      · have hIdxEq : (⟨2 * i₀.val + 1, by omega⟩ : Fin (2 * k)) = idx :=
          Fin.ext (by dsimp [i₀]; omega)
        have hPartEq : partner = ⟨2 * i₀.val, by omega⟩ := by simp [partner, hEven]
        have hNeSymm : idx ≠ ⟨2 * i₀.val, by omega⟩ :=
          ne_of_apply_ne Fin.val (by dsimp [i₀]; omega)
        rw [hIdxEq, hIdx1] at hDiff0
        simp [basisZ2, hPartEq, hNeSymm] at hDiff0
    · intro i _ hiNe
      have h1 : (⟨2 * i.val, by omega⟩ : Fin (2 * k)) ≠ partner := by
        by_cases hEven : idx.val % 2 = 0 <;>
          (simp only [partner, hEven, ↓reduceIte]; intro hE; apply hiNe; ext; have := congrArg Fin.val hE; dsimp at this; omega)
      have h2 : (⟨2 * i.val + 1, by omega⟩ : Fin (2 * k)) ≠ partner := by
        by_cases hEven : idx.val % 2 = 0 <;>
          (simp only [partner, hEven, ↓reduceIte]; intro hE; apply hiNe; ext; have := congrArg Fin.val hE; dsimp at this; omega)
      simp [basisZ2, h1, h2]
    · intro hAbs; exact False.elim (hAbs (Finset.mem_univ i₀))
  have hAper : Width.Aperiodic (innerProdZ2 k) := by
    intro h hPer
    by_contra hhNe
    obtain ⟨z, hzNe⟩ := hNonConst h hhNe
    apply hzNe
    have h0h : innerProdZ2 k h = innerProdZ2 k 0 := by
      have h0 := hPer 0
      rwa [zero_add] at h0
    rw [hPer z, h0h, CharTwo.add_self_eq_zero, CharTwo.add_self_eq_zero]
  exact ⟨⟨C_ip, hEvalIP⟩, hNonConst, hAper⟩

/-- **4.3 Cycle-7 Pure-Obelisk & `# governor` Master Synthesis Theorem**:
    Joins all four Cycle-7 pillars with `UnifiedComplexityDuality`:
    1. **Universal All-`(n, s, k)` Super-Symplectic Mod-8 Radical Detection & `resMul`**:
       `n + k ≤ 2 * s` on `SinkTwo.Dag n s` and `8 * r + 1 ≤ s` (`8 * r ≤ s_two` for 2-wire panels)
       on `hc4DirectSum r` for all `r ≥ 1` (strictly exceeding Cycle 6's `3 * r` quadratic bound).
    2. **Constructive Exceptional-Block Wire-Dependent Gate Elimination & Super-`n` `PanelCost.J 1`**:
       `n + 1 ≤ PanelCost.J 1 F_n` (`n ≥ 9`), `n + 7 ≤ PanelCost.J 1 F_n` (`n ≥ 11`), and general
       `n + (k - q) ≤ PanelCost.J 1 F_n` whenever `k^2 + 2 * q * k + q + 1 < 2 ^ q`.
    3. **`# governor` Shared-Tag Collision-Chromatic Equivalence & Reversible-Predictive Synthesis**:
       `obelisk_shared_tag_chromatic_iff`, `governor_reversible_predictive_synthesis_iff` (closing
       `governor` p. 219), `governor_six_charge_nonreversible_obstruction`, and `EvenDegGraph`
       complement-free self-calibration.
    4. **Dead-Routes C5 & C6 Kernel Certificates + `ClassP ≠ ClassNP` Complexity Duality Bridge**. -/
theorem cycle7_governor_obelisk_master_synthesis :
    -- (1) Multiplicative `Nine.Res` homomorphism & all-`r` `HC_4^{\oplus r}` super-symplectic bound
    (∀ {u v : ℤ} {p₁ h₁ p₂ h₂ : SinkTwo.K},
      Nine.Res u p₁ h₁ → Nine.Res v p₂ h₂ → Nine.Res (u * v) (p₁ + p₂) (h₁ + h₂)) ∧
    (∀ {r : ℕ}, 1 ≤ r → ∀ {s : ℕ} (D : SinkTwo.Dag (12 * r) s),
      (∀ x, dagEval D x = hc4DirectSum r x) → 8 * r + 1 ≤ s) ∧
    -- (2) Super-`n` `PanelCost.J 1` lower bounds (`n + 1` for `n ≥ 9`, `n + 7` for `n ≥ 11`)
    (∀ n : ℕ, 9 ≤ n → ∃ F_n : Perp.Question (PanelCost.Input n), n + 1 ≤ PanelCost.J 1 F_n) ∧
    (∀ n : ℕ, 11 ≤ n → ∃ F_n : Perp.Question (PanelCost.Input n), n + 7 ≤ PanelCost.J 1 F_n) ∧
    -- (3) `# governor` shared-tag chromatic equivalence & 6-charge non-reversible obstruction
    (∀ {ι α β T : Type} (f : ι → α → β) (tag : α → T),
      (∀ i : ι, ∃ dec : { p : β × T // ∃ x : α, (f i x, tag x) = p } → α,
        ∀ x : α, dec ⟨(f i x, tag x), x, rfl⟩ = x) ↔
      (∀ x y : α, CollisionEdge f x y → tag x ≠ tag y)) ∧
    (¬ ∃ (Q : Type) (_ : Fintype Q) (enc : Fin 6 × Fin 6 → Q)
        (step : Bool → Equiv.Perm Q) (out : Q → Bool),
        ∀ (x : Fin 6) (w : List Bool),
          out (w.foldl (fun q a => step a q) (enc (x, x))) =
            futureProfile sixChargeStep sixChargeAns x w) ∧
    -- (4) Dead-Routes C5 & C6 + `PanelCost.J 1` → `ClassP ≠ ClassNP` complexity duality
    (∀ m : ℕ, PanelCost.J 1 (tripleBlockFunc m) ≤ 2) ∧
    (∀ k : ℕ, Width.Aperiodic (innerProdZ2 k)) ∧
    (∀ {L : Perp.Question ObeliskStandardComplexity.BitString},
      L ∈ ObeliskStandardComplexity.ClassNP →
      ((∀ k C₀ : ℕ, ∃ N : ℕ,
          C₀ * (N + 1) ^ k < PanelCost.J 1 (ObeliskUnifiedComplexityDuality.sliceAt L N)) ∨
        ObeliskUnifiedComplexityDuality.toCoded L ∉ PolySignClass) →
      L ∉ ObeliskStandardComplexity.ClassPpoly ∧
      ObeliskStandardComplexity.ClassP ≠ ObeliskStandardComplexity.ClassNP) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro _ _ _ _ _ _ hu hv
    exact resMul hu hv
  · intro _ hr _ D hEv
    exact (hc4_direct_sum_mod8_bound hr).1 D hEv
  · exact superlinear_n_plus_1_7_27_panelCost_corollaries.1
  · exact superlinear_n_plus_1_7_27_panelCost_corollaries.2.1
  · intro _ _ _ _ f tag
    exact obelisk_shared_tag_chromatic_iff f tag
  · exact governor_six_charge_nonreversible_obstruction
  · intro m
    exact (dead_route_C5_two_gate_three_block_cube m).2.1
  · intro k
    exact (dead_route_C6_translation_pair_realization k).2.2
  · intro _ hLNP hHard
    have hB := ObeliskUnifiedComplexityDuality.bridge1a_superpoly_panelCost_separates_ClassP_ClassNP.2.2 hLNP hHard
    exact ⟨hB.1, hB.2.1⟩

end ObeliskPvsNP.Cycle7

/-! ## Complete `#print axioms` Kernel Audit (Standard Axioms Only) -/

#print axioms ObeliskPvsNP.Cycle7.resMul
#print axioms ObeliskPvsNP.Cycle7.universal_symplectic_isotropic_image_bound
#print axioms ObeliskPvsNP.Cycle7.universal_mod8_radical_detection_dag_bound
#print axioms ObeliskPvsNP.Cycle7.universal_two_wire_panel_to_dag_succ
#print axioms ObeliskPvsNP.Cycle7.hc4_direct_sum_mod8_bound
#print axioms ObeliskPvsNP.Cycle7.decider_to_xorAndDag
#print axioms ObeliskPvsNP.Cycle7.eliminateOneConjGate
#print axioms ObeliskPvsNP.Cycle7.xorAndDag_conj_direct_sum_elim
#print axioms ObeliskPvsNP.Cycle7.xorAndDag_strip_gate_constants
#print axioms ObeliskPvsNP.Cycle7.exists_leaf_function_exceeding_k_gates
#print axioms ObeliskPvsNP.Cycle7.superlinear_conj_direct_sum_panelCost_bound
#print axioms ObeliskPvsNP.Cycle7.superlinear_n_plus_1_7_27_panelCost_corollaries
#print axioms ObeliskPvsNP.Cycle7.obelisk_shared_tag_chromatic_iff
#print axioms ObeliskPvsNP.Cycle7.shared_tag_pairwise_merge_exponential_separation
#print axioms ObeliskPvsNP.Cycle7.governor_reversible_predictive_synthesis_iff
#print axioms ObeliskPvsNP.Cycle7.governor_six_charge_nonreversible_obstruction
#print axioms ObeliskPvsNP.Cycle7.governor_unique_factorization_calibration_iff
#print axioms ObeliskPvsNP.Cycle7.evenDeg_complement_free_self_calibration
#print axioms ObeliskPvsNP.Cycle7.dead_route_C5_two_gate_three_block_cube
#print axioms ObeliskPvsNP.Cycle7.dead_route_C6_translation_pair_realization
#print axioms ObeliskPvsNP.Cycle7.cycle7_governor_obelisk_master_synthesis
