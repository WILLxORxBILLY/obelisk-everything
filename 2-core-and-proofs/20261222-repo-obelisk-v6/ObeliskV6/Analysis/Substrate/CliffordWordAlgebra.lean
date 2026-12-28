import ObeliskV6.Analysis.Substrate.CliffordWords

/-!
# Observable Clifford word algebras, lattice laws, and center-radical split

Mathlib (`ObeliskV6.Analysis.Substrate`).

Given any balanced Hermitian Clifford frame `F : BalancedData d ι` whose nonempty words are
traceless (`WordTraceless F`, proved for every cube frame `Cube.balancedCube d`), this module
constructs the represented `*`-subalgebra `wordAlgebra F S : StarSubalgebra ℂ (Mat ι)` associated
to any `ℤ/2`-linear word subspace `S : WordSubspace d`.

**Proved.**
* Multiplication and adjoint sign laws (`word_mul_word`, `word_conjTranspose_eq`,
  `word_mul_comm_sign`): `W_a * W_b = (-1)^{crossCount a b} W_{a ⊕ b}` and
  `W_a * W_b = (-1)^{commForm a b} W_b * W_a`, where `commForm` is the alternating bilinear
  commutation form on `WordSpace d = Fin d → ZMod 2`.
* Linear independence and dimension (`word_linearIndependent`, `finrank_wordAlgebra`):
  `dim_ℂ (wordAlgebra F S) = 2^{dim_{ℤ/2} S}`.
* Exact observable-algebra lattice (`wordAlgebra_le_iff`, `wordAlgebra_inf`, `wordAlgebra_sup`):
  `wordAlgebra F (S ⊓ T) = wordAlgebra F S ⊓ wordAlgebra F T` and
  `wordAlgebra F (S ⊔ T) = wordAlgebra F S ⊔ wordAlgebra F T`.
* Center, radical, and even quantum rank (`center_wordAlgebra`, `wordAlgebra_commutative_iff`,
  `wordAlgebra_factor_iff`, `even_quantumDim`, `quantumDim_mono`):
  `Z(wordAlgebra F S) = wordAlgebra F (wordRadical S)` and `dim_{ℤ/2} S - dim_{ℤ/2} (wordRadical S)`
  is even and monotone under subspace inclusion.
-/

namespace Obelisk.Substrate.CliffordWordAlgebra

open Obelisk.Substrate.CliffordCarrier
open Obelisk.Substrate.CliffordSign
open Matrix
open scoped BigOperators

noncomputable section

universe u

/-! ## Binary word space and mask bijection -/

abbrev WordSpace (d : Nat) := Fin d → ZMod 2
abbrev WordSubspace (d : Nat) := Submodule (ZMod 2) (WordSpace d)

def maskToVec {d : Nat} : CliffordSign.Mask d ≃ WordSpace d where
  toFun a i := if a i then 1 else 0
  invFun v i := decide (v i = 1)
  left_inv a := by
    ext i
    cases ha : a i <;> simp [ha]
  right_inv v := by
    ext i
    have hvi : v i = 0 ∨ v i = 1 := by
      have : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
      exact this (v i)
    rcases hvi with h | h <;> simp [h]

abbrev vecToMask {d : Nat} : WordSpace d ≃ CliffordSign.Mask d := maskToVec.symm

@[simp] theorem maskToVec_zero (d : Nat) : maskToVec (zeroMask d) = 0 := by
  ext i
  simp [maskToVec, zeroMask]

@[simp] theorem maskToVec_xor {d : Nat} (a b : CliffordSign.Mask d) :
    maskToVec (xorMask a b) = maskToVec a + maskToVec b := by
  ext i
  cases ha : a i <;> cases hb : b i <;> simp [maskToVec, xorMask, ha, hb] <;> decide

@[simp] theorem vecToMask_zero (d : Nat) : vecToMask (0 : WordSpace d) = zeroMask d := by
  ext i
  simp [vecToMask, maskToVec, zeroMask]

@[simp] theorem vecToMask_add {d : Nat} (u v : WordSpace d) :
    vecToMask (u + v) = xorMask (vecToMask u) (vecToMask v) := by
  apply maskToVec.injective
  simp

@[simp] theorem maskToVec_tail {d : Nat} (a : CliffordSign.Mask (d + 1)) :
    maskToVec (Fin.tail a) = Fin.tail (maskToVec a) := rfl

theorem xorMask_comm {d : Nat} (a b : CliffordSign.Mask d) :
    xorMask a b = xorMask b a := by
  funext i
  exact Bool.xor_comm (a i) (b i)

/-! ## Word multiplication, adjoint, and commutation form -/

def popcount : {d : Nat} → CliffordSign.Mask d → Nat
  | 0, _ => 0
  | _ + 1, a => (if a 0 then 1 else 0) + popcount (Fin.tail a)

def crossCount : {d : Nat} → CliffordSign.Mask d → CliffordSign.Mask d → Nat
  | 0, _, _ => 0
  | _ + 1, a, b =>
      (if b 0 then popcount (Fin.tail a) else 0) + crossCount (Fin.tail a) (Fin.tail b)

def revCount : {d : Nat} → CliffordSign.Mask d → Nat
  | 0, _ => 0
  | _ + 1, a => (if a 0 then popcount (Fin.tail a) else 0) + revCount (Fin.tail a)

@[simp] theorem popcount_zero (d : Nat) : popcount (zeroMask d) = 0 := by
  induction d with
  | zero => rfl
  | succ d ih =>
      have ht : Fin.tail (zeroMask (d + 1)) = zeroMask d := rfl
      simp [popcount, zeroMask, ht, ih]

@[simp] theorem crossCount_zero_left {d : Nat} (b : CliffordSign.Mask d) :
    crossCount (zeroMask d) b = 0 := by
  induction d with
  | zero => rfl
  | succ d ih =>
      have ht : Fin.tail (zeroMask (d + 1)) = zeroMask d := rfl
      simp [crossCount, ht, popcount_zero, ih]

@[simp] theorem crossCount_zero_right {d : Nat} (a : CliffordSign.Mask d) :
    crossCount a (zeroMask d) = 0 := by
  induction d with
  | zero => rfl
  | succ d ih =>
      have ht : Fin.tail (zeroMask (d + 1)) = zeroMask d := rfl
      simp [crossCount, zeroMask, ht, ih]

theorem gen_anticomm_pair {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (F : BalancedData d ι) {i j : Fin d} (hij : i ≠ j) :
    CliffordSign.gen F i * CliffordSign.gen F j =
      -(CliffordSign.gen F j * CliffordSign.gen F i) := by
  have h := F.anticomm (axis i) (axis j)
  have hz : dot (axis i) (axis j) = 0 := by
    rw [dot_axis_right]
    simp [axis, Ne.symm hij]
  rw [hz] at h
  change CliffordSign.gen F i * CliffordSign.gen F j +
      CliffordSign.gen F j * CliffordSign.gen F i = (2 * 0 : ℝ) • (1 : Mat ι) at h
  simp only [mul_zero, zero_smul] at h
  exact eq_neg_of_add_eq_zero_left h

private theorem word_mul_head {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (K : Fin d → Mat ι) (A : Mat ι)
    (hanti : ∀ i, K i * A = -(A * K i))
    (a : CliffordSign.Mask d) :
    CliffordSign.word K a * A = ((-1 : ℂ) ^ popcount a) • (A * CliffordSign.word K a) := by
  induction d with
  | zero => simp [CliffordSign.word, popcount]
  | succ d ih =>
      have ih' := ih (Fin.tail K) (fun i => hanti i.succ) (Fin.tail a)
      change ((if a 0 then K 0 else 1) * CliffordSign.word (Fin.tail K) (Fin.tail a)) * A =
        ((-1 : ℂ) ^ ((if a 0 then 1 else 0) + popcount (Fin.tail a))) •
          (A * ((if a 0 then K 0 else 1) * CliffordSign.word (Fin.tail K) (Fin.tail a)))
      rw [mul_assoc, ih', mul_smul_comm]
      by_cases ha0 : a 0 = true
      · simp only [ha0, ↓reduceIte, pow_add, pow_one, ← mul_assoc, hanti 0, neg_mul,
          smul_neg, neg_smul, one_mul]
      · simp [ha0]

private theorem word_mul_word_aux {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (K : Fin d → Mat ι)
    (hsq : ∀ i, K i * K i = 1)
    (hanti : ∀ i j, i ≠ j → K i * K j = -(K j * K i))
    (a b : CliffordSign.Mask d) :
    CliffordSign.word K a * CliffordSign.word K b =
      ((-1 : ℂ) ^ crossCount a b) • CliffordSign.word K (xorMask a b) := by
  induction d with
  | zero => simp [CliffordSign.word, crossCount]
  | succ d ih =>
      have ih' := ih (Fin.tail K) (fun i => hsq i.succ)
        (fun i j hij => hanti i.succ j.succ (fun h => hij (Fin.succ_injective _ h)))
        (Fin.tail a) (Fin.tail b)
      change ((if a 0 then K 0 else 1) * CliffordSign.word (Fin.tail K) (Fin.tail a)) *
          ((if b 0 then K 0 else 1) * CliffordSign.word (Fin.tail K) (Fin.tail b)) =
        ((-1 : ℂ) ^ ((if b 0 then popcount (Fin.tail a) else 0) +
          crossCount (Fin.tail a) (Fin.tail b))) •
          ((if xor (a 0) (b 0) then K 0 else 1) *
            CliffordSign.word (Fin.tail K) (Fin.tail (xorMask a b)))
      have htail : Fin.tail (xorMask a b) = xorMask (Fin.tail a) (Fin.tail b) := rfl
      rw [htail]
      cases hb0 : b 0
      · simp only [Bool.false_eq_true, ↓reduceIte, one_mul, zero_add, Bool.xor_false]
        rw [mul_assoc, ih', mul_smul_comm]
      · simp only [↓reduceIte, pow_add]
        have hhead := word_mul_head (Fin.tail K) (K 0)
          (fun i => hanti i.succ 0 (Fin.succ_ne_zero i)) (Fin.tail a)
        calc
          (if a 0 then K 0 else 1) * CliffordSign.word (Fin.tail K) (Fin.tail a) *
              (K 0 * CliffordSign.word (Fin.tail K) (Fin.tail b)) =
            (if a 0 then K 0 else 1) * (CliffordSign.word (Fin.tail K) (Fin.tail a) * K 0) *
              CliffordSign.word (Fin.tail K) (Fin.tail b) := by noncomm_ring
          _ = ((-1 : ℂ) ^ popcount (Fin.tail a)) •
              (((if a 0 then K 0 else 1) * K 0) *
                (CliffordSign.word (Fin.tail K) (Fin.tail a) *
                  CliffordSign.word (Fin.tail K) (Fin.tail b))) := by
              rw [hhead, mul_smul_comm, smul_mul_assoc]
              simp only [mul_assoc]
          _ = ((-1 : ℂ) ^ popcount (Fin.tail a) * (-1 : ℂ) ^ crossCount (Fin.tail a) (Fin.tail b)) •
              ((if xor (a 0) true then K 0 else 1) *
                CliffordSign.word (Fin.tail K) (xorMask (Fin.tail a) (Fin.tail b))) := by
              rw [ih', mul_smul_comm, smul_smul]
              cases ha0 : a 0 <;> simp [hsq 0]

theorem word_mul_word {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (F : BalancedData d ι) (a b : CliffordSign.Mask d) :
    CliffordSign.word (CliffordSign.gen F) a * CliffordSign.word (CliffordSign.gen F) b =
      ((-1 : ℂ) ^ crossCount a b) • CliffordSign.word (CliffordSign.gen F) (xorMask a b) :=
  word_mul_word_aux (CliffordSign.gen F) (gen_square F) (fun _ _ h => gen_anticomm_pair F h) a b

private theorem word_conjTranspose_aux {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (K : Fin d → Mat ι)
    (hh : ∀ i, (K i)ᴴ = K i)
    (hanti : ∀ i j, i ≠ j → K i * K j = -(K j * K i))
    (a : CliffordSign.Mask d) :
    (CliffordSign.word K a)ᴴ = ((-1 : ℂ) ^ revCount a) • CliffordSign.word K a := by
  induction d with
  | zero => simp [CliffordSign.word, revCount]
  | succ d ih =>
      have ih' := ih (Fin.tail K) (fun i => hh i.succ)
        (fun i j hij => hanti i.succ j.succ (fun h => hij (Fin.succ_injective _ h))) (Fin.tail a)
      change ((if a 0 then K 0 else 1) * CliffordSign.word (Fin.tail K) (Fin.tail a))ᴴ =
        ((-1 : ℂ) ^ ((if a 0 then popcount (Fin.tail a) else 0) + revCount (Fin.tail a))) •
          ((if a 0 then K 0 else 1) * CliffordSign.word (Fin.tail K) (Fin.tail a))
      rw [Matrix.conjTranspose_mul, ih', smul_mul_assoc]
      cases ha0 : a 0
      · simp
      · simp only [↓reduceIte, hh 0, pow_add, mul_comm ((-1 : ℂ) ^ popcount (Fin.tail a))]
        rw [word_mul_head (Fin.tail K) (K 0) (fun i => hanti i.succ 0 (Fin.succ_ne_zero i)) (Fin.tail a),
          smul_smul, mul_comm ((-1 : ℂ) ^ revCount (Fin.tail a))]

theorem word_conjTranspose_eq {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (F : BalancedData d ι) (a : CliffordSign.Mask d) :
    (CliffordSign.word (CliffordSign.gen F) a)ᴴ =
      ((-1 : ℂ) ^ revCount a) • CliffordSign.word (CliffordSign.gen F) a :=
  word_conjTranspose_aux (CliffordSign.gen F) (gen_hermitian F)
    (fun _ _ h => gen_anticomm_pair F h) a

/-- Alternating bilinear commutation form on `WordSpace d`:
`commForm u v = (∑ i, u i) * (∑ j, v j) - ∑ i, u i * v i`. -/
def commForm (d : Nat) : WordSpace d →ₗ[ZMod 2] WordSpace d →ₗ[ZMod 2] ZMod 2 where
  toFun u :=
    { toFun := fun v => (∑ i, u i) * (∑ j, v j) - ∑ i, u i * v i
      map_add' := fun v w => by
        simp only [Pi.add_apply, Finset.sum_add_distrib, mul_add]
        ring
      map_smul' := fun c v => by
        simp only [Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum, RingHom.id_apply]
        have h : (∑ i, u i * (c * v i)) = c * ∑ i, u i * v i := by
          simp_rw [← mul_assoc, mul_comm _ c, mul_assoc, ← Finset.mul_sum]
        rw [h]
        ring }
  map_add' u₁ u₂ := by
    apply LinearMap.ext
    intro v
    simp only [LinearMap.coe_mk, AddHom.coe_mk, LinearMap.add_apply,
      Pi.add_apply, add_mul, Finset.sum_add_distrib]
    ring
  map_smul' c u := by
    apply LinearMap.ext
    intro v
    simp only [LinearMap.coe_mk, AddHom.coe_mk, LinearMap.smul_apply,
      Pi.smul_apply, smul_eq_mul, mul_assoc, ← Finset.mul_sum, RingHom.id_apply]
    ring

theorem commForm_apply {d : Nat} (u v : WordSpace d) :
    commForm d u v = (∑ i, u i) * (∑ j, v j) - ∑ i, u i * v i := rfl

theorem commForm_symm {d : Nat} (u v : WordSpace d) :
    commForm d u v = commForm d v u := by
  simp only [commForm_apply, mul_comm]

theorem commForm_self {d : Nat} (u : WordSpace d) :
    commForm d u u = 0 := by
  rw [commForm_apply]
  have hz2 : ∀ x : ZMod 2, x * x = x := by decide
  have hsq : ∀ i : Fin d, u i * u i = u i := fun i => hz2 (u i)
  have hS : (∑ i, u i) * (∑ j, u j) = ∑ i, u i := hz2 _
  rw [hS]
  simp_rw [hsq]
  exact sub_self _

private theorem popcount_cast_zmod2 {d : Nat} (a : CliffordSign.Mask d) :
    (popcount a : ZMod 2) = ∑ i, maskToVec a i := by
  induction d with
  | zero => simp [popcount]
  | succ d ih =>
      rw [popcount, Nat.cast_add, ih (Fin.tail a), Fin.sum_univ_succ]
      congr 1
      cases ha : a 0 <;> simp [maskToVec, ha]

theorem crossCount_add_symm_mod2 {d : Nat} (a b : CliffordSign.Mask d) :
    ((crossCount a b + crossCount b a : Nat) : ZMod 2) =
      commForm d (maskToVec a) (maskToVec b) := by
  induction d with
  | zero => simp [crossCount, commForm_apply]
  | succ d ih =>
      have ih' := ih (Fin.tail a) (Fin.tail b)
      rw [crossCount, crossCount, commForm_apply, Fin.sum_univ_succ, Fin.sum_univ_succ,
        Fin.sum_univ_succ]
      have hcomm : commForm d (maskToVec (Fin.tail a)) (maskToVec (Fin.tail b)) =
          (∑ i, maskToVec (Fin.tail a) i) * (∑ j, maskToVec (Fin.tail b) j) -
            ∑ i, maskToVec (Fin.tail a) i * maskToVec (Fin.tail b) i := rfl
      rw [hcomm] at ih'
      push_cast
      have hpa := popcount_cast_zmod2 (Fin.tail a)
      have hpb := popcount_cast_zmod2 (Fin.tail b)
      have ha0 : (if a 0 = true then (popcount (Fin.tail b) : ZMod 2) else 0) =
          maskToVec a 0 * ∑ i, maskToVec (Fin.tail b) i := by
        cases ha : a 0 <;> simp [maskToVec, ha, hpb]
      have hb0 : (if b 0 = true then (popcount (Fin.tail a) : ZMod 2) else 0) =
          maskToVec b 0 * ∑ i, maskToVec (Fin.tail a) i := by
        cases hb : b 0 <;> simp [maskToVec, hb, hpa]
      have hcross : (crossCount (Fin.tail a) (Fin.tail b) : ZMod 2) +
          (crossCount (Fin.tail b) (Fin.tail a) : ZMod 2) =
          (∑ i, maskToVec (Fin.tail a) i) * (∑ j, maskToVec (Fin.tail b) j) -
            ∑ i, maskToVec (Fin.tail a) i * maskToVec (Fin.tail b) i := by
        simpa [Nat.cast_add] using ih'
      have hsum_a : (∑ i : Fin d, maskToVec a i.succ) = ∑ i : Fin d, maskToVec (Fin.tail a) i := rfl
      have hsum_b : (∑ i : Fin d, maskToVec b i.succ) = ∑ i : Fin d, maskToVec (Fin.tail b) i := rfl
      have hsum_ab : (∑ i : Fin d, maskToVec a i.succ * maskToVec b i.succ) =
          ∑ i : Fin d, maskToVec (Fin.tail a) i * maskToVec (Fin.tail b) i := rfl
      rw [hsum_a, hsum_b, hsum_ab]
      linear_combination ha0 + hb0 + hcross

private theorem neg_one_pow_eq_ite (m : Nat) :
    (-1 : ℂ) ^ m = if (m : ZMod 2) = 0 then 1 else -1 := by
  induction m with
  | zero => simp
  | succ m ih =>
      rw [pow_succ, ih, Nat.cast_succ]
      have h2 : (1 + 1 : ZMod 2) = 0 := rfl
      rcases (by decide : ∀ x : ZMod 2, x = 0 ∨ x = 1) (m : ZMod 2) with h | h <;>
        simp [h, h2]

private theorem neg_one_pow_eq_of_zmod2 {m n : Nat} (h : (m : ZMod 2) = (n : ZMod 2)) :
    (-1 : ℂ) ^ m = (-1 : ℂ) ^ n := by
  rw [neg_one_pow_eq_ite m, neg_one_pow_eq_ite n, h]

theorem word_mul_comm_sign {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (F : BalancedData d ι) (a b : CliffordSign.Mask d) :
    CliffordSign.word (CliffordSign.gen F) a * CliffordSign.word (CliffordSign.gen F) b =
      ((-1 : ℂ) ^ (commForm d (maskToVec a) (maskToVec b)).val) •
        (CliffordSign.word (CliffordSign.gen F) b * CliffordSign.word (CliffordSign.gen F) a) := by
  rw [word_mul_word, word_mul_word, xorMask_comm, smul_smul, ← pow_add]
  have hmod : (((commForm d (maskToVec a) (maskToVec b)).val + crossCount b a : Nat) : ZMod 2) =
      (crossCount a b : ZMod 2) := by
    push_cast
    rw [ZMod.natCast_zmod_val, ← crossCount_add_symm_mod2 a b]
    push_cast
    have h2 : (2 : ZMod 2) = 0 := rfl
    linear_combination (crossCount b a : ZMod 2) * h2
  rw [neg_one_pow_eq_of_zmod2 hmod.symm]

/-! ## Represented word *-subalgebras and exact dimension -/

def wordCoord {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (F : BalancedData d ι) (A : Mat ι) (a : CliffordSign.Mask d) : ℂ :=
  ((Fintype.card ι : ℂ)⁻¹) * (A * (CliffordSign.word (CliffordSign.gen F) a)ᴴ).trace

theorem wordCoord_word {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (a b : CliffordSign.Mask d) :
    wordCoord F (CliffordSign.word (CliffordSign.gen F) a) b = if a = b then 1 else 0 := by
  unfold wordCoord
  rw [word_orthogonal F hF a b]
  have hc : (Fintype.card ι : ℂ) ≠ 0 := by
    exact_mod_cast (ne_of_gt (BalancedData.card_pos (ι := ι)))
  by_cases h : a = b <;> simp [h, hc]

theorem word_linearIndependent {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) :
    LinearIndependent ℂ (fun a : CliffordSign.Mask d => CliffordSign.word (CliffordSign.gen F) a) := by
  rw [Fintype.linearIndependent_iff]
  intro c hc b
  have hsum : (∑ a, c a • CliffordSign.word (CliffordSign.gen F) a) *
      (CliffordSign.word (CliffordSign.gen F) b)ᴴ = 0 := by
    rw [hc, zero_mul]
  have htr := congrArg Matrix.trace hsum
  rw [Finset.sum_mul, Matrix.trace_sum, Matrix.trace_zero] at htr
  simp_rw [smul_mul_assoc, Matrix.trace_smul, word_orthogonal F hF, smul_eq_mul] at htr
  rw [Finset.sum_eq_single b] at htr
  · rw [ite_eq_left rfl] at htr
    have hc0 : (Fintype.card ι : ℂ) ≠ 0 := by
      exact_mod_cast (ne_of_gt (BalancedData.card_pos (ι := ι)))
    exact (mul_eq_zero.mp htr).resolve_right hc0
  · intro a _ ha
    simp [ha]
  · intro hb
    exact False.elim (hb (Finset.mem_univ b))

/-- The carrier set of the represented word subalgebra for `S : WordSubspace d`. -/
def wordSet {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (F : BalancedData d ι) (S : WordSubspace d) : Set (Mat ι) :=
  {A | ∃ c : CliffordSign.Mask d → ℂ,
    (∀ a, maskToVec a ∉ S → c a = 0) ∧
      A = ∑ a, c a • CliffordSign.word (CliffordSign.gen F) a}

theorem mem_wordSet_of_mem {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (F : BalancedData d ι) {S : WordSubspace d} {a : CliffordSign.Mask d}
    (ha : maskToVec a ∈ S) :
    CliffordSign.word (CliffordSign.gen F) a ∈ wordSet F S := by
  classical
  refine ⟨fun b => if b = a then 1 else 0, ?_, ?_⟩
  · intro b hb
    simp [show b ≠ a from fun h => hb (h ▸ ha)]
  · rw [Finset.sum_eq_single a]
    · simp
    · intro b _ hb
      simp [hb]
    · intro hmem
      exact False.elim (hmem (Finset.mem_univ a))

/-- The represented `*`-subalgebra generated by `{W_a | a ∈ S}`. -/
def wordAlgebra {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (F : BalancedData d ι) (S : WordSubspace d) : StarSubalgebra ℂ (Mat ι) where
  carrier := wordSet F S
  zero_mem' := ⟨0, fun _ _ => rfl, by simp⟩
  add_mem' := by
    rintro A B ⟨c₁, hc₁, rfl⟩ ⟨c₂, hc₂, rfl⟩
    refine ⟨fun a => c₁ a + c₂ a, fun a ha => by simp [hc₁ a ha, hc₂ a ha], ?_⟩
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro a _
    rw [add_smul]
  algebraMap_mem' r := by
    classical
    refine ⟨fun a => if a = zeroMask d then r else 0, ?_, ?_⟩
    · intro a ha
      have hne : a ≠ zeroMask d := by
        intro h
        apply ha
        rw [h, maskToVec_zero]
        exact S.zero_mem
      simp [hne]
    · rw [Finset.sum_eq_single (zeroMask d)]
      · simp [Algebra.algebraMap_eq_smul_one]
      · intro a _ ha
        simp [ha]
      · intro hmem
        exact False.elim (hmem (Finset.mem_univ _))
  mul_mem' := by
    rintro A B ⟨c₁, hc₁, rfl⟩ ⟨c₂, hc₂, rfl⟩
    classical
    refine ⟨fun e => ∑ a, ∑ b, if xorMask a b = e then
        ((-1 : ℂ) ^ crossCount a b) * (c₁ a * c₂ b) else 0, ?_, ?_⟩
    · intro e he
      apply Finset.sum_eq_zero
      intro a _
      apply Finset.sum_eq_zero
      intro b _
      split_ifs with h
      · by_cases ha : maskToVec a ∈ S
        · by_cases hb : maskToVec b ∈ S
          · exfalso
            apply he
            rw [← h, maskToVec_xor]
            exact S.add_mem ha hb
          · simp [hc₂ b hb]
        · simp [hc₁ a ha]
      · rfl
    · rw [Finset.sum_mul]
      simp_rw [Finset.mul_sum, smul_mul_smul_comm, word_mul_word]
      calc
        ∑ a, ∑ b, (c₁ a * c₂ b) •
            (((-1 : ℂ) ^ crossCount a b) • CliffordSign.word (CliffordSign.gen F) (xorMask a b)) =
          ∑ a, ∑ b, (((-1 : ℂ) ^ crossCount a b) * (c₁ a * c₂ b)) •
            CliffordSign.word (CliffordSign.gen F) (xorMask a b) := by
              apply Finset.sum_congr rfl
              intro a _
              apply Finset.sum_congr rfl
              intro b _
              rw [smul_smul, mul_comm]
        _ = ∑ e, (∑ a, ∑ b, (if xorMask a b = e then
              ((-1 : ℂ) ^ crossCount a b) * (c₁ a * c₂ b) else 0)) •
              CliffordSign.word (CliffordSign.gen F) e := by
              have hstep : ∀ a b, (((-1 : ℂ) ^ crossCount a b) * (c₁ a * c₂ b)) •
                  CliffordSign.word (CliffordSign.gen F) (xorMask a b) =
                ∑ e, (if xorMask a b = e then
                  ((-1 : ℂ) ^ crossCount a b) * (c₁ a * c₂ b) else 0) •
                  CliffordSign.word (CliffordSign.gen F) e := fun a b => by
                rw [Finset.sum_eq_single (xorMask a b)]
                · simp
                · intro e _ he
                  simp [Ne.symm he]
                · intro hmem
                  exact False.elim (hmem (Finset.mem_univ _))
              simp_rw [hstep]
              conv_lhs =>
                enter [2, a]
                rw [Finset.sum_comm]
              rw [Finset.sum_comm]
              simp_rw [← Finset.sum_smul]
  star_mem' := by
    rintro A ⟨c, hc, rfl⟩
    refine ⟨fun a => star (c a) * ((-1 : ℂ) ^ revCount a), ?_, ?_⟩
    · intro a ha
      simp [hc a ha]
    · change (∑ a, c a • CliffordSign.word (CliffordSign.gen F) a)ᴴ = _
      rw [conjTranspose_sum]
      apply Finset.sum_congr rfl
      intro a _
      rw [conjTranspose_smul, word_conjTranspose_eq, smul_smul]

theorem word_mem_wordAlgebra {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (F : BalancedData d ι) {S : WordSubspace d} {a : CliffordSign.Mask d}
    (ha : maskToVec a ∈ S) :
    CliffordSign.word (CliffordSign.gen F) a ∈ wordAlgebra F S :=
  mem_wordSet_of_mem F ha

theorem mem_wordAlgebra_iff {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (F : BalancedData d ι) (S : WordSubspace d) (A : Mat ι) :
    A ∈ wordAlgebra F S ↔
      ∃ c : CliffordSign.Mask d → ℂ,
        (∀ a, maskToVec a ∉ S → c a = 0) ∧
          A = ∑ a, c a • CliffordSign.word (CliffordSign.gen F) a := Iff.rfl

theorem wordCoord_eq_zero_of_mem_wordAlgebra {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (S : WordSubspace d)
    {A : Mat ι} (hA : A ∈ wordAlgebra F S) {a : CliffordSign.Mask d} (ha : maskToVec a ∉ S) :
    wordCoord F A a = 0 := by
  rcases hA with ⟨c, hc, rfl⟩
  unfold wordCoord
  rw [Finset.sum_mul, Matrix.trace_sum]
  simp_rw [smul_mul_assoc, Matrix.trace_smul, word_orthogonal F hF, smul_eq_mul]
  rw [Finset.sum_eq_single a]
  · simp [hc a ha]
  · intro b _ hb
    simp [hb]
  · intro hmem
    exact False.elim (hmem (Finset.mem_univ a))

theorem sum_wordCoord_eq_of_mem {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (S : WordSubspace d)
    {A : Mat ι} (hA : A ∈ wordAlgebra F S) :
    A = ∑ a, wordCoord F A a • CliffordSign.word (CliffordSign.gen F) a := by
  rcases hA with ⟨c, _, rfl⟩
  apply Finset.sum_congr rfl
  intro a _
  congr 1
  unfold wordCoord
  rw [Finset.sum_mul, Matrix.trace_sum]
  simp_rw [smul_mul_assoc, Matrix.trace_smul, word_orthogonal F hF, smul_eq_mul]
  rw [Finset.sum_eq_single a]
  · rw [ite_eq_left rfl]
    have hc0 : (Fintype.card ι : ℂ) ≠ 0 := by
      exact_mod_cast (ne_of_gt (BalancedData.card_pos (ι := ι)))
    field_simp [hc0]
  · intro b _ hb
    simp [hb]
  · intro hmem
    exact False.elim (hmem (Finset.mem_univ a))

theorem mem_wordAlgebra_iff_coords {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (S : WordSubspace d) (A : Mat ι) :
    A ∈ wordAlgebra F S ↔
      (∀ a, maskToVec a ∉ S → wordCoord F A a = 0) ∧
        A = ∑ a, wordCoord F A a • CliffordSign.word (CliffordSign.gen F) a := by
  constructor
  · intro hA
    exact ⟨fun a ha => wordCoord_eq_zero_of_mem_wordAlgebra F hF S hA ha,
      sum_wordCoord_eq_of_mem F hF S hA⟩
  · rintro ⟨hc, hsum⟩
    exact ⟨wordCoord F A, hc, hsum⟩

theorem wordAlgebra_toSubmodule_eq_span {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι]
    (F : BalancedData d ι) (S : WordSubspace d) :
    Submodule.restrictScalars ℂ (wordAlgebra F S).toSubmodule =
      Submodule.span ℂ ((fun a : {a : CliffordSign.Mask d // maskToVec a ∈ S} =>
        CliffordSign.word (CliffordSign.gen F) a.1) '' Set.univ) := by
  classical
  apply le_antisymm
  · rintro A ⟨c, hc, rfl⟩
    change (∑ a, c a • CliffordSign.word (CliffordSign.gen F) a) ∈ _
    apply Submodule.sum_mem
    intro a _
    by_cases ha : maskToVec a ∈ S
    · apply Submodule.smul_mem
      apply Submodule.subset_span
      exact ⟨⟨a, ha⟩, Set.mem_univ _, rfl⟩
    · rw [hc a ha, zero_smul]
      exact Submodule.zero_mem _
  · exact Submodule.span_le.mpr (by
      rintro A ⟨⟨a, ha⟩, -, rfl⟩
      exact word_mem_wordAlgebra F ha)

theorem card_wordSubspace {d : Nat} (S : WordSubspace d) [Fintype S] :
    Fintype.card S = 2 ^ Module.finrank (ZMod 2) S := by
  have hcard := Module.card_eq_pow_finrank (K := ZMod 2) (V := S)
  simpa [ZMod.card] using hcard

theorem finrank_wordAlgebra {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (S : WordSubspace d) :
    Module.finrank ℂ (wordAlgebra F S) = 2 ^ Module.finrank (ZMod 2) S := by
  classical
  let _ : Fintype S := Fintype.ofFinite S
  let _ : Fintype {a : CliffordSign.Mask d // maskToVec a ∈ S} := Subtype.fintype _
  have hli : LinearIndependent ℂ (fun a : {a : CliffordSign.Mask d // maskToVec a ∈ S} =>
      CliffordSign.word (CliffordSign.gen F) a.1) :=
    (word_linearIndependent F hF).comp Subtype.val Subtype.val_injective
  have hspan : Submodule.span ℂ (Set.range (fun a : {a : CliffordSign.Mask d // maskToVec a ∈ S} =>
      CliffordSign.word (CliffordSign.gen F) a.1)) =
      Submodule.restrictScalars ℂ (wordAlgebra F S).toSubmodule := by
    rw [← Set.image_univ, ← wordAlgebra_toSubmodule_eq_span F S]
  have hfr : Module.finrank ℂ (Submodule.restrictScalars ℂ (wordAlgebra F S).toSubmodule) =
      Fintype.card {a : CliffordSign.Mask d // maskToVec a ∈ S} := by
    have h := finrank_span_eq_card hli
    rw [hspan] at h
    exact h
  have heq : Fintype.card {a : CliffordSign.Mask d // maskToVec a ∈ S} = Fintype.card S := by
    apply Fintype.card_congr
    exact
      { toFun := fun ⟨a, ha⟩ => ⟨maskToVec a, ha⟩
        invFun := fun ⟨v, hv⟩ => ⟨vecToMask v, by simpa using hv⟩
        left_inv := fun ⟨a, _⟩ => by simp
        right_inv := fun ⟨v, _⟩ => by simp }
  rw [show Module.finrank ℂ (wordAlgebra F S) =
      Module.finrank ℂ (Submodule.restrictScalars ℂ (wordAlgebra F S).toSubmodule) from rfl,
    hfr, heq, card_wordSubspace]

/-! ## Exact observable-algebra lattice laws -/

theorem wordAlgebra_mono {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (F : BalancedData d ι) {S T : WordSubspace d} (hST : S ≤ T) :
    wordAlgebra F S ≤ wordAlgebra F T := by
  rintro A ⟨c, hc, rfl⟩
  exact ⟨c, fun a ha => hc a (fun h => ha (hST h)), rfl⟩

theorem wordAlgebra_le_iff {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) {S T : WordSubspace d} :
    wordAlgebra F S ≤ wordAlgebra F T ↔ S ≤ T := by
  constructor
  · intro h u hu
    have hmem : CliffordSign.word (CliffordSign.gen F) (vecToMask u) ∈ wordAlgebra F T :=
      h (word_mem_wordAlgebra F (by simpa using hu))
    by_contra hnu
    have hnu' : maskToVec (vecToMask u) ∉ T := by simpa using hnu
    have hz := wordCoord_eq_zero_of_mem_wordAlgebra F hF T hmem hnu'
    rw [wordCoord_word F hF] at hz
    simp at hz
  · exact wordAlgebra_mono F

theorem wordAlgebra_inf {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (S T : WordSubspace d) :
    wordAlgebra F (S ⊓ T) = wordAlgebra F S ⊓ wordAlgebra F T := by
  apply le_antisymm
  · exact le_inf (wordAlgebra_mono F inf_le_left) (wordAlgebra_mono F inf_le_right)
  · rintro A ⟨hAS, hAT⟩
    refine ⟨wordCoord F A, ?_, sum_wordCoord_eq_of_mem F hF S hAS⟩
    intro a ha
    by_cases haS : maskToVec a ∈ S
    · exact wordCoord_eq_zero_of_mem_wordAlgebra F hF T hAT (fun haT => ha ⟨haS, haT⟩)
    · exact wordCoord_eq_zero_of_mem_wordAlgebra F hF S hAS haS

theorem wordAlgebra_sup {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (F : BalancedData d ι) (S T : WordSubspace d) :
    wordAlgebra F (S ⊔ T) = wordAlgebra F S ⊔ wordAlgebra F T := by
  apply le_antisymm
  · rintro A ⟨c, hc, rfl⟩
    apply sum_mem
    intro a _
    by_cases hmem : maskToVec a ∈ S ⊔ T
    · rw [Submodule.mem_sup] at hmem
      rcases hmem with ⟨u, hu, v, hv, huv⟩
      have ha : a = xorMask (vecToMask u) (vecToMask v) := by
        apply maskToVec.injective
        simp [huv]
      have hmul : CliffordSign.word (CliffordSign.gen F) a =
          ((-1 : ℂ) ^ crossCount (vecToMask u) (vecToMask v)) •
            (CliffordSign.word (CliffordSign.gen F) (vecToMask u) *
              CliffordSign.word (CliffordSign.gen F) (vecToMask v)) := by
        conv_lhs => rw [ha]
        rw [word_mul_word, smul_smul, ← pow_add, ← two_mul, pow_mul]
        simp
      rw [hmul, smul_smul]
      apply StarSubalgebra.smul_mem
      apply mul_mem
      · exact (le_sup_left : wordAlgebra F S ≤ wordAlgebra F S ⊔ wordAlgebra F T)
          (word_mem_wordAlgebra F (by simpa using hu))
      · exact (le_sup_right : wordAlgebra F T ≤ wordAlgebra F S ⊔ wordAlgebra F T)
          (word_mem_wordAlgebra F (by simpa using hv))
    · rw [hc a hmem, zero_smul]
      exact zero_mem _
  · exact sup_le (wordAlgebra_mono F le_sup_left) (wordAlgebra_mono F le_sup_right)

/-! ## Center, radical, and even quantum rank -/

def wordRadical {d : Nat} (S : WordSubspace d) : WordSubspace d where
  carrier := {u ∈ S | ∀ v ∈ S, commForm d u v = 0}
  zero_mem' := ⟨S.zero_mem, fun _ _ => by simp⟩
  add_mem' := by
    rintro u₁ u₂ ⟨hu₁, h₁⟩ ⟨hu₂, h₂⟩
    exact ⟨S.add_mem hu₁ hu₂, fun v hv => by simp [h₁ v hv, h₂ v hv]⟩
  smul_mem' := by
    rintro c u ⟨hu, h⟩
    exact ⟨S.smul_mem c hu, fun v hv => by simp [h v hv]⟩

theorem mem_wordRadical_iff {d : Nat} (S : WordSubspace d) (u : WordSpace d) :
    u ∈ wordRadical S ↔ u ∈ S ∧ ∀ v ∈ S, commForm d u v = 0 :=
  ⟨fun h => h, fun h => h⟩

theorem wordRadical_le {d : Nat} (S : WordSubspace d) : wordRadical S ≤ S :=
  fun _ hu => ((mem_wordRadical_iff S _).mp hu).1

theorem wordCoord_mul_word_right {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (A : Mat ι)
    (hA : A ∈ wordAlgebra F ⊤) (a b : CliffordSign.Mask d) :
    wordCoord F (A * CliffordSign.word (CliffordSign.gen F) b) (xorMask a b) =
      ((-1 : ℂ) ^ crossCount a b) * wordCoord F A a := by
  have hsumA := sum_wordCoord_eq_of_mem F hF ⊤ hA
  conv_lhs => unfold wordCoord
  conv_lhs => rw [hsumA]
  rw [Finset.sum_mul, Finset.sum_mul, Matrix.trace_sum]
  simp only [smul_mul_assoc, word_mul_word, smul_smul, Matrix.trace_smul,
    word_orthogonal F hF]
  rw [Finset.sum_eq_single a]
  · rw [ite_eq_left rfl]
    have hc0 : (Fintype.card ι : ℂ) ≠ 0 := by
      exact_mod_cast (ne_of_gt (BalancedData.card_pos (ι := ι)))
    simp only [smul_eq_mul]
    field_simp [hc0]
  · intro x _ hx
    have hne : xorMask x b ≠ xorMask a b := by
      intro heq
      apply hx
      have := congrArg (fun y => xorMask y b) heq
      simpa [xorMask_comm _ b, xor_cancel] using this
    rw [ite_eq_right hne, smul_zero]
  · intro hmem
    exact False.elim (hmem (Finset.mem_univ a))

theorem wordCoord_word_mul_left {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (A : Mat ι)
    (hA : A ∈ wordAlgebra F ⊤) (a b : CliffordSign.Mask d) :
    wordCoord F (CliffordSign.word (CliffordSign.gen F) b * A) (xorMask a b) =
      ((-1 : ℂ) ^ crossCount b a) * wordCoord F A a := by
  have hsumA := sum_wordCoord_eq_of_mem F hF ⊤ hA
  conv_lhs => unfold wordCoord
  conv_lhs => rw [hsumA]
  rw [Finset.mul_sum, Finset.sum_mul, Matrix.trace_sum]
  simp only [mul_smul_comm, smul_mul_assoc, word_mul_word, smul_smul, Matrix.trace_smul,
    word_orthogonal F hF]
  rw [Finset.sum_eq_single a]
  · rw [xorMask_comm b a, ite_eq_left rfl]
    have hc0 : (Fintype.card ι : ℂ) ≠ 0 := by
      exact_mod_cast (ne_of_gt (BalancedData.card_pos (ι := ι)))
    simp only [smul_eq_mul]
    field_simp [hc0]
  · intro x _ hx
    have hne : xorMask b x ≠ xorMask a b := by
      intro heq
      apply hx
      have := congrArg (fun y => xorMask b y) heq
      simpa [xor_cancel, xorMask_comm a b] using this
    rw [ite_eq_right hne, smul_zero]
  · intro hmem
    exact False.elim (hmem (Finset.mem_univ a))

theorem center_wordAlgebra {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (S : WordSubspace d)
    {A : Mat ι} (hA : A ∈ wordAlgebra F S) :
    (∀ B ∈ wordAlgebra F S, A * B = B * A) ↔ A ∈ wordAlgebra F (wordRadical S) := by
  constructor
  · intro hcomm
    refine ⟨wordCoord F A, ?_, sum_wordCoord_eq_of_mem F hF S hA⟩
    intro a ha
    by_cases haS : maskToVec a ∈ S
    · have hnot : ∃ v ∈ S, commForm d (maskToVec a) v ≠ 0 := by
        by_contra hn
        push Not at hn
        exact ha ((mem_wordRadical_iff S _).mpr ⟨haS, hn⟩)
      rcases hnot with ⟨v, hv, hne⟩
      let b := vecToMask v
      let B := CliffordSign.word (CliffordSign.gen F) b
      have hB : B ∈ wordAlgebra F S := word_mem_wordAlgebra F (by simpa [b] using hv)
      have hc := congrArg (fun M => wordCoord F M (xorMask a b)) (hcomm B hB)
      have hAtop : A ∈ wordAlgebra F ⊤ := wordAlgebra_mono F le_top hA
      rw [wordCoord_mul_word_right F hF A hAtop a b,
        wordCoord_word_mul_left F hF A hAtop a b] at hc
      have h1 : commForm d (maskToVec a) (maskToVec b) = 1 := by
        have hdec : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
        have hv1 : commForm d (maskToVec a) v = 1 := by
          rcases hdec (commForm d (maskToVec a) v) with h0 | h1
          · exact False.elim (hne h0)
          · exact h1
        simpa [b] using hv1
      have hmod := crossCount_add_symm_mod2 a b
      rw [h1] at hmod
      have hpow : (-1 : ℂ) ^ crossCount a b = -((-1 : ℂ) ^ crossCount b a) := by
        have hmod' : (crossCount a b : ZMod 2) = ((crossCount b a + 1 : Nat) : ZMod 2) := by
          push_cast
          have h2 : (2 : ZMod 2) = 0 := rfl
          calc
            (crossCount a b : ZMod 2) =
                (crossCount a b + crossCount b a : ZMod 2) - (crossCount b a : ZMod 2) := by ring
            _ = 1 - (crossCount b a : ZMod 2) := by
                have hc' : (crossCount a b + crossCount b a : ZMod 2) = 1 := by simpa using hmod
                rw [hc']
            _ = (crossCount b a : ZMod 2) + 1 - 2 * (crossCount b a : ZMod 2) := by ring
            _ = (crossCount b a : ZMod 2) + 1 := by rw [h2, zero_mul, sub_zero]
        rw [neg_one_pow_eq_of_zmod2 hmod', pow_add, pow_one, mul_neg_one]
      rw [hpow, neg_mul] at hc
      have h2 : (2 : ℂ) * ((-1 : ℂ) ^ crossCount b a * wordCoord F A a) = 0 := by
        linear_combination -hc
      have hzero : (-1 : ℂ) ^ crossCount b a * wordCoord F A a = 0 :=
        (mul_eq_zero.mp h2).resolve_left (by norm_num)
      have hsign0 : ((-1 : ℂ) ^ crossCount b a) ≠ 0 := pow_ne_zero _ (by norm_num)
      exact (mul_eq_zero.mp hzero).resolve_left hsign0
    · exact wordCoord_eq_zero_of_mem_wordAlgebra F hF S hA haS
  · rintro ⟨c, hc, rfl⟩ B ⟨e, he, rfl⟩
    rw [Finset.sum_mul, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro a _
    rw [Finset.mul_sum, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro b _
    by_cases ha : maskToVec a ∈ wordRadical S
    · by_cases hb : maskToVec b ∈ S
      · rw [smul_mul_smul_comm, smul_mul_smul_comm, mul_comm (c a) (e b)]
        congr 1
        rw [word_mul_comm_sign]
        have h0 : commForm d (maskToVec a) (maskToVec b) = 0 :=
          ((mem_wordRadical_iff S _).mp ha).2 (maskToVec b) hb
        simp [h0]
      · simp [he b hb]
    · simp [hc a ha]

theorem wordAlgebra_commutative_iff {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (S : WordSubspace d) :
    (∀ A ∈ wordAlgebra F S, ∀ B ∈ wordAlgebra F S, A * B = B * A) ↔
      wordRadical S = S := by
  constructor
  · intro hcomm
    apply le_antisymm (wordRadical_le S)
    intro u hu
    have hmem : CliffordSign.word (CliffordSign.gen F) (vecToMask u) ∈ wordAlgebra F S :=
      word_mem_wordAlgebra F (by simpa using hu)
    have hrad := (center_wordAlgebra F hF S hmem).mp (hcomm _ hmem)
    by_contra hnu
    have hnu' : maskToVec (vecToMask u) ∉ wordRadical S := by simpa using hnu
    have hz := wordCoord_eq_zero_of_mem_wordAlgebra F hF (wordRadical S) hrad hnu'
    rw [wordCoord_word F hF] at hz
    simp at hz
  · intro hrad A hA B hB
    exact ((center_wordAlgebra F hF S hA).mpr (hrad.symm ▸ hA)) B hB

theorem wordAlgebra_factor_iff {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (S : WordSubspace d) :
    (∀ A ∈ wordAlgebra F S, (∀ B ∈ wordAlgebra F S, A * B = B * A) → A ∈ wordAlgebra F ⊥) ↔
      wordRadical S = ⊥ := by
  constructor
  · intro hfac
    apply le_antisymm _ bot_le
    intro u hu
    have hmem : CliffordSign.word (CliffordSign.gen F) (vecToMask u) ∈ wordAlgebra F (wordRadical S) :=
      word_mem_wordAlgebra F (by simpa using hu)
    have hmemS : CliffordSign.word (CliffordSign.gen F) (vecToMask u) ∈ wordAlgebra F S :=
      wordAlgebra_mono F (wordRadical_le S) hmem
    have hbot := hfac _ hmemS ((center_wordAlgebra F hF S hmemS).mpr hmem)
    by_contra hnu
    have hnu' : maskToVec (vecToMask u) ∉ (⊥ : WordSubspace d) := by simpa using hnu
    have hz := wordCoord_eq_zero_of_mem_wordAlgebra F hF ⊥ hbot hnu'
    rw [wordCoord_word F hF] at hz
    simp at hz
  · intro hrad A hA hcomm
    have hmem := (center_wordAlgebra F hF S hA).mp hcomm
    rwa [hrad] at hmem

def quantumDim {d : Nat} (S : WordSubspace d) : Nat :=
  Module.finrank (ZMod 2) S - Module.finrank (ZMod 2) (wordRadical S)

private theorem even_quantumDim_aux :
    ∀ n : Nat, ∀ {d : Nat} (S : WordSubspace d),
      Module.finrank (ZMod 2) S ≤ n → Even (quantumDim S) := by
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
      intro d S hn
      by_cases hrad : wordRadical S = S
      · rw [quantumDim, hrad, Nat.sub_self]
        exact ⟨0, rfl⟩
      · have hne : ∃ u ∈ S, u ∉ wordRadical S := by
          by_contra hsub
          push Not at hsub
          exact hrad (le_antisymm (wordRadical_le S) hsub)
        rcases hne with ⟨u, huS, huR⟩
        have hvex : ∃ v ∈ S, commForm d u v = 1 := by
          by_contra h0
          push Not at h0
          apply huR
          rw [mem_wordRadical_iff]
          refine ⟨huS, fun v hv => ?_⟩
          have hdec : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
          rcases hdec (commForm d u v) with hz | ho
          · exact hz
          · exact False.elim (h0 v hv ho)
        rcases hvex with ⟨v, hvS, huv⟩
        let H : WordSubspace d := Submodule.span (ZMod 2) {u, v}
        let S' : WordSubspace d :=
          { carrier := {w ∈ S | commForm d u w = 0 ∧ commForm d v w = 0}
            zero_mem' := ⟨S.zero_mem, map_zero _, map_zero _⟩
            add_mem' := by
              rintro w₁ w₂ ⟨hw₁, hu₁, hv₁⟩ ⟨hw₂, hu₂, hv₂⟩
              exact ⟨S.add_mem hw₁ hw₂, by simp [hu₁, hu₂], by simp [hv₁, hv₂]⟩
            smul_mem' := by
              rintro c w ⟨hw, huw, hvw⟩
              exact ⟨S.smul_mem c hw, by simp [huw], by simp [hvw]⟩ }
        have hS'le : S' ≤ S := fun _ hw => hw.1
        have hHle : H ≤ S := Submodule.span_le.mpr (Set.insert_subset huS (Set.singleton_subset_iff.mpr hvS))
        have hsup : H ⊔ S' = S := by
          apply le_antisymm (sup_le hHle hS'le)
          intro w hw
          let a := commForm d v w
          let b := commForm d u w
          let w' := w + a • u + b • v
          have hw' : w' ∈ S' := by
            refine ⟨S.add_mem (S.add_mem hw (S.smul_mem a huS)) (S.smul_mem b hvS), ?_, ?_⟩
            · have h2 : (2 : ZMod 2) = 0 := rfl
              simp only [w', map_add, map_smul, smul_eq_mul, commForm_self u, mul_zero, add_zero, huv,
                mul_one]
              rw [show b + b = 2 * b by ring, h2, zero_mul]
            · have h2 : (2 : ZMod 2) = 0 := rfl
              simp only [w', map_add, map_smul, smul_eq_mul, commForm_self v, mul_zero, add_zero,
                commForm_symm v u, huv, mul_one]
              rw [show a + a = 2 * a by ring, h2, zero_mul]
          have hHmem : a • u + b • v ∈ H :=
            H.add_mem (H.smul_mem a (Submodule.subset_span (Set.mem_insert u _)))
              (H.smul_mem b (Submodule.subset_span (Set.mem_insert_of_mem u rfl)))
          have heq : w = (a • u + b • v) + w' := by
            simp only [w']
            have h2 : (2 : ZMod 2) = 0 := rfl
            ext i
            simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
            linear_combination -(a * u i + b * v i) * h2
          rw [heq]
          exact Submodule.add_mem_sup hHmem hw'
        have hdisj : Disjoint H S' := by
          rw [Submodule.disjoint_def]
          intro x hxH hxS'
          rw [Submodule.mem_span_pair] at hxH
          rcases hxH with ⟨a, b, rfl⟩
          have hux : commForm d u (a • u + b • v) = 0 := hxS'.2.1
          have hvx : commForm d v (a • u + b • v) = 0 := hxS'.2.2
          simp [commForm_self, huv] at hux
          simp [commForm_self, commForm_symm v u, huv] at hvx
          simp [hux, hvx]
        have hHdim : Module.finrank (ZMod 2) H = 2 := by
          have hli : LinearIndependent (ZMod 2) ![u, v] := by
            rw [Fintype.linearIndependent_iff]
            intro c hc i
            have hc' : c 0 • u + c 1 • v = 0 := by simpa [Fin.sum_univ_two] using hc
            fin_cases i
            · have hv0 := congrArg (commForm d v) hc'
              simp [commForm_self, commForm_symm v u, huv] at hv0
              exact hv0
            · have hu0 := congrArg (commForm d u) hc'
              simp [commForm_self, huv] at hu0
              exact hu0
          have hspanH : Submodule.span (ZMod 2) (Set.range ![u, v]) = H := by
            congr 1
            ext x
            simp
            tauto
          rw [← hspanH, finrank_span_eq_card hli]
          simp
        have hdimS : Module.finrank (ZMod 2) S = 2 + Module.finrank (ZMod 2) S' := by
          have h := Submodule.finrank_sup_add_finrank_inf_eq H S'
          rw [hsup, hdisj.eq_bot, finrank_bot, add_zero, hHdim] at h
          exact h
        have hrad_eq : wordRadical S' = wordRadical S := by
          apply le_antisymm
          · intro w hw
            rw [mem_wordRadical_iff] at hw ⊢
            rcases hw with ⟨hwS', hcomm⟩
            refine ⟨hwS'.1, fun z hz => ?_⟩
            have hzsup : z ∈ H ⊔ S' := hsup.symm ▸ hz
            rw [Submodule.mem_sup] at hzsup
            rcases hzsup with ⟨h, hh, z', hz', rfl⟩
            rw [map_add]
            have hwh : commForm d w h = 0 := by
              rw [Submodule.mem_span_pair] at hh
              rcases hh with ⟨a, b, rfl⟩
              simp [commForm_symm w u, commForm_symm w v, hwS'.2.1, hwS'.2.2]
            rw [hwh, zero_add, hcomm z' hz']
          · intro w hw
            rw [mem_wordRadical_iff] at hw ⊢
            rcases hw with ⟨hwS, hcomm⟩
            refine ⟨⟨hwS, commForm_symm w u ▸ hcomm u huS, commForm_symm w v ▸ hcomm v hvS⟩,
              fun z hz => hcomm z hz.1⟩
        have hlt : Module.finrank (ZMod 2) S' < n := by omega
        have heven := ih (Module.finrank (ZMod 2) S') hlt S' le_rfl
        have hradle : Module.finrank (ZMod 2) (wordRadical S) ≤ Module.finrank (ZMod 2) S' := by
          rw [← hrad_eq]
          exact Submodule.finrank_mono (wordRadical_le S')
        have hq : quantumDim S = 2 + quantumDim S' := by
          unfold quantumDim
          rw [hdimS, hrad_eq]
          omega
        rw [hq]
        exact Even.add ⟨1, rfl⟩ heven

theorem even_quantumDim {d : Nat} (S : WordSubspace d) : Even (quantumDim S) :=
  even_quantumDim_aux (Module.finrank (ZMod 2) S) S le_rfl

theorem quantumDim_mono {d : Nat} {S T : WordSubspace d} (hST : S ≤ T) :
    quantumDim S ≤ quantumDim T := by
  let f : S →ₗ[ZMod 2] (T ⧸ (wordRadical T).comap T.subtype) :=
    (wordRadical T).comap T.subtype |>.mkQ.comp (Submodule.inclusion hST)
  have hker : LinearMap.ker f ≤ (wordRadical S).comap S.subtype := by
    rintro ⟨u, huS⟩ hu
    rw [Submodule.mem_comap, Submodule.coe_subtype, mem_wordRadical_iff]
    refine ⟨huS, fun v hvS => ?_⟩
    rw [LinearMap.mem_ker, LinearMap.comp_apply, Submodule.mkQ_apply,
      Submodule.Quotient.mk_eq_zero, Submodule.mem_comap, Submodule.coe_subtype,
      mem_wordRadical_iff] at hu
    exact hu.2 v (hST hvS)
  have h1 : Module.finrank (ZMod 2) S =
      Module.finrank (ZMod 2) (LinearMap.range f) + Module.finrank (ZMod 2) (LinearMap.ker f) :=
    (LinearMap.finrank_range_add_finrank_ker f).symm
  have h2 : Module.finrank (ZMod 2) (LinearMap.range f) ≤
      Module.finrank (ZMod 2) (T ⧸ (wordRadical T).comap T.subtype) :=
    Submodule.finrank_le _
  have h3 : Module.finrank (ZMod 2) (T ⧸ (wordRadical T).comap T.subtype) +
      Module.finrank (ZMod 2) ((wordRadical T).comap T.subtype) = Module.finrank (ZMod 2) T :=
    Submodule.finrank_quotient_add_finrank _
  have h4 : Module.finrank (ZMod 2) ((wordRadical T).comap T.subtype) =
      Module.finrank (ZMod 2) (wordRadical T) := by
    have hmap : ((wordRadical T).comap T.subtype).map T.subtype = wordRadical T :=
      Submodule.map_comap_eq_of_le (by simpa [Submodule.range_subtype] using wordRadical_le T)
    conv_rhs => rw [← hmap]
    exact (Submodule.finrank_map_subtype_eq T _).symm
  have h5 : Module.finrank (ZMod 2) (LinearMap.ker f) ≤
      Module.finrank (ZMod 2) ((wordRadical S).comap S.subtype) :=
    Submodule.finrank_mono hker
  have h6 : Module.finrank (ZMod 2) ((wordRadical S).comap S.subtype) =
      Module.finrank (ZMod 2) (wordRadical S) := by
    have hmap : ((wordRadical S).comap S.subtype).map S.subtype = wordRadical S :=
      Submodule.map_comap_eq_of_le (by simpa [Submodule.range_subtype] using wordRadical_le S)
    conv_rhs => rw [← hmap]
    exact (Submodule.finrank_map_subtype_eq S _).symm
  unfold quantumDim
  omega

end
end Obelisk.Substrate.CliffordWordAlgebra
