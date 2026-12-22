/-
ADDED candidate mathematics, adopts nothing (tracker #226, interface closure).

Agent-written 2026-11-14 by the worker session on branch claude/obelisk-breakthrough-ff14e7.
A standalone file: it is not part of the Lean build of the repository and imports only Mathlib.

What is formalised, for records/runs/20261114-interface-closure/ (statement numbers of STATEMENTS.md):

* `interface_lower_bound` (I4): the lower bound on the number of numbers in a closed observation
  from which the masses of two sectors can be read, for any finite set of cells, in the form the
  derivation uses.  A law is a table of rates `Q y x` (from `x` to `y`) that are not negative off
  the diagonal and whose columns sum to zero.  Each sector is graded by a level: a cell of level 0
  has a rate out of its sector; a cell of positive level moves only inside its sector, never down
  by more than one level, and has a move down exactly one level.  No rate goes straight between
  the two sectors.  A pattern `π`, positive everywhere, is at rest under the law (for an
  irreducible law such a pattern exists; that standard fact is NOT formalised here and is a
  hypothesis of the theorem).  Then every subspace of readings that contains the two sector
  indicators and is carried into itself by the law has dimension at least `a + b + 3`, where
  levels `0..a` occur in the first sector and `0..b` in the second.
* `own_sector`, `other_sector`: the two facts about the successive readings `χ Q^k` on which the
  bound rests (zero above the diagonal of levels, negative on it; zero on the other sector for
  one step longer).
* `level_le`, `level_attained`, `level_zero_depth`, `level_down`, `level_up`, `level_surface`,
  `level_surface_last` (I9 (a)): the arithmetic of the level `min (d - 1) (D - u)` of an outside
  cell on a board with `n` bands, for every `n`: its values, where it is zero, and that every
  cell has a neighbour one level down and one level up where those exist.

What is not formalised: the existence of the resting pattern for an irreducible law; that the
levels defined by "least number of moves to a cell that can leave" satisfy the grading (immediate
from the definition); the passage from I9 (a) to the law of I9 (b); statements I2, I3, I5 to I8.
Nothing here gives a meaning to any word of the theory.
-/
import Mathlib

namespace InterfaceClosure

/-! ## The level of an outside cell (I9 (a)) -/

/-- The level of the outside cell `(i, j)`, `j < i < n`, on a board with `n` bands: with depth
`d = i - j`, `u = min j (n - 1 - i)` and `D = (n - 2) / 2`, it is `min (d - 1) (D - u)`. -/
def level (n i j : ℕ) : ℕ := min (i - j - 1) ((n - 2) / 2 - min j (n - 1 - i))

theorem level_le (n i j : ℕ) : level n i j ≤ (n - 2) / 2 := by
  unfold level; omega

/-- Every value `0..D` is taken (on the edge `j = 0`). -/
theorem level_attained (n k : ℕ) (hn : 3 ≤ n) (hk : k ≤ (n - 2) / 2) :
    k + 1 < n ∧ level n (k + 1) 0 = k := by
  unfold level; omega

/-- A cell of level 0 has depth 1 or 2. -/
theorem level_zero_depth (n i j : ℕ) (hj : j < i) (hi : i < n) (h : level n i j = 0) :
    i - j ≤ 2 := by
  unfold level at h; omega

/-- A cell of level at least 1 has a neighbour on the outside exactly one level down:
`(i - 1, j)` (a link) or `(i - 1, j + 1)` (a paired move). -/
theorem level_down (n i j : ℕ) (hj : j < i) (hi : i < n) (h : 1 ≤ level n i j) :
    (j < i - 1 ∧ level n (i - 1) j + 1 = level n i j) ∨
    (j + 1 < i - 1 ∧ level n (i - 1) (j + 1) + 1 = level n i j) := by
  unfold level at *; omega

/-- A cell of level below `D` has a neighbour on the outside exactly one level up:
`(i + 1, j)` or `(i, j - 1)` (both links). -/
theorem level_up (n i j : ℕ) (hj : j < i) (hi : i < n) (h : level n i j < (n - 2) / 2) :
    (i + 1 < n ∧ level n (i + 1) j = level n i j + 1) ∨
    (1 ≤ j ∧ level n i (j - 1) = level n i j + 1) := by
  unfold level at *; omega

/-- Every surface cell `(k, k)` but the last has the outside neighbour `(k + 1, k)`, of level 0. -/
theorem level_surface (n k : ℕ) : level n (k + 1) k = 0 := by
  unfold level; omega

/-- The last surface cell `(n - 1, n - 1)` has the outside neighbour `(n - 1, n - 2)`, of level 0. -/
theorem level_surface_last (n : ℕ) : level n (n - 1) (n - 2) = 0 := by
  unfold level; omega

/-! ## The lower bound (I4) -/

open Finset

variable {X : Type*} [Fintype X] [DecidableEq X]

/-- A law on the finite set `X`: `Q y x` is the rate from `x` to `y` when `y ≠ x`; these are not
negative, and every column sums to zero (the total is kept). -/
structure IsLaw (Q : X → X → ℝ) : Prop where
  nonneg : ∀ x y, y ≠ x → 0 ≤ Q y x
  conserve : ∀ x, ∑ y, Q y x = 0

/-- The reading `h` moved one step by the law: the row vector `h Q`. -/
def step (Q : X → X → ℝ) (h : X → ℝ) : X → ℝ := fun x => ∑ y, h y * Q y x

/-- The reading `h Q^k`. -/
def iter (Q : X → X → ℝ) (h : X → ℝ) : ℕ → X → ℝ
  | 0 => h
  | k + 1 => step Q (iter Q h k)

/-- The indicator of a set of cells: the reading "how much sits on `A`". -/
def ind (A : Finset X) : X → ℝ := fun x => if x ∈ A then 1 else 0

/-- `A` is graded by `lev`: a cell of level 0 has a rate out of `A`; a cell of positive level
moves only inside `A`, never down by more than one level, and has a move down exactly one level. -/
structure Graded (Q : X → X → ℝ) (A : Finset X) (lev : X → ℕ) : Prop where
  exit : ∀ x ∈ A, lev x = 0 → ∃ y, y ∉ A ∧ 0 < Q y x
  inside : ∀ x ∈ A, 0 < lev x → ∀ y, y ≠ x → 0 < Q y x → y ∈ A ∧ lev x ≤ lev y + 1
  down : ∀ x ∈ A, 0 < lev x → ∃ y ∈ A, lev y + 1 = lev x ∧ 0 < Q y x

/-- On its own sector the reading `χ_A Q^(k+1)` is zero on the cells of level above `k` and
negative on the cells of level `k`. -/
theorem own_sector {Q : X → X → ℝ} (hQ : IsLaw Q) {A : Finset X} {lev : X → ℕ}
    (hA : Graded Q A lev) :
    ∀ k : ℕ, ∀ x ∈ A, (k + 1 ≤ lev x → iter Q (ind A) (k + 1) x = 0) ∧
      (lev x = k → iter Q (ind A) (k + 1) x < 0) := by
  intro k
  induction k with
  | zero =>
    intro x hx
    have hval : iter Q (ind A) 1 x = ∑ y, ind A y * Q y x := rfl
    constructor
    · intro hl
      have hc : ∑ y, ind A y * Q y x = ∑ y, Q y x := by
        apply Finset.sum_congr rfl
        intro y _
        by_cases hy : y ∈ A
        · simp [ind, hy]
        · have hne : y ≠ x := fun h => hy (h ▸ hx)
          have h0 : Q y x = 0 := by
            by_contra hq
            have hpos : 0 < Q y x := lt_of_le_of_ne (hQ.nonneg x y hne) (Ne.symm hq)
            exact hy (hA.inside x hx (by omega) y hne hpos).1
          simp [ind, hy, h0]
      rw [hval, hc]
      exact hQ.conserve x
    · intro hl
      rw [hval]
      obtain ⟨y0, hy0, hq0⟩ := hA.exit x hx hl
      have hsplit : ∑ y, (1 - ind A y) * Q y x = - ∑ y, ind A y * Q y x := by
        have h1 : ∑ y, (1 - ind A y) * Q y x = ∑ y, Q y x - ∑ y, ind A y * Q y x := by
          rw [← Finset.sum_sub_distrib]
          apply Finset.sum_congr rfl
          intro y _
          ring
        rw [h1, hQ.conserve x]
        ring
      have hpos : 0 < ∑ y, (1 - ind A y) * Q y x := by
        apply Finset.sum_pos'
        · intro y _
          by_cases hy : y ∈ A
          · simp [ind, hy]
          · have hne : y ≠ x := fun h => hy (h ▸ hx)
            have := hQ.nonneg x y hne
            simp [ind, hy, this]
        · refine ⟨y0, Finset.mem_univ _, ?_⟩
          simp [ind, hy0, hq0]
      linarith
  | succ k ih =>
    intro x hx
    have hval : iter Q (ind A) (k + 1 + 1) x = ∑ y, iter Q (ind A) (k + 1) y * Q y x := rfl
    have hterm : ∀ y, k + 1 ≤ lev x → iter Q (ind A) (k + 1) y * Q y x ≤ 0 ∧
        (k + 2 ≤ lev x → iter Q (ind A) (k + 1) y * Q y x = 0) := by
      intro y hl
      by_cases hyx : y = x
      · rw [hyx, (ih x hx).1 hl]
        simp
      · by_cases hq : Q y x = 0
        · simp [hq]
        · have hpos : 0 < Q y x := lt_of_le_of_ne (hQ.nonneg x y hyx) (Ne.symm hq)
          obtain ⟨hyA, hlev⟩ := hA.inside x hx (by omega) y hyx hpos
          constructor
          · by_cases h1 : k + 1 ≤ lev y
            · simp [(ih y hyA).1 h1]
            · have hk : lev y = k := by omega
              exact le_of_lt (mul_neg_of_neg_of_pos ((ih y hyA).2 hk) hpos)
          · intro h2
            have h1 : k + 1 ≤ lev y := by omega
            simp [(ih y hyA).1 h1]
    constructor
    · intro hl
      rw [hval]
      apply Finset.sum_eq_zero
      intro y _
      exact (hterm y (by omega)).2 (by omega)
    · intro hl
      rw [hval]
      obtain ⟨y0, hy0A, hy0l, hq0⟩ := hA.down x hx (by omega)
      have hneg0 : iter Q (ind A) (k + 1) y0 * Q y0 x < 0 :=
        mul_neg_of_neg_of_pos ((ih y0 hy0A).2 (by omega)) hq0
      have hpos : 0 < ∑ y, -(iter Q (ind A) (k + 1) y * Q y x) := by
        apply Finset.sum_pos'
        · intro y _
          have := (hterm y (by omega)).1
          linarith
        · exact ⟨y0, Finset.mem_univ _, by linarith⟩
      rw [Finset.sum_neg_distrib] at hpos
      linarith

/-- On a sector `A` graded by `lev`, with no rate straight from `A` into `B`, the reading
`χ_B Q^k` is zero on the cells of `A` of level at least `k - 1`. -/
theorem other_sector {Q : X → X → ℝ} (hQ : IsLaw Q) {A B : Finset X} {lev : X → ℕ}
    (hA : Graded Q A lev) (hdisj : ∀ x, x ∈ A → x ∉ B) (hAB : ∀ x ∈ A, ∀ y ∈ B, Q y x = 0) :
    ∀ k : ℕ, ∀ x ∈ A, k ≤ lev x + 1 → iter Q (ind B) k x = 0 := by
  intro k
  induction k with
  | zero =>
    intro x hx _
    show ind B x = 0
    simp [ind, hdisj x hx]
  | succ k ih =>
    intro x hx hl
    show ∑ y, iter Q (ind B) k y * Q y x = 0
    apply Finset.sum_eq_zero
    intro y _
    by_cases hyx : y = x
    · rw [hyx, ih x hx (by omega)]
      simp
    · by_cases hq : Q y x = 0
      · simp [hq]
      · have hpos : 0 < Q y x := lt_of_le_of_ne (hQ.nonneg x y hyx) (Ne.symm hq)
        by_cases h0 : 0 < lev x
        · obtain ⟨hyA, hlev⟩ := hA.inside x hx h0 y hyx hpos
          rw [ih y hyA (by omega)]
          simp
        · have hk : k = 0 := by omega
          subst hk
          have hyB : y ∉ B := fun hyB => hq (hAB x hx y hyB)
          show ind B y * Q y x = 0
          simp [ind, hyB]

/-- **The lower bound (I4).**  Two sectors `O` and `I`, graded up to levels `a` and `b`, with no
rate straight between them; a pattern `π`, positive everywhere, at rest under the law.  Every
subspace `U` of readings that contains the two sector indicators and is carried into itself by the
law has dimension at least `a + b + 3`. -/
theorem interface_lower_bound (Q : X → X → ℝ) (hQ : IsLaw Q) (O I : Finset X)
    (levO levI : X → ℕ) (a b : ℕ) (hO : Graded Q O levO) (hI : Graded Q I levI)
    (hdisj : ∀ x, x ∈ O → x ∉ I)
    (hOI : ∀ x ∈ O, ∀ y ∈ I, Q y x = 0) (hIO : ∀ x ∈ I, ∀ y ∈ O, Q y x = 0)
    (hOa : ∀ d, d ≤ a → ∃ x ∈ O, levO x = d) (hIb : ∀ d, d ≤ b → ∃ x ∈ I, levI x = d)
    (π : X → ℝ) (hπ : ∀ x, 0 < π x) (hstat : ∀ y, ∑ x, Q y x * π x = 0)
    (U : Submodule ℝ (X → ℝ)) (hUO : ind O ∈ U) (hUI : ind I ∈ U)
    (hU : ∀ h ∈ U, step Q h ∈ U) :
    a + b + 3 ≤ Module.finrank ℝ U := by
  classical
  have hiter : ∀ h : X → ℝ, h ∈ U → ∀ k, iter Q h k ∈ U := by
    intro h hh k
    induction k with
    | zero => exact hh
    | succ k ih => exact hU _ ih
  -- pairing a reading with the resting pattern
  let pair : (X → ℝ) →ₗ[ℝ] ℝ := ∑ x, π x • LinearMap.proj x
  have hpair : ∀ h : X → ℝ, pair h = ∑ x, π x * h x := by
    intro h
    simp [pair]
  have hpair_step : ∀ h : X → ℝ, pair (step Q h) = 0 := by
    intro h
    rw [hpair]
    simp only [step, Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_eq_zero
    intro y _
    have h1 : ∑ x, π x * (h y * Q y x) = h y * ∑ x, Q y x * π x := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro x _
      ring
    rw [h1, hstat y]
    ring
  have hpair_O : 0 < pair (ind O) := by
    rw [hpair]
    obtain ⟨x0, hx0, _⟩ := hOa 0 (Nat.zero_le a)
    apply Finset.sum_pos'
    · intro x _
      by_cases hx : x ∈ O
      · simp [ind, hx, (hπ x).le]
      · simp [ind, hx]
    · exact ⟨x0, Finset.mem_univ _, by simp [ind, hx0, hπ x0]⟩
  -- the family: χ_O Q^(k+1) for k ≤ a, χ_I Q^(k+1) for k ≤ b, and χ_O
  let F : Fin (a + 1) → (X → ℝ) := fun k => iter Q (ind O) (k.val + 1)
  let G : Fin (b + 1) → (X → ℝ) := fun k => iter Q (ind I) (k.val + 1)
  let v : (Fin (a + 1) ⊕ Fin (b + 1)) ⊕ Unit → (X → ℝ) :=
    Sum.elim (Sum.elim F G) (fun _ => ind O)
  have hF : ∀ k, pair (F k) = 0 := fun k => hpair_step _
  have hG : ∀ k, pair (G k) = 0 := fun k => hpair_step _
  have hvU : ∀ i, v i ∈ U := by
    intro i
    rcases i with (k | k) | u
    · exact hiter _ hUO _
    · exact hiter _ hUI _
    · exact hUO
  have hdisj' : ∀ x, x ∈ I → x ∉ O := fun x hxI hxO => hdisj x hxO hxI
  have hlin : LinearIndependent ℝ v := by
    rw [Fintype.linearIndependent_iff]
    intro g hg
    have hc : g (Sum.inr ()) = 0 := by
      have h1 := congrArg pair hg
      simp only [Fintype.sum_sum_type, v, Sum.elim_inl, Sum.elim_inr, Finset.univ_unique,
        Finset.sum_singleton, map_add, map_sum, map_smul, smul_eq_mul, hF, hG, mul_zero,
        Finset.sum_const_zero, zero_add, map_zero] at h1
      rcases mul_eq_zero.mp h1 with h | h
      · exact h
      · exact absurd h (ne_of_gt hpair_O)
    have key : ∀ x, ∑ k : Fin (a + 1), g (Sum.inl (Sum.inl k)) * F k x
        + ∑ k : Fin (b + 1), g (Sum.inl (Sum.inr k)) * G k x = 0 := by
      intro x
      have h1 := congrFun hg x
      simp only [Fintype.sum_sum_type, v, Sum.elim_inl, Sum.elim_inr, Finset.sum_apply,
        Pi.smul_apply, smul_eq_mul, Pi.zero_apply, Finset.univ_unique, Finset.sum_singleton]
        at h1
      have h2 : g (Sum.inr (default : Unit)) = 0 := hc
      rw [h2] at h1
      simpa using h1
    have main : ∀ t m, m + t = a + b + 1 →
        (∀ k : Fin (a + 1), m ≤ k.val → g (Sum.inl (Sum.inl k)) = 0) ∧
        (∀ k : Fin (b + 1), m ≤ k.val → g (Sum.inl (Sum.inr k)) = 0) := by
      intro t
      induction t with
      | zero =>
        intro m hm
        exact ⟨fun k hk => absurd k.isLt (by omega), fun k hk => absurd k.isLt (by omega)⟩
      | succ t ih =>
        intro m hm
        obtain ⟨ihO, ihI⟩ := ih (m + 1) (by omega)
        constructor
        · intro k hk
          by_cases hkm : m + 1 ≤ k.val
          · exact ihO k hkm
          · have hkeq : k.val = m := by omega
            obtain ⟨x, hx, hlx⟩ := hOa m (by have := k.isLt; omega)
            have hx0 := key x
            have h1 : ∑ k' : Fin (a + 1), g (Sum.inl (Sum.inl k')) * F k' x
                = g (Sum.inl (Sum.inl k)) * F k x := by
              apply Finset.sum_eq_single k
              · intro k' _ hne
                by_cases h' : m + 1 ≤ k'.val
                · simp [ihO k' h']
                · have hne' : k'.val ≠ k.val := fun h => hne (Fin.ext h)
                  have h0 : F k' x = 0 := (own_sector hQ hO k'.val x hx).1 (by omega)
                  simp [h0]
              · intro h
                exact absurd (Finset.mem_univ k) h
            have h2 : ∑ k' : Fin (b + 1), g (Sum.inl (Sum.inr k')) * G k' x = 0 := by
              apply Finset.sum_eq_zero
              intro k' _
              by_cases h' : m + 1 ≤ k'.val
              · simp [ihI k' h']
              · have h0 : G k' x = 0 :=
                  other_sector hQ hO hdisj hOI (k'.val + 1) x hx (by omega)
                simp [h0]
            rw [h1, h2, add_zero] at hx0
            have hneg : F k x < 0 := (own_sector hQ hO k.val x hx).2 (by omega)
            rcases mul_eq_zero.mp hx0 with h | h
            · exact h
            · exact absurd h (ne_of_lt hneg)
        · intro k hk
          by_cases hkm : m + 1 ≤ k.val
          · exact ihI k hkm
          · have hkeq : k.val = m := by omega
            obtain ⟨x, hx, hlx⟩ := hIb m (by have := k.isLt; omega)
            have hx0 := key x
            have h1 : ∑ k' : Fin (b + 1), g (Sum.inl (Sum.inr k')) * G k' x
                = g (Sum.inl (Sum.inr k)) * G k x := by
              apply Finset.sum_eq_single k
              · intro k' _ hne
                by_cases h' : m + 1 ≤ k'.val
                · simp [ihI k' h']
                · have hne' : k'.val ≠ k.val := fun h => hne (Fin.ext h)
                  have h0 : G k' x = 0 := (own_sector hQ hI k'.val x hx).1 (by omega)
                  simp [h0]
              · intro h
                exact absurd (Finset.mem_univ k) h
            have h2 : ∑ k' : Fin (a + 1), g (Sum.inl (Sum.inl k')) * F k' x = 0 := by
              apply Finset.sum_eq_zero
              intro k' _
              by_cases h' : m + 1 ≤ k'.val
              · simp [ihO k' h']
              · have h0 : F k' x = 0 :=
                  other_sector hQ hI hdisj' hIO (k'.val + 1) x hx (by omega)
                simp [h0]
            rw [h1, h2, zero_add] at hx0
            have hneg : G k x < 0 := (own_sector hQ hI k.val x hx).2 (by omega)
            rcases mul_eq_zero.mp hx0 with h | h
            · exact h
            · exact absurd h (ne_of_lt hneg)
    intro i
    rcases i with (k | k) | u
    · exact (main (a + b + 1) 0 (by omega)).1 k (Nat.zero_le _)
    · exact (main (a + b + 1) 0 (by omega)).2 k (Nat.zero_le _)
    · exact hc
  -- count
  let v' : (Fin (a + 1) ⊕ Fin (b + 1)) ⊕ Unit → U := fun i => ⟨v i, hvU i⟩
  have hlin' : LinearIndependent ℝ v' := by
    apply LinearIndependent.of_comp U.subtype
    exact hlin
  have hcard := hlin'.fintype_card_le_finrank
  have hnum : Fintype.card ((Fin (a + 1) ⊕ Fin (b + 1)) ⊕ Unit) = a + b + 3 := by
    simp only [Fintype.card_sum, Fintype.card_fin, Fintype.card_unit]
    omega
  rw [hnum] at hcard
  exact hcard

end InterfaceClosure

#print axioms InterfaceClosure.interface_lower_bound
#print axioms InterfaceClosure.own_sector
#print axioms InterfaceClosure.other_sector
#print axioms InterfaceClosure.level_le
#print axioms InterfaceClosure.level_attained
#print axioms InterfaceClosure.level_zero_depth
#print axioms InterfaceClosure.level_down
#print axioms InterfaceClosure.level_up
#print axioms InterfaceClosure.level_surface
#print axioms InterfaceClosure.level_surface_last
