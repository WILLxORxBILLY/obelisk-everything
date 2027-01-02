namespace HallDef
/-- The right neighbours of a left set A (left vertices below n). -/
def nb (adj : Nat → Nat → Bool) (n : Nat) (A : Nat → Bool) (j : Nat) : Bool := (List.range n).any fun i => A i && adj i j
theorem nb_iff (adj : Nat → Nat → Bool) (n : Nat) (A : Nat → Bool) (j : Nat) :
    nb adj n A j = true ↔ ∃ i, i < n ∧ A i = true ∧ adj i j = true := by
  simp [nb, List.any_eq_true, List.mem_range]
def Hall (adj : Nat → Nat → Bool) (n m : Nat) : Prop := ∀ A : Nat → Bool, cnt A n ≤ cnt (nb adj n A) m
def edges (adj : Nat → Nat → Bool) (m : Nat) : Nat → Nat
  | 0 => 0
  | i + 1 => edges adj m i + cnt (adj i) m
def IsMatch (adj : Nat → Nat → Bool) (n m : Nat) (f : Nat → Nat) : Prop :=
  (∀ i, i < n → f i < m ∧ adj i (f i) = true) ∧ (∀ i j, i < n → j < n → f i = f j → i = j)
def del (adj : Nat → Nat → Bool) (x y : Nat) (i j : Nat) : Bool := adj i j && !(i == x && j == y)
theorem row_le_edges (adj : Nat → Nat → Bool) (m x : Nat) : ∀ n, x < n → cnt (adj x) m ≤ edges adj m n
  | 0, h => absurd h (Nat.not_lt_zero _)
  | n + 1, h => by
    simp only [edges]
    by_cases hx : x = n
    · subst hx; omega
    · have := row_le_edges adj m x n (by omega); omega
theorem edges_del (adj : Nat → Nat → Bool) (m x y : Nat) (hy : y < m) (hxy : adj x y = true) :
    ∀ n, x < n → edges (del adj x y) m n + 1 = edges adj m n
  | 0, h => absurd h (Nat.not_lt_zero _)
  | n + 1, h => by
    simp only [edges]
    by_cases hx : x = n
    · subst hx
      have e1 : edges (del adj x y) m x = edges adj m x := by
        have : ∀ k, k ≤ x → edges (del adj x y) m k = edges adj m k := by
          intro k hk; induction k with
          | zero => rfl
          | succ k ih =>
            simp only [edges]; rw [ih (by omega), cnt_congr (del adj x y k) (adj k) m (fun j _ => by
              simp [del]; intro _; left; omega)]
        exact this x (Nat.le_refl _)
      have e2 := cnt_erase (adj x) y m hy hxy
      rw [e1, cnt_congr (del adj x y x) (fun j => adj x j && j != y) m (fun j _ => by simp [del, bne])]; omega
    · have := edges_del adj m x y hy hxy n (by omega)
      rw [cnt_congr (del adj x y n) (adj n) m (fun j _ => by simp [del]; intro _; left; omega)]; omega
/-- Base case: every left vertex has at most one edge. -/
theorem hall_base (adj : Nat → Nat → Bool) (n m : Nat) (H : Hall adj n m)
    (hb : ∀ x, x < n → cnt (adj x) m ≤ 1) : ∃ f, IsMatch adj n m f := by
  have one : ∀ x, x < n → 1 ≤ cnt (adj x) m := by
    intro x hx
    have h := H (fun i => i == x)
    rw [cnt_single x n hx] at h
    have : cnt (nb adj n fun i => i == x) m ≤ cnt (adj x) m := cnt_mono _ _ m (fun j _ hj => by
      obtain ⟨i, _, hi, ha⟩ := (nb_iff _ _ _ _).mp hj
      simp only [beq_iff_eq] at hi; subst hi; exact ha)
    omega
  refine ⟨fun x => first (adj x) m, fun i hi => first_ok _ m (one i hi), fun i j hi hj e => ?_⟩
  apply Classical.byContradiction; intro hij
  have fi := first_ok _ m (one i hi)
  have fj := first_ok _ m (one j hj)
  have h := H (fun t => t == i || t == j)
  have c2 : cnt (fun t => t == i || t == j) n = 2 := by
    have e := cnt_ie (fun t => t == i) (fun t => t == j) n
    rw [cnt_single i n hi, cnt_single j n hj,
      cnt_congr (fun t => (t == i) && (t == j)) (fun _ => false) n (fun t _ => by
        by_cases h1 : t = i <;> by_cases h2 : t = j <;> simp_all), cnt_false] at e
    omega
  have c1 : cnt (nb adj n fun t => t == i || t == j) m ≤ 1 := by
    rw [← cnt_single (first (adj i) m) m fi.1]
    apply cnt_mono; intro y hy hny
    obtain ⟨t, _, ht, ha⟩ := (nb_iff _ _ _ _).mp hny
    simp only [Bool.or_eq_true, beq_iff_eq] at ht
    simp only [beq_iff_eq]
    rcases ht with rfl | rfl
    · exact cnt_le_one _ m _ _ (hb t hi) hy fi.1 ha fi.2
    · have e' : first (adj i) m = first (adj t) m := e
      rw [e']; exact cnt_le_one _ m _ _ (hb t hj) hy fj.1 ha fj.2
  omega
/-- The exchange step: if x has two edges, deleting one of them keeps Hall's condition. -/
theorem hall_keep (adj : Nat → Nat → Bool) (n m x y1 y2 : Nat) (hx : x < n) (hne : y1 ≠ y2) (H : Hall adj n m) :
    Hall (del adj x y1) n m ∨ Hall (del adj x y2) n m := by
  apply Classical.byContradiction; intro hno
  have h1 : ¬ Hall (del adj x y1) n m := fun h => hno (Or.inl h)
  have h2 : ¬ Hall (del adj x y2) n m := fun h => hno (Or.inr h)
  unfold Hall at h1 h2
  obtain ⟨A1, hA1⟩ := Classical.not_forall.mp h1
  obtain ⟨A2, hA2⟩ := Classical.not_forall.mp h2
  have hA1' : cnt (nb (del adj x y1) n A1) m + 1 ≤ cnt A1 n := by omega
  have hA2' : cnt (nb (del adj x y2) n A2) m + 1 ≤ cnt A2 n := by omega
  -- x lies in both sets
  have inX : ∀ (A : Nat → Bool) (y : Nat), cnt (nb (del adj x y) n A) m + 1 ≤ cnt A n → A x = true := by
    intro A y hA
    apply Classical.byContradiction; intro hAx
    have : cnt (nb (del adj x y) n A) m = cnt (nb adj n A) m := cnt_congr _ _ m (fun j _ => by
      apply Bool.eq_iff_iff.mpr; rw [nb_iff, nb_iff]
      constructor
      · intro ⟨i, hi, ai, ad⟩; exact ⟨i, hi, ai, by simp [del] at ad; exact ad.1⟩
      · intro ⟨i, hi, ai, ad⟩
        have : i ≠ x := fun e => hAx (e ▸ ai)
        exact ⟨i, hi, ai, by simp [del, ad, this]⟩)
    have := H A; omega
  have x1 := inX A1 y1 hA1'
  have x2 := inX A2 y2 hA2'
  have sU : cnt (nb adj n (fun i => A1 i || A2 i)) m ≤
      cnt (fun j => nb (del adj x y1) n A1 j || nb (del adj x y2) n A2 j) m := cnt_mono _ _ m (fun j _ hj => by
    obtain ⟨i, hi, ui, ad⟩ := (nb_iff _ _ _ _).mp hj
    simp only [Bool.or_eq_true] at ui ⊢
    rcases ui with a | a
    · by_cases e : i = x ∧ j = y1
      · obtain ⟨rfl, rfl⟩ := e
        right; exact (nb_iff _ _ _ _).mpr ⟨i, hi, x2, by simp [del, ad, hne]⟩
      · left; exact (nb_iff _ _ _ _).mpr ⟨i, hi, a, by
          simp only [del, ad, Bool.true_and, Bool.not_eq_true', Bool.and_eq_false_iff, beq_eq_false_iff_ne, ne_eq]
          by_cases e1 : i = x
          · right; intro e2; exact e ⟨e1, e2⟩
          · left; exact e1⟩
    · by_cases e : i = x ∧ j = y2
      · obtain ⟨rfl, rfl⟩ := e
        left; exact (nb_iff _ _ _ _).mpr ⟨i, hi, x1, by simp [del, ad, Ne.symm hne]⟩
      · right; exact (nb_iff _ _ _ _).mpr ⟨i, hi, a, by
          simp only [del, ad, Bool.true_and, Bool.not_eq_true', Bool.and_eq_false_iff, beq_eq_false_iff_ne, ne_eq]
          by_cases e1 : i = x
          · right; intro e2; exact e ⟨e1, e2⟩
          · left; exact e1⟩)
  have sW : cnt (nb adj n (fun i => A1 i && A2 i && i != x)) m ≤
      cnt (fun j => nb (del adj x y1) n A1 j && nb (del adj x y2) n A2 j) m := cnt_mono _ _ m (fun j _ hj => by
    obtain ⟨i, hi, wi, ad⟩ := (nb_iff _ _ _ _).mp hj
    simp only [Bool.and_eq_true, bne_iff_ne, ne_eq] at wi
    obtain ⟨⟨a1, a2⟩, ix⟩ := wi
    simp only [Bool.and_eq_true]
    exact ⟨(nb_iff _ _ _ _).mpr ⟨i, hi, a1, by simp [del, ad, ix]⟩,
      (nb_iff _ _ _ _).mpr ⟨i, hi, a2, by simp [del, ad, ix]⟩⟩)
  have hU : cnt (fun i => A1 i || A2 i) n ≤ cnt (nb adj n (fun i => A1 i || A2 i)) m := H _
  have hW : cnt (fun i => A1 i && A2 i && i != x) n ≤ cnt (nb adj n (fun i => A1 i && A2 i && i != x)) m := H _
  have ieA : cnt (fun i => A1 i || A2 i) n + cnt (fun i => A1 i && A2 i) n = cnt A1 n + cnt A2 n := cnt_ie A1 A2 n
  have erW : cnt (fun i => A1 i && A2 i && i != x) n + 1 = cnt (fun i => A1 i && A2 i) n :=
    cnt_erase (fun i => A1 i && A2 i) x n hx (by simp [x1, x2])
  have ieP : cnt (fun j => nb (del adj x y1) n A1 j || nb (del adj x y2) n A2 j) m +
      cnt (fun j => nb (del adj x y1) n A1 j && nb (del adj x y2) n A2 j) m =
      cnt (nb (del adj x y1) n A1) m + cnt (nb (del adj x y2) n A2) m := cnt_ie _ _ m
  omega
/-- **Hall's theorem.** If every left set has at least as many neighbours, every left vertex can be matched. -/
theorem hall (n m : Nat) : ∀ e (adj : Nat → Nat → Bool), edges adj m n ≤ e → Hall adj n m → ∃ f, IsMatch adj n m f := by
  intro e
  induction e with
  | zero =>
    intro adj he H
    apply hall_base adj n m H
    intro x hx; have := row_le_edges adj m x n hx; omega
  | succ e ih =>
    intro adj he H
    by_cases hb : ∀ x, x < n → cnt (adj x) m ≤ 1
    · exact hall_base adj n m H hb
    · obtain ⟨x, hxx⟩ := Classical.not_forall.mp hb
      have hx : x < n := Classical.byContradiction fun h => hxx (fun h' => absurd h' h)
      have h2 : 2 ≤ cnt (adj x) m := Classical.byContradiction fun h => hxx (fun _ => by omega)
      obtain ⟨y1, y2, hy1, hy2, hne, a1, a2⟩ := cnt_two _ m h2
      have sub : ∀ y (f : Nat → Nat), IsMatch (del adj x y) n m f → IsMatch adj n m f := fun y f hf =>
        ⟨fun i hi => ⟨(hf.1 i hi).1, by have := (hf.1 i hi).2; simp [del] at this; exact this.1⟩, hf.2⟩
      rcases hall_keep adj n m x y1 y2 hx hne H with k | k
      · obtain ⟨f, hf⟩ := ih (del adj x y1) (by have := edges_del adj m x y1 hy1 a1 n hx; omega) k
        exact ⟨f, sub y1 f hf⟩
      · obtain ⟨f, hf⟩ := ih (del adj x y2) (by have := edges_del adj m x y2 hy2 a2 n hx; omega) k
        exact ⟨f, sub y2 f hf⟩
end HallDef
