import Mathlib
/-! # Four charge planes in two pairs: which maps their full silent sets give. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 26, 2026;
explanations rewritten Dec 27. L k is a charged word of the first plane, R k of the second (as in EllisGravity.lean).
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

/-- a map that commutes with every charged word here is a number -/
theorem kept_by_charged (F : M) (h0 : F * L0 = L0 * F) (h1 : F * L1 = L1 * F) (g0 : F * R0 = R0 * F) (g1 : F * R1 = R1 * F) :
    F = !![F 0 0,0,0,0; 0,F 0 0,0,0; 0,0,F 0 0,0; 0,0,0,F 0 0] := by
  have p := fun x y => congrFun (congrFun h0 x) y
  have q := fun x y => congrFun (congrFun h1 x) y
  have r := fun x y => congrFun (congrFun g0 x) y
  have s := fun x y => congrFun (congrFun g1 x) y
  simp only [Matrix.mul_apply, Fin.sum_univ_four] at p q r s
  have p00 := p 0 0; have p01 := p 0 1; have p02 := p 0 2; have p03 := p 0 3; have p20 := p 2 0; have p21 := p 2 1; have p22 := p 2 2; have p23 := p 2 3
  have r00 := r 0 0; have r01 := r 0 1; have r02 := r 0 2; have r03 := r 0 3; have r20 := r 2 0; have r21 := r 2 1; have r22 := r 2 2; have r23 := r 2 3
  have q00 := q 0 0; have q01 := q 0 1; have q02 := q 0 2; have q03 := q 0 3; have q10 := q 1 0; have q11 := q 1 1; have q12 := q 1 2; have q13 := q 1 3
  have s00 := s 0 0; have s01 := s 0 1; have s02 := s 0 2; have s03 := s 0 3; have s10 := s 1 0; have s11 := s 1 1; have s12 := s 1 2; have s13 := s 1 3
  clear p q r s h0 h1 g0 g1
  simp [L0] at p00 p01 p02 p03 p20 p21 p22 p23
  simp [R0] at r00 r01 r02 r03 r20 r21 r22 r23
  simp [L1] at q00 q01 q02 q03 q10 q11 q12 q13
  simp [R1] at s00 s01 s02 s03 s10 s11 s12 s13
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linarith
/-! ## B. Between the two pairs. Four kinds of full silent set (four independent members, step 66). -/
theorem unit0 : L0ᵀ * L0 = 1 ∧ L1ᵀ * L1 = 1 := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;> (simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.transpose_apply]; simp [L0, L1, Matrix.one_apply])
theorem unit1 : R0ᵀ * R0 = 1 ∧ R1ᵀ * R1 = 1 := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;> (simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.transpose_apply]; simp [R0, R1, Matrix.one_apply])
theorem member_is_commuting (A F : M) (h : A * F * Aᵀ = F) (a : Aᵀ * A = 1) : F * A = A * F := by
  calc F * A = A * F * Aᵀ * A := by rw [h]
    _ = A * F := by rw [Matrix.mul_assoc, a, Matrix.mul_one]
/-- **4. All members across, first plane with first, second with second: the whole map, up to one number.** -/
theorem members_across (F : M) (a0 : L0 * F * L0ᵀ = F) (a1 : L1 * F * L1ᵀ = F) (b0 : R0 * F * R0ᵀ = F) (b1 : R1 * F * R1ᵀ = F) :
    F = !![F 0 0,0,0,0; 0,F 0 0,0,0; 0,0,F 0 0,0; 0,0,0,F 0 0] :=
  kept_by_charged F (member_is_commuting _ _ a0 unit0.1) (member_is_commuting _ _ a1 unit0.2) (member_is_commuting _ _ b0 unit1.1) (member_is_commuting _ _ b1 unit1.2)
/-- **for any matchings:** if one map G fits the members across, every other is a multiple of it -/
theorem frame_is_unique (F G H : M) (gh : G * H = 1) (hg : H * G = 1) (L0' L1' R0' R1' : M)
    (g0 : G * L0 = L0' * G) (g1 : G * L1 = L1' * G) (g2 : G * R0 = R0' * G) (g3 : G * R1 = R1' * G)
    (f0 : F * L0 = L0' * F) (f1 : F * L1 = L1' * F) (f2 : F * R0 = R0' * F) (f3 : F * R1 = R1' * F) : ∃ c : ℝ, F = c • G := by
  have key : ∀ P P' : M, G * P = P' * G → F * P = P' * F → (H * F) * P = P * (H * F) := by
    intro P P' g f
    calc (H * F) * P = H * (F * P) := Matrix.mul_assoc _ _ _
      _ = H * (P' * (G * H) * F) := by rw [f, gh, Matrix.mul_one]
      _ = H * (P' * G) * (H * F) := by simp only [Matrix.mul_assoc]
      _ = (H * G) * P * (H * F) := by rw [← g]; simp only [Matrix.mul_assoc]
      _ = P * (H * F) := by rw [hg, Matrix.one_mul]
  have e := kept_by_charged (H * F) (key _ _ g0 f0) (key _ _ g1 f1) (key _ _ g2 f2) (key _ _ g3 f3)
  refine ⟨(H * F) 0 0, ?_⟩
  have e' : H * F = (H * F) 0 0 • (1 : M) := by
    conv_lhs => rw [e]
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.one_apply]
  calc F = (G * H) * F := by rw [gh, Matrix.one_mul]
    _ = G * (H * F) := Matrix.mul_assoc _ _ _
    _ = _ := by rw [e']; simp
/-- **a map that fits members across carries u here to u there** -/
theorem frame_carries_full_set (F : M) (LL RR : Fin 3 → M) (LL' RR' : Fin 3 → M) (v v' : V)
    (hv : ∀ k, LL k *ᵥ v = RR k *ᵥ v) (line : ∀ w, (∀ k, LL' k *ᵥ w = RR' k *ᵥ w) → ∃ c : ℝ, w = c • v')
    (fl : ∀ k, F * LL k = LL' k * F) (fr : ∀ k, F * RR k = RR' k * F) : ∃ c : ℝ, F *ᵥ v = c • v' := by
  refine line _ fun k => ?_
  rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, ← fl, ← fr, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hv]
/-- **5. All members inside the two pairs: only u goes over.** Each pair has a full silent set, and nothing is matched across. -/
theorem members_inside (F : M) (a0 : P0 * F = -F) (a1 : P1 * F = -F) (b0 : F * P0ᵀ = -F) (b1 : F * P1ᵀ = -F) :
    F = !![F 0 0,0,0,0; 0,0,0,0; 0,0,0,0; 0,0,0,0] := by
  have p := fun x y => congrFun (congrFun a0 x) y
  have q := fun x y => congrFun (congrFun a1 x) y
  have r := fun x y => congrFun (congrFun b0 x) y
  have s := fun x y => congrFun (congrFun b1 x) y
  simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.neg_apply, Matrix.transpose_apply] at p q r s
  have p2 := p 2; have p3 := p 3; have q1 := q 1; have r0 := r 0; have s0 := s 0
  simp [P0] at p2 p3
  simp [P1] at q1
  have r02 := r0 2; have r03 := r0 3; have s01 := s0 1
  simp [P0] at r02 r03
  simp [P1] at s01
  have p20 := p2 0; have p21 := p2 1; have p22 := p2 2; have p23 := p2 3
  have p30 := p3 0; have p31 := p3 1; have p32 := p3 2; have p33 := p3 3
  have q10 := q1 0; have q11 := q1 1; have q12 := q1 2; have q13 := q1 3
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linarith
/-- **6. One meaning on all four planes: u and one more direction go over.** One member inside each pair, one across, and one on all four. -/
theorem one_shared_meaning (F : M) (a : P0 * F = -F) (b : F * P0ᵀ = -F) (c : L0 * F * L0ᵀ = F) (d : P1 * F * P1ᵀ = F) :
    F = !![F 0 0,0,0,0; 0,F 0 0,0,0; 0,0,0,0; 0,0,0,0] := by
  have p := fun x y => congrFun (congrFun a x) y
  have r := fun x y => congrFun (congrFun b x) y
  have s := fun x y => congrFun (congrFun c x) y
  have t := fun x y => congrFun (congrFun d x) y
  simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.neg_apply, Matrix.transpose_apply] at p r s t
  have p20 := p 2 0; have p21 := p 2 1; have p22 := p 2 2; have p23 := p 2 3
  have p30 := p 3 0; have p31 := p 3 1; have p32 := p 3 2; have p33 := p 3 3
  have r02 := r 0 2; have r03 := r 0 3; have r12 := r 1 2; have r13 := r 1 3
  have s11 := s 1 1; have t01 := t 0 1; have t10 := t 1 0
  clear p r s t a b c d
  simp [P0] at p20 p21 p22 p23 p30 p31 p32 p33 r02 r03 r12 r13
  simp [L0] at s11
  simp [P1] at t01 t10
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linarith
/-- **6b. Leave out the member on all four, and the map between those two directions is open by one turn.** That turn is made by the shared meaning,
the kept item (step 68). -/
theorem three_members_leave_a_turn (F : M) (a : P0 * F = -F) (b : F * P0ᵀ = -F) (c : L0 * F * L0ᵀ = F) :
    F = !![F 0 0,F 0 1,0,0; -F 0 1,F 0 0,0,0; 0,0,0,0; 0,0,0,0] := by
  have p := fun x y => congrFun (congrFun a x) y
  have r := fun x y => congrFun (congrFun b x) y
  have s := fun x y => congrFun (congrFun c x) y
  simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.neg_apply, Matrix.transpose_apply] at p r s
  have p20 := p 2 0; have p21 := p 2 1; have p22 := p 2 2; have p23 := p 2 3
  have p30 := p 3 0; have p31 := p 3 1; have p32 := p 3 2; have p33 := p 3 3
  have r02 := r 0 2; have r03 := r 0 3; have r12 := r 1 2; have r13 := r 1 3
  have s11 := s 1 1; have s10 := s 1 0
  clear p r s a b c
  simp [P0] at p20 p21 p22 p23 p30 p31 p32 p33 r02 r03 r12 r13
  simp [L0] at s11 s10
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linarith
/-- **7. Members crossed, first with second and second with first: the map is a mirror.** A matching keeps products, so the values are -1. -/
theorem members_crossed (F : M) (a0 : R0 * F * L0ᵀ = -F) (a1 : R1 * F * L1ᵀ = -F) (b0 : L0 * F * R0ᵀ = -F) (b1 : L1 * F * R1ᵀ = -F) :
    F = !![F 0 0,0,0,0; 0,-F 0 0,0,0; 0,0,-F 0 0,0; 0,0,0,-F 0 0] := by
  have p := fun x y => congrFun (congrFun a0 x) y
  have q := fun x y => congrFun (congrFun a1 x) y
  have r := fun x y => congrFun (congrFun b0 x) y
  have s := fun x y => congrFun (congrFun b1 x) y
  simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.neg_apply, Matrix.transpose_apply] at p q r s
  have p00 := p 0 0; have p01 := p 0 1; have p02 := p 0 2; have p03 := p 0 3; have p20 := p 2 0; have p21 := p 2 1; have p22 := p 2 2; have p23 := p 2 3
  have r02 := r 0 2; have r03 := r 0 3; have r20 := r 2 0; have r21 := r 2 1; have r22 := r 2 2; have r23 := r 2 3
  have q00 := q 0 0; have q01 := q 0 1; have q02 := q 0 2; have q03 := q 0 3; have q10 := q 1 0; have q11 := q 1 1; have q12 := q 1 2; have q13 := q 1 3
  have s01 := s 0 1; have s03 := s 0 3; have s10 := s 1 0; have s11 := s 1 1; have s12 := s 1 2; have s13 := s 1 3
  clear p q r s a0 a1 b0 b1
  simp [L0, R0] at p00 p01 p02 p03 p20 p21 p22 p23 r02 r03 r20 r21 r22 r23
  simp [L1, R1] at q00 q01 q02 q03 q10 q11 q12 q13 s01 s03 s10 s11 s12 s13
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linarith
/-- its determinant is negative, so it is a mirror and no turn -/
theorem crossed_is_a_mirror (c : ℝ) (h : c ≠ 0) : (!![c,0,0,0; 0,-c,0,0; 0,0,-c,0; 0,0,0,-c] : M).det < 0 := by
  have e : (!![c,0,0,0; 0,-c,0,0; 0,0,-c,0; 0,0,0,-c] : M) = Matrix.diagonal ![c,-c,-c,-c] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.diagonal]
  have k : 0 < c ^ 2 * c ^ 2 := by positivity
  rw [e, Matrix.det_diagonal, Fin.prod_univ_four]
  simp
  nlinarith
/-- **a pair with a full silent set inside has no member across** (step 68)**:** both together leave no map -/
theorem inside_or_across (F : M) (h : F = !![F 0 0,0,0,0; 0,0,0,0; 0,0,0,0; 0,0,0,0]) (c : L0 * F * L0ᵀ = F) : F = 0 := by
  have s := congrFun (congrFun c 0) 0
  have f11 : F 1 1 = 0 := by rw [h]; rfl
  simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.transpose_apply] at s
  simp [L0, f11] at s
  rw [h, ← s]; ext i j; fin_cases i <;> fin_cases j <;> rfl
/-! ## E. The 24 matchings of step 66 are made of quarter turns (so each has a map, by `a_turn_is_a_frame`) -/
/-- a matching as a list: where each of the three meanings goes, and whether its sign flips -/
abbrev Tr := List (Fin 3 × Bool)
/-- the quarter turn by k: k stays, the other two trade places, one with a flip -/
def q : Fin 3 → Tr := ![[(0,false),(2,false),(1,true)], [(2,true),(1,false),(0,false)], [(1,false),(0,true),(2,false)]]
def after (s t : Tr) : Tr := t.map fun p => let r := s.getD p.1.val (0, false); (r.1, xor r.2 p.2)
def grow (l : List Tr) : List Tr := (l ++ l.flatMap fun t => [after (q 0) t, after (q 1) t, after (q 2) t]).dedup
def start : List Tr := [[(0,false),(1,false),(2,false)]]
theorem turns_make_twenty_four : (grow (grow (grow (grow start)))).length = 24 ∧ (grow (grow (grow (grow (grow start))))).length = 24 := by
  constructor <;> decide +kernel
end Frame
#print axioms Frame.members_across
#print axioms Frame.frame_is_unique
#print axioms Frame.frame_carries_full_set
#print axioms Frame.members_inside
#print axioms Frame.one_shared_meaning
#print axioms Frame.three_members_leave_a_turn
#print axioms Frame.members_crossed
#print axioms Frame.crossed_is_a_mirror
#print axioms Frame.inside_or_across
#print axioms Frame.turns_make_twenty_four
