/-! The Neighborhood Deficit Theorem's matching (3-studies/memory-and-records/memory-invariant/README.md, lines 127 to
    149): Hall's theorem by edge deletion, its deficiency form, and the independent-set reduction. -/
namespace HallDef
def cnt (p : Nat → Bool) : Nat → Nat
  | 0 => 0
  | k + 1 => cnt p k + if p k then 1 else 0
theorem cnt_le (p : Nat → Bool) : ∀ k, cnt p k ≤ k
  | 0 => Nat.le_refl 0
  | k + 1 => by have := cnt_le p k; simp only [cnt]; split <;> omega
theorem cnt_mono (p q : Nat → Bool) : ∀ k, (∀ i, i < k → p i = true → q i = true) → cnt p k ≤ cnt q k
  | 0, _ => Nat.le_refl 0
  | k + 1, h => by
    have ih := cnt_mono p q k (fun i hi => h i (by omega))
    have hk := h k (by omega)
    simp only [cnt]
    have key : ∀ a b : Bool, (a = true → b = true) → ((if a = true then 1 else 0) : Nat) ≤ (if b = true then 1 else 0) := by
      decide
    have := key (p k) (q k) hk; omega
theorem cnt_congr (p q : Nat → Bool) : ∀ k, (∀ i, i < k → p i = q i) → cnt p k = cnt q k
  | 0, _ => rfl
  | k + 1, h => by simp only [cnt]; rw [cnt_congr p q k (fun i hi => h i (by omega)), h k (by omega)]
theorem cnt_ie (p q : Nat → Bool) : ∀ k, cnt (fun i => p i || q i) k + cnt (fun i => p i && q i) k = cnt p k + cnt q k
  | 0 => rfl
  | k + 1 => by
    have := cnt_ie p q k; simp only [cnt]
    have key : ∀ a b : Bool, ((if (a || b) = true then 1 else 0) + (if (a && b) = true then 1 else 0) : Nat) =
      (if a = true then 1 else 0) + (if b = true then 1 else 0) := by decide
    have := key (p k) (q k); omega
theorem cnt_false : ∀ k, cnt (fun _ => false) k = 0
  | 0 => rfl
  | k + 1 => by simp [cnt, cnt_false k]
theorem cnt_true : ∀ k, cnt (fun _ => true) k = k
  | 0 => rfl
  | k + 1 => by simp [cnt, cnt_true k]
theorem cnt_erase (p : Nat → Bool) (x : Nat) : ∀ k, x < k → p x = true → cnt (fun i => p i && i != x) k + 1 = cnt p k
  | 0, h, _ => absurd h (Nat.not_lt_zero _)
  | k + 1, h, hp => by
    simp only [cnt]
    by_cases hx : x = k
    · subst hx
      rw [cnt_congr (fun i => p i && i != x) p x (fun i hi => by simp [Nat.ne_of_lt hi])]
      simp [hp]
    · have := cnt_erase p x k (by omega) hp
      have hk : (k != x) = true := by simp; omega
      simp only [hk, Bool.and_true]; omega
theorem cnt_exists (p : Nat → Bool) : ∀ k, 1 ≤ cnt p k → ∃ x, x < k ∧ p x = true
  | 0, h => absurd h (by simp [cnt])
  | k + 1, h => by
    by_cases hk : p k = true
    · exact ⟨k, by omega, hk⟩
    · simp only [cnt, hk] at h
      obtain ⟨x, hx, px⟩ := cnt_exists p k (by simpa using h)
      exact ⟨x, by omega, px⟩
theorem cnt_pos (p : Nat → Bool) (x k : Nat) (hx : x < k) (hp : p x = true) : 1 ≤ cnt p k := by
  have := cnt_erase p x k hx hp; omega
theorem cnt_two (p : Nat → Bool) : ∀ k, 2 ≤ cnt p k → ∃ a b, a < k ∧ b < k ∧ a ≠ b ∧ p a = true ∧ p b = true
  | 0, h => absurd h (by simp [cnt])
  | k + 1, h => by
    by_cases hk : p k = true
    · simp only [cnt, hk, if_true] at h
      obtain ⟨a, ha, pa⟩ := cnt_exists p k (by omega)
      exact ⟨a, k, by omega, by omega, by omega, pa, hk⟩
    · simp only [cnt, hk] at h
      obtain ⟨a, b, ha, hb, hab, pa, pb⟩ := cnt_two p k (by simpa using h)
      exact ⟨a, b, by omega, by omega, hab, pa, pb⟩
theorem cnt_single (j : Nat) : ∀ k, j < k → cnt (fun i => i == j) k = 1 := by
  intro k hk
  have := cnt_erase (fun i => i == j) j k hk (by simp)
  rw [cnt_congr _ (fun _ => false) k (fun i _ => by by_cases h : i = j <;> simp [h]), cnt_false] at this; omega
theorem cnt_le_one (p : Nat → Bool) (k a b : Nat) (h : cnt p k ≤ 1) (ha : a < k) (hb : b < k) (pa : p a = true)
    (pb : p b = true) : a = b := by
  apply Classical.byContradiction; intro hab
  have e := cnt_ie (fun i => i == a) (fun i => i == b) k
  rw [cnt_single a k ha, cnt_single b k hb,
    cnt_congr (fun i => (i == a) && (i == b)) (fun _ => false) k (fun i _ => by
      by_cases h1 : i = a <;> by_cases h2 : i = b <;> simp_all), cnt_false] at e
  have := cnt_mono (fun i => (i == a) || (i == b)) p k (fun i _ hi => by
    simp only [Bool.or_eq_true, beq_iff_eq] at hi; rcases hi with rfl | rfl <;> assumption)
  omega
/-- First index below k where p holds. -/
def first (p : Nat → Bool) : Nat → Nat
  | 0 => 0
  | k + 1 => if 1 ≤ cnt p k then first p k else k
theorem first_ok (p : Nat → Bool) : ∀ k, 1 ≤ cnt p k → first p k < k ∧ p (first p k) = true
  | 0, h => absurd h (by simp [cnt])
  | k + 1, h => by
    simp only [first]
    split
    · next h' => have := first_ok p k h'; exact ⟨by omega, this.2⟩
    · next h' =>
      refine ⟨by omega, ?_⟩
      simp only [cnt] at h; revert h; split <;> simp_all
/-- Shifted counts. -/
theorem cnt_add (p : Nat → Bool) (m : Nat) : ∀ k, cnt p (m + k) = cnt p m + cnt (fun t => p (m + t)) k
  | 0 => rfl
  | k + 1 => by rw [← Nat.add_assoc]; simp only [cnt]; rw [cnt_add p m k]; omega
/-- An injection into T bounds the count. -/
theorem inj_cnt (S : Nat → Bool) (g : Nat → Nat) (N : Nat) : ∀ n (T : Nat → Bool),
    (∀ i, i < n → S i = true → g i < N ∧ T (g i) = true) →
    (∀ i j, i < n → j < n → S i = true → S j = true → g i = g j → i = j) → cnt S n ≤ cnt T N
  | 0, _, _, _ => Nat.zero_le _
  | n + 1, T, hm, hi => by
    by_cases hs : S n = true
    · have hgn := hm n (by omega) hs
      have er := cnt_erase T (g n) N hgn.1 hgn.2
      have ih := inj_cnt S g N n (fun j => T j && j != g n)
        (fun i hi' si => by
          have := hm i (by omega) si
          refine ⟨this.1, ?_⟩
          have hne : g i ≠ g n := fun e => by have := hi i n (by omega) (by omega) si hs e; omega
          simp [this.2, hne])
        (fun i j hi' hj' => hi i j (by omega) (by omega))
      simp only [cnt, hs, if_true]; omega
    · have ih := inj_cnt S g N n T (fun i hi' => hm i (by omega)) (fun i j hi' hj' => hi i j (by omega) (by omega))
      simp only [cnt, hs]; simpa using ih
end HallDef
