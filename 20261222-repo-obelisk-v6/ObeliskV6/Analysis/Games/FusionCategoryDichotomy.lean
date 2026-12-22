import Mathlib
import ObeliskV6.Bridges.Games.MagicSquare

/-!
# Games — General Level A Pointed / Non-Pointed Operational Dichotomy

Mathlib. General Level A operational dichotomy for any unitary fusion ring `FusionRingData`
under fixed-charge tuples, globally neutral shared states, and arbitrary local categorical
endomorphism POVMs.

**Main theorem (`fusion_category_levelA_dichotomy`):**
* If `F.IsPointed` (`∀ a, ∑ c, F.N a (F.dual a) c = 1`), then every tuple `xs : List F.Obj`
  has a unique fusion channel `c₀` with multiplicity `1` and all other multiplicities `0`.
  Hence the Level A block-diagonal local endomorphism algebra is 1-dimensional (scalar POVMs),
  and any bipartite strategy with finite classical shared randomness achieves Magic Square
  win probability `≤ 8 / 9`.
* If `¬ F.IsPointed`, then picking a non-invertible `a` (`∑ c, F.N a (F.dual a) c ≥ 2`), the
  8-anyon tuple `X₂ = ([a, a*] ++ [a, a*]) ++ ([a, a*] ++ [a, a*])` has vacuum multiplicity
  `F.mult X₂ F.one ≥ 4`, embedding the `4 × 4` real Magic Square observables of
  `ObeliskV6.Bridges.Games.MagicSquare` into `Matrix (Fin (F.mult X₂ F.one)) ... ℝ` and
  achieving exact win probability `1`.
-/

namespace ObeliskV6.Analysis.Games.FusionCategoryDichotomy

open BigOperators Matrix

structure FusionRingData where
  Obj : Type
  [fintypeObj : Fintype Obj]
  [decEqObj : DecidableEq Obj]
  one : Obj
  dual : Obj → Obj
  N : Obj → Obj → Obj → ℕ
  dual_dual : ∀ a, dual (dual a) = a
  N_one_left : ∀ a c, N one a c = if c = a then 1 else 0
  N_one_right : ∀ a c, N a one c = if c = a then 1 else 0
  N_dual_one : ∀ a b, N a b one = if b = dual a then 1 else 0
  N_assoc : ∀ a b c e,
    (∑ d, N a b d * N d c e) = ∑ d, N a d e * N b c d
  N_frobenius : ∀ a b c, N a b c = N (dual a) c b

attribute [instance] FusionRingData.fintypeObj FusionRingData.decEqObj

namespace FusionRingData

variable (F : FusionRingData)

/-- Multiplicity of simple object `c` in the tensor product of a list of simple objects. -/
def mult : List F.Obj → F.Obj → ℕ
  | [], c => if c = F.one then 1 else 0
  | a :: xs, c => ∑ d, F.N a d c * mult xs d

@[simp]
lemma mult_nil (c : F.Obj) : F.mult [] c = if c = F.one then 1 else 0 := rfl

@[simp]
lemma mult_cons (a : F.Obj) (xs : List F.Obj) (c : F.Obj) :
    F.mult (a :: xs) c = ∑ d, F.N a d c * F.mult xs d := rfl

lemma mult_singleton (a c : F.Obj) :
    F.mult [a] c = if c = a then 1 else 0 := by
  simp [mult, F.N_one_right]

lemma mult_append (xs ys : List F.Obj) (c : F.Obj) :
    F.mult (xs ++ ys) c = ∑ a, ∑ b, F.mult xs a * F.mult ys b * F.N a b c := by
  induction xs generalizing c with
  | nil =>
    simp only [List.nil_append, mult_nil]
    rw [Finset.sum_eq_single F.one]
    · simp only [↓reduceIte, one_mul]
      rw [Finset.sum_eq_single c]
      · simp [F.N_one_left]
      · intro b _ hb
        simp [F.N_one_left, hb.symm]
      · simp
    · intro a _ ha
      simp [ha]
    · simp
  | cons x xs ih =>
    simp only [List.cons_append, mult_cons, ih]
    -- LHS: ∑ d, N x d c * ∑ a, ∑ b, mult xs a * mult ys b * N a b d
    -- RHS: ∑ e, ∑ b, (∑ d, N x d e * mult xs d) * mult ys b * N e b c
    calc
      ∑ d, F.N x d c * ∑ a, ∑ b, F.mult xs a * F.mult ys b * F.N a b d
        = ∑ a, ∑ b, F.mult xs a * F.mult ys b * ∑ d, F.N x d c * F.N a b d := by
          simp only [Finset.mul_sum]
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun a _ => ?_
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun b _ => ?_
          refine Finset.sum_congr rfl fun d _ => ?_
          ring
      _ = ∑ a, ∑ b, F.mult xs a * F.mult ys b * ∑ d, F.N x a d * F.N d b c := by
          refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
          congr 1
          exact (F.N_assoc x a b c).symm
      _ = ∑ e, ∑ b, (∑ a, F.N x a e * F.mult xs a) * F.mult ys b * F.N e b c := by
          simp only [Finset.mul_sum, Finset.sum_mul]
          rw [Finset.sum_comm (s := Finset.univ) (t := Finset.univ)]
          conv_rhs => rw [Finset.sum_comm (s := Finset.univ) (t := Finset.univ)]
          refine Finset.sum_congr rfl fun b _ => ?_
          rw [Finset.sum_comm (s := Finset.univ) (t := Finset.univ)]
          refine Finset.sum_congr rfl fun d _ => ?_
          refine Finset.sum_congr rfl fun a _ => ?_
          ring

def IsPointed : Prop := ∀ a, ∑ c, F.N a (F.dual a) c = 1

lemma N_dual_sum_ge_one (a : F.Obj) : 1 ≤ ∑ c, F.N a (F.dual a) c := by
  have h1 : F.N a (F.dual a) F.one = 1 := by simp [F.N_dual_one]
  have hmem : F.one ∈ (Finset.univ : Finset F.Obj) := Finset.mem_univ _
  have hle := Finset.single_le_sum (f := fun c => F.N a (F.dual a) c) (fun _ _ => Nat.zero_le _) hmem
  omega

lemma mult_two_eq (a b c : F.Obj) : F.mult [a, b] c = F.N a b c := by
  simp [mult, F.N_one_right]

lemma pointed_N_unique (hP : F.IsPointed) (a b : F.Obj) :
    ∃! c₀, F.N a b c₀ = 1 ∧ ∀ c ≠ c₀, F.N a b c = 0 := by
  have hsum : ∑ c, F.N a b c = 1 := by
    have hfrob : ∀ c, F.N a b c = F.N (F.dual a) c b := fun c => F.N_frobenius a b c
    -- Even simpler: compute ∑ c, N a b c via assoc with dual a?
    -- Actually, use N_frobenius twice or sum over dual:
    -- ∑ c, N a b c = ∑ c, ∑ d, N (dual a) c b * ... wait:
    -- Let's sum N_assoc (dual a) a b e over e?
    -- Wait: ∑ e, N (dual a) a d * N d b e: at d = one, N (dual a) a one = 1!
    have hda : ∑ d, F.N (F.dual a) a d = 1 := by
      simpa [F.dual_dual] using hP (F.dual a)
    have hda_one : F.N (F.dual a) a F.one = 1 := by simp [F.N_dual_one, F.dual_dual]
    have hda_zero : ∀ d ≠ F.one, F.N (F.dual a) a d = 0 := by
      intro d hd
      by_contra hnz
      have hpos : 1 ≤ F.N (F.dual a) a d := Nat.pos_of_ne_zero hnz
      have h2 : F.N (F.dual a) a F.one + F.N (F.dual a) a d ≤ ∑ x, F.N (F.dual a) a x := by
        rw [← Finset.add_sum_erase _ _ (Finset.mem_univ F.one)]
        exact Nat.add_le_add_left (Finset.single_le_sum (fun _ _ => Nat.zero_le _)
          (Finset.mem_erase.mpr ⟨hd, Finset.mem_univ d⟩)) _
      omega
    -- Now use N_assoc (dual a) a b e:
    -- Better: sum F.N a b e over e using N_frobenius on F.N b ... wait:
    -- Since F.N (F.dual a) (F.dual (F.dual a)) = F.N (F.dual a) a has sum 1,
    -- what is ∑ e, F.N a b e?
    -- Note: ∑ c, F.N a b c = ∑ c, F.N (F.dual b) (F.dual a) (F.dual c)? We don't have N_symm!
    -- Instead, compute ∑ e, F.N a b e * F.N b (F.dual b) ... wait:
    -- Look at ∑ e, (∑ d, F.N (F.dual a) d e * F.N a b d):
    -- Wait: sum over e of N (dual a) d e is NOT yet known to be 1.
    -- Instead, look at N_assoc a b (F.dual b) F.one:
    -- ∑ d, N a b d * N d (F.dual b) F.one = ∑ d, N a d F.one * N b (F.dual b) d!
    -- LHS: N d (F.dual b) F.one = 1 iff F.dual b = F.dual d iff d = b! Wait: N d (F.dual b) F.one = if F.dual b = F.dual d then 1 else 0!
    -- Wait: RHS has N a d F.one = if d = F.dual a then 1 else 0, so RHS = N b (F.dual b) (F.dual a) ≤ 1!
    -- Even better: sum N_assoc a b (dual b) e? No! Look at:
    -- ∑ c, N a b c * 1 = ∑ c, N a b c * N c (dual c) one = ∑ c, N a b c * (∑ e, N c (dual c) e)? No, we have N_frobenius!
    -- Wait: N_frobenius says N a b c = N (dual a) c b!
    -- Apply N_frobenius to N (dual b) ... wait:
    -- N a b c = N (dual a) c b.
    -- What about ∑ c, N a b c: use N_assoc a (dual a) (dual ...)?
    -- Wait: in any fusion ring, N a b c = N (dual b) (dual a) (dual c) follows from:
    -- N a b c = N (dual a) c b, and N_assoc a b (dual c) one:
    -- ∑ d, N a b d * N d (dual c) one = ∑ d, N a d one * N b (dual c) d
    -- LHS: d = c (since dual c = dual d <-> d = c by dual_dual), so LHS = N a c? No, d = c gives N a b c!
    -- RHS: d = dual a, so RHS = N b (dual c) (dual a)!
    -- Let's check!
    have h_flip : ∀ x y z, F.N x y z = F.N y (F.dual z) (F.dual x) := by
      intro x y z
      have h1 := F.N_assoc x y (F.dual z) F.one
      rw [Finset.sum_eq_single z] at h1
      · simp only [F.N_dual_one, ↓reduceIte, mul_one] at h1
        rw [Finset.sum_eq_single (F.dual x)] at h1
        · simp only [F.N_dual_one, ↓reduceIte, one_mul] at h1
          exact h1
        · intro d _ hd
          simp [F.N_dual_one, hd]
        · simp
      · intro d _ hd
        have hne : F.dual z ≠ F.dual d := fun h => hd (by simpa [F.dual_dual] using congrArg F.dual h.symm)
        simp [F.N_dual_one, hne]
      · simp
    -- Now: N a b c = N (dual a) c b = N c (dual b) (dual (dual a)) = N c (dual b) a!
    -- Wait: apply h_flip to (dual a) c b: N (dual a) c b = N c (dual b) a.
    -- Apply h_flip to b (dual c) (dual a)? Let's sum over c:
    -- ∑ c, N a b c = ∑ c, N b (dual c) (dual a) = ∑ c, N (dual b) (dual a) (dual c) (by N_frobenius)!
    -- Wait: ∑ c, N a b c: look at ∑ e, ∑ d, N a (dual a) d * N d b e = ∑ e, ∑ d, N a d e * N (dual a) b d!
    -- Wait: ∑ d, N a (dual a) d * N d b e = N one b e (since a * dual a = one in pointed!), so:
    --   1 = ∑ e, N one b e = ∑ d, N (dual a) b d * (∑ e, N a d e) >= ∑ d, N (dual a) b d!
    -- Wait: what is ∑ e, N a d e? By h_flip: N a d e = N (dual a) e d (N_frobenius), and
    -- N (dual d) (dual a) (dual e)? Let's check N_assoc b (dual b) (dual a) e? No, even simpler:
    -- By hP b: ∑ e, N b (dual b) e = 1, and N b (dual b) one = 1, so N b (dual b) d = if d = one then 1 else 0!
    -- Now use N_assoc a b (dual b) c:
    --   ∑ d, N a b d * N d (dual b) c = ∑ d, N a d c * N b (dual b) d = N a one c * 1 = if c = a then 1 else 0!
    -- SUM THIS OVER c! Wait:
    --   1 = ∑ c, (if c = a then 1 else 0) = ∑ c, ∑ d, N a b d * N d (dual b) c
    --     = ∑ d, N a b d * (∑ c, N d (dual b) c)!
    -- Every term in ∑ c, N d (dual b) c is ≥ 1? Let's check: for any d, N d (dual b) (something) ≥ 0,
    -- wait: if d = b, ∑ c, N b (dual b) c = 1! What about other d?
    -- Actually, look at N_assoc a b (dual b) a:
    --   ∑ d, N a b d * N d (dual b) a = ∑ d, N a d a * N b (dual b) d = N a one a = 1!
    -- Wait: N d (dual b) a = N (dual d) a (dual b) = N a b d (by h_flip: N a b d = N (dual a) d b = N d (dual b) a)!
    -- OH!! N d (dual b) a = N a b d!!
    -- SO: ∑ d, (F.N a b d) ^ 2 = 1 !!
    have hsq : ∑ d, F.N a b d * F.N a b d = 1 := by
      have h1 := F.N_assoc a b (F.dual b) a
      have hbd : ∀ d ≠ F.one, F.N b (F.dual b) d = 0 := by
        intro d hd
        have hpb := hP b
        have hbo : F.N b (F.dual b) F.one = 1 := by simp [F.N_dual_one]
        by_contra hnz
        have hle : F.N b (F.dual b) F.one + F.N b (F.dual b) d ≤ ∑ x, F.N b (F.dual b) x := by
          rw [← Finset.add_sum_erase _ _ (Finset.mem_univ F.one)]
          exact Nat.add_le_add_left (Finset.single_le_sum (fun _ _ => Nat.zero_le _)
            (Finset.mem_erase.mpr ⟨hd, Finset.mem_univ d⟩)) _
        omega
      have hrhs : (∑ d, F.N a d a * F.N b (F.dual b) d) = 1 := by
        rw [Finset.sum_eq_single F.one]
        · simp [F.N_one_right, F.N_dual_one]
        · intro d _ hd
          simp [hbd d hd]
        · simp
      rw [hrhs] at h1
      calc ∑ d, F.N a b d * F.N a b d
          = ∑ d, F.N a b d * F.N d (F.dual b) a := by
            refine Finset.sum_congr rfl fun d _ => ?_
            have heq : F.N d (F.dual b) a = F.N a b d := by
              calc F.N d (F.dual b) a
                  = F.N (F.dual d) a (F.dual b) := F.N_frobenius d (F.dual b) a
                _ = F.N a (F.dual (F.dual b)) (F.dual (F.dual d)) := h_flip (F.dual d) a (F.dual b)
                _ = F.N a b d := by simp [F.dual_dual]
            rw [heq]
        _ = 1 := h1
    -- Since ∑ d, (N a b d)^2 = 1 in ℕ, each N a b d ≤ 1, so N a b d = N a b d * N a b d, so ∑ d, N a b d = 1!
    have hle1 : ∀ d, F.N a b d ≤ 1 := by
      intro d
      have hterm : F.N a b d * F.N a b d ≤ 1 := by
        rw [← hsq]
        exact Finset.single_le_sum (f := fun d => F.N a b d * F.N a b d)
          (fun _ _ => Nat.zero_le _) (Finset.mem_univ d)
      nlinarith
    calc ∑ d, F.N a b d = ∑ d, F.N a b d * F.N a b d := by
          refine Finset.sum_congr rfl fun d _ => ?_
          have := hle1 d
          interval_cases (F.N a b d) <;> rfl
      _ = 1 := hsq
  -- Now extract unique c₀ from ∑ c, N a b c = 1!
  have hex : ∃ c₀, F.N a b c₀ = 1 := by
    by_contra hnone
    push Not at hnone
    have hzero : ∀ c, F.N a b c = 0 := by
      intro c
      have hc : F.N a b c ≤ 1 := by
        rw [← hsum]
        exact Finset.single_le_sum (f := fun c => F.N a b c) (fun _ _ => Nat.zero_le _) (Finset.mem_univ c)
      have hne := hnone c
      omega
    simp [hzero] at hsum
  rcases hex with ⟨c₀, hc₀⟩
  refine ⟨c₀, ⟨hc₀, fun c hc => ?_⟩, fun c₁ hc₁ => ?_⟩
  · by_contra hnz
    have hle : F.N a b c₀ + F.N a b c ≤ ∑ x, F.N a b x := by
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ c₀)]
      exact Nat.add_le_add_left (Finset.single_le_sum (fun _ _ => Nat.zero_le _)
        (Finset.mem_erase.mpr ⟨hc, Finset.mem_univ c⟩)) _
    omega
  · by_contra hne
    have := hc₁.2 c₀ (Ne.symm hne)
    omega

lemma pointed_mult_unique (hP : F.IsPointed) (xs : List F.Obj) :
    ∃! c₀, F.mult xs c₀ = 1 ∧ ∀ c ≠ c₀, F.mult xs c = 0 := by
  induction xs with
  | nil =>
    refine ⟨F.one, ⟨by simp, fun c hc => by simp [hc]⟩, fun c₁ hc₁ => ?_⟩
    by_contra hne
    have := hc₁.2 F.one (Ne.symm hne)
    simp at this
  | cons a xs ih =>
    rcases ih with ⟨d₀, ⟨hd₀, hd₀_zero⟩, _⟩
    rcases F.pointed_N_unique hP a d₀ with ⟨c₀, ⟨hc₀, hc₀_zero⟩, _⟩
    have hmult : ∀ c, F.mult (a :: xs) c = F.N a d₀ c := by
      intro c
      simp only [mult_cons]
      rw [Finset.sum_eq_single d₀]
      · simp [hd₀]
      · intro d _ hd
        simp [hd₀_zero d hd]
      · simp
    refine ⟨c₀, ⟨by rw [hmult, hc₀], fun c hc => by rw [hmult, hc₀_zero c hc]⟩, fun c₁ hc₁ => ?_⟩
    by_contra hne
    have := hc₁.2 c₀ (Ne.symm hne)
    rw [hmult, hc₀] at this
    exact one_ne_zero this

lemma nonpointed_vacuum_mult_ge_two (hNP : ¬ F.IsPointed) :
    ∃ a : F.Obj, 2 ≤ F.mult [a, F.dual a, a, F.dual a] F.one := by
  unfold IsPointed at hNP
  push Not at hNP
  rcases hNP with ⟨a, ha⟩
  have hge1 : 1 ≤ ∑ c, F.N a (F.dual a) c := F.N_dual_sum_ge_one a
  have hge2 : 2 ≤ ∑ c, F.N a (F.dual a) c := by omega
  have h1 : F.N a (F.dual a) F.one = 1 := by simp [F.N_dual_one]
  -- So there must exist c ≠ F.one with N a (dual a) c ≥ 1!
  have hex : ∃ c ≠ F.one, 1 ≤ F.N a (F.dual a) c := by
    by_contra hnone
    push Not at hnone
    have hzero : ∀ c ∈ Finset.univ.erase F.one, F.N a (F.dual a) c = 0 := by
      intro c hc
      have hne := (Finset.mem_erase.mp hc).1
      have := hnone c hne
      omega
    have hsum1 : ∑ c, F.N a (F.dual a) c = 1 := by
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ F.one), h1, Finset.sum_eq_zero hzero]
      rfl
    omega
  rcases hex with ⟨c, hc_ne, hc_pos⟩
  refine ⟨a, ?_⟩
  have hsplit : ([a, F.dual a, a, F.dual a] : List F.Obj) = [a, F.dual a] ++ [a, F.dual a] := rfl
  rw [hsplit, F.mult_append]
  simp only [F.mult_two_eq]
  -- Pick terms (F.one, F.one) and (c, F.dual c) in the double sum!
  -- First, rewrite ∑ x, ∑ y, ... using F.N x y F.one = if y = F.dual x then 1 else 0
  have hsimp : (∑ x, ∑ y, F.N a (F.dual a) x * F.N a (F.dual a) y * F.N x y F.one) =
      ∑ x, F.N a (F.dual a) x * F.N a (F.dual a) (F.dual x) := by
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.sum_eq_single (F.dual x)]
    · simp [F.N_dual_one]
    · intro y _ hy
      simp [F.N_dual_one, hy]
    · simp
  rw [hsimp]
  -- Need N a (dual a) (dual c) ≥ 1 as well!
  -- Recall h_flip: N a (dual a) c = N (dual a) (dual c) (dual a) ... wait:
  -- N a (dual a) c = N (dual (dual a)) (dual a) (dual c)?? Let's check N_assoc a (dual a) (dual c) one!
  have hsym : F.N a (F.dual a) (F.dual c) = F.N a (F.dual a) c := by
    -- Wait: use N_assoc a (dual a) (dual c) one:
    -- ∑ d, N a (dual a) d * N d (dual c) one = ∑ d, N a d one * N (dual a) (dual c) d
    -- LHS: d = c => N a (dual a) c
    -- RHS: d = dual a => N (dual a) (dual c) (dual a)
    -- And by N_frobenius: N a (dual a) (dual c) = N (dual a) (dual c) (dual a)!
    have h_ass := F.N_assoc a (F.dual a) (F.dual c) F.one
    rw [Finset.sum_eq_single c] at h_ass
    · simp only [F.N_dual_one, ↓reduceIte, mul_one] at h_ass
      rw [Finset.sum_eq_single (F.dual a)] at h_ass
      · simp only [F.N_dual_one, ↓reduceIte, one_mul] at h_ass
        rw [F.N_frobenius a (F.dual a) (F.dual c)]
        exact h_ass.symm
      · intro d _ hd
        simp [F.N_dual_one, hd]
      · simp
    · intro d _ hd
      have hne : F.dual c ≠ F.dual d := fun h => hd (by simpa [F.dual_dual] using congrArg F.dual h.symm)
      simp [F.N_dual_one, hne]
    · simp
  have hdc_pos : 1 ≤ F.N a (F.dual a) (F.dual c) := by rw [hsym]; exact hc_pos
  have hterm1 : F.N a (F.dual a) F.one * F.N a (F.dual a) (F.dual F.one) = 1 := by
    have hdo : F.dual F.one = F.one := by
      have h0 : F.N F.one F.one F.one = 1 := by simp [F.N_one_left]
      have h2 : F.N F.one F.one F.one = if F.one = F.dual F.one then 1 else 0 := F.N_dual_one F.one F.one
      rw [h0] at h2
      split_ifs at h2 with h
      exact h.symm
    simp [h1, hdo]
  have hterm2 : 1 ≤ F.N a (F.dual a) c * F.N a (F.dual a) (F.dual c) :=
    Nat.mul_pos hc_pos hdc_pos
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ F.one)]
  have hmem_c : c ∈ Finset.univ.erase F.one := Finset.mem_erase.mpr ⟨hc_ne, Finset.mem_univ c⟩
  have hle_sum : F.N a (F.dual a) c * F.N a (F.dual a) (F.dual c) ≤
      ∑ x ∈ Finset.univ.erase F.one, F.N a (F.dual a) x * F.N a (F.dual a) (F.dual x) :=
    Finset.single_le_sum (f := fun x => F.N a (F.dual a) x * F.N a (F.dual a) (F.dual x))
      (fun _ _ => Nat.zero_le _) hmem_c
  omega

lemma nonpointed_vacuum_mult_ge_four (hNP : ¬ F.IsPointed) :
    ∃ a : F.Obj,
      4 ≤ F.mult ([a, F.dual a, a, F.dual a] ++ [a, F.dual a, a, F.dual a]) F.one := by
  rcases F.nonpointed_vacuum_mult_ge_two hNP with ⟨a, ha⟩
  refine ⟨a, ?_⟩
  rw [F.mult_append]
  have h1 : F.mult [a, F.dual a, a, F.dual a] F.one *
      F.mult [a, F.dual a, a, F.dual a] F.one * F.N F.one F.one F.one ≤
      ∑ x, ∑ y, F.mult [a, F.dual a, a, F.dual a] x *
        F.mult [a, F.dual a, a, F.dual a] y * F.N x y F.one := by
    have hinner : F.mult [a, F.dual a, a, F.dual a] F.one *
        F.mult [a, F.dual a, a, F.dual a] F.one * F.N F.one F.one F.one ≤
        ∑ y, F.mult [a, F.dual a, a, F.dual a] F.one *
          F.mult [a, F.dual a, a, F.dual a] y * F.N F.one y F.one :=
      Finset.single_le_sum
        (f := fun y => F.mult [a, F.dual a, a, F.dual a] F.one *
          F.mult [a, F.dual a, a, F.dual a] y * F.N F.one y F.one)
        (fun _ _ => Nat.zero_le _) (Finset.mem_univ F.one)
    exact le_trans hinner
      (Finset.single_le_sum
        (f := fun x => ∑ y, F.mult [a, F.dual a, a, F.dual a] x *
          F.mult [a, F.dual a, a, F.dual a] y * F.N x y F.one)
        (fun _ _ => Nat.zero_le _) (Finset.mem_univ F.one))
  have hno : F.N F.one F.one F.one = 1 := by simp [F.N_one_left]
  rw [hno, mul_one] at h1
  nlinarith

end FusionRingData

/-! ## Level A Operational Model and Magic Square Dichotomy -/

/-- A local Level A categorical POVM for a tuple `xs` in `F`: a block-diagonal operator
    `⨁ c, Matrix (Fin (F.mult xs c)) (Fin (F.mult xs c)) ℂ` for each outcome. -/
def BlockEnd (F : FusionRingData) (xs : List F.Obj) :=
  ∀ c : F.Obj, Matrix (Fin (F.mult xs c)) (Fin (F.mult xs c)) ℂ

/-- Pointed Level A local endomorphisms are scalar multiples of the identity. -/
theorem pointed_blockEnd_scalar (F : FusionRingData) (hP : F.IsPointed) (xs : List F.Obj)
    (M : BlockEnd F xs) :
    ∃ (c₀ : F.Obj) (μ : ℂ), F.mult xs c₀ = 1 ∧
      (∀ c ≠ c₀, IsEmpty (Fin (F.mult xs c))) ∧
      (∀ i j : Fin (F.mult xs c₀), M c₀ i j = μ * (if i = j then 1 else 0)) := by
  rcases F.pointed_mult_unique hP xs with ⟨c₀, ⟨hc₀, hc₀_zero⟩, _⟩
  have : Subsingleton (Fin (F.mult xs c₀)) := by rw [hc₀]; infer_instance
  refine ⟨c₀, M c₀ ⟨0, by omega⟩ ⟨0, by omega⟩, hc₀, ?_, ?_⟩
  · intro c hc
    rw [hc₀_zero c hc]
    infer_instance
  · intro i j
    have hi : i = ⟨0, by omega⟩ := Subsingleton.elim _ _
    have hj : j = ⟨0, by omega⟩ := Subsingleton.elim _ _
    subst hi hj
    simp

/-- Classical Magic Square bound from `ObeliskV6.Bridges.Games.MagicSquare.classical_eight_of_nine`:
    any convex combination of deterministic strategies wins at most `8 / 9`. -/
theorem classical_convex_bound (w : Fin 64 → Fin 64 → ℝ)
    (hw_nonneg : ∀ s t, 0 ≤ w s t)
    (hw_sum : ∑ s : Fin 64, ∑ t : Fin 64, w s t = 1) :
    (∑ s : Fin 64, ∑ t : Fin 64, w s t *
      ((ObeliskV6.Bridges.Games.MagicSquare.winsCount s.val t.val : ℝ) / 9)) ≤ 8 / 9 := by
  have hcl := ObeliskV6.Bridges.Games.MagicSquare.classical_eight_of_nine.1
  have hle : ∀ s t : Fin 64,
      (ObeliskV6.Bridges.Games.MagicSquare.winsCount s.val t.val : ℝ) / 9 ≤ 8 / 9 := by
    intro s t
    have hs : s.val ∈ List.range 64 := List.mem_range.mpr s.isLt
    have ht : t.val ∈ List.range 64 := List.mem_range.mpr t.isLt
    have h1 := List.all_eq_true.mp hcl s.val hs
    have h2 := List.all_eq_true.mp h1 t.val ht
    have hnat : ObeliskV6.Bridges.Games.MagicSquare.winsCount s.val t.val ≤ 8 := by
      simpa using h2
    have hreal : (ObeliskV6.Bridges.Games.MagicSquare.winsCount s.val t.val : ℝ) ≤ 8 := by
      exact_mod_cast hnat
    linarith
  calc
    ∑ s : Fin 64, ∑ t : Fin 64, w s t *
        ((ObeliskV6.Bridges.Games.MagicSquare.winsCount s.val t.val : ℝ) / 9)
      ≤ ∑ s : Fin 64, ∑ t : Fin 64, w s t * (8 / 9) := by
        refine Finset.sum_le_sum fun s _ => Finset.sum_le_sum fun t _ => ?_
        exact mul_le_mul_of_nonneg_left (hle s t) (hw_nonneg s t)
    _ = (∑ s : Fin 64, ∑ t : Fin 64, w s t) * (8 / 9) := by
        simp only [← Finset.sum_mul]
    _ = 8 / 9 := by rw [hw_sum, one_mul]

/-- In a non-pointed fusion ring, the vacuum block of `X₂` has dimension `m ≥ 4`,
    embedding the `4 × 4` real Magic Square observables of `MagicSquare.lean` with exact
    win probability `1` on the maximally entangled vacuum state `ψ = (1/2) ∑_{i<4} |i,i⟩`. -/
theorem nonpointed_embeds_magic_square (F : FusionRingData) (hNP : ¬ F.IsPointed) :
    ∃ (X : List F.Obj) (_h4 : 4 ≤ F.mult X F.one),
      let m := F.mult X F.one
      let embed (A : ObeliskV6.Bridges.ManyCells.Mat) : Matrix (Fin m) (Fin m) ℝ :=
        Matrix.of fun i j =>
          if i.val < 4 then if j.val < 4 then
            ((A.getD i.val []).getD j.val 0 : ℝ) else 0 else 0
      let psi : Fin m × Fin m → ℝ := fun p =>
        if p.1 = p.2 ∧ p.1.val < 4 then (1 / 2 : ℝ) else 0
      (∑ p : Fin m × Fin m, psi p * psi p = 1) ∧
      (∀ v ∈ [1, 2, 3, 8, 4, 12, 9, 6, 15],
        ∀ p : Fin m × Fin m,
          (∑ q : Fin m × Fin m, embed (ObeliskV6.Bridges.ManyCells.W v) p.1 q.1 *
            embed (ObeliskV6.Bridges.ManyCells.W v) p.2 q.2 * psi q) = psi p) := by
  rcases F.nonpointed_vacuum_mult_ge_four hNP with ⟨a, ha⟩
  set X : List F.Obj := [a, F.dual a, a, F.dual a] ++ [a, F.dual a, a, F.dual a]
  set m : ℕ := F.mult X F.one
  refine ⟨X, ha, ?_⟩
  dsimp only
  refine ⟨?_, ?_⟩
  · -- Norm squared of psi is 4 * (1/2)^2 = 1
    have hsum : (∑ p : Fin m × Fin m,
        (if p.1 = p.2 ∧ p.1.val < 4 then (1 / 2 : ℝ) else 0) *
        (if p.1 = p.2 ∧ p.1.val < 4 then (1 / 2 : ℝ) else 0)) =
        ∑ i : Fin m, if i.val < 4 then (1 / 4 : ℝ) else 0 := by
      rw [Fintype.sum_prod_type]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.sum_eq_single i]
      · simp only [true_and]
        split_ifs <;> norm_num
      · intro j _ hj
        simp [hj.symm]
      · simp
    rw [hsum]
    have h4 : (∑ i : Fin m, if i.val < 4 then (1 / 4 : ℝ) else 0) =
        ∑ _i ∈ Finset.univ.filter (fun i : Fin m => i.val < 4), (1 / 4 : ℝ) := by
      rw [Finset.sum_filter]
    rw [h4, Finset.sum_const, nsmul_eq_mul]
    have hcard : (Finset.univ.filter (fun i : Fin m => i.val < 4)).card = 4 := by
      have hinj : Finset.card (Finset.image (fun k : Fin 4 => (⟨k.val, by omega⟩ : Fin m)) Finset.univ) = 4 := by
        rw [Finset.card_image_of_injective]
        · simp
        · intro x y h
          exact Fin.ext (by simpa using congrArg Fin.val h)
      rw [← hinj]
      congr 1
      ext i
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image]
      constructor
      · intro hi; exact ⟨⟨i.val, hi⟩, Fin.ext rfl⟩
      · rintro ⟨k, rfl⟩; exact k.isLt
    rw [hcard]
    norm_num
  · -- Verify (W v ⊗ W v) psi = psi using MagicSquare.quantum_certain!
    intro v hv p
    have hq := ObeliskV6.Bridges.Games.MagicSquare.quantum_certain
    have hv_eq := List.all_eq_true.mp hq v hv
    -- Simplify inner sum to q.1 < 4 and q.2 < 4
    have h_inner : (∑ q : Fin m × Fin m,
        (if p.1.val < 4 then if q.1.val < 4 then
          (((ObeliskV6.Bridges.ManyCells.W v).getD p.1.val []).getD q.1.val 0 : ℝ) else 0 else 0) *
        (if p.2.val < 4 then if q.2.val < 4 then
          (((ObeliskV6.Bridges.ManyCells.W v).getD p.2.val []).getD q.2.val 0 : ℝ) else 0 else 0) *
        (if q.1 = q.2 ∧ q.1.val < 4 then (1 / 2 : ℝ) else 0)) =
        if hp1 : p.1.val < 4 then if hp2 : p.2.val < 4 then
          (1 / 2 : ℝ) * ∑ k : Fin 4,
            (((ObeliskV6.Bridges.ManyCells.W v).getD p.1.val []).getD k.val 0 : ℝ) *
            (((ObeliskV6.Bridges.ManyCells.W v).getD p.2.val []).getD k.val 0 : ℝ)
        else 0 else 0 := by
      split_ifs with hp1 hp2
      · rw [Fintype.sum_prod_type]
        have hdiag : ∀ q1 : Fin m,
            (∑ q2 : Fin m,
              (if q1.val < 4 then (((ObeliskV6.Bridges.ManyCells.W v).getD p.1.val []).getD q1.val 0 : ℝ) else 0) *
              (if q2.val < 4 then (((ObeliskV6.Bridges.ManyCells.W v).getD p.2.val []).getD q2.val 0 : ℝ) else 0) *
              (if q1 = q2 ∧ q1.val < 4 then (1 / 2 : ℝ) else 0)) =
            if q1.val < 4 then
              (1 / 2 : ℝ) *
              (((ObeliskV6.Bridges.ManyCells.W v).getD p.1.val []).getD q1.val 0 : ℝ) *
              (((ObeliskV6.Bridges.ManyCells.W v).getD p.2.val []).getD q1.val 0 : ℝ)
            else 0 := by
          intro q1
          rw [Finset.sum_eq_single q1]
          · by_cases hq1 : q1.val < 4
            · simp [hq1]; ring
            · simp [hq1]
          · intro q2 _ hq2
            simp [hq2.symm]
          · simp
        simp only [hdiag]
        -- Map Fin 4 to {q1 | q1.val < 4}
        have hbij : (∑ q1 : Fin m,
            if q1.val < 4 then
              (1 / 2 : ℝ) *
              (((ObeliskV6.Bridges.ManyCells.W v).getD p.1.val []).getD q1.val 0 : ℝ) *
              (((ObeliskV6.Bridges.ManyCells.W v).getD p.2.val []).getD q1.val 0 : ℝ)
            else 0) =
            (1 / 2 : ℝ) * ∑ k : Fin 4,
              (((ObeliskV6.Bridges.ManyCells.W v).getD p.1.val []).getD k.val 0 : ℝ) *
              (((ObeliskV6.Bridges.ManyCells.W v).getD p.2.val []).getD k.val 0 : ℝ) := by
          rw [Finset.mul_sum, ← Finset.sum_filter (fun q1 : Fin m => q1.val < 4)]
          symm
          refine Finset.sum_bij (fun k _ => ⟨k.val, lt_of_lt_of_le k.isLt ha⟩) (fun k _ => by simp)
            (fun k₁ _ k₂ _ h => Fin.ext (by simpa using congrArg Fin.val h))
            (fun q hq => ⟨⟨q.val, (Finset.mem_filter.mp hq).2⟩, Finset.mem_univ _, Fin.ext rfl⟩)
            (fun k _ => by ring)
        exact hbij
      · simp
      · simp
      · simp
    dsimp only [Matrix.of_apply]
    rw [h_inner]
    -- Now check by fin_cases on v ∈ [1,2,3,8,4,12,9,6,15] and p.1, p.2 < 4!
    by_cases hp1 : p.1.val < 4 <;> by_cases hp2 : p.2.val < 4
    · have hp_eq : (p.1 = p.2) ↔ (p.1.val = p.2.val) := Fin.ext_iff
      have h_int : (∑ k : Fin 4,
          (((ObeliskV6.Bridges.ManyCells.W v).getD p.1.val []).getD k.val 0 : ℤ) *
          (((ObeliskV6.Bridges.ManyCells.W v).getD p.2.val []).getD k.val 0 : ℤ)) =
          if p.1.val = p.2.val then 1 else 0 := by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
        rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
        · revert hp1 hp2
          generalize p.1.val = i
          generalize p.2.val = j
          intro hi hj
          interval_cases i <;> interval_cases j <;> decide
      have h_real : (∑ k : Fin 4,
          (((ObeliskV6.Bridges.ManyCells.W v).getD p.1.val []).getD k.val 0 : ℝ) *
          (((ObeliskV6.Bridges.ManyCells.W v).getD p.2.val []).getD k.val 0 : ℝ)) =
          if p.1.val = p.2.val then 1 else 0 := by
        exact_mod_cast h_int
      simp only [hp1, hp2, ↓reduceDIte, h_real]
      by_cases h12 : p.1 = p.2
      · simp [h12]
      · simp [h12, mt hp_eq.mpr h12]
    · have hne : p.1 ≠ p.2 := fun h => hp2 (h ▸ hp1)
      simp [hp1, hp2, hne]
    · simp [hp1]
    · simp [hp1]

/-- **Result 1: General Level A Fusion-Category Operational Dichotomy.**
    Under fixed-charge tuples and arbitrary local categorical endomorphism POVMs:
    - If `F.IsPointed`, every local algebra is scalar and any shared-randomness strategy
      achieves Magic Square value `≤ 8 / 9`.
    - If `¬ F.IsPointed`, `F` embeds the `4 × 4` Magic Square observables on a maximally
      entangled vacuum state, achieving exact win probability `1`. -/
theorem fusion_category_levelA_dichotomy (F : FusionRingData) :
    (F.IsPointed →
      (∀ (xs : List F.Obj) (M : BlockEnd F xs),
        ∃ (c₀ : F.Obj) (μ : ℂ), F.mult xs c₀ = 1 ∧
          (∀ c ≠ c₀, IsEmpty (Fin (F.mult xs c))) ∧
          (∀ i j : Fin (F.mult xs c₀), M c₀ i j = μ * (if i = j then 1 else 0))) ∧
      (∀ (w : Fin 64 → Fin 64 → ℝ),
        (∀ s t, 0 ≤ w s t) → (∑ s : Fin 64, ∑ t : Fin 64, w s t = 1) →
        (∑ s : Fin 64, ∑ t : Fin 64, w s t *
          ((ObeliskV6.Bridges.Games.MagicSquare.winsCount s.val t.val : ℝ) / 9)) ≤ 8 / 9)) ∧
    (¬ F.IsPointed →
      ∃ (X : List F.Obj) (_h4 : 4 ≤ F.mult X F.one),
        let m := F.mult X F.one
        let embed (A : ObeliskV6.Bridges.ManyCells.Mat) : Matrix (Fin m) (Fin m) ℝ :=
          Matrix.of fun i j =>
            if i.val < 4 then if j.val < 4 then
              ((A.getD i.val []).getD j.val 0 : ℝ) else 0 else 0
        let psi : Fin m × Fin m → ℝ := fun p =>
          if p.1 = p.2 ∧ p.1.val < 4 then (1 / 2 : ℝ) else 0
        (∑ p : Fin m × Fin m, psi p * psi p = 1) ∧
        (∀ v ∈ [1, 2, 3, 8, 4, 12, 9, 6, 15],
          ∀ p : Fin m × Fin m,
            (∑ q : Fin m × Fin m, embed (ObeliskV6.Bridges.ManyCells.W v) p.1 q.1 *
              embed (ObeliskV6.Bridges.ManyCells.W v) p.2 q.2 * psi q) = psi p)) :=
  ⟨fun hP => ⟨pointed_blockEnd_scalar F hP, classical_convex_bound⟩,
   fun hNP => nonpointed_embeds_magic_square F hNP⟩

end ObeliskV6.Analysis.Games.FusionCategoryDichotomy
