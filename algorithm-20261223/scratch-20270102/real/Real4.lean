namespace Realize
open SwitchSAT
def bitVals (n : Nat) (w f : List (Fin 3)) : List Bool := (List.range n).map fun i => decide (w.getD i 0 ≠ f.getD i 0)
/-- The block's colouring for input word w. -/
def blockCol (n : Nat) (w f : List (Fin 3)) (β v : Nat) : Fin 3 :=
  if v < β + 6 * n then
    let i := (v - β) / 6
    let r := (v - β) % 6
    let a := f.getD i 0
    let x := w.getD i 0
    let t := tsearch a x
    if r = 0 then bitOf a x else if r = 1 then t.1 else if r = 2 then t.2.1 else if r = 3 then t.2.2.1
    else if r = 4 then t.2.2.2.1 else t.2.2.2.2
  else chainCol false (bitVals n w f) (β + 6 * n) v
theorem block_colour (n : Nat) (hn : 1 ≤ n) (w f : List (Fin 3)) (β : Nat) (hβ : n + 3 ≤ β) (c : Nat → Fin 3)
    (hin : ∀ i, i < n → c i = w.getD i 0) (h0 : c n = 0) (h1 : c (n + 1) = 1) (h2 : c (n + 2) = 2)
    (hreg : ∀ v, β ≤ v → v < β + 11 * n → c v = blockCol n w f β v)
    (hdiff : ∃ i, i < n ∧ w.getD i 0 ≠ f.getD i 0) : Proper (blockEdges n f β) c := by
  have bitc : ∀ i, i < n → c (β + 6 * i) = bitOf (f.getD i 0) (w.getD i 0) := by
    intro i hi
    rw [hreg _ (by omega) (by omega)]; unfold blockCol
    rw [if_pos (by omega), show (β + 6 * i - β) / 6 = i by omega, show (β + 6 * i - β) % 6 = 0 by omega]; rfl
  intro e he
  rcases List.mem_append.mp he with he | he
  · obtain ⟨i, hi, he⟩ := List.mem_flatMap.mp he
    have hi' := List.mem_range.mp hi
    obtain ⟨e', he', rfl⟩ := List.mem_map.mp he
    let a := f.getD i 0
    let x := w.getD i 0
    let t := tsearch a x
    have agree : ∀ v, v ≤ 9 → c (embT n β i v) = lc x (bitOf a x) t.1 t.2.1 t.2.2.1 t.2.2.2.1 t.2.2.2.2 v := by
      have r : ∀ r, 1 ≤ r → r ≤ 5 → c (β + 6 * i + r) = blockCol n w f β (β + 6 * i + r) :=
        fun r _ _ => hreg _ (by omega) (by omega)
      have q : ∀ r, r ≤ 5 → (β + 6 * i + r - β) / 6 = i ∧ (β + 6 * i + r - β) % 6 = r := fun r _ => ⟨by omega, by omega⟩
      have lt : ∀ r, r ≤ 5 → β + 6 * i + r < β + 6 * n := fun r _ => by omega
      intro v hv
      match v, hv with
      | 0, _ => simp [embT, lc, hin i hi', x]
      | 1, _ => simp only [embT, lc]; simp; exact bitc i hi'
      | 2, _ => simp only [embT, lc]; simp; rw [show β + 6 * i + 1 = β + 6 * i + 1 from rfl, r 1 (by omega) (by omega)]
                unfold blockCol; rw [if_pos (lt 1 (by omega)), (q 1 (by omega)).1, (q 1 (by omega)).2]; rfl
      | 3, _ => simp only [embT, lc]; simp; rw [r 2 (by omega) (by omega)]
                unfold blockCol; rw [if_pos (lt 2 (by omega)), (q 2 (by omega)).1, (q 2 (by omega)).2]; rfl
      | 4, _ => simp only [embT, lc]; simp; rw [r 3 (by omega) (by omega)]
                unfold blockCol; rw [if_pos (lt 3 (by omega)), (q 3 (by omega)).1, (q 3 (by omega)).2]; rfl
      | 5, _ => simp only [embT, lc]; simp; rw [r 4 (by omega) (by omega)]
                unfold blockCol; rw [if_pos (lt 4 (by omega)), (q 4 (by omega)).1, (q 4 (by omega)).2]; rfl
      | 6, _ => simp only [embT, lc]; simp; rw [r 5 (by omega) (by omega)]
                unfold blockCol; rw [if_pos (lt 5 (by omega)), (q 5 (by omega)).1, (q 5 (by omega)).2]; rfl
      | 7, _ => simp [embT, lc, h0]
      | 8, _ => simp [embT, lc, h1]
      | 9, _ => simp [embT, lc, h2]
    have ok := tsearch_ok a x
    have hs := test_small a e' he'
    have := List.all_eq_true.mp ok e' he'
    simp only [bne_iff_ne, ne_eq] at this
    show c (embT n β i e'.1) ≠ c (embT n β i e'.2)
    rw [agree _ hs.1, agree _ hs.2]; exact this
  · have hne : bitVals n w f ≠ [] := by cases n with | zero => omega | succ k => simp [bitVals, List.range_succ_eq_map]
    refine chain_colour c n (n + 2) h0 h2 ((List.range n).map fun i => β + 6 * i) (bitVals n w f) n false (β + 6 * n)
      (by simp [bitVals]) (by rw [h0]; rfl) ?_ ?_ ?_ (by omega) (by omega) (by omega) hne ?_ e he
    · intro i hi
      simp only [List.length_map, List.length_range] at hi
      rw [getD_range_map _ _ _ _ hi, bitVals, getD_range_map _ _ _ _ hi, bitc i hi, bitOf_fb]
    · intro v hv hv'
      simp only [List.length_map, List.length_range] at hv'
      rw [hreg v (by omega) (by omega)]; unfold blockCol; rw [if_neg (by omega)]
    · intro l hl; obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hl; have := List.mem_range.mp hi; omega
    · rw [chainB_iff _ _ hne]
      obtain ⟨i, hi, hd⟩ := hdiff
      simp only [Bool.false_or, bitVals, List.any_map, List.any_eq_true, List.mem_range, Function.comp, id,
        decide_eq_true_eq]
      exact ⟨i, hi, hd⟩
def blocksCol (n : Nat) (w : List (Fin 3)) : List (List (Fin 3)) → Nat → Nat → Fin 3
  | [], _, _ => 0
  | f :: fs, β, v => if v < β + 11 * n then blockCol n w f β v else blocksCol n w fs (β + 11 * n) v
def gcol (n : Nat) (w : List (Fin 3)) (fs : List (List (Fin 3))) (v : Nat) : Fin 3 :=
  if v < n then w.getD v 0 else if v = n then 0 else if v = n + 1 then 1 else if v = n + 2 then 2
  else blocksCol n w fs (n + 3) v
theorem blocks_colour (n : Nat) (hn : 1 ≤ n) (w : List (Fin 3)) (fs0 : List (List (Fin 3))) (c : Nat → Fin 3)
    (hin : ∀ i, i < n → c i = w.getD i 0) (h0 : c n = 0) (h1 : c (n + 1) = 1) (h2 : c (n + 2) = 2) :
    ∀ (fs : List (List (Fin 3))) β, n + 3 ≤ β → (∀ v, β ≤ v → c v = blocksCol n w fs β v) →
    (∀ f ∈ fs, ∃ i, i < n ∧ w.getD i 0 ≠ f.getD i 0) → Proper (blocks n β fs) c
  | [], _, _, _, _ => fun e he => by cases he
  | f :: fs, β, hβ, H, hd => by
    intro e he
    rcases List.mem_append.mp he with he | he
    · exact block_colour n hn w f β hβ c hin h0 h1 h2
        (fun v hv hv' => by rw [H v hv]; simp only [blocksCol]; rw [if_pos hv'])
        (hd f (List.mem_cons_self f fs)) e he
    · exact blocks_colour n hn w fs0 c hin h0 h1 h2 fs (β + 11 * n) (by omega)
        (fun v hv => by rw [H v (by omega)]; simp only [blocksCol]; rw [if_neg (by omega)])
        (fun g hg => hd g (List.mem_cons_of_mem f hg)) e he
theorem blocks_forced (n : Nat) (hn : 1 ≤ n) (c : Nat → Fin 3) (h0 : c n = 0) (h1 : c (n + 1) = 1)
    (h2 : c (n + 2) = 2) : ∀ (fs : List (List (Fin 3))) β, Proper (blocks n β fs) c →
    ∀ f ∈ fs, ∃ i, i < n ∧ c i ≠ f.getD i 0
  | [], _, _ => fun f hf => by cases hf
  | g :: fs, β, hP => by
    obtain ⟨hg, hr⟩ := proper_append _ _ c hP
    intro f hf
    rcases List.mem_cons.mp hf with rfl | hf
    · exact block_forced n hn f β c h0 h1 h2 hg
    · exact blocks_forced n hn c h0 h1 h2 fs (β + 11 * n) hr f hf
/-- Relabelling the palette back to 0, 1, 2. -/
def relab (a b : Fin 3) (x : Fin 3) : Fin 3 := if x = a then 0 else if x = b then 1 else 2
theorem relab_inj : ∀ a b d : Fin 3, a ≠ b → b ≠ d → a ≠ d → ∀ x y, relab a b x = relab a b y → x = y := by decide
theorem relab_vals : ∀ a b d : Fin 3, a ≠ b → b ≠ d → a ≠ d → relab a b a = 0 ∧ relab a b b = 1 ∧ relab a b d = 2 := by
  decide
/-- **Realization.** Every relabelling-invariant table R of three-colour patterns on n ≥ 1 inputs is exactly the set of
    input patterns of the proper 3-colourings of `graph n R`. -/
theorem realize (n : Nat) (hn : 1 ≤ n) (R : List (Fin 3) → Bool)
    (inv : ∀ σ : Fin 3 → Fin 3, (∀ x y, σ x = σ y → x = y) → ∀ w, R (w.map σ) = R w)
    (w : List (Fin 3)) (hw : w.length = n) :
    (∃ c, Proper (graph n R) c ∧ ∀ i, i < n → c i = w.getD i 0) ↔ R w = true := by
  constructor
  · intro ⟨c, hP, hin⟩
    obtain ⟨hT, hB⟩ := proper_append _ _ c hP
    have t := fun e he => hT e he
    simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at t
    obtain ⟨d01, d12, d02⟩ := t
    let ρ := relab (c n) (c (n + 1))
    have inj := relab_inj _ _ _ d01 d12 d02
    obtain ⟨r0, r1, r2⟩ := relab_vals _ _ _ d01 d12 d02
    let c' : Nat → Fin 3 := fun v => ρ (c v)
    have hP' : Proper (blocks n (n + 3) ((pats n).filter fun f => !R f)) c' :=
      fun e he h => hB e he (inj _ _ h)
    have avoid := blocks_forced n hn c' r0 r1 r2 _ _ hP'
    let w' := w.map ρ
    have hw' : w'.length = n := by simp [w', hw]
    have key : R w' = true := by
      apply Classical.byContradiction; intro hR
      have : w' ∈ (pats n).filter fun f => !R f := List.mem_filter.mpr ⟨mem_pats n w' hw', by simpa using hR⟩
      obtain ⟨i, hi, hne⟩ := avoid w' this
      apply hne
      show ρ (c i) = (w.map ρ).getD i 0
      rw [hin i hi, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_map]
      rw [List.getElem?_eq_getElem (by omega)]; rfl
    rw [← inv ρ inj w]; exact key
  · intro hR
    let fs := (pats n).filter fun f => !R f
    refine ⟨gcol n w fs, ?_, fun i hi => by simp [gcol, hi]⟩
    have g0 : gcol n w fs n = 0 := by simp [gcol]
    have g1 : gcol n w fs (n + 1) = 1 := by unfold gcol; rw [if_neg (by omega), if_neg (by omega), if_pos rfl]
    have g2 : gcol n w fs (n + 2) = 2 := by
      unfold gcol; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos rfl]
    intro e he
    rcases List.mem_append.mp he with he | he
    · simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at he
      rcases he with rfl | rfl | rfl <;> simp only [g0, g1, g2] <;> decide
    · refine blocks_colour n hn w fs (gcol n w fs) (fun i hi => by simp [gcol, hi]) g0 g1 g2 fs (n + 3) (Nat.le_refl _)
        (fun v hv => by simp only [gcol]; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega),
          if_neg (by omega)]) ?_ e he
      intro f hf
      obtain ⟨hfp, hfR⟩ := List.mem_filter.mp hf
      have hfl := pats_len n f hfp
      apply Classical.byContradiction; intro hno
      have : w = f := pat_ext w f (by rw [hw, hfl]) (fun i hi => by
        apply Classical.byContradiction; intro h; exact hno ⟨i, by omega, h⟩)
      subst this; simp [hR] at hfR
/-- And only invariant tables occur: the input patterns of any graph are closed under relabelling the colours. -/
theorem only_invariant (E : List (Nat × Nat)) (n : Nat) (σ : Fin 3 → Fin 3) (hσ : ∀ x y, σ x = σ y → x = y)
    (w : List (Fin 3)) (hw : ∃ c, Proper E c ∧ ∀ i, i < n → c i = w.getD i 0) (hl : w.length = n) :
    ∃ c, Proper E c ∧ ∀ i, i < n → c i = (w.map σ).getD i 0 := by
  obtain ⟨c, hP, hin⟩ := hw
  refine ⟨fun v => σ (c v), fun e he h => hP e he (hσ _ _ h), fun i hi => ?_⟩
  show σ (c i) = _
  rw [hin i hi, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_map,
    List.getElem?_eq_getElem (by omega)]; rfl
end Realize
