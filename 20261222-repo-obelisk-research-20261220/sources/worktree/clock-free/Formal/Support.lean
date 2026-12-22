import Mathlib.Data.Nat.Basic
set_option autoImplicit false

namespace ClockFree

/-- Two open cells co-occur at lag k when some base-nine prefix reaches j from i. -/
def Reach (k i j : ℕ) : Prop :=
  ∃ u : ℕ, u < 9^k ∧ (9^k * i + u) % 18 = j

theorem single (i j : ℕ) (hj : j < 18) :
    Reach 1 i j ↔ (j < 9 ↔ i % 2 = 0) := by
  unfold Reach
  rw [Nat.pow_one]
  constructor
  · rintro ⟨u, hu, h⟩
    omega
  · intro h
    exact ⟨j % 9, by omega, by omega⟩

theorem many {k : ℕ} (hk : 2 ≤ k) (i j : ℕ) (hj : j < 18) :
    Reach k i j := by
  have hk' : 9^2 ≤ 9^k := Nat.pow_le_pow_right (by decide) hk
  let x := 9^k * i
  refine ⟨(j + 18 - x % 18) % 18, ?_, ?_⟩
  · omega
  change (x + (j + 18 - x % 18) % 18) % 18 = j
  omega

theorem support {k : ℕ} (hk : 1 ≤ k) (i j : ℕ) (hj : j < 18) :
    Reach k i j ↔ 2 ≤ k ∨ (j < 9 ↔ i % 2 = 0) := by
  rcases Nat.eq_or_lt_of_le hk with h|h
  · subst k
    rw [single i j hj]
    omega
  · exact iff_of_true (many h i j hj) (Or.inl h)

def Full (k : ℕ) := ∀ i j : ℕ, i < 18 → j < 18 → Reach k i j

theorem adjacent {a b : ℕ} (hne : a ≠ b) :
    ¬ Full (a - b + (b - a)) ↔ a + 1 = b ∨ b + 1 = a := by
  constructor
  · intro h
    by_contra hab
    exact h (fun i j _ hj => many (by omega) i j hj)
  · intro hab hf
    have h := hf 0 9 (by decide) (by decide)
    rw [show a - b + (b - a) = 1 by omega, single 0 9 (by decide)] at h
    omega

#print axioms single
#print axioms many
#print axioms support
#print axioms adjacent


/-- Slots numbered 0 to n, constrained by the missing-pair graph only. -/
def ValidOrder (f : ℕ → ℕ) (n : ℕ) : Prop :=
  (∀ k, k ≤ n → f k ≤ n) ∧
  (∀ k l, k ≤ n → l ≤ n → k ≠ l → f k ≠ f l) ∧
  (∀ k, k < n → ¬ Full (f k - f (k+1) + (f (k+1) - f k)))

private theorem increasing {n : ℕ} {f : ℕ → ℕ}
    (bounded : ∀ k, k ≤ n → f k ≤ n)
    (inj : ∀ k l, k ≤ n → l ≤ n → k ≠ l → f k ≠ f l)
    (unit : ∀ k, k < n → f k + 1 = f (k+1) ∨ f (k+1) + 1 = f k)
    (first : f 0 + 1 = f 1) :
    ∀ k, k ≤ n → f k = k := by
  have step : ∀ k, k < n → f k + 1 = f (k+1) := by
    intro k
    induction k with
    | zero => exact fun _ => first
    | succ k ih =>
      intro h
      have h₁ := ih (by omega)
      have h₂ := inj k (k+1+1) (by omega) (by omega) (by omega)
      have h₃ := unit (k+1) h
      omega
  have shift : ∀ k, k ≤ n → f k = f 0 + k := by
    intro k
    induction k with
    | zero => exact fun _ => rfl
    | succ k ih =>
      intro h
      have h₁ := ih (by omega)
      have h₂ := step k h
      omega
  have h₁ := shift n (by omega)
  have h₂ := bounded n (by omega)
  intro k hk
  have h₃ := shift k hk
  omega

theorem order {f : ℕ → ℕ} {n : ℕ} (h : ValidOrder f n) :
    (∀ k, k ≤ n → f k = k) ∨ (∀ k, k ≤ n → f k = n - k) := by
  obtain ⟨bounded, inj, edge⟩ := h
  by_cases hn : n = 0
  · left
    intro k hk
    have h₁ := bounded k hk
    omega
  have unit : ∀ k, k < n → f k + 1 = f (k+1) ∨ f (k+1) + 1 = f k :=
    fun k hk => (adjacent (inj k (k+1) (by omega) hk (by omega))).mp (edge k hk)
  rcases unit 0 (by omega) with hup|hdown
  · exact Or.inl (increasing bounded inj unit hup)
  right
  have h₁ : ∀ k, k ≤ n → n - f k = k := by
    apply increasing (n := n) (f := fun k => n - f k)
    · intros; omega
    · intro k l hk hl hkl
      have a := bounded k hk
      have b := bounded l hl
      have c := inj k l hk hl hkl
      omega
    · intro k hk
      have a := bounded k (by omega)
      have b := bounded (k+1) hk
      have c := unit k hk
      omega
    · have a := bounded 0 (by omega)
      change f 1 + 1 = f 0 at hdown
      omega
  intro k hk
  have a := bounded k hk
  have b := h₁ k hk
  omega

#print axioms order

/-- Exchange the two off-diagonal blocks, preserving the other cells. -/
def swap (i : ℕ) := if i < 9 then (if i % 2 = 0 then i else i+9)
  else (if i % 2 = 0 then i-9 else i)

theorem swap_props {i : ℕ} (hi : i < 18) :
    swap i < 18 ∧ swap (swap i) = i ∧
    (swap i < 9 ↔ i % 2 = 0) ∧ (swap i % 2 = 0 ↔ i < 9) := by
  unfold swap
  split_ifs <;> omega

theorem transpose {i j : ℕ} (hi : i < 18) (hj : j < 18) :
    Reach 1 (swap j) (swap i) ↔ Reach 1 i j := by
  rw [single _ _ (swap_props hi).1, single _ _ hj, (swap_props hi).2.2.1,
    (swap_props hj).2.2.2]
  exact iff_comm

/-- An allowed word has n+1 entries numbered from zero. -/
def Allowed (w : ℕ → ℕ) (n : ℕ) : Prop :=
  (∀ k, k ≤ n → w k < 18) ∧
  (∀ k, k < n → Reach 1 (w k) (w (k+1)))

def reverse (w : ℕ → ℕ) (n k : ℕ) := swap (w (n-k))

theorem backwards {n : ℕ} {w : ℕ → ℕ} (h : Allowed w n) :
    Allowed (reverse w n) n ∧ (∀ k, k ≤ n → reverse (reverse w n) n k = w k) := by
  constructor
  · constructor
    · intro k _
      exact (swap_props (h.1 (n-k) (by omega))).1
    · intro k hk
      unfold reverse
      apply (transpose (h.1 _ (by omega)) (h.1 _ (by omega))).mpr
      have e := h.2 (n-(k+1)) (by omega)
      rwa [show n-(k+1)+1 = n-k by omega] at e
  · intro k hk
    unfold reverse
    rw [show n-(n-k) = k by omega]
    exact (swap_props (h.1 _ hk)).2.1

#print axioms swap_props
#print axioms transpose
#print axioms backwards
end ClockFree
