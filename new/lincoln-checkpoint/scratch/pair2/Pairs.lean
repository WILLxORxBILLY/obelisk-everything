/-
Pairs.lean -- does anything force a second other pair, and no third?
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
-/
set_option maxRecDepth 100000
namespace Pairs

/-! ## 1. No third? The chain's own seven-port receiver has FOUR pairs.
Table `M` of wiring 0, copied from framework-20261223/checks/Wiring.lean. -/
def M : List Nat := [76,84,59,181,110,156,147,104]
def cmp (i j : Nat) : Bool := (M.getD i 0).testBit j
def act (x : Nat) : Nat := (List.range 8).foldl (fun s i => if x.testBit i then s ^^^ M.getD i 0 else s) 0

theorem receiver_symmetric : ∀ i j : Fin 8, cmp i.val j.val = cmp j.val i.val := by decide
theorem receiver_silent_to_self : ∀ i : Fin 8, cmp i.val i.val = false := by decide
/-- nothing nonzero is silent to everything: the table has full rank 8, that is, four pairs -/
theorem receiver_full_rank : ∀ x : Fin 256, act x.val = 0 → x.val = 0 := by decide

/-! ## 2. A second? On one pair, silence between two real things means sameness. -/
def bit (w i : Nat) : Nat := (w >>> i) % 2
def B2 (x y : Nat) : Bool :=
  (bit x 0 * bit y 1 + bit x 1 * bit y 0 + bit x 2 * bit y 3 + bit x 3 * bit y 2) % 2 == 1

theorem one_pair_silent_means_same : ∀ x y : Fin 4, x.val ≠ 0 → y.val ≠ 0 → B2 x y = false → x = y := by decide
/-- on two pairs, 1 and 4 are different, both real, and silent to each other -/
theorem two_pairs_silent_and_different : B2 1 4 = false ∧ (1:Nat) ≠ 4 := by decide

/-! ## 3. What a mutually other start can ever reach, in ANY frame.
`x i` are the starting items, all other to each other. Performing a positive comparison of u and v
makes u + v. The items and their pair-sums are closed under this, so nothing else ever appears. -/
section Reach
variable {V I : Type} [DecidableEq I] (add : V → V → V) (zero : V) (B : V → V → Bool) (x : I → V)
variable (comm : ∀ a b, add a b = add b a) (assoc : ∀ a b c, add (add a b) c = add a (add b c))
variable (self : ∀ a, add a a = zero) (zadd : ∀ a, add zero a = a)
variable (sym : ∀ a b, B a b = B b a) (lin : ∀ a b c, B a (add b c) = xor (B a b) (B a c))
variable (hm : ∀ i j, B (x i) (x j) = !(decide (i = j)))

/-- an item, or the sum of two different items -/
def Reached (u : V) : Prop := (∃ i, u = x i) ∨ (∃ i j, i ≠ j ∧ u = add (x i) (x j))

include comm assoc self zadd sym lin hm

theorem reach_closed (u v : V) (hu : Reached add x u) (hv : Reached add x v) (h : B u v = true) :
    Reached add x (add u v) := by
  have cancel : ∀ a b, add a (add a b) = b := fun a b => by rw [← assoc, self, zadd]
  have B1 : ∀ i j k, B (x i) (add (x j) (x k)) = xor (!(decide (i = j))) (!(decide (i = k))) :=
    fun i j k => by rw [lin, hm, hm]
  have lin' : ∀ a b c, B (add a b) c = xor (B a c) (B b c) := fun a b c => by
    rw [sym, lin, sym c a, sym c b]
  rcases hu with ⟨i, rfl⟩ | ⟨i, j, hij, rfl⟩ <;> rcases hv with ⟨k, rfl⟩ | ⟨k, l, hkl, rfl⟩
  · rw [hm] at h
    exact Or.inr ⟨i, k, by simpa using h, rfl⟩
  · rw [B1] at h
    by_cases h1 : i = k
    · subst h1; exact Or.inl ⟨l, cancel _ _⟩
    · by_cases h2 : i = l
      · subst h2; exact Or.inl ⟨k, by rw [comm (x k)]; exact cancel _ _⟩
      · simp [h1, h2] at h
  · rw [sym, B1] at h
    by_cases h1 : k = i
    · subst h1; exact Or.inl ⟨j, by rw [comm]; exact cancel _ _⟩
    · by_cases h2 : k = j
      · subst h2; exact Or.inl ⟨i, by rw [comm, comm (x i)]; exact cancel _ _⟩
      · simp [h1, h2] at h
  · rw [lin', B1, B1] at h
    by_cases a : i = k
    · subst a
      by_cases b : j = l
      · subst b; simp [hij, Ne.symm hij] at h
      · refine Or.inr ⟨j, l, b, ?_⟩
        rw [comm (x i) (x j), assoc, cancel]
    · by_cases b : i = l
      · subst b
        by_cases c : j = k
        · subst c; simp [hij, Ne.symm hij] at h
        · refine Or.inr ⟨j, k, c, ?_⟩
          rw [comm (x i) (x j), assoc, comm (x k), cancel]
      · by_cases c : j = k
        · subst c
          refine Or.inr ⟨i, l, b, ?_⟩
          rw [assoc, cancel]
        · by_cases d : j = l
          · subst d
            refine Or.inr ⟨i, k, a, ?_⟩
            rw [assoc, comm (x k), cancel]
          · simp [a, b, c, d] at h
end Reach

/-! ## 4. The count. On r pairs there are at most 2r+1 mutually other items, so at most
(2r+1) + r(2r+1) = (r+1)(2r+1) things are ever reached, out of 4^r - 1. -/
def reach (r : Nat) : Nat := (r + 1) * (2 * r + 1)
def meanings (r : Nat) : Nat := 4 ^ r - 1

theorem at_two_exactly_all : reach 2 = meanings 2 := by decide
theorem at_three_short : reach 3 = 28 ∧ meanings 3 = 63 := by decide

theorem grow : ∀ k : Nat, reach (k + 3) + 2 ≤ 4 ^ (k + 3)
  | 0 => by decide
  | k + 1 => by
      have ih := grow k
      have e : 4 ^ (k + 1 + 3) = 4 * 4 ^ (k + 3) := by rw [show k + 1 + 3 = (k + 3) + 1 from by omega, Nat.pow_succ, Nat.mul_comm]
      rw [e]
      simp only [reach, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul] at ih ⊢
      have q : k * (2 * k) = 2 * (k * k) := by rw [Nat.mul_left_comm]
      simp only [q] at ih ⊢
      omega

/-- With three or more pairs, a mutually other start NEVER reaches everything. -/
theorem three_or_more_never_all (r : Nat) (h : 3 ≤ r) : reach r < meanings r := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  have := grow k
  rw [Nat.add_comm 3 k]; unfold meanings; omega

#print axioms receiver_symmetric
#print axioms receiver_silent_to_self
#print axioms receiver_full_rank
#print axioms one_pair_silent_means_same
#print axioms two_pairs_silent_and_different
#print axioms reach_closed
#print axioms at_two_exactly_all
#print axioms three_or_more_never_all
end Pairs
