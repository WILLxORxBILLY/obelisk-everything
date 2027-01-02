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
