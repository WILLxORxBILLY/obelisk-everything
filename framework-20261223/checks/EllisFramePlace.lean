import Mathlib
/-! # A full silent set of two planes, and its four directions. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 26, 2026; explanations
rewritten Dec 27. L k is a charged word of the first plane, R k of the second (as in EllisGravity.lean).
A silent set on two pairs of planes is read as a map F from the four directions of one pair to the four of the other: "word P here and word Q
there are matched with sign s" is the equation Q · F · Pᵀ = s · F. For a charged word Pᵀ = -P, for an uncharged one Pᵀ = P. -/
open Matrix
namespace Frame
abbrev M := Matrix (Fin 4) (Fin 4) ℝ
abbrev V := Fin 4 → ℝ
def L0 : M := !![0,-1,0,0; 1,0,0,0; 0,0,0,-1; 0,0,1,0]
def L1 : M := !![0,0,-1,0; 0,0,0,1; 1,0,0,0; 0,-1,0,0]
def L2 : M := !![0,0,0,-1; 0,0,-1,0; 0,1,0,0; 1,0,0,0]
def R0 : M := !![0,-1,0,0; 1,0,0,0; 0,0,0,1; 0,0,-1,0]
def R1 : M := !![0,0,-1,0; 0,0,0,-1; 1,0,0,0; 0,1,0,0]
def R2 : M := !![0,0,0,-1; 0,0,1,0; 0,-1,0,0; 1,0,0,0]
/-- the joint quarter turns of the two planes that leave the full silent set alone; T k = (1 + L k)(1 - R k)/2 -/
def T0 : M := !![1,0,0,0; 0,1,0,0; 0,0,0,-1; 0,0,1,0]
def T1 : M := !![1,0,0,0; 0,0,0,1; 0,0,1,0; 0,-1,0,0]
def T2 : M := !![1,0,0,0; 0,0,-1,0; 0,1,0,0; 0,0,0,1]
/-- the two uncharged words used below: L0·R0 and L1·R1 -/
def P0 : M := !![-1,0,0,0; 0,-1,0,0; 0,0,1,0; 0,0,0,1]
def P1 : M := !![-1,0,0,0; 0,1,0,0; 0,0,-1,0; 0,0,0,1]
/-- the direction that the full silent set leaves alone: L k u = R k u for every k -/
def u : V := ![1,0,0,0]

/-! ## A. One pair of planes -/
/-- the four meanings of one plane, as words: neither, and its three charges -/
def meaning : Fin 4 → M := ![1, L0, L1, L2]
/-- **1. The four directions are the four meanings of one plane, applied to u.** Neither gives u itself. -/
theorem directions_are_meanings (k : Fin 4) : meaning k *ᵥ u = Pi.single k 1 := by
  fin_cases k <;> ext i <;> fin_cases i <;>
    simp [meaning, u, L0, L1, L2, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Pi.single, Function.update, Matrix.one_apply]
theorem turns_are_joint : (2 : ℝ) • T0 = (1 + L0) * (1 - R0) ∧ (2 : ℝ) • T1 = (1 + L1) * (1 - R1) ∧ (2 : ℝ) • T2 = (1 + L2) * (1 - R2) := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [T0, T1, T2, L0, L1, L2, R0, R1, R2, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply] <;> norm_num
theorem words_used : P0 = L0 * R0 ∧ P1 = L1 * R1 := by
  refine ⟨?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [P0, P1, L0, L1, R0, R1, Matrix.mul_apply, Fin.sum_univ_four]
/-- what two joint turns leave alone (used twice) -/
theorem kept_by_turns (E : M) (h0 : E * T0 = T0 * E) (h1 : E * T1 = T1 * E) :
    E = !![E 0 0,0,0,0; 0,E 1 1,0,0; 0,0,E 1 1,0; 0,0,0,E 1 1] := by
  have p := fun x y => congrFun (congrFun h0 x) y
  have q := fun x y => congrFun (congrFun h1 x) y
  simp only [Matrix.mul_apply, Fin.sum_univ_four] at p q
  have p02 := p 0 2; have p03 := p 0 3; have p12 := p 1 2; have p13 := p 1 3; have p20 := p 2 0; have p30 := p 3 0
  have p21 := p 2 1; have p31 := p 3 1; have p22 := p 2 2; have p23 := p 2 3
  have q01 := q 0 1; have q03 := q 0 3; have q10 := q 1 0; have q30 := q 3 0; have q12 := q 1 2; have q32 := q 3 2
  have q21 := q 2 1; have q23 := q 2 3; have q11 := q 1 1; have q13 := q 1 3
  clear p q h0 h1
  simp [T0] at p02 p03 p12 p13 p20 p30 p21 p31 p22 p23
  simp [T1] at q01 q03 q10 q30 q12 q32 q21 q23 q11 q13
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linarith
/-! ## D. The two numbers -/
/-- **2. Any symmetric form that the joint turns leave alone has two numbers:** one for neither, one for the three charges -/
theorem two_numbers (S : M) (h0 : T0ᵀ * S * T0 = S) (h1 : T1ᵀ * S * T1 = S) :
    S = !![S 0 0,0,0,0; 0,S 1 1,0,0; 0,0,S 1 1,0; 0,0,0,S 1 1] := by
  have a0 : T0 * T0ᵀ = 1 := by ext i j; fin_cases i <;> fin_cases j <;> (simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.transpose_apply]; simp [T0, Matrix.one_apply])
  have a1 : T1 * T1ᵀ = 1 := by ext i j; fin_cases i <;> fin_cases j <;> (simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.transpose_apply]; simp [T1, Matrix.one_apply])
  refine kept_by_turns S ?_ ?_
  · calc S * T0 = (T0 * T0ᵀ) * S * T0 := by rw [a0, Matrix.one_mul]
      _ = T0 * (T0ᵀ * S * T0) := by simp only [Matrix.mul_assoc]
      _ = T0 * S := by rw [h0]
  · calc S * T1 = (T1 * T1ᵀ) * S * T1 := by rw [a1, Matrix.one_mul]
      _ = T1 * (T1ᵀ * S * T1) := by simp only [Matrix.mul_assoc]
      _ = T1 * S := by rw [h1]
/-- **3. If the charged words of one plane keep the form too, the two numbers are equal** -/
theorem charged_make_them_equal (S : M) (h : L0ᵀ * S * L0 = S) : S 0 0 = S 1 1 := by
  have p := congrFun (congrFun h 0) 0
  simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.transpose_apply] at p
  simp [L0] at p
  linarith
/-! ## C. Which direction can be pointed to? -/
/-- a turn by a charge of one plane leaves no direction alone, not even up to a number -/
theorem no_direction_without_a_member (v : V) (c : ℝ) (h : L0 *ᵥ v = c • v) : v = 0 := by
  have p := fun i => congrFun h i
  have p0 := p 0; have p1 := p 1; have p2 := p 2; have p3 := p 3
  simp [L0, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at p0 p1 p2 p3
  have k : 0 < c ^ 2 + 1 := by positivity
  have a0 : v 0 = 0 := by have : (c ^ 2 + 1) * v 0 = 0 := by linear_combination -c * p0 + p1
                          exact (mul_eq_zero.1 this).resolve_left k.ne'
  have a2 : v 2 = 0 := by have : (c ^ 2 + 1) * v 2 = 0 := by linear_combination -c * p2 + p3
                          exact (mul_eq_zero.1 this).resolve_left k.ne'
  have a1 : v 1 = 0 := by rw [a0] at p0; linarith
  have a3 : v 3 = 0 := by rw [a2] at p2; linarith
  ext i; fin_cases i <;> simp [a0, a1, a2, a3]
/-- **with the full silent set kept, exactly one direction is left alone by the joint turns: u** -/
theorem only_neither_is_pointed (v : V) (c d : ℝ) (h0 : T0 *ᵥ v = c • v) (h1 : T1 *ᵥ v = d • v) : v = v 0 • u := by
  have p := fun i => congrFun h0 i
  have q := fun i => congrFun h1 i
  have p2 := p 2; have p3 := p 3; have q1 := q 1; have q3 := q 3
  simp [T0, T1, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at p2 p3 q1 q3
  have k : 0 < c ^ 2 + 1 := by positivity
  have k' : 0 < d ^ 2 + 1 := by positivity
  have a2 : v 2 = 0 := by have : (c ^ 2 + 1) * v 2 = 0 := by linear_combination -c * p2 + p3
                          exact (mul_eq_zero.1 this).resolve_left k.ne'
  have a3 : v 3 = 0 := by rw [a2] at p2; linarith
  have a1 : v 1 = 0 := by have : (d ^ 2 + 1) * v 1 = 0 := by linear_combination -q3 - d * q1
                          exact (mul_eq_zero.1 this).resolve_left k'.ne'
  ext i; fin_cases i <;> simp [u, a1, a2, a3]
/-- **one member names two directions:** L0·R0 = -1 leaves those of u and L0 u -/
theorem one_member_names_two (v : V) : P0 *ᵥ v = -v ↔ v = v 0 • u + v 1 • (L0 *ᵥ u) := by
  constructor
  · intro h
    have p2 := congrFun h 2; have p3 := congrFun h 3
    simp [P0, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at p2 p3
    have a2 : v 2 = 0 := by linarith
    have a3 : v 3 = 0 := by linarith
    ext i; fin_cases i <;> simp [u, L0, Matrix.mulVec, dotProduct, Fin.sum_univ_four, a2, a3]
  · intro h
    have e : L0 *ᵥ u = ![0,1,0,0] := by ext i; fin_cases i <;> simp [L0, u, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    have h2 := congrFun h 2; have h3 := congrFun h 3
    rw [e] at h2 h3
    simp [u] at h2 h3
    ext i; fin_cases i <;> simp [P0, Matrix.mulVec, dotProduct, Fin.sum_univ_four, h2, h3]
/-- **three members give the fourth:** a·b here, b'·a' there and b·b' across multiply to a·a'. -/
theorem three_make_the_fourth {A : Type*} [Ring A] (a b b' a' : A) (hb : b * b = -1) (hb' : b' * b' = -1) :
    (a * b) * (b * b') * (b' * a') = a * a' := by
  calc (a * b) * (b * b') * (b' * a') = a * (b * b) * (b' * b') * a' := by noncomm_ring
    _ = a * a' := by rw [hb, hb']; noncomm_ring
/-- a quarter turn by a charged word gives a map: it keeps that word and sends any charged k other to it to a·k -/
theorem a_turn_is_a_frame {A : Type*} [Ring A] (a k : A) (ha : a * a = -1) (h : a * k = -(k * a)) :
    (1 + a) * a = a * (1 + a) ∧ (1 + a) * k = (a * k) * (1 + a) := by
  refine ⟨by noncomm_ring, ?_⟩
  have : a * k * a = k := by rw [h, neg_mul, mul_assoc, ha]; noncomm_ring
  rw [add_mul, one_mul, mul_add, mul_one, this, add_comm]
end Frame
#print axioms Frame.directions_are_meanings
#print axioms Frame.two_numbers
#print axioms Frame.charged_make_them_equal
#print axioms Frame.no_direction_without_a_member
#print axioms Frame.only_neither_is_pointed
#print axioms Frame.one_member_names_two
#print axioms Frame.three_make_the_fourth
#print axioms Frame.a_turn_is_a_frame
