import Mathlib
/-! # From which starts can a rule that counts stop?

Agent-written, Dec 28, 2026 (Maldacena session). Lean 4.15.0, Mathlib v4.15.0. Step 93. `NeverStops.lean` has one x and one y at the start.
Here the start is any number of things of each of the three meanings of one pair. A thing is how it was built. The law reads three
numbers for (u, v): how many things mean u, v and u + v. It may refuse for a while, and may treat the two orders differently.

`stops_iff`: some law acts, stops, and always stops at the same things whatever went first, exactly when all three meanings are there at the
start and one of them is strictly the most common. That is when the counts alone point out one meaning.
`withholds_iff`: some law acts, never shuts out by order anything that some run makes, and still withholds a comparison for ever, exactly
when the three counts at the start are not all equal. This is for starts with at least two meanings, other than one thing each of two
meanings and none of the third. That one is `NeverStops.lean`: there nothing is withheld.

The idea (`keeps_order`): when two meanings are tied, the law can not tell them apart. So a run can always be steered so that the one that
began behind never gets ahead. If all runs end the same, the end keeps the order of the start. But the last act used up its kind of pair, so
the meaning it made is as common as the product of the two others. -/
namespace WhichStartsStop
inductive Item | start (m : Fin 3) (i : ℕ) | made (u v : Item)
deriving DecidableEq
open Item
def mean : Item → Fin 3 | start m _ => m | made u v => -(mean u + mean v)
def cnt (R : Finset Item) (m : Fin 3) : ℕ := (R.filter fun i => mean i = m).card
def und (R : Finset Item) (m n : Fin 3) : Finset (Item × Item) :=
  ((R.filter fun i => mean i = m) ×ˢ (R.filter fun i => mean i = n)).filter fun p => made p.1 p.2 ∉ R
def don (R : Finset Item) (m n : Fin 3) : Finset (Item × Item) :=
  ((R.filter fun i => mean i = m) ×ˢ (R.filter fun i => mean i = n)).filter fun p => made p.1 p.2 ∈ R
/-- the start: `s m` things of meaning `m` -/
def S (s : Fin 3 → ℕ) : Finset Item := Finset.univ.biUnion fun m => (Finset.range (s m)).image (start m)
variable (s : Fin 3 → ℕ) (f : ℕ → ℕ → ℕ → Prop)
def Allows (R : Finset Item) (m n : Fin 3) : Prop := m ≠ n ∧ f (cnt R m) (cnt R n) (cnt R (-(m + n)))
inductive Reach : Finset Item → Prop
  | start : Reach (S s)
  | act {R : Finset Item} {m n : Fin 3} {p : Item × Item} : Reach R → Allows f R m n → p ∈ und R m n → Reach (insert (made p.1 p.2) R)
def Stuck (R : Finset Item) : Prop := ∀ m n, Allows f R m n → und R m n = ∅
/-- the law acts, some run stops, at `E`, no run makes anything outside `E`, and every run that stops, stops at `E` -/
structure StopsAt (E : Finset Item) : Prop where
  acts : E ≠ S s
  reach : Reach s f E
  stuck : Stuck f E
  all : ∀ R, Reach s f R → R ⊆ E
  same : ∀ R, Reach s f R → Stuck f R → R = E
variable {s f}
theorem mem_S {i : Item} : i ∈ S s ↔ ∃ m j, j < s m ∧ i = start m j := by
  simp only [S, Finset.mem_biUnion, Finset.mem_univ, true_and, Finset.mem_image, Finset.mem_range]
  constructor
  · rintro ⟨m, j, h, rfl⟩; exact ⟨m, j, h, rfl⟩
  · rintro ⟨m, j, h, rfl⟩; exact ⟨m, j, h, rfl⟩
theorem mem_und {R : Finset Item} {m n : Fin 3} {p : Item × Item} : p ∈ und R m n ↔ ((p.1 ∈ R ∧ mean p.1 = m) ∧ (p.2 ∈ R ∧ mean p.2 = n)) ∧ made p.1 p.2 ∉ R := by
  simp [und]
theorem mem_don {R : Finset Item} {m n : Fin 3} {p : Item × Item} : p ∈ don R m n ↔ ((p.1 ∈ R ∧ mean p.1 = m) ∧ (p.2 ∈ R ∧ mean p.2 = n)) ∧ made p.1 p.2 ∈ R := by
  simp [don]
def Closed (s : Fin 3 → ℕ) (R : Finset Item) : Prop := (∀ m j, start m j ∈ R ↔ j < s m) ∧ ∀ u v, made u v ∈ R → u ∈ R ∧ v ∈ R ∧ mean u ≠ mean v
theorem closed_of_reach {R : Finset Item} (h : Reach s f R) : Closed s R := by
  induction h with
  | start =>
    constructor
    · intro m j; rw [mem_S]; constructor
      · rintro ⟨m', j', h, e⟩; injection e with e1 e2; subst e1; subst e2; exact h
      · intro h; exact ⟨m, j, h, rfl⟩
    · intro u v k; rw [mem_S] at k; obtain ⟨_, _, _, e⟩ := k; cases e
  | @act R m n p _ a hp ih =>
    have q := mem_und.1 hp
    constructor
    · intro m j; rw [Finset.mem_insert, ← ih.1 m j]; constructor
      · rintro (h | h)
        · cases h
        · exact h
      · exact Or.inr
    · intro u v k
      rcases Finset.mem_insert.1 k with k | k
      · injection k with k1 k2; subst k1; subst k2
        exact ⟨Finset.mem_insert_of_mem q.1.1.1, Finset.mem_insert_of_mem q.1.2.1, by rw [q.1.1.2, q.1.2.2]; exact a.1⟩
      · obtain ⟨a1, a2, a3⟩ := ih.2 u v k; exact ⟨Finset.mem_insert_of_mem a1, Finset.mem_insert_of_mem a2, a3⟩
theorem und_add_don (R : Finset Item) (m n : Fin 3) : (und R m n).card + (don R m n).card = cnt R m * cnt R n := by
  unfold und don cnt; rw [← Finset.card_product, add_comm]; exact Finset.filter_card_add_filter_neg_card_eq_card _
theorem made_inj : Function.Injective fun p : Item × Item => made p.1 p.2 := by
  rintro ⟨a, b⟩ ⟨c, d⟩ h; simp at h; simp [h]
theorem cnt_split {R : Finset Item} (c : Closed s R) (m n : Fin 3) (h : m ≠ n) :
    cnt R (-(m + n)) = s (-(m + n)) + (don R m n).card + (don R n m).card := by
  classical
  set k : Fin 3 := -(m + n) with hk
  have e : (R.filter fun i => mean i = k) = ((Finset.range (s k)).image (start k) ∪ (don R m n).image fun p => made p.1 p.2) ∪ (don R n m).image fun p => made p.1 p.2 := by
    ext i; simp only [Finset.mem_filter, Finset.mem_union, Finset.mem_image, mem_don, Finset.mem_range, Prod.exists]
    constructor
    · rintro ⟨hi, e⟩
      cases i with
      | start m' j => obtain rfl : m' = k := e
                      exact Or.inl (Or.inl ⟨j, (c.1 _ j).1 hi, rfl⟩)
      | made u v =>
        obtain ⟨a1, a2, a3⟩ := c.2 u v hi
        have g : ∀ a b m n : Fin 3, m ≠ n → a ≠ b → -(a + b) = -(m + n) → (a = m ∧ b = n) ∨ (a = n ∧ b = m) := by decide
        rcases g _ _ m n h a3 e with ⟨g1, g2⟩ | ⟨g1, g2⟩
        · exact Or.inl (Or.inr ⟨u, v, ⟨⟨⟨a1, g1⟩, a2, g2⟩, hi⟩, rfl⟩)
        · exact Or.inr ⟨u, v, ⟨⟨⟨a1, g1⟩, a2, g2⟩, hi⟩, rfl⟩
    · rintro ((⟨j, hj, rfl⟩ | ⟨u, v, ⟨⟨⟨_, g1⟩, _, g2⟩, hi⟩, rfl⟩) | ⟨u, v, ⟨⟨⟨_, g1⟩, _, g2⟩, hi⟩, rfl⟩)
      · exact ⟨(c.1 _ j).2 hj, rfl⟩
      · exact ⟨hi, by show -(mean u + mean v) = _; rw [g1, g2]⟩
      · exact ⟨hi, by show -(mean u + mean v) = _; rw [g1, g2, add_comm]⟩
  have si : Function.Injective (start k) := fun a b h => by injection h
  unfold cnt; rw [e, Finset.card_union_of_disjoint, Finset.card_union_of_disjoint, Finset.card_image_of_injective _ made_inj, Finset.card_image_of_injective _ made_inj, Finset.card_image_of_injective _ si, Finset.card_range]
  · rw [Finset.disjoint_left]; intro i hi hj
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.1 hi; obtain ⟨p, _, h⟩ := Finset.mem_image.1 hj; cases h
  · rw [Finset.disjoint_left]; intro i hi hj
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hj
    rcases Finset.mem_union.1 hi with hi | hi
    · obtain ⟨j, _, h⟩ := Finset.mem_image.1 hi; cases h
    · obtain ⟨q, hq, e⟩ := Finset.mem_image.1 hi
      have := made_inj e; subst this; exact h ((mem_don.1 hq).1.1.2.symm.trans (mem_don.1 hp).1.1.2)
theorem cnt_insert {R : Finset Item} {m n : Fin 3} {p : Item × Item} (hp : p ∈ und R m n) (k : Fin 3) :
    cnt (insert (made p.1 p.2) R) k = cnt R k + if k = -(m + n) then 1 else 0 := by
  have q := mem_und.1 hp
  have e : mean (made p.1 p.2) = -(m + n) := by show -(mean p.1 + mean p.2) = _; rw [q.1.1.2, q.1.2.2]
  unfold cnt; rw [Finset.filter_insert, e]
  by_cases h : k = -(m + n)
  · subst h; simp only [if_true]; rw [Finset.card_insert_of_not_mem]; intro h; exact q.2 (Finset.mem_filter.1 h).1
  · rw [if_neg (Ne.symm h), if_neg h]; rfl
theorem card_act {R : Finset Item} {m n : Fin 3} {p : Item × Item} (hp : p ∈ und R m n) : (insert (made p.1 p.2) R).card = R.card + 1 :=
  Finset.card_insert_of_not_mem (mem_und.1 hp).2
theorem und_pos {R : Finset Item} {m n : Fin 3} {p : Item × Item} (hp : p ∈ und R m n) : 1 ≤ cnt R m ∧ 1 ≤ cnt R n := by
  have q := mem_und.1 hp
  exact ⟨Finset.card_pos.2 ⟨p.1, Finset.mem_filter.2 q.1.1⟩, Finset.card_pos.2 ⟨p.2, Finset.mem_filter.2 q.1.2⟩⟩
/-- any run that is not at `E` yet can act -/
theorem can_act {E R : Finset Item} (H : StopsAt s f E) (r : Reach s f R) (ne : R ≠ E) : ∃ m n p, Allows f R m n ∧ p ∈ und R m n := by
  by_contra h; push_neg at h
  exact ne (H.same R r fun m n a => Finset.eq_empty_iff_forall_not_mem.2 fun p => h m n p a)
theorem closer {E R : Finset Item} (H : StopsAt s f E) {m n : Fin 3} {p : Item × Item} (r : Reach s f R) (a : Allows f R m n) (hp : p ∈ und R m n) :
    E.card - (insert (made p.1 p.2) R).card < E.card - R.card := by
  have := Finset.card_le_card (H.all _ (Reach.act r a hp)); rw [card_act hp] at this ⊢; omega

/-- **Ties can be steered.** If X is not ahead of Y at some record, and Y was there at the start or there are two things of the third
meaning, then X is not ahead of Y in the end. -/
theorem keeps_order {E : Finset Item} (H : StopsAt s f E) {X Y Z : Fin 3} (xy : X ≠ Y) (hz : Z = -(X + Y)) :
    ∀ (k : ℕ) (R : Finset Item), Reach s f R → cnt R X ≤ cnt R Y → (1 ≤ s Y ∨ 2 ≤ cnt R Z) → E.card - R.card = k → cnt E X ≤ cnt E Y := by
  intro k; induction k using Nat.strong_induction_on with
  | _ k ih =>
  intro R r le c hk
  by_cases ne : R = E
  · rw [← ne]; exact le
  obtain ⟨m, n, p, a, hp⟩ := can_act H r ne
  have grow : ∀ {m n : Fin 3} {p : Item × Item}, p ∈ und R m n → (1 ≤ s Y ∨ 2 ≤ cnt (insert (made p.1 p.2) R) Z) := fun hp => by
    rcases c with c | c
    · exact Or.inl c
    · right; rw [cnt_insert hp]; omega
  by_cases tie : X = -(m + n) ∧ cnt R X = cnt R Y
  · -- the act would put X ahead. The law allows the same act with X in the place of Y, and that makes Y
    have g : ∀ X Y Z m n : Fin 3, X ≠ Y → Z = -(X + Y) → m ≠ n → X = -(m + n) → (m = Y ∧ n = Z) ∨ (m = Z ∧ n = Y) := by decide
    have g1 : ∀ X Y Z : Fin 3, X ≠ Y → Z = -(X + Y) → X ≠ Z ∧ -(X + Z) = Y ∧ -(Y + Z) = X ∧ -(Z + X) = Y ∧ -(Z + Y) = X := by decide
    obtain ⟨xz, e1, e2, e3, e4⟩ := g1 X Y Z xy hz
    have pos := und_pos hp
    have sp := cnt_split (closed_of_reach r) X Z xz
    rw [e1] at sp
    rcases g X Y Z m n xy hz a.1 tie.1 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · have a' : Allows f R X n := ⟨xz, by have := a.2; rw [e2] at this; rw [e1, tie.2]; rwa [tie.2] at this⟩
      have u := und_add_don R X n
      have : 0 < (und R X n).card := by rcases c with c | c <;> nlinarith
      obtain ⟨q, hq⟩ := Finset.card_pos.1 this
      refine ih _ (hk ▸ closer H r a' hq) _ (Reach.act r a' hq) ?_ (grow hq) rfl
      rw [cnt_insert hq, cnt_insert hq, e1, if_neg xy]; simp; omega
    · have a' : Allows f R m X := ⟨xz.symm, by have := a.2; rw [e4] at this; rw [e3, tie.2]; rwa [tie.2] at this⟩
      have u := und_add_don R m X
      have : 0 < (und R m X).card := by rcases c with c | c <;> nlinarith
      obtain ⟨q, hq⟩ := Finset.card_pos.1 this
      refine ih _ (hk ▸ closer H r a' hq) _ (Reach.act r a' hq) ?_ (grow hq) rfl
      rw [cnt_insert hq, cnt_insert hq, e3, if_neg xy]; simp; omega
  · refine ih _ (hk ▸ closer H r a hp) _ (Reach.act r a hp) ?_ (grow hp) rfl
    rw [cnt_insert hp, cnt_insert hp]
    by_cases h : X = -(m + n)
    · have : cnt R X ≠ cnt R Y := fun e => tie ⟨h, e⟩
      rw [if_pos h]; omega
    · rw [if_neg h]; omega

/-! ## Counting at the start and in the end -/
theorem cnt_S (m : Fin 3) : cnt (S s) m = s m := by
  have si : Function.Injective (start m) := fun a b h => by injection h
  have e : ((S s).filter fun i => mean i = m) = (Finset.range (s m)).image (start m) := by
    ext i; simp only [Finset.mem_filter, mem_S, Finset.mem_image, Finset.mem_range]; constructor
    · rintro ⟨⟨m', j, h, rfl⟩, e⟩; obtain rfl : m' = m := e; exact ⟨j, h, rfl⟩
    · rintro ⟨j, h, rfl⟩; exact ⟨⟨m, j, h, rfl⟩, rfl⟩
  unfold cnt; rw [e, Finset.card_image_of_injective _ si, Finset.card_range]
theorem cnt_mono {A B : Finset Item} (h : A ⊆ B) (m : Fin 3) : cnt A m ≤ cnt B m := Finset.card_le_card (Finset.filter_subset_filter _ h)
theorem S_sub {R : Finset Item} (h : Reach s f R) : S s ⊆ R := by
  induction h with
  | start => exact Finset.Subset.refl _
  | act _ _ _ ih => exact ih.trans (Finset.subset_insert _ _)
theorem s_le {R : Finset Item} (h : Reach s f R) (m : Fin 3) : s m ≤ cnt R m := by rw [← cnt_S (s := s) m]; exact cnt_mono (S_sub h) m
theorem order {E : Finset Item} (H : StopsAt s f E) {X Y : Fin 3} (xy : X ≠ Y) (le : s X ≤ s Y) (one : 1 ≤ s Y) : cnt E X ≤ cnt E Y :=
  keeps_order H xy rfl _ _ Reach.start (by rw [cnt_S, cnt_S]; exact le) (Or.inl one) rfl
/-- the first act: two different meanings are there at the start -/
theorem first {E : Finset Item} (H : StopsAt s f E) : ∃ m n p, Allows f (S s) m n ∧ p ∈ und (S s) m n ∧ 1 ≤ s m ∧ 1 ≤ s n := by
  obtain ⟨m, n, p, a, hp⟩ := can_act H Reach.start (Ne.symm H.acts)
  have := und_pos hp; rw [cnt_S, cnt_S] at this; exact ⟨m, n, p, a, hp, this⟩
/-- the last act that made something of a kind in `J` -/
theorem last_act (J : Fin 3 → Prop) {T : Finset Item} (h : Reach s f T) : (∀ i ∈ T, J (mean i) → i ∈ S s) ∨
    ∃ R m n p, Reach s f R ∧ Allows f R m n ∧ p ∈ und R m n ∧ J (-(m + n)) ∧ ∀ i ∈ T, J (mean i) → i ∈ insert (made p.1 p.2) R := by
  induction h with
  | start => exact Or.inl fun i h _ => h
  | @act R m n p r a hp ih =>
    have q := mem_und.1 hp
    have e : mean (made p.1 p.2) = -(m + n) := by show -(mean p.1 + mean p.2) = _; rw [q.1.1.2, q.1.2.2]
    by_cases j : J (-(m + n))
    · exact Or.inr ⟨R, m, n, p, r, a, hp, j, fun i h _ => h⟩
    · have old : ∀ i ∈ insert (made p.1 p.2) R, J (mean i) → i ∈ R := by
        intro i h ji; rcases Finset.mem_insert.1 h with rfl | h
        · rw [e] at ji; exact absurd ji j
        · exact h
      rcases ih with ih | ⟨R', m', n', p', r', a', hp', j', al⟩
      · exact Or.inl fun i h ji => ih i (old i h ji) ji
      · exact Or.inr ⟨R', m', n', p', r', a', hp', j', fun i h ji => al i (old i h ji) ji⟩
/-- the last act of a kind used up its kind of pair -/
theorem used_up {E : Finset Item} (H : StopsAt s f E) {J : Fin 3 → Prop} {R : Finset Item} {m n : Fin 3} {p : Item × Item} (r : Reach s f R)
    (a : Allows f R m n) (hp : p ∈ und R m n) (j : J (-(m + n))) (al : ∀ i ∈ E, J (mean i) → i ∈ insert (made p.1 p.2) R) :
    s (-(m + n)) + cnt R m * cnt R n ≤ cnt R (-(m + n)) + 1 ∧ cnt E (-(m + n)) = cnt R (-(m + n)) + 1 ∧
      ∀ i, J i → i ≠ -(m + n) → cnt E i = cnt R i := by
  have all : ∀ i, J i → cnt E i = cnt (insert (made p.1 p.2) R) i := by
    intro i ji; apply le_antisymm _ (cnt_mono (H.all _ (Reach.act r a hp)) i)
    apply Finset.card_le_card; intro x hx; obtain ⟨hx, e⟩ := Finset.mem_filter.1 hx
    exact Finset.mem_filter.2 ⟨al x hx (by rw [e]; exact ji), e⟩
  refine ⟨?_, ?_, ?_⟩
  · have one : (und R m n).card ≤ 1 := by
      apply Finset.card_le_one.2
      have g : ∀ q ∈ und R m n, q = p := by
        intro q hq
        have k := mem_und.1 hq
        have e : mean (made q.1 q.2) = -(m + n) := by show -(mean q.1 + mean q.2) = _; rw [k.1.1.2, k.1.2.2]
        rcases Finset.mem_insert.1 (al _ (H.all _ (Reach.act r a hq) (Finset.mem_insert_self _ _)) (by rw [e]; exact j)) with h | h
        · exact made_inj h
        · exact absurd h k.2
      intro x hx y hy; rw [g x hx, g y hy]
    have := und_add_don R m n; have := cnt_split (closed_of_reach r) m n a.1; omega
  · rw [all _ j, cnt_insert hp, if_pos rfl]
  · intro i ji ne; rw [all _ ji, cnt_insert hp, if_neg ne, add_zero]

/-! ## If it stops, the start points out one meaning -/
theorem three : ∀ k m n i : Fin 3, m ≠ n → k = -(m + n) → i = k ∨ i = m ∨ i = n := by decide
theorem apart : ∀ k m n : Fin 3, m ≠ n → k = -(m + n) → k ≠ m ∧ k ≠ n ∧ k = -(n + m) ∧ n = -(k + m) ∧ m = -(k + n) ∧ n = -(m + k) ∧ m = -(n + k) := by decide
/-- the meaning made last was ahead at the start -/
theorem was_ahead {E : Finset Item} (H : StopsAt s f E) {k m n : Fin 3} (mn : m ≠ n) (hk : k = -(m + n)) (big : s k + cnt E m * cnt E n ≤ cnt E k)
    (pm : 1 ≤ cnt E m) (pn : 1 ≤ cnt E n) : s m < s k := by
  by_contra le; push_neg at le
  obtain ⟨km, kn, hk', _⟩ := apart k m n mn hk
  obtain ⟨m', n', p, a, hp, o1, o2⟩ := first H
  have two : ∀ i j : Fin 3, i ≠ j → s i = 0 → s j = 0 → False := by
    intro i j ij zi zj
    have g : ∀ i j m n : Fin 3, i ≠ j → m ≠ n → i = m ∨ i = n ∨ j = m ∨ j = n := by decide
    rcases g i j m' n' ij a.1 with rfl | rfl | rfl | rfl <;> omega
  have m1 : 1 ≤ s m := by
    by_contra z; exact two k m km (by omega) (by omega)
  have o := order H km le m1
  have n1 : cnt E n = 1 := by nlinarith
  have k0 : s k = 0 := by rw [n1] at big; omega
  have sn : s n = 1 := by
    have := s_le H.reach n; have : s n ≠ 0 := fun z => two k n kn k0 z
    omega
  have o' := order H kn (by omega) (by omega)
  have sm : s m = 1 := by have := s_le H.reach m; rw [n1] at big; omega
  -- the start is one m and one n: both orders are allowed there
  have f1 : f 1 1 0 := by
    have h := a.2; rw [cnt_S, cnt_S, cnt_S] at h
    rcases three k m n m' mn hk with rfl | rfl | rfl <;> rcases three _ _ _ n' mn hk with rfl | rfl | rfl
    all_goals first
      | exact absurd rfl a.1
      | omega
      | (rw [← hk] at h; rwa [sm, sn, k0] at h)
      | (rw [← hk'] at h; rwa [sm, sn, k0] at h)
  have ms : start m 0 ∈ S s := mem_S.2 ⟨m, 0, by omega, rfl⟩
  have ns : start n 0 ∈ S s := mem_S.2 ⟨n, 0, by omega, rfl⟩
  have no : ∀ u v, made u v ∉ S s := by intro u v h; obtain ⟨_, _, _, e⟩ := mem_S.1 h; cases e
  have e1 := H.all _ (Reach.act (p := (start m 0, start n 0)) Reach.start ⟨mn, by rw [cnt_S, cnt_S, cnt_S, ← hk, sm, sn, k0]; exact f1⟩
    (mem_und.2 ⟨⟨⟨ms, rfl⟩, ns, rfl⟩, no _ _⟩)) (Finset.mem_insert_self _ _)
  have e2 := H.all _ (Reach.act (p := (start n 0, start m 0)) Reach.start ⟨mn.symm, by rw [cnt_S, cnt_S, cnt_S, ← hk', sm, sn, k0]; exact f1⟩
    (mem_und.2 ⟨⟨⟨ns, rfl⟩, ms, rfl⟩, no _ _⟩)) (Finset.mem_insert_self _ _)
  have : 2 ≤ cnt E k := by
    have c : ({made (start m 0) (start n 0), made (start n 0) (start m 0)} : Finset Item).card = 2 := by
      apply Finset.card_pair; intro h; injection h with h; injection h with h; exact mn h
    rw [← c]; apply Finset.card_le_card; intro x hx
    rcases Finset.mem_insert.1 hx with rfl | hx
    · exact Finset.mem_filter.2 ⟨e1, hk.symm⟩
    · rw [Finset.mem_singleton.1 hx]; exact Finset.mem_filter.2 ⟨e2, hk'.symm⟩
  omega
/-- with one meaning missing at the start, no law stops -/
theorem none_missing {E : Finset Item} (H : StopsAt s f E) {k m n : Fin 3} (mn : m ≠ n) (hk : k = -(m + n)) (lt : s n < s k) : 1 ≤ s m := by
  by_contra z; have m0 : s m = 0 := by omega
  obtain ⟨km, kn, hk', hn, hm, hn', hm'⟩ := apart k m n mn hk
  obtain ⟨m', n', p, a, hp, o1, o2⟩ := first H
  have n1 : 1 ≤ s n := by
    by_contra z'
    have g : ∀ i j m n : Fin 3, i ≠ j → m ≠ n → i = m ∨ i = n ∨ j = m ∨ j = n := by decide
    rcases g m n m' n' mn a.1 with rfl | rfl | rfl | rfl <;> omega
  -- the first act makes something that means m
  have made_m : ∃ x ∈ E, mean x = m ∧ x ∉ S s := by
    refine ⟨made p.1 p.2, H.all _ (Reach.act Reach.start a hp) (Finset.mem_insert_self _ _), ?_, (mem_und.1 hp).2⟩
    have q := mem_und.1 hp
    show -(mean p.1 + mean p.2) = m; rw [q.1.1.2, q.1.2.2]
    have g : ∀ m m' n' : Fin 3, m' ≠ n' → m' ≠ m → n' ≠ m → -(m' + n') = m := by decide
    exact g m m' n' a.1 (fun h => by rw [h] at o1; omega) (fun h => by rw [h] at o2; omega)
  obtain ⟨x, xE, xm, xS⟩ := made_m
  have le1 := order H mn (by omega) n1
  -- the last act that made an m: by then m was not behind n
  have le2 : cnt E n ≤ cnt E m := by
    rcases last_act (fun i => i = m) H.reach with h | ⟨R, a1, b1, q, r, al, hq, j, rest⟩
    · exact absurd (h x xE xm) xS
    · have u := (used_up H (J := fun i => i = m) r al hq j rest).1
      have k2 : 2 ≤ cnt R k := by have := s_le r k; omega
      have np : 1 ≤ cnt R n := by have := s_le r n; omega
      have c : cnt R n * cnt R k ≤ cnt R m + 1 := by
        have j' : -(a1 + b1) = m := j
        have g : ∀ k m n a b : Fin 3, m ≠ n → k = -(m + n) → a ≠ b → -(a + b) = m → (a = n ∧ b = k) ∨ (a = k ∧ b = n) := by decide
        rw [j'] at u
        rcases g k m n a1 b1 mn hk al.1 j' with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · omega
        · rw [Nat.mul_comm]; omega
      exact keeps_order H mn.symm (by exact hk') _ R r (by nlinarith) (Or.inr k2) rfl
  -- the last act that made an m or an n: it needs twice as many as there are
  rcases last_act (fun i => i = m ∨ i = n) H.reach with h | ⟨R, a1, b1, q, r, al, hq, j, rest⟩
  · exact absurd (h x xE (Or.inl xm)) xS
  · obtain ⟨u1, u2, u3⟩ := used_up H (J := fun i => i = m ∨ i = n) r al hq j rest
    have k2 : 2 ≤ cnt R k := by have := s_le r k; omega
    have nE : 1 ≤ cnt E n := by have := s_le H.reach n; omega
    have g : ∀ k m n a b : Fin 3, m ≠ n → k = -(m + n) → a ≠ b → -(a + b) = m → (a = n ∧ b = k) ∨ (a = k ∧ b = n) := by decide
    rcases j with j | j
    · have e := u3 n (Or.inr rfl) (by rw [j]; exact mn.symm)
      rw [j] at u1 u2
      rcases g k m n a1 b1 mn hk al.1 j with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> nlinarith
    · have e := u3 m (Or.inl rfl) (by rw [j]; exact mn)
      rw [j] at u1 u2
      rcases g k n m a1 b1 mn.symm hk' al.1 j with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> nlinarith
/-- **If some law on counts acts and always stops at the same things, the start points out one meaning.** -/
theorem start_points {E : Finset Item} (H : StopsAt s f E) : (∀ j, 1 ≤ s j) ∧ ∃ k, ∀ j, j ≠ k → s j < s k := by
  rcases last_act (fun _ => True) H.reach with h | ⟨R, m, n, p, r, a, hp, j, rest⟩
  · exact absurd (Finset.Subset.antisymm (fun i hi => h i hi trivial) (S_sub H.reach)) H.acts
  · obtain ⟨u1, u2, u3⟩ := used_up H (J := fun _ => True) r a hp j rest
    have pos := und_pos hp
    obtain ⟨km, kn, hk', _⟩ := apart _ m n a.1 rfl
    have em := u3 m trivial km.symm; have en := u3 n trivial kn.symm
    have big : s (-(m + n)) + cnt E m * cnt E n ≤ cnt E (-(m + n)) := by rw [em, en, u2]; exact u1
    have big' : s (-(m + n)) + cnt E n * cnt E m ≤ cnt E (-(m + n)) := by rw [Nat.mul_comm]; exact big
    have w1 := was_ahead H a.1 rfl big (by omega) (by omega)
    have w2 := was_ahead H a.1.symm hk' big' (by omega) (by omega)
    have p1 := none_missing H a.1 rfl w2
    have p2 := none_missing H a.1.symm hk' w1
    refine ⟨fun j => ?_, -(m + n), fun j hj => ?_⟩
    · rcases three _ m n j a.1 rfl with rfl | rfl | rfl <;> omega
    · rcases three _ m n j a.1 rfl with rfl | rfl | rfl
      · exact absurd rfl hj
      · exact w1
      · exact w2

/-- The side condition of `keeps_order` leaves out one case: Y was missing at the start and there are fewer than two things of the third meaning,
so the twin act may have no pair left. If some law stops, no meaning was missing, so that case does not arise. -/
theorem keeps_order_any {E R : Finset Item} (H : StopsAt s f E) (r : Reach s f R) {X Y : Fin 3} (xy : X ≠ Y) (le : cnt R X ≤ cnt R Y) :
    cnt E X ≤ cnt E Y := keeps_order H xy rfl _ R r le (Or.inl ((start_points H).1 Y)) rfl

/-! ## If the start points out one meaning, a law can stop -/
/-- the law: u with v is allowed when what they make is strictly the most common -/
def rarer : ℕ → ℕ → ℕ → Prop := fun a b c => a < c ∧ b < c
def Fits (s : Fin 3 → ℕ) (a b : Fin 3) (i : Item) : Prop :=
  i ∈ S s ∨ ∃ u v, u ∈ S s ∧ v ∈ S s ∧ i = made u v ∧ ((mean u = a ∧ mean v = b) ∨ (mean u = b ∧ mean v = a))
def Full (s : Fin 3 → ℕ) (a b : Fin 3) : Finset Item :=
  S s ∪ ((((S s).filter fun i => mean i = a) ×ˢ (S s).filter fun i => mean i = b) ∪ (((S s).filter fun i => mean i = b) ×ˢ (S s).filter fun i => mean i = a)).image fun p => made p.1 p.2
theorem mem_Full {a b : Fin 3} {i : Item} : i ∈ Full s a b ↔ Fits s a b i := by
  unfold Full Fits
  simp only [Finset.mem_union, Finset.mem_image, Finset.mem_product, Finset.mem_filter, Prod.exists]
  constructor
  · rintro (h | ⟨u, v, (h | h), rfl⟩)
    · exact Or.inl h
    · exact Or.inr ⟨u, v, h.1.1, h.2.1, rfl, Or.inl ⟨h.1.2, h.2.2⟩⟩
    · exact Or.inr ⟨u, v, h.1.1, h.2.1, rfl, Or.inr ⟨h.1.2, h.2.2⟩⟩
  · rintro (h | ⟨u, v, hu, hv, rfl, h | h⟩)
    · exact Or.inl h
    · exact Or.inr ⟨u, v, Or.inl ⟨⟨hu, h.1⟩, hv, h.2⟩, rfl⟩
    · exact Or.inr ⟨u, v, Or.inr ⟨⟨hu, h.1⟩, hv, h.2⟩, rfl⟩
theorem rare_same {a b : Fin 3} (ab : a ≠ b) {R : Finset Item} (sub : R ⊆ Full s a b) {x : Fin 3} (hx : x = a ∨ x = b) :
    ∀ i ∈ R, mean i = x → i ∈ S s := by
  intro i hi e
  rcases mem_Full.1 (sub hi) with h | ⟨u, v, _, _, rfl, h⟩
  · exact h
  · exfalso
    have g : ∀ a b x : Fin 3, a ≠ b → (x = a ∨ x = b) → -(a + b) ≠ x ∧ -(b + a) ≠ x := by decide
    have e' : -(mean u + mean v) = x := e
    rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h1, h2] at e'
    · exact (g a b x ab hx).1 e'
    · exact (g a b x ab hx).2 e'
theorem inside {a b c : Fin 3} (ab : a ≠ b) (hc : c = -(a + b)) (ac : s a < s c) (bc : s b < s c) {R : Finset Item} (r : Reach s rarer R) :
    R ⊆ Full s a b := by
  induction r with
  | start => intro i h; exact mem_Full.2 (Or.inl h)
  | @act R m n p r al hp ih =>
    have small : ∀ x, x = a ∨ x = b → cnt R x = s x := by
      intro x hx; apply le_antisymm _ (s_le r x); rw [← cnt_S (s := s) x]
      apply Finset.card_le_card; intro i hi; obtain ⟨hi, e⟩ := Finset.mem_filter.1 hi
      exact Finset.mem_filter.2 ⟨rare_same ab ih hx i hi e, e⟩
    have ca := small a (Or.inl rfl); have cb := small b (Or.inr rfl); have cc := s_le r c
    have h := al.2
    have g : ∀ a b c m n : Fin 3, a ≠ b → c = -(a + b) → m ≠ n → (m = a ∧ n = b) ∨ (m = b ∧ n = a) ∨ (-(m + n) = a ∧ (m = c ∨ n = c)) ∨ (-(m + n) = b ∧ (m = c ∨ n = c)) := by decide
    have q := mem_und.1 hp
    have fits : (m = a ∧ n = b) ∨ (m = b ∧ n = a) := by
      rcases g a b c m n ab hc al.1 with h' | h' | ⟨e, h'⟩ | ⟨e, h'⟩
      · exact Or.inl h'
      · exact Or.inr h'
      · exfalso; rw [e] at h; unfold rarer at h; rcases h' with rfl | rfl <;> omega
      · exfalso; rw [e] at h; unfold rarer at h; rcases h' with rfl | rfl <;> omega
    intro i hi; rcases Finset.mem_insert.1 hi with rfl | hi
    · refine mem_Full.2 (Or.inr ⟨p.1, p.2, ?_, ?_, rfl, ?_⟩)
      · exact rare_same ab ih (by rcases fits with f | f <;> simp [f]) _ q.1.1.1 q.1.1.2
      · exact rare_same ab ih (by rcases fits with f | f <;> simp [f]) _ q.1.2.1 q.1.2.2
      · rw [q.1.1.2, q.1.2.2]; exact fits
    · exact ih hi
theorem stuck_full {a b c : Fin 3} (ab : a ≠ b) (hc : c = -(a + b)) (ac : s a < s c) (bc : s b < s c) {R : Finset Item} (r : Reach s rarer R)
    (st : Stuck rarer R) : R = Full s a b := by
  have sub := inside ab hc ac bc r
  apply Finset.Subset.antisymm sub
  have small : ∀ x, x = a ∨ x = b → cnt R x = s x := by
    intro x hx; apply le_antisymm _ (s_le r x); rw [← cnt_S (s := s) x]
    apply Finset.card_le_card; intro i hi; obtain ⟨hi, e⟩ := Finset.mem_filter.1 hi
    exact Finset.mem_filter.2 ⟨rare_same ab sub hx i hi e, e⟩
  have ca := small a (Or.inl rfl); have cb := small b (Or.inr rfl); have cc := s_le r c
  have hc' : c = -(b + a) := by rw [hc, add_comm]
  have al1 : Allows rarer R a b := ⟨ab, by rw [← hc, ca, cb]; exact ⟨by omega, by omega⟩⟩
  have al2 : Allows rarer R b a := ⟨ab.symm, by rw [← hc', ca, cb]; exact ⟨by omega, by omega⟩⟩
  intro i hi
  rcases mem_Full.1 hi with h | ⟨u, v, hu, hv, rfl, h⟩
  · exact S_sub r h
  · by_contra no
    rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · have : (u, v) ∈ und R a b := mem_und.2 ⟨⟨⟨S_sub r hu, h1⟩, S_sub r hv, h2⟩, no⟩
      rw [st a b al1] at this; exact absurd this (Finset.not_mem_empty _)
    · have : (u, v) ∈ und R b a := mem_und.2 ⟨⟨⟨S_sub r hu, h1⟩, S_sub r hv, h2⟩, no⟩
      rw [st b a al2] at this; exact absurd this (Finset.not_mem_empty _)
theorem ends {a b c : Fin 3} (ab : a ≠ b) (hc : c = -(a + b)) (ac : s a < s c) (bc : s b < s c) :
    ∀ (k : ℕ) (R : Finset Item), Reach s rarer R → (Full s a b).card - R.card = k → ∃ T, Reach s rarer T ∧ Stuck rarer T := by
  intro k; induction k using Nat.strong_induction_on with
  | _ k ih =>
  intro R r hk
  by_cases st : Stuck rarer R
  · exact ⟨R, r, st⟩
  · unfold Stuck at st; push_neg at st
    obtain ⟨m, n, al, ne⟩ := st
    obtain ⟨p, hp⟩ := Finset.nonempty_iff_ne_empty.2 ne
    have r' := Reach.act r al hp
    have := Finset.card_le_card (inside ab hc ac bc r'); have cd := card_act hp
    exact ih _ (by omega) _ r' rfl
/-- the law "only what makes the most common" stops, always at the same things -/
theorem rarer_stops {a b c : Fin 3} (ab : a ≠ b) (hc : c = -(a + b)) (ac : s a < s c) (bc : s b < s c) (pa : 1 ≤ s a) (pb : 1 ≤ s b) :
    StopsAt s rarer (Full s a b) := by
  obtain ⟨T, t, st⟩ := ends ab hc ac bc _ _ Reach.start rfl
  have e := stuck_full ab hc ac bc t st
  refine ⟨?_, e ▸ t, e ▸ st, fun R r => inside ab hc ac bc r, fun R r st => stuck_full ab hc ac bc r st⟩
  intro h
  have : made (start a 0) (start b 0) ∈ Full s a b := mem_Full.2 (Or.inr ⟨_, _, mem_S.2 ⟨a, 0, pa, rfl⟩, mem_S.2 ⟨b, 0, pb, rfl⟩, rfl, Or.inl ⟨rfl, rfl⟩⟩)
  rw [h] at this; obtain ⟨_, _, _, e⟩ := mem_S.1 this; cases e
/-- **Which starts let a law on counts stop.** Exactly those with all three meanings, one of them strictly the most common. -/
theorem stops_iff (s : Fin 3 → ℕ) : (∃ f E, StopsAt s f E) ↔ (∀ j, 1 ≤ s j) ∧ ∃ k, ∀ j, j ≠ k → s j < s k := by
  constructor
  · rintro ⟨f, E, H⟩; exact start_points H
  · rintro ⟨one, k, top⟩
    have g : ∀ k : Fin 3, k + 1 ≠ k + 2 ∧ k = -((k + 1) + (k + 2)) ∧ k + 1 ≠ k ∧ k + 2 ≠ k := by decide
    obtain ⟨g1, g2, g3, g4⟩ := g k
    exact ⟨rarer, _, rarer_stops g1 g2 (top _ g3) (top _ g4) (one _) (one _)⟩

/-! ## The same, read with step 90's demand -/
inductive Later (f : ℕ → ℕ → ℕ → Prop) (R : Finset Item) : Finset Item → Prop
  | refl : Later f R R
  | act {T : Finset Item} {m n : Fin 3} {p : Item × Item} : Later f R T → Allows f T m n → p ∈ und T m n → Later f R (insert (made p.1 p.2) T)
def Makeable (s : Fin 3 → ℕ) (f : ℕ → ℕ → ℕ → Prop) (c : Item) : Prop := ∃ R, Reach s f R ∧ c ∈ R
/-- nothing that some run makes is ever shut out -/
def NoneShutOut (s : Fin 3 → ℕ) (f : ℕ → ℕ → ℕ → Prop) : Prop := ∀ R, Reach s f R → ∀ c, Makeable s f c → ∃ T, Later f R T ∧ c ∈ T
theorem holds_all (N : NoneShutOut s f) {R : Finset Item} (r : Reach s f R) (st : Stuck f R) {c : Item} (h : Makeable s f c) : c ∈ R := by
  obtain ⟨T, l, hc⟩ := N R r c h
  have : ∀ T, Later f R T → T = R := by
    intro T l; induction l with
    | refl => rfl
    | @act T m n p _ a hp ih => subst ih; rw [st m n a] at hp; exact absurd hp (Finset.not_mem_empty _)
  rwa [this T l] at hc
/-- **If who went first does not decide what there is,** then from a start whose counts point out no meaning, a law that acts never stops. -/
theorem acts_then_never_stops (N : NoneShutOut s f) (no : ¬ ((∀ j, 1 ≤ s j) ∧ ∃ k, ∀ j, j ≠ k → s j < s k)) {R0 : Finset Item}
    (r0 : Reach s f R0) (ne : R0 ≠ S s) : ∀ R, Reach s f R → ¬ Stuck f R := by
  intro R r st
  have all : ∀ T, Reach s f T → T ⊆ R := fun T t c hc => holds_all N r st ⟨T, t, hc⟩
  refine no (start_points (f := f) (E := R) ⟨?_, r, st, all, ?_⟩)
  · intro e; exact ne (Finset.Subset.antisymm (e ▸ all R0 r0) (S_sub r0))
  · intro T t st'; exact Finset.Subset.antisymm (all T t) fun c hc => holds_all N t st' ⟨R, r, hc⟩

/-! ## Withholding without stopping -/
theorem reach_later {R T : Finset Item} (r : Reach s f R) (h : Later f R T) : Reach s f T := by
  induction h with
  | refl => exact r
  | act _ a hp ih => exact Reach.act ih a hp
theorem sub_later {R T : Finset Item} (h : Later f R T) : R ⊆ T := by
  induction h with
  | refl => exact Finset.Subset.refl _
  | act _ _ _ ih => exact ih.trans (Finset.subset_insert _ _)
theorem later_trans {R T U : Finset Item} (h : Later f R T) (k : Later f T U) : Later f R U := by
  induction k with
  | refl => exact h
  | act _ a hp ih => exact Later.act ih a hp
def Acts (s : Fin 3 → ℕ) (f : ℕ → ℕ → ℕ → Prop) : Prop := ∃ R, Reach s f R ∧ R ≠ S s
/-- u and v are made in some run and are other, and [u, v] is made in no run -/
def Withholds (s : Fin 3 → ℕ) (f : ℕ → ℕ → ℕ → Prop) : Prop :=
  ∃ u v, Makeable s f u ∧ Makeable s f v ∧ mean u ≠ mean v ∧ ¬ Makeable s f (made u v)
theorem no_made (u v : Item) : made u v ∉ S s := by intro h; obtain ⟨_, _, _, e⟩ := mem_S.1 h; cases e
theorem act_at_start {m n : Fin 3} (hm : 1 ≤ s m) (hn : 1 ≤ s n) (a : Allows f (S s) m n) : Makeable s f (made (start m 0) (start n 0)) :=
  ⟨_, Reach.act (p := (start m 0, start n 0)) Reach.start a (mem_und.2 ⟨⟨⟨mem_S.2 ⟨m, 0, hm, rfl⟩, rfl⟩, mem_S.2 ⟨n, 0, hn, rfl⟩, rfl⟩, no_made _ _⟩), Finset.mem_insert_self _ _⟩
theorem acts_of {u v : Item} (h : Makeable s f (made u v)) : Acts s f := by
  obtain ⟨R, r, hc⟩ := h; exact ⟨R, r, fun e => no_made u v (e ▸ hc)⟩
theorem start_makeable {m : Fin 3} (hm : 1 ≤ s m) : Makeable s f (start m 0) := ⟨_, Reach.start, mem_S.2 ⟨m, 0, hm, rfl⟩⟩
/-- a kind that is never allowed first is never made -/
theorem refused {k : Fin 3} (no : ∀ R, Reach s f R → ∀ n, ¬ Allows f R k n) {u v : Item} (hu : mean u = k) : ¬ Makeable s f (made u v) := by
  rintro ⟨R, r, h⟩
  induction r with
  | start => exact no_made u v h
  | @act R m n p r a hp ih =>
    rcases Finset.mem_insert.1 h with h | h
    · injection h with h1 _
      have q := mem_und.1 hp
      rw [← q.1.1.2, ← h1, hu] at a; exact no R r n a
    · exact ih h
/-- to meet the demand, it is enough that a makeable pair can always be allowed again -/
theorem demand_of (again : ∀ R, Reach s f R → ∀ u v, u ∈ R → v ∈ R → Makeable s f (made u v) → ∃ T, Later f R T ∧ Allows f T (mean u) (mean v)) :
    NoneShutOut s f := by
  have key : ∀ c, Makeable s f c → ∀ R, Reach s f R → ∃ T, Later f R T ∧ c ∈ T := by
    intro c; induction c with
    | start m i =>
      rintro ⟨Q, q, h⟩ R r
      exact ⟨R, Later.refl, ((closed_of_reach r).1 m i).2 (((closed_of_reach q).1 m i).1 h)⟩
    | made u v ihu ihv =>
      rintro ⟨Q, q, h⟩ R r
      obtain ⟨c1, c2, _⟩ := (closed_of_reach q).2 u v h
      obtain ⟨T1, l1, h1⟩ := ihu ⟨Q, q, c1⟩ R r
      obtain ⟨T2, l2, h2⟩ := ihv ⟨Q, q, c2⟩ T1 (reach_later r l1)
      obtain ⟨T, l3, a⟩ := again T2 (reach_later (reach_later r l1) l2) u v (sub_later l2 h1) h2 ⟨Q, q, h⟩
      have l := later_trans (later_trans l1 l2) l3
      by_cases no : made u v ∈ T
      · exact ⟨T, l, no⟩
      · exact ⟨_, Later.act (p := (u, v)) l a (mem_und.2 ⟨⟨⟨sub_later l3 (sub_later l2 h1), rfl⟩, sub_later l3 h2, rfl⟩, no⟩), Finset.mem_insert_self _ _⟩
  exact fun R r c h => key c h R r
theorem ins {R : Finset Item} {m n k : Fin 3} {p : Item × Item} (hp : p ∈ und R m n) (e : -(m + n) = k) :
    cnt (insert (made p.1 p.2) R) k = cnt R k + 1 ∧ ∀ i, i ≠ k → cnt (insert (made p.1 p.2) R) i = cnt R i := by
  subst e; exact ⟨by rw [cnt_insert hp, if_pos rfl], fun i h => by rw [cnt_insert hp, if_neg h, add_zero]⟩
theorem kinds : ∀ a b c m n : Fin 3, a ≠ b → c = -(a + b) → m ≠ n → (m = a ∧ n = b ∧ -(m + n) = c) ∨ (m = b ∧ n = a ∧ -(m + n) = c) ∨
    (m = a ∧ n = c ∧ -(m + n) = b) ∨ (m = b ∧ n = c ∧ -(m + n) = a) ∨ (m = c ∧ n = a ∧ -(m + n) = b) ∨ (m = c ∧ n = b ∧ -(m + n) = a) := by decide

/-- first law: never begin with the strictly most common, and keep it the most common -/
def topLast : ℕ → ℕ → ℕ → Prop := fun p q r => (p < r ∧ q < r) ∨ (p < q ∧ r + 1 < q)
theorem stays_top {a b c : Fin 3} (ab : a ≠ b) (hc : c = -(a + b)) (ac : s a < s c) (bc : s b < s c) {R : Finset Item} (r : Reach s topLast R) :
    cnt R a < cnt R c ∧ cnt R b < cnt R c := by
  obtain ⟨ca, cb, _⟩ := apart c a b ab hc
  induction r with
  | start => rw [cnt_S, cnt_S, cnt_S]; exact ⟨ac, bc⟩
  | @act R m n p _ al hp ih =>
    have h := al.2; unfold topLast at h
    rcases kinds a b c m n ab hc al.1 with ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ <;> rw [e, e1, e2] at h <;> obtain ⟨i1, i2⟩ := ins hp e
    · rw [i1, i2 a ca.symm, i2 b cb.symm]; omega
    · rw [i1, i2 a ca.symm, i2 b cb.symm]; omega
    · rw [i1, i2 a ab, i2 c cb]; omega
    · rw [i1, i2 b ab.symm, i2 c ca]; omega
    · omega
    · omega
theorem raise_top {a b c : Fin 3} (ab : a ≠ b) (hc : c = -(a + b)) (ac : s a < s c) (bc : s b < s c) (c2 : 2 ≤ s c) :
    ∀ (k : ℕ) (R : Finset Item), Reach s topLast R → 1 ≤ cnt R a → cnt R b + 2 - cnt R c = k → ∃ T, Later topLast R T ∧ cnt T b + 1 < cnt T c := by
  obtain ⟨ca, cb, hc', _⟩ := apart c a b ab hc
  intro k; induction k with
  | zero => intro R _ _ h; exact ⟨R, Later.refl, by omega⟩
  | succ k ih =>
    intro R r one h
    have t := stays_top ab hc ac bc r
    have step : ∀ {m n : Fin 3} {p : Item × Item}, Allows topLast R m n → p ∈ und R m n → -(m + n) = c → ∃ T, Later topLast R T ∧ cnt T b + 1 < cnt T c := by
      intro m n p al hp e
      obtain ⟨i1, i2⟩ := ins hp e
      obtain ⟨T, l, h'⟩ := ih _ (Reach.act r al hp) (by rw [i2 a ca.symm]; exact one) (by rw [i1, i2 b cb.symm]; omega)
      exact ⟨T, later_trans (Later.act Later.refl al hp) l, h'⟩
    by_cases h1 : (und R a b).Nonempty
    · obtain ⟨p, hp⟩ := h1
      exact step ⟨ab, by rw [← hc]; exact Or.inl t⟩ hp hc.symm
    by_cases h2 : (und R b a).Nonempty
    · obtain ⟨p, hp⟩ := h2
      exact step ⟨ab.symm, by rw [← hc']; exact Or.inl ⟨t.2, t.1⟩⟩ hp hc'.symm
    exfalso
    rw [Finset.not_nonempty_iff_eq_empty] at h1 h2
    have u1 := und_add_don R a b; have u2 := und_add_don R b a; rw [h1, Finset.card_empty] at u1; rw [h2, Finset.card_empty, Nat.mul_comm] at u2
    have sp := cnt_split (closed_of_reach r) a b ab; rw [← hc] at sp
    have := Nat.le_mul_of_pos_left (cnt R b) one
    omega
theorem top_demand {a b c : Fin 3} (ab : a ≠ b) (hc : c = -(a + b)) (ac : s a < s c) (bc : s b < s c) (c2 : 2 ≤ s c) : NoneShutOut s topLast := by
  obtain ⟨ca, cb, hc', hb, ha, _⟩ := apart c a b ab hc
  have g : ∀ a b c : Fin 3, a ≠ b → c = -(a + b) → -(a + c) = b ∧ -(b + c) = a ∧ -(c + a) = b ∧ -(c + b) = a := by decide
  obtain ⟨g1, g2, g3, g4⟩ := g a b c ab hc
  have t := fun {R} (r : Reach s topLast R) => stays_top ab hc ac bc r
  refine demand_of fun R r u v hu hv mk => ?_
  have o : mean u ≠ mean v := by obtain ⟨Q, q, h⟩ := mk; exact ((closed_of_reach q).2 u v h).2.2
  have there : ∀ {i : Item}, i ∈ R → 1 ≤ cnt R (mean i) := fun h => Finset.card_pos.2 ⟨_, Finset.mem_filter.2 ⟨h, rfl⟩⟩
  have pu := there hu
  have no : mean u ≠ c := fun e => refused (k := c) (fun R r n al => by
    have h := al.2; have t := t r; unfold topLast at h
    rcases three c a b n ab hc with rfl | rfl | rfl
    · exact al.1 rfl
    · rw [g3] at h; omega
    · rw [g4] at h; omega) e mk
  rcases kinds a b c _ _ ab hc o with ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩
  · exact ⟨R, Later.refl, o, by rw [e, e1, e2]; exact Or.inl (t r)⟩
  · exact ⟨R, Later.refl, o, by rw [e, e1, e2]; exact Or.inl ⟨(t r).2, (t r).1⟩⟩
  · rw [e1] at pu
    obtain ⟨T, l, h⟩ := raise_top ab hc ac bc c2 _ R r pu rfl
    exact ⟨T, l, o, by rw [e, e1, e2]; exact Or.inr ⟨(t (reach_later r l)).1, h⟩⟩
  · rw [e1] at pu
    obtain ⟨T, l, h⟩ := raise_top ab.symm hc' bc ac c2 _ R r pu rfl
    exact ⟨T, l, o, by rw [e, e1, e2]; exact Or.inr ⟨(t (reach_later r l)).2, h⟩⟩
  · exact absurd e1 no
  · exact absurd e1 no
/-- with one meaning strictly the most common, a law can withhold for ever and never stop -/
theorem top_withholds {a b c : Fin 3} (ab : a ≠ b) (hc : c = -(a + b)) (ac : s a < s c) (bc : s b < s c) (a1 : 1 ≤ s a) :
    Acts s topLast ∧ NoneShutOut s topLast ∧ Withholds s topLast := by
  obtain ⟨ca, cb, _⟩ := apart c a b ab hc
  have g : ∀ a b c : Fin 3, a ≠ b → c = -(a + b) → -(a + c) = b ∧ -(c + a) = b ∧ -(c + b) = a := by decide
  obtain ⟨g1, g3, g4⟩ := g a b c ab hc
  refine ⟨?_, top_demand ab hc ac bc (by omega), start c 0, start a 0, start_makeable (by omega), start_makeable a1, ca, refused (k := c) (fun R r n al => ?_) rfl⟩
  · by_cases h : s b + 1 < s c
    · exact acts_of (act_at_start a1 (show 1 ≤ s c by omega) ⟨ca.symm, by rw [cnt_S, cnt_S, cnt_S, g1]; exact Or.inr ⟨ac, h⟩⟩)
    · exact acts_of (act_at_start a1 (show 1 ≤ s b by omega) ⟨ab, by rw [cnt_S, cnt_S, cnt_S, ← hc]; exact Or.inl ⟨ac, bc⟩⟩)
  · have h := al.2; have t := stays_top ab hc ac bc r; unfold topLast at h
    rcases three c a b n ab hc with rfl | rfl | rfl
    · exact al.1 rfl
    · rw [g3] at h; omega
    · rw [g4] at h; omega

/-- second law: never begin with the strictly rarest, and keep it the rarest -/
def rareLast : ℕ → ℕ → ℕ → Prop := fun p q r => (q < p ∧ q < r) ∨ (r + 1 < p ∧ r + 1 < q)
theorem stays_rare {a b c : Fin 3} (ab : a ≠ b) (hc : c = -(a + b)) (ac : s c < s a) (bc : s c < s b) {R : Finset Item} (r : Reach s rareLast R) :
    cnt R c < cnt R a ∧ cnt R c < cnt R b := by
  obtain ⟨ca, cb, _⟩ := apart c a b ab hc
  induction r with
  | start => rw [cnt_S, cnt_S, cnt_S]; exact ⟨ac, bc⟩
  | @act R m n p _ al hp ih =>
    have h := al.2; unfold rareLast at h
    rcases kinds a b c m n ab hc al.1 with ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ <;> rw [e, e1, e2] at h <;> obtain ⟨i1, i2⟩ := ins hp e
    · rw [i1, i2 a ca.symm, i2 b cb.symm]; omega
    · rw [i1, i2 a ca.symm, i2 b cb.symm]; omega
    · rw [i1, i2 a ab, i2 c cb]; omega
    · rw [i1, i2 b ab.symm, i2 c ca]; omega
    · omega
    · omega
theorem raise_rare {a b c : Fin 3} (ab : a ≠ b) (hc : c = -(a + b)) (ac : s c < s a) (bc : s c < s b) (a2 : 2 ≤ s a) {R : Finset Item}
    (r : Reach s rareLast R) : ∃ T, Later rareLast R T ∧ cnt T c + 1 < cnt T a ∧ cnt T c = cnt R c ∧ cnt R b ≤ cnt T b := by
  obtain ⟨ca, cb, _⟩ := apart c a b ab hc
  have g : ∀ a b c : Fin 3, a ≠ b → c = -(a + b) → -(b + c) = a := by decide
  have e := g a b c ab hc
  have t := stays_rare ab hc ac bc r
  by_cases h : cnt R c + 1 < cnt R a
  · exact ⟨R, Later.refl, h, rfl, le_rfl⟩
  · have := s_le r a
    have al : Allows rareLast R b c := ⟨cb.symm, by rw [e]; exact Or.inl ⟨t.2, t.1⟩⟩
    have u := und_add_don R b c
    have sp := cnt_split (closed_of_reach r) b c cb.symm; rw [e] at sp
    have := Nat.le_mul_of_pos_left (cnt R c) (show 0 < cnt R b by omega)
    obtain ⟨p, hp⟩ := Finset.card_pos.1 (show 0 < (und R b c).card by omega)
    obtain ⟨i1, i2⟩ := ins hp e
    exact ⟨_, Later.act Later.refl al hp, by rw [i1, i2 c ca]; omega, i2 c ca, by rw [i2 b ab.symm]⟩
theorem rare_demand {a b c : Fin 3} (ab : a ≠ b) (hc : c = -(a + b)) (ac : s c < s a) (bc : s c < s b) (a2 : 2 ≤ s a) (b2 : 2 ≤ s b) : NoneShutOut s rareLast := by
  obtain ⟨ca, cb, hc', _⟩ := apart c a b ab hc
  have g : ∀ a b c : Fin 3, a ≠ b → c = -(a + b) → -(c + a) = b ∧ -(c + b) = a := by decide
  obtain ⟨g3, g4⟩ := g a b c ab hc
  have t := fun {R} (r : Reach s rareLast R) => stays_rare ab hc ac bc r
  refine demand_of fun R r u v hu hv mk => ?_
  have o : mean u ≠ mean v := by obtain ⟨Q, q, h⟩ := mk; exact ((closed_of_reach q).2 u v h).2.2
  have no : mean u ≠ c := fun e => refused (k := c) (fun R r n al => by
    have h := al.2; have t := t r; unfold rareLast at h
    rcases three c a b n ab hc with rfl | rfl | rfl
    · exact al.1 rfl
    · rw [g3] at h; omega
    · rw [g4] at h; omega) e mk
  have both : ∃ T, Later rareLast R T ∧ cnt T c + 1 < cnt T a ∧ cnt T c + 1 < cnt T b := by
    obtain ⟨T, l, h1, h2, h3⟩ := raise_rare ab hc ac bc a2 r
    obtain ⟨T', l', k1, k2, k3⟩ := raise_rare ab.symm hc' bc ac b2 (reach_later r l)
    exact ⟨T', later_trans l l', by omega, k1⟩
  rcases kinds a b c _ _ ab hc o with ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩ | ⟨e1, e2, e⟩
  · obtain ⟨T, l, h⟩ := both; exact ⟨T, l, o, by rw [e, e1, e2]; exact Or.inr h⟩
  · obtain ⟨T, l, h⟩ := both; exact ⟨T, l, o, by rw [e, e1, e2]; exact Or.inr ⟨h.2, h.1⟩⟩
  · exact ⟨R, Later.refl, o, by rw [e, e1, e2]; exact Or.inl (t r)⟩
  · exact ⟨R, Later.refl, o, by rw [e, e1, e2]; exact Or.inl ⟨(t r).2, (t r).1⟩⟩
  · exact absurd e1 no
  · exact absurd e1 no
/-- with one meaning strictly the rarest, and two or more of each other, a law can withhold for ever and never stop -/
theorem rare_withholds {a b c : Fin 3} (ab : a ≠ b) (hc : c = -(a + b)) (ac : s c < s a) (bc : s c < s b) (a2 : 2 ≤ s a) (b2 : 2 ≤ s b) :
    Acts s rareLast ∧ NoneShutOut s rareLast ∧ Withholds s rareLast := by
  obtain ⟨ca, cb, _⟩ := apart c a b ab hc
  have g : ∀ a b c : Fin 3, a ≠ b → c = -(a + b) → -(a + c) = b ∧ -(c + a) = b ∧ -(c + b) = a := by decide
  obtain ⟨g1, g3, g4⟩ := g a b c ab hc
  have no : ∀ R, Reach s rareLast R → ∀ n, ¬ Allows rareLast R c n := by
    intro R r n al
    have h := al.2; have t := stays_rare ab hc ac bc r; unfold rareLast at h
    rcases three c a b n ab hc with rfl | rfl | rfl
    · exact al.1 rfl
    · rw [g3] at h; omega
    · rw [g4] at h; omega
  have d := rare_demand ab hc ac bc a2 b2
  by_cases z : 1 ≤ s c
  · exact ⟨acts_of (act_at_start (show 1 ≤ s a by omega) z ⟨ca.symm, by rw [cnt_S, cnt_S, cnt_S, g1]; exact Or.inl ⟨ac, bc⟩⟩), d,
      start c 0, start a 0, start_makeable z, start_makeable (by omega), ca, refused no rfl⟩
  · have mk : Makeable s rareLast (made (start a 0) (start b 0)) :=
      act_at_start (by omega) (by omega) ⟨ab, by rw [cnt_S, cnt_S, cnt_S, ← hc]; exact Or.inr ⟨by omega, by omega⟩⟩
    exact ⟨acts_of mk, d, _, start a 0, mk, start_makeable (by omega), by rw [show mean (made (start a 0) (start b 0)) = c from hc.symm]; exact ca, refused no hc.symm⟩

/-! ## The balanced start: as many of each. Every renaming of the three meanings keeps it -/
def ren (g : Equiv.Perm (Fin 3)) : Item → Item | start m i => start (g m) i | made u v => made (ren g u) (ren g v)
theorem ren_ren (g h : Equiv.Perm (Fin 3)) (k : ∀ m, h (g m) = m) : ∀ i, ren h (ren g i) = i
  | start m i => by simp only [ren, k]
  | made u v => by simp only [ren, ren_ren g h k u, ren_ren g h k v]
theorem ren_inj (g : Equiv.Perm (Fin 3)) : Function.Injective (ren g) := fun a b h => by
  rw [← ren_ren g g.symm (fun m => g.symm_apply_apply m) a, h, ren_ren g g.symm (fun m => g.symm_apply_apply m)]
theorem perm_add : ∀ (g : Equiv.Perm (Fin 3)) (a b : Fin 3), g (-(a + b)) = -(g a + g b) := by decide
theorem mean_ren (g : Equiv.Perm (Fin 3)) : ∀ i, mean (ren g i) = g (mean i)
  | start _ _ => rfl
  | made u v => by show -(mean (ren g u) + mean (ren g v)) = g (-(mean u + mean v)); rw [mean_ren g u, mean_ren g v, perm_add]
theorem cnt_ren (g : Equiv.Perm (Fin 3)) (R : Finset Item) (m : Fin 3) : cnt (R.image (ren g)) (g m) = cnt R m := by
  unfold cnt; rw [← Finset.card_image_of_injective (R.filter fun i => mean i = m) (ren_inj g)]; congr 1; ext i
  simp only [Finset.mem_filter, Finset.mem_image]; constructor
  · rintro ⟨⟨j, hj, rfl⟩, e⟩; rw [mean_ren] at e; exact ⟨j, ⟨hj, g.injective e⟩, rfl⟩
  · rintro ⟨j, ⟨hj, e⟩, rfl⟩; exact ⟨⟨j, hj, rfl⟩, by rw [mean_ren, e]⟩
theorem reach_ren (even : ∀ i j, s i = s j) (g : Equiv.Perm (Fin 3)) {R : Finset Item} (h : Reach s f R) : Reach s f (R.image (ren g)) := by
  induction h with
  | start =>
    have : (S s).image (ren g) = S s := by
      ext i; rw [Finset.mem_image]; constructor
      · rintro ⟨j, hj, rfl⟩; obtain ⟨m, k, h, rfl⟩ := mem_S.1 hj; exact mem_S.2 ⟨g m, k, by rw [even (g m) m]; exact h, rfl⟩
      · intro h; obtain ⟨m, k, h', rfl⟩ := mem_S.1 h
        exact ⟨start (g.symm m) k, mem_S.2 ⟨_, k, by rw [even _ m]; exact h', rfl⟩, by simp only [ren, g.apply_symm_apply]⟩
    rw [this]; exact Reach.start
  | @act R m n p _ a hp ih =>
    have q := mem_und.1 hp
    rw [Finset.image_insert]
    refine Reach.act (m := g m) (n := g n) (p := (ren g p.1, ren g p.2)) ih ⟨fun e => a.1 (g.injective e), ?_⟩ (mem_und.2 ⟨⟨⟨Finset.mem_image_of_mem _ q.1.1.1, ?_⟩, Finset.mem_image_of_mem _ q.1.2.1, ?_⟩, ?_⟩)
    · rw [← perm_add, cnt_ren, cnt_ren, cnt_ren]; exact a.2
    · rw [mean_ren, q.1.1.2]
    · rw [mean_ren, q.1.2.2]
    · intro h; obtain ⟨j, hj, e⟩ := Finset.mem_image.1 h
      have : j = made p.1 p.2 := ren_inj g (e.trans rfl)
      exact q.2 (this ▸ hj)
theorem makeable_ren (even : ∀ i j, s i = s j) (g : Equiv.Perm (Fin 3)) {c : Item} (h : Makeable s f c) : Makeable s f (ren g c) := by
  obtain ⟨R, r, hc⟩ := h; exact ⟨_, reach_ren even g r, Finset.mem_image_of_mem _ hc⟩
theorem gather (N : NoneShutOut s f) : ∀ l : List Item, (∀ c ∈ l, Makeable s f c) → ∃ R, Reach s f R ∧ ∀ c ∈ l, c ∈ R
  | [], _ => ⟨_, Reach.start, by simp⟩
  | c :: l, h => by
    obtain ⟨R, r, hl⟩ := gather N l fun c hc => h c (List.mem_cons_of_mem _ hc)
    obtain ⟨T, t, hc⟩ := N R r c (h c (List.mem_cons_self _ _))
    refine ⟨T, reach_later r t, fun d hd => ?_⟩
    rcases List.mem_cons.1 hd with rfl | hd
    · exact hc
    · exact sub_later t (hl d hd)
/-- **From a balanced start nothing is withheld.** If one pair were withheld, so would its twin of each of the six kinds. A record that holds
them all allows nothing, so it has stopped; and from a balanced start no law stops. -/
theorem balanced_withholds_nothing (even : ∀ i j, s i = s j) (N : NoneShutOut s f) (act : Acts s f) : ¬ Withholds s f := by
  rintro ⟨u, v, hu, hv, o, no⟩
  obtain ⟨R0, r0, ne⟩ := act
  let l : List (Equiv.Perm (Fin 3)) := (Finset.univ : Finset (Equiv.Perm (Fin 3))).toList
  obtain ⟨R, r, all⟩ := gather N (l.map (fun g => ren g u) ++ l.map fun g => ren g v) (by
    intro c hc; rcases List.mem_append.1 hc with h | h
    · obtain ⟨g, _, rfl⟩ := List.mem_map.1 h; exact makeable_ren even g hu
    · obtain ⟨g, _, rfl⟩ := List.mem_map.1 h; exact makeable_ren even g hv)
  have inl : ∀ g, g ∈ l := fun g => Finset.mem_toList.2 (Finset.mem_univ g)
  refine acts_then_never_stops N ?_ r0 ne R r ?_
  · rintro ⟨_, k, top⟩
    have g : ∀ k : Fin 3, k + 1 ≠ k := by decide
    have := top _ (g k); rw [even (k + 1) k] at this; exact lt_irrefl _ this
  · intro m n a
    have pick : ∀ a b m n : Fin 3, a ≠ b → m ≠ n → ∃ g : Equiv.Perm (Fin 3), g a = m ∧ g b = n := by decide
    obtain ⟨g, g1, g2⟩ := pick _ _ m n o a.1
    exfalso
    have back : ¬ Makeable s f (made (ren g u) (ren g v)) := by
      intro h; have h := makeable_ren even g.symm h
      simp only [ren, ren_ren g g.symm (fun m => g.symm_apply_apply m)] at h; exact no h
    have uR := all (ren g u) (List.mem_append.2 (Or.inl (List.mem_map.2 ⟨g, inl g, rfl⟩)))
    have vR := all (ren g v) (List.mem_append.2 (Or.inr (List.mem_map.2 ⟨g, inl g, rfl⟩)))
    exact back ⟨_, Reach.act (p := (ren g u, ren g v)) r a (mem_und.2 ⟨⟨⟨uR, by rw [mean_ren, g1]⟩, vR, by rw [mean_ren, g2]⟩, fun h => back ⟨R, r, h⟩⟩), Finset.mem_insert_self _ _⟩
theorem three_counts (a b c : ℕ) (t0 : ¬ (b < a ∧ c < a)) (t1 : ¬ (a < b ∧ c < b)) (t2 : ¬ (a < c ∧ b < c)) (u : ¬ (a = b ∧ b = c))
    (l0 : ¬ (b = 1 ∧ c = 1 ∧ a = 0)) (l1 : ¬ (a = 1 ∧ c = 1 ∧ b = 0)) (l2 : ¬ (a = 1 ∧ b = 1 ∧ c = 0)) :
    (a < b ∧ a < c ∧ 2 ≤ b ∧ 2 ≤ c) ∨ (b < c ∧ b < a ∧ 2 ≤ c ∧ 2 ≤ a) ∨ (c < a ∧ c < b ∧ 2 ≤ a ∧ 2 ≤ b) := by
  have h : (a < b ∧ b = c) ∨ (b < c ∧ c = a) ∨ (c < a ∧ a = b) := by clear l0 l1 l2; omega
  rcases h with ⟨h, rfl⟩ | ⟨h, rfl⟩ | ⟨h, rfl⟩
  · have : 2 ≤ b := by clear t0 t1 t2 u l1 l2; omega
    exact Or.inl ⟨h, h, this, this⟩
  · have : 2 ≤ c := by clear t0 t1 t2 u l0 l2; omega
    exact Or.inr (Or.inl ⟨h, h, this, this⟩)
  · have : 2 ≤ a := by clear t0 t1 t2 u l0 l1; omega
    exact Or.inr (Or.inr ⟨h, h, this, this⟩)
/-- **Which starts let a law on counts withhold.** The start has at least two meanings, and it is not one thing each of two meanings and none
of the third (`NeverStops.lean` has that one: there nothing is withheld). Then some law acts, meets the demand and withholds a comparison,
exactly when the three counts are not all equal. -/
theorem withholds_iff (s : Fin 3 → ℕ) (two : ∃ i j, i ≠ j ∧ 1 ≤ s i ∧ 1 ≤ s j) (least : ¬ ∃ i j, i ≠ j ∧ s i = 1 ∧ s j = 1 ∧ s (-(i + j)) = 0) :
    (∃ f, Acts s f ∧ NoneShutOut s f ∧ Withholds s f) ↔ ¬ ∀ i j, s i = s j := by
  constructor
  · rintro ⟨f, a, N, w⟩ even; exact balanced_withholds_nothing even N a w
  · intro uneven
    by_cases top : ∃ c, ∀ j, j ≠ c → s j < s c
    · obtain ⟨c, top⟩ := top
      obtain ⟨i, j, ij, hi, hj⟩ := two
      have ⟨a, ac, a1⟩ : ∃ a, a ≠ c ∧ 1 ≤ s a := by
        by_cases h : i = c
        · exact ⟨j, fun e => ij (h.trans e.symm), hj⟩
        · exact ⟨i, h, hi⟩
      have g : ∀ a c : Fin 3, a ≠ c → a ≠ -(a + c) ∧ c = -(a + -(a + c)) ∧ -(a + c) ≠ c := by decide
      obtain ⟨g1, g2, g3⟩ := g a c ac
      exact ⟨_, top_withholds g1 g2 (top a ac) (top _ g3) a1⟩
    · -- no strict top and not all equal: one is strictly the rarest, and the two others are tied
      have rare : ∃ c : Fin 3, s c < s (c + 1) ∧ s c < s (c + 2) ∧ 2 ≤ s (c + 1) ∧ 2 ≤ s (c + 2) := by
        have w : ∀ j : Fin 3, j = 0 ∨ j = 1 ∨ j = 2 := by decide
        have t0 : ¬ (s 1 < s 0 ∧ s 2 < s 0) := fun h => top ⟨0, fun j hj => by
          rcases w j with rfl | rfl | rfl
          · exact absurd rfl hj
          · exact h.1
          · exact h.2⟩
        have t1 : ¬ (s 0 < s 1 ∧ s 2 < s 1) := fun h => top ⟨1, fun j hj => by
          rcases w j with rfl | rfl | rfl
          · exact h.1
          · exact absurd rfl hj
          · exact h.2⟩
        have t2 : ¬ (s 0 < s 2 ∧ s 1 < s 2) := fun h => top ⟨2, fun j hj => by
          rcases w j with rfl | rfl | rfl
          · exact h.1
          · exact h.2
          · exact absurd rfl hj⟩
        have u : ¬ (s 0 = s 1 ∧ s 1 = s 2) := fun h => uneven fun i j => by
          rcases w i with rfl | rfl | rfl <;> rcases w j with rfl | rfl | rfl <;> omega
        have l0 : ¬ (s 1 = 1 ∧ s 2 = 1 ∧ s 0 = 0) := fun h => least ⟨1, 2, by decide, h.1, h.2.1, h.2.2⟩
        have l1 : ¬ (s 0 = 1 ∧ s 2 = 1 ∧ s 1 = 0) := fun h => least ⟨0, 2, by decide, h.1, h.2.1, h.2.2⟩
        have l2 : ¬ (s 0 = 1 ∧ s 1 = 1 ∧ s 2 = 0) := fun h => least ⟨0, 1, by decide, h.1, h.2.1, h.2.2⟩
        have := three_counts _ _ _ t0 t1 t2 u l0 l1 l2
        rcases this with h | h | h
        · exact ⟨0, h⟩
        · exact ⟨1, h⟩
        · exact ⟨2, h⟩
      obtain ⟨c, h1, h2, h3, h4⟩ := rare
      have g : ∀ k : Fin 3, k + 1 ≠ k + 2 ∧ k = -((k + 1) + (k + 2)) := by decide
      exact ⟨_, rare_withholds (g c).1 (g c).2 h1 h2 h3 h4⟩
end WhichStartsStop
#print axioms WhichStartsStop.stops_iff
#print axioms WhichStartsStop.keeps_order_any
#print axioms WhichStartsStop.acts_then_never_stops
#print axioms WhichStartsStop.withholds_iff
