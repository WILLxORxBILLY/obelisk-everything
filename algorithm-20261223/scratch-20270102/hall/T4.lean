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
namespace HallDef
/-- A partial matching: the matched left vertices `mt`, their partners `f`. -/
def PMatch (adj : Nat → Nat → Bool) (n m : Nat) (mt : Nat → Bool) (f : Nat → Nat) : Prop :=
  (∀ i, i < n → mt i = true → f i < m ∧ adj i (f i) = true) ∧
  (∀ i j, i < n → j < n → mt i = true → mt j = true → f i = f j → i = j)
theorem cnt_split (p q : Nat → Bool) (k : Nat) : cnt p k = cnt (fun i => p i && q i) k + cnt (fun i => p i && !q i) k := by
  have e := cnt_ie (fun i => p i && q i) (fun i => p i && !q i) k
  rw [cnt_congr (fun i => (p i && q i) || (p i && !q i)) p k (fun i _ => by dsimp only; cases p i <;> cases q i <;> rfl),
    cnt_congr (fun i => (p i && q i) && (p i && !q i)) (fun _ => false) k (fun i _ => by dsimp only; cases p i <;> cases q i <;> rfl),
    cnt_false] at e
  omega
/-- **Deficiency form.** If every left set A has |A| ≤ |N(A)| + k, a matching leaves at most k left vertices
    unmatched. -/
theorem hall_def (adj : Nat → Nat → Bool) (n m k : Nat) (h : ∀ A, cnt A n ≤ cnt (nb adj n A) m + k) :
    ∃ mt f, PMatch adj n m mt f ∧ n ≤ cnt mt n + k := by
  let adj' : Nat → Nat → Bool := fun i j => if j < m then adj i j else true
  have H : Hall adj' n (m + k) := by
    intro A
    rw [cnt_add]
    have low : cnt (nb adj' n A) m = cnt (nb adj n A) m := cnt_congr _ _ m (fun j hj => by
      apply Bool.eq_iff_iff.mpr; rw [nb_iff, nb_iff]; simp [adj', hj])
    by_cases ex : ∃ i, i < n ∧ A i = true
    · have high : cnt (fun t => nb adj' n A (m + t)) k = k := by
        rw [cnt_congr _ (fun _ => true) k (fun t _ => by
          obtain ⟨i, hi, ai⟩ := ex
          exact (nb_iff _ _ _ _).mpr ⟨i, hi, ai, by simp [adj']⟩), cnt_true]
      have := h A; omega
    · have : cnt A n = 0 := by
        rw [cnt_congr A (fun _ => false) n (fun i hi => by
          cases hA : A i
          · rfl
          · exact absurd ⟨i, hi, hA⟩ ex), cnt_false]
      omega
  obtain ⟨f, hf⟩ := hall n (m + k) _ adj' (Nat.le_refl _) H
  refine ⟨fun i => decide (f i < m), f, ⟨fun i hi hm => ?_, fun i j hi hj _ _ e => hf.2 i j hi hj e⟩, ?_⟩
  · have hm' : f i < m := by simpa using hm
    have := (hf.1 i hi).2; simp only [adj', hm', if_true] at this; exact ⟨hm', this⟩
  · have un : cnt (fun i => !decide (f i < m)) n ≤ cnt (fun j => decide (m ≤ j)) (m + k) :=
      inj_cnt _ f (m + k) n _ (fun i hi hu => ⟨(hf.1 i hi).1, by simp at hu ⊢; omega⟩)
        (fun i j hi hj _ _ e => hf.2 i j hi hj e)
    have tot : cnt (fun j => decide (m ≤ j)) (m + k) = k := by
      rw [cnt_add, cnt_congr _ (fun _ => false) m (fun j hj => by simp; omega), cnt_false,
        cnt_congr _ (fun _ => true) k (fun t _ => by simp), cnt_true]; omega
    have sp := cnt_split (fun _ => true) (fun i => decide (f i < m)) n
    rw [cnt_true] at sp
    simp only [Bool.true_and] at sp
    omega
/-- The Neighborhood Deficit Theorem, upper bound: for any partial matching of the double cover (left i to right j
    exactly when ij is an edge) and any set S of cells, matched + (|S| − |N(S)|) ≤ n. -/
theorem deficit_upper (G : Nat → Nat → Bool) (n : Nat) (mt : Nat → Bool) (f : Nat → Nat) (hM : PMatch G n n mt f)
    (S : Nat → Bool) : cnt mt n + cnt S n ≤ n + cnt (nb G n S) n := by
  have inj : cnt (fun i => S i && mt i) n ≤ cnt (nb G n S) n :=
    inj_cnt _ f n n _ (fun i hi h => by
      simp only [Bool.and_eq_true] at h
      exact ⟨(hM.1 i hi h.2).1, (nb_iff _ _ _ _).mpr ⟨i, hi, h.1, (hM.1 i hi h.2).2⟩⟩)
      (fun i j hi hj si sj e => hM.2 i j hi hj (by simp at si; exact si.2) (by simp at sj; exact sj.2) e)
  have s1 := cnt_split S mt n
  have s2 := cnt_split (fun _ => true) mt n
  rw [cnt_true] at s2; simp only [Bool.true_and] at s2
  have s3 : cnt (fun i => S i && !mt i) n ≤ cnt (fun i => !mt i) n := cnt_mono _ _ n (fun i _ h => by
    simp only [Bool.and_eq_true] at h; exact h.2)
  have eta : cnt (fun i => mt i) n = cnt mt n := rfl
  omega
def Indep (G : Nat → Nat → Bool) (n : Nat) (S : Nat → Bool) : Prop :=
  ∀ i j, i < n → j < n → S i = true → S j = true → G i j = false
/-- The Neighborhood Deficit Theorem, attainment: if every independent set S has |S| − |N(S)| ≤ k, the double cover
    has a matching of size at least n − k. With the upper bound: the maximum matching is n − δ. -/
theorem deficit_attained (G : Nat → Nat → Bool) (n k : Nat) (symm : ∀ i j, G i j = G j i)
    (hk : ∀ S, Indep G n S → cnt S n ≤ cnt (nb G n S) n + k) : ∃ mt f, PMatch G n n mt f ∧ n ≤ cnt mt n + k := by
  apply hall_def G n n k
  intro A
  -- the record's reduction: I = A ∖ N(A) is independent, and N(I) ⊆ N(A) ∖ A
  let I : Nat → Bool := fun i => A i && !nb G n A i
  have indep : Indep G n I := by
    intro i j hi hj si sj
    cases hg : G i j
    · rfl
    · exfalso
      simp only [I, Bool.and_eq_true, Bool.not_eq_true'] at si sj
      have : nb G n A j = true := (nb_iff _ _ _ _).mpr ⟨i, hi, si.1, hg⟩
      rw [this] at sj; exact Bool.noConfusion sj.2
  have sub : cnt (nb G n I) n ≤ cnt (fun j => nb G n A j && !A j) n := cnt_mono _ _ n (fun j hj h => by
    obtain ⟨i, hi, ii, gij⟩ := (nb_iff _ _ _ _).mp h
    simp only [I, Bool.and_eq_true, Bool.not_eq_true'] at ii
    simp only [Bool.and_eq_true, Bool.not_eq_true']
    refine ⟨(nb_iff _ _ _ _).mpr ⟨i, hi, ii.1, gij⟩, ?_⟩
    cases hA : A j
    · rfl
    · exfalso
      have : nb G n A i = true := (nb_iff _ _ _ _).mpr ⟨j, hj, hA, by rw [symm]; exact gij⟩
      rw [this] at ii; exact Bool.noConfusion ii.2)
  have h1 := hk I indep
  have s1 := cnt_split A (nb G n A) n
  have s2 := cnt_split (nb G n A) A n
  have e : cnt (fun i => A i && nb G n A i) n = cnt (fun i => nb G n A i && A i) n :=
    cnt_congr _ _ n (fun i _ => Bool.and_comm _ _)
  have eI : cnt I n = cnt (fun i => A i && !nb G n A i) n := rfl
  omega
end HallDef
namespace HallDef
/-- A maximizing independent set exists (δ is attained). -/
theorem deficit_exists (G : Nat → Nat → Bool) (n : Nat) : ∃ S0, Indep G n S0 ∧ cnt (nb G n S0) n ≤ cnt S0 n ∧
    ∀ S, Indep G n S → cnt S n + cnt (nb G n S0) n ≤ cnt S0 n + cnt (nb G n S) n := by
  let P : Nat → Prop := fun d => ∃ S, Indep G n S ∧ cnt (nb G n S) n + d ≤ cnt S n
  have p0 : P 0 := ⟨fun _ => false, fun _ _ _ _ h => absurd h (by simp), by
    rw [cnt_congr (nb G n fun _ => false) (fun _ => false) n (fun j _ => by
      cases h : nb G n (fun _ => false) j
      · rfl
      · obtain ⟨_, _, hf, _⟩ := (nb_iff _ _ _ _).mp h; exact absurd hf (by simp)), cnt_false]; simp⟩
  have bnd : ∀ d, P d → d ≤ n := fun d ⟨S, _, h⟩ => by have := cnt_le S n; omega
  have top : ∃ d, P d ∧ ¬ P (d + 1) := by
    apply Classical.byContradiction; intro hno
    have all : ∀ d, P d := by
      intro d; induction d with
      | zero => exact p0
      | succ d ih => exact Classical.byContradiction fun h => hno ⟨d, ih, h⟩
    have := bnd (n + 1) (all (n + 1)); omega
  obtain ⟨d, ⟨S0, i0, h0⟩, hnot⟩ := top
  refine ⟨S0, i0, by omega, fun S iS => ?_⟩
  have : cnt S n ≤ cnt (nb G n S) n + d := Classical.byContradiction fun h => hnot ⟨S, iS, by omega⟩
  omega
/-- **The Neighborhood Deficit Theorem's matching, for every graph.** With δ = |S0| − |N(S0)| for a maximizing
    independent set S0, the double cover has a matching of size n − δ, and none larger. -/
theorem neighborhood_deficit (G : Nat → Nat → Bool) (n : Nat) (symm : ∀ i j, G i j = G j i) :
    ∃ S0 mt f, Indep G n S0 ∧ (∀ S, Indep G n S → cnt S n + cnt (nb G n S0) n ≤ cnt S0 n + cnt (nb G n S) n) ∧
      PMatch G n n mt f ∧ cnt mt n + cnt S0 n = n + cnt (nb G n S0) n ∧
      ∀ mt' f', PMatch G n n mt' f' → cnt mt' n ≤ cnt mt n := by
  obtain ⟨S0, i0, pos, hmax⟩ := deficit_exists G n
  obtain ⟨mt, f, hM, hsize⟩ := deficit_attained G n (cnt S0 n - cnt (nb G n S0) n) symm (fun S iS => by
    have := hmax S iS; omega)
  have up := deficit_upper G n mt f hM S0
  refine ⟨S0, mt, f, i0, hmax, hM, by omega, fun mt' f' hM' => ?_⟩
  have := deficit_upper G n mt' f' hM' S0
  omega
end HallDef
#print axioms HallDef.neighborhood_deficit
