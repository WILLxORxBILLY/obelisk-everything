
namespace OneBit
open RankCount
theorem cnt_split (n : Nat) (p q : List Bool → Bool) :
    cnt n p = cnt n (fun z => p z && !q z) + cnt n (fun z => p z && q z) := by
  rw [← cnt_or n (fun z => p z && !q z) (fun z => p z && q z) (fun v _ => by
    show (p v && !q v && (p v && q v)) = false; cases p v <;> cases q v <;> rfl)]
  apply cnt_congr; intro v _; cases p v <;> cases q v <;> rfl
theorem cnt_or_le : ∀ (n : Nat) (p q : List Bool → Bool), cnt n (fun z => p z || q z) ≤ cnt n p + cnt n q
  | 0, p, q => by simp only [cnt]; by_cases hp : p [] = true <;> by_cases hq : q [] = true <;> simp_all
  | n + 1, p, q => by
    simp only [cnt]
    have h1 := cnt_or_le n (fun v => p (false :: v)) (fun v => q (false :: v))
    have h2 := cnt_or_le n (fun v => p (true :: v)) (fun v => q (true :: v))
    omega
theorem cnt_mono : ∀ (n : Nat) (p q : List Bool → Bool), (∀ z, z.length = n → p z = true → q z = true) →
    cnt n p ≤ cnt n q
  | 0, p, q, h => by
    simp only [cnt]
    by_cases hp : p [] = true <;> by_cases hq : q [] = true <;> simp_all
  | n + 1, p, q, h => by
    simp only [cnt]
    have h1 := cnt_mono n (fun v => p (false :: v)) (fun v => q (false :: v)) (fun z hz => h _ (by simp [hz]))
    have h2 := cnt_mono n (fun v => p (true :: v)) (fun v => q (true :: v)) (fun z hz => h _ (by simp [hz]))
    omega
theorem cnt_true : ∀ n, cnt n (fun _ => true) = 2 ^ n
  | 0 => rfl
  | n + 1 => by simp only [cnt]; rw [cnt_true n, Nat.pow_succ]; omega
/-- Silent with every mark. -/
def inP (M : List (List Bool)) (z : List Bool) : Bool := M.all fun w => !sp w z
theorem inP_shift (m : Nat) : ∀ (M : List (List Bool)), (∀ w ∈ M, w.length = 2 * m) → ∀ q z, q.length = 2 * m →
    z.length = 2 * m → inP M q = true → inP M (xorL q z) = inP M z
  | [], _, _, _, _, _, _ => rfl
  | w :: M, hM, q, z, hq, hz, h => by
    have hw := hM w (List.mem_cons_self w M)
    simp only [inP, List.all_cons, Bool.and_eq_true, Bool.not_eq_true'] at h ⊢
    have ih := inP_shift m M (fun w' h' => hM w' (List.mem_cons_of_mem w h')) q z hq hz h.2
    simp only [inP] at ih
    rw [ih, sp_xor_right m w q z hw hq hz, h.1, Bool.false_xor]
/-- Each mark at most halves the perpendicular: 2^(2m) ≤ 2^k · |P|. -/
theorem perp_count (m : Nat) : ∀ (M : List (List Bool)), (∀ w ∈ M, w.length = 2 * m) →
    2 ^ (2 * m) ≤ 2 ^ M.length * cnt (2 * m) (inP M)
  | [], _ => by
    show 2 ^ (2 * m) ≤ 1 * cnt (2 * m) (fun z => ([] : List (List Bool)).all fun w => !sp w z)
    rw [show (fun z => ([] : List (List Bool)).all fun w => !sp w z) = fun _ => true from rfl, cnt_true]; omega
  | w :: M, hM => by
    have hw := hM w (List.mem_cons_self w M)
    have hM' : ∀ w' ∈ M, w'.length = 2 * m := fun w' h' => hM w' (List.mem_cons_of_mem w h')
    have ih := perp_count m M hM'
    have eq' : cnt (2 * m) (inP (w :: M)) = cnt (2 * m) (fun z => inP M z && !sp w z) :=
      cnt_congr _ _ _ fun z _ => by simp only [inP, List.all_cons]; cases sp w z <;> cases M.all (fun w => !sp w z) <;> rfl
    have half : cnt (2 * m) (inP M) ≤ 2 * cnt (2 * m) (inP (w :: M)) := by
      rw [cnt_split _ (inP M) (sp w), eq']
      by_cases hq : ∃ q, q.length = 2 * m ∧ inP M q = true ∧ sp w q = true
      · obtain ⟨q, hql, hqP, hqw⟩ := hq
        have t := cnt_translate (2 * m) q (fun z => inP M z && sp w z) hql
        simp only at t
        rw [← t, cnt_congr _ (fun z => inP M (xorL q z) && sp w (xorL q z)) (fun z => inP M z && !sp w z) fun z hz => by
          show (inP M (xorL q z) && sp w (xorL q z)) = (inP M z && !sp w z)
          rw [inP_shift m M hM' q z hql hz hqP, sp_xor_right m w q z hw hql hz, hqw]; cases sp w z <;> rfl]
        omega
      · rw [cnt_zero _ (fun z => inP M z && sp w z) fun z hz => by
          show (inP M z && sp w z) = false
          cases h1 : inP M z <;> cases h2 : sp w z <;> simp
          exact hq ⟨z, hz, h1, h2⟩]
        omega
    show 2 ^ (2 * m) ≤ 2 ^ (M.length + 1) * _
    rw [Nat.pow_succ]
    calc 2 ^ (2 * m) ≤ 2 ^ M.length * cnt (2 * m) (inP M) := ih
      _ ≤ 2 ^ M.length * (2 * cnt (2 * m) (inP (w :: M))) := Nat.mul_le_mul_left _ half
      _ = 2 ^ M.length * 2 * cnt (2 * m) (inP (w :: M)) := by rw [Nat.mul_assoc]
/-- Membership in the span of a list. -/
def spanB (n : Nat) : List (List Bool) → List Bool → Bool
  | [], z => z == zeros n
  | w :: M, z => spanB n M z || spanB n M (xorL w z)
theorem span_count (n : Nat) : ∀ (M : List (List Bool)), (∀ w ∈ M, w.length = n) → cnt n (spanB n M) ≤ 2 ^ M.length
  | [], _ => by rw [show spanB n [] = fun z => z == zeros n from rfl, cnt_single n _ (by simp [zeros])]; simp
  | w :: M, hM => by
    have hw := hM w (List.mem_cons_self w M)
    have ih := span_count n M (fun w' h' => hM w' (List.mem_cons_of_mem w h'))
    show cnt n (fun z => spanB n M z || spanB n M (xorL w z)) ≤ 2 ^ (M.length + 1)
    have t := cnt_translate n w (spanB n M) hw
    have le := cnt_or_le n (spanB n M) (fun z => spanB n M (xorL w z))
    rw [t] at le; rw [Nat.pow_succ]; omega
theorem spanB_zero (n : Nat) : ∀ M, spanB n M (zeros n) = true
  | [] => by simp [spanB]
  | w :: M => by simp only [spanB, spanB_zero n M, Bool.true_or]
theorem spanB_add (n : Nat) : ∀ (M : List (List Bool)), (∀ w ∈ M, w.length = n) → ∀ x y, x.length = n → y.length = n →
    spanB n M x = true → spanB n M y = true → spanB n M (xorL x y) = true
  | [], _, x, y, hx, hy, h1, h2 => by
    simp only [spanB, beq_iff_eq] at h1 h2 ⊢; rw [h1, h2]
    have := xorL_self (zeros n); simp [zeros] at this ⊢; exact this
  | w :: M, hM, x, y, hx, hy, h1, h2 => by
    have hw := hM w (List.mem_cons_self w M)
    have hM' : ∀ w' ∈ M, w'.length = n := fun w' h' => hM w' (List.mem_cons_of_mem w h')
    have ih := spanB_add n M hM'
    have lw : ∀ u, u.length = n → (xorL w u).length = n := fun u hu => by rw [xorL_length w u (by rw [hw, hu]), hw]
    simp only [spanB, Bool.or_eq_true] at h1 h2 ⊢
    rcases h1 with a | a <;> rcases h2 with b | b
    · exact Or.inl (ih x y hx hy a b)
    · right; have := ih x _ hx (lw y hy) a b
      rwa [← xorL_assoc x w y (by rw [hx, hw]) (by rw [hw, hy]), xorL_comm x w,
        xorL_assoc w x y (by rw [hw, hx]) (by rw [hx, hy])] at this
    · right; have := ih _ y (lw x hx) hy a b
      rwa [xorL_assoc w x y (by rw [hw, hx]) (by rw [hx, hy])] at this
    · left; have := ih _ _ (lw x hx) (lw y hy) a b
      rwa [xorL_swap4 w x w y (by rw [hw, hx]) (by rw [hx, hw]) (by rw [hw, hy]), xorL_self, hw,
        zeros_xorL' _ n (by rw [xorL_length x y (by rw [hx, hy]), hx])] at this
theorem spanB_mem (n : Nat) : ∀ (M : List (List Bool)), (∀ w ∈ M, w.length = n) → ∀ w ∈ M, spanB n M w = true
  | [], _, w, h => by cases h
  | w' :: M, hM, w, h => by
    have hw' := hM w' (List.mem_cons_self w' M)
    simp only [spanB, Bool.or_eq_true]
    rcases List.mem_cons.mp h with e | e
    · subst e; right; rw [xorL_self, hw']; exact spanB_zero n M
    · left; exact spanB_mem n M (fun u hu => hM u (List.mem_cons_of_mem w' hu)) w e
def sumL (n : Nat) : List (List Bool) → List Bool
  | [] => zeros n
  | s :: l => xorL s (sumL n l)
theorem sumL_length (n : Nat) : ∀ (l : List (List Bool)), (∀ s ∈ l, s.length = n) → (sumL n l).length = n
  | [], _ => by simp [sumL, zeros]
  | s :: l, h => by
    simp only [sumL]
    have hs := h s (List.mem_cons_self s l)
    rw [xorL_length _ _ (by rw [hs, sumL_length n l (fun u hu => h u (List.mem_cons_of_mem s hu))]), hs]
theorem spanB_sum (n : Nat) (M : List (List Bool)) (hM : ∀ w ∈ M, w.length = n) :
    ∀ l : List (List Bool), (∀ s ∈ l, s ∈ M) → spanB n M (sumL n l) = true
  | [], _ => spanB_zero n M
  | s :: l, h => by
    have hs : s ∈ M := h s (List.mem_cons_self s l)
    have hl : ∀ u ∈ l, u ∈ M := fun u hu => h u (List.mem_cons_of_mem s hu)
    exact spanB_add n M hM s _ (hM s hs) (sumL_length n l fun u hu => hM u (hl u hu))
      (spanB_mem n M hM s hs) (spanB_sum n M hM l hl)
end OneBit
