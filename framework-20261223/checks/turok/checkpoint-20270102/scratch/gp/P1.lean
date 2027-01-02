import Mathlib.LinearAlgebra.Trace
import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.FieldTheory.Minpoly.Field
import Mathlib.Tactic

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
