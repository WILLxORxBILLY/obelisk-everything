
namespace OneBit
open RankCount
theorem sumList_val (m : Nat) : ∀ l : List (Vec (2 * m)), ((space m).sumList l).1 = sumL (2 * m) (l.map Subtype.val)
  | [] => rfl
  | a :: l => by
    show xorL a.1 ((space m).sumList l).1 = xorL a.1 (sumL (2 * m) (l.map Subtype.val))
    rw [sumList_val m l]
/-- The lower bound: if no positive pair is silent with every mark, there are at least m marks. -/
theorem lower_bound (m : Nat) (D : List (Vec (2 * m)))
    (lag : ∀ a b : Vec (2 * m), (∀ e ∈ D, (space m).B e a = false) → (∀ e ∈ D, (space m).B e b = false) →
      (space m).B a b = false) : m ≤ D.length := by
  let M := D.map Subtype.val
  have hM : ∀ w ∈ M, w.length = 2 * m := fun w hw => by obtain ⟨v, _, rfl⟩ := List.mem_map.mp hw; exact v.2
  have sub : ∀ z, z.length = 2 * m → inP M z = true → spanB (2 * m) M z = true := by
    intro z hz hP
    let v : Vec (2 * m) := ⟨z, hz⟩
    have vperp : ∀ e ∈ D, (space m).B e v = false := fun e he => by
      show sp e.1 z = false
      have := List.all_eq_true.mp hP e.1 (List.mem_map.mpr ⟨e, he, rfl⟩)
      simpa using this
    obtain ⟨l', hl', hrad⟩ := (space m).perp_perp_span D v (fun y hy => lag v y vperp hy)
    have h0 : (space m).add ((space m).sumList l') v = (space m).zero :=
      (space m).zero_of_perp (space_nondeg m) _ fun x => by rw [(space m).B_symm]; exact hrad x
    have e := (space m).eq_of_add_zero _ _ h0
    have hz' : z = sumL (2 * m) (l'.map Subtype.val) := by
      have := congrArg Subtype.val e; rw [sumList_val] at this; exact this.symm
    rw [hz']
    exact spanB_sum (2 * m) M hM _ fun s hs => by
      obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hs; exact List.mem_map.mpr ⟨u, hl' u hu, rfl⟩
  have c1 := perp_count m M hM
  have c2 := cnt_mono (2 * m) (inP M) (spanB (2 * m) M) sub
  have c3 := span_count (2 * m) M hM
  have len : M.length = D.length := List.length_map _ _
  rw [len] at c1 c3
  have key : 2 ^ (2 * m) ≤ 2 ^ (2 * D.length) := by
    calc 2 ^ (2 * m) ≤ 2 ^ D.length * cnt (2 * m) (inP M) := c1
      _ ≤ 2 ^ D.length * 2 ^ D.length := Nat.mul_le_mul_left _ (Nat.le_trans c2 c3)
      _ = 2 ^ (2 * D.length) := by rw [← Nat.pow_add]; congr 1; omega
  apply Classical.byContradiction; intro hlt
  have big : 2 ^ (2 * D.length + 1) ≤ 2 ^ (2 * m) := Nat.pow_le_pow_right (by decide) (by omega)
  rw [Nat.pow_succ] at big
  have p := Nat.pos_pow_of_pos (2 * D.length) (show 0 < 2 by decide)
  omega
/-- The record's marks: one X position from each coordinate pair. -/
def xmarks : Nat → List (List Bool)
  | 0 => []
  | m + 1 => (true :: false :: zeros (2 * m)) :: (xmarks m).map (fun l => false :: false :: l)
theorem xmarks_len : ∀ m, ∀ e ∈ xmarks m, e.length = 2 * m
  | 0, e, h => by cases h
  | m + 1, e, h => by
    rcases List.mem_cons.mp h with h | h
    · rw [h]; simp [zeros]; omega
    · obtain ⟨l, hl, rfl⟩ := List.mem_map.mp h; simp [xmarks_len m l hl]; omega
theorem xmarks_count : ∀ m, (xmarks m).length = m
  | 0 => rfl
  | m + 1 => by simp [xmarks, xmarks_count m]
theorem sp_zeros_left (m : Nat) (x : List Bool) (hx : x.length = 2 * m) : sp (zeros (2 * m)) x = false := by
  rw [sp_symm m _ _ (by simp [zeros]) hx, sp_zeros m x hx]
theorem xmarks_silent : ∀ m, ∀ e ∈ xmarks m, ∀ e' ∈ xmarks m, sp e e' = false
  | 0, e, h, _, _ => by cases h
  | m + 1, e, h, e', h' => by
    have f0l : (true :: false :: zeros (2 * m)).length = 2 * (m + 1) := by simp [zeros]; omega
    rcases List.mem_cons.mp h with h | h <;> rcases List.mem_cons.mp h' with h' | h'
    · subst h; subst h'; exact sp_self (m + 1) _ f0l
    · subst h; obtain ⟨l, hl, rfl⟩ := List.mem_map.mp h'
      simp only [sp]; rw [sp_zeros_left m l (xmarks_len m l hl)]; rfl
    · subst h'; obtain ⟨l, hl, rfl⟩ := List.mem_map.mp h
      simp only [sp]; rw [sp_zeros m l (xmarks_len m l hl)]; rfl
    · obtain ⟨l, hl, rfl⟩ := List.mem_map.mp h; obtain ⟨l', hl', rfl⟩ := List.mem_map.mp h'
      simp only [sp]; rw [xmarks_silent m l hl l' hl']; rfl
theorem xmarks_lag : ∀ m (a b : List Bool), a.length = 2 * m → b.length = 2 * m →
    (∀ e ∈ xmarks m, sp e a = false) → (∀ e ∈ xmarks m, sp e b = false) → sp a b = false
  | 0, a, b, ha, hb, _, _ => by rw [nil_of a ha, nil_of b hb]; rfl
  | m + 1, a, b, ha, hb, h1, h2 => by
    obtain ⟨a0, a1, a', rfl, ha'⟩ := two_cons a m ha
    obtain ⟨b0, b1, b', rfl, hb'⟩ := two_cons b m hb
    have f0a := h1 _ (List.mem_cons_self _ _)
    have f0b := h2 _ (List.mem_cons_self _ _)
    simp only [sp, sp_zeros_left m a' ha', sp_zeros_left m b' hb'] at f0a f0b
    have ra : ∀ e ∈ xmarks m, sp e a' = false := fun e he => by
      have := h1 (false :: false :: e) (List.mem_cons_of_mem _ (List.mem_map.mpr ⟨e, he, rfl⟩)); simpa [sp] using this
    have rb : ∀ e ∈ xmarks m, sp e b' = false := fun e he => by
      have := h2 (false :: false :: e) (List.mem_cons_of_mem _ (List.mem_map.mpr ⟨e, he, rfl⟩)); simpa [sp] using this
    simp only [sp]; rw [xmarks_lag m a' b' ha' hb' ra rb]
    revert f0a f0b; cases a0 <;> cases a1 <;> cases b0 <;> cases b1 <;> simp
def xmarksV (m : Nat) : List (Vec (2 * m)) := (xmarks m).pmap (fun l h => ⟨l, h⟩) (xmarks_len m)
/-- The One Bit Witness Theorem. In the 2m-cell space, the m marks detect the order of every positive pair, and every
    detector that does has at least m marks. -/
theorem one_bit_witness (m : Nat) :
    (xmarksV m).length = m ∧
    (∀ a b : Vec (2 * m), (space m).B a b = true → ∃ x,
      ¬ ((space m).T a ((space m).T b x) ∈ xmarksV m ↔ (space m).T b ((space m).T a x) ∈ xmarksV m)) ∧
    (∀ D : List (Vec (2 * m)), (∀ a b, (space m).B a b = true → ∃ x,
      ¬ ((space m).T a ((space m).T b x) ∈ D ↔ (space m).T b ((space m).T a x) ∈ D)) → m ≤ D.length) := by
  have memV : ∀ e ∈ xmarksV m, e.1 ∈ xmarks m := fun e he => by
    obtain ⟨l, hl, rfl⟩ := List.mem_pmap.mp he; exact hl
  refine ⟨by simp [xmarksV, xmarks_count], fun a b hab => ?_, fun D hD => ?_⟩
  · apply (space m).detect_works (xmarksV m) (fun e he e' he' => xmarks_silent m _ (memV e he) _ (memV e' he'))
      (fun a b ha hb => ?_) a b hab
    apply xmarks_lag m a.1 b.1 a.2 b.2
    · intro e he; exact ha ⟨e, xmarks_len m e he⟩ (List.mem_pmap.mpr ⟨e, he, rfl⟩)
    · intro e he; exact hb ⟨e, xmarks_len m e he⟩ (List.mem_pmap.mpr ⟨e, he, rfl⟩)
  · apply lower_bound m D
    intro a b ha hb
    cases hab : (space m).B a b
    · rfl
    · obtain ⟨x, hx⟩ := hD a b hab
      exact absurd ((space m).detect_fails D a b ha hb x) hx
end OneBit
