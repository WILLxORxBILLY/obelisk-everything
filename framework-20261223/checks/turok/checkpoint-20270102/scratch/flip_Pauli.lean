import Converse
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Module.Submodule.LinearMap
import Mathlib.Algebra.BigOperators.Fin

/-!
# Pauli lifts for the PairFold fixtures meet the hypotheses of `Converse.converse`

Grades: `G n = Fin n → ZMod 2`.  A comparison matrix `C` gives the form `form C u v = ∑ i j, u i * C i j * v j`.
Fix a field `K` with an element `i`, `i * i = -1`, and `2 ≠ 0`, and a matrix `L` with `L i j + L j i = C i j`
(for a symmetric `C` with zero diagonal, the upper triangle of `C`).  The lift of a grade `v` acts on functions
`G n → K` by a signed shift: `(E v f) w = χ (form L v (w + v)) * f (w + v)`, scaled by `sc v ∈ {1, i}` so that it
squares to 1.  `pauli_hyps` proves every hypothesis of `Converse.converse` except fullness, with the sign
`σ u v = χ (form C u v)`, i.e. `(-1) ^ B(u,v)`.  No matrix is computed: the proofs are algebra.

The fixtures are the comparison rows of the handoff `marked-geometry-check.mjs` (pin 20f037ea), with
`B(a,b) = parity(C·a AND b)`: rank 6 `C = [36,20,11,4,2,1]`, rank 8 `C = [22,41,73,134,97,146,148,104]`; row `r`
of the matrix below holds the bits of `C[r]`, lowest bit first.  Fullness comes from an inverse matrix mod 2.
`pairfold6` and `pairfold8`: on each fixture, if the two orders UV and VU act alike on every lift and the four
grades do not add up to nothing, the cross matrix of `B` is constant.  The sign pattern of step 286 is in
`TwistSign.lean`; this file closes the other direction on the actual fixtures.
-/

namespace Pauli
open Finset

abbrev G (n : ℕ) := Fin n → ZMod 2

/-- The form of a matrix over `ZMod 2`. -/
def form {n : ℕ} (C : Fin n → Fin n → ZMod 2) (u v : G n) : ZMod 2 := ∑ a, ∑ b, u a * C a b * v b

section form
variable {n : ℕ} (C : Fin n → Fin n → ZMod 2)

theorem form_add_left (u u' v : G n) : form C (u + u') v = form C u v + form C u' v := by
  simp only [form, Pi.add_apply, add_mul, Finset.sum_add_distrib]

theorem form_add_right (u v v' : G n) : form C u (v + v') = form C u v + form C u v' := by
  simp only [form, Pi.add_apply, mul_add, Finset.sum_add_distrib]

theorem form_zero_left (v : G n) : form C 0 v = 0 := by simp [form]

theorem form_zero_right (u : G n) : form C u 0 = 0 := by simp [form]

theorem form_sym_part (L : Fin n → Fin n → ZMod 2) (hL : ∀ a b, L a b + L b a = C a b) (u v : G n) :
    form L u v + form L v u = form C u v := by
  have hswap : form L v u = ∑ a, ∑ b, u a * L b a * v b := by
    unfold form; rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring
  rw [hswap, form, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [← hL a b]; ring

theorem form_single (a : Fin n) (v : G n) : form C (Pi.single a 1) v = ∑ b, C a b * v b := by
  unfold form
  rw [Finset.sum_eq_single a]
  · simp
  · intro b _ hb; simp [hb]
  · intro h; exact absurd (Finset.mem_univ a) h

end form

theorem zmod2_cases (t : ZMod 2) : t = 0 ∨ t = 1 := by revert t; decide

theorem add_self_G {n : ℕ} (a : G n) : a + a = 0 := by
  funext k; show a k + a k = 0
  rcases zmod2_cases (a k) with h | h <;> rw [h] <;> decide

variable {K : Type*} [Field K]

/-- `χ t = (-1) ^ t`. -/
def χ (t : ZMod 2) : K := if t = 0 then 1 else -1

theorem χ_zero : (χ 0 : K) = 1 := by simp [χ]

theorem χ_one : (χ 1 : K) = -1 := by simp [χ]

theorem χ_add (s t : ZMod 2) : (χ (s + t) : K) = χ s * χ t := by
  rcases zmod2_cases s with rfl | rfl <;> rcases zmod2_cases t with rfl | rfl <;>
    simp [χ, show (1 : ZMod 2) + 1 = 0 by decide]

theorem χ_inj (h2 : (2 : K) ≠ 0) {s t : ZMod 2} (h : (χ s : K) = χ t) : s = t := by
  rcases zmod2_cases s with rfl | rfl <;> rcases zmod2_cases t with rfl | rfl
  · rfl
  · rw [χ_zero, χ_one] at h; exact absurd (by linear_combination h : (2 : K) = 0) h2
  · rw [χ_zero, χ_one] at h; exact absurd (by linear_combination -h : (2 : K) = 0) h2
  · rfl

section lifts
variable {n : ℕ} (i : K) (L : Fin n → Fin n → ZMod 2)

variable (K) in
/-- The signed shift by `v`. -/
def E (v : G n) : Module.End K (G n → K) where
  toFun f := fun w => χ (form L (w + v) v) * f (w + v)
  map_add' f g := by funext w; simp only [Pi.add_apply]; ring
  map_smul' c f := by funext w; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- The scale that makes a lift square to 1. -/
def sc (v : G n) : K := if form L v v = 0 then 1 else i

/-- The Pauli lift of a grade. -/
def lift (v : G n) : Module.End K (G n → K) := sc i L v • E K L v

theorem E_apply (v : G n) (f : G n → K) (w : G n) : E K L v f w = χ (form L v (w + v)) * f (w + v) := rfl

theorem E_mul (v t : G n) : E K L v * E K L t = (χ (form L v t) : K) • E K L (v + t) := by
  apply LinearMap.ext; intro f; funext w
  show E K L v (E K L t f) w = χ (form L v t) * E K L (v + t) f w
  simp only [E_apply]
  rw [show w + v + t = w + (v + t) by abel]
  rw [show w + v = w + (v + t) + t by
      rw [show w + (v + t) + t = w + v + (t + t) by abel, add_self_G, add_zero]]
  set u := w + (v + t)
  rw [form_add_right, form_add_left, χ_add, χ_add]; ring

theorem E_zero : E K L (0 : G n) = 1 := by
  apply LinearMap.ext; intro f; funext w
  show χ (form L 0 (w + 0)) * f (w + 0) = f w
  rw [form_zero_left, χ_zero, one_mul, add_zero]

theorem sc_ne (hi : i * i = -1) (v : G n) : sc i L v ≠ 0 := by
  unfold sc; split_ifs
  · exact one_ne_zero
  · intro h0; rw [h0, zero_mul] at hi
    exact one_ne_zero (by linear_combination hi : (1 : K) = 0)

theorem lift_mul (u v : G n) : lift i L u * lift i L v = (sc i L u * sc i L v * χ (form L u v)) • E K L (u + v) := by
  rw [lift, lift, smul_mul_assoc, mul_smul_comm, E_mul, smul_smul, smul_smul]

/-- Every hypothesis of `Converse.converse` except fullness, for the Pauli lifts with `σ u v = χ (form C u v)`. -/
theorem pauli_hyps (C : Fin n → Fin n → ZMod 2) (hL : ∀ a b, L a b + L b a = C a b) (hi : i * i = -1) :
    LinearIndependent K (lift i L) ∧ (∀ v, lift i L v * lift i L v = 1) ∧ lift i L 0 = 1 ∧
    (∀ u v, lift i L u * lift i L v = (χ (form C u v) : K) • (lift i L v * lift i L u)) ∧
    (∀ u v, ∃ c : K, lift i L u * lift i L v = c • lift i L (u + v)) ∧ (∀ v : G n, v + v = 0) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, add_self_G⟩
  · -- independence: apply a combination to the point mass at 0 and read it at v
    rw [Fintype.linearIndependent_iff]
    intro g hg v
    let δ : G n → K := fun w => if w = 0 then 1 else 0
    have h := congrArg (fun F : Module.End K (G n → K) => F δ v) hg
    simp only [LinearMap.sum_apply, LinearMap.smul_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
      LinearMap.zero_apply, Pi.zero_apply, lift] at h
    rw [Finset.sum_eq_single v] at h
    · have hv : E K L v δ v = 1 := by
        rw [E_apply, add_self_G, form_zero_right, χ_zero, one_mul]; simp [δ]
      rw [hv, mul_one] at h
      rcases mul_eq_zero.mp h with h' | h'
      · exact h'
      · exact absurd h' (sc_ne i L hi v)
    · intro t _ ht
      have : E K L t δ v = 0 := by
        rw [E_apply]
        have : v + t ≠ 0 := by
          intro h0; apply ht
          have := congrArg (· + t) h0; simp only [zero_add] at this
          rw [add_assoc, add_self_G, add_zero] at this; exact this.symm
        simp [δ, this]
      rw [this, mul_zero, mul_zero]
    · intro h0; exact absurd (Finset.mem_univ v) h0
  · intro v
    rw [lift_mul, add_self_G, E_zero]
    have : sc i L v * sc i L v * χ (form L v v) = 1 := by
      unfold sc; split_ifs with h
      · rw [h, χ_zero]; ring
      · rcases zmod2_cases (form L v v) with h' | h'
        · exact absurd h' h
        · rw [h', χ_one, hi]; ring
    rw [this, one_smul]
  · rw [lift, E_zero]; simp [sc, form_zero_left]
  · intro u v
    rw [lift_mul, lift_mul, smul_smul, add_comm v u]
    congr 1
    have hsq : ∀ t : ZMod 2, (χ t : K) * χ t = 1 := fun t => by
      rw [← χ_add, show t + t = 0 by rcases zmod2_cases t with h | h <;> rw [h] <;> decide, χ_zero]
    rw [← form_sym_part C L hL u v, χ_add]
    linear_combination (-(sc i L u * sc i L v * χ (form L u v))) * hsq (form L v u)
  · intro u v
    refine ⟨sc i L u * sc i L v * χ (form L u v) * (sc i L (u + v))⁻¹, ?_⟩
    rw [lift_mul, lift, smul_smul, mul_assoc _ _ (sc i L (u + v)), inv_mul_cancel₀ (sc_ne i L hi _), mul_one]

end lifts

section general
variable {n : ℕ}

/-- The upper triangle of a matrix. -/
def upper (C : Fin n → Fin n → ZMod 2) : Fin n → Fin n → ZMod 2 := fun a b => if a < b then C a b else 0

theorem upper_sym (C : Fin n → Fin n → ZMod 2) (hs : ∀ a b, C a b = C b a) (hd : ∀ a, C a a = 0) :
    ∀ a b, upper C a b + upper C b a = C a b := by
  intro a b; unfold upper
  rcases lt_trichotomy a b with h | rfl | h
  · simp [h, not_lt.mpr h.le]
  · simp [hd]
  · simp [h, not_lt.mpr h.le, hs a b]

/-- A left inverse mod 2 makes the form full. -/
theorem full_of_inv (C N : Fin n → Fin n → ZMod 2) (hNC : ∀ a c, ∑ b, N a b * C b c = if a = c then 1 else 0) :
    ∀ v : G n, v ≠ 0 → ∃ u, (χ (form C u v) : K) = -1 := by
  intro v hv
  have hCv : ∃ a, ∑ b, C a b * v b ≠ 0 := by
    by_contra h; simp only [not_exists, ne_eq, not_not] at h; apply hv; funext c
    have hback : ∑ a, N c a * (∑ b, C a b * v b) = v c := by
      simp only [Finset.mul_sum]; rw [Finset.sum_comm]
      simp only [← mul_assoc, ← Finset.sum_mul, hNC, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ]
      rfl
    rw [← hback]; simp [h]
  obtain ⟨a, ha⟩ := hCv
  refine ⟨Pi.single a 1, ?_⟩
  rw [form_single]
  rcases zmod2_cases (∑ b, C a b * v b) with h | h
  · exact absurd h ha
  · rw [h, χ_one]

/-- **The converse on Pauli lifts.**  For a symmetric matrix `C` over `ZMod 2` with zero diagonal and a left inverse
`N`, the Pauli lifts meet every hypothesis of `Converse.converse`; so if the two orders UV and VU act alike on every lift
and `x + y + z + w ≠ 0`, the cross matrix `form C` on `{z, w} × {x, y}` is constant. -/
theorem pauli_converse (i : K) (hi : i * i = -1) (h2 : (2 : K) ≠ 0)
    (C N : Fin n → Fin n → ZMod 2) (hs : ∀ a b, C a b = C b a) (hd : ∀ a, C a a = 0)
    (hNC : ∀ a c, ∑ b, N a b * C b c = if a = c then 1 else 0)
    (x y z w : G n) (hxy : form C x y = 1) (hzw : form C z w = 1)
    (a b c d : K) (ha : a * a = 1) (hb : b * b = 1) (hc : c * c = 1) (hd' : d * d = 1)
    (hsame : ∀ u, ((a • lift i (upper C) x + b • lift i (upper C) y) * (c • lift i (upper C) z + d • lift i (upper C) w))
        * lift i (upper C) u * ((c • lift i (upper C) z + d • lift i (upper C) w) * (a • lift i (upper C) x + b • lift i (upper C) y))
      = ((c • lift i (upper C) z + d • lift i (upper C) w) * (a • lift i (upper C) x + b • lift i (upper C) y))
        * lift i (upper C) u * ((a • lift i (upper C) x + b • lift i (upper C) y) * (c • lift i (upper C) z + d • lift i (upper C) w)))
    (hnz : x + y + z + w ≠ 0) :
    form C z x = form C w x ∧ form C z x = form C z y ∧ form C z x = form C w y := by
  obtain ⟨hli, hsq, he0, hcomm, hprod, hV2⟩ := pauli_hyps i (upper C) C (upper_sym C hs hd) hi
  obtain ⟨k1, k2, k3⟩ := Converse.converse (lift i (upper C)) (fun u v => (χ (form C u v) : K)) h2 hli hsq he0 hcomm hprod
    (full_of_inv C N hNC) hV2 x y z w (by simp only [hxy, χ_one]) (by simp only [hzw, χ_one]) a b c d ha hb hc hd' hsame hnz
  exact ⟨χ_inj h2 k1, χ_inj h2 k2, χ_inj h2 k3⟩

end general

/-! ## The two PairFold fixtures (handoff `marked-geometry-check.mjs`, pin 20f037ea) -/

/-- Rank 6, `C = [36,20,11,4,2,1]`: row `r` holds the bits of `C[r]`, lowest first. -/
def C6 : Fin 6 → Fin 6 → ZMod 2 :=
  ![![0, 0, 1, 0, 0, 1], ![0, 0, 1, 0, 1, 0], ![1, 1, 0, 1, 0, 0], ![0, 0, 1, 0, 0, 0], ![0, 1, 0, 0, 0, 0], ![1, 0, 0, 0, 0, 0]]

/-- A left inverse of `C6` mod 2. -/
def N6 : Fin 6 → Fin 6 → ZMod 2 :=
  ![![0, 0, 0, 0, 0, 1], ![0, 0, 0, 0, 1, 0], ![0, 0, 0, 1, 0, 0], ![0, 0, 1, 0, 1, 1], ![0, 1, 0, 1, 0, 0], ![1, 0, 0, 1, 0, 0]]

/-- Rank 8, `C = [22,41,73,134,97,146,148,104]`. -/
def C8 : Fin 8 → Fin 8 → ZMod 2 :=
  ![![0, 1, 1, 0, 1, 0, 0, 0], ![1, 0, 0, 1, 0, 1, 0, 0], ![1, 0, 0, 1, 0, 0, 1, 0], ![0, 1, 1, 0, 0, 0, 0, 1],
    ![1, 0, 0, 0, 0, 1, 1, 0], ![0, 1, 0, 0, 1, 0, 0, 1], ![0, 0, 1, 0, 1, 0, 0, 1], ![0, 0, 0, 1, 0, 1, 1, 0]]

theorem C6_sym : ∀ a b, C6 a b = C6 b a := by decide
theorem C6_diag : ∀ a, C6 a a = 0 := by decide
theorem N6_C6 : ∀ a c, ∑ b, N6 a b * C6 b c = if a = c then 1 else 0 := by decide
theorem C8_sym : ∀ a b, C8 a b = C8 b a := by decide
theorem C8_diag : ∀ a, C8 a a = 0 := by decide
/-- `C8` is its own inverse mod 2. -/
theorem C8_C8 : ∀ a c, ∑ b, C8 a b * C8 b c = if a = c then 1 else 0 := by decide

variable {K : Type*} [Field K]

/-- Rank-6 fixture: equal action of UV and VU on every Pauli lift with `x + y + z + w ≠ 0` forces a constant cross matrix. -/
theorem pairfold6 (i : K) (hi : i * i = -1) (h2 : (2 : K) ≠ 0) (x y z w : G 6) (hxy : form C6 x y = 1)
    (hzw : form C6 z w = 1) (a b c d : K) (ha : a * a = 1) (hb : b * b = 1) (hc : c * c = 1) (hd : d * d = 1)
    (hsame : ∀ u, ((a • lift i (upper C6) x + b • lift i (upper C6) y) * (c • lift i (upper C6) z + d • lift i (upper C6) w))
        * lift i (upper C6) u * ((c • lift i (upper C6) z + d • lift i (upper C6) w) * (a • lift i (upper C6) x + b • lift i (upper C6) y))
      = ((c • lift i (upper C6) z + d • lift i (upper C6) w) * (a • lift i (upper C6) x + b • lift i (upper C6) y))
        * lift i (upper C6) u * ((a • lift i (upper C6) x + b • lift i (upper C6) y) * (c • lift i (upper C6) z + d • lift i (upper C6) w)))
    (hnz : x + y + z + w ≠ 0) :
    form C6 z x = form C6 w x ∧ form C6 z x = form C6 z y ∧ form C6 z x = form C6 w y :=
  pauli_converse i hi h2 C6 N6 C6_sym C6_diag N6_C6 x y z w hxy hzw a b c d ha hb hc hd hsame hnz

/-- Rank-8 fixture. -/
theorem pairfold8 (i : K) (hi : i * i = -1) (h2 : (2 : K) ≠ 0) (x y z w : G 8) (hxy : form C8 x y = 1)
    (hzw : form C8 z w = 1) (a b c d : K) (ha : a * a = 1) (hb : b * b = 1) (hc : c * c = 1) (hd : d * d = 1)
    (hsame : ∀ u, ((a • lift i (upper C8) x + b • lift i (upper C8) y) * (c • lift i (upper C8) z + d • lift i (upper C8) w))
        * lift i (upper C8) u * ((c • lift i (upper C8) z + d • lift i (upper C8) w) * (a • lift i (upper C8) x + b • lift i (upper C8) y))
      = ((c • lift i (upper C8) z + d • lift i (upper C8) w) * (a • lift i (upper C8) x + b • lift i (upper C8) y))
        * lift i (upper C8) u * ((a • lift i (upper C8) x + b • lift i (upper C8) y) * (c • lift i (upper C8) z + d • lift i (upper C8) w)))
    (hnz : x + y + z + w ≠ 0) :
    form C8 z x = form C8 w x ∧ form C8 z x = form C8 z y ∧ form C8 z x = form C8 w y :=
  pauli_converse i hi h2 C8 C8 C8_sym C8_diag C8_C8 x y z w hxy hzw a b c d ha hb hc hd hsame hnz

/-- The hypotheses on `K` can be met: `ZMod 5` with `i = 2`. -/
instance : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩
example : (2 : ZMod 5) * 2 = -1 ∧ (2 : ZMod 5) ≠ 0 := by decide

end Pauli

#print axioms Pauli.pauli_hyps
#print axioms Pauli.pauli_converse
#print axioms Pauli.pairfold6
#print axioms Pauli.pairfold8
