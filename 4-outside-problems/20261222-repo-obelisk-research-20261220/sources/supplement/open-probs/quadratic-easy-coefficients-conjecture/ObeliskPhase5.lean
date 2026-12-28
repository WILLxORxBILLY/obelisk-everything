import Obelisk
import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.LinearAlgebra.Matrix.Block

set_option autoImplicit false
set_option maxHeartbeats 3200000

/-!
# Obelisk Canon Attack — Phase 5: Arbitrary-Degree Scaled-Orthogonality Dichotomy, Unbounded Nonzero-Jordan Towers, Sharp Single-Dimension Query Thresholds, and Linear Periodic-Walsh Horizon Growth

This module resolves the structural reductions isolated at the end of Phase 4 (`ObeliskPhase4.lean`)
for arbitrary-degree rotation-symmetric (RS) Boolean functions and their signed binary de Bruijn
transfer operators (`arXiv:2502.10864`, `arXiv:2609.01399`), directly importing `Obelisk`
(`Obelisk.recovery_iff_constant_on_fibres`, `ObeliskSearch.memory_iff`,
`ObeliskSearch.recovery_memory`, `ObeliskSearch.independent_lower_bound`, `Cut.read_bit`).
-/

namespace ObeliskRSPhase5

open Matrix Polynomial Finset
open scoped BigOperators

/-! ## Section 0: Core RS Primitives -/

def bitZ2 (b : Bool) : ZMod 2 := if b then 1 else 0
def sgnZ2 (z : ZMod 2) : ℤ := if z = 0 then 1 else -1

lemma sgnZ2_zero : sgnZ2 0 = 1 := rfl
lemma sgnZ2_one : sgnZ2 1 = -1 := by decide

lemma sgnZ2_add (a b : ZMod 2) : sgnZ2 (a + b) = sgnZ2 a * sgnZ2 b := by
  fin_cases a <;> fin_cases b <;> decide

lemma sgnZ2_sum {ι : Type*} (s : Finset ι) (f : ι → ZMod 2) :
    sgnZ2 (∑ i ∈ s, f i) = ∏ i ∈ s, sgnZ2 (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [sgnZ2_zero]
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.prod_insert ha, sgnZ2_add, ih]

lemma sgnZ2_inj {a b : ZMod 2} (h : sgnZ2 a = sgnZ2 b) : a = b := by
  fin_cases a <;> fin_cases b <;> first | rfl | exact absurd h (by decide)

lemma zmod2_add_self (z : ZMod 2) : z + z = 0 := by
  fin_cases z <;> decide

lemma zmod2_prod_eq_one_iff {ι : Type*} (s : Finset ι) (f : ι → ZMod 2) :
    (∏ i ∈ s, f i = 1) ↔ ∀ i ∈ s, f i = 1 := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.prod_insert ha]
    have hcases : ∀ z : ZMod 2, z = 0 ∨ z = 1 := fun z => by
      fin_cases z
      · exact Or.inl rfl
      · exact Or.inr rfl
    constructor
    · intro h i hi
      rcases Finset.mem_insert.mp hi with rfl | his
      · rcases hcases (f i) with h0 | h1
        · rw [h0, zero_mul] at h; exact absurd h (by decide)
        · exact h1
      · rcases hcases (f a) with h0 | h1
        · rw [h0, zero_mul] at h; exact absurd h (by decide)
        · rw [h1, one_mul] at h; exact ih.mp h i his
    · intro h
      rw [h a (Finset.mem_insert_self a s), one_mul]
      exact ih.mpr fun i hi => h i (Finset.mem_insert_of_mem hi)

noncomputable def hammingWeight (n : ℕ) (f : (Fin n → Bool) → ZMod 2) : ℕ := by
  classical
  exact (Finset.univ.filter (fun x : Fin n → Bool => f x = 1)).card

lemma walsh_zero_eq_two_pow_sub_two_wt (n : ℕ) (f : (Fin n → Bool) → ZMod 2) :
    (∑ x : Fin n → Bool, sgnZ2 (f x)) = (2 : ℤ) ^ n - 2 * (hammingWeight n f : ℤ) := by
  classical
  have hpart : ∀ x : Fin n → Bool,
      sgnZ2 (f x) = (1 : ℤ) - 2 * (if f x = 1 then (1 : ℤ) else 0) := by
    intro x
    have hcases : f x = 0 ∨ f x = 1 := by
      have hlt : (f x).val < 2 := ZMod.val_lt (f x)
      rcases (by omega : (f x).val = 0 ∨ (f x).val = 1) with h0 | h1
      · left; exact (ZMod.val_eq_zero (f x)).mp h0
      · right; rw [← ZMod.natCast_zmod_val (f x), h1]; rfl
    rcases hcases with h0 | h1
    · simp [h0, sgnZ2_zero]
    · simp [h1, sgnZ2_one]
  calc
    (∑ x : Fin n → Bool, sgnZ2 (f x))
      = ∑ x : Fin n → Bool, ((1 : ℤ) - 2 * (if f x = 1 then (1 : ℤ) else 0)) :=
          Finset.sum_congr rfl fun x _ => hpart x
    _ = (∑ _x : Fin n → Bool, (1 : ℤ)) -
        2 * (∑ x : Fin n → Bool, (if f x = 1 then (1 : ℤ) else 0)) := by
          rw [Finset.sum_sub_distrib, ← Finset.mul_sum]
    _ = (2 : ℤ) ^ n - 2 * (hammingWeight n f : ℤ) := by simp [hammingWeight]

/-- Walsh transform `W_f(u) = ∑_x (-1)^{f(x) + u · x}` on `Fin n → Bool`. -/
def walsh {n : ℕ} (f : (Fin n → Bool) → ZMod 2) (u : Fin n → Bool) : ℤ :=
  ∑ x : Fin n → Bool, sgnZ2 (f x + ∑ i : Fin n, bitZ2 (u i) * bitZ2 (x i))

structure Monomial where
  offsets : Finset ℕ
  span : ℕ
  zero_mem : 0 ∈ offsets
  span_mem : span ∈ offsets
  span_pos : 1 ≤ span
  le_span : ∀ a ∈ offsets, a ≤ span

def evalMon (mon : Monomial) (n : ℕ) [NeZero n] (x : Fin n → Bool) (i : Fin n) : ZMod 2 :=
  ∏ a ∈ mon.offsets, bitZ2 (x ⟨(i.val + a) % n, Nat.mod_lt _ (NeZero.pos n)⟩)

def genSum {m : ℕ} (mons : Fin m → Monomial) (c₁ : Bool) (n : ℕ) [NeZero n]
    (x : Fin n → Bool) : ZMod 2 :=
  (if c₁ then ∑ i : Fin n, bitZ2 (x i) else 0) +
  ∑ k : Fin m, ∑ i : Fin n, evalMon (mons k) n x i

def generalRS {m : ℕ} (mons : Fin m → Monomial) (c₁ c₀ : Bool) (n : ℕ) [NeZero n]
    (x : Fin n → Bool) : ZMod 2 :=
  bitZ2 c₀ + genSum mons c₁ n x

lemma sgnZ2_generalRS {m : ℕ} (mons : Fin m → Monomial) (c₁ c₀ : Bool) (n : ℕ) [NeZero n]
    (x : Fin n → Bool) :
    sgnZ2 (generalRS mons c₁ c₀ n x) = (if c₀ then -1 else 1) * sgnZ2 (genSum mons c₁ n x) := by
  unfold generalRS; rw [sgnZ2_add]; cases c₀ <;> simp [bitZ2, sgnZ2_zero, sgnZ2_one]

abbrev State (M : ℕ) := Fin M → Bool

def shiftStep {M : ℕ} (a : State M) (ε : Bool) : State M :=
  fun j => if h : j.val + 1 < M then a ⟨j.val + 1, h⟩ else ε

def bitAt {M : ℕ} (a : State M) (k : ℕ) : ZMod 2 :=
  if h : k < M then bitZ2 (a ⟨k, h⟩) else 0

def genParity {m : ℕ} (M : ℕ) (mons : Fin m → Monomial) (c₁ : Bool) (a : State M) : ZMod 2 :=
  bitZ2 c₁ +
  ∑ k : Fin m, ∏ off ∈ (mons k).offsets.erase (mons k).span,
    bitAt a (M - ((mons k).span - off))

def genEdgeSign {m : ℕ} (M : ℕ) (mons : Fin m → Monomial) (c₁ : Bool) (a : State M)
    (ε : Bool) : ℤ :=
  if ε then sgnZ2 (genParity M mons c₁ a) else 1

def genDeBruijnMatrix {m : ℕ} (M : ℕ) (mons : Fin m → Monomial) (c₁ : Bool) :
    Matrix (State M) (State M) ℤ :=
  fun a b =>
    (if b = shiftStep a false then 1 else 0) +
    (if b = shiftStep a true then sgnZ2 (genParity M mons c₁ a) else 0)

lemma genDeBruijnMatrix_apply_eq_sum {m : ℕ} (M : ℕ) (mons : Fin m → Monomial) (c₁ : Bool)
    (a b : State M) :
    genDeBruijnMatrix M mons c₁ a b =
      ∑ ε : Bool, if b = shiftStep a ε then genEdgeSign M mons c₁ a ε else 0 := by
  simp [genDeBruijnMatrix, genEdgeSign, add_comm]

def shiftWord {M : ℕ} (a : State M) : {k : ℕ} → (Fin k → Bool) → State M
  | 0, _ => a
  | _ + 1, w => shiftStep (shiftWord a (Fin.init w)) (w (Fin.last _))

def genWalkSign {m : ℕ} (M : ℕ) (mons : Fin m → Monomial) (c₁ : Bool) (a : State M) :
    {k : ℕ} → (Fin k → Bool) → ℤ
  | 0, _ => 1
  | _ + 1, w =>
      genWalkSign M mons c₁ a (Fin.init w) *
      genEdgeSign M mons c₁ (shiftWord a (Fin.init w)) (w (Fin.last _))

lemma shiftWord_apply {M : ℕ} (a : State M) :
    ∀ {k : ℕ} (w : Fin k → Bool) (j : Fin M),
      shiftWord a w j =
        if h : j.val + k < M then a ⟨j.val + k, h⟩
        else w ⟨j.val + k - M, by omega⟩
  | 0, _, j => by simp [shiftWord]
  | k + 1, w, j => by
    simp only [shiftWord, shiftStep]
    by_cases hj : j.val + 1 < M
    · simp only [hj, ↓reduceDIte]
      rw [shiftWord_apply a (Fin.init w) ⟨j.val + 1, hj⟩]
      by_cases hjk : j.val + (k + 1) < M
      · have hjk' : j.val + 1 + k < M := by omega
        simp only [hjk, hjk', ↓reduceDIte]; congr 1; apply Fin.ext; dsimp; omega
      · have hjk' : ¬ (j.val + 1 + k < M) := by omega
        simp only [hjk, hjk', ↓reduceDIte, Fin.init]; congr 1; apply Fin.ext; dsimp [Fin.castSucc]; omega
    · have hnot : ¬ (j.val + (k + 1) < M) := by omega
      simp only [hj, hnot, ↓reduceDIte]; congr 1; apply Fin.ext; dsimp [Fin.last]; omega

def cycSub (n : ℕ) [NeZero n] (r d : ℕ) : Fin n :=
  ⟨(r + (n - d % n)) % n, Nat.mod_lt _ (NeZero.pos n)⟩

lemma cycSub_add_mod (n : ℕ) [NeZero n] (r d : ℕ) :
    ((cycSub n r d).val + d) % n = r % n := by
  have hn : 0 < n := NeZero.pos n
  simp only [cycSub]; rw [Nat.mod_add_mod]
  calc
    (r + (n - d % n) + d) % n
      = (r + (n - d % n) + (n * (d / n) + d % n)) % n := by rw [Nat.div_add_mod]
    _ = (r + n * (d / n) + n) % n := by congr 1; have := Nat.mod_lt d hn; omega
    _ = (r + n * (d / n + 1)) % n := by congr 1; ring
    _ = r % n := by rw [Nat.add_mul_mod_self_left]

lemma cycSub_shift (n : ℕ) [NeZero n] (r k d : ℕ) (hk : k ≤ d) :
    cycSub n (r + k) d = cycSub n r (d - k) := by
  apply Fin.ext
  have hn : 0 < n := NeZero.pos n
  simp only [cycSub]
  have hle1 : d % n ≤ n := le_of_lt (Nat.mod_lt d hn)
  have hle2 : (d - k) % n ≤ n := le_of_lt (Nat.mod_lt (d - k) hn)
  have hz : ((r + k + (n - d % n) : ℕ) : ZMod n) = ((r + (n - (d - k) % n) : ℕ) : ZMod n) := by
    push_cast
    rw [Nat.cast_sub hle1, Nat.cast_sub hle2, ZMod.natCast_self, zero_sub, zero_sub,
      ZMod.natCast_mod, ZMod.natCast_mod, Nat.cast_sub hk]
    ring
  exact (ZMod.natCast_eq_natCast_iff' _ _ _).mp hz

def cyclicWindow (M n : ℕ) [NeZero n] (w : Fin n → Bool) : State M :=
  fun j => w (cycSub n 0 (M - j.val))

lemma shiftWord_cyclicWindow_eq (M n : ℕ) [NeZero n] (w : Fin n → Bool) :
    shiftWord (cyclicWindow M n w) w = cyclicWindow M n w := by
  funext j; rw [shiftWord_apply]
  have _ : 0 < n := NeZero.pos n
  by_cases h : j.val + n < M
  · simp only [h, ↓reduceDIte, cyclicWindow]; congr 1; apply Fin.ext; simp only [cycSub]
    have hsub : M - (j.val + n) = (M - j.val) - n := by omega
    have hmod : ((M - j.val) - n) % n = (M - j.val) % n := by
      have hadd : (M - j.val) - n + n = M - j.val := Nat.sub_add_cancel (by omega)
      conv_rhs => rw [← hadd]
      rw [Nat.add_mod_right]
    rw [hsub, hmod]
  · simp only [h, ↓reduceDIte, cyclicWindow]; congr 1; apply Fin.ext; simp only [cycSub]
    have hlt : j.val + n - M < n := by omega
    by_cases hEq : M - j.val = n
    · have hz : j.val + n - M = 0 := by omega
      simp [hEq, hz]
    · have hltM : M - j.val < n := by omega
      rw [Nat.mod_eq_of_lt hltM, zero_add, show n - (M - j.val) = j.val + n - M by omega,
        Nat.mod_eq_of_lt hlt]

lemma shiftWord_fixed_unique (M n : ℕ) [NeZero n] (w : Fin n → Bool) (a : State M)
    (hfix : shiftWord a w = a) : a = cyclicWindow M n w := by
  have hcoord : ∀ d : ℕ, ∀ j : Fin M, M - j.val = d → a j = cyclicWindow M n w j := by
    intro d; induction d using Nat.strong_induction_on with
    | ind d ih =>
      intro j hjd
      have hj := congrFun hfix j; rw [shiftWord_apply] at hj
      have hjc := congrFun (shiftWord_cyclicWindow_eq M n w) j; rw [shiftWord_apply] at hjc
      by_cases hlt : j.val + n < M
      · simp only [hlt, ↓reduceDIte] at hj hjc
        rw [← hj, ← hjc]
        have := NeZero.pos n
        exact ih (M - (j.val + n)) (by omega) ⟨j.val + n, hlt⟩ rfl
      · simp only [hlt, ↓reduceDIte] at hj hjc; rw [← hj, ← hjc]
  funext j; exact hcoord (M - j.val) j rfl

lemma shiftWord_take_cyclicWindow (M n : ℕ) [NeZero n] (w : Fin n → Bool)
    (r : ℕ) (hr : r ≤ n) (j : Fin M) :
    shiftWord (cyclicWindow M n w) (fun i : Fin r => w ⟨i.val, by omega⟩) j =
      w (cycSub n r (M - j.val)) := by
  rw [shiftWord_apply]
  by_cases h : j.val + r < M
  · simp only [h, ↓reduceDIte, cyclicWindow]; congr 1
    have h1 := cycSub_shift n 0 r (M - j.val) (by omega)
    rw [zero_add] at h1
    rw [show M - (j.val + r) = (M - j.val) - r by omega, ← h1]
  · simp only [h, ↓reduceDIte]; congr 1; apply Fin.ext
    have hlt : j.val + r - M < n := by omega
    have hr_eq : r = (j.val + r - M) + (M - j.val) := by omega
    have hsh := cycSub_shift n (j.val + r - M) (M - j.val) (M - j.val) le_rfl
    rw [← hr_eq, Nat.sub_self] at hsh; rw [hsh]
    simp only [cycSub, Nat.zero_mod, Nat.sub_zero, Nat.add_mod_right, Nat.mod_eq_of_lt hlt]

lemma genWalkSign_prefix_eval {m : ℕ} (M : ℕ) (mons : Fin m → Monomial) (c₁ : Bool)
    (n : ℕ) [NeZero n] (hle : ∀ k, (mons k).span ≤ M) (w : Fin n → Bool) :
    ∀ (r : ℕ) (hr : r ≤ n),
      genWalkSign M mons c₁ (cyclicWindow M n w) (fun i : Fin r => w ⟨i.val, by omega⟩) =
      sgnZ2 (∑ i : Fin r,
        ((if c₁ then bitZ2 (w ⟨i.val, by omega⟩) else 0) +
         ∑ k : Fin m, evalMon (mons k) n w (cycSub n i.val (mons k).span)))
  | 0, _ => by simp [genWalkSign, sgnZ2_zero]
  | r + 1, hr => by
    have hinit : Fin.init (fun i : Fin (r + 1) => w ⟨i.val, by omega⟩) =
        (fun i : Fin r => w ⟨i.val, by omega⟩) := by funext i; rfl
    have hlast : (fun i : Fin (r + 1) => w ⟨i.val, by omega⟩) (Fin.last r) =
        w ⟨r, by omega⟩ := rfl
    simp only [genWalkSign, hinit, hlast]
    rw [genWalkSign_prefix_eval M mons c₁ n hle w r (by omega)]
    have hstep_sign :
        genEdgeSign M mons c₁
          (shiftWord (cyclicWindow M n w) (fun i : Fin r => w ⟨i.val, by omega⟩))
          (w ⟨r, by omega⟩) =
        sgnZ2 ((if c₁ then bitZ2 (w ⟨r, by omega⟩) else 0) +
          ∑ k : Fin m, evalMon (mons k) n w (cycSub n r (mons k).span)) := by
      have hterm : ∀ k : Fin m,
          bitZ2 (w ⟨r, by omega⟩) *
            (∏ off ∈ (mons k).offsets.erase (mons k).span,
              bitAt (shiftWord (cyclicWindow M n w) (fun i : Fin r => w ⟨i.val, by omega⟩))
                (M - ((mons k).span - off))) =
          evalMon (mons k) n w (cycSub n r (mons k).span) := by
        intro k; unfold evalMon
        rw [← Finset.mul_prod_erase (mons k).offsets _ (mons k).span_mem]
        congr 1
        · congr 2; apply Fin.ext; dsimp only; rw [cycSub_add_mod, Nat.mod_eq_of_lt (by omega)]
        · refine Finset.prod_congr rfl fun off hoff => ?_
          have hmem : off ∈ (mons k).offsets := Finset.mem_of_mem_erase hoff
          have hne : off ≠ (mons k).span := Finset.ne_of_mem_erase hoff
          have hle_sp : off ≤ (mons k).span := (mons k).le_span off hmem
          have hsp_le_M : (mons k).span ≤ M := hle k
          have hlt_M : M - ((mons k).span - off) < M := by omega
          unfold bitAt; simp only [hlt_M, ↓reduceDIte]
          rw [shiftWord_take_cyclicWindow M n w r (by omega) ⟨M - ((mons k).span - off), hlt_M⟩]
          congr 2; apply Fin.ext; dsimp only
          rw [show M - (M - ((mons k).span - off)) = (mons k).span - off by omega]
          have hsh := cycSub_shift n r off (mons k).span hle_sp
          have hadd : (((cycSub n r (mons k).span).val + off) % n) =
              (cycSub n (r + off) (mons k).span).val := by
            simp only [cycSub]; rw [Nat.mod_add_mod]; congr 1; omega
          rw [hadd, hsh]
      cases hw : w ⟨r, by omega⟩ with
      | false =>
        simp only [genEdgeSign, Bool.false_eq_true, ↓reduceIte]
        have hzero_mon : ∀ k : Fin m, evalMon (mons k) n w (cycSub n r (mons k).span) = 0 := by
          intro k; rw [← hterm k, hw]; simp [bitZ2]
        simp [bitZ2, hzero_mon, sgnZ2_zero]
      | true =>
        simp only [genEdgeSign, ↓reduceIte, genParity]; congr 1
        have h1 : bitZ2 c₁ = if c₁ then bitZ2 true else 0 := by cases c₁ <;> simp [bitZ2]
        rw [h1]; congr 1
        refine Finset.sum_congr rfl fun k _ => ?_
        have htk := hterm k; rw [hw] at htk; simpa [bitZ2] using htk
    rw [hstep_sign, ← sgnZ2_add, Fin.sum_univ_castSucc]; rfl

def periodicStepMatrix {m : ℕ} (M : ℕ) (mons : Fin m → Monomial) (c₁ : Bool) :
    {p : ℕ} → (Fin p → Bool) → Matrix (State M) (State M) ℤ
  | 0, _ => 1
  | _ + 1, u =>
      periodicStepMatrix M mons c₁ (Fin.init u) *
      genDeBruijnMatrix M mons (xor c₁ (u (Fin.last _)))

def maskedWalkSign {m : ℕ} (M : ℕ) (mons : Fin m → Monomial) (c₁ : Bool) (a : State M) :
    {k : ℕ} → (Fin k → Bool) → (Fin k → Bool) → ℤ
  | 0, _, _ => 1
  | _ + 1, u, w =>
      maskedWalkSign M mons c₁ a (Fin.init u) (Fin.init w) *
      genEdgeSign M mons (xor c₁ (u (Fin.last _))) (shiftWord a (Fin.init w)) (w (Fin.last _))

lemma maskedWalkSign_eq_mul_linear {m : ℕ} (M : ℕ) (mons : Fin m → Monomial) (c₁ : Bool)
    (a : State M) :
    ∀ {k : ℕ} (u w : Fin k → Bool),
      maskedWalkSign M mons c₁ a u w =
        genWalkSign M mons c₁ a w * sgnZ2 (∑ i : Fin k, bitZ2 (u i) * bitZ2 (w i))
  | 0, _, _ => by simp [maskedWalkSign, genWalkSign, sgnZ2_zero]
  | k + 1, u, w => by
    simp only [maskedWalkSign, genWalkSign]
    rw [maskedWalkSign_eq_mul_linear M mons c₁ a (Fin.init u) (Fin.init w),
      Fin.sum_univ_castSucc, sgnZ2_add]
    have hedge : genEdgeSign M mons (xor c₁ (u (Fin.last k))) (shiftWord a (Fin.init w)) (w (Fin.last k)) =
        genEdgeSign M mons c₁ (shiftWord a (Fin.init w)) (w (Fin.last k)) *
        sgnZ2 (bitZ2 (u (Fin.last k)) * bitZ2 (w (Fin.last k))) := by
      cases hw : w (Fin.last k) with
      | false => simp [genEdgeSign, bitZ2, sgnZ2_zero]
      | true =>
        cases hu : u (Fin.last k) with
        | false => simp [genEdgeSign, bitZ2, sgnZ2_zero]
        | true =>
          simp only [genEdgeSign, ↓reduceIte, Bool.xor_true, bitZ2, mul_one, sgnZ2_one, mul_neg, mul_one]
          have hpar_not : genParity M mons (!c₁) (shiftWord a (Fin.init w)) =
              1 + genParity M mons c₁ (shiftWord a (Fin.init w)) := by
            unfold genParity
            cases c₁
            · simp [bitZ2]
            · change (0 : ZMod 2) + _ = 1 + (1 + _)
              rw [zero_add, ← add_assoc, show (1 : ZMod 2) + 1 = 0 by decide, zero_add]
          rw [hpar_not, sgnZ2_add, sgnZ2_one]; ring
    rw [hedge]; dsimp only [Fin.init]; ring

lemma periodicStepMatrix_apply {m : ℕ} (M : ℕ) (mons : Fin m → Monomial) (c₁ : Bool) :
    ∀ {k : ℕ} (u : Fin k → Bool) (a b : State M),
      periodicStepMatrix M mons c₁ u a b =
        ∑ w : Fin k → Bool, if shiftWord a w = b then maskedWalkSign M mons c₁ a u w else 0
  | 0, u, a, b => by
    have huniq : (∑ w : Fin 0 → Bool, if shiftWord a w = b then maskedWalkSign M mons c₁ a u w else 0) =
        if a = b then 1 else 0 := by rw [Fintype.sum_unique]; rfl
    rw [huniq]; simp [periodicStepMatrix, Matrix.one_apply]
  | k + 1, u, a, b => by
    simp only [periodicStepMatrix]; rw [Matrix.mul_apply]
    simp_rw [periodicStepMatrix_apply M mons c₁ (Fin.init u), genDeBruijnMatrix_apply_eq_sum]
    have h1 :
        ∑ c : State M,
          (∑ w : Fin k → Bool, if shiftWord a w = c then maskedWalkSign M mons c₁ a (Fin.init u) w else 0) *
          (∑ ε : Bool, if b = shiftStep c ε then genEdgeSign M mons (xor c₁ (u (Fin.last k))) c ε else 0) =
        ∑ w : Fin k → Bool, ∑ ε : Bool,
          if shiftStep (shiftWord a w) ε = b
          then maskedWalkSign M mons c₁ a (Fin.init u) w *
               genEdgeSign M mons (xor c₁ (u (Fin.last k))) (shiftWord a w) ε else 0 := by
      calc
        _ = ∑ w : Fin k → Bool, ∑ c : State M,
              (if shiftWord a w = c then maskedWalkSign M mons c₁ a (Fin.init u) w else 0) *
              (∑ ε : Bool, if b = shiftStep c ε then genEdgeSign M mons (xor c₁ (u (Fin.last k))) c ε else 0) := by
                simp_rw [Finset.sum_mul]; exact Finset.sum_comm
        _ = ∑ w : Fin k → Bool, maskedWalkSign M mons c₁ a (Fin.init u) w *
              (∑ ε : Bool, if b = shiftStep (shiftWord a w) ε
                then genEdgeSign M mons (xor c₁ (u (Fin.last k))) (shiftWord a w) ε else 0) := by
              refine Finset.sum_congr rfl fun w _ => ?_
              rw [Finset.sum_eq_single (shiftWord a w)]; · simp
              · intro c _ hc; simp [Ne.symm hc]
              · intro h; exact absurd (Finset.mem_univ _) h
        _ = _ := by
              refine Finset.sum_congr rfl fun w _ => ?_
              rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun ε _ => ?_
              by_cases h : shiftStep (shiftWord a w) ε = b
              · subst h; simp
              · have h' : ¬ (b = shiftStep (shiftWord a w) ε) := Ne.symm h
                simp only [h, h', ↓reduceIte, mul_zero]
    rw [h1]
    let e : (Fin (k + 1) → Bool) ≃ (Fin k → Bool) × Bool :=
      { toFun := fun w => (Fin.init w, w (Fin.last k))
        invFun := fun p => Fin.snoc p.1 p.2
        left_inv := fun w => Fin.snoc_init_self w
        right_inv := fun p => Prod.ext (by ext i; simp [Fin.init, Fin.snoc]) (by simp [Fin.snoc]) }
    rw [← Fintype.sum_prod_type']; symm
    exact Fintype.sum_equiv e _ _ fun _ => rfl

lemma walsh_eq_periodicStepMatrix_trace {m : ℕ} (M : ℕ) (mons : Fin m → Monomial)
    (c₁ c₀ : Bool) (n : ℕ) [NeZero n] (hle : ∀ k, (mons k).span ≤ M) (u : Fin n → Bool) :
    walsh (generalRS mons c₁ c₀ n) u =
      (if c₀ then (-1 : ℤ) else 1) * (periodicStepMatrix M mons c₁ u).trace := by
  unfold walsh; rw [Matrix.trace]
  simp only [Matrix.diag_apply, periodicStepMatrix_apply]
  rw [Finset.sum_comm, Finset.mul_sum]
  refine Finset.sum_congr rfl fun w _ => ?_
  rw [Finset.sum_eq_single (cyclicWindow M n w)]
  · simp only [shiftWord_cyclicWindow_eq, ↓reduceIte]
    rw [maskedWalkSign_eq_mul_linear]
    have hpre := genWalkSign_prefix_eval M mons c₁ n hle w n le_rfl
    have heq_w : (fun i : Fin n => w ⟨i.val, i.isLt⟩) = w := by funext i; rfl
    rw [heq_w] at hpre
    have hwalk : genWalkSign M mons c₁ (cyclicWindow M n w) w = sgnZ2 (genSum mons c₁ n w) := by
      rw [hpre]; congr 1; rw [Finset.sum_add_distrib]; unfold genSum; congr 1
      · cases c₁ <;> simp
      · rw [Finset.sum_comm]; refine Finset.sum_congr rfl fun k _ => ?_
        let e : Fin n ≃ Fin n :=
          { toFun := fun i => cycSub n i.val (mons k).span
            invFun := fun j => ⟨(j.val + (mons k).span) % n, Nat.mod_lt _ (NeZero.pos n)⟩
            left_inv := fun i => by apply Fin.ext; dsimp only; rw [cycSub_add_mod, Nat.mod_eq_of_lt i.isLt]
            right_inv := fun j => by
              apply Fin.ext; dsimp only [cycSub]
              have hle_s : (mons k).span % n ≤ n := le_of_lt (Nat.mod_lt _ (NeZero.pos n))
              have hz : (((j.val + (mons k).span) % n + (n - (mons k).span % n) : ℕ) : ZMod n) = (j.val : ZMod n) := by
                rw [Nat.cast_add, ZMod.natCast_mod, Nat.cast_add, Nat.cast_sub hle_s,
                  ZMod.natCast_self, zero_sub, ZMod.natCast_mod]; ring
              have hmod := (ZMod.natCast_eq_natCast_iff' _ _ _).mp hz
              rwa [Nat.mod_eq_of_lt j.isLt] at hmod }
        exact Fintype.sum_equiv e (fun i => evalMon (mons k) n w (cycSub n i.val (mons k).span))
          (fun j => evalMon (mons k) n w j) (fun _ => rfl)
    rw [hwalk, sgnZ2_add, sgnZ2_generalRS]; ring
  · intro a _ ha
    have hnot : shiftWord a w ≠ a := fun hfix => ha (shiftWord_fixed_unique M n w a hfix)
    simp [hnot]
  · intro h; exact absurd (Finset.mem_univ _) h

lemma gen_trace_deBruijn_pow {m : ℕ} (M : ℕ) (mons : Fin m → Monomial) (c₁ : Bool)
    (n : ℕ) [NeZero n] (hle : ∀ k, (mons k).span ≤ M) :
    (genDeBruijnMatrix M mons c₁ ^ n).trace =
      ∑ x : Fin n → Bool, sgnZ2 (genSum mons c₁ n x) := by
  have h0 := walsh_eq_periodicStepMatrix_trace M mons c₁ false n hle (fun _ => false)
  have hpow : periodicStepMatrix M mons c₁ (fun _ : Fin n => false) =
      genDeBruijnMatrix M mons c₁ ^ n := by
    clear h0
    induction n with
    | zero => simp [periodicStepMatrix]
    | succ k ih =>
      by_cases hk : k = 0
      · subst hk; simp [periodicStepMatrix, pow_one]
      · have : NeZero k := ⟨hk⟩
        have hinit0 : Fin.init (fun _ : Fin (k + 1) => false) = (fun _ : Fin k => false) := rfl
        simp only [periodicStepMatrix, hinit0, Bool.xor_false, pow_succ, ih]
  rw [hpow] at h0
  simp only [Bool.false_eq_true, ↓reduceIte, one_mul] at h0
  rw [← h0]; unfold walsh
  refine Finset.sum_congr rfl fun x _ => ?_
  simp [bitZ2, generalRS]

/-! ## Section 1: Exact Completion-Parity ↔ Canonical RS Family Bijection -/

/-- Canonical RS family of maximum span `≤ M`: linear bit `c₁` plus a subset of nonempty
    trailing-history index subsets `S ⊆ Fin M`. -/
abbrev NonemptySub (M : ℕ) := {S : Finset (Fin M) // S.Nonempty}
abbrev CanonRSFamily (M : ℕ) := Bool × Finset (NonemptySub M)

/-- Map any nonempty subset `S ⊆ Fin M` to its unique generating `Monomial` of `span ≤ M`. -/
def monOfSubset (M : ℕ) (S : Finset (Fin M)) (hS : S.Nonempty) : Monomial :=
  let jmin := S.min' hS
  let sp := M - jmin.val
  { offsets := insert sp (S.image (fun j : Fin M => j.val - jmin.val))
    span := sp
    zero_mem := by
      apply Finset.mem_insert_of_mem
      exact Finset.mem_image.mpr ⟨jmin, Finset.min'_mem S hS, Nat.sub_self _⟩
    span_mem := Finset.mem_insert_self _ _
    span_pos := by have := jmin.isLt; omega
    le_span := by
      intro a ha
      rcases Finset.mem_insert.mp ha with rfl | himg
      · exact le_rfl
      · obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp himg
        have := j.isLt; omega }

lemma monOfSubset_span_le (M : ℕ) (S : Finset (Fin M)) (hS : S.Nonempty) :
    (monOfSubset M S hS).span ≤ M := by
  dsimp [monOfSubset]; omega

lemma monOfSubset_parity_term (M : ℕ) (S : Finset (Fin M)) (hS : S.Nonempty) (a : State M) :
    (∏ off ∈ (monOfSubset M S hS).offsets.erase (monOfSubset M S hS).span,
      bitAt a (M - ((monOfSubset M S hS).span - off))) =
    ∏ j ∈ S, bitZ2 (a j) := by
  set jmin := S.min' hS
  set sp := M - jmin.val
  have hnot_mem : sp ∉ S.image (fun j : Fin M => j.val - jmin.val) := by
    intro hm
    obtain ⟨j, _, hj_eq⟩ := Finset.mem_image.mp hm
    have := j.isLt; omega
  have herase : (monOfSubset M S hS).offsets.erase (monOfSubset M S hS).span =
      S.image (fun j : Fin M => j.val - jmin.val) := by
    change (insert sp (S.image (fun j : Fin M => j.val - jmin.val))).erase sp = _
    exact Finset.erase_insert hnot_mem
  rw [herase]
  have hinj : Set.InjOn (fun j : Fin M => j.val - jmin.val) (S : Set (Fin M)) := by
    intro j₁ hj₁ j₂ hj₂ heq
    dsimp only at heq
    have hle1 : jmin.val ≤ j₁.val := Finset.min'_le S j₁ hj₁
    have hle2 : jmin.val ≤ j₂.val := Finset.min'_le S j₂ hj₂
    exact Fin.ext (by omega)
  rw [Finset.prod_image hinj]
  refine Finset.prod_congr rfl fun j hj => ?_
  have hle : jmin.val ≤ j.val := Finset.min'_le S j hj
  have hidx : M - (sp - (j.val - jmin.val)) = j.val := by
    have := j.isLt; omega
  change bitAt a (M - (sp - (j.val - jmin.val))) = bitZ2 (a j)
  rw [hidx]
  simp [bitAt, j.isLt]

/-- Evaluate the completion parity of a `CanonRSFamily M` on `State M`. -/
def evalCanonParity (M : ℕ) (fam : CanonRSFamily M) (a : State M) : ZMod 2 :=
  bitZ2 fam.1 + ∑ S ∈ fam.2, ∏ j ∈ S.val, bitZ2 (a j)

/-- Indicator state of a subset `U ⊆ Fin M`. -/
def stateOfFinset {M : ℕ} (U : Finset (Fin M)) : State M :=
  fun j => decide (j ∈ U)

/-- Support subset `{j : Fin M | a j = true}` of `a : State M`. -/
def suppOfState {M : ℕ} (a : State M) : Finset (Fin M) :=
  Finset.univ.filter (fun j => a j = true)

lemma stateOfFinset_supp {M : ℕ} (a : State M) : stateOfFinset (suppOfState a) = a := by
  funext j; simp [stateOfFinset, suppOfState]

lemma supp_stateOfFinset {M : ℕ} (U : Finset (Fin M)) : suppOfState (stateOfFinset U) = U := by
  ext j; simp [suppOfState, stateOfFinset]

/-- Boolean Möbius (ANF) coefficient of `g : State M → ZMod 2` at `T ⊆ Fin M`. -/
def mobiusCoeff {M : ℕ} (g : State M → ZMod 2) (T : Finset (Fin M)) : ZMod 2 :=
  ∑ U ∈ T.powerset, g (stateOfFinset U)

/-- Inverse ANF map from `State M → ZMod 2` to `CanonRSFamily M`. -/
def parityToCanonRS (M : ℕ) (g : State M → ZMod 2) : CanonRSFamily M :=
  (decide (mobiusCoeff g ∅ = 1),
   Finset.univ.filter (fun S : NonemptySub M => mobiusCoeff g S.val = 1))

private lemma sum_interval_zmod2 {α : Type*} [DecidableEq α] (U V : Finset α) (hUV : U ⊆ V) :
    (∑ _T ∈ V.powerset.filter (fun T => U ⊆ T), (1 : ZMod 2)) = if U = V then 1 else 0 := by
  let D := V \ U
  have hbij : (∑ _T ∈ V.powerset.filter (fun T => U ⊆ T), (1 : ZMod 2)) =
      ∑ W ∈ D.powerset, (1 : ZMod 2) := by
    refine Finset.sum_bij (fun T _ => T \ U) ?_ ?_ ?_ ?_
    · intro T hT
      rw [Finset.mem_powerset]
      have hTV : T ⊆ V := Finset.mem_powerset.mp (Finset.mem_filter.mp hT).1
      exact Finset.sdiff_subset_sdiff hTV ( Finset.Subset.refl U )
    · intro T₁ hT₁ T₂ hT₂ heq
      have h1 : U ⊆ T₁ := (Finset.mem_filter.mp hT₁).2
      have h2 : U ⊆ T₂ := (Finset.mem_filter.mp hT₂).2
      rw [← Finset.sdiff_union_of_subset h1, ← Finset.sdiff_union_of_subset h2, heq]
    · intro W hW
      have hWD : W ⊆ V \ U := Finset.mem_powerset.mp hW
      refine ⟨W ∪ U, ?_, ?_⟩
      · rw [Finset.mem_filter, Finset.mem_powerset]
        exact ⟨Finset.union_subset (hWD.trans Finset.sdiff_subset) hUV, Finset.subset_union_right⟩
      · exact Finset.union_sdiff_cancel_right
          (Finset.disjoint_left.mpr fun x hxW hxU => (Finset.mem_sdiff.mp (hWD hxW)).2 hxU)
    · intros; rfl
  rw [hbij, Finset.sum_const, Finset.card_powerset, nsmul_eq_mul, mul_one]
  by_cases hEq : U = V
  · subst hEq; simp [D]
  · simp only [hEq, ↓reduceIte]
    have hD_ne : D.Nonempty := by
      by_contra hempty
      rw [Finset.not_nonempty_iff_eq_empty, Finset.sdiff_eq_empty_iff_subset] at hempty
      exact hEq (Finset.Subset.antisymm hUV hempty)
    have hpos : 1 ≤ D.card := Finset.Nonempty.card_pos hD_ne
    have hpow : D.card = (D.card - 1) + 1 := by omega
    rw [hpow, pow_succ, Nat.cast_mul]
    have h2 : ((2 : ℕ) : ZMod 2) = 0 := rfl
    rw [h2, mul_zero]

private lemma prod_bitZ2_eq_ite_subset {M : ℕ} (T : Finset (Fin M)) (a : State M) :
    (∏ j ∈ T, bitZ2 (a j)) = if T ⊆ suppOfState a then 1 else 0 := by
  by_cases hsub : T ⊆ suppOfState a
  · simp only [hsub, ↓reduceIte]
    rw [zmod2_prod_eq_one_iff]
    intro j hj
    have htrue : a j = true := (Finset.mem_filter.mp (hsub hj)).2
    simp [htrue, bitZ2]
  · simp only [hsub, ↓reduceIte]
    have hex : ∃ j ∈ T, a j = false := by
      by_contra hall; push Not at hall
      apply hsub; intro j hj
      simp only [suppOfState, Finset.mem_filter, Finset.mem_univ, true_and]
      cases h : a j
      · exact absurd h (hall j hj)
      · rfl
    obtain ⟨j₀, hj₀, hfalse⟩ := hex
    exact Finset.prod_eq_zero hj₀ (by simp [hfalse, bitZ2])

/-- **Exact Canonical RS Family ↔ Completion-Parity Equivalence**:
    Every `g : State M → ZMod 2` corresponds bijectively to a unique `CanonRSFamily M`. -/
def canonRSFamilyEquivParity (M : ℕ) : CanonRSFamily M ≃ (State M → ZMod 2) where
  toFun := evalCanonParity M
  invFun := parityToCanonRS M
  right_inv := by
    intro g
    funext a
    unfold evalCanonParity parityToCanonRS
    dsimp only
    have hc0 : bitZ2 (decide (mobiusCoeff g ∅ = 1)) = mobiusCoeff g ∅ := by
      rcases (by have := ZMod.val_lt (mobiusCoeff g ∅); omega :
        (mobiusCoeff g ∅).val = 0 ∨ (mobiusCoeff g ∅).val = 1) with h0 | h1
      · have hz : mobiusCoeff g ∅ = 0 := (ZMod.val_eq_zero _).mp h0
        simp [hz, bitZ2]
      · have hz : mobiusCoeff g ∅ = 1 := by
          rw [← ZMod.natCast_zmod_val (mobiusCoeff g ∅), h1]; rfl
        simp [hz, bitZ2]
    rw [hc0]
    -- Rewrite sum over `NonemptySub M` as sum over `T ∈ univ.powerset.erase ∅`
    have hsum_ne :
        (∑ S ∈ Finset.univ.filter (fun S : NonemptySub M => mobiusCoeff g S.val = 1),
          ∏ j ∈ S.val, bitZ2 (a j)) =
        ∑ T ∈ (Finset.univ : Finset (Fin M)).powerset.erase ∅,
          mobiusCoeff g T * ∏ j ∈ T, bitZ2 (a j) := by
      have hfilter_sum :
          (∑ S ∈ Finset.univ.filter (fun S : NonemptySub M => mobiusCoeff g S.val = 1),
            ∏ j ∈ S.val, bitZ2 (a j)) =
          ∑ S : NonemptySub M, mobiusCoeff g S.val * ∏ j ∈ S.val, bitZ2 (a j) := by
        rw [Finset.sum_filter]
        refine Finset.sum_congr rfl fun S _ => ?_
        rcases (by have := ZMod.val_lt (mobiusCoeff g S.val); omega :
          (mobiusCoeff g S.val).val = 0 ∨ (mobiusCoeff g S.val).val = 1) with h0 | h1
        · have hz : mobiusCoeff g S.val = 0 := (ZMod.val_eq_zero _).mp h0
          simp [hz]
        · have hz : mobiusCoeff g S.val = 1 := by
            rw [← ZMod.natCast_zmod_val (mobiusCoeff g S.val), h1]; rfl
          simp [hz]
      rw [hfilter_sum]
      refine Finset.sum_bij (fun (S : NonemptySub M) _ => S.val) ?_ ?_ ?_ ?_
      · intro S _; exact Finset.mem_erase.mpr ⟨S.property.ne_empty, Finset.mem_powerset.mpr (Finset.subset_univ _)⟩
      · intro S₁ _ S₂ _ h; exact Subtype.ext h
      · intro T hT
        have hne : T.Nonempty := Finset.nonempty_iff_ne_empty.mpr (Finset.mem_erase.mp hT).1
        exact ⟨⟨T, hne⟩, Finset.mem_univ _, rfl⟩
      · intros; rfl
    rw [hsum_ne]
    have hfull :
        mobiusCoeff g ∅ +
          (∑ T ∈ (Finset.univ : Finset (Fin M)).powerset.erase ∅,
            mobiusCoeff g T * ∏ j ∈ T, bitZ2 (a j)) =
        ∑ T ∈ (Finset.univ : Finset (Fin M)).powerset,
          mobiusCoeff g T * ∏ j ∈ T, bitZ2 (a j) := by
      have hempty_mem : (∅ : Finset (Fin M)) ∈ (Finset.univ : Finset (Fin M)).powerset :=
        Finset.empty_mem_powerset _
      rw [← Finset.add_sum_erase _ _ hempty_mem]
      simp
    rw [hfull]
    simp_rw [prod_bitZ2_eq_ite_subset]
    -- Restrict sum to `T ∈ (suppOfState a).powerset`
    have hsupp_sub :
        (∑ T ∈ (Finset.univ : Finset (Fin M)).powerset,
          mobiusCoeff g T * (if T ⊆ suppOfState a then 1 else 0)) =
        ∑ T ∈ (suppOfState a).powerset, mobiusCoeff g T := by
      simp_rw [mul_ite, mul_one, mul_zero, ← Finset.sum_filter]
      have hfeq : (Finset.univ : Finset (Fin M)).powerset.filter (fun T => T ⊆ suppOfState a) =
          (suppOfState a).powerset := by
        ext T; simp
      rw [hfeq]
    rw [hsupp_sub]
    unfold mobiusCoeff
    -- Swap sums over `U ⊆ T ⊆ suppOfState a`!
    have hswap :
        (∑ T ∈ (suppOfState a).powerset, ∑ U ∈ T.powerset, g (stateOfFinset U)) =
        ∑ U ∈ (suppOfState a).powerset,
          g (stateOfFinset U) *
            (∑ T ∈ (suppOfState a).powerset.filter (fun T => U ⊆ T), (1 : ZMod 2)) := by
      calc
        (∑ T ∈ (suppOfState a).powerset, ∑ U ∈ T.powerset, g (stateOfFinset U))
          = ∑ T ∈ (suppOfState a).powerset,
              ∑ U ∈ (suppOfState a).powerset, if U ⊆ T then g (stateOfFinset U) else 0 := by
              refine Finset.sum_congr rfl fun T hT => ?_
              rw [← Finset.sum_filter]
              have hfeq : (suppOfState a).powerset.filter (fun U => U ⊆ T) = T.powerset := by
                ext U; simp only [Finset.mem_filter, Finset.mem_powerset]
                have hTsub := Finset.mem_powerset.mp hT
                exact ⟨fun h => h.2, fun h => ⟨h.trans hTsub, h⟩⟩
              rw [hfeq]
        _ = ∑ U ∈ (suppOfState a).powerset,
              ∑ T ∈ (suppOfState a).powerset, if U ⊆ T then g (stateOfFinset U) else 0 :=
              Finset.sum_comm
        _ = _ := by
              refine Finset.sum_congr rfl fun U _ => ?_
              rw [Finset.mul_sum]
              rw [← Finset.sum_filter]
              simp
    rw [hswap]
    rw [Finset.sum_eq_single (suppOfState a)]
    · rw [sum_interval_zmod2 _ _ (Finset.Subset.refl _)]
      simp [stateOfFinset_supp]
    · intro U hU hne
      rw [sum_interval_zmod2 U (suppOfState a) (Finset.mem_powerset.mp hU)]
      simp [hne]
    · intro h; exact absurd (Finset.mem_powerset.mpr (Finset.Subset.refl _)) h
  left_inv := by
    rintro ⟨c₁, F⟩
    have hmob_eval : ∀ T : Finset (Fin M),
        mobiusCoeff (evalCanonParity M (c₁, F)) T =
          (if T = ∅ then bitZ2 c₁ else 0) +
          ∑ S ∈ F, (if S.val = T then 1 else 0) := by
      intro T
      unfold mobiusCoeff evalCanonParity
      rw [Finset.sum_add_distrib]
      congr 1
      · rw [Finset.sum_const, Finset.card_powerset, nsmul_eq_mul]
        by_cases hT : T = ∅
        · subst hT; simp
        · simp only [hT, ↓reduceIte]
          have hpos : 1 ≤ T.card := Finset.Nonempty.card_pos (Finset.nonempty_iff_ne_empty.mpr hT)
          have hpow : T.card = (T.card - 1) + 1 := by omega
          rw [hpow, pow_succ, Nat.cast_mul, show ((2 : ℕ) : ZMod 2) = 0 from rfl, mul_zero, zero_mul]
      · rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun S _ => ?_
        simp_rw [prod_bitZ2_eq_ite_subset, supp_stateOfFinset]
        by_cases hST : S.val ⊆ T
        · have hfeq : (∑ U ∈ T.powerset, if S.val ⊆ U then (1 : ZMod 2) else 0) =
              ∑ U ∈ T.powerset.filter (fun U => S.val ⊆ U), (1 : ZMod 2) := by
            rw [Finset.sum_filter]
          rw [hfeq, sum_interval_zmod2 S.val T hST]
        · have h0 : (∑ U ∈ T.powerset, if S.val ⊆ U then (1 : ZMod 2) else 0) = 0 := by
            refine Finset.sum_eq_zero fun U hU => ?_
            have hnot : ¬ (S.val ⊆ U) := fun h => hST (h.trans (Finset.mem_powerset.mp hU))
            simp [hnot]
          have hne : S.val ≠ T := fun h => hST (h ▸ Finset.Subset.refl _)
          simp [h0, hne]
    apply Prod.ext
    · dsimp [parityToCanonRS]
      rw [hmob_eval ∅]
      have h0 : (∑ S ∈ F, if S.val = (∅ : Finset (Fin M)) then (1 : ZMod 2) else 0) = 0 := by
        refine Finset.sum_eq_zero fun S _ => ?_
        simp [S.property.ne_empty]
      simp only [↓reduceIte, h0, add_zero]
      cases c₁ <;> decide
    · dsimp [parityToCanonRS]
      ext S
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      simp only [hmob_eval S.val, S.property.ne_empty, ↓reduceIte, zero_add]
      by_cases hmem : S ∈ F
      · rw [Finset.sum_eq_single S]
        · simp [hmem]
        · intro S' _ hne
          have hvne : S'.val ≠ S.val := fun h => hne (Subtype.ext h)
          simp [hvne]
        · intro h; exact absurd hmem h
      · have h0 : (∑ S' ∈ F, if S'.val = S.val then (1 : ZMod 2) else 0) = 0 := by
          refine Finset.sum_eq_zero fun S' hS' => ?_
          have hvne : S'.val ≠ S.val := fun h => hmem (Subtype.ext h ▸ hS')
          simp [hvne]
        rw [h0]; simp [hmem]


def mon12 : Monomial where
  offsets := {0, 1}
  span := 1
  zero_mem := by decide
  span_mem := by decide
  span_pos := by omega
  le_span := by intro a ha; fin_cases ha <;> omega

def mon13 : Monomial where
  offsets := {0, 2}
  span := 2
  zero_mem := by decide
  span_mem := by decide
  span_pos := by omega
  le_span := by intro a ha; fin_cases ha <;> omega

def mon123 : Monomial where
  offsets := {0, 1, 2}
  span := 2
  zero_mem := by decide
  span_mem := by decide
  span_pos := by omega
  le_span := by intro a ha; fin_cases ha <;> omega

def mon124 : Monomial where
  offsets := {0, 1, 3}
  span := 3
  zero_mem := by decide
  span_mem := by decide
  span_pos := by omega
  le_span := by intro a ha; fin_cases ha <;> omega

def mon134 : Monomial where
  offsets := {0, 2, 3}
  span := 3
  zero_mem := by decide
  span_mem := by decide
  span_pos := by omega
  le_span := by intro a ha; fin_cases ha <;> omega

def mon135 : Monomial where
  offsets := {0, 2, 4}
  span := 4
  zero_mem := by decide
  span_mem := by decide
  span_pos := by omega
  le_span := by intro a ha; fin_cases ha <;> omega

def mon1235 : Monomial where
  offsets := {0, 1, 2, 4}
  span := 4
  zero_mem := by decide
  span_mem := by decide
  span_pos := by omega
  le_span := by intro a ha; fin_cases ha <;> omega

def mon1245 : Monomial where
  offsets := {0, 1, 3, 4}
  span := 4
  zero_mem := by decide
  span_mem := by decide
  span_pos := by omega
  le_span := by intro a ha; fin_cases ha <;> omega

/-- Minimum-complexity defective RS witness `f* = (1, 2) + (1, 2, 4) + (1, 3, 5)` (`M = 4, d = 3`). -/
def famDefectiveStar : Fin 3 → Monomial := ![mon12, mon124, mon135]

/-- Non-constant homogeneous cubic RS witness `f_bal = (1, 2) + (1, 3) + (1, 2, 4)` (`M = 3, B^7 = 0`). -/
def famHomCubicBal : Fin 3 → Monomial := ![mon12, mon13, mon124]

def finToState (M : ℕ) (k : Fin (2 ^ M)) : State M :=
  fun j => decide ((k.val / 2 ^ (M - 1 - j.val)) % 2 = 1)

def stateToFin (M : ℕ) (a : State M) : Fin (2 ^ M) :=
  ⟨∑ j : Fin M, if a j then 2 ^ (M - 1 - j.val) else 0, by
    have hsum : ∀ (M : ℕ) (a : Fin M → Bool),
        (∑ j : Fin M, if a j then 2 ^ (M - 1 - j.val) else 0) < 2 ^ M := by
      intro M; induction M with
      | zero => intro _; simp
      | succ M ih =>
        intro a; rw [Fin.sum_univ_succ]
        have htail : (∑ j : Fin M, if a j.succ then 2 ^ (M + 1 - 1 - j.succ.val) else 0) < 2 ^ M := by
          convert ih (fun j => a j.succ) using 2 with j
          congr 2; simp only [Fin.val_succ]; omega
        have h0 : M + 1 - 1 - (0 : Fin (M + 1)).val = M := by simp
        rw [h0]; split_ifs <;> omega
    exact hsum M a⟩

def stateEquiv2 : Fin 4 ≃ State 2 where
  toFun := finToState 2
  invFun := stateToFin 2
  left_inv := by decide
  right_inv := by decide

def stateEquiv3 : Fin 8 ≃ State 3 where
  toFun := finToState 3
  invFun := stateToFin 3
  left_inv := by decide
  right_inv := by decide

def stateEquiv4 : Fin 16 ≃ State 4 where
  toFun := finToState 4
  invFun := stateToFin 4
  left_inv := by decide
  right_inv := by decide

lemma trace_reindex_eq {α β R : Type*} [Fintype α] [Fintype β] [AddCommMonoid R]
    (e : α ≃ β) (A : Matrix α α R) : (Matrix.reindex e e A).trace = A.trace := by
  simp only [Matrix.trace, Matrix.diag_apply, Matrix.reindex_apply, Matrix.submatrix_apply]
  exact Fintype.sum_equiv e.symm _ _ (fun _ => rfl)

/-- `16 × 16` transfer matrix `B_{f*}` of `f* = (1, 2) + (1, 2, 4) + (1, 3, 5)` on `Fin 16`. -/
def Bstar_fin : Matrix (Fin 16) (Fin 16) ℤ :=
  Matrix.reindex stateEquiv4.symm stateEquiv4.symm (genDeBruijnMatrix 4 famDefectiveStar false)

def vStar : Fin 16 → ℤ := ![4, 3, 4, 1, 4, -3, 4, 3, 4, 3, 4, 3, 4, -3, 4, 3]
def uStar : Fin 16 → ℤ := ![2, 2, 2, 2, 2, -2, 2, 2, 2, 2, 2, 2, 2, -2, 2, 2]

/-- **Defective Nonzero Jordan Block Witness & Secular Open-Walk Growth Law (`M = 4, d = 3`)**:
    For `f* = (1, 2) + (1, 2, 4) + (1, 3, 5)`:
    1. `(B_{f*}^3 - 2I) v* = u* ≠ 0` and `(B_{f*}^3 - 2I) u* = 0`;
    2. For EVERY `k ≥ 1`, `(B_{f*}^{3k}) v* = 2^k v* + k · 2^(k-1) u*`. -/
theorem obelisk_defective_nonzero_jordan_witness :
    ((Bstar_fin ^ 3 - (2 : ℤ) • (1 : Matrix (Fin 16) (Fin 16) ℤ)) *ᵥ vStar = uStar) ∧
    (uStar ≠ 0) ∧
    ((Bstar_fin ^ 3 - (2 : ℤ) • (1 : Matrix (Fin 16) (Fin 16) ℤ)) *ᵥ uStar = 0) ∧
    (∀ k : ℕ, 1 ≤ k →
      (Bstar_fin ^ (3 * k)) *ᵥ vStar =
        ((2 : ℤ) ^ k) • vStar + ((k : ℤ) * (2 : ℤ) ^ (k - 1)) • uStar) := by
  let A3 : Matrix (Fin 16) (Fin 16) ℤ := Bstar_fin * Bstar_fin * Bstar_fin
  have hpow3 : Bstar_fin ^ 3 = A3 := by simp [A3, pow_succ]
  have h1 : (A3 - (2 : ℤ) • (1 : Matrix (Fin 16) (Fin 16) ℤ)) *ᵥ vStar = uStar := by decide
  have hne : uStar ≠ 0 := by
    intro h
    have h0 : uStar 0 = 0 := congrFun h 0
    revert h0; decide
  have h2 : (A3 - (2 : ℤ) • (1 : Matrix (Fin 16) (Fin 16) ℤ)) *ᵥ uStar = 0 := by decide
  have hA3v : A3 *ᵥ vStar = (2 : ℤ) • vStar + uStar := by
    have hs : A3 *ᵥ vStar - ((2 : ℤ) • (1 : Matrix (Fin 16) (Fin 16) ℤ)) *ᵥ vStar = uStar := by
      rwa [← Matrix.sub_mulVec]
    simp only [Matrix.smul_mulVec, Matrix.one_mulVec] at hs
    ext i; have hi := congrFun hs i; dsimp at hi ⊢; linarith
  have hA3u : A3 *ᵥ uStar = (2 : ℤ) • uStar := by
    have hs : A3 *ᵥ uStar - ((2 : ℤ) • (1 : Matrix (Fin 16) (Fin 16) ℤ)) *ᵥ uStar = 0 := by
      rwa [← Matrix.sub_mulVec]
    simp only [Matrix.smul_mulVec, Matrix.one_mulVec] at hs
    ext i; have hi := congrFun hs i; dsimp at hi ⊢; linarith
  rw [hpow3]
  refine ⟨h1, hne, h2, ?_⟩
  intro k hk
  obtain ⟨m, rfl⟩ : ∃ m : ℕ, k = m + 1 := ⟨k - 1, by omega⟩
  clear hk
  induction m with
  | zero =>
    simp [hpow3, hA3v]
  | succ m ih =>
    have hmul : Bstar_fin ^ (3 * (m + 1 + 1)) = A3 * Bstar_fin ^ (3 * (m + 1)) := by
      rw [show 3 * (m + 1 + 1) = 3 + 3 * (m + 1) by omega, pow_add, hpow3]
    rw [hmul, ← Matrix.mulVec_mulVec, ih, Matrix.mulVec_add, Matrix.mulVec_smul,
      Matrix.mulVec_smul, hA3v, hA3u]
    ext i
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Nat.add_sub_cancel]
    push_cast
    rw [pow_succ (2 : ℤ) (m + 1), pow_succ (2 : ℤ) m]
    ring


/-- Spatial reversal `O ↦ {span - a : a ∈ O}` of a generating `Monomial`. -/
def revMon (mon : Monomial) : Monomial where
  offsets := mon.offsets.image (fun a => mon.span - a)
  span := mon.span
  zero_mem := Finset.mem_image.mpr ⟨mon.span, mon.span_mem, Nat.sub_self _⟩
  span_mem := Finset.mem_image.mpr ⟨0, mon.zero_mem, Nat.sub_zero _⟩
  span_pos := mon.span_pos
  le_span := by
    intro b hb
    obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp hb
    omega

/-- Reversal `u_{n-1-i}` of an `n`-bit word `u : Fin n → Bool`. -/
def revWord {n : ℕ} (u : Fin n → Bool) : Fin n → Bool :=
  fun i => u ⟨n - 1 - i.val, by omega⟩

/-- Cyclic left rotation `u_{(i + s) % n}` of an `n`-bit word `u : Fin n → Bool`. -/
def rotWord {n : ℕ} [NeZero n] (s : ℕ) (u : Fin n → Bool) : Fin n → Bool :=
  fun i => u ⟨(i.val + s) % n, Nat.mod_lt _ (NeZero.pos n)⟩

/-- `m`-fold periodic tiling `u^m : Fin (p * m) → Bool` of a period-`p` pattern `u`. -/
def tileWord {p : ℕ} [NeZero p] (m : ℕ) (u : Fin p → Bool) : Fin (p * m) → Bool :=
  fun i => u ⟨i.val % p, Nat.mod_lt _ (NeZero.pos p)⟩

private def revFinEquiv (n : ℕ) : Fin n ≃ Fin n where
  toFun := fun i => ⟨n - 1 - i.val, by omega⟩
  invFun := fun i => ⟨n - 1 - i.val, by omega⟩
  left_inv := fun i => Fin.ext (by dsimp; omega)
  right_inv := fun i => Fin.ext (by dsimp; omega)

private def rotFinEquiv (n : ℕ) [NeZero n] (s : ℕ) : Fin n ≃ Fin n where
  toFun := fun i => ⟨(i.val + s) % n, Nat.mod_lt _ (NeZero.pos n)⟩
  invFun := fun j => cycSub n j.val s
  left_inv := fun i => by
    apply Fin.ext; dsimp only [cycSub]
    have hle : s % n ≤ n := le_of_lt (Nat.mod_lt s (NeZero.pos n))
    have hz : (((i.val + s) % n + (n - s % n) : ℕ) : ZMod n) = (i.val : ZMod n) := by
      rw [Nat.cast_add, ZMod.natCast_mod, Nat.cast_add, Nat.cast_sub hle,
        ZMod.natCast_self, zero_sub, ZMod.natCast_mod]; ring
    have hm := (ZMod.natCast_eq_natCast_iff' _ _ _).mp hz
    rwa [Nat.mod_eq_of_lt i.isLt] at hm
  right_inv := fun j => by
    apply Fin.ext; dsimp only
    rw [cycSub_add_mod, Nat.mod_eq_of_lt j.isLt]

/-- **Universal Dihedral-Reversal Walsh Duality Theorem**:
    For EVERY RS family `mons`, `c₁ c₀ : Bool`, `n ≥ 1`, shift `s : ℕ`, and mask `u : Fin n → Bool`:
    1. `W_f(rotWord s u) = W_f(u)` (rotation invariance of Walsh spectrum);
    2. `W_{f^rev}(u) = W_f(revWord u)` (spatial reversal duality). -/
theorem obelisk_reversal_walsh_duality {m : ℕ} (mons : Fin m → Monomial)
    (c₁ c₀ : Bool) (n : ℕ) [NeZero n] (s : ℕ) (u : Fin n → Bool) :
    walsh (generalRS mons c₁ c₀ n) (rotWord s u) = walsh (generalRS mons c₁ c₀ n) u ∧
    walsh (generalRS (fun k => revMon (mons k)) c₁ c₀ n) u =
      walsh (generalRS mons c₁ c₀ n) (revWord u) := by
  have hn : 0 < n := NeZero.pos n
  constructor
  · -- Rotation invariance: reindex `x ↦ rotWord s x`!
    unfold walsh
    let eX : (Fin n → Bool) ≃ (Fin n → Bool) :=
      { toFun := fun x j => x ((rotFinEquiv n s).symm j)
        invFun := fun y i => y (rotFinEquiv n s i)
        left_inv := fun x => by funext i; simp
        right_inv := fun y => by funext j; simp }
    have heX_rot : ∀ (x : Fin n → Bool) (i : Fin n), eX x (rotFinEquiv n s i) = x i := by
      intro x i; dsimp [eX]; rw [Equiv.symm_apply_apply]
    have hidx_rot : ∀ (i : Fin n) (a : ℕ),
        (⟨((rotFinEquiv n s i).val + a) % n, Nat.mod_lt _ hn⟩ : Fin n) =
        rotFinEquiv n s ⟨(i.val + a) % n, Nat.mod_lt _ hn⟩ := by
      intro i a; apply Fin.ext; dsimp [rotFinEquiv]
      rw [Nat.mod_add_mod, Nat.mod_add_mod, show i.val + s + a = i.val + a + s by omega]
    refine Fintype.sum_equiv eX _ _ fun x => ?_
    congr 1; congr 1
    · unfold generalRS genSum
      congr 1
      by_cases hc₁ : c₁
      · simp only [hc₁, ↓reduceIte]
        congr 1
        · exact Fintype.sum_equiv (rotFinEquiv n s) _ _ fun i => by rw [heX_rot]
        · refine Finset.sum_congr rfl fun k _ => ?_
          refine Fintype.sum_equiv (rotFinEquiv n s) _ _ fun i => ?_
          unfold evalMon
          refine Finset.prod_congr rfl fun a _ => ?_
          rw [hidx_rot i a, heX_rot]
      · simp only [hc₁, Bool.false_eq_true, ↓reduceIte, zero_add]
        refine Finset.sum_congr rfl fun k _ => ?_
        refine Fintype.sum_equiv (rotFinEquiv n s) _ _ fun i => ?_
        unfold evalMon
        refine Finset.prod_congr rfl fun a _ => ?_
        rw [hidx_rot i a, heX_rot]
    · exact Fintype.sum_equiv (rotFinEquiv n s) _ _ fun i => by
        rw [heX_rot]; rfl
  · -- Reversal duality: reindex `x ↦ revWord x`!
    unfold walsh
    let eR : (Fin n → Bool) ≃ (Fin n → Bool) :=
      { toFun := revWord
        invFun := revWord
        left_inv := fun x => by funext i; simp [revWord]; congr 1; apply Fin.ext; dsimp; omega
        right_inv := fun x => by funext i; simp [revWord]; congr 1; apply Fin.ext; dsimp; omega }
    have hrev_inv : ∀ (y : Fin n → Bool) (i : Fin n), revWord y (revFinEquiv n i) = y i := by
      intro y i; dsimp [revWord, revFinEquiv]; congr 1; apply Fin.ext; dsimp; omega
    refine Fintype.sum_equiv eR _ _ fun x => ?_
    congr 1; congr 1
    · unfold generalRS genSum
      congr 1; congr 1
      · by_cases hc₁ : c₁
        · simp only [hc₁, ↓reduceIte]
          exact Fintype.sum_equiv (revFinEquiv n) _ _ fun i => by
            dsimp [eR]; rw [hrev_inv]
        · simp [hc₁]
      · refine Finset.sum_congr rfl fun k _ => ?_
        -- Bijection on `i : Fin n` sending `i` to `j` with `n - 1 - ((i + span) % n) = j`!
        let sp := (mons k).span
        let eI : Fin n ≃ Fin n := (rotFinEquiv n sp).trans (revFinEquiv n)
        refine Fintype.sum_equiv eI _ _ fun i => ?_
        unfold evalMon revMon
        have hinj : Set.InjOn (fun a : ℕ => sp - a) ((mons k).offsets : Set ℕ) := by
          intro a₁ ha₁ a₂ ha₂ heq
          dsimp only at heq
          have h1 := (mons k).le_span a₁ ha₁
          have h2 := (mons k).le_span a₂ ha₂
          omega
        rw [Finset.prod_image hinj]
        refine Finset.prod_congr rfl fun a ha => ?_
        have ha_le : a ≤ sp := (mons k).le_span a ha
        dsimp [eR, revWord, eI, revFinEquiv, rotFinEquiv]
        congr 2; apply Fin.ext; dsimp
        -- Show `n - 1 - (i + (sp - a)) % n = (n - 1 - (i + sp) % n + a) % n` via `ZMod n`!
        have hlt1 : (i.val + (sp - a)) % n < n := Nat.mod_lt _ hn
        have hlt2 : (i.val + sp) % n < n := Nat.mod_lt _ hn
        have hlt_lhs : n - 1 - (i.val + (sp - a)) % n < n := by omega
        have hz : ((n - 1 - (i.val + (sp - a)) % n : ℕ) : ZMod n) =
            ((n - 1 - (i.val + sp) % n + a : ℕ) : ZMod n) := by
          have hle1 : (i.val + (sp - a)) % n ≤ n - 1 := by omega
          have hle2 : (i.val + sp) % n ≤ n - 1 := by omega
          have hn1 : 1 ≤ n := by omega
          rw [Nat.cast_add, Nat.cast_sub hle1, Nat.cast_sub hle2, Nat.cast_sub hn1,
            ZMod.natCast_self, zero_sub, ZMod.natCast_mod, ZMod.natCast_mod,
            Nat.cast_add, Nat.cast_add, Nat.cast_sub ha_le]
          ring
        have hmod := (ZMod.natCast_eq_natCast_iff' _ _ _).mp hz
        rw [Nat.mod_eq_of_lt hlt_lhs] at hmod
        have hlt_rhs : (n - 1 - (i.val + sp) % n + a) % n < n := Nat.mod_lt _ hn
        omega
    · exact Fintype.sum_equiv (revFinEquiv n) _ _ fun i => by
        dsimp [eR]; rw [hrev_inv, hrev_inv]

/-- Every binary word of length `1 ≤ p ≤ 5` is achiral (equal to a cyclic shift of its reversal). -/
private lemma achiral_pattern_le_five (p : ℕ) (hp1 : 1 ≤ p) (hp5 : p ≤ 5) (u : Fin p → Bool) :
    haveI : NeZero p := ⟨by omega⟩
    ∃ s : ℕ, revWord u = rotWord s u := by
  have hcases : p = 1 ∨ p = 2 ∨ p = 3 ∨ p = 4 ∨ p = 5 := by omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl
  · obtain ⟨s, hs⟩ := (by decide : ∀ u : Fin 1 → Bool, ∃ s : Fin 1, revWord u = rotWord s.val u) u
    exact ⟨s.val, hs⟩
  · obtain ⟨s, hs⟩ := (by decide : ∀ u : Fin 2 → Bool, ∃ s : Fin 2, revWord u = rotWord s.val u) u
    exact ⟨s.val, hs⟩
  · obtain ⟨s, hs⟩ := (by decide : ∀ u : Fin 3 → Bool, ∃ s : Fin 3, revWord u = rotWord s.val u) u
    exact ⟨s.val, hs⟩
  · obtain ⟨s, hs⟩ := (by decide : ∀ u : Fin 4 → Bool, ∃ s : Fin 4, revWord u = rotWord s.val u) u
    exact ⟨s.val, hs⟩
  · obtain ⟨s, hs⟩ := (by decide : ∀ u : Fin 5 → Bool, ∃ s : Fin 5, revWord u = rotWord s.val u) u
    exact ⟨s.val, hs⟩

private lemma revWord_tileWord_eq_rotWord {p : ℕ} [NeZero p] (m s : ℕ) [NeZero m]
    (u : Fin p → Bool) (hach : revWord u = rotWord s u) :
    haveI : NeZero (p * m) := ⟨Nat.mul_ne_zero (NeZero.ne p) (NeZero.ne m)⟩
    revWord (tileWord m u) = rotWord s (tileWord m u) := by
  have hp : 0 < p := NeZero.pos p
  have _ : 0 < m := NeZero.pos m
  have : NeZero (p * m) := ⟨Nat.mul_ne_zero (NeZero.ne p) (NeZero.ne m)⟩
  funext i
  dsimp only [revWord, rotWord, tileWord]
  -- Key mod identity: `(p * m - 1 - i) % p = p - 1 - i % p`!
  have hmod1 : (p * m - 1 - i.val) % p = p - 1 - i.val % p := by
    have hrem : i.val % p < p := Nat.mod_lt _ hp
    have hdiv : i.val / p < m := (Nat.div_lt_iff_lt_mul hp).mpr
      (calc i.val < p * m := i.isLt
            _ = m * p := Nat.mul_comm p m)
    have hdecomp : p * m - 1 - i.val = (p - 1 - i.val % p) + p * (m - 1 - i.val / p) := by
      have hi := (Nat.div_add_mod i.val p).symm
      have hmul_le : p * (i.val / p + 1) ≤ p * m := Nat.mul_le_mul_left p (by omega)
      have hmul_succ : p * (i.val / p + 1) = p * (i.val / p) + p := by ring
      have hdist : p * m - p * (i.val / p + 1) = p * (m - 1 - i.val / p) := by
        rw [show m - 1 - i.val / p = m - (i.val / p + 1) by omega, Nat.mul_sub_left_distrib]
      omega
    calc
      (p * m - 1 - i.val) % p
        = (p - 1 - i.val % p + p * (m - 1 - i.val / p)) % p := by rw [hdecomp]
      _ = (p - 1 - i.val % p) % p := Nat.add_mul_mod_self_left _ _ _
      _ = p - 1 - i.val % p := Nat.mod_eq_of_lt (by omega)
  have hmod2 : ((i.val + s) % (p * m)) % p = (i.val % p + s) % p := by
    have hgen : ∀ k : ℕ, ((k + s) % (p * m)) % p = (k % p + s) % p := fun k => by
      rw [show p * m = m * p by ring, Nat.mod_mul_left_mod, Nat.mod_add_mod]
    exact hgen i.val
  have hstep := congrFun hach ⟨i.val % p, Nat.mod_lt _ hp⟩
  dsimp only [revWord, rotWord] at hstep
  have hL : (⟨(p * m - 1 - i.val) % p, Nat.mod_lt _ hp⟩ : Fin p) =
      ⟨p - 1 - i.val % p, by have := Nat.mod_lt i.val hp; omega⟩ := Fin.ext hmod1
  have hR : (⟨((i.val + s) % (p * m)) % p, Nat.mod_lt _ hp⟩ : Fin p) =
      ⟨(i.val % p + s) % p, Nat.mod_lt _ hp⟩ := Fin.ext hmod2
  rw [hL, hR, hstep]

/-- **Universal Period-`≤ 5` Chiral Blindness Theorem**:
    For EVERY RS family `mons`, `c₁ c₀ : Bool`, EVERY period `1 ≤ p ≤ 5`, EVERY pattern
    `u : Fin p → Bool`, and EVERY repetition count `m ≥ 1`:
    `W_{(f^rev)_{p*m}}(u^m) = W_{f_{p*m}}(u^m)`.
    No periodic Walsh probe of period `p ≤ 5` can EVER separate ANY chiral RS family from its
    reversal at ANY dimension `n = p * m`! -/
theorem obelisk_periodic_walsh_blind_le_five {m_mon : ℕ} (mons : Fin m_mon → Monomial)
    (c₁ c₀ : Bool) (p : ℕ) (hp1 : 1 ≤ p) (hp5 : p ≤ 5)
    [NeZero p] (u : Fin p → Bool) (m : ℕ) [NeZero m] :
    haveI : NeZero (p * m) := ⟨Nat.mul_ne_zero (NeZero.ne p) (NeZero.ne m)⟩
    walsh (generalRS (fun k => revMon (mons k)) c₁ c₀ (p * m)) (tileWord m u) =
      walsh (generalRS mons c₁ c₀ (p * m)) (tileWord m u) := by
  have : NeZero (p * m) := ⟨Nat.mul_ne_zero (NeZero.ne p) (NeZero.ne m)⟩
  obtain ⟨s, hs⟩ := achiral_pattern_le_five p hp1 hp5 u
  have htile := revWord_tileWord_eq_rotWord m s u hs
  obtain ⟨hrot, hrev⟩ := obelisk_reversal_walsh_duality mons c₁ c₀ (p * m) s (tileWord m u)
  rw [hrev, htile, hrot]


/-- Full canonical RS specification `(c₀, c₁, F)` of span `≤ M`. -/
abbrev FullCanonRSFamily (M : ℕ) := Bool × Bool × Finset (NonemptySub M)

/-- Evaluate a `FullCanonRSFamily M` on `x : Fin n → Bool`. -/
def evalFullCanonRS (M n : ℕ) [NeZero n] (spec : FullCanonRSFamily M)
    (x : Fin n → Bool) : ZMod 2 :=
  bitZ2 spec.1 +
  (if spec.2.1 then ∑ i : Fin n, bitZ2 (x i) else 0) +
  ∑ S ∈ spec.2.2, ∑ i : Fin n, evalMon (monOfSubset M S.val S.property) n x i

/-- Full Walsh spectrum sensor at dimension `n` (`u ↦ W_{f_n}(u)`). -/
def walshSpectrumSensor (M n : ℕ) [NeZero n] (spec : FullCanonRSFamily M) :
    (Fin n → Bool) → ℤ :=
  walsh (evalFullCanonRS M n spec)

/-- **Walsh-Hadamard Inversion / Injectivity (`𝔽₂^n`)**:
    Equal Walsh transforms across `u : Fin n → Bool` force identical Boolean truth tables. -/
lemma walsh_injective {n : ℕ} {f g : (Fin n → Bool) → ZMod 2}
    (h : walsh f = walsh g) : f = g := by
  have horth : ∀ x y : Fin n → Bool,
      (∑ u : Fin n → Bool, sgnZ2 (∑ i : Fin n, bitZ2 (u i) * (bitZ2 (x i) + bitZ2 (y i)))) =
      if x = y then (2 : ℤ) ^ n else 0 := by
    intro x y
    have hprod : ∀ u : Fin n → Bool,
        sgnZ2 (∑ i : Fin n, bitZ2 (u i) * (bitZ2 (x i) + bitZ2 (y i))) =
        ∏ i : Fin n, sgnZ2 (bitZ2 (u i) * (bitZ2 (x i) + bitZ2 (y i))) :=
      fun u => sgnZ2_sum Finset.univ _
    simp_rw [hprod]
    have hps := (Fintype.prod_sum (fun (i : Fin n) (b : Bool) =>
      sgnZ2 (bitZ2 b * (bitZ2 (x i) + bitZ2 (y i))))).symm
    rw [hps]
    by_cases hxy : x = y
    · subst hxy
      simp only [↓reduceIte]
      have h1 : ∀ i : Fin n,
          (∑ b : Bool, sgnZ2 (bitZ2 b * (bitZ2 (x i) + bitZ2 (x i)))) = (2 : ℤ) := by
        intro i; rw [zmod2_add_self]; simp [sgnZ2_zero]
      simp_rw [h1]; simp
    · simp only [hxy, ↓reduceIte]
      have hex : ∃ i₀ : Fin n, x i₀ ≠ y i₀ := by
        by_contra hall; push Not at hall; exact hxy (funext hall)
      obtain ⟨i₀, hi₀⟩ := hex
      refine Finset.prod_eq_zero (Finset.mem_univ i₀) ?_
      cases hxi : x i₀ <;> cases hyi : y i₀
      · exact absurd (hxi.trans hyi.symm) hi₀
      · decide
      · decide
      · exact absurd (hxi.trans hyi.symm) hi₀
  have hinv : ∀ (fn : (Fin n → Bool) → ZMod 2) (y : Fin n → Bool),
      (∑ u : Fin n → Bool, walsh fn u * sgnZ2 (∑ i : Fin n, bitZ2 (u i) * bitZ2 (y i))) =
      (2 : ℤ) ^ n * sgnZ2 (fn y) := by
    intro fn y
    unfold walsh
    simp_rw [Finset.sum_mul]
    rw [Finset.sum_comm]
    have hterm : ∀ x : Fin n → Bool,
        (∑ u : Fin n → Bool,
          sgnZ2 (fn x + ∑ i : Fin n, bitZ2 (u i) * bitZ2 (x i)) *
          sgnZ2 (∑ i : Fin n, bitZ2 (u i) * bitZ2 (y i))) =
        sgnZ2 (fn x) * if x = y then (2 : ℤ) ^ n else 0 := by
      intro x
      rw [← horth x y, Finset.mul_sum]
      refine Finset.sum_congr rfl fun u _ => ?_
      rw [← sgnZ2_add, ← sgnZ2_add]
      congr 1
      rw [add_assoc]; congr 1
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun i _ => by rw [← mul_add]
    simp_rw [hterm]
    rw [Finset.sum_eq_single y]
    · simp [mul_comm]
    · intro x _ hne; simp [hne]
    · intro hm; exact absurd (Finset.mem_univ y) hm
  funext y
  have heq_sum :
      (∑ u : Fin n → Bool, walsh f u * sgnZ2 (∑ i : Fin n, bitZ2 (u i) * bitZ2 (y i))) =
      (∑ u : Fin n → Bool, walsh g u * sgnZ2 (∑ i : Fin n, bitZ2 (u i) * bitZ2 (y i))) := by
    rw [h]
  rw [hinv f y, hinv g y] at heq_sum
  have h2pos : (2 : ℤ) ^ n ≠ 0 := pow_ne_zero n (by decide)
  exact sgnZ2_inj (mul_left_cancel₀ h2pos heq_sum)

private lemma monOfSubset_offsets_inj (M : ℕ) :
    Function.Injective (fun S : NonemptySub M => (monOfSubset M S.val S.property).offsets) := by
  intro S₁ S₂ heq
  dsimp only at heq
  apply Subtype.ext
  let j₁ := S₁.val.min' S₁.property
  let j₂ := S₂.val.min' S₂.property
  have hsp_eq : (monOfSubset M S₁.val S₁.property).span =
      (monOfSubset M S₂.val S₂.property).span := by
    -- `span` is the unique maximum element of `offsets`!
    have hmax1 : ∀ a ∈ (monOfSubset M S₁.val S₁.property).offsets,
        a ≤ (monOfSubset M S₁.val S₁.property).span := (monOfSubset M S₁.val S₁.property).le_span
    have hmax2 : ∀ a ∈ (monOfSubset M S₂.val S₂.property).offsets,
        a ≤ (monOfSubset M S₂.val S₂.property).span := (monOfSubset M S₂.val S₂.property).le_span
    have hm1 := (monOfSubset M S₁.val S₁.property).span_mem
    have hm2 := (monOfSubset M S₂.val S₂.property).span_mem
    rw [heq] at hm1
    rw [← heq] at hm2
    exact le_antisymm (hmax2 _ hm1) (hmax1 _ hm2)
  have hj_eq : j₁ = j₂ := by
    dsimp only [monOfSubset] at hsp_eq
    have := j₁.isLt; have := j₂.isLt
    exact Fin.ext (by omega)
  have herase1 : (monOfSubset M S₁.val S₁.property).offsets.erase (M - j₁.val) =
      S₁.val.image (fun j : Fin M => j.val - j₁.val) := by
    change (insert (M - j₁.val) (S₁.val.image (fun j : Fin M => j.val - j₁.val))).erase (M - j₁.val) = _
    apply Finset.erase_insert
    intro hm; obtain ⟨j, _, hj⟩ := Finset.mem_image.mp hm; have := j.isLt; omega
  have herase2 : (monOfSubset M S₂.val S₂.property).offsets.erase (M - j₂.val) =
      S₂.val.image (fun j : Fin M => j.val - j₂.val) := by
    change (insert (M - j₂.val) (S₂.val.image (fun j : Fin M => j.val - j₂.val))).erase (M - j₂.val) = _
    apply Finset.erase_insert
    intro hm; obtain ⟨j, _, hj⟩ := Finset.mem_image.mp hm; have := j.isLt; omega
  have himg_eq : S₁.val.image (fun j : Fin M => j.val - j₁.val) =
      S₂.val.image (fun j : Fin M => j.val - j₁.val) := by
    rw [← herase1, heq, hj_eq, herase2]
  ext j
  constructor
  · intro hj1
    have hle1 : j₁.val ≤ j.val := Finset.min'_le S₁.val j hj1
    have hm : j.val - j₁.val ∈ S₂.val.image (fun k : Fin M => k.val - j₁.val) := by
      rw [← himg_eq]; exact Finset.mem_image.mpr ⟨j, hj1, rfl⟩
    obtain ⟨k, hk2, hkj⟩ := Finset.mem_image.mp hm
    have hle2 : j₁.val ≤ k.val := by rw [hj_eq]; exact Finset.min'_le S₂.val k hk2
    have hkeq : k = j := Fin.ext (by omega)
    rwa [← hkeq]
  · intro hj2
    have hle2 : j₁.val ≤ j.val := by rw [hj_eq]; exact Finset.min'_le S₂.val j hj2
    have hm : j.val - j₁.val ∈ S₁.val.image (fun k : Fin M => k.val - j₁.val) := by
      rw [himg_eq]; exact Finset.mem_image.mpr ⟨j, hj2, rfl⟩
    obtain ⟨k, hk1, hkj⟩ := Finset.mem_image.mp hm
    have hle1 : j₁.val ≤ k.val := Finset.min'_le S₁.val k hk1
    have hkeq : k = j := Fin.ext (by omega)
    rwa [← hkeq]


private lemma zmod2_eq_zero_or_one (z : ZMod 2) : z = 0 ∨ z = 1 := by
  fin_cases z
  · exact Or.inl rfl
  · exact Or.inr rfl

private lemma sgnZ2_sq_one (z : ZMod 2) : sgnZ2 z * sgnZ2 z = 1 := by
  fin_cases z <;> decide

private lemma sgnZ2_cast_sq_complex (z : ZMod 2) : ((sgnZ2 z : ℂ)) ^ 2 = 1 := by
  rcases zmod2_eq_zero_or_one z with h0 | h1
  · rw [h0]; norm_num [sgnZ2]
  · rw [h1]; norm_num [sgnZ2]

private lemma sgnZ2_anti_of_add_eq_one {z₁ z₂ : ZMod 2} (h : z₁ + z₂ = 1) :
    sgnZ2 z₁ + sgnZ2 z₂ = 0 := by
  rcases zmod2_eq_zero_or_one z₁ with h1 | h1 <;>
    rcases zmod2_eq_zero_or_one z₂ with h2 | h2
  · rw [h1, h2] at h; exact absurd h (by decide)
  · rw [h1, h2]; decide
  · rw [h1, h2]; decide
  · rw [h1, h2] at h; exact absurd h (by decide)

private lemma zmod2_eq_of_add_eq_zero {z₁ z₂ : ZMod 2} (h : z₁ + z₂ = 0) : z₁ = z₂ := by
  rcases zmod2_eq_zero_or_one z₁ with h1 | h1 <;>
    rcases zmod2_eq_zero_or_one z₂ with h2 | h2
  · rw [h1, h2]
  · rw [h1, h2] at h; exact absurd h (by decide)
  · rw [h1, h2] at h; exact absurd h (by decide)
  · rw [h1, h2]

/-! ## Phase 5, Section 1: Arbitrary-Degree Gram Block Decomposition, Three Equal-Valued Transfer-Rank Definitions & Four-Way Scaled-Orthogonality Dichotomy -/

/-- Generic signed binary de Bruijn transfer matrix associated to an arbitrary completion-parity
    map `g : State M → ZMod 2`. -/
def parityDeBruijn {M : ℕ} (g : State M → ZMod 2) : Matrix (State M) (State M) ℤ :=
  fun a b =>
    (if b = shiftStep a false then 1 else 0) +
    (if b = shiftStep a true then sgnZ2 (g a) else 0)

lemma genDeBruijnMatrix_eq_parityDeBruijn {m : ℕ} (M : ℕ) (mons : Fin m → Monomial) (c₁ : Bool) :
    genDeBruijnMatrix M mons c₁ = parityDeBruijn (genParity M mons c₁) := rfl

def tailState {k : ℕ} (a : State (k + 1)) : State k :=
  fun j => a j.succ

def consState {k : ℕ} (b₀ : Bool) (y : State k) : State (k + 1) :=
  Fin.cons b₀ y

def snocState {k : ℕ} (y : State k) (ε : Bool) : State (k + 1) :=
  Fin.snoc y ε

def flipOldest {k : ℕ} (a : State (k + 1)) : State (k + 1) :=
  fun j => if j = 0 then !(a 0) else a j

/-- Oldest-bit directional Boolean derivative `∂₀ g(y) = g(0, y) + g(1, y) ∈ ZMod 2`. -/
def oldestDeriv {k : ℕ} (g : State (k + 1) → ZMod 2) (y : State k) : ZMod 2 :=
  g (consState false y) + g (consState true y)

/-- Hamming weight `wt(∂₀ g)` of the oldest-bit Boolean derivative on `State k`. -/
noncomputable def derivWeight {k : ℕ} (g : State (k + 1) → ZMod 2) : ℕ := by
  classical
  exact (Finset.univ.filter (fun y : State k => oldestDeriv g y = 1)).card

private def consEquiv (k : ℕ) : Bool × State k ≃ State (k + 1) where
  toFun := fun p => consState p.1 p.2
  invFun := fun a => (a 0, tailState a)
  left_inv := fun ⟨b₀, y⟩ => by
    apply Prod.ext
    · simp [consState]
    · funext j; simp [tailState, consState]
  right_inv := fun a => by
    funext j
    refine Fin.cases ?_ ?_ j
    · simp [consState]
    · intro i; simp [consState, tailState]

private def snocEquiv (k : ℕ) : State k × Bool ≃ State (k + 1) where
  toFun := fun p => snocState p.1 p.2
  invFun := fun b => (fun i => b i.castSucc, b (Fin.last k))
  left_inv := fun ⟨y, ε⟩ => by
    apply Prod.ext
    · funext i; simp [snocState]
    · simp [snocState]
  right_inv := fun b => by
    funext j
    refine Fin.lastCases ?_ ?_ j
    · simp [snocState]
    · intro i; simp [snocState]

private lemma shiftStep_eq_snocState {k : ℕ} (a : State (k + 1)) (ε : Bool) :
    shiftStep a ε = snocState (tailState a) ε := by
  funext j
  refine Fin.lastCases ?_ ?_ j
  · simp [shiftStep, snocState]
  · intro i
    have hlt : (i.castSucc).val + 1 < k + 1 := by
      simp only [Fin.val_castSucc]; omega
    simp only [shiftStep, hlt, ↓reduceDIte, snocState, Fin.snoc_castSucc, tailState]
    congr 1

private lemma flipOldest_ne_self {k : ℕ} (a : State (k + 1)) : flipOldest a ≠ a := by
  intro h
  have h0 := congrFun h 0
  simp [flipOldest] at h0

private lemma flipOldest_eq_consState {k : ℕ} (a : State (k + 1)) :
    flipOldest a = consState (!(a 0)) (tailState a) := by
  funext j
  refine Fin.cases ?_ ?_ j
  · simp [flipOldest, consState]
  · intro i
    have hne : (i.succ : Fin (k + 1)) ≠ 0 := Fin.succ_ne_zero i
    simp [flipOldest, hne, consState, tailState]

private lemma self_eq_consState {k : ℕ} (a : State (k + 1)) :
    a = consState (a 0) (tailState a) :=
  ((consEquiv k).right_inv a).symm

private lemma tailState_eq_iff {k : ℕ} (a a' : State (k + 1)) :
    tailState a = tailState a' ↔ a' = a ∨ a' = flipOldest a := by
  constructor
  · intro htail
    have ha : a = consState (a 0) (tailState a) := self_eq_consState a
    have ha' : a' = consState (a' 0) (tailState a) := by
      have h0_eq := self_eq_consState a'
      rwa [← htail] at h0_eq
    have hf : flipOldest a = consState (!(a 0)) (tailState a) := flipOldest_eq_consState a
    cases h0 : a 0 <;> cases h0' : a' 0
    · left; exact ha'.trans (by rw [h0', ← h0, ← ha])
    · right; exact ha'.trans (by rw [h0', hf, h0]; rfl)
    · right; exact ha'.trans (by rw [h0', hf, h0]; rfl)
    · left; exact ha'.trans (by rw [h0', ← h0, ← ha])
  · rintro (rfl | rfl)
    · rfl
    · funext i
      have hne : (i.succ : Fin (k + 1)) ≠ 0 := Fin.succ_ne_zero i
      simp [tailState, flipOldest, hne]

private lemma add_flipOldest_eq_oldestDeriv {k : ℕ} (g : State (k + 1) → ZMod 2)
    (a : State (k + 1)) :
    g a + g (flipOldest a) = oldestDeriv g (tailState a) := by
  have ha : a = consState (a 0) (tailState a) := self_eq_consState a
  have hf : flipOldest a = consState (!(a 0)) (tailState a) := flipOldest_eq_consState a
  rw [hf]
  conv_lhs => arg 1; rw [ha]
  unfold oldestDeriv
  cases a 0
  · rfl
  · exact add_comm _ _

/-- **Obelisk Arbitrary-Degree Gram Block Decomposition (`obelisk_gram_block_decomposition`)**:
    For EVERY span `k + 1 ≥ 1` and EVERY completion-parity map `g : State (k + 1) → ZMod 2`
    (of arbitrary Boolean degree), the Gram operator `B_g B_gᵀ` decomposes into `2^k` disjoint
    `2 × 2` blocks indexed by `tailState a`, with diagonal `2` and off-diagonal
    `1 + (-1)^{∂₀ g(tailState a)} ∈ {0, 2}`. -/
theorem obelisk_gram_block_decomposition (k : ℕ) (g : State (k + 1) → ZMod 2)
    (a a' : State (k + 1)) :
    (parityDeBruijn g * (parityDeBruijn g).transpose) a a' =
      if a' = a then 2
      else if a' = flipOldest a then 1 + sgnZ2 (oldestDeriv g (tailState a))
      else 0 := by
  rw [Matrix.mul_apply]
  have hsum :
      (∑ b : State (k + 1), parityDeBruijn g a b * (parityDeBruijn g).transpose b a') =
      ∑ p : State k × Bool,
        parityDeBruijn g a (snocEquiv k p) * parityDeBruijn g a' (snocEquiv k p) := by
    simp only [Matrix.transpose_apply]
    exact (Fintype.sum_equiv (snocEquiv k) _ _ fun _ => rfl).symm
  rw [hsum, Fintype.sum_prod_type]
  have hinner : ∀ y : State k,
      (∑ ε : Bool, parityDeBruijn g a (snocEquiv k (y, ε)) *
        parityDeBruijn g a' (snocEquiv k (y, ε))) =
      if y = tailState a then
        (if tailState a = tailState a' then 1 + sgnZ2 (g a + g a') else 0)
      else 0 := by
    intro y
    have hrow : ∀ (u : State (k + 1)) (ε : Bool),
        parityDeBruijn g u (snocEquiv k (y, ε)) =
          if y = tailState u then (if ε then sgnZ2 (g u) else 1) else 0 := by
      intro u ε
      unfold parityDeBruijn
      rw [shiftStep_eq_snocState, shiftStep_eq_snocState]
      change (if snocEquiv k (y, ε) = snocEquiv k (tailState u, false) then 1 else 0) +
        (if snocEquiv k (y, ε) = snocEquiv k (tailState u, true) then sgnZ2 (g u) else 0) = _
      simp only [(snocEquiv k).injective.eq_iff, Prod.mk.injEq]
      by_cases hy : y = tailState u
      · subst hy; cases ε <;> simp
      · simp [hy]
    simp_rw [hrow]
    by_cases hy : y = tailState a
    · subst hy
      by_cases ht : tailState a = tailState a'
      · simp only [↓reduceIte, ← ht]
        rw [Fintype.sum_bool, sgnZ2_add]
        simp only [↓reduceIte, Bool.false_eq_true]
        ring
      · simp [ht]
    · simp [hy]
  simp_rw [hinner]
  rw [Finset.sum_ite_eq' Finset.univ (tailState a)]
  simp only [Finset.mem_univ, ↓reduceIte]
  by_cases ha : a' = a
  · subst ha
    simp [zmod2_add_self, sgnZ2_zero]
  · simp only [ha, ↓reduceIte]
    by_cases hf : a' = flipOldest a
    · subst hf
      have ht : tailState a = tailState (flipOldest a) :=
        (tailState_eq_iff a (flipOldest a)).mpr (.inr rfl)
      simp only [ht, ↓reduceIte, add_flipOldest_eq_oldestDeriv]
    · simp only [hf, ↓reduceIte]
      have hnt : tailState a ≠ tailState a' := by
        intro ht
        rcases (tailState_eq_iff a a').mp ht with h1 | h2
        · exact ha h1
        · exact hf h2
      simp [hnt]

/-- Definition 1 (Linear-algebraic index over `ℂ`): `rank_ℂ(B_g)`. -/
noncomputable def transferRankComplex {k : ℕ} (g : State (k + 1) → ZMod 2) : ℕ :=
  ((parityDeBruijn g).map (Int.cast : ℤ → ℂ)).rank

/-- Definition 2 (Quartic integer matrix-trace index): `3 · 2^k - Tr((B_g B_gᵀ)^2) / 8`. -/
def transferRankQuartic {k : ℕ} (g : State (k + 1) → ZMod 2) : ℤ :=
  3 * (2 : ℤ) ^ k - ((parityDeBruijn g * (parityDeBruijn g).transpose) ^ 2).trace / 8

/-- Definition 3 (Boolean derivative sensitivity index): `2^k + wt(∂₀ g)`. -/
noncomputable def transferRankDeriv {k : ℕ} (g : State (k + 1) → ZMod 2) : ℕ :=
  2 ^ k + derivWeight g

/-- **Three Equal-Valued Definitions of the Complete Transfer-Rank Index
    (`obelisk_transfer_rank_three_definitions`)**:
    For EVERY `k ≥ 0` and EVERY arbitrary-degree completion parity `g : State (k + 1) → ZMod 2`,
    `Tr((B_g B_gᵀ)^2) = 16 · 2^k - 8 · wt(∂₀ g)` and all three index definitions coincide:
    `rank_ℂ(B_g) = 3 · 2^k - Tr((B_g B_gᵀ)^2) / 8 = 2^k + wt(∂₀ g)`. -/
theorem obelisk_transfer_rank_three_definitions (k : ℕ) (g : State (k + 1) → ZMod 2) :
    ((parityDeBruijn g * (parityDeBruijn g).transpose) ^ 2).trace =
      16 * (2 : ℤ) ^ k - 8 * (derivWeight g : ℤ) ∧
    (transferRankComplex g : ℤ) = transferRankQuartic g ∧
    transferRankComplex g = transferRankDeriv g := by
  classical
  -- Part A: Exact quartic trace identity `Tr((B Bᵀ)^2) = 16 · 2^k - 8 · wt(∂₀ g)`
  let G := parityDeBruijn g * (parityDeBruijn g).transpose
  have hG_symm : ∀ a a' : State (k + 1), G a' a = G a a' := by
    intro a a'
    dsimp [G]
    rw [Matrix.mul_apply, Matrix.mul_apply]
    refine Finset.sum_congr rfl fun b _ => ?_
    simp [Matrix.transpose_apply, mul_comm]
  have hG_entry : ∀ a a' : State (k + 1),
      G a a' =
        if a' = a then 2
        else if a' = flipOldest a then 1 + sgnZ2 (oldestDeriv g (tailState a))
        else 0 := obelisk_gram_block_decomposition k g
  have htr4 : (G ^ 2).trace = 16 * (2 : ℤ) ^ k - 8 * (derivWeight g : ℤ) := by
    rw [sq, Matrix.trace]
    simp only [Matrix.diag_apply, Matrix.mul_apply]
    have hrow_sq : ∀ a : State (k + 1),
        (∑ a' : State (k + 1), G a a' * G a' a) =
          if oldestDeriv g (tailState a) = 1 then (4 : ℤ) else 8 := by
      intro a
      have hsq_rw : (∑ a' : State (k + 1), G a a' * G a' a) =
          ∑ a' : State (k + 1), G a a' * G a a' :=
        Finset.sum_congr rfl fun a' _ => by rw [hG_symm a' a]
      rw [hsq_rw]
      have hpair : ({a, flipOldest a} : Finset (State (k + 1))) ⊆ Finset.univ :=
        Finset.subset_univ _
      rw [← Finset.sum_subset hpair]
      · rw [Finset.sum_pair (flipOldest_ne_self a).symm, hG_entry a a, hG_entry a (flipOldest a)]
        simp only [↓reduceIte, flipOldest_ne_self a]
        rcases zmod2_eq_zero_or_one (oldestDeriv g (tailState a)) with h0 | h1
        · simp [h0, sgnZ2_zero]
        · simp [h1, sgnZ2_one]
      · intro a' _ hnot
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hnot
        rw [hG_entry a a']
        simp [hnot.1, hnot.2]
    simp_rw [hrow_sq]
    have heq_cons :
        (∑ a : State (k + 1), if oldestDeriv g (tailState a) = 1 then (4 : ℤ) else 8) =
        ∑ p : Bool × State k, if oldestDeriv g (tailState (consEquiv k p)) = 1 then (4 : ℤ) else 8 :=
      (Fintype.sum_equiv (consEquiv k) _ _ fun _ => rfl).symm
    rw [heq_cons, Fintype.sum_prod_type]
    have htail_cons : ∀ (b₀ : Bool) (y : State k), tailState (consEquiv k (b₀, y)) = y :=
      fun b₀ y => by funext i; simp [consEquiv, tailState, consState]
    simp_rw [htail_cons]
    rw [Fintype.sum_bool]
    have hy_sum :
        (∑ y : State k, if oldestDeriv g y = 1 then (4 : ℤ) else 8) =
        8 * (2 : ℤ) ^ k - 4 * (derivWeight g : ℤ) := by
      have hsplit : ∀ y : State k,
          (if oldestDeriv g y = 1 then (4 : ℤ) else 8) =
          (8 : ℤ) - 4 * (if oldestDeriv g y = 1 then (1 : ℤ) else 0) := by
        intro y; by_cases h : oldestDeriv g y = 1 <;> simp [h]
      simp_rw [hsplit]
      rw [Finset.sum_sub_distrib, ← Finset.mul_sum]
      simp only [derivWeight, Finset.sum_boole, Finset.sum_const, Finset.card_univ,
        Fintype.card_fun, Fintype.card_fin, Fintype.card_bool]
      ring
    rw [hy_sum]
    ring
  -- Part B: Exact complex rank `rank_ℂ(B_g) = 2^k + wt(∂₀ g)` via active-row linear isomorphism
  have hrank : transferRankComplex g = 2 ^ k + derivWeight g := by
    unfold transferRankComplex Matrix.rank
    let BC : Matrix (State (k + 1)) (State (k + 1)) ℂ :=
      (parityDeBruijn g).map (Int.cast : ℤ → ℂ)
    let Active : Finset (State (k + 1)) :=
      Finset.univ.filter (fun a : State (k + 1) => a 0 = false ∨ oldestDeriv g (tailState a) = 1)
    -- Step B1: `Active.card = 2^k + derivWeight g`
    have hcard : Active.card = 2 ^ k + derivWeight g := by
      have hsum_card : (Active.card : ℕ) =
          ∑ a : State (k + 1), if a 0 = false ∨ oldestDeriv g (tailState a) = 1 then 1 else 0 := by
        simp [Active]
      have hcons_sum :
          (∑ a : State (k + 1), if a 0 = false ∨ oldestDeriv g (tailState a) = 1 then 1 else 0) =
          ∑ p : Bool × State k,
            if (consEquiv k p) 0 = false ∨ oldestDeriv g (tailState (consEquiv k p)) = 1 then 1 else 0 :=
        (Fintype.sum_equiv (consEquiv k) _ _ fun _ => rfl).symm
      rw [hsum_card, hcons_sum, Fintype.sum_prod_type, Fintype.sum_bool]
      have h0_f : ∀ y : State k, (consEquiv k (false, y)) 0 = false := fun _ => rfl
      have h0_t : ∀ y : State k, (consEquiv k (true, y)) 0 = true := fun _ => rfl
      have ht_c : ∀ (b₀ : Bool) (y : State k), tailState (consEquiv k (b₀, y)) = y :=
        fun _ _ => by funext i; simp [consEquiv, tailState, consState]
      simp_rw [h0_f, h0_t, ht_c]
      simp [derivWeight, add_comm]
    -- Step B2: Action formula `(BC *ᵥ w) a = w (snocState (tailState a) false) + sgn(g a) * w (snocState (tailState a) true)`
    have hBC_apply : ∀ (w : State (k + 1) → ℂ) (a : State (k + 1)),
        (BC *ᵥ w) a =
          w (snocState (tailState a) false) +
          (sgnZ2 (g a) : ℂ) * w (snocState (tailState a) true) := by
      intro w a
      rw [Matrix.mulVec, dotProduct]
      have h1 : (∑ b : State (k + 1), BC a b * w b) =
          ∑ p : State k × Bool, BC a (snocEquiv k p) * w (snocEquiv k p) :=
        (Fintype.sum_equiv (snocEquiv k) _ _ fun _ => rfl).symm
      rw [h1, Fintype.sum_prod_type]
      have h2 : ∀ y : State k,
          (∑ ε : Bool, BC a (snocEquiv k (y, ε)) * w (snocEquiv k (y, ε))) =
          if y = tailState a then
            w (snocState (tailState a) false) +
            (sgnZ2 (g a) : ℂ) * w (snocState (tailState a) true)
          else 0 := by
        intro y
        have hent : ∀ ε : Bool,
            BC a (snocEquiv k (y, ε)) =
              if y = tailState a then (if ε then (sgnZ2 (g a) : ℂ) else 1) else 0 := by
          intro ε
          dsimp [BC, parityDeBruijn]
          rw [shiftStep_eq_snocState, shiftStep_eq_snocState]
          change (((if snocEquiv k (y, ε) = snocEquiv k (tailState a, false) then (1 : ℤ) else 0) +
                   (if snocEquiv k (y, ε) = snocEquiv k (tailState a, true) then sgnZ2 (g a) else 0) : ℤ) : ℂ) = _
          simp only [(snocEquiv k).injective.eq_iff, Prod.mk.injEq]
          by_cases hy : y = tailState a
          · subst hy; cases ε <;> simp
          · simp [hy]
        rw [Fintype.sum_bool, hent true, hent false]
        by_cases hy : y = tailState a
        · rw [hy]
          have hsn_t : snocEquiv k (tailState a, true) = snocState (tailState a) true := rfl
          have hsn_f : snocEquiv k (tailState a, false) = snocState (tailState a) false := rfl
          rw [hsn_t, hsn_f]
          simp [add_comm]
        · simp [hy]
      simp_rw [h2]
      rw [Finset.sum_ite_eq' Finset.univ (tailState a)]
      simp
    -- Step B3: Construct bijective linear map `proj : LinearMap.range BC.mulVecLin →ₗ[ℂ] ({a // a ∈ Active} → ℂ)`
    let proj : LinearMap.range BC.mulVecLin →ₗ[ℂ] ({a : State (k + 1) // a ∈ Active} → ℂ) :=
      { toFun := fun v a => v.1 a.1
        map_add' := fun _ _ => rfl
        map_smul' := fun _ _ => rfl }
    have hbij : Function.Bijective proj := by
      constructor
      · -- Injective
        rintro ⟨v₁, w₁, rfl⟩ ⟨v₂, w₂, rfl⟩ heq
        apply Subtype.ext
        funext a
        by_cases ha : a ∈ Active
        · exact congrFun heq ⟨a, ha⟩
        · simp only [Active, Finset.mem_filter, Finset.mem_univ, true_and, not_or] at ha
          have ha0 : consState false (tailState a) ∈ Active := by
            simp [Active, consState]
          have heq0 := congrFun heq ⟨consState false (tailState a), ha0⟩
          dsimp [proj, Matrix.mulVecLin_apply] at heq0 ⊢
          have hderiv0 : oldestDeriv g (tailState a) = 0 := by
            rcases zmod2_eq_zero_or_one (oldestDeriv g (tailState a)) with h0 | h1
            · exact h0
            · exact absurd h1 ha.2
          have hga_eq : g a = g (consState false (tailState a)) := by
            have htrue : a 0 = true := by
              cases h : a 0
              · exact absurd h ha.1
              · rfl
            have ha_eq : a = consState true (tailState a) := by
              conv_lhs => rw [self_eq_consState a, htrue]
            rw [ha_eq]
            exact (zmod2_eq_of_add_eq_zero hderiv0).symm
          have htail0 : tailState (consState false (tailState a)) = tailState a := by
            funext i; simp [tailState, consState]
          rw [hBC_apply w₁ a, hBC_apply w₂ a, hga_eq]
          rw [hBC_apply w₁ (consState false (tailState a)),
            hBC_apply w₂ (consState false (tailState a)), htail0] at heq0
          exact heq0
      · -- Surjective
        intro f
        have hmem_false : ∀ y : State k, consState false y ∈ Active := by
          intro y; simp [Active, consState]
        let w_pair : State k × Bool → ℂ := fun ⟨y, ε⟩ =>
          if hd : oldestDeriv g y = 1 then
            let f0 := f ⟨consState false y, hmem_false y⟩
            let f1 := f ⟨consState true y, by
              simp only [Active, Finset.mem_filter, Finset.mem_univ, true_and]
              right
              have ht : tailState (consState true y) = y := by funext i; simp [tailState, consState]
              rw [ht]; exact hd⟩
            let s : ℂ := (sgnZ2 (g (consState false y)) : ℂ)
            if ε then s * (f0 - f1) / 2 else (f0 + f1) / 2
          else
            if ε then 0 else f ⟨consState false y, hmem_false y⟩
        let w : State (k + 1) → ℂ := fun b => w_pair ((snocEquiv k).symm b)
        refine ⟨⟨BC.mulVecLin w, w, rfl⟩, ?_⟩
        funext ⟨a, ha⟩
        dsimp [proj, Matrix.mulVecLin_apply]
        rw [hBC_apply w a]
        have hsnoc_inv : ∀ (y : State k) (ε : Bool),
            w (snocState y ε) = w_pair (y, ε) := fun y ε => by
          change w_pair ((snocEquiv k).symm ((snocEquiv k) (y, ε))) = w_pair (y, ε)
          rw [Equiv.symm_apply_apply]
        rw [hsnoc_inv, hsnoc_inv]
        by_cases hd : oldestDeriv g (tailState a) = 1
        · dsimp only [w_pair]
          simp only [hd, ↓reduceDIte, ↓reduceIte, Bool.false_eq_true]
          have hs_sq : ((sgnZ2 (g (consState false (tailState a))) : ℂ)) ^ 2 = 1 :=
            sgnZ2_cast_sq_complex _
          cases h0 : a 0
          · have ha_eq : a = consState false (tailState a) := by
              conv_lhs => rw [self_eq_consState a, h0]
            have hsub_eq : (⟨consState false (tailState a), hmem_false (tailState a)⟩ :
                {x // x ∈ Active}) = ⟨a, ha⟩ := Subtype.ext ha_eq.symm
            rw [hsub_eq]
            conv in (sgnZ2 (g a) : ℂ) => rw [ha_eq]
            linear_combination
              ((f ⟨a, ha⟩ - f ⟨consState true (tailState a), by
                simp only [Active, Finset.mem_filter, Finset.mem_univ, true_and]
                right
                have ht : tailState (consState true (tailState a)) = tailState a := by
                  funext i; simp [tailState, consState]
                rw [ht]; exact hd⟩) / 2) * hs_sq
          · set y := tailState a
            have ha_eq : a = consState true y := by
              conv_lhs => rw [self_eq_consState a, h0]
            have hs_neg : (sgnZ2 (g a) : ℂ) = -(sgnZ2 (g (consState false y)) : ℂ) := by
              have hanti := sgnZ2_anti_of_add_eq_one hd
              have hc : ((sgnZ2 (g (consState false y)) +
                  sgnZ2 (g (consState true y)) : ℤ) : ℂ) = 0 := by
                rw [hanti]; norm_num
              push_cast at hc
              have hga : (sgnZ2 (g a) : ℂ) = (sgnZ2 (g (consState true y)) : ℂ) := by
                rw [← ha_eq]
              rw [hga]
              linear_combination hc
            have hsub_eq : (⟨consState true y, by
                simp only [Active, Finset.mem_filter, Finset.mem_univ, true_and]
                right
                have ht : tailState (consState true y) = y := by
                  funext i; simp [tailState, consState]
                rw [ht]; exact hd⟩ : {x // x ∈ Active}) = ⟨a, ha⟩ := Subtype.ext ha_eq.symm
            rw [hs_neg, hsub_eq]
            linear_combination
              -((f ⟨consState false y, hmem_false y⟩ - f ⟨a, ha⟩) / 2) * hs_sq
        · simp only [Active, Finset.mem_filter, Finset.mem_univ, true_and, hd, or_false] at ha
          have ha_eq : a = consState false (tailState a) := by
            conv_lhs => rw [self_eq_consState a, ha]
          dsimp only [w_pair]
          simp only [hd, ↓reduceDIte, ↓reduceIte, Bool.false_eq_true, mul_zero, add_zero]
          congr 1
          exact Subtype.ext ha_eq.symm
    let eLin := LinearEquiv.ofBijective proj hbij
    rw [LinearEquiv.finrank_eq eLin, Module.finrank_pi, Fintype.card_coe, hcard]
  refine ⟨htr4, ?_, hrank⟩
  rw [hrank]
  unfold transferRankQuartic
  change ((2 ^ k + derivWeight g : ℕ) : ℤ) = 3 * (2 : ℤ) ^ k - (G ^ 2).trace / 8
  rw [htr4]
  have hdiv : (16 * (2 : ℤ) ^ k - 8 * (derivWeight g : ℤ)) / 8 =
      2 * (2 : ℤ) ^ k - (derivWeight g : ℤ) := by
    rw [show 16 * (2 : ℤ) ^ k - 8 * (derivWeight g : ℤ) =
        (2 * (2 : ℤ) ^ k - (derivWeight g : ℤ)) * 8 by ring]
    exact Int.mul_ediv_cancel _ (by norm_num)
  rw [hdiv]
  push_cast
  ring

/-- **Four-Way Arbitrary-Degree Scaled-Orthogonality & Non-Singularity Dichotomy
    (`obelisk_four_way_orthogonality_dichotomy`)**:
    For EVERY span `k + 1 ≥ 1` and EVERY canonical RS family `fam = (c₁, F)` of span `≤ k + 1`
    with completion parity `g` and transfer matrix `B = B_g`, the following four conditions
    are equivalent:
    1. `det B ≠ 0` (non-singularity);
    2. `B Bᵀ = 2I ∧ Bᵀ B = 2I` (two-sided scaled orthogonality);
    3. `∀ y : State k, ∂₀ g(y) = 1` (universal oldest-bit Boolean sensitivity);
    4. `{0} ∈ F ∧ ∀ S ∈ F, 0 ∈ S → S = {0}` (presence of the quadratic leading-span generator
       `(1, k + 2)` with zero cubic-or-higher generators of maximum span `k + 1`). -/
theorem obelisk_four_way_orthogonality_dichotomy (k : ℕ) (fam : CanonRSFamily (k + 1)) :
    let g := evalCanonParity (k + 1) fam
    let B := parityDeBruijn g
    let sLead : NonemptySub (k + 1) := ⟨{0}, Finset.singleton_nonempty 0⟩
    ((B.det ≠ 0) ↔
      (B * B.transpose = (2 : ℤ) • (1 : Matrix (State (k + 1)) (State (k + 1)) ℤ) ∧
       B.transpose * B = (2 : ℤ) • (1 : Matrix (State (k + 1)) (State (k + 1)) ℤ))) ∧
    ((B * B.transpose = (2 : ℤ) • (1 : Matrix (State (k + 1)) (State (k + 1)) ℤ) ∧
      B.transpose * B = (2 : ℤ) • (1 : Matrix (State (k + 1)) (State (k + 1)) ℤ)) ↔
      (∀ y : State k, oldestDeriv g y = 1)) ∧
    ((∀ y : State k, oldestDeriv g y = 1) ↔
      (sLead ∈ fam.2 ∧ ∀ S ∈ fam.2, (0 : Fin (k + 1)) ∈ S.val → S.val = {0})) := by
  classical
  intro g B sLead
  -- Key helper 1: `(∀ y, oldestDeriv g y = 1) → B * Bᵀ = 2I ∧ Bᵀ * B = 2I`
  have h3_to_2 : (∀ y : State k, oldestDeriv g y = 1) →
      (B * B.transpose = (2 : ℤ) • (1 : Matrix (State (k + 1)) (State (k + 1)) ℤ) ∧
       B.transpose * B = (2 : ℤ) • (1 : Matrix (State (k + 1)) (State (k + 1)) ℤ)) := by
    intro hall
    constructor
    · ext a a'
      dsimp [B]
      rw [obelisk_gram_block_decomposition k g a a', hall (tailState a)]
      by_cases h : a' = a
      · subst h; simp
      · simp [h, Ne.symm h, sgnZ2_one]
    · ext b b'
      rw [Matrix.mul_apply]
      have hcons :
          (∑ a : State (k + 1), B.transpose b a * B a b') =
          ∑ p : Bool × State k, B (consEquiv k p) b * B (consEquiv k p) b' := by
        simp only [Matrix.transpose_apply]
        exact (Fintype.sum_equiv (consEquiv k) _ _ fun _ => rfl).symm
      rw [hcons, Fintype.sum_prod_type, Fintype.sum_bool]
      obtain ⟨⟨y, ε⟩, rfl⟩ := (snocEquiv k).surjective b
      obtain ⟨⟨y', ε'⟩, rfl⟩ := (snocEquiv k).surjective b'
      have hentry : ∀ (b₀ : Bool) (z z' : State k) (e : Bool),
          B (consEquiv k (b₀, z)) (snocEquiv k (z', e)) =
            if z' = z then (if e then sgnZ2 (g (consState b₀ z)) else 1) else 0 := by
        intro b₀ z z' e
        dsimp [B, parityDeBruijn, consEquiv]
        rw [shiftStep_eq_snocState, shiftStep_eq_snocState]
        have htz : tailState (consState b₀ z) = z := by funext i; simp [tailState, consState]
        rw [htz]
        change (if snocEquiv k (z', e) = snocEquiv k (z, false) then 1 else 0) +
          (if snocEquiv k (z', e) = snocEquiv k (z, true) then sgnZ2 (g (consState b₀ z)) else 0) = _
        simp only [(snocEquiv k).injective.eq_iff, Prod.mk.injEq]
        by_cases hz : z' = z
        · subst hz; cases e <;> simp
        · simp [hz]
      simp_rw [hentry]
      by_cases hy : y = y'
      · subst hy
        have hcollapse : ∀ b₀ : Bool,
            (∑ z : State k,
              (if y = z then if ε then sgnZ2 (g (consState b₀ z)) else 1 else 0) *
              (if y = z then if ε' then sgnZ2 (g (consState b₀ z)) else 1 else 0)) =
            (if ε then sgnZ2 (g (consState b₀ y)) else 1) *
            (if ε' then sgnZ2 (g (consState b₀ y)) else 1) := by
          intro b₀
          rw [Finset.sum_eq_single y]
          · simp
          · intro z _ hne; simp [Ne.symm hne]
          · intro h; exact absurd (Finset.mem_univ _) h
        rw [hcollapse true, hcollapse false]
        have hanti : sgnZ2 (g (consState true y)) + sgnZ2 (g (consState false y)) = 0 := by
          rw [add_comm]; exact sgnZ2_anti_of_add_eq_one (hall y)
        have hsq_t : sgnZ2 (g (consState true y)) * sgnZ2 (g (consState true y)) = 1 :=
          sgnZ2_sq_one _
        have hsq_f : sgnZ2 (g (consState false y)) * sgnZ2 (g (consState false y)) = 1 :=
          sgnZ2_sq_one _
        cases ε <;> cases ε'
        · simp
        · have hne : snocEquiv k (y, false) ≠ snocEquiv k (y, true) :=
            fun h => Bool.false_ne_true (congrArg Prod.snd ((snocEquiv k).injective h))
          simp [hne, hanti]
        · have hne : snocEquiv k (y, true) ≠ snocEquiv k (y, false) :=
            fun h => Bool.false_ne_true (congrArg Prod.snd ((snocEquiv k).injective h)).symm
          simp [hne, hanti]
        · simp [hsq_t, hsq_f]
      · have hzero : ∀ b₀ : Bool,
            (∑ z : State k,
              (if y = z then if ε then sgnZ2 (g (consState b₀ z)) else 1 else 0) *
              (if y' = z then if ε' then sgnZ2 (g (consState b₀ z)) else 1 else 0)) = 0 := by
          intro b₀
          refine Finset.sum_eq_zero fun z _ => ?_
          by_cases h1 : y = z
          · subst h1; simp [Ne.symm hy]
          · simp [h1]
        rw [hzero true, hzero false]
        have hne : snocEquiv k (y, ε) ≠ snocEquiv k (y', ε') :=
          fun h => hy (congrArg Prod.fst ((snocEquiv k).injective h))
        simp [hne]
  -- Key helper 2: `(2) → B.det ≠ 0`
  have h2_to_1 :
      (B * B.transpose = (2 : ℤ) • (1 : Matrix (State (k + 1)) (State (k + 1)) ℤ) ∧
       B.transpose * B = (2 : ℤ) • (1 : Matrix (State (k + 1)) (State (k + 1)) ℤ)) →
      B.det ≠ 0 := by
    rintro ⟨hBBt, _⟩ hdet0
    have hd := congrArg Matrix.det hBBt
    rw [Matrix.det_mul, hdet0, zero_mul, Matrix.det_smul, Matrix.det_one, mul_one] at hd
    have hpos : (0 : ℤ) < (2 : ℤ) ^ Fintype.card (State (k + 1)) := by positivity
    omega
  -- Key helper 3: `B.det ≠ 0 → ∀ y, oldestDeriv g y = 1`
  have h1_to_3 : B.det ≠ 0 → (∀ y : State k, oldestDeriv g y = 1) := by
    intro hdet y
    by_contra hne1
    have h0 : oldestDeriv g y = 0 := by
      rcases zmod2_eq_zero_or_one (oldestDeriv g y) with h0 | h1
      · exact h0
      · exact absurd h1 hne1
    have hgeq : g (consState false y) = g (consState true y) :=
      zmod2_eq_of_add_eq_zero h0
    have hrow_eq : B (consState false y) = B (consState true y) := by
      funext b
      dsimp [B, parityDeBruijn]
      rw [shiftStep_eq_snocState (consState false y) false,
        shiftStep_eq_snocState (consState false y) true,
        shiftStep_eq_snocState (consState true y) false,
        shiftStep_eq_snocState (consState true y) true, hgeq]
      have ht : tailState (consState false y) = tailState (consState true y) := by
        funext i; simp [tailState, consState]
      rw [ht]
    have hne_row : consState false y ≠ consState true y := by
      intro h
      have h0_eq := congrFun h 0
      simp [consState] at h0_eq
    exact hdet (Matrix.det_zero_of_row_eq hne_row hrow_eq)
  -- Key helper 4: `(∀ y, oldestDeriv g y = 1) ↔ (sLead ∈ fam.2 ∧ ∀ S ∈ fam.2, 0 ∈ S.val → S.val = {0})`
  have h3_iff_4 :
      (∀ y : State k, oldestDeriv g y = 1) ↔
      (sLead ∈ fam.2 ∧ ∀ S ∈ fam.2, (0 : Fin (k + 1)) ∈ S.val → S.val = {0}) := by
    let liftSub : NonemptySub k → NonemptySub (k + 1) := fun U =>
      ⟨insert (0 : Fin (k + 1)) (U.val.image Fin.succ), Finset.insert_nonempty _ _⟩
    have hlift_inj : Function.Injective liftSub := by
      intro U₁ U₂ heq
      apply Subtype.ext; ext i
      have hmem := Finset.ext_iff.mp (Subtype.ext_iff.mp heq) i.succ
      simp only [liftSub, Finset.mem_insert, Fin.succ_ne_zero, false_or,
        Finset.mem_image, Fin.succ_inj, exists_eq_right] at hmem
      exact hmem
    let derivFam : CanonRSFamily k :=
      (decide (sLead ∈ fam.2),
       Finset.univ.filter (fun U : NonemptySub k => liftSub U ∈ fam.2))
    have hderiv_eq : oldestDeriv g = evalCanonParity k derivFam := by
      funext y
      unfold oldestDeriv evalCanonParity
      dsimp only [g, evalCanonParity, derivFam]
      have hcancel_c1 :
          (bitZ2 fam.1 + ∑ S ∈ fam.2, ∏ j ∈ S.val, bitZ2 (consState false y j)) +
          (bitZ2 fam.1 + ∑ S ∈ fam.2, ∏ j ∈ S.val, bitZ2 (consState true y j)) =
          ∑ S ∈ fam.2,
            ((∏ j ∈ S.val, bitZ2 (consState false y j)) +
             (∏ j ∈ S.val, bitZ2 (consState true y j))) := by
        have hrearr :
            (bitZ2 fam.1 + ∑ S ∈ fam.2, ∏ j ∈ S.val, bitZ2 (consState false y j)) +
            (bitZ2 fam.1 + ∑ S ∈ fam.2, ∏ j ∈ S.val, bitZ2 (consState true y j)) =
            (bitZ2 fam.1 + bitZ2 fam.1) +
            ((∑ S ∈ fam.2, ∏ j ∈ S.val, bitZ2 (consState false y j)) +
             (∑ S ∈ fam.2, ∏ j ∈ S.val, bitZ2 (consState true y j))) := by ring
        rw [hrearr, zmod2_add_self, zero_add, ← Finset.sum_add_distrib]
      rw [hcancel_c1]
      have hterm : ∀ S : NonemptySub (k + 1),
          ((∏ j ∈ S.val, bitZ2 (consState false y j)) +
           (∏ j ∈ S.val, bitZ2 (consState true y j))) =
          if (0 : Fin (k + 1)) ∈ S.val then
            ∏ j ∈ S.val.erase 0, bitZ2 (consState true y j)
          else 0 := by
        intro S
        by_cases h0 : (0 : Fin (k + 1)) ∈ S.val
        · simp only [h0, ↓reduceIte]
          have hp_false : (∏ j ∈ S.val, bitZ2 (consState false y j)) = 0 :=
            Finset.prod_eq_zero h0 (by simp [consState, bitZ2])
          rw [hp_false, zero_add, ← Finset.mul_prod_erase S.val _ h0]
          simp [consState, bitZ2]
        · simp only [h0, ↓reduceIte]
          have hp_eq : (∏ j ∈ S.val, bitZ2 (consState false y j)) =
              (∏ j ∈ S.val, bitZ2 (consState true y j)) := by
            refine Finset.prod_congr rfl fun j hj => ?_
            revert hj
            refine Fin.cases ?_ ?_ j
            · intro hj0; exact absurd hj0 h0
            · intro i _; simp [consState]
          rw [hp_eq, zmod2_add_self]
      simp_rw [hterm]
      rw [← Finset.sum_filter]
      have hsplit_lead :
          (∑ S ∈ fam.2.filter (fun S => (0 : Fin (k + 1)) ∈ S.val),
            ∏ j ∈ S.val.erase 0, bitZ2 (consState true y j)) =
          bitZ2 (decide (sLead ∈ fam.2)) +
          ∑ S ∈ fam.2.filter (fun S => (0 : Fin (k + 1)) ∈ S.val ∧ S ≠ sLead),
            ∏ j ∈ S.val.erase 0, bitZ2 (consState true y j) := by
        by_cases hL : sLead ∈ fam.2
        · have hmemL : sLead ∈ fam.2.filter (fun S => (0 : Fin (k + 1)) ∈ S.val) := by
            simp [sLead, hL]
          rw [← Finset.add_sum_erase _ _ hmemL]
          congr 1
          · simp [sLead, hL, bitZ2]
          · refine Finset.sum_congr ?_ fun _ _ => rfl
            ext S; simp [and_comm, and_assoc]
        · have eq_filt : fam.2.filter (fun S => (0 : Fin (k + 1)) ∈ S.val) =
              fam.2.filter (fun S => (0 : Fin (k + 1)) ∈ S.val ∧ S ≠ sLead) := by
            ext S
            simp only [Finset.mem_filter]
            constructor
            · rintro ⟨hS, h0⟩
              exact ⟨hS, h0, fun h => hL (h ▸ hS)⟩
            · rintro ⟨hS, h0, _⟩
              exact ⟨hS, h0⟩
          rw [eq_filt]
          simp [hL, bitZ2]
      rw [hsplit_lead]
      congr 1
      symm
      refine Finset.sum_bij (fun U _ => liftSub U) ?_ ?_ ?_ ?_
      · intro U hU
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hU ⊢
        refine ⟨hU, Finset.mem_insert_self 0 _, ?_⟩
        intro heq
        obtain ⟨i₀, hi₀⟩ := U.property
        have hmem_succ : i₀.succ ∈ (liftSub U).val :=
          Finset.mem_insert_of_mem (Finset.mem_image_of_mem Fin.succ hi₀)
        have hval_eq : (liftSub U).val = sLead.val := congrArg Subtype.val heq
        rw [hval_eq] at hmem_succ
        exact Fin.succ_ne_zero i₀ (Finset.mem_singleton.mp hmem_succ)
      · intro U₁ _ U₂ _ h; exact hlift_inj h
      · intro S hS
        simp only [Finset.mem_filter] at hS
        rcases hS with ⟨hS_fam, h0_S, hSne⟩
        let V : Finset (Fin k) := Finset.univ.filter (fun i : Fin k => i.succ ∈ S.val)
        have hV_ne : V.Nonempty := by
          by_contra hempty
          rw [Finset.not_nonempty_iff_eq_empty] at hempty
          apply hSne; apply Subtype.ext; ext j
          refine Fin.cases ?_ ?_ j
          · simp [sLead, h0_S]
          · intro i
            have hi_not : i ∉ V := by rw [hempty]; exact Finset.notMem_empty i
            simp only [V, Finset.mem_filter, Finset.mem_univ, true_and] at hi_not
            simp [sLead, Fin.succ_ne_zero i, hi_not]
        have hlift_eq : liftSub ⟨V, hV_ne⟩ = S := by
          apply Subtype.ext; ext j
          refine Fin.cases ?_ ?_ j
          · simp [liftSub, h0_S]
          · intro i
            simp [liftSub, V, Fin.succ_ne_zero i]
        refine ⟨⟨V, hV_ne⟩, ?_, hlift_eq⟩
        simp [hlift_eq, hS_fam]
      · intro U _
        dsimp [liftSub]
        have hnot0 : (0 : Fin (k + 1)) ∉ U.val.image Fin.succ := by
          intro hm
          obtain ⟨i, _, hi⟩ := Finset.mem_image.mp hm
          exact Fin.succ_ne_zero i hi
        rw [Finset.erase_insert hnot0, Finset.prod_image (fun _ _ _ _ h => Fin.succ_inj.mp h)]
        refine Finset.prod_congr rfl fun i _ => ?_
        simp [consState]
    have hconst1 : (fun _ : State k => (1 : ZMod 2)) = evalCanonParity k (true, ∅) := by
      funext y; simp [evalCanonParity, bitZ2]
    have hlhs : (∀ y : State k, oldestDeriv g y = 1) ↔ derivFam = (true, ∅) := by
      rw [show (∀ y : State k, oldestDeriv g y = 1) ↔ oldestDeriv g = (fun _ => 1) from funext_iff.symm,
        hderiv_eq, hconst1]
      exact ⟨fun h => (canonRSFamilyEquivParity k).injective h, fun h => congrArg (evalCanonParity k) h⟩
    rw [hlhs]
    dsimp [derivFam]
    rw [Prod.mk.injEq, decide_eq_true_eq, Finset.filter_eq_empty_iff]
    refine and_congr_right fun _ => ?_
    constructor
    · intro hnone S hS h0
      by_contra hne_sing
      have hSne : S ≠ sLead := fun h => hne_sing (congrArg Subtype.val h)
      let V : Finset (Fin k) := Finset.univ.filter (fun i : Fin k => i.succ ∈ S.val)
      have hV_ne : V.Nonempty := by
        by_contra hempty
        rw [Finset.not_nonempty_iff_eq_empty] at hempty
        apply hSne; apply Subtype.ext; ext j
        refine Fin.cases ?_ ?_ j
        · simp [sLead, h0]
        · intro i
          have hi_not : i ∉ V := by rw [hempty]; exact Finset.notMem_empty i
          simp only [V, Finset.mem_filter, Finset.mem_univ, true_and] at hi_not
          simp [sLead, Fin.succ_ne_zero i, hi_not]
      have hlift_eq : liftSub ⟨V, hV_ne⟩ = S := by
        apply Subtype.ext; ext j
        refine Fin.cases ?_ ?_ j
        · simp [liftSub, h0]
        · intro i; simp [liftSub, V, Fin.succ_ne_zero i]
      exact hnone (Finset.mem_univ ⟨V, hV_ne⟩) (hlift_eq.symm ▸ hS)
    · intro honly U _ hmem
      have h0 : (0 : Fin (k + 1)) ∈ (liftSub U).val := Finset.mem_insert_self 0 _
      have hsing := honly (liftSub U) hmem h0
      obtain ⟨i₀, hi₀⟩ := U.property
      have hmem_succ : i₀.succ ∈ (liftSub U).val :=
        Finset.mem_insert_of_mem (Finset.mem_image_of_mem Fin.succ hi₀)
      rw [hsing] at hmem_succ
      exact Fin.succ_ne_zero i₀ (Finset.mem_singleton.mp hmem_succ)
  exact ⟨⟨fun h1 => h3_to_2 (h1_to_3 h1), h2_to_1⟩,
    ⟨fun h2 => h1_to_3 (h2_to_1 h2), h3_to_2⟩,
    h3_iff_4⟩

/-! ## Phase 5, Section 2: Universal `r`-Dilation Law & Unbounded Nonzero-Spectrum Jordan Block Towers -/

/-- `r`-dilation of a generating `Monomial`, scaling every offset `a ↦ r * a` (`r ≥ 1`). -/
def dilateMon (r : ℕ) [NeZero r] (mon : Monomial) : Monomial where
  offsets := mon.offsets.image (fun a => r * a)
  span := r * mon.span
  zero_mem := Finset.mem_image.mpr ⟨0, mon.zero_mem, Nat.mul_zero r⟩
  span_mem := Finset.mem_image.mpr ⟨mon.span, mon.span_mem, rfl⟩
  span_pos := by
    have hr : 1 ≤ r := Nat.one_le_iff_ne_zero.mpr (NeZero.ne r)
    have hs : 1 ≤ mon.span := mon.span_pos
    exact Nat.mul_le_mul hr hs
  le_span := by
    intro b hb
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hb
    exact Nat.mul_le_mul_left r (mon.le_span a ha)

private lemma mul_index_add_lt (r m t q : ℕ) (ht : t < m) (hq : q < r) :
    r * t + q < r * m := by
  have h1 : t + 1 ≤ m := ht
  have h2 : r * t + r ≤ r * m := by
    calc r * t + r = r * (t + 1) := (Nat.mul_succ r t).symm
         _ ≤ r * m := Nat.mul_le_mul_left r h1
  omega

private def cosetIndexEquiv (r m : ℕ) [NeZero r] [NeZero m] : Fin r × Fin m ≃ Fin (r * m) where
  toFun := fun ⟨q, t⟩ => ⟨r * t.val + q.val, mul_index_add_lt r m t.val q.val t.isLt q.isLt⟩
  invFun := fun i =>
    (⟨i.val % r, Nat.mod_lt _ (NeZero.pos r)⟩,
     ⟨i.val / r, (Nat.div_lt_iff_lt_mul (NeZero.pos r)).mpr
       (calc i.val < r * m := i.isLt
             _ = m * r := Nat.mul_comm r m)⟩)
  left_inv := fun ⟨q, t⟩ => by
    have hr : 0 < r := NeZero.pos r
    apply Prod.ext
    · apply Fin.ext; dsimp
      rw [Nat.add_comm, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt q.isLt]
    · apply Fin.ext; dsimp
      rw [Nat.add_comm, Nat.add_mul_div_left _ _ hr, Nat.div_eq_of_lt q.isLt, zero_add]
  right_inv := fun i => by
    apply Fin.ext; dsimp
    exact Nat.div_add_mod i.val r

private def cosetWordEquiv (r m : ℕ) [NeZero r] [NeZero m] :
    (Fin (r * m) → Bool) ≃ (Fin r → Fin m → Bool) where
  toFun := fun x q t => x (cosetIndexEquiv r m (q, t))
  invFun := fun Y i => Y ((cosetIndexEquiv r m).symm i).1 ((cosetIndexEquiv r m).symm i).2
  left_inv := fun x => by funext i; simp
  right_inv := fun Y => by
    funext q t
    dsimp only
    rw [Equiv.symm_apply_apply]

/-- **Universal `r`-Dilation Exponential-Sum & Loop-Trace Factorization
    (`obelisk_dilation_walsh_zero_factorization`)**:
    For EVERY RS family `(mons, c₁)` of span `≤ M`, dilation `r ≥ 1`, and factor `m ≥ 1`:
    1. `∑_{x ∈ 𝔽₂^{rm}} (-1)^{f^{(r)}_{rm}(x)} = (∑_{y ∈ 𝔽₂^m} (-1)^{f_m(y)})^r`;
    2. `Tr(B_{f^{(r)}}^{rm}) = (Tr(B_f^m))^r`. -/
theorem obelisk_dilation_walsh_zero_factorization {μ : ℕ} (M : ℕ)
    (mons : Fin μ → Monomial) (c₁ : Bool) (r m : ℕ) [NeZero r] [NeZero m]
    (hle : ∀ l, (mons l).span ≤ M) :
    haveI : NeZero (r * m) := ⟨Nat.mul_ne_zero (NeZero.ne r) (NeZero.ne m)⟩
    (∑ x : Fin (r * m) → Bool,
      sgnZ2 (genSum (fun l => dilateMon r (mons l)) c₁ (r * m) x)) =
      (∑ y : Fin m → Bool, sgnZ2 (genSum mons c₁ m y)) ^ r ∧
    (genDeBruijnMatrix (r * M) (fun l => dilateMon r (mons l)) c₁ ^ (r * m)).trace =
      ((genDeBruijnMatrix M mons c₁ ^ m).trace) ^ r := by
  have hr : 0 < r := NeZero.pos r
  have hm : 0 < m := NeZero.pos m
  have : NeZero (r * m) := ⟨Nat.mul_ne_zero (NeZero.ne r) (NeZero.ne m)⟩
  have hexp :
      (∑ x : Fin (r * m) → Bool,
        sgnZ2 (genSum (fun l => dilateMon r (mons l)) c₁ (r * m) x)) =
      (∑ y : Fin m → Bool, sgnZ2 (genSum mons c₁ m y)) ^ r := by
    have hmod_step : ∀ (q : Fin r) (t : Fin m) (a : ℕ),
        (⟨((cosetIndexEquiv r m (q, t)).val + r * a) % (r * m),
          Nat.mod_lt _ (Nat.mul_pos hr hm)⟩ : Fin (r * m)) =
        cosetIndexEquiv r m (q, ⟨(t.val + a) % m, Nat.mod_lt _ hm⟩) := by
      intro q t a
      apply Fin.ext
      dsimp [cosetIndexEquiv]
      have hdiv := (Nat.div_add_mod (t.val + a) m).symm
      have hlt : r * ((t.val + a) % m) + q.val < r * m :=
        mul_index_add_lt r m ((t.val + a) % m) q.val (Nat.mod_lt _ hm) q.isLt
      have hrew : r * t.val + q.val + r * a =
          (r * ((t.val + a) % m) + q.val) + (r * m) * ((t.val + a) / m) := by
        calc
          r * t.val + q.val + r * a = r * (t.val + a) + q.val := by ring
          _ = r * (m * ((t.val + a) / m) + (t.val + a) % m) + q.val := by rw [← hdiv]
          _ = (r * ((t.val + a) % m) + q.val) + (r * m) * ((t.val + a) / m) := by ring
      rw [hrew, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hlt]
    have hsplit_sum : ∀ x : Fin (r * m) → Bool,
        genSum (fun l => dilateMon r (mons l)) c₁ (r * m) x =
        ∑ q : Fin r, genSum mons c₁ m (cosetWordEquiv r m x q) := by
      intro x
      unfold genSum
      rw [Finset.sum_add_distrib]
      congr 1
      · by_cases hc₁ : c₁
        · simp only [hc₁, ↓reduceIte]
          rw [← (Fintype.sum_equiv (cosetIndexEquiv r m) _ _ fun _ => rfl),
            Fintype.sum_prod_type]
          rfl
        · simp [hc₁]
      · have hEach : ∀ l : Fin μ,
            (∑ i : Fin (r * m), evalMon (dilateMon r (mons l)) (r * m) x i) =
            ∑ q : Fin r, ∑ t : Fin m, evalMon (mons l) m (cosetWordEquiv r m x q) t := by
          intro l
          rw [← (Fintype.sum_equiv (cosetIndexEquiv r m) _ _ fun _ => rfl),
            Fintype.sum_prod_type]
          refine Finset.sum_congr rfl fun q _ => ?_
          refine Finset.sum_congr rfl fun t _ => ?_
          unfold evalMon dilateMon
          have hinj : Set.InjOn (fun a : ℕ => r * a) ((mons l).offsets : Set ℕ) :=
            fun a₁ _ a₂ _ h => Nat.eq_of_mul_eq_mul_left hr h
          rw [Finset.prod_image hinj]
          refine Finset.prod_congr rfl fun a _ => ?_
          rw [hmod_step q t a]
          rfl
        simp_rw [hEach]
        exact Finset.sum_comm
    rw [Fintype.sum_equiv (cosetWordEquiv r m)
      (fun x => sgnZ2 (genSum (fun l => dilateMon r (mons l)) c₁ (r * m) x))
      (fun Y => ∏ q : Fin r, sgnZ2 (genSum mons c₁ m (Y q)))
      (fun x => by rw [hsplit_sum x, sgnZ2_sum])]
    rw [(Fintype.prod_sum (fun (_q : Fin r) (y : Fin m → Bool) =>
      sgnZ2 (genSum mons c₁ m y))).symm]
    simp
  refine ⟨hexp, ?_⟩
  have hle_dil : ∀ l, (dilateMon r (mons l)).span ≤ r * M :=
    fun l => Nat.mul_le_mul_left r (hle l)
  rw [gen_trace_deBruijn_pow (r * M) _ c₁ (r * m) hle_dil,
    gen_trace_deBruijn_pow M mons c₁ m hle, hexp]

/-- `r`-fold tensor power operator `A^{\otimes r}` on `(Fin r → α) → ℤ`. -/
def tensorPowMat {α : Type*} [Fintype α] [DecidableEq α] (r : ℕ)
    (A : Matrix α α ℤ) : Matrix (Fin r → α) (Fin r → α) ℤ :=
  fun f g => ∏ q : Fin r, A (f q) (g q)

/-- Factorized tensor vector `(⊗_{q : Fin r} w_q)(f) = ∏_{q : Fin r} w_q(f(q))`. -/
def tensorVec {α : Type*} (r : ℕ) (w : Fin r → α → ℤ) : (Fin r → α) → ℤ :=
  fun f => ∏ q : Fin r, w q (f q)

private lemma tensorPowMat_mulVec {α : Type*} [Fintype α] [DecidableEq α] (r : ℕ)
    (A : Matrix α α ℤ) (w : Fin r → α → ℤ) :
    tensorPowMat r A *ᵥ tensorVec r w = tensorVec r (fun q => A *ᵥ w q) := by
  funext f
  simp only [Matrix.mulVec, dotProduct, tensorPowMat, tensorVec]
  simp_rw [← Finset.prod_mul_distrib]
  exact (Fintype.prod_sum (fun (q : Fin r) (x : α) => A (f q) x * w q x)).symm

private lemma tensorPowMat_mul {α : Type*} [Fintype α] [DecidableEq α] (r : ℕ)
    (A B : Matrix α α ℤ) :
    tensorPowMat r (A * B) = tensorPowMat r A * tensorPowMat r B := by
  ext f g
  simp only [Matrix.mul_apply, tensorPowMat]
  simp_rw [← Finset.prod_mul_distrib]
  exact Fintype.prod_sum (fun (q : Fin r) (x : α) => A (f q) x * B x (g q))

private lemma tensorPowMat_one {α : Type*} [Fintype α] [DecidableEq α] (r : ℕ) :
    tensorPowMat r (1 : Matrix α α ℤ) = 1 := by
  ext f g
  simp only [tensorPowMat, Matrix.one_apply]
  by_cases hfg : f = g
  · subst hfg; simp
  · simp only [hfg, ↓reduceIte]
    have hex : ∃ q : Fin r, f q ≠ g q := by
      by_contra hall; push Not at hall; exact hfg (funext hall)
    obtain ⟨q₀, hq₀⟩ := hex
    exact Finset.prod_eq_zero (Finset.mem_univ q₀) (by simp [hq₀])

private lemma tensorPowMat_pow {α : Type*} [Fintype α] [DecidableEq α] (r : ℕ)
    (A : Matrix α α ℤ) (k : ℕ) :
    tensorPowMat r (A ^ k) = (tensorPowMat r A) ^ k := by
  induction k with
  | zero => simp [tensorPowMat_one]
  | succ k ih => rw [pow_succ, tensorPowMat_mul, ih, pow_succ]

private lemma finset_card_sdiff_eq {α : Type*} [DecidableEq α] {A B : Finset α} (h : B ⊆ A) :
    (A \ B).card = A.card - B.card := by
  have hd : Disjoint (A \ B) B :=
    Finset.disjoint_left.mpr fun _ hx1 hx2 => (Finset.mem_sdiff.mp hx1).2 hx2
  have hu : (A \ B) ∪ B = A := Finset.sdiff_union_of_subset h
  have hc : ((A \ B) ∪ B).card = (A \ B).card + B.card := Finset.card_union_of_disjoint hd
  rw [hu] at hc
  omega

/-- **Universal `r`-Fold Tensor Jordan Chain Theorem (`obelisk_tensor_jordan_chain_all_r`)**:
    For ANY finite index type `α`, matrix `A : Matrix α α ℤ`, scalar `μ : ℤ`, and rank-2
    Jordan chain `(A - μI) v = u`, `(A - μI) u = 0`, the `r`-fold tensor power `A^{\otimes r}`
    satisfies for EVERY `r ≥ 0`:
    1. `(A^{\otimes r} - μ^r I)^r (v^{\otimes r}) = (r! · μ^{r(r-1)}) u^{\otimes r}`;
    2. `(A^{\otimes r} - μ^r I)^{r+1} (v^{\otimes r}) = 0`. -/
theorem obelisk_tensor_jordan_chain_all_r {α : Type*} [Fintype α] [DecidableEq α]
    (A : Matrix α α ℤ) (μ : ℤ) (v u : α → ℤ)
    (hv : (A - μ • (1 : Matrix α α ℤ)) *ᵥ v = u)
    (hu : (A - μ • (1 : Matrix α α ℤ)) *ᵥ u = 0) (r : ℕ) :
    (((tensorPowMat r A - (μ ^ r) • (1 : Matrix (Fin r → α) (Fin r → α) ℤ)) ^ r) *ᵥ
      tensorVec r (fun _ => v) =
      ((Nat.factorial r : ℤ) * μ ^ (r * (r - 1))) • tensorVec r (fun _ => u)) ∧
    (((tensorPowMat r A - (μ ^ r) • (1 : Matrix (Fin r → α) (Fin r → α) ℤ)) ^ (r + 1)) *ᵥ
      tensorVec r (fun _ => v) = 0) := by
  classical
  have hAv : A *ᵥ v = μ • v + u := by
    have hs : A *ᵥ v - (μ • (1 : Matrix α α ℤ)) *ᵥ v = u := by rwa [← Matrix.sub_mulVec]
    simp only [Matrix.smul_mulVec, Matrix.one_mulVec] at hs
    ext x; have hx := congrFun hs x; dsimp at hx ⊢; linarith
  have hAu : A *ᵥ u = μ • u := by
    have hs : A *ᵥ u - (μ • (1 : Matrix α α ℤ)) *ᵥ u = 0 := by rwa [← Matrix.sub_mulVec]
    simp only [Matrix.smul_mulVec, Matrix.one_mulVec] at hs
    ext x; have hx := congrFun hs x; dsimp at hx ⊢; linarith
  let eBasis : Finset (Fin r) → ((Fin r → α) → ℤ) :=
    fun S => tensorVec r (fun q => if q ∈ S then u else v)
  let D : Matrix (Fin r → α) (Fin r → α) ℤ :=
    tensorPowMat r A - (μ ^ r) • (1 : Matrix (Fin r → α) (Fin r → α) ℤ)
  have hD_basis : ∀ S : Finset (Fin r),
      D *ᵥ eBasis S =
        ∑ T ∈ (Finset.univ \ S).powerset.erase ∅,
          (μ ^ (r - T.card)) • eBasis (S ∪ T) := by
    intro S
    have hA_basis : tensorPowMat r A *ᵥ eBasis S =
        ∑ T ∈ (Finset.univ \ S).powerset, (μ ^ (r - T.card)) • eBasis (S ∪ T) := by
      dsimp [eBasis]
      rw [tensorPowMat_mulVec]
      funext f
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, tensorVec]
      have hfactor : ∀ q : Fin r,
          (A *ᵥ (if q ∈ S then u else v)) (f q) =
          if q ∈ S then μ * u (f q) else (μ * v (f q) + u (f q)) := by
        intro q
        by_cases hq : q ∈ S
        · simp [hq, hAu]
        · simp [hq, hAv]
      simp_rw [hfactor]
      have hsplit_univ : Finset.univ = (Finset.univ \ S) ∪ S :=
        (Finset.sdiff_union_of_subset (Finset.subset_univ S)).symm
      have hdisj_S : Disjoint (Finset.univ \ S) S :=
        Finset.disjoint_left.mpr fun _ hx1 hx2 => (Finset.mem_sdiff.mp hx1).2 hx2
      conv_lhs => rw [hsplit_univ, Finset.prod_union hdisj_S]
      have hprod_S : (∏ q ∈ S, if q ∈ S then μ * u (f q) else (μ * v (f q) + u (f q))) =
          (∏ q ∈ S, μ * u (f q)) :=
        Finset.prod_congr rfl fun q hq => by simp [hq]
      have hprod_Sc :
          (∏ q ∈ Finset.univ \ S, if q ∈ S then μ * u (f q) else (μ * v (f q) + u (f q))) =
          ∏ q ∈ Finset.univ \ S, (u (f q) + μ * v (f q)) := by
        refine Finset.prod_congr rfl fun q hq => ?_
        have hnot : q ∉ S := (Finset.mem_sdiff.mp hq).2
        simp [hnot, add_comm]
      rw [hprod_S, hprod_Sc, Finset.prod_add, Finset.sum_mul]
      refine Finset.sum_congr rfl fun T hT => ?_
      have hT_sub : T ⊆ Finset.univ \ S := Finset.mem_powerset.mp hT
      have hdisj_ST : Disjoint S T :=
        Finset.disjoint_left.mpr fun q hqS hqT => (Finset.mem_sdiff.mp (hT_sub hqT)).2 hqS
      have hmu_S : (∏ q ∈ S, μ * u (f q)) = μ ^ S.card * ∏ q ∈ S, u (f q) := by
        rw [Finset.prod_mul_distrib, Finset.prod_const]
      have hmu_rem : (∏ q ∈ (Finset.univ \ S) \ T, μ * v (f q)) =
          μ ^ ((Finset.univ \ S) \ T).card * ∏ q ∈ (Finset.univ \ S) \ T, v (f q) := by
        rw [Finset.prod_mul_distrib, Finset.prod_const]
      rw [hmu_S, hmu_rem]
      have hcard_Sc : (Finset.univ \ S).card = r - S.card := by
        rw [finset_card_sdiff_eq (Finset.subset_univ S), Finset.card_univ, Fintype.card_fin]
      have hcard_rem : ((Finset.univ \ S) \ T).card = (Finset.univ \ S).card - T.card :=
        finset_card_sdiff_eq hT_sub
      have hT_le : T.card ≤ r - S.card := by
        rw [← hcard_Sc]; exact Finset.card_le_card hT_sub
      have hS_le : S.card ≤ r := by
        have := Finset.card_le_card (Finset.subset_univ S)
        rwa [Finset.card_univ, Fintype.card_fin] at this
      have hexp_eq : ((Finset.univ \ S) \ T).card + S.card = r - T.card := by omega
      have hprod_ST :
          (∏ q ∈ T, u (f q)) * (∏ q ∈ (Finset.univ \ S) \ T, v (f q)) * (∏ q ∈ S, u (f q)) =
          ∏ q : Fin r, (if q ∈ S ∪ T then u else v) (f q) := by
        have hu_union : (∏ q ∈ S, u (f q)) * (∏ q ∈ T, u (f q)) = ∏ q ∈ S ∪ T, u (f q) :=
          (Finset.prod_union hdisj_ST).symm
        have hrem_eq : (Finset.univ \ S) \ T = Finset.univ \ (S ∪ T) := by
          ext q; simp [not_or]
        rw [hrem_eq]
        have huniv_part : (Finset.univ : Finset (Fin r)) = (Finset.univ \ (S ∪ T)) ∪ (S ∪ T) :=
          (Finset.sdiff_union_of_subset (Finset.subset_univ _)).symm
        have hdisj_STu : Disjoint (Finset.univ \ (S ∪ T)) (S ∪ T) :=
          Finset.disjoint_left.mpr fun _ hx1 hx2 => (Finset.mem_sdiff.mp hx1).2 hx2
        conv_rhs => rw [huniv_part, Finset.prod_union hdisj_STu]
        have h1 : (∏ q ∈ Finset.univ \ (S ∪ T), (if q ∈ S ∪ T then u else v) (f q)) =
            ∏ q ∈ Finset.univ \ (S ∪ T), v (f q) :=
          Finset.prod_congr rfl fun q hq => by
            have hn : q ∉ S ∪ T := (Finset.mem_sdiff.mp hq).2; simp [hn]
        have h2 : (∏ q ∈ S ∪ T, (if q ∈ S ∪ T then u else v) (f q)) =
            ∏ q ∈ S ∪ T, u (f q) :=
          Finset.prod_congr rfl fun q hq => by simp [hq]
        rw [h1, h2, ← hu_union]
        ring
      calc
        (∏ q ∈ T, u (f q)) * (μ ^ ((Finset.univ \ S) \ T).card * ∏ q ∈ (Finset.univ \ S) \ T, v (f q)) *
            (μ ^ S.card * ∏ q ∈ S, u (f q))
          = (μ ^ ((Finset.univ \ S) \ T).card * μ ^ S.card) *
              ((∏ q ∈ T, u (f q)) * (∏ q ∈ (Finset.univ \ S) \ T, v (f q)) * (∏ q ∈ S, u (f q))) := by ring
        _ = μ ^ (r - T.card) * ∏ q : Fin r, (if q ∈ S ∪ T then u else v) (f q) := by
              rw [← pow_add, hexp_eq, hprod_ST]
    dsimp [D]
    rw [Matrix.sub_mulVec, hA_basis, Matrix.smul_mulVec, Matrix.one_mulVec]
    have h0_mem : (∅ : Finset (Fin r)) ∈ (Finset.univ \ S).powerset :=
      Finset.mem_powerset.mpr (Finset.empty_subset _)
    rw [← Finset.add_sum_erase _ _ h0_mem]
    simp [Finset.card_empty]
  let HighSpan : ℕ → Submodule ℤ ((Fin r → α) → ℤ) :=
    fun m => Submodule.span ℤ {w | ∃ U : Finset (Fin r), m ≤ U.card ∧ w = eBasis U}
  have hmem_basis : ∀ (m : ℕ) (U : Finset (Fin r)), m ≤ U.card → eBasis U ∈ HighSpan m :=
    fun m U hU => Submodule.subset_span ⟨U, hU, rfl⟩
  have hD_maps : ∀ (m : ℕ) {w : (Fin r → α) → ℤ}, w ∈ HighSpan m → D *ᵥ w ∈ HighSpan (m + 1) := by
    intro m w hw
    change D.mulVecLin w ∈ HighSpan (m + 1)
    have hle : HighSpan m ≤ Submodule.comap D.mulVecLin (HighSpan (m + 1)) := by
      rw [Submodule.span_le]
      rintro x ⟨U, hU, rfl⟩
      simp only [SetLike.mem_coe, Submodule.mem_comap, Matrix.mulVecLin_apply, hD_basis U]
      refine Submodule.sum_mem _ fun T hT => Submodule.smul_mem _ _ ?_
      have hT_ne : T.Nonempty := Finset.nonempty_iff_ne_empty.mpr (Finset.mem_erase.mp hT).1
      have hT_sub : T ⊆ Finset.univ \ U := Finset.mem_powerset.mp (Finset.mem_erase.mp hT).2
      have hdisj : Disjoint U T :=
        Finset.disjoint_left.mpr fun q hqU hqT => (Finset.mem_sdiff.mp (hT_sub hqT)).2 hqU
      have hcard_UT : m + 1 ≤ (U ∪ T).card := by
        rw [Finset.card_union_of_disjoint hdisj]
        have := Finset.Nonempty.card_pos hT_ne
        omega
      exact hmem_basis (m + 1) (U ∪ T) hcard_UT
    exact hle hw
  have hD_lead : ∀ (k : ℕ) (U : Finset (Fin r)), U.card = k →
      D *ᵥ eBasis U - ∑ q ∈ Finset.univ \ U, (μ ^ (r - 1)) • eBasis (insert q U) ∈
        HighSpan (k + 2) := by
    intro k U hUcard
    rw [hD_basis U]
    let P := (Finset.univ \ U).powerset.erase ∅
    let P1 := P.filter (fun T => T.card = 1)
    let P2 := P.filter (fun T => ¬ (T.card = 1))
    have hpart :
        (∑ T ∈ P, (μ ^ (r - T.card)) • eBasis (U ∪ T)) =
        (∑ T ∈ P1, (μ ^ (r - T.card)) • eBasis (U ∪ T)) +
        (∑ T ∈ P2, (μ ^ (r - T.card)) • eBasis (U ∪ T)) :=
      (Finset.sum_filter_add_sum_filter_not P (fun T => T.card = 1) _).symm
    rw [hpart]
    have hP1_eq :
        (∑ T ∈ P1, (μ ^ (r - T.card)) • eBasis (U ∪ T)) =
        ∑ q ∈ Finset.univ \ U, (μ ^ (r - 1)) • eBasis (insert q U) := by
      symm
      refine Finset.sum_bij (fun q _ => {q}) ?_ ?_ ?_ ?_
      · intro q hq
        simp only [P1, P, Finset.mem_filter, Finset.mem_erase, Finset.mem_powerset]
        exact ⟨⟨Finset.singleton_ne_empty q, Finset.singleton_subset_iff.mpr hq⟩,
          Finset.card_singleton q⟩
      · intro q₁ _ q₂ _ h
        exact Finset.singleton_injective h
      · intro T hT
        simp only [P1, P, Finset.mem_filter, Finset.mem_erase, Finset.mem_powerset] at hT
        obtain ⟨q, rfl⟩ := Finset.card_eq_one.mp hT.2
        exact ⟨q, Finset.singleton_subset_iff.mp hT.1.2, rfl⟩
      · intro q _
        simp [Finset.union_comm U {q}]
    rw [hP1_eq, add_sub_cancel_left]
    refine Submodule.sum_mem _ fun T hT => Submodule.smul_mem _ _ ?_
    simp only [P2, P, Finset.mem_filter, Finset.mem_erase, Finset.mem_powerset] at hT
    have hT_pos : 1 ≤ T.card :=
      Finset.Nonempty.card_pos (Finset.nonempty_iff_ne_empty.mpr hT.1.1)
    have hT_ge2 : 2 ≤ T.card := by omega
    have hdisj : Disjoint U T :=
      Finset.disjoint_left.mpr fun q hqU hqT => (Finset.mem_sdiff.mp (hT.1.2 hqT)).2 hqU
    have hcard_UT : k + 2 ≤ (U ∪ T).card := by
      rw [Finset.card_union_of_disjoint hdisj, hUcard]; omega
    exact hmem_basis (k + 2) (U ∪ T) hcard_UT
  have hind : ∀ k : ℕ, k ≤ r →
      (D ^ k) *ᵥ eBasis ∅ -
        ((Nat.factorial k : ℤ) * μ ^ (k * (r - 1))) •
          (∑ U ∈ Finset.univ.filter (fun U : Finset (Fin r) => U.card = k), eBasis U) ∈
        HighSpan (k + 1) := by
    intro k
    induction k with
    | zero =>
      intro _
      have hfilt0 : Finset.univ.filter (fun U : Finset (Fin r) => U.card = 0) = {∅} := by
        ext U; simp
      rw [hfilt0]
      simp
    | succ k ih =>
      intro hkr
      have hk_prev := ih (by omega)
      have hD_prev := hD_maps (k + 1) hk_prev
      rw [Matrix.mulVec_sub, Matrix.mulVec_smul] at hD_prev
      have hpow_step : (D ^ (k + 1)) *ᵥ eBasis ∅ = D *ᵥ ((D ^ k) *ᵥ eBasis ∅) := by
        rw [pow_succ', ← Matrix.mulVec_mulVec]
      rw [← hpow_step] at hD_prev
      let LayerK := Finset.univ.filter (fun U : Finset (Fin r) => U.card = k)
      let LayerK1 := Finset.univ.filter (fun V : Finset (Fin r) => V.card = k + 1)
      have hdouble :
          (∑ U ∈ LayerK, ∑ q ∈ Finset.univ \ U, eBasis (insert q U)) =
          ((k + 1 : ℕ) : ℤ) • (∑ V ∈ LayerK1, eBasis V) := by
        rw [Finset.sum_sigma']
        have hbij_sig :
            (∑ p ∈ LayerK.sigma (fun U => Finset.univ \ U), eBasis (insert p.2 p.1)) =
            ∑ p ∈ LayerK1.sigma (fun V => V), eBasis p.1 := by
          refine Finset.sum_bij
            (fun p _ => ⟨insert p.2 p.1, p.2⟩) ?_ ?_ ?_ ?_
          · rintro ⟨U, q⟩ hp
            simp only [LayerK, LayerK1, Finset.mem_sigma, Finset.mem_filter,
              Finset.mem_univ, true_and, Finset.mem_sdiff] at hp ⊢
            exact ⟨by rw [Finset.card_insert_of_notMem hp.2]; omega, Finset.mem_insert_self q U⟩
          · rintro ⟨U₁, q₁⟩ hp₁ ⟨U₂, q₂⟩ hp₂ heq
            simp only [Finset.mem_sigma, Finset.mem_sdiff, Finset.mem_univ, true_and] at hp₁ hp₂
            have hq : q₁ = q₂ := (Sigma.mk.inj_iff.mp heq).2 |> heq_iff_eq.mp
            subst hq
            have hins : insert q₁ U₁ = insert q₁ U₂ := (Sigma.mk.inj_iff.mp heq).1
            have hU : U₁ = U₂ := by
              rw [← Finset.erase_insert hp₁.2, hins, Finset.erase_insert hp₂.2]
            subst hU; rfl
          · rintro ⟨V, q⟩ hp
            simp only [LayerK1, Finset.mem_sigma, Finset.mem_filter, Finset.mem_univ, true_and] at hp
            refine ⟨⟨V.erase q, q⟩, ?_, ?_⟩
            · simp only [LayerK, Finset.mem_sigma, Finset.mem_filter, Finset.mem_univ,
                true_and, Finset.mem_sdiff]
              exact ⟨by rw [Finset.card_erase_of_mem hp.2]; omega, Finset.notMem_erase q V⟩
            · simp [Finset.insert_erase hp.2]
          · intros; rfl
        rw [hbij_sig, Finset.sum_sigma]
        have hconst_V :
            (∑ V ∈ LayerK1, ∑ _q ∈ V, eBasis V) =
            ∑ V ∈ LayerK1, ((k + 1 : ℕ) : ℤ) • eBasis V := by
          refine Finset.sum_congr rfl fun V hV => ?_
          have hVc : V.card = k + 1 := (Finset.mem_filter.mp hV).2
          rw [Finset.sum_const, hVc, ← natCast_zsmul]
        rw [hconst_V, ← Finset.smul_sum]
      have hsum_lead :
          D *ᵥ (∑ U ∈ LayerK, eBasis U) -
            (μ ^ (r - 1)) • (((k + 1 : ℕ) : ℤ) • ∑ V ∈ LayerK1, eBasis V) ∈
            HighSpan (k + 2) := by
        have hrew :
            D *ᵥ (∑ U ∈ LayerK, eBasis U) -
              (μ ^ (r - 1)) • (((k + 1 : ℕ) : ℤ) • ∑ V ∈ LayerK1, eBasis V) =
            ∑ U ∈ LayerK, (D *ᵥ eBasis U - ∑ q ∈ Finset.univ \ U, (μ ^ (r - 1)) • eBasis (insert q U)) := by
          rw [← hdouble]
          change D.mulVecLin (∑ U ∈ LayerK, eBasis U) - _ = _
          rw [map_sum, Finset.smul_sum]
          simp_rw [Matrix.mulVecLin_apply, Finset.smul_sum, Finset.sum_sub_distrib]
        rw [hrew]
        exact Submodule.sum_mem _ fun U hU => hD_lead k U (Finset.mem_filter.mp hU).2
      have hscaled := Submodule.smul_mem (HighSpan (k + 2))
        ((Nat.factorial k : ℤ) * μ ^ (k * (r - 1))) hsum_lead
      have hcomb := Submodule.add_mem (HighSpan (k + 2)) hD_prev hscaled
      have hcoeff_eq :
          ((Nat.factorial k : ℤ) * μ ^ (k * (r - 1))) •
            ((μ ^ (r - 1)) • (((k + 1 : ℕ) : ℤ) • ∑ V ∈ LayerK1, eBasis V)) =
          ((Nat.factorial (k + 1) : ℤ) * μ ^ ((k + 1) * (r - 1))) • ∑ V ∈ LayerK1, eBasis V := by
        rw [smul_smul, smul_smul, Nat.factorial_succ]
        congr 1
        push_cast
        rw [show (k + 1) * (r - 1) = k * (r - 1) + (r - 1) by ring, pow_add]
        ring
      have hcancel :
          ((D ^ (k + 1)) *ᵥ eBasis ∅ -
            ((Nat.factorial k : ℤ) * μ ^ (k * (r - 1))) • D *ᵥ (∑ U ∈ LayerK, eBasis U)) +
          ((Nat.factorial k : ℤ) * μ ^ (k * (r - 1))) •
            (D *ᵥ (∑ U ∈ LayerK, eBasis U) -
              (μ ^ (r - 1)) • (((k + 1 : ℕ) : ℤ) • ∑ V ∈ LayerK1, eBasis V)) =
          (D ^ (k + 1)) *ᵥ eBasis ∅ -
            ((Nat.factorial (k + 1) : ℤ) * μ ^ ((k + 1) * (r - 1))) • ∑ V ∈ LayerK1, eBasis V := by
        rw [smul_sub, hcoeff_eq]
        abel
      rwa [hcancel] at hcomb
  have htop_bot : HighSpan (r + 1) = ⊥ := by
    rw [Submodule.span_eq_bot]
    rintro w ⟨U, hU, rfl⟩
    have hle : U.card ≤ r := by
      have := Finset.card_le_card (Finset.subset_univ U)
      rwa [Finset.card_univ, Fintype.card_fin] at this
    omega
  have hr_mem := hind r le_rfl
  rw [htop_bot, Submodule.mem_bot, sub_eq_zero] at hr_mem
  have hfilt_r : Finset.univ.filter (fun U : Finset (Fin r) => U.card = r) = {Finset.univ} := by
    ext U
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
    constructor
    · intro hcard
      exact Finset.eq_of_subset_of_card_le (Finset.subset_univ U)
        (by rw [Finset.card_univ, Fintype.card_fin, hcard])
    · rintro rfl; simp
  rw [hfilt_r, Finset.sum_singleton] at hr_mem
  have he_empty : eBasis ∅ = tensorVec r (fun _ => v) := by
    funext f; simp [eBasis, tensorVec]
  have he_univ : eBasis Finset.univ = tensorVec r (fun _ => u) := by
    funext f; simp [eBasis, tensorVec]
  rw [he_empty, he_univ] at hr_mem
  refine ⟨hr_mem, ?_⟩
  rw [pow_succ', ← Matrix.mulVec_mulVec, hr_mem, Matrix.mulVec_smul, ← he_univ,
    hD_basis Finset.univ]
  simp

/-- Residue de-interleaving bijection `State (r * M₀) ≃ (Fin r → State M₀)`. -/
def deinterleaveEquiv (r M₀ : ℕ) [NeZero r] : State (r * M₀) ≃ (Fin r → State M₀) where
  toFun := fun a q j => a ⟨r * j.val + q.val, mul_index_add_lt r M₀ j.val q.val j.isLt q.isLt⟩
  invFun := fun f idx =>
    f ⟨idx.val % r, Nat.mod_lt _ (NeZero.pos r)⟩
      ⟨idx.val / r, (Nat.div_lt_iff_lt_mul (NeZero.pos r)).mpr
        (calc idx.val < r * M₀ := idx.isLt
              _ = M₀ * r := Nat.mul_comm r M₀)⟩
  left_inv := fun a => by
    funext idx; dsimp only; congr 1; apply Fin.ext; dsimp
    exact Nat.div_add_mod idx.val r
  right_inv := fun f => by
    have hr : 0 < r := NeZero.pos r
    funext q j
    have hmod : (r * j.val + q.val) % r = q.val := by
      rw [Nat.add_comm, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt q.isLt]
    have hdiv : (r * j.val + q.val) / r = j.val := by
      rw [Nat.add_comm, Nat.add_mul_div_left _ _ hr, Nat.div_eq_of_lt q.isLt, zero_add]
    have hq_eq : (⟨(r * j.val + q.val) % r, Nat.mod_lt _ hr⟩ : Fin r) = q := Fin.ext hmod
    have hj_eq : (⟨(r * j.val + q.val) / r, (Nat.div_lt_iff_lt_mul hr).mpr
      (calc r * j.val + q.val < r * M₀ := mul_index_add_lt r M₀ j.val q.val j.isLt q.isLt
            _ = M₀ * r := Nat.mul_comm r M₀)⟩ : Fin M₀) = j := Fin.ext hdiv
    change f ⟨(r * j.val + q.val) % r, _⟩ ⟨(r * j.val + q.val) / r, _⟩ = f q j
    rw [hq_eq, hj_eq]

private lemma periodicStepMatrix_false_eq_pow {μ : ℕ} (M : ℕ) (mons : Fin μ → Monomial)
    (c₁ : Bool) :
    ∀ k : ℕ, periodicStepMatrix M mons c₁ (fun _ : Fin k => false) = genDeBruijnMatrix M mons c₁ ^ k
  | 0 => by simp [periodicStepMatrix]
  | k + 1 => by
    have hinit0 : Fin.init (fun _ : Fin (k + 1) => false) = (fun _ : Fin k => false) := rfl
    simp only [periodicStepMatrix, hinit0, Bool.xor_false, pow_succ,
      periodicStepMatrix_false_eq_pow M mons c₁ k]

/-- **Exact Residue-Deinterleaving Conjugacy to the `r`-Fold Tensor Power
    (`obelisk_deinterleave_dilation_kronecker`)**:
    For EVERY RS family `(mons, c₁)` of span `≤ M₀` and dilation `r ≥ 1`, reindexing the `r`-th
    power `(B_{f^{(r)}})^r` on `State (r * M₀)` by `deinterleaveEquiv r M₀` yields the exact
    `r`-fold tensor power `B_f^{\otimes r}` on `Fin r → State M₀`. -/
theorem obelisk_deinterleave_dilation_kronecker {μ : ℕ} (M₀ : ℕ)
    (mons : Fin μ → Monomial) (c₁ : Bool) (r : ℕ) [NeZero r]
    (hle : ∀ l, (mons l).span ≤ M₀) :
    Matrix.reindex (deinterleaveEquiv r M₀) (deinterleaveEquiv r M₀)
      (genDeBruijnMatrix (r * M₀) (fun l => dilateMon r (mons l)) c₁ ^ r) =
    tensorPowMat r (genDeBruijnMatrix M₀ mons c₁) := by
  have hr : 0 < r := NeZero.pos r
  have hpow_per :
      genDeBruijnMatrix (r * M₀) (fun l => dilateMon r (mons l)) c₁ ^ r =
      periodicStepMatrix (r * M₀) (fun l => dilateMon r (mons l)) c₁ (fun _ : Fin r => false) :=
    (periodicStepMatrix_false_eq_pow (r * M₀) (fun l => dilateMon r (mons l)) c₁ r).symm
  ext f g
  simp only [Matrix.reindex_apply, Matrix.submatrix_apply, hpow_per, periodicStepMatrix_apply]
  set a := (deinterleaveEquiv r M₀).symm f
  set b := (deinterleaveEquiv r M₀).symm g
  have hfa : deinterleaveEquiv r M₀ a = f := (deinterleaveEquiv r M₀).right_inv f
  have hgb : deinterleaveEquiv r M₀ b = g := (deinterleaveEquiv r M₀).right_inv g
  have hshift_iff : ∀ w : Fin r → Bool,
      shiftWord a w = b ↔ ∀ q : Fin r, g q = shiftStep (f q) (w q) := by
    intro w
    rw [← (deinterleaveEquiv r M₀).injective.eq_iff, hgb]
    have hde_sw : deinterleaveEquiv r M₀ (shiftWord a w) =
        fun q => shiftStep (f q) (w q) := by
      funext q j
      change shiftWord a w ⟨r * j.val + q.val, mul_index_add_lt r M₀ j.val q.val j.isLt q.isLt⟩ =
        shiftStep (f q) (w q) j
      rw [shiftWord_apply]
      by_cases hj : j.val + 1 < M₀
      · have hlt : (r * j.val + q.val) + r < r * M₀ := by
          calc (r * j.val + q.val) + r = r * (j.val + 1) + q.val := by ring
               _ < r * M₀ := mul_index_add_lt r M₀ (j.val + 1) q.val hj q.isLt
        simp only [hlt, ↓reduceDIte, shiftStep, hj]
        have hval : (r * j.val + q.val) + r = r * (j.val + 1) + q.val := by ring
        have hfin : (⟨(r * j.val + q.val) + r, hlt⟩ : Fin (r * M₀)) =
            ⟨r * (j.val + 1) + q.val, mul_index_add_lt r M₀ (j.val + 1) q.val hj q.isLt⟩ :=
          Fin.ext hval
        rw [hfin, ← hfa]
        rfl
      · have hjeq : j.val + 1 = M₀ := by have := j.isLt; omega
        have hnlt : ¬ ((r * j.val + q.val) + r < r * M₀) := by
          have : r * j.val + r = r * M₀ := by
            calc r * j.val + r = r * (j.val + 1) := by ring
                 _ = r * M₀ := by rw [hjeq]
          omega
        simp only [hnlt, ↓reduceDIte, shiftStep, hj]
        have hsub : (r * j.val + q.val) + r - r * M₀ = q.val := by
          have : r * j.val + r = r * M₀ := by
            calc r * j.val + r = r * (j.val + 1) := by ring
                 _ = r * M₀ := by rw [hjeq]
          omega
        congr 1
        exact Fin.ext hsub
    rw [hde_sw]
    exact ⟨fun h q => (congrFun h q).symm, fun h => funext fun q => (h q).symm⟩
  have hwalk_pre : ∀ (k : ℕ) (hk : k ≤ r) (w : Fin k → Bool),
      maskedWalkSign (r * M₀) (fun l => dilateMon r (mons l)) c₁ a (fun _ => false) w =
        ∏ t : Fin k, genEdgeSign M₀ mons c₁ (f ⟨t.val, Nat.lt_of_lt_of_le t.isLt hk⟩) (w t) := by
    intro k
    induction k with
    | zero => intros; simp [maskedWalkSign]
    | succ k ih =>
      intro hk w
      have hinit_f : Fin.init (fun _ : Fin (k + 1) => false) = (fun _ : Fin k => false) := rfl
      simp only [maskedWalkSign, hinit_f, Bool.xor_false]
      rw [ih (by omega) (Fin.init w), Fin.prod_univ_castSucc]
      congr 1
      unfold genEdgeSign
      by_cases hwk : w (Fin.last k)
      · simp only [hwk, ↓reduceIte]
        congr 1
        unfold genParity
        congr 1
        refine Finset.sum_congr rfl fun l _ => ?_
        dsimp [dilateMon]
        have herase_img :
            ((mons l).offsets.image (fun off => r * off)).erase (r * (mons l).span) =
            ((mons l).offsets.erase (mons l).span).image (fun off => r * off) := by
          ext y
          simp only [Finset.mem_erase, Finset.mem_image]
          constructor
          · rintro ⟨hne, off, hoff, rfl⟩
            exact ⟨off, ⟨fun hs => hne (by rw [hs]), hoff⟩, rfl⟩
          · rintro ⟨off, ⟨hne, hoff⟩, rfl⟩
            exact ⟨fun h => hne (Nat.eq_of_mul_eq_mul_left hr h), off, hoff, rfl⟩
        rw [herase_img, Finset.prod_image (fun x₁ _ x₂ _ h => Nat.eq_of_mul_eq_mul_left hr h)]
        refine Finset.prod_congr rfl fun off hoff => ?_
        have hoff_mem : off ∈ (mons l).offsets := (Finset.mem_erase.mp hoff).2
        have hoff_ne : off ≠ (mons l).span := (Finset.mem_erase.mp hoff).1
        have hoff_le : off ≤ (mons l).span := (mons l).le_span off hoff_mem
        have hsp_le : (mons l).span ≤ M₀ := hle l
        have hidx_lt : M₀ - ((mons l).span - off) < M₀ := by omega
        have hidx_dil : r * M₀ - (r * (mons l).span - r * off) =
            r * (M₀ - ((mons l).span - off)) := by
          rw [← Nat.mul_sub_left_distrib, ← Nat.mul_sub_left_distrib]
        rw [hidx_dil]
        have hlt_rm : r * (M₀ - ((mons l).span - off)) < r * M₀ :=
          Nat.mul_lt_mul_of_pos_left hidx_lt hr
        have hlt_shift : r * (M₀ - ((mons l).span - off)) + k < r * M₀ :=
          mul_index_add_lt r M₀ (M₀ - ((mons l).span - off)) k hidx_lt hk
        simp only [bitAt, hlt_rm, hidx_lt, ↓reduceDIte]
        rw [shiftWord_apply]
        simp only [hlt_shift, ↓reduceDIte]
        rw [← hfa]
        rfl
      · simp [hwk]
  have hterm : ∀ w : Fin r → Bool,
      (if shiftWord a w = b then
        maskedWalkSign (r * M₀) (fun l => dilateMon r (mons l)) c₁ a (fun _ => false) w
       else 0) =
      ∏ q : Fin r, (if g q = shiftStep (f q) (w q) then genEdgeSign M₀ mons c₁ (f q) (w q) else 0) := by
    intro w
    rw [hwalk_pre r le_rfl w]
    by_cases hsw : shiftWord a w = b
    · have hall : ∀ q : Fin r, g q = shiftStep (f q) (w q) := (hshift_iff w).mp hsw
      simp only [hsw, ↓reduceIte]
      exact Finset.prod_congr rfl fun q _ => by simp [hall q]
    · have hnotall : ¬ (∀ q : Fin r, g q = shiftStep (f q) (w q)) :=
        fun h => hsw ((hshift_iff w).mpr h)
      simp only [hsw, ↓reduceIte]
      push Not at hnotall
      obtain ⟨q₀, hq₀⟩ := hnotall
      symm
      exact Finset.prod_eq_zero (Finset.mem_univ q₀) (by simp [hq₀])
  simp_rw [hterm]
  rw [(Fintype.prod_sum (fun (q : Fin r) (ε : Bool) =>
    if g q = shiftStep (f q) ε then genEdgeSign M₀ mons c₁ (f q) ε else 0)).symm]
  unfold tensorPowMat
  refine Finset.prod_congr rfl fun q _ => ?_
  rw [genDeBruijnMatrix_apply_eq_sum]

/-- **Unbounded Nonzero-Spectrum Jordan Block Tower Within 3-Monomial Homogeneous Cubic RS Functions
    (`obelisk_unbounded_cubic_jordan_blocks`)**:
    For EVERY `r ≥ 1`, the `r`-dilated 3-monomial homogeneous cubic (`d = 3`) RS family
    `f^{*(r)} = (1, 1 + r) + (1, 1 + r, 1 + 3r) + (1, 1 + 2r, 1 + 4r)` of span `M = 4r`
    carries an explicit integer vector `V_r : State (r * 4) → ℤ` such that:
    1. `(B_{f^{*(r)}}^{3r} - 2^r I)^r V_r ≠ 0`, and
    2. `(B_{f^{*(r)}}^{3r} - 2^r I)^{r+1} V_r = 0`,
    proving that nonzero-spectrum Jordan block size is **unbounded** (`≥ r + 1` at `μ = 2^r ≠ 0`
    for all `r ≥ 1`) even for 3-monomial homogeneous cubic RS Boolean functions! -/
theorem obelisk_unbounded_cubic_jordan_blocks (r : ℕ) [NeZero r] :
    let B_r := genDeBruijnMatrix (r * 4) (fun l => dilateMon r (famDefectiveStar l)) false
    ∃ V : State (r * 4) → ℤ,
      (((B_r ^ (3 * r) - ((2 : ℤ) ^ r) • (1 : Matrix (State (r * 4)) (State (r * 4)) ℤ)) ^ r) *ᵥ V ≠ 0) ∧
      (((B_r ^ (3 * r) - ((2 : ℤ) ^ r) • (1 : Matrix (State (r * 4)) (State (r * 4)) ℤ)) ^ (r + 1)) *ᵥ V = 0) := by
  intro B_r
  let B₀ : Matrix (State 4) (State 4) ℤ := genDeBruijnMatrix 4 famDefectiveStar false
  let v₀ : State 4 → ℤ := fun a => vStar (stateEquiv4.symm a)
  let u₀ : State 4 → ℤ := fun a => uStar (stateEquiv4.symm a)
  obtain ⟨hj1, _, hj2, _⟩ := obelisk_defective_nonzero_jordan_witness
  have hB0_mulVec : ∀ w : Fin 16 → ℤ,
      (B₀ ^ 3) *ᵥ (fun a => w (stateEquiv4.symm a)) =
      fun a => ((Bstar_fin ^ 3) *ᵥ w) (stateEquiv4.symm a) := by
    intro w
    have hre : Bstar_fin ^ 3 = Matrix.reindex stateEquiv4.symm stateEquiv4.symm (B₀ ^ 3) := by
      have h1 : Bstar_fin = Matrix.reindex stateEquiv4.symm stateEquiv4.symm B₀ := rfl
      rw [h1]
      symm
      calc
        Matrix.reindex stateEquiv4.symm stateEquiv4.symm (B₀ ^ 3)
          = Matrix.reindex stateEquiv4.symm stateEquiv4.symm (B₀ * B₀ * B₀) := by simp [pow_succ]
        _ = (Matrix.reindex stateEquiv4.symm stateEquiv4.symm B₀) ^ 3 := by
            ext i j
            simp only [pow_succ, pow_zero, one_mul, Matrix.reindex_apply, Matrix.submatrix_apply,
              Matrix.mul_apply]
            have hstep1 :
                (∑ a : State 4, (∑ b : State 4, B₀ (stateEquiv4 i) b * B₀ b a) * B₀ a (stateEquiv4 j)) =
                ∑ k : Fin 16, (∑ l : Fin 16, B₀ (stateEquiv4 i) (stateEquiv4 l) * B₀ (stateEquiv4 l) (stateEquiv4 k)) *
                  B₀ (stateEquiv4 k) (stateEquiv4 j) := by
              rw [← Fintype.sum_equiv stateEquiv4 _ _ fun _ => rfl]
              refine Finset.sum_congr rfl fun k _ => ?_
              congr 1
              exact (Fintype.sum_equiv stateEquiv4 _ _ fun _ => rfl).symm
            simpa [Equiv.symm_symm] using hstep1
    funext a
    rw [hre]
    simp only [Matrix.mulVec, dotProduct, Matrix.reindex_apply, Matrix.submatrix_apply,
      Equiv.symm_symm, Equiv.apply_symm_apply]
    exact (Fintype.sum_equiv stateEquiv4
      (fun k : Fin 16 => (B₀ ^ 3) a (stateEquiv4 k) * w k)
      (fun b : State 4 => (B₀ ^ 3) a b * w (stateEquiv4.symm b))
      (fun k => by simp)).symm
  have hv₀ : (B₀ ^ 3 - (2 : ℤ) • (1 : Matrix (State 4) (State 4) ℤ)) *ᵥ v₀ = u₀ := by
    rw [Matrix.sub_mulVec, hB0_mulVec vStar, Matrix.smul_mulVec, Matrix.one_mulVec]
    funext a
    have ha := congrFun hj1 (stateEquiv4.symm a)
    rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec] at ha
    exact ha
  have hu₀ : (B₀ ^ 3 - (2 : ℤ) • (1 : Matrix (State 4) (State 4) ℤ)) *ᵥ u₀ = 0 := by
    rw [Matrix.sub_mulVec, hB0_mulVec uStar, Matrix.smul_mulVec, Matrix.one_mulVec]
    funext a
    have ha := congrFun hj2 (stateEquiv4.symm a)
    rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec] at ha
    exact ha
  obtain ⟨htens_r, htens_r1⟩ := obelisk_tensor_jordan_chain_all_r (B₀ ^ 3) 2 v₀ u₀ hv₀ hu₀ r
  have hle_star : ∀ l : Fin 3, (famDefectiveStar l).span ≤ 4 := by
    intro l; fin_cases l <;> decide
  have hconj_r :
      Matrix.reindex (deinterleaveEquiv r 4) (deinterleaveEquiv r 4) (B_r ^ r) =
      tensorPowMat r B₀ :=
    obelisk_deinterleave_dilation_kronecker 4 famDefectiveStar false r hle_star
  let e := deinterleaveEquiv r 4
  have hre_mul : ∀ X Y : Matrix (State (r * 4)) (State (r * 4)) ℤ,
      Matrix.reindex e e (X * Y) = Matrix.reindex e e X * Matrix.reindex e e Y := by
    intro X Y; ext f g
    simp only [Matrix.reindex_apply, Matrix.submatrix_apply, Matrix.mul_apply]
    exact Fintype.sum_equiv e _ _ fun a => by simp
  have hre_one : Matrix.reindex e e (1 : Matrix (State (r * 4)) (State (r * 4)) ℤ) = 1 := by
    ext f g; simp [Matrix.reindex_apply, Matrix.one_apply]
  have hre_pow : ∀ (X : Matrix (State (r * 4)) (State (r * 4)) ℤ) (m : ℕ),
      Matrix.reindex e e (X ^ m) = (Matrix.reindex e e X) ^ m := by
    intro X m; induction m with
    | zero => simp [hre_one]
    | succ m ih => rw [pow_succ, hre_mul, ih, pow_succ]
  have hre_3r : Matrix.reindex e e (B_r ^ (3 * r)) = tensorPowMat r (B₀ ^ 3) := by
    rw [show 3 * r = r * 3 by ring, pow_mul, hre_pow, hconj_r, ← tensorPowMat_pow]
  let D_r := B_r ^ (3 * r) - ((2 : ℤ) ^ r) • (1 : Matrix (State (r * 4)) (State (r * 4)) ℤ)
  let D_t := tensorPowMat r (B₀ ^ 3) -
    ((2 : ℤ) ^ r) • (1 : Matrix (Fin r → State 4) (Fin r → State 4) ℤ)
  have hre_D : Matrix.reindex e e D_r = D_t := by
    ext f g
    simp only [D_r, D_t]
    have h3 := congrFun (congrFun hre_3r f) g
    have h1 := congrFun (congrFun hre_one f) g
    simp only [Matrix.reindex_apply, Matrix.submatrix_apply, Matrix.sub_apply,
      Matrix.smul_apply] at h3 h1 ⊢
    rw [h3, h1]
  have hre_mulVec : ∀ (M_mat : Matrix (State (r * 4)) (State (r * 4)) ℤ)
      (W : (Fin r → State 4) → ℤ),
      M_mat *ᵥ (fun a => W (e a)) = fun a => ((Matrix.reindex e e M_mat) *ᵥ W) (e a) := by
    intro M_mat W; funext a
    simp only [Matrix.mulVec, dotProduct, Matrix.reindex_apply, Matrix.submatrix_apply]
    exact Fintype.sum_equiv e _ _ fun b => by simp
  let V : State (r * 4) → ℤ := fun a => tensorVec r (fun _ => v₀) (e a)
  refine ⟨V, ?_, ?_⟩
  · intro hzero
    have heval := hre_mulVec (D_r ^ r) (tensorVec r (fun _ => v₀))
    change (D_r ^ r) *ᵥ V = _ at heval
    rw [hzero, hre_pow, hre_D, htens_r] at heval
    let f₀ : Fin r → State 4 := fun _ => stateEquiv4 0
    let a₀ : State (r * 4) := e.symm f₀
    have ha₀ := (congrFun heval a₀).symm
    simp only [a₀, Equiv.apply_symm_apply, Pi.zero_apply, Pi.smul_apply, smul_eq_mul,
      tensorVec] at ha₀
    have hu_at_0 : u₀ (stateEquiv4 0) = 2 := by
      dsimp [u₀]; rw [Equiv.symm_apply_apply]; decide
    simp only [f₀, hu_at_0, Finset.prod_const, Finset.card_univ, Fintype.card_fin] at ha₀
    have hfac_pos : (0 : ℤ) < (Nat.factorial r : ℤ) :=
      Int.natCast_pos.mpr (Nat.factorial_pos r)
    have hpow1_pos : (0 : ℤ) < (2 : ℤ) ^ (r * (r - 1)) := by positivity
    have hpow2_pos : (0 : ℤ) < (2 : ℤ) ^ r := by positivity
    have hprod_pos : (0 : ℤ) < (Nat.factorial r : ℤ) * (2 : ℤ) ^ (r * (r - 1)) * (2 : ℤ) ^ r :=
      mul_pos (mul_pos hfac_pos hpow1_pos) hpow2_pos
    omega
  · have heval := hre_mulVec (D_r ^ (r + 1)) (tensorVec r (fun _ => v₀))
    change (D_r ^ (r + 1)) *ᵥ V = _ at heval
    rw [hre_pow, hre_D, htens_r1] at heval
    exact heval

/-! ## Phase 5, Section 3: Sharp Single-Dimension Threshold `n ≥ 2M + 1` IFF, Minimum `(2^M + 1)`-Point Query Panel & Concrete `ObeliskSearch` / `Cut.read_bit` Inhabitant -/

private lemma min'_pair_left {M : ℕ} (j₁ j₂ : Fin M) (hle : j₁ ≤ j₂) :
    ({j₁, j₂} : Finset (Fin M)).min' (Finset.insert_nonempty _ _) = j₁ := by
  refine le_antisymm (Finset.min'_le _ j₁ (Finset.mem_insert_self j₁ {j₂})) ?_
  refine Finset.le_min' _ _ _ fun k hk => ?_
  rcases Finset.mem_insert.mp hk with rfl | hk2
  · exact le_rfl
  · rw [Finset.mem_singleton.mp hk2]; exact hle

private lemma monOfSubset_singleton_offsets {M s : ℕ} (hs1 : 1 ≤ s) (hsM : s ≤ M) :
    (monOfSubset M {⟨M - s, by omega⟩} (Finset.singleton_nonempty _)).offsets = {0, s} := by
  dsimp [monOfSubset]
  rw [Finset.min'_singleton]
  dsimp
  rw [Finset.image_singleton, Nat.sub_self, show M - (M - s) = s by omega]
  exact Finset.pair_comm s 0

private lemma monOfSubset_pair_offsets {M s d : ℕ} (hd1 : 1 ≤ d) (hds : d < s) (hsM : s ≤ M) :
    (monOfSubset M {⟨M - s, by omega⟩, ⟨M - s + d, by omega⟩}
      (Finset.insert_nonempty _ _)).offsets = {0, d, s} := by
  let j₁ : Fin M := ⟨M - s, by omega⟩
  let j₂ : Fin M := ⟨M - s + d, by omega⟩
  have hle : j₁ ≤ j₂ := Fin.le_iff_val_le_val.mpr (by dsimp [j₁, j₂]; omega)
  have hne : j₁ ≠ j₂ := fun h => by
    have hv := congrArg Fin.val h; dsimp [j₁, j₂] at hv; omega
  dsimp [monOfSubset]
  rw [min'_pair_left j₁ j₂ hle]
  ext a
  simp only [Finset.mem_insert, Finset.mem_image, Finset.mem_singleton]
  have hsp : M - j₁.val = s := by dsimp [j₁]; omega
  have hd_sub : j₂.val - j₁.val = d := by dsimp [j₁, j₂]; omega
  rw [hsp]
  constructor
  · rintro (rfl | ⟨k, rfl | rfl, rfl⟩)
    · right; right; rfl
    · left; exact Nat.sub_self _
    · right; left; exact hd_sub
  · rintro (rfl | rfl | rfl)
    · right; exact ⟨j₁, Or.inl rfl, Nat.sub_self _⟩
    · right; exact ⟨j₂, Or.inr rfl, hd_sub⟩
    · left; rfl

/-- **Universal Single-Dimension Full-Walsh-Spectrum Collisions Below `2M + 1`
    (`obelisk_walsh_noninjective_le_2M`)**:
    For EVERY span bound `M ≥ 1` and EVERY dimension `1 ≤ n ≤ 2M`, there exist distinct canonical
    RS families `spec₁ ≠ spec₂ : FullCanonRSFamily M` with IDENTICAL full Walsh spectra
    `walshSpectrumSensor M n spec₁ = walshSpectrumSensor M n spec₂`. -/
theorem obelisk_walsh_noninjective_le_2M (M n : ℕ) (hM : 1 ≤ M)
    [NeZero n] (hn_le : n ≤ 2 * M) :
    ∃ spec₁ spec₂ : FullCanonRSFamily M,
      spec₁ ≠ spec₂ ∧ walshSpectrumSensor M n spec₁ = walshSpectrumSensor M n spec₂ := by
  have hn_pos : 1 ≤ n := Nat.one_le_iff_ne_zero.mpr (NeZero.ne n)
  by_cases heven : n % 2 = 0
  · -- Case B (`n = 2s` even, `1 ≤ s ≤ M`): half-period quadratic `(1, s + 1)_{2s} ≡ 0 (mod 2)`
    let s := n / 2
    have hns : n = 2 * s := by omega
    have hs1 : 1 ≤ s := by omega
    have hsM : s ≤ M := by omega
    let S_s : NonemptySub M := ⟨{⟨M - s, by omega⟩}, Finset.singleton_nonempty _⟩
    let spec₁ : FullCanonRSFamily M := (false, false, ∅)
    let spec₂ : FullCanonRSFamily M := (false, false, {S_s})
    have hne : spec₁ ≠ spec₂ := by
      intro h
      have hF : (∅ : Finset (NonemptySub M)) = {S_s} := congrArg (fun p => p.2.2) h
      exact Finset.singleton_ne_empty S_s hF.symm
    have hfn_eq : evalFullCanonRS M n spec₁ = evalFullCanonRS M n spec₂ := by
      funext x
      simp only [evalFullCanonRS, spec₁, spec₂, bitZ2, Bool.false_eq_true, ↓reduceIte,
        zero_add, Finset.sum_empty, Finset.sum_singleton]
      symm
      -- Pair `i : Fin n` into `k < s` and `k + s < 2s`
      let eSplit : Fin s ⊕ Fin s ≃ Fin n :=
        { toFun := fun p => match p with
            | Sum.inl k => ⟨k.val, by omega⟩
            | Sum.inr k => ⟨k.val + s, by omega⟩
          invFun := fun i =>
            if h : i.val < s then Sum.inl ⟨i.val, h⟩
            else Sum.inr ⟨i.val - s, by omega⟩
          left_inv := fun p => by
            cases p with
            | inl k => dsimp; simp [k.isLt]
            | inr k =>
              dsimp
              have hnlt : ¬ (k.val + s < s) := by omega
              simp only [hnlt, ↓reduceDIte]
              congr 1; apply Fin.ext; dsimp; omega
          right_inv := fun i => by
            dsimp
            by_cases h : i.val < s
            · simp [h]
            · simp only [h, ↓reduceDIte]; apply Fin.ext; dsimp; omega }
      rw [← Fintype.sum_equiv eSplit _ _ fun _ => rfl, Fintype.sum_sum_type, ← Finset.sum_add_distrib]
      refine Finset.sum_eq_zero fun k _ => ?_
      unfold evalMon
      have hoff : (monOfSubset M S_s.val S_s.property).offsets = {0, s} :=
        monOfSubset_singleton_offsets hs1 hsM
      rw [hoff, Finset.prod_pair (by omega : 0 ≠ s), Finset.prod_pair (by omega : 0 ≠ s)]
      dsimp [eSplit]
      have hbit_eq : ∀ (u v : ℕ) (hv : v < n), u % n = v →
          bitZ2 (x ⟨u % n, Nat.mod_lt _ (by omega)⟩) = bitZ2 (x ⟨v, hv⟩) := by
        intro u v _ huv; congr 2; exact Fin.ext huv
      have hb1 := hbit_eq (k.val + 0) k.val (by omega) (by rw [add_zero]; exact Nat.mod_eq_of_lt (by omega))
      have hb2 := hbit_eq (k.val + s) (k.val + s) (by omega) (Nat.mod_eq_of_lt (by omega))
      have hb4 := hbit_eq (k.val + s + s) k.val (by omega) (by
        rw [show k.val + s + s = k.val + n * 1 by omega, Nat.add_mul_mod_self_left,
          Nat.mod_eq_of_lt (by omega)])
      simp only [add_zero] at hb1
      rw [hb1, hb2, hb4, mul_comm (bitZ2 (x ⟨k.val + s, _⟩)), zmod2_add_self]
    exact ⟨spec₁, spec₂, hne, by unfold walshSpectrumSensor; rw [hfn_eq]⟩
  · -- `n` is odd (`n % 2 = 1`)
    by_cases hn1 : n = 1
    · -- Case A (`n = 1`): linear `(1)_1` collides with quadratic `(1, 2)_1` (`x₀ = x₀^2`)
      subst hn1
      let S₁ : NonemptySub M := ⟨{⟨M - 1, by omega⟩}, Finset.singleton_nonempty _⟩
      let spec₁ : FullCanonRSFamily M := (false, true, ∅)
      let spec₂ : FullCanonRSFamily M := (false, false, {S₁})
      have hne : spec₁ ≠ spec₂ := by
        intro h
        have hc : true = false := congrArg (fun p => p.2.1) h
        exact Bool.noConfusion hc
      have hfn_eq : evalFullCanonRS M 1 spec₁ = evalFullCanonRS M 1 spec₂ := by
        funext x
        simp only [evalFullCanonRS, spec₁, spec₂, bitZ2, Bool.false_eq_true, ↓reduceIte,
          zero_add, add_zero, Finset.sum_empty, Finset.sum_singleton, Fintype.sum_unique]
        unfold evalMon
        have hoff : (monOfSubset M S₁.val S₁.property).offsets = {0, 1} :=
          monOfSubset_singleton_offsets le_rfl hM
        rw [hoff, Finset.prod_pair (by decide : (0 : ℕ) ≠ 1)]
        have hf0 : (⟨((default : Fin 1).val + 0) % 1, Nat.mod_lt _ (by omega)⟩ : Fin 1) = default :=
          Subsingleton.elim _ _
        have hf1 : (⟨((default : Fin 1).val + 1) % 1, Nat.mod_lt _ (by omega)⟩ : Fin 1) = default :=
          Subsingleton.elim _ _
        rw [hf0, hf1]
        cases x default <;> decide
      exact ⟨spec₁, spec₂, hne, by unfold walshSpectrumSensor; rw [hfn_eq]⟩
    · by_cases hn3 : n = 3
      · -- Case C (`n = 3`, forcing `M ≥ 2`): `(1, 2)_3 ≡ (1, 3)_3`
        subst hn3
        have hM2 : 2 ≤ M := by omega
        let S₁ : NonemptySub M := ⟨{⟨M - 1, by omega⟩}, Finset.singleton_nonempty _⟩
        let S₂ : NonemptySub M := ⟨{⟨M - 2, by omega⟩}, Finset.singleton_nonempty _⟩
        let spec₁ : FullCanonRSFamily M := (false, false, {S₁})
        let spec₂ : FullCanonRSFamily M := (false, false, {S₂})
        have hSne : S₁ ≠ S₂ := by
          intro h
          have hmem : (⟨M - 1, by omega⟩ : Fin M) ∈ S₂.val := by
            rw [← congrArg Subtype.val h]; exact Finset.mem_singleton_self _
          have hv := congrArg Fin.val (Finset.mem_singleton.mp hmem)
          dsimp at hv; omega
        have hne : spec₁ ≠ spec₂ := fun h =>
          hSne (Finset.singleton_injective (congrArg (fun p => p.2.2) h))
        have hfn_eq : evalFullCanonRS M 3 spec₁ = evalFullCanonRS M 3 spec₂ := by
          funext x
          simp only [evalFullCanonRS, spec₁, spec₂, bitZ2, Bool.false_eq_true, ↓reduceIte,
            zero_add, Finset.sum_singleton]
          have hoff1 : (monOfSubset M S₁.val S₁.property).offsets = {0, 1} :=
            monOfSubset_singleton_offsets le_rfl (by omega)
          have hoff2 : (monOfSubset M S₂.val S₂.property).offsets = {0, 2} :=
            monOfSubset_singleton_offsets (by omega) hM2
          refine Fintype.sum_equiv (rotFinEquiv 3 1) _ _ fun i => ?_
          unfold evalMon
          rw [hoff1, hoff2, Finset.prod_pair (by decide : (0 : ℕ) ≠ 2),
            Finset.prod_pair (by decide : (0 : ℕ) ≠ 1)]
          fin_cases i <;> simp [rotFinEquiv, mul_comm]
        exact ⟨spec₁, spec₂, hne, by unfold walshSpectrumSensor; rw [hfn_eq]⟩
      · -- Case D (`n = 2s - 1` odd with `3 ≤ s ≤ M`): `(1, 2, s + 1)_{2s-1} ≡ (1, s, s + 1)_{2s-1}`
        let s := (n + 1) / 2
        have hns : n = 2 * s - 1 := by omega
        have hs3 : 3 ≤ s := by omega
        have hsM : s ≤ M := by omega
        let S₁ : NonemptySub M :=
          ⟨{⟨M - s, by omega⟩, ⟨M - s + 1, by omega⟩}, Finset.insert_nonempty _ _⟩
        let S₂' : NonemptySub M :=
          ⟨{⟨M - s, by omega⟩, ⟨M - s + (s - 1), by omega⟩}, Finset.insert_nonempty _ _⟩
        have hSne : S₁ ≠ S₂' := by
          intro h
          have hmem : (⟨M - s + (s - 1), by omega⟩ : Fin M) ∈ S₁.val := by
            rw [congrArg Subtype.val h]
            exact Finset.mem_insert_of_mem (Finset.mem_singleton_self _)
          rcases Finset.mem_insert.mp hmem with h1 | h2
          · have hv := congrArg Fin.val h1; dsimp at hv; omega
          · have hv := congrArg Fin.val (Finset.mem_singleton.mp h2); dsimp at hv; omega
        let spec₁ : FullCanonRSFamily M := (false, false, {S₁})
        let spec₂ : FullCanonRSFamily M := (false, false, {S₂'})
        have hne : spec₁ ≠ spec₂ := fun h =>
          hSne (Finset.singleton_injective (congrArg (fun p => p.2.2) h))
        have hfn_eq : evalFullCanonRS M n spec₁ = evalFullCanonRS M n spec₂ := by
          funext x
          simp only [evalFullCanonRS, spec₁, spec₂, bitZ2, Bool.false_eq_true, ↓reduceIte,
            zero_add, Finset.sum_singleton]
          have hoff1 : (monOfSubset M S₁.val S₁.property).offsets = {0, 1, s} :=
            monOfSubset_pair_offsets le_rfl (by omega) hsM
          have hoff2 : (monOfSubset M S₂'.val S₂'.property).offsets = {0, s - 1, s} :=
            monOfSubset_pair_offsets (by omega) (by omega) hsM
          refine Fintype.sum_equiv (rotFinEquiv n s) _ _ fun i => ?_
          unfold evalMon
          rw [hoff1, hoff2]
          have h0_not_1s : (0 : ℕ) ∉ ({1, s} : Finset ℕ) := by simp; omega
          have h0_not_s1s : (0 : ℕ) ∉ ({s - 1, s} : Finset ℕ) := by simp; omega
          rw [Finset.prod_insert h0_not_s1s, Finset.prod_pair (by omega : s - 1 ≠ s),
            Finset.prod_insert h0_not_1s, Finset.prod_pair (by omega : 1 ≠ s)]
          have hbit_congr : ∀ {j₁ j₂ : Fin n}, j₁.val = j₂.val → bitZ2 (x j₁) = bitZ2 (x j₂) :=
            fun h => by congr 2; exact Fin.ext h
          have hb0 : bitZ2 (x ⟨((rotFinEquiv n s i).val + 0) % n, Nat.mod_lt _ (NeZero.pos n)⟩) =
              bitZ2 (x ⟨(i.val + s) % n, Nat.mod_lt _ (NeZero.pos n)⟩) :=
            hbit_congr (by dsimp [rotFinEquiv]; exact Nat.mod_mod _ _)
          have hb1 : bitZ2 (x ⟨((rotFinEquiv n s i).val + (s - 1)) % n, Nat.mod_lt _ (NeZero.pos n)⟩) =
              bitZ2 (x ⟨(i.val + 0) % n, Nat.mod_lt _ (NeZero.pos n)⟩) :=
            hbit_congr (by
              dsimp [rotFinEquiv]
              rw [Nat.mod_add_mod, show i.val + s + (s - 1) = i.val + n * 1 by omega,
                Nat.add_mul_mod_self_left])
          have hb2 : bitZ2 (x ⟨((rotFinEquiv n s i).val + s) % n, Nat.mod_lt _ (NeZero.pos n)⟩) =
              bitZ2 (x ⟨(i.val + 1) % n, Nat.mod_lt _ (NeZero.pos n)⟩) :=
            hbit_congr (by
              dsimp [rotFinEquiv]
              rw [Nat.mod_add_mod, show i.val + s + s = (i.val + 1) + n * 1 by omega,
                Nat.add_mul_mod_self_left])
          rw [hb0, hb1, hb2]
          ring
        exact ⟨spec₁, spec₂, hne, by unfold walshSpectrumSensor; rw [hfn_eq]⟩

/-- Canonical `(2^M + 1)`-element probe-point index type (`0^n`, `e_0`, and `x^{(S)}` for
    nonempty `S ⊆ Fin M`). -/
abbrev CanonProbeIdx (M : ℕ) := Bool ⊕ NonemptySub M

/-- Canonical zero-wraparound probe point `x_q ∈ {0, 1}^n` for `q : CanonProbeIdx M`. -/
def canonProbePoint (M n : ℕ) (q : CanonProbeIdx M) : Fin n → Bool :=
  match q with
  | Sum.inl false => fun _ => false
  | Sum.inl true  => fun j => decide (j.val = 0)
  | Sum.inr S     => fun j => decide (j.val ∈ (monOfSubset M S.val S.property).offsets)

/-- Single-bit point-evaluation panel sensor `FullCanonRSFamily M → (CanonProbeIdx M → Bool)`
    consisting of `2^M + 1` binary truth-table evaluations at dimension `n`. -/
def canonPointPanelSensor (M n : ℕ) [NeZero n] (spec : FullCanonRSFamily M) :
    CanonProbeIdx M → Bool :=
  fun q => decide (evalFullCanonRS M n spec (canonProbePoint M n q) = 1)

private lemma card_canonProbeIdx (M : ℕ) :
    Fintype.card (CanonProbeIdx M) = 2 ^ M + 1 := by
  classical
  rw [Fintype.card_sum, Fintype.card_bool]
  have hpart := Finset.sum_filter_add_sum_filter_not
    (Finset.univ : Finset (Finset (Fin M))) Finset.Nonempty (fun _ => (1 : ℕ))
  simp only [Finset.sum_const, smul_eq_mul, mul_one] at hpart
  have hneg : (Finset.univ : Finset (Finset (Fin M))).filter (fun S => ¬ S.Nonempty) = {∅} := by
    ext S; simp [Finset.not_nonempty_iff_eq_empty]
  rw [hneg, Finset.card_singleton, Finset.card_univ, Fintype.card_finset, Fintype.card_fin] at hpart
  have hsub : Fintype.card (NonemptySub M) =
      ((Finset.univ : Finset (Finset (Fin M))).filter Finset.Nonempty).card :=
    Fintype.card_subtype _
  rw [← hsub] at hpart
  have hpow_pos : 1 ≤ 2 ^ M := Nat.one_le_two_pow
  omega

private lemma card_fullCanonRSFamily (M : ℕ) :
    Fintype.card (FullCanonRSFamily M) = 2 ^ (2 ^ M + 1) := by
  have hz2 : Fintype.card (ZMod 2) = 2 := by decide
  have hcan : Fintype.card (CanonRSFamily M) = 2 ^ (2 ^ M) := by
    rw [Fintype.card_congr (canonRSFamilyEquivParity M), Fintype.card_fun,
      hz2, Fintype.card_fun, Fintype.card_fin, Fintype.card_bool]
  change Fintype.card (Bool × CanonRSFamily M) = _
  rw [Fintype.card_prod, Fintype.card_bool, hcan, pow_succ']

private lemma canonPointPanelSensor_injective (M n : ℕ) [NeZero n] (hn : 2 * M + 1 ≤ n) :
    Function.Injective (canonPointPanelSensor M n) := by
  rintro ⟨c₀, c₁, F₁⟩ ⟨c₀', c₁', F₂⟩ hpanel
  have heval_eq : ∀ q : CanonProbeIdx M,
      evalFullCanonRS M n (c₀, c₁, F₁) (canonProbePoint M n q) =
      evalFullCanonRS M n (c₀', c₁', F₂) (canonProbePoint M n q) := by
    intro q
    have hq := congrFun hpanel q
    dsimp [canonPointPanelSensor] at hq
    rcases zmod2_eq_zero_or_one (evalFullCanonRS M n (c₀, c₁, F₁) (canonProbePoint M n q)) with h1 | h1 <;>
      rcases zmod2_eq_zero_or_one (evalFullCanonRS M n (c₀', c₁', F₂) (canonProbePoint M n q)) with h2 | h2
    · rw [h1, h2]
    · rw [h1, h2] at hq; exact absurd hq (by decide)
    · rw [h1, h2] at hq; exact absurd hq (by decide)
    · rw [h1, h2]
  -- Step 1: `q = Sum.inl false` (`0^n`) forces `c₀ = c₀'`
  have hmon_zero : ∀ (S : NonemptySub M) (i : Fin n),
      evalMon (monOfSubset M S.val S.property) n (fun _ => false) i = 0 := by
    intro S i
    exact Finset.prod_eq_zero (monOfSubset M S.val S.property).zero_mem (by simp [bitZ2])
  have hc₀ : c₀ = c₀' := by
    have h0 := heval_eq (Sum.inl false)
    dsimp [canonProbePoint] at h0
    simp only [evalFullCanonRS, bitZ2, Bool.false_eq_true, ↓reduceIte, Finset.sum_const_zero,
      ite_self, add_zero, hmon_zero] at h0
    cases c₀ <;> cases c₀'
    · rfl
    · exact absurd h0 (by decide : (0 : ZMod 2) ≠ 1)
    · exact absurd h0 (by decide : (1 : ZMod 2) ≠ 0)
    · rfl
  subst hc₀
  -- Step 2: `q = Sum.inl true` (`e_0`) forces `c₁ = c₁'`
  let e0 : Fin n → Bool := fun j => decide (j.val = 0)
  have hmon_e0 : ∀ (S : NonemptySub M) (i : Fin n),
      evalMon (monOfSubset M S.val S.property) n e0 i = 0 := by
    intro S i
    let mon := monOfSubset M S.val S.property
    have hsp_pos : 1 ≤ mon.span := mon.span_pos
    have hsp_le : mon.span ≤ M := monOfSubset_span_le M S.val S.property
    by_cases hi0 : i.val = 0
    · refine Finset.prod_eq_zero mon.span_mem ?_
      have hmod : (i.val + mon.span) % n = mon.span := by
        rw [hi0, zero_add, Nat.mod_eq_of_lt (by omega)]
      simp [e0, hmod, show mon.span ≠ 0 by omega, bitZ2]
    · refine Finset.prod_eq_zero mon.zero_mem ?_
      change bitZ2 (decide (i.val % n = 0)) = 0
      rw [Nat.mod_eq_of_lt i.isLt, decide_eq_false hi0]
      rfl
  have hlin_e0 : (∑ i : Fin n, bitZ2 (e0 i)) = 1 := by
    rw [Finset.sum_eq_single ⟨0, by omega⟩]
    · simp [e0, bitZ2]
    · intro i _ hne
      have hv : i.val ≠ 0 := fun h => hne (Fin.ext h)
      simp only [e0, hv, decide_false, bitZ2, Bool.false_eq_true, ↓reduceIte]
    · intro h; exact absurd (Finset.mem_univ _) h
  have hc₁ : c₁ = c₁' := by
    have h1 := heval_eq (Sum.inl true)
    change evalFullCanonRS M n (c₀, c₁, F₁) e0 = evalFullCanonRS M n (c₀, c₁', F₂) e0 at h1
    simp only [evalFullCanonRS, hmon_e0, Finset.sum_const_zero, add_zero, hlin_e0] at h1
    have h1' := add_left_cancel h1
    cases c₁ <;> cases c₁'
    · rfl
    · exact absurd h1' (by decide : (0 : ZMod 2) ≠ 1)
    · exact absurd h1' (by decide : (1 : ZMod 2) ≠ 0)
    · rfl
  subst hc₁
  -- Step 3: `q = Sum.inr S₀` for minimum-degree `S₀ ∈ symmDiff F₁ F₂` forces `F₁ = F₂`
  suffices hF : F₁ = F₂ by rw [hF]
  by_contra hFne
  let D := symmDiff F₁ F₂
  have hD_ne : D.Nonempty := by
    rw [Finset.nonempty_iff_ne_empty]
    intro hempty
    exact hFne (symmDiff_eq_bot.mp hempty)
  obtain ⟨S₀, hS₀_mem, hS₀_min⟩ :=
    Finset.exists_min_image D (fun S : NonemptySub M => (monOfSubset M S.val S.property).offsets.card) hD_ne
  let mon₀ := monOfSubset M S₀.val S₀.property
  let x₀ : Fin n → Bool := fun j => decide (j.val ∈ mon₀.offsets)
  have hiso : ∀ (S : NonemptySub M) (i : Fin n),
      mon₀.offsets.card ≤ (monOfSubset M S.val S.property).offsets.card →
      evalMon (monOfSubset M S.val S.property) n x₀ i =
        if S = S₀ ∧ i.val = 0 then 1 else 0 := by
    intro S i hcard_ge
    let mon := monOfSubset M S.val S.property
    have hsp_le : mon.span ≤ M := monOfSubset_span_le M S.val S.property
    have hsp0_le : mon₀.span ≤ M := monOfSubset_span_le M S₀.val S₀.property
    by_cases hhit : S = S₀ ∧ i.val = 0
    · rcases hhit with ⟨rfl, hi0⟩
      simp only [hi0, and_self, ↓reduceIte]
      unfold evalMon
      rw [zmod2_prod_eq_one_iff]
      intro a ha
      have ha0 : a ∈ mon₀.offsets := ha
      have ha_le : a ≤ M := (mon₀.le_span a ha0).trans hsp0_le
      have hmod : (i.val + a) % n = a := by rw [hi0, zero_add, Nat.mod_eq_of_lt (by omega)]
      change bitZ2 (decide ((i.val + a) % n ∈ mon₀.offsets)) = 1
      rw [hmod, decide_eq_true ha0]
      rfl
    · simp only [hhit, ↓reduceIte]
      rcases zmod2_eq_zero_or_one (evalMon mon n x₀ i) with h0 | h1
      · exact h0
      · exfalso
        have hall := (zmod2_prod_eq_one_iff mon.offsets _).mp h1
        have hi_in : i.val ∈ mon₀.offsets := by
          have h0 : bitZ2 (decide (i.val % n ∈ mon₀.offsets)) = 1 := hall 0 mon.zero_mem
          rw [Nat.mod_eq_of_lt i.isLt] at h0
          by_contra hnot
          rw [decide_eq_false hnot] at h0
          exact absurd h0 (by decide)
        have hi_le : i.val ≤ M := (mon₀.le_span i.val hi_in).trans hsp0_le
        have hsub : mon.offsets.image (fun a => i.val + a) ⊆ mon₀.offsets := by
          intro b hb
          obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hb
          have ha_le : a ≤ M := (mon.le_span a ha).trans hsp_le
          have hbit := hall a ha
          have hmod : (i.val + a) % n = i.val + a := Nat.mod_eq_of_lt (by omega)
          by_contra hnot
          simp [x₀, hmod, hnot, bitZ2] at hbit
        have hinj_add : Set.InjOn (fun a => i.val + a) (mon.offsets : Set ℕ) :=
          fun a₁ _ a₂ _ h => Nat.add_left_cancel h
        have himg_card : (mon.offsets.image (fun a => i.val + a)).card = mon.offsets.card :=
          Finset.card_image_of_injOn hinj_add
        have himg_eq : mon.offsets.image (fun a => i.val + a) = mon₀.offsets :=
          Finset.eq_of_subset_of_card_le hsub (by rw [himg_card]; exact hcard_ge)
        have h0_mem : 0 ∈ mon.offsets.image (fun a => i.val + a) := by
          rw [himg_eq]; exact mon₀.zero_mem
        obtain ⟨a₀, _, ha₀⟩ := Finset.mem_image.mp h0_mem
        have hi0 : i.val = 0 := by omega
        have hoff_eq : mon.offsets = mon₀.offsets := by
          rw [← himg_eq, hi0]; simp
        have hSeq : S = S₀ := monOfSubset_offsets_inj M hoff_eq
        exact hhit ⟨hSeq, hi0⟩
  have hsum_eq :
      (∑ S ∈ F₁, ∑ i : Fin n, evalMon (monOfSubset M S.val S.property) n x₀ i) =
      (∑ S ∈ F₂, ∑ i : Fin n, evalMon (monOfSubset M S.val S.property) n x₀ i) := by
    have hx0 := heval_eq (Sum.inr S₀)
    change evalFullCanonRS M n (c₀, c₁, F₁) x₀ = evalFullCanonRS M n (c₀, c₁, F₂) x₀ at hx0
    unfold evalFullCanonRS at hx0
    exact add_left_cancel hx0
  have hsymm_sum : ∀ g : NonemptySub M → ZMod 2,
      (∑ S ∈ F₁, g S) + (∑ S ∈ F₂, g S) = ∑ S ∈ D, g S := by
    intro g
    have h1 : F₁ = (F₁ \ F₂) ∪ (F₁ ∩ F₂) := (Finset.sdiff_union_inter F₁ F₂).symm
    have h2 : F₂ = (F₂ \ F₁) ∪ (F₁ ∩ F₂) := by
      rw [Finset.inter_comm]; exact (Finset.sdiff_union_inter F₂ F₁).symm
    have hd1 : Disjoint (F₁ \ F₂) (F₁ ∩ F₂) := Finset.disjoint_sdiff_inter F₁ F₂
    have hd2 : Disjoint (F₂ \ F₁) (F₁ ∩ F₂) := by
      rw [Finset.inter_comm]; exact Finset.disjoint_sdiff_inter F₂ F₁
    have hD_def : D = (F₁ \ F₂) ∪ (F₂ \ F₁) := Finset.symmDiff_def F₁ F₂
    have hdD : Disjoint (F₁ \ F₂) (F₂ \ F₁) :=
      Finset.disjoint_left.mpr fun x hx1 hx2 => (Finset.mem_sdiff.mp hx1).2 (Finset.mem_sdiff.mp hx2).1
    calc
      (∑ S ∈ F₁, g S) + (∑ S ∈ F₂, g S)
        = ((∑ S ∈ F₁ \ F₂, g S) + (∑ S ∈ F₁ ∩ F₂, g S)) +
          ((∑ S ∈ F₂ \ F₁, g S) + (∑ S ∈ F₁ ∩ F₂, g S)) := by
            rw [← Finset.sum_union hd1, ← h1, ← Finset.sum_union hd2, ← h2]
      _ = (∑ S ∈ F₁ \ F₂, g S) + (∑ S ∈ F₂ \ F₁, g S) +
          ((∑ S ∈ F₁ ∩ F₂, g S) + (∑ S ∈ F₁ ∩ F₂, g S)) := by ring
      _ = ∑ S ∈ D, g S := by
            rw [zmod2_add_self, add_zero, ← Finset.sum_union hdD, ← hD_def]
  have hD_zero : (∑ S ∈ D, ∑ i : Fin n, evalMon (monOfSubset M S.val S.property) n x₀ i) = 0 := by
    rw [← hsymm_sum, hsum_eq, zmod2_add_self]
  have hD_one : (∑ S ∈ D, ∑ i : Fin n, evalMon (monOfSubset M S.val S.property) n x₀ i) = 1 := by
    rw [Finset.sum_eq_single S₀]
    · rw [Finset.sum_eq_single ⟨0, by omega⟩]
      · rw [hiso S₀ ⟨0, by omega⟩ le_rfl]; simp
      · intro i _ hne
        have hv : i.val ≠ 0 := fun h => hne (Fin.ext h)
        rw [hiso S₀ i le_rfl]; simp [hv]
      · intro h; exact absurd (Finset.mem_univ _) h
    · intro S hSD hSne
      refine Finset.sum_eq_zero fun i _ => ?_
      rw [hiso S i (hS₀_min S hSD)]
      simp [hSne]
    · intro h; exact absurd hS₀_mem h
  rw [hD_one] at hD_zero
  exact absurd hD_zero (by decide)

/-- **Sharp Universal Single-Dimension Recovery Equivalence (`obelisk_single_dim_recovery_iff_ge_2M_plus_1`)**:
    For EVERY span bound `M ≥ 1` and EVERY dimension `n ≥ 1`, the full Walsh spectrum
    `walshSpectrumSensor M n` admits a decoder recovering `FullCanonRSFamily M`
    (`Obelisk.recovery_iff_constant_on_fibres`) **if and only if `2M + 1 ≤ n`**. -/
theorem obelisk_single_dim_recovery_iff_ge_2M_plus_1 (M n : ℕ) (hM : 1 ≤ M) [NeZero n] :
    (∃ decode : {y // ∃ spec, walshSpectrumSensor M n spec = y} → FullCanonRSFamily M,
      ∀ spec, decode ⟨walshSpectrumSensor M n spec, spec, rfl⟩ = spec) ↔
    2 * M + 1 ≤ n := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro hinj
    by_contra hlt
    have hle : n ≤ 2 * M := by omega
    obtain ⟨spec₁, spec₂, hne, heq⟩ := obelisk_walsh_noninjective_le_2M M n hM hle
    exact hne (hinj spec₁ spec₂ heq)
  · intro hge spec₁ spec₂ hwalsh
    have hfn : evalFullCanonRS M n spec₁ = evalFullCanonRS M n spec₂ := walsh_injective hwalsh
    have hpan : canonPointPanelSensor M n spec₁ = canonPointPanelSensor M n spec₂ := by
      funext q; unfold canonPointPanelSensor; rw [hfn]
    exact canonPointPanelSensor_injective M n hge hpan

/-- **Sharp `(2^M + 1)`-Point Zero-Wraparound Query Panel & Matching Information-Theoretic Lower Bound
    (`obelisk_min_point_panel_sharp`)**:
    For EVERY `M ≥ 0`:
    1. `Fintype.card (CanonProbeIdx M) = 2^M + 1`;
    2. At EVERY dimension `n ≥ 2M + 1`, the `(2^M + 1)`-point binary evaluation panel
       `canonPointPanelSensor M n` is injective and admits an exact `Obelisk.recovery` decoder;
    3. Every injective binary query panel `FullCanonRSFamily M → (Q → Bool)` on any finite query
       set `Q` satisfies `2^M + 1 ≤ Fintype.card Q`. -/
theorem obelisk_min_point_panel_sharp (M : ℕ) :
    Fintype.card (CanonProbeIdx M) = 2 ^ M + 1 ∧
    (∀ (n : ℕ) [NeZero n], 2 * M + 1 ≤ n →
      Function.Injective (canonPointPanelSensor M n) ∧
      (∃ decode : {y // ∃ spec, canonPointPanelSensor M n spec = y} → FullCanonRSFamily M,
        ∀ spec, decode ⟨canonPointPanelSensor M n spec, spec, rfl⟩ = spec)) ∧
    (∀ (Q : Type) [Fintype Q] (sensor : FullCanonRSFamily M → (Q → Bool)),
      Function.Injective sensor → 2 ^ M + 1 ≤ Fintype.card Q) := by
  refine ⟨card_canonProbeIdx M, ?_, ?_⟩
  · intro n _ hn
    have hinj := canonPointPanelSensor_injective M n hn
    refine ⟨hinj, ?_⟩
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro s₁ s₂ h; exact hinj h
  · intro Q _ sensor hinj
    classical
    have hcard_le := Fintype.card_le_of_injective sensor hinj
    rw [card_fullCanonRSFamily M, Fintype.card_fun, Fintype.card_bool] at hcard_le
    exact (Nat.pow_le_pow_iff_right (by omega : 1 < 2)).mp hcard_le

/-- Canonical `(2^M + 1)`-bit predicate representation of `spec : FullCanonRSFamily M` on
    `CanonProbeIdx M`. -/
def specBits (M : ℕ) (spec : FullCanonRSFamily M) : CanonProbeIdx M → Prop :=
  fun q => match q with
  | Sum.inl false => spec.1 = true
  | Sum.inl true  => spec.2.1 = true
  | Sum.inr S     => S ∈ spec.2.2

/-- **Concrete Inhabitant of `ObeliskSearch` (`memory_iff`, `recovery_memory`,
    `independent_lower_bound`) and `Cut.read_bit` on `CanonProbeIdx M`
    (`obelisk_continuations_and_cut_inhabitant`)**:
    Instantiates the parametric continuation-memory and crossing-cut theorems from
    `Obelisk.Readings.Continuations` directly on the `(2^M + 1)`-coordinate canonical RS
    parameter index `CanonProbeIdx M` and `FullCanonRSFamily M`. -/
theorem obelisk_continuations_and_cut_inhabitant (M : ℕ) :
    let E_M : CanonProbeIdx M → (CanonProbeIdx M × Bool) → Prop := ObeliskSearch.pairs
    let V_M := Bool × CanonProbeIdx M
    let before_M : V_M → Prop := fun v => v.1 = false
    let L_M : CanonProbeIdx M → V_M := fun i => (false, i)
    let R_M : CanonProbeIdx M → V_M := fun i => (true, i)
    let A_M : V_M → V_M → Prop := fun x y =>
      (∃ i, x = L_M i ∧ y = R_M i) ∨ (∃ i, x = R_M i ∧ y = L_M i)
    ObeliskSearch.Irredundant E_M ∧
    (∀ s t : (CanonProbeIdx M × Bool) → Prop,
      ObeliskSearch.SameFuture E_M s t ↔
        ∀ i : CanonProbeIdx M, ObeliskSearch.Hit (E_M i) s ↔ ObeliskSearch.Hit (E_M i) t) ∧
    (∀ {Rec : Type} (read : ((CanonProbeIdx M × Bool) → Prop) → Rec),
      (∃ decode : {r // ∃ s, read s = r} → (((CanonProbeIdx M × Bool) → Prop) → Prop),
        ∀ s, decode ⟨read s, s, rfl⟩ = fun u => ObeliskSearch.Success E_M (ObeliskSearch.Join s u)) ↔
      (∀ s t, read s = read t →
        ∀ i : CanonProbeIdx M, ObeliskSearch.Hit (E_M i) s ↔ ObeliskSearch.Hit (E_M i) t)) ∧
    (∀ {Rec : Type} (record : ((CanonProbeIdx M × Bool) → Prop) → Rec),
      (∀ s t, record s = record t → ObeliskSearch.SameFuture E_M s t) →
      ∀ spec₁ spec₂ : FullCanonRSFamily M,
        record (ObeliskSearch.select (specBits M spec₁)) =
          record (ObeliskSearch.select (specBits M spec₂)) →
        spec₁ = spec₂) ∧
    (∀ (spec : FullCanonRSFamily M) (j : CanonProbeIdx M),
      Cut.Covers A_M
        (fun x => Cut.past before_M L_M (specBits M spec) x ∨ Cut.test before_M R_M j x) ↔
      specBits M spec j) := by
  intro E_M V_M before_M L_M R_M A_M
  have hirr : ObeliskSearch.Irredundant E_M := by
    intro i j hne
    exact ⟨(j, true), rfl, fun h => hne h.symm⟩
  refine ⟨hirr, fun s t => ObeliskSearch.memory_iff hirr s t,
    fun read => ObeliskSearch.recovery_memory hirr read, ?_, ?_⟩
  · intro Rec record hvalid spec₁ spec₂ heq
    have hbits := ObeliskSearch.independent_lower_bound record hvalid
      (specBits M spec₁) (specBits M spec₂) heq
    rcases spec₁ with ⟨c₀, c₁, F₁⟩
    rcases spec₂ with ⟨c₀', c₁', F₂⟩
    have hc₀ : c₀ = c₀' := Bool.eq_iff_iff.mpr (hbits (Sum.inl false))
    have hc₁ : c₁ = c₁' := Bool.eq_iff_iff.mpr (hbits (Sum.inl true))
    have hF : F₁ = F₂ := Finset.ext fun S => hbits (Sum.inr S)
    rw [hc₀, hc₁, hF]
  · intro spec j
    refine Cut.read_bit A_M before_M L_M R_M ?_ ?_ ?_ ?_ ?_ ?_ (specBits M spec) j
    · intro x y hxy
      rcases hxy with ⟨i, hx, hy⟩ | ⟨i, hx, hy⟩
      · exact Or.inr ⟨i, hy, hx⟩
      · exact Or.inl ⟨i, hy, hx⟩
    · intro x hxx
      rcases hxx with ⟨i, hx1, hx2⟩ | ⟨i, hx1, hx2⟩
      · have h := congrArg Prod.fst (hx1.symm.trans hx2)
        exact Bool.false_ne_true h
      · have h := congrArg Prod.fst (hx1.symm.trans hx2)
        exact Bool.false_ne_true h.symm
    · intro _; rfl
    · intro _ h; exact Bool.false_ne_true h.symm
    · intro i₁ i₂ h
      rcases h with ⟨k, _, h2⟩ | ⟨k, h1, _⟩
      · exact Bool.false_ne_true (congrArg Prod.fst h2)
      · exact Bool.false_ne_true (congrArg Prod.fst h1)
    · intro i₁ i₂
      constructor
      · intro h
        rcases h with ⟨k, h1, h2⟩ | ⟨k, h1, _⟩
        · exact (Prod.mk.inj h1).2.trans (Prod.mk.inj h2).2.symm
        · exact absurd (congrArg Prod.fst h1) Bool.false_ne_true
      · rintro rfl
        exact Or.inl ⟨i₁, rfl, rfl⟩

/-! ## Phase 5, Section 4: Period-`≤ 6` Chiral Blindness of `Pair 5` (`P*(4) > 6`), Period-7 Repair (`P*(4) = 7`), and Universal Run-Boundary Cancellation (`P*(M) ≥ M + 3`) -/

def mon1345 : Monomial where
  offsets := {0, 2, 3, 4}
  span := 4
  zero_mem := by decide
  span_mem := by decide
  span_pos := by omega
  le_span := by intro a ha; fin_cases ha <;> omega

def famPair5A : Fin 2 → Monomial := ![mon123, mon1345]
def famPair5B : Fin 2 → Monomial := ![mon123, mon1235]

private def prefixWord {n : ℕ} (w : Fin n → Bool) (l : ℕ) (hl : l ≤ n) : Fin l → Bool :=
  fun i => w ⟨i.val, Nat.lt_of_lt_of_le i.isLt hl⟩

private lemma periodicStepMatrix_prefix_congr {μ : ℕ} (M : ℕ) (mons : Fin μ → Monomial)
    (c₁ : Bool) {n : ℕ} (w : Fin n → Bool) {l₁ l₂ : ℕ} (heq : l₁ = l₂)
    (h₁ : l₁ ≤ n) (h₂ : l₂ ≤ n) :
    periodicStepMatrix M mons c₁ (prefixWord w l₁ h₁) =
      periodicStepMatrix M mons c₁ (prefixWord w l₂ h₂) := by
  subst heq; rfl

private lemma periodicStepMatrix_tileWord_eq_pow {μ : ℕ} (M : ℕ) (mons : Fin μ → Monomial)
    (c₁ : Bool) {p : ℕ} [NeZero p] (u : Fin p → Bool) (m : ℕ) :
    periodicStepMatrix M mons c₁ (tileWord m u) = (periodicStepMatrix M mons c₁ u) ^ m := by
  have hp : 0 < p := NeZero.pos p
  -- Prefix step on `tileWord m u` across one period `p * k .. p * k + r` (`r ≤ p`)
  have hchunk : ∀ (k : ℕ) (hk : k < m) (r : ℕ) (hr : r ≤ p),
      periodicStepMatrix M mons c₁
        (prefixWord (tileWord m u) (p * k + r)
          (by have : p * k + p ≤ p * m := by
                calc p * k + p = p * (k + 1) := (Nat.mul_succ p k).symm
                     _ ≤ p * m := Nat.mul_le_mul_left p hk
              omega)) =
      periodicStepMatrix M mons c₁
        (prefixWord (tileWord m u) (p * k)
          (Nat.mul_le_mul_left p (le_of_lt hk))) *
      periodicStepMatrix M mons c₁ (prefixWord u r hr) := by
    intro k hk r
    induction r with
    | zero =>
      intro hr
      have h0 : periodicStepMatrix M mons c₁ (prefixWord u 0 hr) = 1 := rfl
      rw [h0, Matrix.mul_one]
      exact periodicStepMatrix_prefix_congr M mons c₁ (tileWord m u) (Nat.add_zero (p * k)) _ _
    | succ r ih =>
      intro hr
      have hlt : p * k + (r + 1) ≤ p * m := by
        have : p * k + p ≤ p * m := by
          calc p * k + p = p * (k + 1) := (Nat.mul_succ p k).symm
               _ ≤ p * m := Nat.mul_le_mul_left p hk
        omega
      have hinit_tile : Fin.init (prefixWord (tileWord m u) (p * k + (r + 1)) hlt) =
          prefixWord (tileWord m u) (p * k + r) (by omega) := rfl
      have hinit_u : Fin.init (prefixWord u (r + 1) hr) = prefixWord u r (by omega) := rfl
      have hlast_eq :
          prefixWord (tileWord m u) (p * k + (r + 1)) hlt (Fin.last (p * k + r)) =
          prefixWord u (r + 1) hr (Fin.last r) := by
        dsimp [prefixWord, tileWord, Fin.last]
        congr 1; apply Fin.ext; dsimp
        rw [Nat.add_comm (p * k) r, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hr]
      have hstep_l : periodicStepMatrix M mons c₁
          (prefixWord (tileWord m u) (p * k + (r + 1)) hlt) =
          periodicStepMatrix M mons c₁ (prefixWord (tileWord m u) (p * k + r) (by omega)) *
            genDeBruijnMatrix M mons (xor c₁ (prefixWord (tileWord m u) (p * k + (r + 1)) hlt (Fin.last (p * k + r)))) := rfl
      have hstep_u : periodicStepMatrix M mons c₁ (prefixWord u (r + 1) hr) =
          periodicStepMatrix M mons c₁ (prefixWord u r (by omega)) *
            genDeBruijnMatrix M mons (xor c₁ (prefixWord u (r + 1) hr (Fin.last r))) := rfl
      rw [hstep_l, hstep_u, hlast_eq, ih (by omega), Matrix.mul_assoc]
  -- Induct on `k ≤ m` for `prefixWord (tileWord m u) (p * k)`
  have hblocks : ∀ (k : ℕ) (hk : k ≤ m),
      periodicStepMatrix M mons c₁
        (prefixWord (tileWord m u) (p * k) (Nat.mul_le_mul_left p hk)) =
      (periodicStepMatrix M mons c₁ u) ^ k := by
    intro k
    induction k with
    | zero =>
      intro hk
      have h0 : periodicStepMatrix M mons c₁
          (prefixWord (tileWord m u) 0 (Nat.zero_le _)) = 1 := rfl
      rw [periodicStepMatrix_prefix_congr M mons c₁ (tileWord m u) (Nat.mul_zero p)
        (Nat.mul_le_mul_left p hk) (Nat.zero_le _), h0, pow_zero]
    | succ k ih =>
      intro hk
      have hlt_pkp : p * k + p ≤ p * m := by
        calc p * k + p = p * (k + 1) := (Nat.mul_succ p k).symm
             _ ≤ p * m := Nat.mul_le_mul_left p hk
      have hc := hchunk k hk p le_rfl
      have hpu : prefixWord u p le_rfl = u := rfl
      rw [hpu] at hc
      rw [periodicStepMatrix_prefix_congr M mons c₁ (tileWord m u) (Nat.mul_succ p k)
        (Nat.mul_le_mul_left p hk) hlt_pkp, hc, ih (le_of_lt hk), pow_succ]
  have hall := hblocks m le_rfl
  have hfull : prefixWord (tileWord m u) (p * m) le_rfl = tileWord m u := rfl
  rwa [hfull] at hall

private lemma tileWord_rotWord_comm {p : ℕ} [NeZero p] (m s : ℕ) [NeZero m]
    (u : Fin p → Bool) :
    haveI : NeZero (p * m) := ⟨Nat.mul_ne_zero (NeZero.ne p) (NeZero.ne m)⟩
    tileWord m (rotWord s u) = rotWord s (tileWord m u) := by
  have : NeZero (p * m) := ⟨Nat.mul_ne_zero (NeZero.ne p) (NeZero.ne m)⟩
  funext i
  dsimp only [tileWord, rotWord]
  have hgen : ∀ k : ℕ, (k % p + s) % p = ((k + s) % (p * m)) % p := fun k => by
    rw [show p * m = m * p by ring, Nat.mod_mul_left_mod, Nat.mod_add_mod]
  congr 1; exact Fin.ext (hgen i.val)

private lemma tileWord_revWord_comm {p : ℕ} [NeZero p] (m : ℕ) [NeZero m]
    (u : Fin p → Bool) :
    haveI : NeZero (p * m) := ⟨Nat.mul_ne_zero (NeZero.ne p) (NeZero.ne m)⟩
    tileWord m (revWord u) = revWord (tileWord m u) := by
  have hp : 0 < p := NeZero.pos p
  have : NeZero (p * m) := ⟨Nat.mul_ne_zero (NeZero.ne p) (NeZero.ne m)⟩
  funext i
  dsimp only [tileWord, revWord]
  have hmod1 : p - 1 - i.val % p = (p * m - 1 - i.val) % p := by
    have hrem : i.val % p < p := Nat.mod_lt _ hp
    have hdiv : i.val / p < m := (Nat.div_lt_iff_lt_mul hp).mpr
      (calc i.val < p * m := i.isLt
            _ = m * p := Nat.mul_comm p m)
    have hdecomp : p * m - 1 - i.val = (p - 1 - i.val % p) + p * (m - 1 - i.val / p) := by
      have hi := (Nat.div_add_mod i.val p).symm
      have hmul_le : p * (i.val / p + 1) ≤ p * m := Nat.mul_le_mul_left p (by omega)
      have hmul_succ : p * (i.val / p + 1) = p * (i.val / p) + p := by ring
      have hdist : p * m - p * (i.val / p + 1) = p * (m - 1 - i.val / p) := by
        rw [show m - 1 - i.val / p = m - (i.val / p + 1) by omega, Nat.mul_sub_left_distrib]
      omega
    exact (calc
      (p * m - 1 - i.val) % p
        = (p - 1 - i.val % p + p * (m - 1 - i.val / p)) % p := by rw [hdecomp]
      _ = (p - 1 - i.val % p) % p := Nat.add_mul_mod_self_left _ _ _
      _ = p - 1 - i.val % p := Nat.mod_eq_of_lt (by omega)).symm
  congr 1; exact Fin.ext hmod1

/-- **Infinite-`m` Period-`≤ 6` Chiral Blindness of `Pair 5` & Sharp Period-7 Repair (`P*(4) = 7`)
    (`obelisk_pair5_blind_all_le_six_and_repairs_at_seven`)**:
    For the chiral RS pair `f^{(1)} = (1, 2, 3) + (1, 3, 4, 5)` (`famPair5A`) and its spatial
    reversal `f^{(2)} = (1, 2, 3) + (1, 2, 3, 5)` (`famPair5B`) of span `M = 4`:
    1. `(fun k => revMon (famPair5A k)) = famPair5B`;
    2. For EVERY period `1 ≤ p ≤ 5`, EVERY pattern `u : Fin p → Bool`, and EVERY `m ≥ 1`,
       `W_{f^{(1)}_{pm}}(u^m) = W_{f^{(2)}_{pm}}(u^m)`;
    3. For period `p = 6`, EVERY one of the `64` patterns `u : Fin 6 → Bool`, and EVERY `m ≥ 1`,
       `W_{f^{(1)}_{6m}}(u^m) = W_{f^{(2)}_{6m}}(u^m)` (proving `P*(4) > 6`);
    4. At period `p = 7` (`m = 1`), `u_7 = (0, 0, 0, 1, 0, 1, 1)` repairs the collision with
       `W_{f^{(1)}_7}(u_7) = -16 ≠ 0 = W_{f^{(2)}_7}(u_7)`. -/
theorem obelisk_pair5_blind_all_le_six_and_repairs_at_seven :
    let u7 : Fin 7 → Bool := ![false, false, false, true, false, true, true]
    ((fun k => revMon (famPair5A k)) = famPair5B) ∧
    (∀ (p : ℕ) (_hp1 : 1 ≤ p) (_hp5 : p ≤ 5) [NeZero p]
       (u : Fin p → Bool) (m : ℕ) [NeZero m],
      haveI : NeZero (p * m) := ⟨Nat.mul_ne_zero (NeZero.ne p) (NeZero.ne m)⟩
      walsh (generalRS famPair5A false false (p * m)) (tileWord m u) =
        walsh (generalRS famPair5B false false (p * m)) (tileWord m u)) ∧
    (∀ (u : Fin 6 → Bool) (m : ℕ) [NeZero m],
      haveI : NeZero (6 * m) := ⟨Nat.mul_ne_zero (by decide) (NeZero.ne m)⟩
      walsh (generalRS famPair5A false false (6 * m)) (tileWord m u) =
        walsh (generalRS famPair5B false false (6 * m)) (tileWord m u)) ∧
    (walsh (generalRS famPair5A false false 7) u7 = -16 ∧
     walsh (generalRS famPair5B false false 7) u7 = 0) := by
  intro u7
  have hmon_eq : ∀ (m₁ m₂ : Monomial), m₁.offsets = m₂.offsets → m₁.span = m₂.span → m₁ = m₂ := by
    rintro ⟨o1, s1, _, _, _, _⟩ ⟨o2, s2, _, _, _, _⟩ ho hs
    dsimp at ho hs; subst ho; subst hs; rfl
  have hrev_pair : (fun k => revMon (famPair5A k)) = famPair5B := by
    funext k
    fin_cases k
    · exact hmon_eq (revMon mon123) mon123 (by decide) rfl
    · exact hmon_eq (revMon mon1345) mon1235 (by decide) rfl
  refine ⟨hrev_pair, ?_, ?_, ?_⟩
  · intro p hp1 hp5 _ u m _
    rw [← hrev_pair]
    exact (obelisk_periodic_walsh_blind_le_five famPair5A false false p hp1 hp5 u m).symm
  · -- Period `p = 6`: prove `W_A(u6_star^m) = W_B(u6_star^m)` for all `m ≥ 1` via
    -- `T^7 - 16 T^5 - 256 T^3 + 4096 T = 0`, then cover all `64` words by dihedral orbit split!
    let u6_star : Fin 6 → Bool := ![false, false, true, false, true, true]
    have hleA : ∀ k : Fin 2, (famPair5A k).span ≤ 4 := fun k => by fin_cases k <;> decide
    have hleB : ∀ k : Fin 2, (famPair5B k).span ≤ 4 := fun k => by fin_cases k <;> decide
    have hstar_all_m : ∀ (m : ℕ) [NeZero m],
        haveI : NeZero (6 * m) := ⟨Nat.mul_ne_zero (by decide) (NeZero.ne m)⟩
        walsh (generalRS famPair5A false false (6 * m)) (tileWord m u6_star) =
          walsh (generalRS famPair5B false false (6 * m)) (tileWord m u6_star) := by
      let B0A_tab : Matrix (Fin 16) (Fin 16) ℤ := Matrix.of ![
        ![1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1],
        ![1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]]
      let B1A_tab : Matrix (Fin 16) (Fin 16) ℤ := Matrix.of ![
        ![1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1],
        ![1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1]]
      let B0B_tab : Matrix (Fin 16) (Fin 16) ℤ := Matrix.of ![
        ![1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1],
        ![1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]]
      let B1B_tab : Matrix (Fin 16) (Fin 16) ℤ := Matrix.of ![
        ![1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1],
        ![1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1]]
      let TA : Matrix (Fin 16) (Fin 16) ℤ := Matrix.of ![
        ![4, -4, -4, 4, 4, -4, -4, 0, -2, 2, 2, -2, -2, 2, 2, -2],
        ![2, -2, -2, 2, 2, -2, -2, -2, -4, 4, 4, -4, -4, 4, 0, 0],
        ![4, -4, -4, 4, 4, -4, -4, 0, -4, 4, 4, -4, 0, 0, 0, 0],
        ![2, -2, -2, 2, 2, -2, -2, 2, -2, 2, 2, -2, -2, 2, -2, -2],
        ![4, -4, -4, 4, 4, -4, -4, 0, -2, 2, 2, -2, -2, 2, 2, -2],
        ![4, -4, -4, 4, 4, -4, -4, 0, -2, 2, 2, -2, -2, 2, -2, 2],
        ![4, -4, -4, 4, 4, -4, -4, 0, -4, 4, 4, -4, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4, 0],
        ![4, -4, -4, 4, 4, -4, -4, 0, -2, 2, 2, -2, -2, 2, 2, -2],
        ![2, -2, -2, 2, 2, -2, -2, -2, -4, 4, 4, -4, -4, 4, 0, 0],
        ![4, -4, -4, 4, 4, -4, -4, 0, -4, 4, 4, -4, 0, 0, 0, 0],
        ![2, -2, -2, 2, 2, -2, -2, -2, -2, 2, 2, -2, -2, 2, -2, 2],
        ![4, -4, -4, 4, 4, -4, -4, 0, -2, 2, 2, -2, -2, 2, 2, -2],
        ![4, -4, -4, 4, 4, -4, -4, 0, -2, 2, 2, -2, -2, 2, -2, 2],
        ![4, -4, -4, 4, 4, -4, -4, 0, -4, 4, 4, -4, 0, 0, 0, 0],
        ![4, -4, -4, 4, 4, -4, -4, 0, -4, 4, 4, -4, -4, 4, 0, 0]]
      let TB : Matrix (Fin 16) (Fin 16) ℤ := Matrix.of ![
        ![4, -4, -4, 4, 4, -4, -4, -4, -2, 2, 4, -4, -2, 2, 0, -4],
        ![2, -2, -2, 2, 4, -4, -4, -4, -4, 4, 2, -2, -2, 2, 0, -4],
        ![4, -4, -4, 4, 4, -4, -4, -4, -2, 2, 4, -4, -2, 2, 0, -4],
        ![2, -2, -2, 2, 0, 0, 0, 0, -4, 4, 2, -2, -2, 2, 0, -4],
        ![4, -4, -4, 4, 4, -4, -4, -4, -2, 2, 4, -4, -2, 2, 0, -4],
        ![2, -2, -2, 2, 4, -4, -4, -4, -4, 4, 2, -2, -2, 2, 0, -4],
        ![4, -4, -4, 4, 4, -4, -4, -4, -2, 2, 4, -4, -2, 2, 0, -4],
        ![-2, 2, 2, -2, 0, 0, 0, 0, 0, 0, 2, -2, -2, 2, -4, 0],
        ![4, -4, -4, 4, 4, -4, -4, -4, -2, 2, 4, -4, -2, 2, 0, -4],
        ![2, -2, -2, 2, 4, -4, -4, -4, -4, 4, 2, -2, -2, 2, 0, -4],
        ![4, -4, -4, 4, 4, -4, -4, -4, -2, 2, 4, -4, -2, 2, 0, -4],
        ![2, -2, -2, 2, 0, 0, 0, 0, -4, 4, 2, -2, -2, 2, 0, -4],
        ![4, -4, -4, 4, 4, -4, -4, -4, -2, 2, 4, -4, -2, 2, 0, -4],
        ![2, -2, -2, 2, 4, -4, -4, -4, -4, 4, 2, -2, -2, 2, 0, -4],
        ![0, 0, 0, 0, 0, 0, 0, 0, -2, 2, 0, 0, 2, 2, 0, 0],
        ![2, -2, -2, 2, 0, 0, 0, 0, 0, 0, -2, 2, -2, -2, 0, 0]]
      have hB0A_eq : Matrix.reindex stateEquiv4.symm stateEquiv4.symm
          (genDeBruijnMatrix 4 famPair5A false) = B0A_tab := by decide
      have hB1A_eq : Matrix.reindex stateEquiv4.symm stateEquiv4.symm
          (genDeBruijnMatrix 4 famPair5A true) = B1A_tab := by decide
      have hB0B_eq : Matrix.reindex stateEquiv4.symm stateEquiv4.symm
          (genDeBruijnMatrix 4 famPair5B false) = B0B_tab := by decide
      have hB1B_eq : Matrix.reindex stateEquiv4.symm stateEquiv4.symm
          (genDeBruijnMatrix 4 famPair5B true) = B1B_tab := by decide
      have hTA_prod : B0A_tab * B0A_tab * B1A_tab * B0A_tab * B1A_tab * B1A_tab = TA := by decide
      have hTB_prod : B0B_tab * B0B_tab * B1B_tab * B0B_tab * B1B_tab * B1B_tab = TB := by decide
      have hrec_mat : ∀ T : Matrix (Fin 16) (Fin 16) ℤ,
          (let T2 := T * T; let T3 := T2 * T; let T5 := T3 * T2; let T7 := T5 * T2
           T7 + (-16 : ℤ) • T5 + (-256 : ℤ) • T3 + (4096 : ℤ) • T = 0) →
          T ^ 7 + (-16 : ℤ) • T ^ 5 + (-256 : ℤ) • T ^ 3 + (4096 : ℤ) • T ^ 1 = 0 := by
        intro T hfast
        dsimp only at hfast
        have p1 : T ^ 1 = T := pow_one T
        have p2 : T ^ 2 = T * T := sq T
        have p3 : T ^ 3 = (T * T) * T := by rw [show (3 : ℕ) = 2 + 1 from rfl, pow_add, p2, p1]
        have p5 : T ^ 5 = ((T * T) * T) * (T * T) := by
          rw [show (5 : ℕ) = 3 + 2 from rfl, pow_add, p3, p2]
        have p7 : T ^ 7 = (((T * T) * T) * (T * T)) * (T * T) := by
          rw [show (7 : ℕ) = 5 + 2 from rfl, pow_add, p5, p2]
        rwa [p7, p5, p3, p1]
      have hTA0 : TA ^ 7 + (-16 : ℤ) • TA ^ 5 + (-256 : ℤ) • TA ^ 3 + (4096 : ℤ) • TA ^ 1 = 0 :=
        hrec_mat TA (by decide)
      have hTB0 : TB ^ 7 + (-16 : ℤ) • TB ^ 5 + (-256 : ℤ) • TB ^ 3 + (4096 : ℤ) • TB ^ 1 = 0 :=
        hrec_mat TB (by decide)
      have hstep_tr : ∀ (T : Matrix (Fin 16) (Fin 16) ℤ),
          T ^ 7 + (-16 : ℤ) • T ^ 5 + (-256 : ℤ) • T ^ 3 + (4096 : ℤ) • T ^ 1 = 0 →
          ∀ k : ℕ, 1 ≤ k →
            (T ^ (k + 6)).trace =
              16 * (T ^ (k + 4)).trace + 256 * (T ^ (k + 2)).trace - 4096 * (T ^ k).trace := by
        intro T hT k hk
        have hmul : T ^ (k - 1) * (T ^ 7 + (-16 : ℤ) • T ^ 5 + (-256 : ℤ) • T ^ 3 + (4096 : ℤ) • T ^ 1) = 0 := by
          rw [hT, Matrix.mul_zero]
        simp only [Matrix.mul_add, Matrix.mul_smul, ← pow_add] at hmul
        have e7 : k - 1 + 7 = k + 6 := by omega
        have e5 : k - 1 + 5 = k + 4 := by omega
        have e3 : k - 1 + 3 = k + 2 := by omega
        have e1 : k - 1 + 1 = k := by omega
        rw [e7, e5, e3, e1] at hmul
        have htr := congrArg Matrix.trace hmul
        simp only [Matrix.trace_add, Matrix.trace_smul, Matrix.trace_zero, smul_eq_mul] at htr
        linarith
      have hbase_tr : ∀ k : ℕ, 1 ≤ k → k ≤ 6 → (TA ^ k).trace = (TB ^ k).trace := by
        intro k hk1 hk6
        have hc : k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 := by omega
        rcases hc with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
      have hall_tr : ∀ m : ℕ, 1 ≤ m → (TA ^ m).trace = (TB ^ m).trace := by
        intro m
        induction m using Nat.strong_induction_on with
        | ind m ih =>
          intro hm
          by_cases hle : m ≤ 6
          · exact hbase_tr m hm hle
          · let k := m - 6
            have hmk : m = k + 6 := by omega
            rw [hmk, hstep_tr TA hTA0 k (by omega), hstep_tr TB hTB0 k (by omega),
              ih (k + 4) (by omega) (by omega),
              ih (k + 2) (by omega) (by omega),
              ih k (by omega) (by omega)]
      intro m _
      have : NeZero (6 * m) := ⟨Nat.mul_ne_zero (by decide) (NeZero.ne m)⟩
      rw [walsh_eq_periodicStepMatrix_trace 4 famPair5A false false (6 * m) hleA,
        walsh_eq_periodicStepMatrix_trace 4 famPair5B false false (6 * m) hleB,
        periodicStepMatrix_tileWord_eq_pow, periodicStepMatrix_tileWord_eq_pow]
      simp only [Bool.false_eq_true, ↓reduceIte, one_mul]
      have hre_mul4 : ∀ X Y : Matrix (State 4) (State 4) ℤ,
          Matrix.reindex stateEquiv4.symm stateEquiv4.symm (X * Y) =
          Matrix.reindex stateEquiv4.symm stateEquiv4.symm X *
            Matrix.reindex stateEquiv4.symm stateEquiv4.symm Y := by
        intro X Y; ext i j
        simp only [Matrix.reindex_apply, Matrix.submatrix_apply, Matrix.mul_apply, Equiv.symm_symm]
        exact (Fintype.sum_equiv stateEquiv4
          (fun l : Fin 16 => X (stateEquiv4 i) (stateEquiv4 l) * Y (stateEquiv4 l) (stateEquiv4 j))
          (fun a : State 4 => X (stateEquiv4 i) a * Y a (stateEquiv4 j))
          (fun _ => rfl)).symm
      have hre_pow_tr : ∀ (P : Matrix (State 4) (State 4) ℤ) (k : ℕ),
          (P ^ k).trace = ((Matrix.reindex stateEquiv4.symm stateEquiv4.symm P) ^ k).trace := by
        intro P k
        have hpow_re : (Matrix.reindex stateEquiv4.symm stateEquiv4.symm P) ^ k =
            Matrix.reindex stateEquiv4.symm stateEquiv4.symm (P ^ k) := by
          induction k with
          | zero => ext i j; simp [Matrix.reindex_apply, Matrix.one_apply]
          | succ k ih => rw [pow_succ, ih, pow_succ, ← hre_mul4]
        rw [hpow_re, trace_reindex_eq]
      have hper_expand : ∀ (mons : Fin 2 → Monomial),
          periodicStepMatrix 4 mons false u6_star =
            genDeBruijnMatrix 4 mons false * genDeBruijnMatrix 4 mons false *
              genDeBruijnMatrix 4 mons true * genDeBruijnMatrix 4 mons false *
              genDeBruijnMatrix 4 mons true * genDeBruijnMatrix 4 mons true := by
        intro mons
        have s1 : Fin.init u6_star = ![false, false, true, false, true] := by decide
        have s2 : Fin.init (![false, false, true, false, true] : Fin 5 → Bool) =
            ![false, false, true, false] := by decide
        have s3 : Fin.init (![false, false, true, false] : Fin 4 → Bool) =
            ![false, false, true] := by decide
        have s4 : Fin.init (![false, false, true] : Fin 3 → Bool) =
            ![false, false] := by decide
        have s5 : Fin.init (![false, false] : Fin 2 → Bool) = ![false] := by decide
        have l6 : u6_star (Fin.last 5) = true := rfl
        have l5 : (![false, false, true, false, true] : Fin 5 → Bool) (Fin.last 4) = true := rfl
        have l4 : (![false, false, true, false] : Fin 4 → Bool) (Fin.last 3) = false := rfl
        have l3 : (![false, false, true] : Fin 3 → Bool) (Fin.last 2) = true := rfl
        have l2 : (![false, false] : Fin 2 → Bool) (Fin.last 1) = false := rfl
        have l1 : (![false] : Fin 1 → Bool) (Fin.last 0) = false := rfl
        simp only [periodicStepMatrix, s1, l6, s2, l5, s3, l4, s4, l3, s5, l2, l1,
          Matrix.one_mul]
        rfl
      have hre_TA : Matrix.reindex stateEquiv4.symm stateEquiv4.symm
          (periodicStepMatrix 4 famPair5A false u6_star) = TA := by
        rw [hper_expand famPair5A, hre_mul4, hre_mul4, hre_mul4, hre_mul4, hre_mul4,
          hB0A_eq, hB1A_eq, hTA_prod]
      have hre_TB : Matrix.reindex stateEquiv4.symm stateEquiv4.symm
          (periodicStepMatrix 4 famPair5B false u6_star) = TB := by
        rw [hper_expand famPair5B, hre_mul4, hre_mul4, hre_mul4, hre_mul4, hre_mul4,
          hB0B_eq, hB1B_eq, hTB_prod]
      rw [hre_pow_tr _ m, hre_pow_tr _ m, hre_TA, hre_TB]
      exact hall_tr m (Nat.one_le_iff_ne_zero.mpr (NeZero.ne m))
    -- 64-word dihedral orbit classification on `Fin 6 → Bool`
    have horbits : ∀ u : Fin 6 → Bool,
        (∃ s : Fin 6, revWord u = rotWord s.val u) ∨
        (∃ s : Fin 6, u = rotWord s.val u6_star) ∨
        (∃ s : Fin 6, u = rotWord s.val (revWord u6_star)) := by decide
    intro u m _
    have : NeZero (6 * m) := ⟨Nat.mul_ne_zero (by decide) (NeZero.ne m)⟩
    rcases horbits u with ⟨s, hach⟩ | ⟨s, hrot1⟩ | ⟨s, hrot2⟩
    · -- Achiral word (52 / 64)
      have htile := revWord_tileWord_eq_rotWord m s.val u hach
      obtain ⟨hrot, hrev⟩ := obelisk_reversal_walsh_duality famPair5A false false (6 * m) s.val (tileWord m u)
      rw [← hrev_pair, hrev, htile, hrot]
    · -- Rotation of `u6_star` (6 / 64)
      rw [hrot1, tileWord_rotWord_comm]
      obtain ⟨hrotA, _⟩ := obelisk_reversal_walsh_duality famPair5A false false (6 * m) s.val (tileWord m u6_star)
      obtain ⟨hrotB, _⟩ := obelisk_reversal_walsh_duality famPair5B false false (6 * m) s.val (tileWord m u6_star)
      rw [hrotA, hrotB, hstar_all_m m]
    · -- Rotation of `revWord u6_star` (6 / 64)
      rw [hrot2, tileWord_rotWord_comm]
      obtain ⟨hrotA, _⟩ := obelisk_reversal_walsh_duality famPair5A false false (6 * m) s.val
        (tileWord m (revWord u6_star))
      obtain ⟨hrotB, _⟩ := obelisk_reversal_walsh_duality famPair5B false false (6 * m) s.val
        (tileWord m (revWord u6_star))
      rw [hrotA, hrotB, tileWord_revWord_comm]
      -- Use reversal duality both ways: `W_A(rev U) = W_B(U)` and `W_B(rev U) = W_A(U)`
      obtain ⟨_, hrevAB⟩ := obelisk_reversal_walsh_duality famPair5A false false (6 * m) 0
        (tileWord m u6_star)
      rw [hrev_pair] at hrevAB
      have hrev_inv_tile : revWord (revWord (tileWord m u6_star)) = tileWord m u6_star := by
        funext i; dsimp [revWord]; congr 1; apply Fin.ext; dsimp; omega
      obtain ⟨_, hrevAB2⟩ := obelisk_reversal_walsh_duality famPair5A false false (6 * m) 0
        (revWord (tileWord m u6_star))
      rw [hrev_pair, hrev_inv_tile] at hrevAB2
      rw [← hrevAB, hrevAB2, ← hstar_all_m m]
  · -- Period `p = 7` (`m = 1`): `u_7 = 0001011` separates `Pair 5` (`W = -16` vs `0`)!
    have hleA : ∀ k : Fin 2, (famPair5A k).span ≤ 4 := fun k => by fin_cases k <;> decide
    have hleB : ∀ k : Fin 2, (famPair5B k).span ≤ 4 := fun k => by fin_cases k <;> decide
    have hwA := walsh_eq_periodicStepMatrix_trace 4 famPair5A false false 7 hleA u7
    have hwB := walsh_eq_periodicStepMatrix_trace 4 famPair5B false false 7 hleB u7
    have hre_mul4 : ∀ X Y : Matrix (State 4) (State 4) ℤ,
        Matrix.reindex stateEquiv4.symm stateEquiv4.symm (X * Y) =
        Matrix.reindex stateEquiv4.symm stateEquiv4.symm X *
          Matrix.reindex stateEquiv4.symm stateEquiv4.symm Y := by
      intro X Y; ext i j
      simp only [Matrix.reindex_apply, Matrix.submatrix_apply, Matrix.mul_apply, Equiv.symm_symm]
      exact (Fintype.sum_equiv stateEquiv4
        (fun l : Fin 16 => X (stateEquiv4 i) (stateEquiv4 l) * Y (stateEquiv4 l) (stateEquiv4 j))
        (fun a : State 4 => X (stateEquiv4 i) a * Y a (stateEquiv4 j))
        (fun _ => rfl)).symm
    have hper7 : ∀ (mons : Fin 2 → Monomial),
        periodicStepMatrix 4 mons false u7 =
          genDeBruijnMatrix 4 mons false * genDeBruijnMatrix 4 mons false *
            genDeBruijnMatrix 4 mons false * genDeBruijnMatrix 4 mons true *
            genDeBruijnMatrix 4 mons false * genDeBruijnMatrix 4 mons true *
            genDeBruijnMatrix 4 mons true := by
      intro mons
      have s1 : Fin.init u7 = ![false, false, false, true, false, true] := by decide
      have s2 : Fin.init (![false, false, false, true, false, true] : Fin 6 → Bool) =
          ![false, false, false, true, false] := by decide
      have s3 : Fin.init (![false, false, false, true, false] : Fin 5 → Bool) =
          ![false, false, false, true] := by decide
      have s4 : Fin.init (![false, false, false, true] : Fin 4 → Bool) =
          ![false, false, false] := by decide
      have s5 : Fin.init (![false, false, false] : Fin 3 → Bool) =
          ![false, false] := by decide
      have s6 : Fin.init (![false, false] : Fin 2 → Bool) = ![false] := by decide
      have l7 : u7 (Fin.last 6) = true := rfl
      have l6 : (![false, false, false, true, false, true] : Fin 6 → Bool) (Fin.last 5) = true := rfl
      have l5 : (![false, false, false, true, false] : Fin 5 → Bool) (Fin.last 4) = false := rfl
      have l4 : (![false, false, false, true] : Fin 4 → Bool) (Fin.last 3) = true := rfl
      have l3 : (![false, false, false] : Fin 3 → Bool) (Fin.last 2) = false := rfl
      have l2 : (![false, false] : Fin 2 → Bool) (Fin.last 1) = false := rfl
      have l1 : (![false] : Fin 1 → Bool) (Fin.last 0) = false := rfl
      simp only [periodicStepMatrix, s1, l7, s2, l6, s3, l5, s4, l4, s5, l3, s6, l2, l1,
        Matrix.one_mul]
      rfl
    let B0A_tab : Matrix (Fin 16) (Fin 16) ℤ := Matrix.of ![
        ![1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1],
        ![1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]]
    let B1A_tab : Matrix (Fin 16) (Fin 16) ℤ := Matrix.of ![
        ![1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1],
        ![1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1]]
    let B0B_tab : Matrix (Fin 16) (Fin 16) ℤ := Matrix.of ![
        ![1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1],
        ![1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1]]
    let B1B_tab : Matrix (Fin 16) (Fin 16) ℤ := Matrix.of ![
        ![1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1],
        ![1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0],
        ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1]]
    have hB0A_eq : Matrix.reindex stateEquiv4.symm stateEquiv4.symm
        (genDeBruijnMatrix 4 famPair5A false) = B0A_tab := by decide
    have hB1A_eq : Matrix.reindex stateEquiv4.symm stateEquiv4.symm
        (genDeBruijnMatrix 4 famPair5A true) = B1A_tab := by decide
    have hB0B_eq : Matrix.reindex stateEquiv4.symm stateEquiv4.symm
        (genDeBruijnMatrix 4 famPair5B false) = B0B_tab := by decide
    have hB1B_eq : Matrix.reindex stateEquiv4.symm stateEquiv4.symm
        (genDeBruijnMatrix 4 famPair5B true) = B1B_tab := by decide
    have htA : (periodicStepMatrix 4 famPair5A false u7).trace = -16 := by
      rw [← trace_reindex_eq stateEquiv4.symm (periodicStepMatrix 4 famPair5A false u7),
        hper7 famPair5A, hre_mul4, hre_mul4, hre_mul4, hre_mul4, hre_mul4, hre_mul4,
        hB0A_eq, hB1A_eq]
      exact (by decide : (B0A_tab * B0A_tab * B0A_tab * B1A_tab * B0A_tab * B1A_tab * B1A_tab).trace = -16)
    have htB : (periodicStepMatrix 4 famPair5B false u7).trace = 0 := by
      rw [← trace_reindex_eq stateEquiv4.symm (periodicStepMatrix 4 famPair5B false u7),
        hper7 famPair5B, hre_mul4, hre_mul4, hre_mul4, hre_mul4, hre_mul4, hre_mul4,
        hB0B_eq, hB1B_eq]
      exact (by decide : (B0B_tab * B0B_tab * B0B_tab * B1B_tab * B0B_tab * B1B_tab * B1B_tab).trace = 0)
    simp only [Bool.false_eq_true, ↓reduceIte, one_mul, htA] at hwA
    simp only [Bool.false_eq_true, ↓reduceIte, one_mul, htB] at hwB
    exact ⟨hwA, hwB⟩

/-- Cyclic bit coordinate `x_{t mod n} ∈ ZMod 2` for `n ≥ 1`. -/
def cycBit (n : ℕ) [NeZero n] (x : Fin n → Bool) (t : ℕ) : ZMod 2 :=
  bitZ2 (x ⟨t % n, Nat.mod_lt _ (NeZero.pos n)⟩)

/-- Generalized `Pair 5` chiral family `f^{(1, M)}_n = (1, ..., M - 1)_n + (1, 3, ..., M + 1)_n`. -/
def evalGenPair5A (M n : ℕ) [NeZero n] (x : Fin n → Bool) : ZMod 2 :=
  (∑ i : Fin n, ∏ t ∈ Finset.range (M - 1), cycBit n x (i.val + t)) +
  (∑ i : Fin n, cycBit n x i.val * ∏ t ∈ Finset.range (M - 1), cycBit n x (i.val + 2 + t))

/-- Reversed `Pair 5` chiral family `f^{(2, M)}_n = (1, ..., M - 1)_n + (1, ..., M - 1, M + 1)_n`. -/
def evalGenPair5B (M n : ℕ) [NeZero n] (x : Fin n → Bool) : ZMod 2 :=
  (∑ i : Fin n, ∏ t ∈ Finset.range (M - 1), cycBit n x (i.val + t)) +
  (∑ i : Fin n, (∏ t ∈ Finset.range (M - 1), cycBit n x (i.val + t)) * cycBit n x (i.val + M))

/-- **Universal `Pair 5` Run-Boundary Cancellation Identity & `00`-Free / Small-Dimension Collapse
    (`obelisk_pair5_boundary_cancellation_all_M`)**:
    For EVERY span `M ≥ 3` and EVERY dimension `n ≥ 1`:
    1. *Exact `00`-Bounded Run-Boundary Reduction*: `f^{(1, M)}_n(x) + f^{(2, M)}_n(x)` cancels all
       single-zero `0 1^M` / `1^M 0` run boundaries identically in `ZMod 2`, reducing to the sum of
       `0 0 1^{M-1}` and `1^{M-1} 0 0` cyclic boundary indicators;
    2. *`00`-Free Vanishing*: On every cyclic word `x` without adjacent `false` bits,
       `f^{(1, M)}_n(x) = f^{(2, M)}_n(x)`;
    3. *Small-Dimension Truth-Table Collapse (`1 ≤ n ≤ M + 1`)*: When `n ≤ M + 1`,
       `f^{(1, M)}_n = f^{(2, M)}_n` identically on `{0, 1}^n`. -/
theorem obelisk_pair5_boundary_cancellation_all_M (M : ℕ) (hM : 3 ≤ M) :
    (∀ (n : ℕ) [NeZero n] (x : Fin n → Bool),
      evalGenPair5A M n x + evalGenPair5B M n x =
        (∑ i : Fin n,
          (1 + cycBit n x i.val) * (1 + cycBit n x (i.val + 1)) *
            ∏ t ∈ Finset.range (M - 1), cycBit n x (i.val + 2 + t)) +
        (∑ i : Fin n,
          (∏ t ∈ Finset.range (M - 1), cycBit n x (i.val + t)) *
            (1 + cycBit n x (i.val + (M - 1))) * (1 + cycBit n x (i.val + M)))) ∧
    (∀ (n : ℕ) [NeZero n] (x : Fin n → Bool),
      (∀ i : Fin n, x i = true ∨ x ⟨(i.val + 1) % n, Nat.mod_lt _ (NeZero.pos n)⟩ = true) →
      evalGenPair5A M n x = evalGenPair5B M n x) ∧
    (∀ (n : ℕ) [NeZero n], n ≤ M + 1 →
      evalGenPair5A M n = evalGenPair5B M n) := by
  have hcyc_mod : ∀ (n : ℕ) [NeZero n] (x : Fin n → Bool) (a b : ℕ),
      a % n = b % n → cycBit n x a = cycBit n x b := by
    intro n _ x a b hmod
    unfold cycBit
    congr 2; exact Fin.ext hmod
  -- Part 1: Universal `00`-bounded run-boundary identity over `ZMod 2`
  have hident : ∀ (n : ℕ) [NeZero n] (x : Fin n → Bool),
      evalGenPair5A M n x + evalGenPair5B M n x =
        (∑ i : Fin n,
          (1 + cycBit n x i.val) * (1 + cycBit n x (i.val + 1)) *
            ∏ t ∈ Finset.range (M - 1), cycBit n x (i.val + 2 + t)) +
        (∑ i : Fin n,
          (∏ t ∈ Finset.range (M - 1), cycBit n x (i.val + t)) *
            (1 + cycBit n x (i.val + (M - 1))) * (1 + cycBit n x (i.val + M))) := by
    intro n _ x
    -- Define the 3 consecutive-run sums of lengths `M - 1`, `M`, and `M + 1`
    let R_m1 : ℕ → ZMod 2 := fun k => ∏ t ∈ Finset.range (M - 1), cycBit n x (k + t)
    let R_m  : ℕ → ZMod 2 := fun k => ∏ t ∈ Finset.range M, cycBit n x (k + t)
    let R_p1 : ℕ → ZMod 2 := fun k => ∏ t ∈ Finset.range (M + 1), cycBit n x (k + t)
    -- Shift invariance of cyclic sums `∑_{i : Fin n} R_L(i + s) = ∑_{i : Fin n} R_L(i)`
    have hshift_sum : ∀ (L s : ℕ),
        (∑ i : Fin n, ∏ t ∈ Finset.range L, cycBit n x (i.val + s + t)) =
        ∑ i : Fin n, ∏ t ∈ Finset.range L, cycBit n x (i.val + t) := by
      intro L s
      refine Fintype.sum_equiv (rotFinEquiv n s) _ _ fun i => ?_
      refine Finset.prod_congr rfl fun t _ => ?_
      dsimp [rotFinEquiv]
      exact hcyc_mod n x _ _ (Nat.mod_add_mod (i.val + s) n t).symm
    -- Relate products of length `M` and `M + 1` at `k` to `R_m1`
    have hR_m_left : ∀ k : ℕ,
        cycBit n x (k + 1) * R_m1 (k + 2) = R_m (k + 1) := by
      intro k
      dsimp [R_m, R_m1]
      have hM_eq : M = (M - 1) + 1 := by omega
      conv_rhs => rw [hM_eq, Finset.prod_range_succ']
      rw [mul_comm]
      congr 1
      refine Finset.prod_congr rfl fun t _ => ?_
      congr 1; omega
    have hR_p1_left : ∀ k : ℕ,
        cycBit n x k * cycBit n x (k + 1) * R_m1 (k + 2) = R_p1 k := by
      intro k
      rw [mul_assoc, hR_m_left k]
      dsimp [R_p1, R_m]
      conv_rhs => rw [Finset.prod_range_succ']
      rw [mul_comm]
      congr 1
      refine Finset.prod_congr rfl fun t _ => ?_
      congr 1; omega
    have hR_m_right : ∀ k : ℕ,
        R_m1 k * cycBit n x (k + (M - 1)) = R_m k := by
      intro k
      dsimp [R_m, R_m1]
      have hM_eq : M = (M - 1) + 1 := by omega
      conv_rhs => rw [hM_eq, Finset.prod_range_succ]
    have hR_p1_right : ∀ k : ℕ,
        R_m1 k * cycBit n x (k + (M - 1)) * cycBit n x (k + M) = R_p1 k := by
      intro k
      rw [hR_m_right k]
      dsimp [R_p1, R_m]
      conv_rhs => rw [Finset.prod_range_succ]
    -- Expand each `00`-bounded term into 4 monomials
    have hexpL : ∀ i : Fin n,
        (1 + cycBit n x i.val) * (1 + cycBit n x (i.val + 1)) * R_m1 (i.val + 2) =
        R_m1 (i.val + 2) + R_m (i.val + 1) +
        cycBit n x i.val * R_m1 (i.val + 2) + R_p1 i.val := by
      intro i
      rw [← hR_m_left i.val, ← hR_p1_left i.val]
      ring
    have hexpR : ∀ i : Fin n,
        R_m1 i.val * (1 + cycBit n x (i.val + (M - 1))) * (1 + cycBit n x (i.val + M)) =
        R_m1 i.val + R_m i.val +
        R_m1 i.val * cycBit n x (i.val + M) + R_p1 i.val := by
      intro i
      rw [← hR_m_right i.val, ← hR_p1_right i.val]
      ring
    change (∑ i : Fin n, R_m1 i.val + ∑ i : Fin n, cycBit n x i.val * R_m1 (i.val + 2)) +
      (∑ i : Fin n, R_m1 i.val + ∑ i : Fin n, R_m1 i.val * cycBit n x (i.val + M)) =
      (∑ i : Fin n, (1 + cycBit n x i.val) * (1 + cycBit n x (i.val + 1)) * R_m1 (i.val + 2)) +
      (∑ i : Fin n, R_m1 i.val * (1 + cycBit n x (i.val + (M - 1))) * (1 + cycBit n x (i.val + M)))
    simp_rw [hexpL, hexpR, Finset.sum_add_distrib]
    have hs1 : (∑ i : Fin n, R_m1 (i.val + 2)) = ∑ i : Fin n, R_m1 i.val :=
      hshift_sum (M - 1) 2
    have hs2 : (∑ i : Fin n, R_m (i.val + 1)) = ∑ i : Fin n, R_m i.val :=
      hshift_sum M 1
    rw [hs1, hs2]
    -- Cancel paired identical sums in `ZMod 2`!
    set S_m1 := ∑ i : Fin n, R_m1 i.val
    set S_m  := ∑ i : Fin n, R_m i.val
    set S_p1 := ∑ i : Fin n, R_p1 i.val
    set SA   := ∑ i : Fin n, cycBit n x i.val * R_m1 (i.val + 2)
    set SB   := ∑ i : Fin n, R_m1 i.val * cycBit n x (i.val + M)
    have hL : (S_m1 + SA) + (S_m1 + SB) = (S_m1 + S_m1) + (SA + SB) := by ring
    have hR : (S_m1 + S_m + SA + S_p1) + (S_m1 + S_m + SB + S_p1) =
        (S_m1 + S_m1) + (S_m + S_m) + (S_p1 + S_p1) + (SA + SB) := by ring
    rw [hL, hR, zmod2_add_self, zmod2_add_self, zmod2_add_self, zmod2_add_self]
    ring
  refine ⟨hident, ?_, ?_⟩
  · -- Part 2: `00`-free cyclic words satisfy `(1 + cycBit x k) * (1 + cycBit x (k + 1)) = 0` everywhere
    intro n _ x hno00
    have hadj_zero : ∀ k : ℕ,
        (1 + cycBit n x k) * (1 + cycBit n x (k + 1)) = 0 := by
      intro k
      let i : Fin n := ⟨k % n, Nat.mod_lt _ (NeZero.pos n)⟩
      have hk0 : cycBit n x k = bitZ2 (x i) := rfl
      have hk1 : cycBit n x (k + 1) =
          bitZ2 (x ⟨(i.val + 1) % n, Nat.mod_lt _ (NeZero.pos n)⟩) :=
        hcyc_mod n x (k + 1) (k % n + 1) (by rw [Nat.mod_add_mod])
      rw [hk0, hk1]
      have h11 : (1 + 1 : ZMod 2) = 0 := by decide
      rcases hno00 i with ht | ht
      · rw [ht]; simp [bitZ2, h11]
      · rw [ht]; simp [bitZ2, h11]
    have hsum0 := hident n x
    have hL0 :
        (∑ i : Fin n,
          (1 + cycBit n x i.val) * (1 + cycBit n x (i.val + 1)) *
            ∏ t ∈ Finset.range (M - 1), cycBit n x (i.val + 2 + t)) = 0 :=
      Finset.sum_eq_zero fun i _ => by rw [hadj_zero i.val, zero_mul]
    have hR0 :
        (∑ i : Fin n,
          (∏ t ∈ Finset.range (M - 1), cycBit n x (i.val + t)) *
            (1 + cycBit n x (i.val + (M - 1))) * (1 + cycBit n x (i.val + M))) = 0 := by
      refine Finset.sum_eq_zero fun i _ => ?_
      rw [mul_assoc, show i.val + M = (i.val + (M - 1)) + 1 by omega, hadj_zero, mul_zero]
    rw [hL0, hR0, add_zero] at hsum0
    exact zmod2_eq_of_add_eq_zero hsum0
  · -- Part 3: For all `1 ≤ n ≤ M + 1`, `evalGenPair5A M n = evalGenPair5B M n` identically
    intro n _ hn_le
    funext x
    have hsum := hident n x
    have hself_ann : ∀ z : ZMod 2, (1 + z) * z = 0 := fun z => by fin_cases z <;> decide
    by_cases hn_M : n ≤ M
    · -- `1 ≤ n ≤ M`: every individual `00`-bounded product wraps onto one of its own zero bits!
      have hL0 :
          (∑ i : Fin n,
            (1 + cycBit n x i.val) * (1 + cycBit n x (i.val + 1)) *
              ∏ t ∈ Finset.range (M - 1), cycBit n x (i.val + 2 + t)) = 0 := by
        refine Finset.sum_eq_zero fun i _ => ?_
        by_cases hn1 : n = 1
        · subst hn1
          have ht0 : 0 ∈ Finset.range (M - 1) := Finset.mem_range.mpr (by omega)
          rw [← Finset.mul_prod_erase _ _ ht0]
          have hbit_eq : cycBit 1 x (i.val + 2 + 0) = cycBit 1 x i.val :=
            hcyc_mod 1 x _ _ (by simp [Nat.mod_one])
          rw [hbit_eq]
          have : (1 + cycBit 1 x i.val) * (1 + cycBit 1 x (i.val + 1)) *
              (cycBit 1 x i.val * ∏ t ∈ (Finset.range (M - 1)).erase 0, cycBit 1 x (i.val + 2 + t)) =
              ((1 + cycBit 1 x i.val) * cycBit 1 x i.val) *
              ((1 + cycBit 1 x (i.val + 1)) *
                ∏ t ∈ (Finset.range (M - 1)).erase 0, cycBit 1 x (i.val + 2 + t)) := by ring
          rw [this, hself_ann, zero_mul]
        · have hn2 : 2 ≤ n := by have := NeZero.pos n; omega
          have htn : n - 2 ∈ Finset.range (M - 1) := Finset.mem_range.mpr (by omega)
          rw [← Finset.mul_prod_erase _ _ htn]
          have hbit_eq : cycBit n x (i.val + 2 + (n - 2)) = cycBit n x i.val :=
            hcyc_mod n x _ _ (by
              rw [show i.val + 2 + (n - 2) = i.val + n * 1 by omega, Nat.add_mul_mod_self_left])
          rw [hbit_eq]
          have : (1 + cycBit n x i.val) * (1 + cycBit n x (i.val + 1)) *
              (cycBit n x i.val * ∏ t ∈ (Finset.range (M - 1)).erase (n - 2), cycBit n x (i.val + 2 + t)) =
              ((1 + cycBit n x i.val) * cycBit n x i.val) *
              ((1 + cycBit n x (i.val + 1)) *
                ∏ t ∈ (Finset.range (M - 1)).erase (n - 2), cycBit n x (i.val + 2 + t)) := by ring
          rw [this, hself_ann, zero_mul]
      have hR0 :
          (∑ i : Fin n,
            (∏ t ∈ Finset.range (M - 1), cycBit n x (i.val + t)) *
              (1 + cycBit n x (i.val + (M - 1))) * (1 + cycBit n x (i.val + M))) = 0 := by
        refine Finset.sum_eq_zero fun i _ => ?_
        by_cases hn1 : n = 1
        · subst hn1
          have ht0 : 0 ∈ Finset.range (M - 1) := Finset.mem_range.mpr (by omega)
          rw [← Finset.mul_prod_erase _ _ ht0]
          have hbit_eq : cycBit 1 x (i.val + 0) = cycBit 1 x (i.val + M) :=
            hcyc_mod 1 x _ _ (by simp [Nat.mod_one])
          rw [hbit_eq]
          have : (cycBit 1 x (i.val + M) * ∏ t ∈ (Finset.range (M - 1)).erase 0, cycBit 1 x (i.val + t)) *
              (1 + cycBit 1 x (i.val + (M - 1))) * (1 + cycBit 1 x (i.val + M)) =
              ((1 + cycBit 1 x (i.val + M)) * cycBit 1 x (i.val + M)) *
              ((1 + cycBit 1 x (i.val + (M - 1))) *
                ∏ t ∈ (Finset.range (M - 1)).erase 0, cycBit 1 x (i.val + t)) := by ring
          rw [this, hself_ann, zero_mul]
        · have hn2 : 2 ≤ n := by have := NeZero.pos n; omega
          have htn : M - n ∈ Finset.range (M - 1) := Finset.mem_range.mpr (by omega)
          rw [← Finset.mul_prod_erase _ _ htn]
          have hbit_eq : cycBit n x (i.val + M) = cycBit n x (i.val + (M - n)) :=
            hcyc_mod n x _ _ (by
              rw [show i.val + M = (i.val + (M - n)) + n * 1 by omega, Nat.add_mul_mod_self_left])
          conv in (1 + cycBit n x (i.val + M)) => rw [hbit_eq]
          have : (cycBit n x (i.val + (M - n)) *
                ∏ t ∈ (Finset.range (M - 1)).erase (M - n), cycBit n x (i.val + t)) *
              (1 + cycBit n x (i.val + (M - 1))) * (1 + cycBit n x (i.val + (M - n))) =
              ((1 + cycBit n x (i.val + (M - n))) * cycBit n x (i.val + (M - n))) *
              ((1 + cycBit n x (i.val + (M - 1))) *
                ∏ t ∈ (Finset.range (M - 1)).erase (M - n), cycBit n x (i.val + t)) := by ring
          rw [this, hself_ann, zero_mul]
      rw [hL0, hR0, add_zero] at hsum
      exact zmod2_eq_of_add_eq_zero hsum
    · -- `n = M + 1`: the `0 0 1^{M-1}` sum and `1^{M-1} 0 0` sum coincide under shift `+2`!
      have hn_eq : n = M + 1 := by omega
      have hsame :
          (∑ i : Fin n,
            (1 + cycBit n x i.val) * (1 + cycBit n x (i.val + 1)) *
              ∏ t ∈ Finset.range (M - 1), cycBit n x (i.val + 2 + t)) =
          (∑ i : Fin n,
            (∏ t ∈ Finset.range (M - 1), cycBit n x (i.val + t)) *
              (1 + cycBit n x (i.val + (M - 1))) * (1 + cycBit n x (i.val + M))) := by
        refine Fintype.sum_equiv (rotFinEquiv n 2) _ _ fun i => ?_
        dsimp [rotFinEquiv]
        have hprod_eq :
            (∏ t ∈ Finset.range (M - 1), cycBit n x ((i.val + 2) % n + t)) =
            (∏ t ∈ Finset.range (M - 1), cycBit n x (i.val + 2 + t)) :=
          Finset.prod_congr rfl fun t _ =>
            hcyc_mod n x _ _ (Nat.mod_add_mod (i.val + 2) n t)
        have hb0 : cycBit n x ((i.val + 2) % n + (M - 1)) = cycBit n x i.val :=
          hcyc_mod n x _ _ (by
            rw [Nat.mod_add_mod, show i.val + 2 + (M - 1) = i.val + n * 1 by omega,
              Nat.add_mul_mod_self_left])
        have hb1 : cycBit n x ((i.val + 2) % n + M) = cycBit n x (i.val + 1) :=
          hcyc_mod n x _ _ (by
            rw [Nat.mod_add_mod, show i.val + 2 + M = (i.val + 1) + n * 1 by omega,
              Nat.add_mul_mod_self_left])
        rw [hprod_eq, hb0, hb1]
        ring
      rw [hsame, zmod2_add_self] at hsum
      exact zmod2_eq_of_add_eq_zero hsum

end ObeliskRSPhase5

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms ObeliskSearch.recovery_memory
#print axioms ObeliskSearch.independent_lower_bound
#print axioms Cut.read_bit
#print axioms ObeliskRSPhase5.obelisk_gram_block_decomposition
#print axioms ObeliskRSPhase5.obelisk_transfer_rank_three_definitions
#print axioms ObeliskRSPhase5.obelisk_four_way_orthogonality_dichotomy
#print axioms ObeliskRSPhase5.obelisk_dilation_walsh_zero_factorization
#print axioms ObeliskRSPhase5.obelisk_tensor_jordan_chain_all_r
#print axioms ObeliskRSPhase5.obelisk_deinterleave_dilation_kronecker
#print axioms ObeliskRSPhase5.obelisk_unbounded_cubic_jordan_blocks
#print axioms ObeliskRSPhase5.obelisk_walsh_noninjective_le_2M
#print axioms ObeliskRSPhase5.obelisk_single_dim_recovery_iff_ge_2M_plus_1
#print axioms ObeliskRSPhase5.obelisk_min_point_panel_sharp
#print axioms ObeliskRSPhase5.obelisk_continuations_and_cut_inhabitant
#print axioms ObeliskRSPhase5.obelisk_pair5_blind_all_le_six_and_repairs_at_seven
#print axioms ObeliskRSPhase5.obelisk_pair5_boundary_cancellation_all_M
