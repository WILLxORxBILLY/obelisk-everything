import Mathlib.LinearAlgebra.Trace
import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.FieldTheory.Minpoly.Field
import Mathlib.Tactic
import Mathlib.Analysis.Matrix.Order

/-!
# Ghost parity is necessary

On a finite-dimensional complex space with an indefinite length `G`, let `A† = G⁻¹ Aᴴ G`, and let
`Prob A = Re tr(A† A)` (the generalised Born rule of Bateman and Turok, arXiv:2607.00096).

**Theorem** (`no_negative_probability_iff_ghost_parity`). Let `S` be a family of processes that contains
"do nothing" and is closed under sums, products, complex multiples and `†`. Then no process in `S` has
negative probability if and only if there is one ghost parity `κ` (`κ² = 1`, `G κ` positive definite)
such that every `A` in `S` is `B + C` with `B` commuting with `κ`, `tr(C†C) = 0` and `tr(B†C) = 0`.

Outline. (1) Null processes form a left ideal, and they kill every smallest invariant piece of the space
(`exists_pos_form`): otherwise a nonzero idempotent would have trace zero. (2) So every smallest piece
carries an ordinary positive length that the processes respect. (3) Split off one smallest piece `W` at a
time. If `G` is not zero on `W`, it is a real multiple of that positive length (`glue_nondeg`). If `G` is
zero on `W`, pair `W` with a null partner and let `κ` swap the two (`glue_null`). (4) Induct on the
dimension (`exists_good`).

Lean 4.36.0, Mathlib v4.36.0. Agent-written, 2026-12-26.
-/

open scoped ComplexConjugate
open Module

namespace GhostParity
universe u v

/-- A sesquilinear length: conjugate-linear on the left, linear on the right. -/
abbrev Form (V : Type*) [AddCommGroup V] [Module ℂ V] := V →ₗ⋆[ℂ] V →ₗ[ℂ] ℂ

section Forms
variable {V W : Type*} [AddCommGroup V] [Module ℂ V] [AddCommGroup W] [Module ℂ W]

def Herm (G : Form V) : Prop := ∀ x y, conj (G x y) = G y x
def Nondeg (G : Form V) : Prop := ∀ x, (∀ y, G x y = 0) → x = 0
def Pos (h : Form V) : Prop := ∀ x, x ≠ 0 → 0 < (h x x).re
def Semi (h : Form V) : Prop := ∀ x, 0 ≤ (h x x).re

theorem Pos.nondeg {h : Form V} (hp : Pos h) : Nondeg h := by
  intro x hx
  by_contra hne
  have := hp x hne
  rw [hx x] at this
  simp at this

theorem Herm.im_self {G : Form V} (hG : Herm G) (x : V) : (G x x).im = 0 := by
  have := congrArg Complex.im (hG x x)
  simp only [Complex.conj_im] at this
  linarith

/-- Cauchy–Schwarz, null case: a vector of length zero is silent to everything. -/
theorem null_silent {s : Form V} (hs : Herm s) (hp : Semi s) {x : V} (hx : (s x x).re = 0) (y : V) :
    s x y = 0 := by
  have hxx : s x x = 0 := Complex.ext hx (hs.im_self x)
  by_contra hne
  have hN : 0 < Complex.normSq (s x y) := Complex.normSq_pos.2 hne
  set r : ℝ := ((s y y).re + 1) / (2 * Complex.normSq (s x y)) with hr
  have key := hp (y - ((r : ℂ) * (s x y)) • x)
  have hyx : s y x = conj (s x y) := (hs x y).symm
  have e : s (y - ((r : ℂ) * (s x y)) • x) (y - ((r : ℂ) * (s x y)) • x)
      = s y y - 2 * r * Complex.normSq (s x y) := by
    simp only [map_sub, LinearMap.sub_apply, map_smulₛₗ, LinearMap.smul_apply, smul_eq_mul,
      hxx, hyx, map_mul, Complex.conj_ofReal, Complex.normSq_eq_conj_mul_self, RingHom.id_apply]
    ring
  rw [e] at key
  have : (s y y - 2 * r * Complex.normSq (s x y) : ℂ).re = (s y y).re - 2 * r * Complex.normSq (s x y) := by
    norm_cast
  rw [this, hr] at key
  have h2 : 2 * (((s y y).re + 1) / (2 * Complex.normSq (s x y))) * Complex.normSq (s x y) = (s y y).re + 1 := by
    field_simp
  linarith

/-- Every sesquilinear pairing is represented through a nondegenerate length. -/
theorem exists_rep [FiniteDimensional ℂ W] {h : Form W} (hn : Nondeg h) (K : V →ₗ⋆[ℂ] W →ₗ[ℂ] ℂ) :
    ∃ T : V →ₗ[ℂ] W, ∀ v w, h (T v) w = K v w := by
  have inj : ∀ x y : W, h x = h y → x = y := by
    intro x y hxy
    have := hn (x - y) (by intro z; simp [hxy])
    exact sub_eq_zero.1 this
  let f : W →ₗ[ℝ] (Dual ℂ W) :=
    { toFun := fun x => h x
      map_add' := fun x y => map_add h x y
      map_smul' := fun r x => by
        ext y
        have : (r • x : W) = (r : ℂ) • x := (Complex.coe_smul r x).symm
        change h (r • x) y = r • (h x y)
        rw [this, map_smulₛₗ, LinearMap.smul_apply, Complex.conj_ofReal, smul_eq_mul, Complex.real_smul] }
  have hfin : finrank ℝ W = finrank ℝ (Dual ℂ W) := by
    rw [finrank_real_of_complex, finrank_real_of_complex, Subspace.dual_finrank_eq]
  have : FiniteDimensional ℝ W := FiniteDimensional.complexToReal W
  have : FiniteDimensional ℝ (Dual ℂ W) := FiniteDimensional.complexToReal _
  have hsurj : Function.Surjective f :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hfin).1 (fun x y => inj x y)
  choose g hg using fun v => hsurj (K v)
  have hg' : ∀ v, h (g v) = K v := hg
  refine ⟨{ toFun := g, map_add' := ?_, map_smul' := ?_ }, fun v w => by
    have := hg' v; exact congrArg (fun t => t w) this⟩
  · intro x y; apply inj; rw [hg', map_add, map_add, hg', hg']
  · intro c x; apply inj; rw [hg', RingHom.id_apply, map_smulₛₗ, map_smulₛₗ, hg']

/-- Orthogonal correction inside a finite-dimensional subspace, for a semi-definite length. -/
theorem exists_correction {s : Form V} (hs : Herm s) (hp : Semi s) (S : Finset V) :
    ∀ a, ∃ b ∈ Submodule.span ℂ (S : Set V), ∀ c ∈ Submodule.span ℂ (S : Set V), s c (a - b) = 0 := by
  classical
  induction S using Finset.induction_on with
  | empty =>
    intro a; refine ⟨0, Submodule.zero_mem _, ?_⟩
    intro c hc; simp at hc; simp [hc]
  | insert x S _ ih =>
    intro a
    obtain ⟨bx, hbx, hx⟩ := ih x
    obtain ⟨ba, hba, ha⟩ := ih a
    have sub : Submodule.span ℂ (S : Set V) ≤ Submodule.span ℂ ((insert x S : Finset V) : Set V) :=
      Submodule.span_mono (by simp)
    have hxm : x ∈ Submodule.span ℂ ((insert x S : Finset V) : Set V) := Submodule.subset_span (by simp)
    set x' := x - bx
    set a' := a - ba
    have hx'm : x' ∈ Submodule.span ℂ ((insert x S : Finset V) : Set V) := Submodule.sub_mem _ hxm (sub hbx)
    set t : ℂ := if (s x' x').re = 0 then 0 else s x' a' / s x' x'
    have ht : s x' (a' - t • x') = 0 := by
      by_cases h0 : (s x' x').re = 0
      · exact null_silent hs hp h0 _
      · have hne : s x' x' ≠ 0 := fun e => h0 (by rw [e]; rfl)
        simp only [t, h0, ite_false, map_sub, map_smul, smul_eq_mul]
        field_simp; ring
    refine ⟨ba + t • x', Submodule.add_mem _ (sub hba) (Submodule.smul_mem _ _ hx'm), ?_⟩
    intro c hc
    have e : a - (ba + t • x') = a' - t • x' := by simp only [a']; abel
    rw [e]
    rw [Finset.coe_insert, Submodule.mem_span_insert] at hc
    obtain ⟨k, z, hz, rfl⟩ := hc
    have hz' : z + k • bx ∈ Submodule.span ℂ (S : Set V) := Submodule.add_mem _ hz (Submodule.smul_mem _ _ hbx)
    have e2 : k • x + z = k • x' + (z + k • bx) := by simp only [x', smul_sub]; abel
    have h3 : s (z + k • bx) (a' - t • x') = 0 := by
      rw [map_sub, map_smul, ha _ hz', hx _ hz']; simp
    rw [e2, map_add, LinearMap.add_apply, h3, map_smulₛₗ, LinearMap.smul_apply, ht]; simp
end Forms

/-! ### A non-nilpotent element has a nonzero idempotent multiple -/
theorem exists_idempotent {A : Type*} [Ring A] [Algebra ℂ A] [FiniteDimensional ℂ A] (x : A)
    (hx : ¬ IsNilpotent x) : ∃ c : A, (c * x) * (c * x) = c * x ∧ c * x ≠ 0 := by
  open Polynomial in
  have hint : IsIntegral ℂ x := IsIntegral.of_finite ℂ x
  have hm : minpoly ℂ x ≠ 0 := minpoly.ne_zero hint
  obtain ⟨g, hg, hnd⟩ := Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd (minpoly ℂ x) hm 0
  set k := Polynomial.rootMultiplicity 0 (minpoly ℂ x)
  simp only [map_zero, sub_zero] at hg hnd
  have hcop : IsCoprime (Polynomial.X ^ (k+1) : Polynomial ℂ) g :=
    ((Polynomial.irreducible_X.coprime_iff_not_dvd).2 hnd).pow_left
  obtain ⟨p, q, hpq⟩ := hcop
  have hzero : ∀ r : Polynomial ℂ, Polynomial.aeval x (r * (Polynomial.X ^ k * g)) = 0 := by
    intro r; rw [← hg, map_mul, minpoly.aeval, mul_zero]
  have hef : Polynomial.aeval x (p * Polynomial.X^(k+1)) * Polynomial.aeval x (q * g) = 0 := by
    rw [← map_mul, show p * Polynomial.X^(k+1) * (q*g) = (p*q*Polynomial.X) * (Polynomial.X^k*g) by ring]
    exact hzero _
  have hsum : Polynomial.aeval x (p * Polynomial.X^(k+1)) + Polynomial.aeval x (q * g) = 1 := by
    rw [← map_add, hpq, map_one]
  have hform : Polynomial.aeval x (p * Polynomial.X^(k+1)) = Polynomial.aeval x (p * Polynomial.X^k) * x := by
    rw [show p * Polynomial.X^(k+1) = (p * Polynomial.X^k) * Polynomial.X by ring, map_mul (Polynomial.aeval x) (p * Polynomial.X^k), Polynomial.aeval_X]
  refine ⟨Polynomial.aeval x (p * Polynomial.X^k), ?_, ?_⟩
  · rw [← hform]
    set e := Polynomial.aeval x (p * Polynomial.X^(k+1))
    set f := Polynomial.aeval x (q * g)
    calc e * e = e * (e + f) := by rw [mul_add, hef, add_zero]
      _ = e := by rw [hsum, mul_one]
  · rw [← hform]
    intro h0
    apply hx
    refine ⟨k+1, ?_⟩
    rw [h0, zero_add] at hsum
    calc x^(k+1) = x^(k+1) * Polynomial.aeval x (q*g) := by rw [hsum, mul_one]
      _ = Polynomial.aeval x ((Polynomial.X * q) * (Polynomial.X^k * g)) := by
          rw [show (Polynomial.X * q) * (Polynomial.X^k * g) = Polynomial.X^(k+1) * (q*g) by ring, map_mul (Polynomial.aeval x) (Polynomial.X^(k+1)), map_pow, Polynomial.aeval_X]
      _ = 0 := hzero _
end GhostParity

open scoped ComplexConjugate
open Module
namespace GhostParity
universe u v

/-! ### Representations and the positive form on a smallest invariant piece -/
section Rep
variable {A : Type v} [Ring A] [Algebra ℂ A] [StarRing A] [StarModule ℂ A]

/-- The abstract data taken from "no process has negative probability". -/
structure PosTrace (τ : A →ₗ[ℂ] ℂ) : Prop where
  star_eq : ∀ a, τ (star a) = conj (τ a)
  pos : ∀ a, 0 ≤ (τ (star a * a)).re
  idem : ∀ e, e * e = e → τ e = 0 → e = 0

/-- `s(a,b) = τ(a† b)`. -/
noncomputable def sform (τ : A →ₗ[ℂ] ℂ) : Form A :=
  LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun a b => τ (star a * b))
    (by intro a a' b; simp [add_mul]) (by intro c a b; simp [star_smul])
    (by intro a b b'; simp [mul_add]) (by intro c a b; simp)

@[simp] theorem sform_apply (τ : A →ₗ[ℂ] ℂ) (a b : A) : sform τ a b = τ (star a * b) := rfl

variable {τ : A →ₗ[ℂ] ℂ}
theorem PosTrace.herm (h : PosTrace τ) : Herm (sform τ) := by
  intro a b; simp only [sform_apply]; rw [← h.star_eq]; simp
theorem PosTrace.semi (h : PosTrace τ) : Semi (sform τ) := fun a => h.pos a

variable {V : Type u} [AddCommGroup V] [Module ℂ V]

/-- `W` is nonzero, invariant, and has no smaller nonzero invariant part. -/
structure Minimal (π : A →ₗ[ℂ] End ℂ V) (W : Submodule ℂ V) : Prop where
  ne : W ≠ ⊥
  inv : ∀ a, ∀ w ∈ W, π a w ∈ W
  min : ∀ U ≤ W, (∀ a, ∀ w ∈ U, π a w ∈ U) → U ≠ ⊥ → U = W

omit [StarRing A] [StarModule ℂ A] in
theorem exists_minimal [FiniteDimensional ℂ V] (π : A →ₗ[ℂ] End ℂ V) (hV : ∃ x : V, x ≠ 0) :
    ∃ W, Minimal π W := by
  classical
  let P : ℕ → Prop := fun n => ∃ W : Submodule ℂ V, W ≠ ⊥ ∧ (∀ a, ∀ w ∈ W, π a w ∈ W) ∧ finrank ℂ W = n
  have hP : ∃ n, P n := ⟨_, ⊤, by
    obtain ⟨x, hx⟩ := hV
    intro h; exact hx (by have : x ∈ (⊤ : Submodule ℂ V) := trivial; rw [h] at this; simpa using this),
    fun _ _ _ => trivial, rfl⟩
  obtain ⟨W, h1, h2, h3⟩ := Nat.find_spec hP
  refine ⟨W, h1, h2, fun U hU hinv hne => ?_⟩
  refine Submodule.eq_of_le_of_finrank_le hU ?_
  rw [h3]; exact Nat.find_min' hP ⟨U, hne, hinv, rfl⟩

/-- **Positive form lemma.** On a smallest invariant piece the processes keep some ordinary
(positive) length. -/
theorem exists_pos_form [FiniteDimensional ℂ A] (hτ : PosTrace τ) (π : A →ₗ[ℂ] End ℂ V)
    (h1 : π 1 = 1) (hm : ∀ a b, π (a * b) = π a * π b) {W : Submodule ℂ V} (hW : Minimal π W) :
    ∃ h : Form W, Herm h ∧ Pos h ∧
      ∀ a (x y : W), h ⟨π (star a) x, hW.inv _ _ x.2⟩ y = h x ⟨π a y, hW.inv _ _ y.2⟩ := by
  classical
  obtain ⟨w0, hw0, hne⟩ := (Submodule.ne_bot_iff W).1 hW.ne
  set s := sform τ with hs
  have sH : Herm s := hτ.herm
  have sP : Semi s := hτ.semi
  have right0 : ∀ {x : A}, (s x x).re = 0 → ∀ y, s y x = 0 := by
    intro x hx y; rw [← sH x y, null_silent sH sP hx y, map_zero]
  -- null processes form a left ideal
  have left : ∀ {x : A}, (s x x).re = 0 → ∀ c, (s (c * x) (c * x)).re = 0 := by
    intro x hx c
    have : s (c * x) (c * x) = s x (star c * c * x) := by simp [hs, mul_assoc]
    rw [this, null_silent sH sP hx]; rfl
  -- and they kill w0
  have kill : ∀ x : A, (s x x).re = 0 → π x w0 = 0 := by
    intro x hx
    by_contra hxw
    let φx : A →ₗ[ℂ] V := (LinearMap.applyₗ (R := ℂ) w0) ∘ₗ π ∘ₗ (LinearMap.mulRight ℂ x)
    have hφ : ∀ c, φx c = π (c * x) w0 := fun c => rfl
    have hr : LinearMap.range φx = W := by
      apply hW.min
      · rintro _ ⟨c, rfl⟩; rw [hφ]; exact hW.inv _ _ hw0
      · rintro a _ ⟨c, rfl⟩
        exact ⟨a * c, by rw [hφ, hφ, mul_assoc, hm a (c*x)]; rfl⟩
      · rw [Submodule.ne_bot_iff]
        exact ⟨π x w0, ⟨1, by rw [hφ, one_mul]⟩, hxw⟩
    obtain ⟨c, hc⟩ : w0 ∈ LinearMap.range φx := hr ▸ hw0
    rw [hφ] at hc
    set z := c * x
    have hz : (s z z).re = 0 := left hx c
    have hnil : IsNilpotent z := by
      by_contra hn
      obtain ⟨d, hd, hd0⟩ := exists_idempotent z hn
      apply hd0; apply hτ.idem _ hd
      have := right0 (left hz d) 1
      simpa [hs] using this
    obtain ⟨n, hn⟩ := hnil
    have hpow : ∀ m : ℕ, π (z ^ m) w0 = w0 := by
      intro m; induction m with
      | zero => rw [pow_zero, h1]; rfl
      | succ m ih => rw [pow_succ, hm]; change π (z^m) (π z w0) = w0; rw [hc, ih]
    apply hne; rw [← hpow n, hn, map_zero, LinearMap.zero_apply]
  -- the orbit map
  let φ : A →ₗ[ℂ] V := (LinearMap.applyₗ (R := ℂ) w0) ∘ₗ π
  have hφ : ∀ a, φ a = π a w0 := fun a => rfl
  have hrange : LinearMap.range φ = W := by
    apply hW.min
    · rintro _ ⟨c, rfl⟩; exact hW.inv _ _ hw0
    · rintro a _ ⟨c, rfl⟩; exact ⟨a * c, by rw [hφ, hφ, hm]; rfl⟩
    · rw [Submodule.ne_bot_iff]; exact ⟨w0, ⟨1, by rw [hφ, h1]; rfl⟩, hne⟩
  set I := LinearMap.ker φ
  let Q : Submodule ℂ A :=
    { carrier := {a | ∀ c ∈ I, s c a = 0}
      add_mem' := by intro a b ha hb c hc; rw [map_add, ha c hc, hb c hc, add_zero]
      zero_mem' := by intro c _; exact map_zero _
      smul_mem' := by intro k a ha c hc; rw [map_smul, ha c hc, smul_zero] }
  have hQ : ∀ a, a ∈ Q ↔ ∀ c ∈ I, s c a = 0 := fun a => Iff.rfl
  obtain ⟨S, hS⟩ := (IsNoetherian.noetherian I : I.FG)
  let ψ : Q →ₗ[ℂ] W := LinearMap.codRestrict W (φ ∘ₗ Q.subtype) (by
    intro a; rw [← hrange]; exact ⟨a.1, rfl⟩)
  have hψ : ∀ a, ((ψ a : W) : V) = π a.1 w0 := fun a => rfl
  have hsurj : LinearMap.range ψ = ⊤ := by
    rw [LinearMap.range_eq_top]
    intro w
    obtain ⟨a, ha⟩ : (w : V) ∈ LinearMap.range φ := hrange ▸ w.2
    obtain ⟨b, hb, hb'⟩ := exists_correction sH sP S a
    rw [hS] at hb hb'
    refine ⟨⟨a - b, hb'⟩, Subtype.ext ?_⟩
    have hb0 : φ b = 0 := hb
    change φ (a - b) = w
    rw [map_sub, hb0, sub_zero, ha]
  obtain ⟨g, hg⟩ := LinearMap.exists_rightInverse_of_surjective ψ hsurj
  have hgw : ∀ w : W, π (g w).1 w0 = w := by
    intro w
    have := congrArg (fun f => ((f w : W) : V)) hg
    exact this
  have hQleft : ∀ a q, q ∈ Q → a * q ∈ Q := by
    intro a q hq c hc
    have hc' : star a * c ∈ I := by
      change π (star a * c) w0 = 0
      have : π c w0 = 0 := hc
      rw [hm]; change π (star a) (π c w0) = 0; rw [this, map_zero]
    have := (hQ q).1 hq _ hc'
    simpa [hs, mul_assoc] using this
  -- an element of Q that kills w0 is null
  have nullQ : ∀ d, d ∈ Q → π d w0 = 0 → (s d d).re = 0 := by
    intro d hd hd0; rw [(hQ d).1 hd d hd0]; rfl
  let h : Form W := LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun x y => s (g x).1 (g y).1)
    (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp)
  have hh : ∀ x y, h x y = s (g x).1 (g y).1 := fun _ _ => rfl
  refine ⟨h, fun x y => sH _ _, ?_, ?_⟩
  · intro x hx
    refine lt_of_le_of_ne (sP _) (fun e => hx ?_)
    have := kill _ e.symm
    rw [hgw] at this
    exact Subtype.ext this
  · intro a x y
    have diff : ∀ (b : A) (w : W), (s ((g ⟨π b w, hW.inv _ _ w.2⟩).1 - b * (g w).1)
        ((g ⟨π b w, hW.inv _ _ w.2⟩).1 - b * (g w).1)).re = 0 := by
      intro b w
      apply nullQ _ (Q.sub_mem (g _).2 (hQleft b _ (g w).2))
      rw [map_sub, LinearMap.sub_apply, hgw, hm]
      change π b w - π b (π (g w).1 w0) = 0
      rw [hgw, sub_self]
    have e1 := null_silent sH sP (diff (star a) x) (g y).1
    have e2 := right0 (diff a y) (g x).1
    rw [map_sub, LinearMap.sub_apply, sub_eq_zero] at e1
    rw [map_sub, sub_eq_zero] at e2
    rw [hh, hh, e1, e2]
    simp [hs, mul_assoc]
end Rep
end GhostParity

open scoped ComplexConjugate
open Module
namespace GhostParity
universe u v

section Main
variable {A : Type v} [Ring A] [Algebra ℂ A] [StarRing A] [StarModule ℂ A]

/-- What is to be built on `V`: a ghost parity `κ` and, for every process `a`, a part `β a` that
commutes with `κ` and has all the traces that `π a` has. -/
def Good {V : Type u} [AddCommGroup V] [Module ℂ V] (π : A →ₗ[ℂ] End ℂ V) (G : Form V) : Prop :=
  ∃ (κ : End ℂ V) (β : A → End ℂ V),
    κ * κ = 1 ∧ (∀ x y, G (κ x) y = G x (κ y)) ∧ (∀ x, x ≠ 0 → 0 < (G (κ x) x).re) ∧
    (∀ a, κ * β a = β a * κ) ∧ (∀ a x y, G (β (star a) x) y = G x (β a y)) ∧
    (∀ a b, LinearMap.trace ℂ V (β a * π b) = LinearMap.trace ℂ V (π a * π b)) ∧
    (∀ a b, LinearMap.trace ℂ V (β a * β b) = LinearMap.trace ℂ V (π a * π b))

section Glue
variable {V W M : Type u} [AddCommGroup V] [Module ℂ V] [AddCommGroup W] [Module ℂ W]
  [AddCommGroup M] [Module ℂ M]

/-- Compression of a linear family to a piece. -/
def compress (π : A →ₗ[ℂ] End ℂ V) (ι : M →ₗ[ℂ] V) (ρ : V →ₗ[ℂ] M) : A →ₗ[ℂ] End ℂ M where
  toFun a := ρ ∘ₗ π a ∘ₗ ι
  map_add' a b := by ext; simp
  map_smul' c a := by ext; simp

/-- The length of `V` seen on a piece. -/
def pull (G : Form V) (ι : M →ₗ[ℂ] V) : Form M :=
  LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun x y => G (ι x) (ι y))
    (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp)

@[simp] theorem pull_apply (G : Form V) (ι : M →ₗ[ℂ] V) (x y : M) : pull G ι x y = G (ι x) (ι y) := rfl

omit [StarRing A] [StarModule ℂ A] in
@[simp] theorem compress_apply (π : A →ₗ[ℂ] End ℂ V) (ι : M →ₗ[ℂ] V) (ρ : V →ₗ[ℂ] M) (a : A) (m : M) :
    compress π ι ρ a m = ρ (π a (ι m)) := rfl

theorem tr_cyc [FiniteDimensional ℂ V] [FiniteDimensional ℂ W] (f : V →ₗ[ℂ] W) (g : W →ₗ[ℂ] V) :
    LinearMap.trace ℂ V (g ∘ₗ f) = LinearMap.trace ℂ W (f ∘ₗ g) := LinearMap.trace_comp_comm' f g

omit [StarModule ℂ A] in
/-- **Step 1.** The smallest piece `W` has nonzero length: split it off. -/
theorem glue_nondeg [FiniteDimensional ℂ V] [FiniteDimensional ℂ W] [FiniteDimensional ℂ M]
    (π : A →ₗ[ℂ] End ℂ V) (G : Form V) (σ : A → End ℂ W) (h : Form W) (hp : Pos h)
    (hσ : ∀ a x y, h (σ (star a) x) y = h x (σ a y))
    (i : W →ₗ[ℂ] V) (i' : V →ₗ[ℂ] W) (ι : M →ₗ[ℂ] V) (ρ : V →ₗ[ℂ] M)
    (ii : ∀ w, i' (i w) = w) (iι : ∀ m, i' (ι m) = 0) (ρi : ∀ w, ρ (i w) = 0) (ρι : ∀ m, ρ (ι m) = m)
    (one : ∀ v, i (i' v) + ι (ρ v) = v)
    (πi : ∀ a w, π a (i w) = i (σ a w)) (πι : ∀ a m, i' (π a (ι m)) = 0)
    (r : ℝ) (hr : r ≠ 0) (Gi : ∀ x y, G (i x) (i y) = r * h x y)
    (Giι : ∀ w m, G (i w) (ι m) = 0) (Gιi : ∀ w m, G (ι m) (i w) = 0)
    (IH : Good (compress π ι ρ) (pull G ι)) : Good π G := by
  obtain ⟨κ, β, k2, ksa, kpos, kcomm, badj, t1, t2⟩ := IH
  have ksa' : ∀ x y, G (ι (κ x)) (ι y) = G (ι x) (ι (κ y)) := ksa
  have kpos' : ∀ x, x ≠ 0 → 0 < (G (ι (κ x)) (ι x)).re := kpos
  have badj' : ∀ a x y, G (ι (β (star a) x)) (ι y) = G (ι x) (ι (β a y)) := badj
  have k2' : ∀ m, κ (κ m) = m := fun m => congrArg (fun f => f m) k2
  have kc' : ∀ a m, κ (β a m) = β a (κ m) := fun a m => congrArg (fun f => f m) (kcomm a)
  let e : ℝ := if 0 < r then 1 else -1
  have he : e * e = 1 := by simp only [e]; split_ifs <;> norm_num
  have her : 0 < e * r := by
    simp only [e]; split_ifs with h0
    · simpa using h0
    · have : r < 0 := lt_of_le_of_ne (not_lt.1 h0) hr
      linarith
  have heC : (e : ℂ) * e = 1 := by exact_mod_cast he
  let K : End ℂ V := (e : ℂ) • (i ∘ₗ i') + ι ∘ₗ κ ∘ₗ ρ
  let Bb : A → End ℂ V := fun a => i ∘ₗ σ a ∘ₗ i' + ι ∘ₗ β a ∘ₗ ρ
  have dec : ∀ v, ∃ w m, v = i w + ι m := fun v => ⟨_, _, (one v).symm⟩
  have Kv : ∀ w m, K (i w + ι m) = i ((e : ℂ) • w) + ι (κ m) := by
    intro w m; simp [K, ii, iι, ρi, ρι]
  have Bv : ∀ a w m, Bb a (i w + ι m) = i (σ a w) + ι (β a m) := by
    intro a w m; simp [Bb, ii, iι, ρi, ρι]
  have Gv : ∀ w m w' m', G (i w + ι m) (i w' + ι m') = r * h w w' + G (ι m) (ι m') := by
    intro w m w' m'; simp [Gi, Giι, Gιi]
  refine ⟨K, Bb, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext v; obtain ⟨w, m, rfl⟩ := dec v
    change K (K _) = _
    rw [Kv, Kv, smul_smul, heC, one_smul, k2']; rfl
  · intro x y; obtain ⟨w, m, rfl⟩ := dec x; obtain ⟨w', m', rfl⟩ := dec y
    rw [Kv, Kv, Gv, Gv, ksa', map_smulₛₗ, LinearMap.smul_apply, map_smul, Complex.conj_ofReal]
  · intro x hx; obtain ⟨w, m, rfl⟩ := dec x
    rw [Kv, Gv]
    have e1 : ((r : ℂ) * h ((e : ℂ) • w) w).re = (e * r) * (h w w).re := by
      rw [map_smulₛₗ, LinearMap.smul_apply, Complex.conj_ofReal, smul_eq_mul, ← mul_assoc, ← Complex.ofReal_mul,
        Complex.re_ofReal_mul]; ring
    rw [Complex.add_re, e1]
    by_cases hw : w = 0
    · subst hw
      have hm : m ≠ 0 := by rintro rfl; simp at hx
      simpa using kpos' m hm
    · have a1 := mul_pos her (hp w hw)
      by_cases hm : m = 0
      · subst hm; simpa using a1
      · exact add_pos a1 (kpos' m hm)
  · intro a; ext v; obtain ⟨w, m, rfl⟩ := dec v
    change K (Bb a _) = Bb a (K _)
    rw [Bv, Kv, Kv, Bv, kc', (σ a).map_smul]
  · intro a x y; obtain ⟨w, m, rfl⟩ := dec x; obtain ⟨w', m', rfl⟩ := dec y
    rw [Bv, Bv, Gv, Gv, hσ, badj']
  all_goals intro a b
  · have L : Bb a * π b = i ∘ₗ (σ a ∘ₗ i' ∘ₗ π b) + ι ∘ₗ (β a ∘ₗ ρ ∘ₗ π b) := by ext v; simp [Bb]
    have R : π a * π b = i ∘ₗ (i' ∘ₗ π a ∘ₗ π b) + ι ∘ₗ (ρ ∘ₗ π a ∘ₗ π b) := by
      ext v; exact (one (π a (π b v))).symm
    rw [L, R, map_add, map_add, tr_cyc, tr_cyc _ ι, tr_cyc _ i, tr_cyc _ ι]
    congr 1
    · congr 1; ext w; simp [πi, ii]
    · have := t1 a b
      calc _ = LinearMap.trace ℂ M (β a * compress π ι ρ b) := by congr 1
        _ = _ := this
        _ = _ := by
          congr 1; ext m
          change ρ (π a (ι (ρ (π b (ι m))))) = ρ (π a (π b (ι m)))
          conv_rhs => rw [← one (π b (ι m)), πι, map_zero, zero_add]
  · have L : Bb a * Bb b = i ∘ₗ (σ a ∘ₗ σ b ∘ₗ i') + ι ∘ₗ (β a ∘ₗ β b ∘ₗ ρ) := by
      ext v; simp [Bb, ii, iι, ρi, ρι]
    have R : π a * π b = i ∘ₗ (i' ∘ₗ π a ∘ₗ π b) + ι ∘ₗ (ρ ∘ₗ π a ∘ₗ π b) := by
      ext v; exact (one (π a (π b v))).symm
    rw [L, R, map_add, map_add, tr_cyc, tr_cyc _ ι, tr_cyc _ i, tr_cyc _ ι]
    congr 1
    · congr 1; ext w; simp [πi, ii]
    · have := t2 a b
      calc _ = LinearMap.trace ℂ M (β a * β b) := by congr 1; ext m; simp [ρι]
        _ = _ := this
        _ = _ := by
          congr 1; ext m
          change ρ (π a (ι (ρ (π b (ι m))))) = ρ (π a (π b (ι m)))
          conv_rhs => rw [← one (π b (ι m)), πι, map_zero, zero_add]

omit [StarModule ℂ A] in
/-- **Step 2.** The smallest piece `W` is null: split it off together with a null partner `j W`. -/
theorem glue_null [FiniteDimensional ℂ V] [FiniteDimensional ℂ W] [FiniteDimensional ℂ M]
    (π : A →ₗ[ℂ] End ℂ V) (G : Form V) (σ : A → End ℂ W) (h : Form W) (hp : Pos h)
    (hσ : ∀ a x y, h (σ (star a) x) y = h x (σ a y))
    (i j : W →ₗ[ℂ] V) (i' j' : V →ₗ[ℂ] W) (ι : M →ₗ[ℂ] V) (ρ : V →ₗ[ℂ] M)
    (ii : ∀ w, i' (i w) = w) (ij : ∀ w, i' (j w) = 0) (iι : ∀ m, i' (ι m) = 0)
    (ji : ∀ w, j' (i w) = 0) (jj : ∀ w, j' (j w) = w) (jι : ∀ m, j' (ι m) = 0)
    (ρi : ∀ w, ρ (i w) = 0) (ρj : ∀ w, ρ (j w) = 0) (ρι : ∀ m, ρ (ι m) = m)
    (one : ∀ v, i (i' v) + j (j' v) + ι (ρ v) = v)
    (πi : ∀ a w, π a (i w) = i (σ a w)) (πι : ∀ a m, j' (π a (ι m)) = 0)
    (πj : ∀ a w, j' (π a (j w)) = σ a w)
    (Gii : ∀ x y, G (i x) (i y) = 0) (Gjj : ∀ x y, G (j x) (j y) = 0)
    (Gij : ∀ x y, G (i x) (j y) = h x y) (Gji : ∀ x y, G (j x) (i y) = h x y)
    (Giι : ∀ w m, G (i w) (ι m) = 0) (Gιi : ∀ w m, G (ι m) (i w) = 0)
    (Gjι : ∀ w m, G (j w) (ι m) = 0) (Gιj : ∀ w m, G (ι m) (j w) = 0)
    (IH : Good (compress π ι ρ) (pull G ι)) : Good π G := by
  obtain ⟨κ, β, k2, ksa, kpos, kcomm, badj, t1, t2⟩ := IH
  have ksa' : ∀ x y, G (ι (κ x)) (ι y) = G (ι x) (ι (κ y)) := ksa
  have kpos' : ∀ x, x ≠ 0 → 0 < (G (ι (κ x)) (ι x)).re := kpos
  have badj' : ∀ a x y, G (ι (β (star a) x)) (ι y) = G (ι x) (ι (β a y)) := badj
  have k2' : ∀ m, κ (κ m) = m := fun m => congrArg (fun f => f m) k2
  have kc' : ∀ a m, κ (β a m) = β a (κ m) := fun a m => congrArg (fun f => f m) (kcomm a)
  let K : End ℂ V := j ∘ₗ i' + i ∘ₗ j' + ι ∘ₗ κ ∘ₗ ρ
  let Bb : A → End ℂ V := fun a => i ∘ₗ σ a ∘ₗ i' + j ∘ₗ σ a ∘ₗ j' + ι ∘ₗ β a ∘ₗ ρ
  have dec : ∀ v, ∃ w u m, v = i w + j u + ι m := fun v => ⟨_, _, _, (one v).symm⟩
  have Kv : ∀ w u m, K (i w + j u + ι m) = i u + j w + ι (κ m) := by
    intro w u m; simp [K, ii, ij, iι, ji, jj, jι, ρi, ρj, ρι, add_comm]
  have Bv : ∀ a w u m, Bb a (i w + j u + ι m) = i (σ a w) + j (σ a u) + ι (β a m) := by
    intro a w u m; simp [Bb, ii, ij, iι, ji, jj, jι, ρi, ρj, ρι]
  have Gv : ∀ w u m w' u' m', G (i w + j u + ι m) (i w' + j u' + ι m') = h w u' + h u w' + G (ι m) (ι m') := by
    intro w u m w' u' m'
    simp [Gii, Gjj, Gij, Gji, Giι, Gιi, Gjι, Gιj]
  refine ⟨K, Bb, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext v; obtain ⟨w, u, m, rfl⟩ := dec v
    change K (K _) = _
    rw [Kv, Kv, k2']; rfl
  · intro x y; obtain ⟨w, u, m, rfl⟩ := dec x; obtain ⟨w', u', m', rfl⟩ := dec y
    rw [Kv, Kv, Gv, Gv, ksa']; ring
  · intro x hx; obtain ⟨w, u, m, rfl⟩ := dec x
    rw [Kv, Gv, Complex.add_re, Complex.add_re]
    have nn : ∀ z : W, 0 ≤ (h z z).re := fun z => by
      by_cases hz : z = 0
      · subst hz; simp
      · exact (hp z hz).le
    have nm : 0 ≤ (G (ι (κ m)) (ι m)).re := by
      by_cases hz : m = 0
      · subst hz; simp
      · exact (kpos' m hz).le
    by_cases hw : w = 0
    · by_cases hu : u = 0
      · subst hw; subst hu
        have hm : m ≠ 0 := by rintro rfl; simp at hx
        have := kpos' m hm; have := nn 0; linarith
      · have := hp u hu; have := nn w; linarith
    · have := hp w hw; have := nn u; linarith
  · intro a; ext v; obtain ⟨w, u, m, rfl⟩ := dec v
    change K (Bb a _) = Bb a (K _)
    rw [Bv, Kv, Kv, Bv, kc']
  · intro a x y; obtain ⟨w, u, m, rfl⟩ := dec x; obtain ⟨w', u', m', rfl⟩ := dec y
    rw [Bv, Bv, Gv, Gv, hσ, hσ, badj']
  all_goals intro a b
  all_goals
    have R : π a * π b = i ∘ₗ (i' ∘ₗ π a ∘ₗ π b) + j ∘ₗ (j' ∘ₗ π a ∘ₗ π b) + ι ∘ₗ (ρ ∘ₗ π a ∘ₗ π b) := by
      ext v; exact (one (π a (π b v))).symm
    have c1 : LinearMap.trace ℂ W ((i' ∘ₗ π a ∘ₗ π b) ∘ₗ i) = LinearMap.trace ℂ W (σ a * σ b) := by
      congr 1; ext w; simp [πi, ii]
    have c2 : LinearMap.trace ℂ W ((j' ∘ₗ π a ∘ₗ π b) ∘ₗ j) = LinearMap.trace ℂ W (σ a * σ b) := by
      congr 1; ext w
      change j' (π a (π b (j w))) = σ a (σ b w)
      rw [← one (π b (j w)), map_add, map_add, map_add, map_add, πi, ji, πι, πj, πj]; simp
    have c3 : LinearMap.trace ℂ M ((ρ ∘ₗ π a ∘ₗ π b) ∘ₗ ι)
        = LinearMap.trace ℂ M (compress π ι ρ a * compress π ι ρ b) := by
      congr 1; ext m
      change ρ (π a (π b (ι m))) = ρ (π a (ι (ρ (π b (ι m)))))
      conv_lhs => rw [← one (π b (ι m)), πι, map_zero, add_zero, map_add, πi, map_add, ρi, zero_add]
    rw [R, map_add, map_add, tr_cyc _ i, tr_cyc _ j, tr_cyc _ ι, c1, c2, c3]
  · have L : Bb a * π b = i ∘ₗ (σ a ∘ₗ i' ∘ₗ π b) + j ∘ₗ (σ a ∘ₗ j' ∘ₗ π b) + ι ∘ₗ (β a ∘ₗ ρ ∘ₗ π b) := by
      ext v; simp [Bb]
    rw [L, map_add, map_add, tr_cyc _ i, tr_cyc _ j, tr_cyc _ ι, ← t1 a b]
    refine congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg _ ?_) (congrArg _ ?_)) rfl
    · ext w; simp [πi, ii]
    · ext w; simp [πj]
  · have L : Bb a * Bb b = i ∘ₗ (σ a ∘ₗ σ b ∘ₗ i') + j ∘ₗ (σ a ∘ₗ σ b ∘ₗ j') + ι ∘ₗ (β a ∘ₗ β b ∘ₗ ρ) := by
      ext v; simp [Bb, ii, ij, iι, ji, jj, jι, ρi, ρj, ρι]
    rw [L, map_add, map_add, tr_cyc _ i, tr_cyc _ j, tr_cyc _ ι, ← t2 a b]
    refine congrArg₂ (· + ·) (congrArg₂ (· + ·) (congrArg _ ?_) (congrArg _ ?_)) (congrArg _ ?_)
    · ext w; simp [ii]
    · ext w; simp [jj]
    · ext m; simp [ρι]
end Glue
end Main
end GhostParity

open scoped ComplexConjugate
open Module
namespace GhostParity
universe u v
section Main
variable {A : Type v} [Ring A] [Algebra ℂ A] [StarRing A] [StarModule ℂ A] [FiniteDimensional ℂ A]
variable {τ : A →ₗ[ℂ] ℂ}

theorem exists_good (hτ : PosTrace τ) : ∀ (n : ℕ) {V : Type u} [AddCommGroup V] [Module ℂ V]
    [FiniteDimensional ℂ V] (π : A →ₗ[ℂ] End ℂ V) (_ : π 1 = 1) (_ : ∀ a b, π (a * b) = π a * π b)
    (G : Form V) (_ : Herm G) (_ : Nondeg G) (_ : ∀ a x y, G (π (star a) x) y = G x (π a y))
    (_ : finrank ℂ V = n), Good π G := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro V _ _ _ π h1 hm G hG hN hadj hn
  by_cases hV : ∃ x : V, x ≠ 0
  swap
  · have h0 : ∀ x : V, x = 0 := fun x => by by_contra h; exact hV ⟨x, h⟩
    have : Subsingleton V := ⟨fun x y => by rw [h0 x, h0 y]⟩
    exact ⟨1, fun a => π a, by simp, fun x y => rfl, fun x hx => absurd (h0 x) hx, fun a => by simp,
      hadj, fun a b => rfl, fun a b => rfl⟩
  obtain ⟨W, hW⟩ := exists_minimal π hV
  obtain ⟨h, hH, hP, hσ⟩ := exists_pos_form hτ π h1 hm hW
  let σ : A → End ℂ W := fun a => (π a).restrict (hW.inv a)
  have σv : ∀ a (w : W), ((σ a w : W) : V) = π a w := fun a w => rfl
  have hσ' : ∀ a x y, h (σ (star a) x) y = h x (σ a y) := hσ
  let i : W →ₗ[ℂ] V := W.subtype
  have πi : ∀ a w, π a (i w) = i (σ a w) := fun a w => rfl
  have iinj : ∀ {x y : W}, i x = i y → x = y := fun h => Subtype.ext h
  have hadj' : ∀ a x y, G (π a x) y = G x (π (star a) y) := by
    intro a x y; have := hadj (star a) x y; rwa [star_star] at this
  -- general facts used in both cases
  have WposDim : 0 < finrank ℂ W := by
    rw [Module.finrank_pos_iff_exists_ne_zero]
    obtain ⟨w, hw, hw0⟩ := (Submodule.ne_bot_iff W).1 hW.ne
    exact ⟨⟨w, hw⟩, fun e => hw0 (congrArg Subtype.val e)⟩
  -- the null part of W
  let U : Submodule ℂ V :=
    { carrier := {x | x ∈ W ∧ ∀ y ∈ W, G y x = 0}
      add_mem' := by
        rintro a b ⟨ha, ha'⟩ ⟨hb, hb'⟩
        exact ⟨W.add_mem ha hb, fun y hy => by rw [map_add, ha' y hy, hb' y hy, add_zero]⟩
      zero_mem' := ⟨W.zero_mem, fun y _ => map_zero _⟩
      smul_mem' := by
        rintro c x ⟨hx, hx'⟩
        exact ⟨W.smul_mem c hx, fun y hy => by rw [map_smul, hx' y hy, smul_zero]⟩ }
  have hUW : U ≤ W := fun x hx => hx.1
  have hUinv : ∀ a, ∀ x ∈ U, π a x ∈ U := by
    rintro a x ⟨hx, hx'⟩
    exact ⟨hW.inv a x hx, fun y hy => by rw [← hadj]; exact hx' _ (hW.inv _ _ hy)⟩
  by_cases hU : U = ⊥
  · -- nonzero length on W
    let GW : Form W := pull G i
    obtain ⟨T, hT⟩ := exists_rep hP.nondeg (GW : W →ₗ⋆[ℂ] W →ₗ[ℂ] ℂ)
    have hT' : ∀ x y : W, h (T x) y = G (i x) (i y) := hT
    have hinj : ∀ {x y : W}, (∀ z, h x z = h y z) → x = y := by
      intro x y hxy; refine sub_eq_zero.1 (hP.nondeg _ fun z => ?_)
      rw [map_sub, LinearMap.sub_apply, hxy, sub_self]
    have : Nontrivial W := Module.finrank_pos_iff.1 WposDim
    obtain ⟨μ, hμ⟩ := Module.End.exists_eigenvalue T
    have Tcomm : ∀ a x, T (σ a x) = σ a (T x) := by
      intro a x; apply hinj; intro z
      have e1 : h (σ a (T x)) z = h (T x) (σ (star a) z) := by
        have := hσ' (star a) (T x) z; rwa [star_star] at this
      rw [hT', e1, hT', ← πi, ← πi, hadj']
    have hE : (Module.End.eigenspace T μ).map i = W := by
      apply hW.min
      · rintro _ ⟨x, _, rfl⟩; exact x.2
      · rintro a _ ⟨x, hx, rfl⟩
        refine ⟨σ a x, ?_, rfl⟩
        have hx' : T x = μ • x := Module.End.mem_eigenspace_iff.1 hx
        exact Module.End.mem_eigenspace_iff.2 (by rw [Tcomm, hx', (σ a).map_smul])
      · rw [Submodule.ne_bot_iff]
        obtain ⟨x, hx, hx0⟩ := hμ.exists_hasEigenvector
        exact ⟨i x, ⟨x, hx, rfl⟩, fun e => hx0 (iinj (by rw [e, map_zero]))⟩
    have Tμ : ∀ x : W, T x = μ • x := by
      intro x
      have : (x : V) ∈ (Module.End.eigenspace T μ).map i := by rw [hE]; exact x.2
      obtain ⟨y, hy, hyx⟩ := this
      have : y = x := iinj hyx
      exact this ▸ Module.End.mem_eigenspace_iff.1 hy
    have Gi0 : ∀ x y : W, G (i x) (i y) = conj μ * h x y := by
      intro x y; rw [← hT', Tμ, map_smulₛₗ]; rfl
    obtain ⟨w, hw⟩ := exists_ne (0 : W)
    have hμr : conj μ = ((conj μ).re : ℂ) := by
      apply Complex.ext (by simp)
      have a1 := hG.im_self (i w)
      rw [Gi0, Complex.mul_im, hH.im_self w, mul_zero, zero_add] at a1
      rcases mul_eq_zero.1 a1 with h' | h'
      · simpa using h'
      · exact absurd h' (hP w hw).ne'
    set r : ℝ := (conj μ).re with hr
    have Gi : ∀ x y : W, G (i x) (i y) = r * h x y := fun x y => by rw [Gi0, hμr]
    have hr0 : r ≠ 0 := by
      intro h0
      apply hw
      have : i w ∈ U := ⟨w.2, fun y hy => by
        change G (i ⟨y, hy⟩) (i w) = 0
        rw [Gi, h0, Complex.ofReal_zero, zero_mul]⟩
      rw [hU] at this
      exact iinj (by simpa using this)
    have hrC : (r : ℂ) ≠ 0 := by exact_mod_cast hr0
    -- orthogonal projection onto W
    obtain ⟨P, hPr⟩ := exists_rep (V := V) hP.nondeg
      (LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun (v : V) (w : W) => G v (i w))
        (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp))
    have hPr' : ∀ v w, h (P v) w = G v (i w) := hPr
    let i' : V →ₗ[ℂ] W := ((r : ℂ)⁻¹) • P
    have hi' : ∀ v w, (r : ℂ) * h (i' v) w = G v (i w) := by
      intro v w
      change (r : ℂ) * h ((r : ℂ)⁻¹ • P v) w = _
      rw [map_smulₛₗ, LinearMap.smul_apply, hPr', map_inv₀, Complex.conj_ofReal, smul_eq_mul, mul_inv_cancel_left₀ hrC]
    have ii : ∀ w, i' (i w) = w := by
      intro w; apply hinj; intro z
      exact mul_left_cancel₀ hrC (by rw [hi', Gi])
    let M : Submodule ℂ V := LinearMap.ker i'
    let ι : M →ₗ[ℂ] V := M.subtype
    have iι : ∀ m, i' (ι m) = 0 := fun m => m.2
    let ρ : V →ₗ[ℂ] M := LinearMap.codRestrict M (LinearMap.id - i ∘ₗ i') (by
      intro v; change i' (v - i (i' v)) = 0; rw [map_sub, ii, sub_self])
    have ρv : ∀ v, ι (ρ v) = v - i (i' v) := fun v => rfl
    have ιinj : ∀ {x y : M}, ι x = ι y → x = y := fun h => Subtype.ext h
    have Gιi : ∀ (w : W) (m : M), G (ι m) (i w) = 0 := by
      intro w m; rw [← hi', iι, map_zero, LinearMap.zero_apply, mul_zero]
    have Giι : ∀ (w : W) (m : M), G (i w) (ι m) = 0 := by
      intro w m; rw [← hG, Gιi, map_zero]
    have one : ∀ v, i (i' v) + ι (ρ v) = v := fun v => by rw [ρv]; abel
    have ρi : ∀ w, ρ (i w) = 0 := fun w => ιinj (by rw [ρv, ii, sub_self, map_zero])
    have ρι : ∀ m, ρ (ι m) = m := fun m => ιinj (by rw [ρv, iι, map_zero, sub_zero])
    have πι : ∀ a m, i' (π a (ι m)) = 0 := by
      intro a m; apply hP.nondeg; intro w
      exact (mul_eq_zero.1 (by rw [hi', hadj', πi, Gιi] : (r : ℂ) * h (i' (π a (ι m))) w = 0)).resolve_left hrC
    have back : ∀ a m, ι (ρ (π a (ι m))) = π a (ι m) := by
      intro a m; rw [ρv, πι, map_zero, sub_zero]
    have hdim : finrank ℂ M < n := by
      have := LinearMap.finrank_range_add_finrank_ker i'
      have hr' : LinearMap.range i' = ⊤ := LinearMap.range_eq_top.2 fun w => ⟨i w, ii w⟩
      rw [hr', finrank_top, hn] at this
      change finrank ℂ (LinearMap.ker i') < n
      omega
    refine glue_nondeg π G σ h hP hσ' i i' ι ρ ii iι ρi ρι one πi πι r hr0 Gi Giι Gιi
      (ih _ hdim _ ?_ ?_ _ ?_ ?_ ?_ rfl)
    · apply LinearMap.ext; intro m; change ρ (π 1 (ι m)) = m; rw [h1]; exact ρι m
    · intro a b; apply LinearMap.ext; intro m; apply ιinj
      change ι (ρ (π (a * b) (ι m))) = ι (ρ (π a (ι (ρ (π b (ι m))))))
      rw [back b, hm]; rfl
    · intro x y; exact hG _ _
    · intro x hx
      have : ι x = 0 := by
        apply hN; intro v
        rw [← one v, map_add, Gιi, zero_add]; exact hx (ρ v)
      exact ιinj (by rw [this, map_zero])
    · intro a x y
      change G (ι (ρ (π (star a) (ι x)))) (ι y) = G (ι x) (ι (ρ (π a (ι y))))
      rw [back, back, hadj]
  · -- zero length on W
    have hUW' : U = W := hW.min U hUW hUinv hU
    have Gii : ∀ x y : W, G (i x) (i y) = 0 := by
      intro x y
      have : (y : V) ∈ U := by rw [hUW']; exact y.2
      exact this.2 _ x.2
    -- a first partner
    obtain ⟨p, hp⟩ := LinearMap.exists_leftInverse_of_injective i (LinearMap.ker_eq_bot.2 fun x y => iinj)
    have hp' : ∀ w, p (i w) = w := fun w => congrArg (fun f => f w) hp
    obtain ⟨j0, hj0⟩ := exists_rep (V := W) hN
      (LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun (w : W) (v : V) => h w (p v))
        (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp))
    have hj0i : ∀ w w', G (j0 w) (i w') = h w w' := by
      intro w w'; have : G (j0 w) (i w') = h w (p (i w')) := hj0 w (i w'); rw [this, hp']
    have hij0 : ∀ w w', G (i w) (j0 w') = h w w' := by
      intro w w'; rw [← hG, hj0i, hH]
    -- made null
    obtain ⟨c, hc⟩ := exists_rep (V := W) hP.nondeg (pull G j0)
    have hc' : ∀ x y, h (c x) y = G (j0 x) (j0 y) := hc
    have hc'' : ∀ x y, h x (c y) = G (j0 x) (j0 y) := by
      intro x y; rw [← hH, hc', hG]
    let j : W →ₗ[ℂ] V := j0 - (2⁻¹ : ℂ) • (i ∘ₗ c)
    have jv : ∀ w, j w = j0 w - (2⁻¹ : ℂ) • i (c w) := fun w => rfl
    have two : conj (2⁻¹ : ℂ) = 2⁻¹ := by
      rw [show (2⁻¹ : ℂ) = ((2⁻¹ : ℝ) : ℂ) by norm_num, Complex.conj_ofReal]
    have Gji : ∀ x y, G (j x) (i y) = h x y := by
      intro x y
      rw [jv, map_sub, LinearMap.sub_apply, hj0i, map_smulₛₗ, LinearMap.smul_apply, Gii]; simp
    have Gij : ∀ x y, G (i x) (j y) = h x y := by
      intro x y; rw [← hG, Gji, hH]
    have Gjj : ∀ x y, G (j x) (j y) = 0 := by
      intro x y
      rw [jv y, map_sub, map_smul, Gji, hc'', jv x, map_sub, LinearMap.sub_apply, map_smulₛₗ,
        LinearMap.smul_apply, hij0, hc', two, smul_eq_mul]
      ring
    have hinj : ∀ {x y : W}, (∀ z, h x z = h y z) → x = y := by
      intro x y hxy; refine sub_eq_zero.1 (hP.nondeg _ fun z => ?_)
      rw [map_sub, LinearMap.sub_apply, hxy, sub_self]
    obtain ⟨i', hi⟩ := exists_rep (V := V) hP.nondeg
      (LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun (v : V) (w : W) => G v (j w))
        (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp))
    have hi' : ∀ v w, h (i' v) w = G v (j w) := hi
    obtain ⟨j', hj⟩ := exists_rep (V := V) hP.nondeg
      (LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun (v : V) (w : W) => G v (i w))
        (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp) (by intro a b c; simp))
    have hj' : ∀ v w, h (j' v) w = G v (i w) := hj
    have z0 : ∀ z : W, h 0 z = 0 := fun z => by simp
    have ii : ∀ w, i' (i w) = w := fun w => hinj fun z => by rw [hi', Gij]
    have ij : ∀ w, i' (j w) = 0 := fun w => hinj fun z => by rw [hi', Gjj, z0]
    have ji : ∀ w, j' (i w) = 0 := fun w => hinj fun z => by rw [hj', Gii, z0]
    have jj : ∀ w, j' (j w) = w := fun w => hinj fun z => by rw [hj', Gji]
    let M : Submodule ℂ V := LinearMap.ker i' ⊓ LinearMap.ker j'
    let ι : M →ₗ[ℂ] V := M.subtype
    have iι : ∀ m, i' (ι m) = 0 := fun m => m.2.1
    have jι : ∀ m, j' (ι m) = 0 := fun m => m.2.2
    let ρ : V →ₗ[ℂ] M := LinearMap.codRestrict M (LinearMap.id - i ∘ₗ i' - j ∘ₗ j') (by
      intro v
      constructor
      · change i' (v - i (i' v) - j (j' v)) = 0; rw [map_sub, map_sub, ii, ij, sub_self, sub_zero]
      · change j' (v - i (i' v) - j (j' v)) = 0; rw [map_sub, map_sub, ji, jj, sub_zero, sub_self])
    have ρv : ∀ v, ι (ρ v) = v - i (i' v) - j (j' v) := fun v => rfl
    have ιinj : ∀ {x y : M}, ι x = ι y → x = y := fun h => Subtype.ext h
    have Gιi : ∀ (w : W) (m : M), G (ι m) (i w) = 0 := fun w m => by rw [← hj', jι, z0]
    have Gιj : ∀ (w : W) (m : M), G (ι m) (j w) = 0 := fun w m => by rw [← hi', iι, z0]
    have Giι : ∀ (w : W) (m : M), G (i w) (ι m) = 0 := fun w m => by rw [← hG, Gιi, map_zero]
    have Gjι : ∀ (w : W) (m : M), G (j w) (ι m) = 0 := fun w m => by rw [← hG, Gιj, map_zero]
    have one : ∀ v, i (i' v) + j (j' v) + ι (ρ v) = v := fun v => by rw [ρv]; abel
    have ρi : ∀ w, ρ (i w) = 0 := fun w => ιinj (by rw [ρv, ii, ji, map_zero, map_zero, sub_self, sub_zero])
    have ρj : ∀ w, ρ (j w) = 0 := fun w => ιinj (by rw [ρv, ij, jj, map_zero, map_zero, sub_zero, sub_self])
    have ρι : ∀ m, ρ (ι m) = m := fun m => ιinj (by rw [ρv, iι, jι, map_zero, map_zero, sub_zero, sub_zero])
    have πι : ∀ a m, j' (π a (ι m)) = 0 := fun a m => hinj fun w => by rw [hj', hadj', πi, Gιi, z0]
    have πj : ∀ a w, j' (π a (j w)) = σ a w := by
      intro a w; apply hinj; intro z
      have e1 : h (σ a w) z = h w (σ (star a) z) := by
        have := hσ' (star a) w z; rwa [star_star] at this
      rw [hj', hadj', πi, Gji, e1]
    have hdim : finrank ℂ M < n := by
      rw [← hn]
      apply Submodule.finrank_lt
      intro ht
      obtain ⟨w, hw, hw0⟩ := (Submodule.ne_bot_iff W).1 hW.ne
      have : w ∈ M := by rw [ht]; trivial
      have e : i' (i ⟨w, hw⟩) = 0 := this.1
      rw [ii] at e
      exact hw0 (congrArg Subtype.val e)
    have key : ∀ a m, π a (ι m) = i (i' (π a (ι m))) + ι (ρ (π a (ι m))) := by
      intro a m; conv_lhs => rw [← one (π a (ι m)), πι, map_zero, add_zero]
    refine glue_null π G σ h hP hσ' i j i' j' ι ρ ii ij iι ji jj jι ρi ρj ρι one πi πι πj Gii Gjj Gij Gji
      Giι Gιi Gjι Gιj (ih _ hdim _ ?_ ?_ _ ?_ ?_ ?_ rfl)
    · apply LinearMap.ext; intro m; change ρ (π 1 (ι m)) = m; rw [h1]; exact ρι m
    · intro a b; apply LinearMap.ext; intro m
      change ρ (π (a * b) (ι m)) = ρ (π a (ι (ρ (π b (ι m)))))
      rw [hm]; change ρ (π a (π b (ι m))) = _
      conv_lhs => rw [key b, map_add, πi, map_add, ρi, zero_add]
    · intro x y; exact hG _ _
    · intro x hx
      have : ι x = 0 := by
        apply hN; intro v
        rw [← one v, map_add, map_add, Gιi, Gιj, zero_add, zero_add]; exact hx (ρ v)
      exact ιinj (by rw [this, map_zero])
    · intro a x y
      change G (ι (ρ (π (star a) (ι x)))) (ι y) = G (ι x) (ι (ρ (π a (ι y))))
      have e1 : G (π (star a) (ι x)) (ι y) = G (ι (ρ (π (star a) (ι x)))) (ι y) := by
        conv_lhs => rw [key (star a) x, map_add, LinearMap.add_apply, Giι, zero_add]
      have e2 : G (ι x) (π a (ι y)) = G (ι x) (ι (ρ (π a (ι y)))) := by
        conv_lhs => rw [key a y, map_add, Gιi, zero_add]
      rw [← e1, ← e2, hadj]
end Main
end GhostParity

open scoped ComplexConjugate ComplexOrder
open Module Matrix
namespace GhostParity
universe u

variable {n : Type u} [Fintype n] [DecidableEq n]

/-- The adjoint for the length `G`. -/
noncomputable def dag (G A : Matrix n n ℂ) : Matrix n n ℂ := G⁻¹ * Aᴴ * G

/-- A ghost parity for `G`: an involution that turns `G` into a positive length. -/
def IsGhostParity (G κ : Matrix n n ℂ) : Prop := κ * κ = 1 ∧ (G * κ).PosDef

/-- Weak ghost symmetry (Bateman–Turok): `A = B + C`, where `B` commutes with ghost parity and
`C` is null and orthogonal to `B`. -/
def WeaklyGhostSymmetric (G κ A : Matrix n n ℂ) : Prop :=
  ∃ B C, A = B + C ∧ κ * B = B * κ ∧ trace (dag G C * C) = 0 ∧ trace (dag G B * C) = 0

/-- The generalised Born rule. -/
noncomputable def Prob (G A : Matrix n n ℂ) : ℝ := (trace (dag G A * A)).re

section basic
variable {G : Matrix n n ℂ}

theorem dag_mul (hu : IsUnit G) (A B : Matrix n n ℂ) : dag G (A * B) = dag G B * dag G A := by
  have h := (Matrix.isUnit_iff_isUnit_det _).1 hu
  simp only [dag, conjTranspose_mul, Matrix.mul_assoc, Matrix.mul_nonsing_inv_cancel_left _ _ h]

theorem dag_dag (hG : G.IsHermitian) (hu : IsUnit G) (A : Matrix n n ℂ) : dag G (dag G A) = A := by
  have h := (Matrix.isUnit_iff_isUnit_det _).1 hu
  simp only [dag, conjTranspose_mul, conjTranspose_conjTranspose, conjTranspose_nonsing_inv, hG.eq,
    Matrix.mul_assoc, Matrix.nonsing_inv_mul _ h, Matrix.mul_one, Matrix.nonsing_inv_mul_cancel_left _ _ h]

theorem dag_add (A B : Matrix n n ℂ) : dag G (A + B) = dag G A + dag G B := by
  simp only [dag, conjTranspose_add, Matrix.mul_add, Matrix.add_mul]

theorem dag_smul (c : ℂ) (A : Matrix n n ℂ) : dag G (c • A) = conj c • dag G A := by
  simp only [dag, conjTranspose_smul, Matrix.mul_smul, Matrix.smul_mul]; rfl

theorem trace_dag (hu : IsUnit G) (A : Matrix n n ℂ) :
    trace (dag G A) = conj (trace A) := by
  have h := (Matrix.isUnit_iff_isUnit_det _).1 hu
  rw [dag, Matrix.mul_assoc, trace_mul_comm, Matrix.mul_assoc, Matrix.mul_nonsing_inv _ h, Matrix.mul_one,
    trace_conjTranspose]; rfl

/-- **Enough.** Weak ghost symmetry gives a probability that is not negative. -/
theorem prob_nonneg (hG : G.IsHermitian) (hu : IsUnit G) {κ A : Matrix n n ℂ} (hκ : IsGhostParity G κ)
    (h : WeaklyGhostSymmetric G κ A) : 0 ≤ Prob G A := by
  obtain ⟨B, C, rfl, hB, h1, h2⟩ := h
  obtain ⟨k2, hp⟩ := hκ
  have hdet := (Matrix.isUnit_iff_isUnit_det _).1 hu
  have h3 : trace (dag G C * B) = 0 := by
    have := trace_dag hu (dag G B * C)
    rwa [dag_mul hu, dag_dag hG hu, h2, map_zero] at this
  have e : trace (dag G (B + C) * (B + C)) = trace (dag G B * B) := by
    rw [dag_add, Matrix.add_mul, Matrix.mul_add, Matrix.mul_add, trace_add, trace_add, trace_add, h1, h2, h3]
    simp
  -- for the positive length H = Gκ the rule is an ordinary squared length
  set H := G * κ
  have Hu : IsUnit H := hp.isUnit
  have hHdet := (Matrix.isUnit_iff_isUnit_det _).1 Hu
  have hGH : G = H * κ := by rw [Matrix.mul_assoc, k2, Matrix.mul_one]
  have hinv : G⁻¹ = κ * H⁻¹ := by
    apply Matrix.inv_eq_left_inv
    rw [hGH, Matrix.mul_assoc, Matrix.nonsing_inv_mul_cancel_left _ _ hHdet, k2]
  have e2 : trace (dag G B * B) = trace (H⁻¹ * (Bᴴ * H * B)) := by
    rw [dag, hinv, hGH]
    calc trace (κ * H⁻¹ * Bᴴ * (H * κ) * B) = trace (κ * (H⁻¹ * Bᴴ * H * (κ * B))) := by
          simp only [Matrix.mul_assoc]
      _ = trace (H⁻¹ * Bᴴ * H * (κ * B) * κ) := trace_mul_comm _ _
      _ = trace (H⁻¹ * (Bᴴ * H * B)) := by
          rw [hB]; simp only [Matrix.mul_assoc, k2, Matrix.mul_one]
  have p1 : (H⁻¹).PosSemidef := hp.inv.posSemidef
  have p2 : (Bᴴ * H * B).PosSemidef := hp.posSemidef.conjTranspose_mul_mul_same B
  rw [Prob, e, e2]
  obtain ⟨R, hR⟩ : ∃ R : Matrix n n ℂ, H⁻¹ = Rᴴ * R := by
    open scoped MatrixOrder in
    exact CStarAlgebra.nonneg_iff_eq_star_mul_self.1 p1.nonneg
  have : trace (H⁻¹ * (Bᴴ * H * B)) = trace (R * (Bᴴ * H * B) * Rᴴ) := by
    rw [hR, Matrix.mul_assoc, trace_mul_comm]
  rw [this]
  exact (Complex.le_def.1 (p2.mul_mul_conjTranspose_same R).trace_nonneg).1
end basic

section transfer
variable {G : Matrix n n ℂ}

/-- The length `x† G y`. -/
noncomputable def gform (G : Matrix n n ℂ) : Form (n → ℂ) :=
  LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun x y => star x ⬝ᵥ (G *ᵥ y))
    (by intro a b c; simp [add_dotProduct]) (by intro c a b; simp [star_smul, smul_dotProduct])
    (by intro a b c; simp [mulVec_add, dotProduct_add]) (by intro c a b; simp [mulVec_smul, dotProduct_smul])

omit [DecidableEq n] in
theorem gform_apply (x y : n → ℂ) : gform G x y = star x ⬝ᵥ (G *ᵥ y) := rfl

omit [DecidableEq n] in
theorem gform_left (A : Matrix n n ℂ) (x y : n → ℂ) :
    gform G (A *ᵥ x) y = star x ⬝ᵥ ((Aᴴ * G) *ᵥ y) := by
  rw [gform_apply, star_mulVec, ← dotProduct_mulVec, mulVec_mulVec]

omit [DecidableEq n] in
theorem gform_right (A : Matrix n n ℂ) (x y : n → ℂ) :
    gform G x (A *ᵥ y) = star x ⬝ᵥ ((G * A) *ᵥ y) := by
  rw [gform_apply, mulVec_mulVec]

theorem ext_form {P Q : Matrix n n ℂ} (h : ∀ x y : n → ℂ, star x ⬝ᵥ (P *ᵥ y) = star x ⬝ᵥ (Q *ᵥ y)) :
    P = Q := by
  ext i j
  have := h (Pi.single i 1) (Pi.single j 1)
  simpa [← Pi.single_star] using this

omit [DecidableEq n] in
theorem gform_herm (hG : G.IsHermitian) : Herm (gform G) := by
  intro x y
  rw [gform_apply, gform_apply]
  change star (star x ⬝ᵥ (G *ᵥ y)) = _
  rw [star_dotProduct, star_star, star_mulVec, hG.eq, ← dotProduct_mulVec]

theorem gform_nondeg (hu : IsUnit G) : Nondeg (gform G) := by
  intro x hx
  have h := (Matrix.isUnit_iff_isUnit_det _).1 hu
  have := hx (G⁻¹ *ᵥ x)
  rw [gform_apply, mulVec_mulVec, Matrix.mul_nonsing_inv _ h, one_mulVec] at this
  exact dotProduct_star_self_eq_zero.1 this
end transfer

/-- **Necessary.** Take any family `S` of processes closed under sums, products and the adjoint of `G`.
If no process of the family has negative probability, then one ghost parity makes every process
weakly ghost symmetric. -/
theorem ghost_parity_necessary {G : Matrix n n ℂ} (hG : G.IsHermitian) (hu : IsUnit G)
    (S : Subalgebra ℂ (Matrix n n ℂ)) (closed : ∀ A ∈ S, dag G A ∈ S)
    (hpos : ∀ A ∈ S, 0 ≤ Prob G A) :
    ∃ κ, IsGhostParity G κ ∧ ∀ A ∈ S, WeaklyGhostSymmetric G κ A := by
  classical
  have hdet := (Matrix.isUnit_iff_isUnit_det _).1 hu
  let _ : StarRing S :=
    { star := fun A => ⟨dag G A.1, closed _ A.2⟩
      star_involutive := fun A => Subtype.ext (dag_dag hG hu A.1)
      star_mul := fun A B => Subtype.ext (dag_mul hu A.1 B.1)
      star_add := fun A B => Subtype.ext (dag_add A.1 B.1) }
  have sv : ∀ A : S, ((star A : S) : Matrix n n ℂ) = dag G A.1 := fun _ => rfl
  have _ : StarModule ℂ S := ⟨fun c A => Subtype.ext (dag_smul c A.1)⟩
  let τ : S →ₗ[ℂ] ℂ := (Matrix.traceLinearMap n ℂ ℂ) ∘ₗ S.val.toLinearMap
  have hτ : PosTrace τ :=
    { star_eq := fun A => trace_dag hu A.1
      pos := fun A => hpos A.1 A.2
      idem := by
        intro e he h0
        apply Subtype.ext
        have h1 : e.1 * e.1 = e.1 := congrArg Subtype.val he
        have he' : IsIdempotentElem (Matrix.toLin' e.1) := by
          rw [IsIdempotentElem, Module.End.mul_eq_comp, ← Matrix.toLin'_mul, h1]
        have h2 : LinearMap.trace ℂ (n → ℂ) (Matrix.toLin' e.1) = 0 := by
          rw [Matrix.trace_toLin'_eq]; exact h0
        have h3 := (LinearMap.IsIdempotentElem.trace_eq_zero_iff he').1 h2
        exact Matrix.toLin'.injective (by rw [h3]; exact (map_zero Matrix.toLin').symm) }
  let π : S →ₗ[ℂ] End ℂ (n → ℂ) := Matrix.toLin'.toLinearMap ∘ₗ S.val.toLinearMap
  have πv : ∀ (A : S) x, π A x = A.1 *ᵥ x := fun _ _ => rfl
  have πt : ∀ A : S, LinearMap.toMatrix' (π A) = A.1 := fun A => LinearMap.toMatrix'_toLin' A.1
  obtain ⟨k, β, k2, ksa, kpos, kcomm, badj, t1, t2⟩ := exists_good hτ _ π
    (by change Matrix.toLin' (1 : Matrix n n ℂ) = 1; exact Matrix.toLin'_one)
    (by intro A B; change Matrix.toLin' (A.1 * B.1) = _; exact Matrix.toLin'_mul _ _)
    (gform G) (gform_herm hG) (gform_nondeg hu)
    (by
      intro A x y
      rw [πv, πv, sv, gform_left, gform_right, dag, conjTranspose_mul, conjTranspose_mul,
        conjTranspose_conjTranspose, conjTranspose_nonsing_inv, hG.eq, Matrix.mul_assoc, Matrix.mul_assoc,
        Matrix.nonsing_inv_mul _ hdet, Matrix.mul_one]) rfl
  set κ := LinearMap.toMatrix' k with hκ
  let b : S → Matrix n n ℂ := fun A => LinearMap.toMatrix' (β A)
  have kv : ∀ x, k x = κ *ᵥ x := fun x => (LinearMap.toMatrix'_mulVec k x).symm
  have bv : ∀ A x, β A x = b A *ᵥ x := fun A x => (LinearMap.toMatrix'_mulVec (β A) x).symm
  have κ2 : κ * κ = 1 := by rw [hκ, ← LinearMap.toMatrix'_mul, k2, LinearMap.toMatrix'_one]
  have κG : κᴴ * G = G * κ := ext_form fun x y => by
    rw [← gform_left, ← gform_right, ← kv, ← kv, ksa]
  have κb : ∀ A, κ * b A = b A * κ := fun A => by
    rw [hκ, ← LinearMap.toMatrix'_mul, kcomm, LinearMap.toMatrix'_mul]
  have bdag : ∀ A : S, dag G (b A) = b (star A) := by
    intro A
    have e1 : (b (star A))ᴴ * G = G * b A := ext_form fun x y => by
      rw [← gform_left, ← gform_right, ← bv, ← bv, badj]
    have e2 := congrArg conjTranspose e1
    rw [conjTranspose_mul, conjTranspose_mul, conjTranspose_conjTranspose, hG.eq] at e2
    rw [dag, Matrix.mul_assoc, ← e2, Matrix.nonsing_inv_mul_cancel_left _ _ hdet]
  have T : ∀ f : End ℂ (n → ℂ), LinearMap.trace ℂ (n → ℂ) f = trace (LinearMap.toMatrix' f) := by
    intro f; rw [← Matrix.trace_toLin'_eq, Matrix.toLin'_toMatrix']
  have t1' : ∀ A B : S, trace (b A * B.1) = trace (A.1 * B.1) := by
    intro A B
    have := t1 A B
    rwa [T, T, LinearMap.toMatrix'_mul, LinearMap.toMatrix'_mul, πt, πt] at this
  have t2' : ∀ A B : S, trace (b A * b B) = trace (A.1 * B.1) := by
    intro A B
    have := t2 A B
    rwa [T, T, LinearMap.toMatrix'_mul, LinearMap.toMatrix'_mul, πt, πt] at this
  refine ⟨κ, ⟨κ2, ?_⟩, ?_⟩
  · refine Matrix.PosDef.of_dotProduct_mulVec_pos ?_ ?_
    · rw [IsHermitian, conjTranspose_mul, hG.eq, κG]
    · intro x hx
      have e1 : star x ⬝ᵥ ((G * κ) *ᵥ x) = gform G (k x) x := by rw [ksa, kv, gform_right]
      rw [e1, Complex.lt_def]
      refine ⟨kpos x hx, ?_⟩
      have := gform_herm hG (k x) x
      rw [← ksa] at this
      have := congrArg Complex.im this
      simp only [Complex.conj_im] at this
      simp only [Complex.zero_im]; linarith
  · intro A hA
    let a : S := ⟨A, hA⟩
    refine ⟨b a, A - b a, by abel, κb a, ?_, ?_⟩
    · have e1 : dag G (A - b a) = (star a : S).1 - b (star a) := by
        rw [sub_eq_add_neg, dag_add, ← neg_one_smul ℂ (b a), dag_smul, bdag, sv, map_neg, map_one, neg_one_smul,
          ← sub_eq_add_neg]
      rw [e1, Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_sub, trace_sub, trace_sub, trace_sub, t2',
        trace_mul_comm _ (b a), t1' a, trace_mul_comm a.1, t1' (star a) a]
      simp [a]
    · rw [bdag, Matrix.mul_sub, trace_sub, t2', t1' (star a) a, sub_self]

/-- **The main theorem.** For any family of processes on a finite space that is closed under sums,
products and the adjoint: no process has negative probability exactly when one ghost parity makes
every process weakly ghost symmetric. -/
theorem no_negative_probability_iff_ghost_parity {G : Matrix n n ℂ} (hG : G.IsHermitian) (hu : IsUnit G)
    (S : Subalgebra ℂ (Matrix n n ℂ)) (closed : ∀ A ∈ S, dag G A ∈ S) :
    (∀ A ∈ S, 0 ≤ Prob G A) ↔ ∃ κ, IsGhostParity G κ ∧ ∀ A ∈ S, WeaklyGhostSymmetric G κ A :=
  ⟨ghost_parity_necessary hG hu S closed, fun ⟨_, hκ, h⟩ A hA => prob_nonneg hG hu hκ (h A hA)⟩

/-! ### Does the statement say what it should? Two checks on one ghost cell -/
section checks

/-- One ghost cell: one state of positive length, one of negative length. -/
def cell : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, -1]

theorem cell_herm : cell.IsHermitian := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [cell]
theorem cell_sq : cell * cell = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [cell, Matrix.mul_apply, Fin.sum_univ_two]
theorem cell_unit : IsUnit cell := ⟨⟨cell, cell, cell_sq, cell_sq⟩, rfl⟩
theorem cell_inv : cell⁻¹ = cell := Matrix.inv_eq_left_inv cell_sq

/-- If every process on the cell is allowed, "normal becomes ghost" has probability −1. -/
theorem normal_to_ghost : Prob cell !![0, 0; 1, 0] = -1 := by
  have h : (!![0, 0; 1, 0] : Matrix (Fin 2) (Fin 2) ℂ)ᴴ = !![0, 1; 0, 0] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [conjTranspose_apply]
  rw [Prob, dag, cell_inv, h, cell, Matrix.mul_fin_two, Matrix.mul_fin_two, Matrix.mul_fin_two,
    Matrix.trace_fin_two]
  simp

/-- So no ghost parity serves the unrestricted cell. -/
theorem unrestricted_cell_fails :
    ¬ ∃ κ, IsGhostParity cell κ ∧ ∀ A, WeaklyGhostSymmetric cell κ A := by
  rintro ⟨κ, hκ, h⟩
  have := prob_nonneg cell_herm cell_unit hκ (h !![0, 0; 1, 0])
  rw [normal_to_ghost] at this
  norm_num at this

/-- The boundary element of the cell: self-adjoint for `cell`, nonzero, with square zero. -/
def bdry : Matrix (Fin 2) (Fin 2) ℂ := !![1, 1; -1, -1]

theorem bdry_self_adjoint : dag cell bdry = bdry := by
  have h : bdryᴴ = !![1, -1; 1, -1] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [bdry, conjTranspose_apply]
  rw [dag, cell_inv, h, cell, bdry, Matrix.mul_fin_two, Matrix.mul_fin_two]
  simp
theorem bdry_sq : bdry * bdry = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [bdry, Matrix.mul_apply, Fin.sum_univ_two]

/-- **The null part is really needed.** No ghost parity commutes with the boundary element, so in the
main theorem "every process commutes with ghost parity" would be false. -/
theorem no_ghost_parity_commutes_with_bdry : ¬ ∃ κ, IsGhostParity cell κ ∧ κ * bdry = bdry * κ := by
  rintro ⟨κ, ⟨h2, hp⟩, hc⟩
  have e00 := congrFun (congrFun hc 0) 0
  have e01 := congrFun (congrFun hc 0) 1
  have s01 := congrFun (congrFun h2 0) 1
  have s00 := congrFun (congrFun h2 0) 0
  have s11 := congrFun (congrFun h2 1) 1
  have p0 := hp.diag_pos (i := 0)
  have p1 := hp.diag_pos (i := 1)
  simp only [bdry, cell, Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.one_apply_eq, Matrix.cons_val_fin_one, Fin.isValue] at e00 e01 s00 s01 s11 p0 p1
  rw [Matrix.one_apply_ne (by decide)] at s01
  -- commuting forces κ = x + y·bdry; κ² = 1 forces y = 0; then κ = ±1 and cell·κ is not positive
  have k10 : κ 1 0 = - κ 0 1 := by linear_combination -e00
  have k11 : κ 1 1 = κ 0 0 - 2 * κ 0 1 := by linear_combination -e01
  rw [k11] at s01 p1
  have hy : κ 0 1 = 0 := by
    by_contra hne
    have hx : κ 0 0 = κ 0 1 := by
      have : κ 0 1 * (κ 0 0 - κ 0 1) = 0 := by linear_combination s01 / 2
      exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left hne)
    rw [k10, hx] at s00
    have : (0 : ℂ) = 1 := by linear_combination s00
    exact zero_ne_one this
  rw [hy] at p1
  have q0 := (Complex.lt_def.1 p0).1
  have q1 := (Complex.lt_def.1 p1).1
  simp at q0 q1
  linarith
end checks

end GhostParity
