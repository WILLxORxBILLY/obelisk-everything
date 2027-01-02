import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # An answer is a fact or a name. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 438)
V: the meanings, over two values. B x y = 1 says that x and y are other. Nothing is other to itself, and nothing but the empty meaning is silent to all. H: all sums of what one holds.
1. `fact_or_name`    there is a y that is silent to all that is held and other to x, if and only if x is no sum of what is held. An act by y done twice turns the sign of all that is other to y, and of nothing else. So either the sign of x against what is held is fixed, or an act that nobody who holds H can notice turns it over.
2. `one_orbit`       take any number of things that are independent over what is held. Each table of signs for them is carried into each other one by such an act. So all tables are one orbit.
3. `even`            so a weight that no such act changes is the same for each table: 1 / 2^k. Nothing is left free.
4. `asked`, `as_it_was`, `turned`  an asking, by two acts. Who asks has p, q and r, with p other to q. Acted on by q and then by q + h + r, p becomes p + h + r. h and r stay as they were. What is other to h gets q + h + r added.
5. `two_who_ask`     two who ask the same h: their two records together are p + r + p' + r', all held. So whether they agree is a fact, and the same for both. `asked_twice` is the same with one asker.
6. `asked_between`   if x, other to h, is asked between by a third, the two records together are what is held and the very thing that is other to the third one's record. So who holds that record finds a name there.
7. `record_signed`, `agree_signed`  the same with signs, in any ring: the two who ask read one and the same sign. -/
open Finset BigOperators
namespace Asking
section space
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] [FiniteDimensional (ZMod 2) V] (B : LinearMap.BilinForm (ZMod 2) V) (sym : ∀ x y, B x y = B y x) (nd : B.Nondegenerate)
theorem two (a : ZMod 2) (h : a ≠ 0) : a = 1 := by revert h; revert a; decide
include sym nd
theorem one_orbit {k : ℕ} (H : Submodule (ZMod 2) V) (x : Fin k → V) (free : LinearIndependent (ZMod 2) fun i => H.mkQ (x i)) (t : Fin k → ZMod 2) : ∃ y, (∀ h ∈ H, B h y = 0) ∧ ∀ i, B (x i) y = t i := by
  classical
  obtain ⟨f, hf⟩ : ∃ f : (V ⧸ H) →ₗ[ZMod 2] ZMod 2, ∀ i, f (H.mkQ (x i)) = t i := by
    let b := Basis.extend free.coe_range
    have inj : Function.Injective fun i => H.mkQ (x i) := free.injective
    refine ⟨b.constr (ZMod 2) fun v => if h : ∃ i, H.mkQ (x i) = v.1 then t h.choose else 0, fun i => ?_⟩
    have mem : H.mkQ (x i) ∈ free.coe_range.extend (Set.subset_univ _) := free.coe_range.subset_extend _ ⟨i, rfl⟩
    have e : b ⟨H.mkQ (x i), mem⟩ = H.mkQ (x i) := by simp [b]
    have hh : ∃ j, H.mkQ (x j) = H.mkQ (x i) := ⟨i, rfl⟩
    conv_lhs => rw [← e]
    rw [Basis.constr_basis, dif_pos hh, inj hh.choose_spec]
  let y := (B.toDual nd).symm (f ∘ₗ H.mkQ)
  have hy : ∀ v, B y v = f (H.mkQ v) := fun v => by
    have e : B.toDual nd y = f ∘ₗ H.mkQ := (B.toDual nd).apply_symm_apply _
    exact congrArg (fun g => g v) e
  exact ⟨y, fun h hh => by rw [sym, hy, show H.mkQ h = 0 from (Submodule.Quotient.mk_eq_zero H).2 hh, map_zero], fun i => by rw [sym, hy, hf]⟩
theorem fact_or_name (H : Submodule (ZMod 2) V) (x : V) : (∃ y, (∀ h ∈ H, B h y = 0) ∧ B x y = 1) ↔ x ∉ H := by
  constructor
  · rintro ⟨y, h, hx⟩ m; rw [h x m] at hx; exact zero_ne_one hx
  · intro n
    have free : LinearIndependent (ZMod 2) fun _ : Fin 1 => H.mkQ x := by
      rw [linearIndependent_unique_iff]; exact fun e => n ((Submodule.Quotient.mk_eq_zero H).1 e)
    obtain ⟨y, a, b⟩ := one_orbit B sym nd H (fun _ : Fin 1 => x) free fun _ => 1
    exact ⟨y, a, b 0⟩
end space
theorem even {k : ℕ} (w : (Fin k → ZMod 2) → ℝ) (same : ∀ t s, w (s + t) = w s) (all : ∑ s, w s = 1) (s : Fin k → ZMod 2) : w s = 1 / 2 ^ k := by
  have h : ∀ t, w t = w s := fun t => by have := same (t - s) s; rwa [add_sub_cancel] at this
  rw [sum_congr rfl fun t _ => h t, sum_const, card_univ, Fintype.card_fun, ZMod.card, Fintype.card_fin, nsmul_eq_mul] at all
  rw [eq_div_iff (by positivity), mul_comm]; exact_mod_cast all
section acts
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : LinearMap.BilinForm (ZMod 2) V)
/-- what y makes of x: x + y if they are other, and x if not -/
def act (y x : V) : V := x + B x y • y
def asking (h q r x : V) : V := act B (q + h + r) (act B q x)
theorem twice (x : V) : x + x = 0 := by rw [← two_smul (ZMod 2) x, show (2 : ZMod 2) = 0 from rfl, zero_smul]
theorem asked (self : ∀ x, B x x = 0) (h p q r : V) (pq : B p q = 1) (ph : B p h = 0) (pr : B p r = 0) (qh : B q h = 0) (qr : B q r = 0) : asking B h q r p = p + h + r := by
  have e : B (p + q) (q + h + r) = 1 := by simp [pq, ph, pr, qh, qr, self]
  have t := twice q
  unfold asking act; rw [pq, one_smul, e, one_smul, show p + q + (q + h + r) = p + (q + q) + h + r by abel, t, add_zero]
theorem as_it_was (h q r z : V) (zq : B z q = 0) (zh : B z h = 0) (zr : B z r = 0) : asking B h q r z = z := by
  unfold asking act; rw [zq, zero_smul, add_zero, map_add, map_add, zq, zh, zr]; simp
theorem turned (h q r x : V) (xq : B x q = 0) (xh : B x h = 1) (xr : B x r = 0) : asking B h q r x = x + (q + h + r) := by
  unfold asking act; rw [xq, zero_smul, add_zero, map_add, map_add, xq, xh, xr]; simp
theorem two_who_ask (h p r p' r' : V) : (p + h + r) + (p' + h + r') = p + r + p' + r' := by
  have t := twice h; rw [show p + h + r + (p' + h + r') = p + r + p' + r' + (h + h) by abel, t, add_zero]
theorem asked_twice (h p r p' : V) : (p + h + r) + (p' + h + r) = p + p' := by
  have t := twice h; have s := twice r; rw [show p + h + r + (p' + h + r) = p + p' + (h + h) + (r + r) by abel, t, s, add_zero, add_zero]
/-- the third one has p₃, q₃, r₃ and asks x; its record is p₃ + x + r₃, and h becomes h + (q₃ + x + r₃) -/
theorem asked_between (self : ∀ x, B x x = 0) (h p r p' r' x p₃ q₃ r₃ : V) (pq : B p₃ q₃ = 1) (px : B p₃ x = 0) (pr : B p₃ r₃ = 0) (xq : B x q₃ = 0) (xr : B x r₃ = 0) (rx : B r₃ x = 0) (rq : B r₃ q₃ = 0) :
    (p + h + r) + (p' + (h + (q₃ + x + r₃)) + r') = (p + r + p' + r') + (q₃ + x + r₃) ∧ B (p₃ + x + r₃) (q₃ + x + r₃) = 1 := by
  refine ⟨?_, by simp [pq, px, pr, xq, xr, rx, rq, self]⟩
  have t := twice h; rw [show p + h + r + (p' + (h + (q₃ + x + r₃)) + r') = p + r + p' + r' + (q₃ + x + r₃) + (h + h) by abel, t, add_zero]
end acts
section signs
variable {R : Type*} [Ring R]
theorem record_signed (h p q r c : R) (sq : q * q = c) (cen : ∀ z, c * z = z * c) : p * q * (q * h * r) = c * (p * h * r) := by
  rw [show p * q * (q * h * r) = p * (q * q) * h * r by noncomm_ring, sq, ← cen p]; noncomm_ring
theorem agree_signed (h p r p' r' c s : R) (cc : c * c = 1) (cen : ∀ z, c * z = z * c) (hh : h * h = s) (scen : ∀ z, s * z = z * s) (hr : h * r = r * h) (hp' : h * p' = p' * h) :
    c * (p * h * r) * (c * (p' * h * r')) = s * (p * r * (p' * r')) := by
  have a : c * (p * h * r) * (c * (p' * h * r')) = (c * c) * (p * (h * r) * (p' * h) * r') := by rw [show c * (p * h * r) * (c * (p' * h * r')) = c * ((p * h * r) * c) * (p' * h * r') by noncomm_ring, ← cen]; noncomm_ring
  rw [a, cc, one_mul, hr, ← hp', show p * (r * h) * (h * p') * r' = p * r * (h * h) * p' * r' by noncomm_ring, hh, show p * r * s * p' * r' = p * r * (s * (p' * r')) by noncomm_ring, scen]
  rw [show s * (p * r * (p' * r')) = (s * (p * r)) * (p' * r') by noncomm_ring, scen]; rw [← scen (p' * r')]; noncomm_ring
end signs
end Asking
#print axioms Asking.one_orbit
#print axioms Asking.fact_or_name
#print axioms Asking.even
#print axioms Asking.asked
#print axioms Asking.as_it_was
#print axioms Asking.turned
#print axioms Asking.two_who_ask
#print axioms Asking.asked_twice
#print axioms Asking.asked_between
#print axioms Asking.record_signed
#print axioms Asking.agree_signed
