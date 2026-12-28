import Mathlib
/-! # From a balanced start, on any number of pairs, a law that names no meaning withholds nothing

Agent-written, Dec 28, 2026 (Maldacena session). Lean 4.15.0, Mathlib v4.15.0. Steps 81 and 93. A follow-up to `WhichStartsStop.lean`,
which has one pair and laws that read three counts. Here the frame is any number of pairs, and the law may read how many things there are of
every meaning.

A frame is a finite set of meanings with a sum (m + m = 0) and a comparison B (B m m = 0, the same both ways round, B a (m + n) = B a m + B a n).
A thing is how it was built: a start thing, or [u, v] with u other to v. The law gets the counts of all meanings and the two meanings. The one
condition on it is step 81's: "a shared turn of the record and the pair gives the same answer" (`Fair`). A start is balanced when no turn changes
its counts (`Even`): for example as many of each meaning but the blank one (`even_of_equal`).

1. `no_law_stops`: from a balanced start no fair law acts and always stops at the same things.
2. `never_stops`: if nothing that some run makes is ever shut out (`NoneShutOut`, adopted: step 90's demand), a fair law that acts never stops.
3. `nothing_is_withheld`, `everything_is_made`: then every two things that are other get compared, both ways round, and everything that can be
   built is made, as under "make every comparison".
4. `chains_law_qualifies`: that law meets the premises.

The idea: if all runs end at the same things, that end is balanced too, as the start is. But the last act used up its kind of pair, so the meaning
it made is at least as common as the product of two others, and more, since it was there at the start. In a balanced end all three are as common. -/
namespace BalancedStart
set_option linter.unusedSectionVars false
variable {M : Type*} [AddCommGroup M] [DecidableEq M] [Fintype M]
structure Frame (M : Type*) [AddCommGroup M] where
  B : M → M → ZMod 2
  add : ∀ a m n, B a (m + n) = B a m + B a n
  self : ∀ a, B a a = 0
  symm : ∀ a b, B a b = B b a
  two : ∀ m : M, m + m = 0
theorem bit : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
variable (F : Frame M)
theorem Frame.add' (a b m : M) : F.B (a + b) m = F.B a m + F.B b m := by rw [F.symm, F.add, F.symm m a, F.symm m b]
/-- the turn by a: what is other to a gets a added -/
def turn (a m : M) : M := if F.B a m = 1 then m + a else m
theorem turn_one {a m : M} (h : F.B a m = 1) : turn F a m = m + a := if_pos h
theorem turn_zero {a m : M} (h : F.B a m = 0) : turn F a m = m := if_neg (by rw [h]; decide)
theorem turn_turn (a m : M) : turn F a (turn F a m) = m := by
  rcases bit (F.B a m) with h | h
  · rw [turn_zero F h, turn_zero F h]
  · rw [turn_one F h, turn_one F (by rw [F.add, F.self, h, add_zero]), add_assoc, F.two, add_zero]
theorem turn_add (a m n : M) : turn F a (m + n) = turn F a m + turn F a n := by
  rcases bit (F.B a m) with h | h <;> rcases bit (F.B a n) with k | k
  · rw [turn_zero F h, turn_zero F k, turn_zero F (by rw [F.add, h, k]; decide)]
  · rw [turn_zero F h, turn_one F k, turn_one F (by rw [F.add, h, k]; decide), add_assoc]
  · rw [turn_one F h, turn_zero F k, turn_one F (by rw [F.add, h, k]; decide)]; abel
  · rw [turn_one F h, turn_one F k, turn_zero F (by rw [F.add, h, k]; decide)]
    have : m + a + (n + a) = m + n + (a + a) := by abel
    rw [this, F.two, add_zero]
theorem turn_B (a m n : M) : F.B (turn F a m) (turn F a n) = F.B m n := by
  have x : ∀ p q r : ZMod 2, p = 1 → q = 1 → r + p + (q + 0) = r := by decide
  rcases bit (F.B a m) with h | h <;> rcases bit (F.B a n) with k | k
  · rw [turn_zero F h, turn_zero F k]
  · rw [turn_zero F h, turn_one F k, F.add, F.symm m a, h, add_zero]
  · rw [turn_one F h, turn_zero F k, F.add', k, add_zero]
  · rw [turn_one F h, turn_one F k, F.add', F.add, F.add, F.self, F.symm m a]; exact x _ _ _ h k
/-- turns carry any ordered other pair to any other one -/
theorem spread (P : M → M → Prop) (step : ∀ a m n, P m n → P (turn F a m) (turn F a n)) {m n m' n' : M} (h : F.B m n = 1) (h' : F.B m' n' = 1)
    (p : P m n) : P m' n' := by
  have move : ∀ m m' : M, F.B m m' = 1 → turn F (m + m') m = m' := by
    intro m m' h; rw [turn_one F (by rw [F.add', F.self, F.symm, h]; decide), ← add_assoc, F.two, zero_add]
  have first : ∀ m m' n : M, F.B m m' = 1 → F.B m n = 1 → P m n → ∃ k, F.B m' k = 1 ∧ P m' k := by
    intro m m' n h k p
    exact ⟨turn F (m + m') n, by have := turn_B F (m + m') m n; rwa [move m m' h, k] at this, by have := step (m + m') m n p; rwa [move m m' h] at this⟩
  have via : ∃ k, F.B m' k = 1 ∧ P m' k := by
    rcases bit (F.B m m') with z | z
    · have ⟨w, w1, w2⟩ : ∃ w, F.B m w = 1 ∧ F.B w m' = 1 := by
        rcases bit (F.B m n') with a | a
        · rcases bit (F.B n m') with b | b
          · exact ⟨n + n', by rw [F.add, h, a]; decide, by rw [F.add', b, F.symm n', h']; decide⟩
          · exact ⟨n, h, b⟩
        · exact ⟨n', a, by rw [F.symm]; exact h'⟩
      obtain ⟨k, k1, k2⟩ := first m w n w1 h p
      exact first w m' k w2 k1 k2
    · exact first m m' n z h p
  have last : ∀ k, F.B m' k = 1 → F.B k n' = 1 → P m' k → P m' n' := by
    intro k k1 k2 p
    have := step (k + n') m' k p
    rwa [move k n' k2, turn_zero F (by rw [F.add', F.symm k, F.symm n', k1, h']; decide)] at this
  obtain ⟨k, k1, k2⟩ := via
  rcases bit (F.B k n') with z | z
  · have q := step m' m' k k2
    rw [turn_zero F (F.self m'), turn_one F k1] at q
    exact last _ (by rw [F.add, F.self, k1, add_zero]) (by rw [F.add', z, h', zero_add]) q
  · exact last k k1 z k2

inductive Item (M : Type*) | start (m : M) (i : ℕ) | made (u v : Item M)
deriving DecidableEq
open Item
def mean : Item M → M | start m _ => m | made u v => mean u + mean v
def cnt (R : Finset (Item M)) (m : M) : ℕ := (R.filter fun i => mean i = m).card
def und (R : Finset (Item M)) (m n : M) : Finset (Item M × Item M) :=
  ((R.filter fun i => mean i = m) ×ˢ (R.filter fun i => mean i = n)).filter fun p => made p.1 p.2 ∉ R
/-- the start: `s m` things of meaning m -/
def S (s : M → ℕ) : Finset (Item M) := Finset.univ.biUnion fun m => (Finset.range (s m)).image (start m)
variable (s : M → ℕ) (L : (M → ℕ) → M → M → Prop)
def Fair : Prop := ∀ a c u v, L c u v → L (fun m => c (turn F a m)) (turn F a u) (turn F a v)
def Even : Prop := ∀ a m, s (turn F a m) = s m
def Allows (R : Finset (Item M)) (m n : M) : Prop := F.B m n = 1 ∧ L (cnt R) m n
inductive Reach : Finset (Item M) → Prop
  | start : Reach (S s)
  | act {R : Finset (Item M)} {m n : M} {p : Item M × Item M} : Reach R → Allows F L R m n → p ∈ und R m n → Reach (insert (made p.1 p.2) R)
inductive Later (R : Finset (Item M)) : Finset (Item M) → Prop
  | refl : Later R R
  | act {T : Finset (Item M)} {m n : M} {p : Item M × Item M} : Later R T → Allows F L T m n → p ∈ und T m n → Later R (insert (made p.1 p.2) T)
def Stuck (R : Finset (Item M)) : Prop := ∀ m n, Allows F L R m n → und R m n = ∅
structure StopsAt (E : Finset (Item M)) : Prop where
  acts : E ≠ S s
  reach : Reach F s L E
  stuck : Stuck F L E
  all : ∀ R, Reach F s L R → R ⊆ E
  same : ∀ R, Reach F s L R → Stuck F L R → R = E
def Acts : Prop := ∃ R, Reach F s L R ∧ R ≠ S s
def Makeable (c : Item M) : Prop := ∃ R, Reach F s L R ∧ c ∈ R
/-- nothing that some run makes is ever shut out -/
def NoneShutOut : Prop := ∀ R, Reach F s L R → ∀ c, Makeable F s L c → ∃ T, Later F L R T ∧ c ∈ T
variable {F s L}
theorem mem_S {i : Item M} : i ∈ S s ↔ ∃ m j, j < s m ∧ i = start m j := by
  simp only [S, Finset.mem_biUnion, Finset.mem_univ, true_and, Finset.mem_image, Finset.mem_range]
  constructor
  · rintro ⟨m, j, h, rfl⟩; exact ⟨m, j, h, rfl⟩
  · rintro ⟨m, j, h, rfl⟩; exact ⟨m, j, h, rfl⟩
theorem mem_und {R : Finset (Item M)} {m n : M} {p : Item M × Item M} :
    p ∈ und R m n ↔ ((p.1 ∈ R ∧ mean p.1 = m) ∧ (p.2 ∈ R ∧ mean p.2 = n)) ∧ made p.1 p.2 ∉ R := by simp [und]
theorem S_sub {R : Finset (Item M)} (h : Reach F s L R) : S s ⊆ R := by
  induction h with
  | start => exact Finset.Subset.refl _
  | act _ _ _ ih => exact ih.trans (Finset.subset_insert _ _)
theorem reach_later {R T : Finset (Item M)} (r : Reach F s L R) (h : Later F L R T) : Reach F s L T := by
  induction h with
  | refl => exact r
  | act _ a hp ih => exact Reach.act ih a hp
theorem sub_later {R T : Finset (Item M)} (h : Later F L R T) : R ⊆ T := by
  induction h with
  | refl => exact Finset.Subset.refl _
  | act _ _ _ ih => exact ih.trans (Finset.subset_insert _ _)
theorem closed {R : Finset (Item M)} (h : Reach F s L R) : (∀ m j, start m j ∈ R → j < s m) ∧
    ∀ u v, made u v ∈ R → u ∈ R ∧ v ∈ R ∧ F.B (mean u) (mean v) = 1 := by
  induction h with
  | start =>
    constructor
    · intro m j h; obtain ⟨m', j', h, e⟩ := mem_S.1 h; injection e with e1 e2; subst e1; subst e2; exact h
    · intro u v h; obtain ⟨_, _, _, e⟩ := mem_S.1 h; cases e
  | @act R m n p _ a hp ih =>
    have q := mem_und.1 hp
    constructor
    · intro m j h; rcases Finset.mem_insert.1 h with h | h
      · cases h
      · exact ih.1 m j h
    · intro u v h; rcases Finset.mem_insert.1 h with h | h
      · injection h with h1 h2; subst h1; subst h2
        exact ⟨Finset.mem_insert_of_mem q.1.1.1, Finset.mem_insert_of_mem q.1.2.1, by rw [q.1.1.2, q.1.2.2]; exact a.1⟩
      · obtain ⟨a1, a2, a3⟩ := ih.2 u v h; exact ⟨Finset.mem_insert_of_mem a1, Finset.mem_insert_of_mem a2, a3⟩

/-! ## A turn of every thing -/
variable (F) in
def ren (a : M) : Item M → Item M | start m i => start (turn F a m) i | made u v => made (ren a u) (ren a v)
theorem ren_ren (a : M) : ∀ i : Item M, ren F a (ren F a i) = i
  | start m i => by simp only [ren, turn_turn]
  | made u v => by simp only [ren, ren_ren a u, ren_ren a v]
theorem ren_inj (a : M) : Function.Injective (ren F a) := fun u v h => by rw [← ren_ren (F := F) a u, h, ren_ren]
theorem mean_ren (a : M) : ∀ i : Item M, mean (ren F a i) = turn F a (mean i)
  | start _ _ => rfl
  | made u v => by show mean (ren F a u) + mean (ren F a v) = turn F a (mean u + mean v); rw [mean_ren a u, mean_ren a v, turn_add]
theorem mem_ren {a : M} {R : Finset (Item M)} {i : Item M} : i ∈ R.image (ren F a) ↔ ren F a i ∈ R := by
  constructor
  · intro h; obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 h; rwa [ren_ren]
  · intro h; exact Finset.mem_image.2 ⟨_, h, ren_ren a i⟩
theorem image_image (a : M) (R : Finset (Item M)) : (R.image (ren F a)).image (ren F a) = R := by ext i; rw [mem_ren, mem_ren, ren_ren]
theorem cnt_ren (a : M) (R : Finset (Item M)) : cnt (R.image (ren F a)) = fun m => cnt R (turn F a m) := by
  funext m; unfold cnt; rw [← Finset.card_image_of_injective (R.filter fun i => mean i = turn F a m) (ren_inj (F := F) a)]; congr 1; ext i
  rw [Finset.mem_filter, mem_ren, mem_ren, Finset.mem_filter, mean_ren]
  exact and_congr_right fun _ => ⟨fun h => by rw [h], fun h => by have := congrArg (turn F a) h; rwa [turn_turn, turn_turn] at this⟩
theorem allows_ren (fair : Fair F L) (a : M) {R : Finset (Item M)} {m n : M} (h : Allows F L R m n) :
    Allows F L (R.image (ren F a)) (turn F a m) (turn F a n) := ⟨by rw [turn_B]; exact h.1, by rw [cnt_ren]; exact fair a _ _ _ h.2⟩
theorem und_ren (a : M) {R : Finset (Item M)} {m n : M} {p : Item M × Item M} (h : p ∈ und R m n) :
    (ren F a p.1, ren F a p.2) ∈ und (R.image (ren F a)) (turn F a m) (turn F a n) := by
  have q := mem_und.1 h
  refine mem_und.2 ⟨⟨⟨Finset.mem_image_of_mem _ q.1.1.1, by rw [mean_ren, q.1.1.2]⟩, Finset.mem_image_of_mem _ q.1.2.1, by rw [mean_ren, q.1.2.2]⟩, ?_⟩
  intro k; have := mem_ren.1 k; simp only [ren, ren_ren] at this; exact q.2 this
theorem reach_ren (fair : Fair F L) (even : Even F s) (a : M) {R : Finset (Item M)} (h : Reach F s L R) : Reach F s L (R.image (ren F a)) := by
  induction h with
  | start =>
    have : (S s).image (ren F a) = S s := by
      have g : ∀ i : Item M, i ∈ S s → ren F a i ∈ S s := by
        intro i h; obtain ⟨m, j, h', rfl⟩ := mem_S.1 h; exact mem_S.2 ⟨turn F a m, j, by rw [even]; exact h', rfl⟩
      ext i; rw [mem_ren]; exact ⟨fun h => by have := g _ h; rwa [ren_ren] at this, g i⟩
    rw [this]; exact Reach.start
  | @act R m n p _ al hp ih => rw [Finset.image_insert]; exact Reach.act (p := (ren F a p.1, ren F a p.2)) ih (allows_ren fair a al) (und_ren a hp)
theorem stuck_ren (fair : Fair F L) (a : M) {R : Finset (Item M)} (h : Stuck F L R) : Stuck F L (R.image (ren F a)) := by
  intro m n al; rw [Finset.eq_empty_iff_forall_not_mem]; intro p hp
  have al' := allows_ren fair a al; have hp' := und_ren (F := F) a hp; rw [image_image] at al' hp'
  rw [h _ _ al'] at hp'; exact Finset.not_mem_empty _ hp'
theorem makeable_ren (fair : Fair F L) (even : Even F s) (a : M) {c : Item M} (h : Makeable F s L c) : Makeable F s L (ren F a c) := by
  obtain ⟨R, r, hc⟩ := h; exact ⟨_, reach_ren fair even a r, Finset.mem_image_of_mem _ hc⟩

/-! ## No law stops -/
theorem cnt_S (m : M) : cnt (S s) m = s m := by
  have si : Function.Injective (start (M := M) m) := fun a b h => by injection h
  have e : ((S s).filter fun i => mean i = m) = (Finset.range (s m)).image (start m) := by
    ext i; simp only [Finset.mem_filter, mem_S, Finset.mem_image, Finset.mem_range]; constructor
    · rintro ⟨⟨m', j, h, rfl⟩, e⟩; obtain rfl : m' = m := e; exact ⟨j, h, rfl⟩
    · rintro ⟨j, h, rfl⟩; exact ⟨⟨m, j, h, rfl⟩, rfl⟩
  unfold cnt; rw [e, Finset.card_image_of_injective _ si, Finset.card_range]
/-- something acts at the start, so some charged meaning is there at the start -/
theorem first {R : Finset (Item M)} (r : Reach F s L R) (ne : R ≠ S s) : ∃ m n, F.B m n = 1 ∧ 1 ≤ s m := by
  induction r with
  | start => exact absurd rfl ne
  | @act R m n p r a hp ih =>
    by_cases h : R = S s
    · subst h; refine ⟨m, n, a.1, ?_⟩; rw [← cnt_S (s := s) m]
      exact Finset.card_pos.2 ⟨p.1, Finset.mem_filter.2 (mem_und.1 hp).1.1⟩
    · exact ih h
theorem no_law_stops (fair : Fair F L) (even : Even F s) (E : Finset (Item M)) : ¬ StopsAt F s L E := by
  intro H
  -- the end is as balanced as the start
  have bal : ∀ a m, cnt E (turn F a m) = cnt E m := by
    intro a m
    have e := H.same _ (reach_ren fair even a H.reach) (stuck_ren fair a H.stuck)
    have c := congrFun (cnt_ren (F := F) a E) m; rw [e] at c; exact c.symm
  have eqE : ∀ {m n m' n' : M}, F.B m n = 1 → F.B m' n' = 1 → cnt E m = cnt E m' := fun {m n m' n'} h h' =>
    spread F (fun x _ => cnt E m = cnt E x) (fun a x _ p => Eq.trans p (bal a x).symm) h h' rfl
  have eqs : ∀ {m n m' n' : M}, F.B m n = 1 → F.B m' n' = 1 → s m = s m' := fun {m n m' n'} h h' =>
    spread F (fun x _ => s m = s x) (fun a x _ p => Eq.trans p (even a x).symm) h h' rfl
  obtain ⟨m0, n0, h0, one⟩ := first H.reach H.acts
  have split : ∃ R m n p, Reach F s L R ∧ Allows F L R m n ∧ p ∈ und R m n ∧ E = insert (made p.1 p.2) R := by
    have r := H.reach; have ne := H.acts
    cases r with
    | start => exact absurd rfl ne
    | @act R m n p r a hp => exact ⟨R, m, n, p, r, a, hp, rfl⟩
  obtain ⟨R, m, n, p, r, a, hp, eE⟩ := split
  have q := mem_und.1 hp
  have mk : F.B m (m + n) = 1 := by rw [F.add, F.self, a.1, zero_add]
  have nm : F.B n m = 1 := by rw [F.symm]; exact a.1
  have ne1 : m + n ≠ m := fun h => by have := mk; rw [h, F.self] at this; exact absurd this (by decide)
  have ne2 : m + n ≠ n := fun h => by have : F.B n (m + n) = 1 := by rw [F.add, F.self, nm, add_zero]
                                      rw [h, F.self] at this; exact absurd this (by decide)
  have pm : mean (made p.1 p.2) = m + n := by show mean p.1 + mean p.2 = _; rw [q.1.1.2, q.1.2.2]
  -- every pair of the last kind is done in the end
  have full : ∀ u v, u ∈ E → v ∈ E → mean u = m → mean v = n → made u v ∈ E := by
    intro u v hu hv eu ev
    have old : ∀ x, x ∈ E → mean x ≠ m + n → x ∈ R := by
      intro x hx ne; rw [eE] at hx; rcases Finset.mem_insert.1 hx with rfl | hx
      · exact absurd pm ne
      · exact hx
    have uR := old u hu (by rw [eu]; exact ne1.symm); have vR := old v hv (by rw [ev]; exact ne2.symm)
    by_cases h : made u v ∈ R
    · rw [eE]; exact Finset.mem_insert_of_mem h
    · exact H.all _ (Reach.act (p := (u, v)) r a (mem_und.2 ⟨⟨⟨uR, eu⟩, vR, ev⟩, h⟩)) (Finset.mem_insert_self _ _)
  have big : s (m + n) + cnt E m * cnt E n ≤ cnt E (m + n) := by
    have si : Function.Injective (start (M := M) (m + n)) := fun a b h => by injection h
    have mi : Function.Injective fun p : Item M × Item M => made p.1 p.2 := by rintro ⟨a, b⟩ ⟨c, d⟩ h; simp at h; simp [h]
    have c1 : ((Finset.range (s (m + n))).image (start (m + n))).card = s (m + n) := by rw [Finset.card_image_of_injective _ si, Finset.card_range]
    have c2 : (((E.filter fun i => mean i = m) ×ˢ (E.filter fun i => mean i = n)).image fun p => made p.1 p.2).card = cnt E m * cnt E n := by
      rw [Finset.card_image_of_injective _ mi, Finset.card_product]; rfl
    rw [← c1, ← c2, ← Finset.card_union_of_disjoint]
    · apply Finset.card_le_card; intro x hx
      rcases Finset.mem_union.1 hx with hx | hx
      · obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hx
        exact Finset.mem_filter.2 ⟨S_sub H.reach (mem_S.2 ⟨_, j, Finset.mem_range.1 hj, rfl⟩), rfl⟩
      · obtain ⟨⟨u, v⟩, hp, rfl⟩ := Finset.mem_image.1 hx
        simp only [Finset.mem_product, Finset.mem_filter] at hp
        exact Finset.mem_filter.2 ⟨full u v hp.1.1 hp.2.1 hp.1.2 hp.2.2, by show mean u + mean v = _; rw [hp.1.2, hp.2.2]⟩
    · rw [Finset.disjoint_left]; intro x h1 h2
      obtain ⟨_, _, rfl⟩ := Finset.mem_image.1 h1; obtain ⟨_, _, h⟩ := Finset.mem_image.1 h2; cases h
  have mk' : F.B (m + n) m = 1 := by rw [F.symm]; exact mk
  rw [← eqE a.1 mk', ← eqE a.1 nm, ← eqs h0 mk'] at big
  have pos : 1 ≤ cnt E m := Finset.card_pos.2 ⟨p.1, Finset.mem_filter.2 ⟨by rw [eE]; exact Finset.mem_insert_of_mem q.1.1.1, q.1.1.2⟩⟩
  have := Nat.le_mul_of_pos_left (cnt E m) pos
  omega

/-! ## With step 90's demand: nothing is withheld -/
theorem holds_all (N : NoneShutOut F s L) {R : Finset (Item M)} (r : Reach F s L R) (st : Stuck F L R) {c : Item M} (h : Makeable F s L c) : c ∈ R := by
  obtain ⟨T, l, hc⟩ := N R r c h
  have : ∀ T, Later F L R T → T = R := by
    intro T l; induction l with
    | refl => rfl
    | @act T m n p _ a hp ih => subst ih; rw [st m n a] at hp; exact absurd hp (Finset.not_mem_empty _)
  rwa [this T l] at hc
/-- **A fair law that acts never stops.** -/
theorem never_stops (fair : Fair F L) (even : Even F s) (N : NoneShutOut F s L) (act : Acts F s L) : ∀ R, Reach F s L R → ¬ Stuck F L R := by
  intro R r st
  obtain ⟨R0, r0, ne⟩ := act
  have all : ∀ T, Reach F s L T → T ⊆ R := fun T t c hc => holds_all N r st ⟨T, t, hc⟩
  refine no_law_stops fair even R ⟨?_, r, st, all, ?_⟩
  · intro e; exact ne (Finset.Subset.antisymm (e ▸ all R0 r0) (S_sub r0))
  · intro T t st'; exact Finset.Subset.antisymm (all T t) fun c hc => holds_all N t st' ⟨R, r, hc⟩
theorem gather (N : NoneShutOut F s L) : ∀ l : List (Item M), (∀ c ∈ l, Makeable F s L c) → ∃ R, Reach F s L R ∧ ∀ c ∈ l, c ∈ R
  | [], _ => ⟨_, Reach.start, by simp⟩
  | c :: l, h => by
    obtain ⟨R, r, hl⟩ := gather N l fun c hc => h c (List.mem_cons_of_mem _ hc)
    obtain ⟨T, t, hc⟩ := N R r c (h c (List.mem_cons_self _ _))
    refine ⟨T, reach_later r t, fun d hd => ?_⟩
    rcases List.mem_cons.1 hd with rfl | hd
    · exact hc
    · exact sub_later t (hl d hd)
/-- **Nothing is withheld.** If u and v are made in some run and are other, so is [u, v]. -/
theorem nothing_is_withheld (fair : Fair F L) (even : Even F s) (N : NoneShutOut F s L) (act : Acts F s L) (u v : Item M)
    (hu : Makeable F s L u) (hv : Makeable F s L v) (o : F.B (mean u) (mean v) = 1) : Makeable F s L (made u v) := by
  by_contra no
  -- a withheld pair has a withheld twin of every kind
  have twin : ∀ m n, F.B m n = 1 → ∃ u v, Makeable F s L u ∧ Makeable F s L v ∧ mean u = m ∧ mean v = n ∧ ¬ Makeable F s L (made u v) := by
    intro m n h
    refine spread F (fun m n => ∃ u v, Makeable F s L u ∧ Makeable F s L v ∧ mean u = m ∧ mean v = n ∧ ¬ Makeable F s L (made u v)) ?_ o h ⟨u, v, hu, hv, rfl, rfl, no⟩
    rintro a m n ⟨u, v, hu, hv, rfl, rfl, no⟩
    refine ⟨ren F a u, ren F a v, makeable_ren fair even a hu, makeable_ren fair even a hv, mean_ren a u, mean_ren a v, fun k => no ?_⟩
    have := makeable_ren fair even a k; simpa only [ren, ren_ren] using this
  haveI : Nonempty (Item M) := ⟨u⟩
  choose! U V hU hV eU eV hno using twin
  let l : List (M × M) := ((Finset.univ : Finset (M × M)).filter fun p => F.B p.1 p.2 = 1).toList
  have inl : ∀ m n, F.B m n = 1 → (m, n) ∈ l := fun m n h => Finset.mem_toList.2 (Finset.mem_filter.2 ⟨Finset.mem_univ _, h⟩)
  have isl : ∀ p ∈ l, F.B p.1 p.2 = 1 := fun p h => (Finset.mem_filter.1 (Finset.mem_toList.1 h)).2
  obtain ⟨R, r, all⟩ := gather N (l.map (fun p => U p.1 p.2) ++ l.map fun p => V p.1 p.2) (by
    intro c hc; rcases List.mem_append.1 hc with h | h
    · obtain ⟨p, hp, rfl⟩ := List.mem_map.1 h; exact hU _ _ (isl p hp)
    · obtain ⟨p, hp, rfl⟩ := List.mem_map.1 h; exact hV _ _ (isl p hp))
  refine never_stops fair even N act R r fun m n a => ?_
  exfalso
  have uR := all (U m n) (List.mem_append.2 (Or.inl (List.mem_map.2 ⟨(m, n), inl m n a.1, rfl⟩)))
  have vR := all (V m n) (List.mem_append.2 (Or.inr (List.mem_map.2 ⟨(m, n), inl m n a.1, rfl⟩)))
  exact hno m n a.1 ⟨_, Reach.act (p := (U m n, V m n)) r a (mem_und.2 ⟨⟨⟨uR, eU m n a.1⟩, vR, eV m n a.1⟩, fun h => hno m n a.1 ⟨R, r, h⟩⟩), Finset.mem_insert_self _ _⟩
variable (F s) in
/-- all that can be built -/
def Good : Item M → Prop | start m i => i < s m | made u v => Good u ∧ Good v ∧ F.B (mean u) (mean v) = 1
/-- **Everything that can be built is made.** -/
theorem everything_is_made (fair : Fair F L) (even : Even F s) (N : NoneShutOut F s L) (act : Acts F s L) : ∀ c, Good F s c → Makeable F s L c
  | start m i, h => ⟨_, Reach.start, mem_S.2 ⟨m, i, h, rfl⟩⟩
  | made u v, h => nothing_is_withheld fair even N act u v (everything_is_made fair even N act u h.1) (everything_is_made fair even N act v h.2.1) h.2.2

/-! ## The premises can be met -/
/-- as many of each meaning but the blank one: that is a balanced start -/
theorem even_of_equal {k : ℕ} (h : ∀ m, m ≠ 0 → s m = k) : Even F s := by
  intro a m
  have z : F.B a 0 = 0 := by have := F.add a 0 0; rw [add_zero] at this; have g : ∀ x : ZMod 2, x = x + x → x = 0 := by decide
                             exact g _ this
  by_cases e : m = 0
  · subst e; rw [turn_zero F z]
  · rw [h m e, h]; intro t; apply e; have := congrArg (turn F a) t; rwa [turn_turn, turn_zero F z] at this
/-- the chain's law, "make every comparison", is fair, acts, and shuts nothing out -/
theorem chains_law_qualifies {m n : M} (h : F.B m n = 1) (hm : 1 ≤ s m) (hn : 1 ≤ s n) :
    Fair F (fun _ _ _ => True) ∧ Acts F s (fun _ _ _ => True) ∧ NoneShutOut F s fun _ _ _ => True := by
  refine ⟨fun _ _ _ _ _ => trivial, ?_, ?_⟩
  · have no : made (start m 0) (start n 0) ∉ S s := by intro h; obtain ⟨_, _, _, e⟩ := mem_S.1 h; cases e
    exact ⟨_, Reach.act (p := (start m 0, start n 0)) Reach.start ⟨h, trivial⟩ (mem_und.2 ⟨⟨⟨mem_S.2 ⟨m, 0, hm, rfl⟩, rfl⟩, mem_S.2 ⟨n, 0, hn, rfl⟩, rfl⟩, no⟩),
      fun e => no (e ▸ Finset.mem_insert_self _ _)⟩
  · have trans : ∀ {R T U : Finset (Item M)}, Later F (fun _ _ _ => True) R T → Later F (fun _ _ _ => True) T U → Later F (fun _ _ _ => True) R U := by
      intro R T U h k; induction k with
      | refl => exact h
      | act _ a hp ih => exact Later.act ih a hp
    have key : ∀ c, Makeable F s (fun _ _ _ => True) c → ∀ R, Reach F s (fun _ _ _ => True) R → ∃ T, Later F (fun _ _ _ => True) R T ∧ c ∈ T := by
      intro c; induction c with
      | start m i => rintro ⟨Q, q, h⟩ R r; exact ⟨R, Later.refl, S_sub r (mem_S.2 ⟨m, i, (closed q).1 m i h, rfl⟩)⟩
      | made u v ihu ihv =>
        rintro ⟨Q, q, h⟩ R r
        obtain ⟨c1, c2, c3⟩ := (closed q).2 u v h
        obtain ⟨T1, l1, h1⟩ := ihu ⟨Q, q, c1⟩ R r
        obtain ⟨T2, l2, h2⟩ := ihv ⟨Q, q, c2⟩ T1 (reach_later r l1)
        by_cases no : made u v ∈ T2
        · exact ⟨T2, trans l1 l2, no⟩
        · exact ⟨_, Later.act (p := (u, v)) (trans l1 l2) ⟨c3, trivial⟩ (mem_und.2 ⟨⟨⟨sub_later l2 h1, rfl⟩, h2, rfl⟩, no⟩), Finset.mem_insert_self _ _⟩
    exact fun R r c h => key c h R r
end BalancedStart
#print axioms BalancedStart.no_law_stops
#print axioms BalancedStart.never_stops
#print axioms BalancedStart.everything_is_made
#print axioms BalancedStart.even_of_equal
#print axioms BalancedStart.chains_law_qualifies
