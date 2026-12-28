import Mathlib
/-! # Any number of pairs: from which starts can a law that names no meaning withhold a comparison?

Agent-written, Dec 28, 2026 (Maldacena session). Lean 4.15.0, Mathlib v4.15.0. Steps 81 and 93. A follow-up to `WhichStartsStop.lean`,
which has one pair and laws that read three counts. Here the frame is any number of pairs, and the law may read how many things there are of
every meaning.

A frame is a finite set of meanings with a sum (m + m = 0) and a comparison B (B m m = 0, the same both ways round, B a (m + n) = B a m + B a n).
A thing is how it was built: a start thing, or [u, v] with u other to v. The law gets the counts of all meanings and the two meanings. The one
condition on it is step 81's: "a shared turn of the record and the pair gives the same answer" (`Fair`).

A start is balanced (`Round`) when the meanings that can act there are closed (the sum of two others is there too), equal (as many of each) and
hang together. Examples: as many of each meaning but the blank one (`round_of_even`, `even_of_equal`).
1. `no_law_stops`: from a balanced start no fair law acts and always stops at the same things.
2. `never_stops`: if nothing that some run makes is ever shut out (`NoneShutOut`, adopted: step 90's demand), a fair law that acts never stops.
3. `nothing_is_withheld`, `everything_is_made`: then everything that can be built is made, as under "make every comparison".
4. `chains_law_qualifies`: that law meets the premises.
5. `withholds_iff`: let some meaning be there twice or more, let every start thing be other to some start thing, and let the start hang
   together. Then some fair law acts, meets the demand and withholds a comparison for ever, exactly when the start is not both closed and equal.

The idea of 1: if all runs end at the same things, that end is balanced too, as the start is. But the last act used up its kind of pair, so the
meaning it made is at least as common as the product of two others, and more, since it was there at the start.
The idea of 5: call the most common meanings at the start the top ones. The law `keepTop` never begins with a top meaning and ends with one that
is not, and it never lets another meaning catch up. It knows the top ones by their counts alone, for ever (`top_iff`). Any other act is only put
off, because the top ones can be raised past any number while the rest waits (`raise_all`).
Not settled here: a start with one thing of each meaning it has, that is not closed. -/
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
theorem reach_ren (fair : Fair F L) (a : M) (even : ∀ m, s (turn F a m) = s m) {R : Finset (Item M)} (h : Reach F s L R) : Reach F s L (R.image (ren F a)) := by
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
theorem makeable_ren (fair : Fair F L) (a : M) (even : ∀ m, s (turn F a m) = s m) {c : Item M} (h : Makeable F s L c) : Makeable F s L (ren F a c) := by
  obtain ⟨R, r, hc⟩ := h; exact ⟨_, reach_ren fair a even r, Finset.mem_image_of_mem _ hc⟩

/-! ## A balanced start: what can act is closed, equal and hangs together -/
variable (F s) in
/-- there at the start, and other to something that is there -/
def Live (m : M) : Prop := 1 ≤ s m ∧ ∃ n, 1 ≤ s n ∧ F.B m n = 1
variable (F s) in
/-- `shut`: the sum of two live others is live. `same`: there are as many of each. `join`: they hang together. -/
structure Round : Prop where
  shut : ∀ u v, Live F s u → Live F s v → F.B u v = 1 → Live F s (u + v)
  same : ∀ u v, Live F s u → Live F s v → s u = s v
  join : ∀ u v, Live F s u → Live F s v → Relation.ReflTransGen (fun a b => Live F s a ∧ Live F s b ∧ F.B a b = 1) u v
theorem live_pair {m n : M} (hm : 1 ≤ s m) (hn : 1 ≤ s n) (h : F.B m n = 1) : Live F s m ∧ Live F s n :=
  ⟨⟨hm, n, hn, h⟩, hn, m, hm, by rw [F.symm]; exact h⟩
theorem Round.even (rd : Round F s) {a : M} (la : Live F s a) (m : M) : s (turn F a m) = s m := by
  rcases bit (F.B a m) with h | h
  · rw [turn_zero F h]
  · rw [turn_one F h]
    by_cases p : 1 ≤ s m
    · have l := live_pair la.1 p h
      exact rd.same _ _ (rd.shut _ _ l.2 la (by rw [F.symm]; exact h)) l.2
    · by_cases q : 1 ≤ s (m + a)
      · have b : F.B (m + a) a = 1 := by rw [F.add', F.self, add_zero, F.symm]; exact h
        have := (rd.shut _ _ (live_pair q la.1 b).1 la b).1
        rw [add_assoc, F.two, add_zero] at this; exact absurd this p
      · omega
theorem move {m m' : M} (h : F.B m m' = 1) : turn F (m + m') m = m' := by
  rw [turn_one F (by rw [F.add', F.self, F.symm, h]; decide), ← add_assoc, F.two, zero_add]
/-- turns by live meanings carry any live ordered other pair to any other one -/
theorem Round.spread (rd : Round F s) (P : M → M → Prop) (step : ∀ a, Live F s a → ∀ m n, P m n → P (turn F a m) (turn F a n)) {m n m' n' : M}
    (lm : Live F s m) (ln : Live F s n) (lm' : Live F s m') (ln' : Live F s n') (h : F.B m n = 1) (h' : F.B m' n' = 1) (p : P m n) : P m' n' := by
  have tl : ∀ {a m}, Live F s a → Live F s m → Live F s (turn F a m) := by
    intro a m la lm; rcases bit (F.B a m) with z | z
    · rw [turn_zero F z]; exact lm
    · rw [turn_one F z]; exact rd.shut _ _ lm la (by rw [F.symm]; exact z)
  have along : ∀ x, Relation.ReflTransGen (fun a b => Live F s a ∧ Live F s b ∧ F.B a b = 1) m x → ∃ k, Live F s k ∧ F.B x k = 1 ∧ P x k := by
    intro x j; induction j with
    | refl => exact ⟨n, ln, h, p⟩
    | @tail x y _ e ih =>
      obtain ⟨k, lk, k1, k2⟩ := ih
      have l := rd.shut _ _ e.1 e.2.1 e.2.2
      exact ⟨turn F (x + y) k, tl l lk, by have := turn_B F (x + y) x k; rwa [move e.2.2, k1] at this, by have := step _ l x k k2; rwa [move e.2.2] at this⟩
  have last : ∀ k, Live F s k → F.B m' k = 1 → F.B k n' = 1 → P m' k → P m' n' := by
    intro k lk k1 k2 p
    have := step (k + n') (rd.shut _ _ lk ln' k2) m' k p
    rwa [move k2, turn_zero F (by rw [F.add', F.symm k, F.symm n', k1, h']; decide)] at this
  obtain ⟨k, lk, k1, k2⟩ := along m' (rd.join _ _ lm lm')
  rcases bit (F.B k n') with z | z
  · have q := step m' lm' m' k k2
    rw [turn_zero F (F.self m'), turn_one F k1] at q
    exact last _ (rd.shut _ _ lk lm' (by rw [F.symm]; exact k1)) (by rw [F.add, F.self, k1, add_zero]) (by rw [F.add', z, h', zero_add]) q
  · exact last k lk k1 z k2
/-- if no turn at all changes the counts, the start is balanced; blank and silent things may be there in any number -/
theorem round_of_even (even : Even F s) : Round F s := by
  have eqs : ∀ {m n m' n' : M}, F.B m n = 1 → F.B m' n' = 1 → s m = s m' := fun {m n m' n'} h h' =>
    spread F (fun x _ => s m = s x) (fun a x _ p => Eq.trans p (even a x).symm) h h' rfl
  refine ⟨?_, ?_, ?_⟩
  · intro u v lu lv h
    have b : F.B (u + v) u = 1 := by rw [F.add', F.self, zero_add, F.symm]; exact h
    exact ⟨by rw [eqs b h]; exact lu.1, u, lu.1, b⟩
  · rintro u v ⟨_, n, _, h⟩ ⟨_, n', _, h'⟩; exact eqs h h'
  · rintro u v lu lv
    obtain ⟨u1, n, n1, h⟩ := lu; obtain ⟨v1, n', n1', h'⟩ := lv
    have go : ∀ w, 1 ≤ s w → F.B u w = 1 → F.B w v = 1 → Relation.ReflTransGen (fun a b => Live F s a ∧ Live F s b ∧ F.B a b = 1) u v := by
      intro w w1 a b
      have l := live_pair u1 w1 a; have l' := live_pair w1 v1 b
      exact (Relation.ReflTransGen.single ⟨l.1, l.2, a⟩).tail ⟨l'.1, l'.2, b⟩
    rcases bit (F.B u n') with a | a
    · rcases bit (F.B n v) with b | b
      · have w : F.B u (n + n') = 1 := by rw [F.add, h, a]; decide
        exact go (n + n') (by rw [eqs (by rw [F.symm]; exact w) h]; exact u1) w (by rw [F.add', b, F.symm n', h']; decide)
      · exact go n n1 h b
    · exact go n' n1' a (by rw [F.symm]; exact h')
/-- everything made means something that was there at the start -/
theorem Round.there (rd : Round F s) {R : Finset (Item M)} (r : Reach F s L R) : ∀ i ∈ R, 1 ≤ s (mean i) := by
  induction r with
  | start => intro i h; obtain ⟨m, j, h, rfl⟩ := mem_S.1 h; show 1 ≤ s m; omega
  | @act R m n p _ a hp ih =>
    intro i h; rcases Finset.mem_insert.1 h with rfl | h
    · have q := mem_und.1 hp
      have b : F.B (mean p.1) (mean p.2) = 1 := by rw [q.1.1.2, q.1.2.2]; exact a.1
      have l := live_pair (ih _ q.1.1.1) (ih _ q.1.2.1) b
      exact (rd.shut _ _ l.1 l.2 b).1
    · exact ih i h
theorem Round.live_of_und (rd : Round F s) {R : Finset (Item M)} (r : Reach F s L R) {m n : M} {p : Item M × Item M} (h : F.B m n = 1) (hp : p ∈ und R m n) :
    Live F s m ∧ Live F s n := by
  have q := mem_und.1 hp
  have a := rd.there r _ q.1.1.1; have b := rd.there r _ q.1.2.1; rw [q.1.1.2] at a; rw [q.1.2.2] at b
  exact live_pair a b h

/-! ## No law stops -/
theorem cnt_S (m : M) : cnt (S s) m = s m := by
  have si : Function.Injective (start (M := M) m) := fun a b h => by injection h
  have e : ((S s).filter fun i => mean i = m) = (Finset.range (s m)).image (start m) := by
    ext i; simp only [Finset.mem_filter, mem_S, Finset.mem_image, Finset.mem_range]; constructor
    · rintro ⟨⟨m', j, h, rfl⟩, e⟩; obtain rfl : m' = m := e; exact ⟨j, h, rfl⟩
    · rintro ⟨j, h, rfl⟩; exact ⟨⟨m, j, h, rfl⟩, rfl⟩
  unfold cnt; rw [e, Finset.card_image_of_injective _ si, Finset.card_range]
theorem cnt_pos {R : Finset (Item M)} {i : Item M} (h : i ∈ R) : 1 ≤ cnt R (mean i) := Finset.card_pos.2 ⟨i, Finset.mem_filter.2 ⟨h, rfl⟩⟩
theorem sum_ne {m n : M} (h : F.B m n = 1) : m + n ≠ m ∧ m + n ≠ n := by
  constructor
  · intro e; have : F.B m (m + n) = 1 := by rw [F.add, F.self, h, zero_add]
    rw [e, F.self] at this; exact absurd this (by decide)
  · intro e; have : F.B n (m + n) = 1 := by rw [F.add, F.self, F.symm, h, add_zero]
    rw [e, F.self] at this; exact absurd this (by decide)
/-- start things and done pairs are all different things of the meaning they make -/
theorem enough {R : Finset (Item M)} (r : Reach F s L R) {m n : M} (D : Finset (Item M × Item M))
    (hD : ∀ p ∈ D, made p.1 p.2 ∈ R ∧ mean p.1 + mean p.2 = m + n) : s (m + n) + D.card ≤ cnt R (m + n) := by
  have si : Function.Injective (start (M := M) (m + n)) := fun a b h => by injection h
  have mi : Function.Injective fun p : Item M × Item M => made p.1 p.2 := by rintro ⟨a, b⟩ ⟨c, d⟩ h; simp at h; simp [h]
  have c1 : ((Finset.range (s (m + n))).image (start (m + n))).card = s (m + n) := by rw [Finset.card_image_of_injective _ si, Finset.card_range]
  have c2 : (D.image fun p => made p.1 p.2).card = D.card := Finset.card_image_of_injective _ mi
  rw [← c1, ← c2, ← Finset.card_union_of_disjoint]
  · apply Finset.card_le_card; intro x hx
    rcases Finset.mem_union.1 hx with hx | hx
    · obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hx
      exact Finset.mem_filter.2 ⟨S_sub r (mem_S.2 ⟨_, j, Finset.mem_range.1 hj, rfl⟩), rfl⟩
    · obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hx
      exact Finset.mem_filter.2 ⟨(hD p hp).1, (hD p hp).2⟩
  · rw [Finset.disjoint_left]; intro x h1 h2
    obtain ⟨_, _, rfl⟩ := Finset.mem_image.1 h1; obtain ⟨_, _, h⟩ := Finset.mem_image.1 h2; cases h
def all (R : Finset (Item M)) (m n : M) : Finset (Item M × Item M) := (R.filter fun i => mean i = m) ×ˢ (R.filter fun i => mean i = n)
theorem mem_all {R : Finset (Item M)} {m n : M} {p : Item M × Item M} : p ∈ all R m n ↔ (p.1 ∈ R ∧ mean p.1 = m) ∧ p.2 ∈ R ∧ mean p.2 = n := by simp [all]
theorem card_all (R : Finset (Item M)) (m n : M) : (all R m n).card = cnt R m * cnt R n := Finset.card_product _ _
theorem no_law_stops (fair : Fair F L) (rd : Round F s) (E : Finset (Item M)) : ¬ StopsAt F s L E := by
  intro H
  -- the end is as balanced as the start
  have bal : ∀ a, Live F s a → ∀ m, cnt E (turn F a m) = cnt E m := by
    intro a la m
    have e := H.same _ (reach_ren fair a (rd.even la) H.reach) (stuck_ren fair a H.stuck)
    have c := congrFun (cnt_ren (F := F) a E) m; rw [e] at c; exact c.symm
  have split : ∃ R m n p, Reach F s L R ∧ Allows F L R m n ∧ p ∈ und R m n ∧ E = insert (made p.1 p.2) R := by
    have r := H.reach; have ne := H.acts
    cases r with
    | start => exact absurd rfl ne
    | @act R m n p r a hp => exact ⟨R, m, n, p, r, a, hp, rfl⟩
  obtain ⟨R, m, n, p, r, a, hp, eE⟩ := split
  have q := mem_und.1 hp
  obtain ⟨lm, ln⟩ := rd.live_of_und r a.1 hp
  have lk := rd.shut _ _ lm ln a.1
  have nm : F.B n m = 1 := by rw [F.symm]; exact a.1
  have km : F.B (m + n) m = 1 := by rw [F.add', F.self, nm, zero_add]
  have eq1 : cnt E m = cnt E n := rd.spread (fun x _ => cnt E m = cnt E x) (fun a la x _ p => Eq.trans p (bal a la x).symm) lm ln ln lm a.1 nm rfl
  have eq2 : cnt E m = cnt E (m + n) := rd.spread (fun x _ => cnt E m = cnt E x) (fun a la x _ p => Eq.trans p (bal a la x).symm) lm ln lk lm a.1 km rfl
  have pm : mean (made p.1 p.2) = m + n := by show mean p.1 + mean p.2 = _; rw [q.1.1.2, q.1.2.2]
  -- every pair of the last kind is done in the end
  have full : ∀ p ∈ all E m n, made p.1 p.2 ∈ E ∧ mean p.1 + mean p.2 = m + n := by
    rintro ⟨u, v⟩ h; obtain ⟨⟨hu, eu⟩, hv, ev⟩ := mem_all.1 h
    refine ⟨?_, by rw [eu, ev]⟩
    have old : ∀ x, x ∈ E → mean x ≠ m + n → x ∈ R := by
      intro x hx ne; rw [eE] at hx; rcases Finset.mem_insert.1 hx with rfl | hx
      · exact absurd pm ne
      · exact hx
    have uR := old u hu (by rw [eu]; exact (sum_ne a.1).1.symm); have vR := old v hv (by rw [ev]; exact (sum_ne a.1).2.symm)
    by_cases h : made u v ∈ R
    · rw [eE]; exact Finset.mem_insert_of_mem h
    · exact H.all _ (Reach.act (p := (u, v)) r a (mem_und.2 ⟨⟨⟨uR, eu⟩, vR, ev⟩, h⟩)) (Finset.mem_insert_self _ _)
  have big := enough H.reach _ full
  rw [card_all, ← eq1, ← eq2] at big
  have pos : 1 ≤ cnt E m := by have := cnt_pos (R := E) (i := p.1) (by rw [eE]; exact Finset.mem_insert_of_mem q.1.1.1); rwa [q.1.1.2] at this
  have := Nat.le_mul_of_pos_left (cnt E m) pos; have := lk.1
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
theorem never_stops (fair : Fair F L) (rd : Round F s) (N : NoneShutOut F s L) (act : Acts F s L) : ∀ R, Reach F s L R → ¬ Stuck F L R := by
  intro R r st
  obtain ⟨R0, r0, ne⟩ := act
  have all : ∀ T, Reach F s L T → T ⊆ R := fun T t c hc => holds_all N r st ⟨T, t, hc⟩
  refine no_law_stops fair rd R ⟨?_, r, st, all, ?_⟩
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
theorem nothing_is_withheld (fair : Fair F L) (rd : Round F s) (N : NoneShutOut F s L) (act : Acts F s L) (u v : Item M)
    (hu : Makeable F s L u) (hv : Makeable F s L v) (o : F.B (mean u) (mean v) = 1) : Makeable F s L (made u v) := by
  classical
  by_contra no
  have there : ∀ {c}, Makeable F s L c → 1 ≤ s (mean c) := fun ⟨R, r, h⟩ => rd.there r _ h
  obtain ⟨lu, lv⟩ := live_pair (there hu) (there hv) o
  -- a withheld pair has a withheld twin of every kind
  have twin : ∀ m n, (Live F s m ∧ Live F s n ∧ F.B m n = 1) → ∃ u v, Makeable F s L u ∧ Makeable F s L v ∧ mean u = m ∧ mean v = n ∧ ¬ Makeable F s L (made u v) := by
    rintro m n ⟨lm, ln, h⟩
    refine rd.spread (fun m n => ∃ u v, Makeable F s L u ∧ Makeable F s L v ∧ mean u = m ∧ mean v = n ∧ ¬ Makeable F s L (made u v)) ?_ lu lv lm ln o h ⟨u, v, hu, hv, rfl, rfl, no⟩
    rintro a la m n ⟨u, v, hu, hv, rfl, rfl, no⟩
    refine ⟨ren F a u, ren F a v, makeable_ren fair a (rd.even la) hu, makeable_ren fair a (rd.even la) hv, mean_ren a u, mean_ren a v, fun k => no ?_⟩
    have := makeable_ren fair a (rd.even la) k; simpa only [ren, ren_ren] using this
  haveI : Nonempty (Item M) := ⟨u⟩
  choose! U V hU hV eU eV hno using twin
  let l : List (M × M) := ((Finset.univ : Finset (M × M)).filter fun p => Live F s p.1 ∧ Live F s p.2 ∧ F.B p.1 p.2 = 1).toList
  have inl : ∀ m n, (Live F s m ∧ Live F s n ∧ F.B m n = 1) → (m, n) ∈ l := fun m n h => Finset.mem_toList.2 (Finset.mem_filter.2 ⟨Finset.mem_univ _, h⟩)
  have isl : ∀ p ∈ l, Live F s p.1 ∧ Live F s p.2 ∧ F.B p.1 p.2 = 1 := fun p h => (Finset.mem_filter.1 (Finset.mem_toList.1 h)).2
  obtain ⟨R, r, all⟩ := gather N (l.map (fun p => U p.1 p.2) ++ l.map fun p => V p.1 p.2) (by
    intro c hc; rcases List.mem_append.1 hc with h | h
    · obtain ⟨p, hp, rfl⟩ := List.mem_map.1 h; exact hU _ _ (isl p hp)
    · obtain ⟨p, hp, rfl⟩ := List.mem_map.1 h; exact hV _ _ (isl p hp))
  refine never_stops fair rd N act R r fun m n a => ?_
  rw [Finset.eq_empty_iff_forall_not_mem]; intro p hp
  obtain ⟨lm, ln⟩ := rd.live_of_und r a.1 hp
  have g : Live F s m ∧ Live F s n ∧ F.B m n = 1 := ⟨lm, ln, a.1⟩
  have uR := all (U m n) (List.mem_append.2 (Or.inl (List.mem_map.2 ⟨(m, n), inl m n g, rfl⟩)))
  have vR := all (V m n) (List.mem_append.2 (Or.inr (List.mem_map.2 ⟨(m, n), inl m n g, rfl⟩)))
  exact hno m n g ⟨_, Reach.act (p := (U m n, V m n)) r a (mem_und.2 ⟨⟨⟨uR, eU m n g⟩, vR, eV m n g⟩, fun h => hno m n g ⟨R, r, h⟩⟩), Finset.mem_insert_self _ _⟩
variable (F s) in
/-- all that can be built -/
def Good : Item M → Prop | start m i => i < s m | made u v => Good u ∧ Good v ∧ F.B (mean u) (mean v) = 1
/-- **Everything that can be built is made.** -/
theorem everything_is_made (fair : Fair F L) (rd : Round F s) (N : NoneShutOut F s L) (act : Acts F s L) : ∀ c, Good F s c → Makeable F s L c
  | start m i, h => ⟨_, Reach.start, mem_S.2 ⟨m, i, h, rfl⟩⟩
  | made u v, h => nothing_is_withheld fair rd N act u v (everything_is_made fair rd N act u h.1) (everything_is_made fair rd N act v h.2.1) h.2.2

/-! ## The premises can be met -/
/-- as many of each meaning but the blank one: that is a balanced start -/
theorem even_of_equal {k : ℕ} (h : ∀ m, m ≠ 0 → s m = k) : Even F s := by
  intro a m
  have z : F.B a 0 = 0 := by have := F.add a 0 0; rw [add_zero] at this; have g : ∀ x : ZMod 2, x = x + x → x = 0 := by decide
                             exact g _ this
  by_cases e : m = 0
  · subst e; rw [turn_zero F z]
  · rw [h m e, h]; intro t; apply e; have := congrArg (turn F a) t; rwa [turn_turn, turn_zero F z] at this
theorem later_trans {R T U : Finset (Item M)} (h : Later F L R T) (k : Later F L T U) : Later F L R U := by
  induction k with
  | refl => exact h
  | act _ a hp ih => exact Later.act ih a hp
/-- to meet the demand, it is enough that a makeable pair can always be allowed again -/
theorem demand_of (again : ∀ R, Reach F s L R → ∀ u v, u ∈ R → v ∈ R → F.B (mean u) (mean v) = 1 → Makeable F s L (made u v) →
    ∃ T, Later F L R T ∧ L (cnt T) (mean u) (mean v)) : NoneShutOut F s L := by
  have key : ∀ c, Makeable F s L c → ∀ R, Reach F s L R → ∃ T, Later F L R T ∧ c ∈ T := by
    intro c; induction c with
    | start m i => rintro ⟨Q, q, h⟩ R r; exact ⟨R, Later.refl, S_sub r (mem_S.2 ⟨m, i, (closed q).1 m i h, rfl⟩)⟩
    | made u v ihu ihv =>
      rintro ⟨Q, q, h⟩ R r
      obtain ⟨c1, c2, c3⟩ := (closed q).2 u v h
      obtain ⟨T1, l1, h1⟩ := ihu ⟨Q, q, c1⟩ R r
      obtain ⟨T2, l2, h2⟩ := ihv ⟨Q, q, c2⟩ T1 (reach_later r l1)
      obtain ⟨T, l3, a⟩ := again T2 (reach_later (reach_later r l1) l2) u v (sub_later l2 h1) h2 c3 ⟨Q, q, h⟩
      have l := later_trans (later_trans l1 l2) l3
      by_cases no : made u v ∈ T
      · exact ⟨T, l, no⟩
      · exact ⟨_, Later.act (p := (u, v)) l ⟨c3, a⟩ (mem_und.2 ⟨⟨⟨sub_later l3 (sub_later l2 h1), rfl⟩, sub_later l3 h2, rfl⟩, no⟩), Finset.mem_insert_self _ _⟩
  exact fun R r c h => key c h R r
theorem no_made (u v : Item M) : made u v ∉ S s := by intro h; obtain ⟨_, _, _, e⟩ := mem_S.1 h; cases e
theorem act_at_start {m n : M} (hm : 1 ≤ s m) (hn : 1 ≤ s n) (h : F.B m n = 1) (a : L s m n) : Makeable F s L (made (start m 0) (start n 0)) := by
  have e : cnt (S s) = s := funext cnt_S
  exact ⟨_, Reach.act (p := (start m 0, start n 0)) Reach.start ⟨h, by rw [e]; exact a⟩
    (mem_und.2 ⟨⟨⟨mem_S.2 ⟨m, 0, hm, rfl⟩, rfl⟩, mem_S.2 ⟨n, 0, hn, rfl⟩, rfl⟩, no_made _ _⟩), Finset.mem_insert_self _ _⟩
theorem acts_of {u v : Item M} (h : Makeable F s L (made u v)) : Acts F s L := by
  obtain ⟨R, r, hc⟩ := h; exact ⟨R, r, fun e => no_made u v (e ▸ hc)⟩
/-- the chain's law, "make every comparison", is fair, acts, and shuts nothing out -/
theorem chains_law_qualifies {m n : M} (h : F.B m n = 1) (hm : 1 ≤ s m) (hn : 1 ≤ s n) :
    Fair F (fun _ _ _ => True) ∧ Acts F s (fun _ _ _ => True) ∧ NoneShutOut F s fun _ _ _ => True :=
  ⟨fun _ _ _ _ _ => trivial, acts_of (act_at_start hm hn h trivial), demand_of fun R _ _ _ _ _ _ _ => ⟨R, Later.refl, trivial⟩⟩

/-! ## An uneven start: a law that withholds for ever -/
variable (F s L) in
/-- u and v are made in some run and are other, and [u, v] is made in no run -/
def Withholds : Prop := ∃ u v, Makeable F s L u ∧ Makeable F s L v ∧ F.B (mean u) (mean v) = 1 ∧ ¬ Makeable F s L (made u v)
/-- among the t most common meanings -/
def top (t : ℕ) (c : M → ℕ) (m : M) : Prop := (Finset.univ.filter fun m' => c m ≤ c m').card ≤ t
/-- the law: never begin with a top meaning and end with one that is not; and never let another meaning catch up with a top one -/
def keepTop (t : ℕ) : (M → ℕ) → M → M → Prop := fun c u v => (top t c u → top t c v) ∧ (top t c (u + v) ∨ ∀ x, top t c x → c (u + v) + 1 < c x)
theorem top_turn (t : ℕ) (c : M → ℕ) (a m : M) : top t (fun m => c (turn F a m)) m ↔ top t c (turn F a m) := by
  unfold top
  have : (Finset.univ.filter fun m' => c (turn F a m) ≤ c (turn F a m')).card = (Finset.univ.filter fun m' => c (turn F a m) ≤ c m').card := by
    refine Finset.card_nbij' (turn F a) (turn F a) ?_ ?_ ?_ ?_
    · intro x hx; have := (Finset.mem_filter.1 hx).2; exact Finset.mem_filter.2 ⟨Finset.mem_univ _, this⟩
    · intro x hx; have := (Finset.mem_filter.1 hx).2; exact Finset.mem_filter.2 ⟨Finset.mem_univ _, by rw [turn_turn]; exact this⟩
    · intro x _; exact turn_turn F a x
    · intro x _; exact turn_turn F a x
  rw [this]
theorem fair_keepTop (t : ℕ) : Fair F (keepTop t) := by
  intro a c u v h
  unfold keepTop; simp only [← turn_add, top_turn, turn_turn]
  refine ⟨h.1, h.2.imp id fun g x hx => g _ hx⟩
/-- the highest count at the start is k, at least 2, and every start thing is other to some start thing -/
structure High (F : Frame M) (s : M → ℕ) (k : ℕ) : Prop where
  le : ∀ m, s m ≤ k
  two : 2 ≤ k
  idle : ∀ m, 1 ≤ s m → ∃ n, 1 ≤ s n ∧ F.B m n = 1
def law (s : M → ℕ) (k : ℕ) : (M → ℕ) → M → M → Prop := keepTop (Finset.univ.filter fun m => s m = k).card
def Gap (s : M → ℕ) (k : ℕ) (R : Finset (Item M)) : Prop := ∀ t m, s t = k → s m ≠ k → cnt R m < cnt R t
/-- while the gap lasts, the law knows the top meanings by their counts alone -/
theorem top_iff {k : ℕ} {R : Finset (Item M)} (g : Gap s k R) (m : M) : top (Finset.univ.filter fun m => s m = k).card (cnt R) m ↔ s m = k := by
  unfold top; constructor
  · intro h; by_contra ne
    have : insert m (Finset.univ.filter fun m => s m = k) ⊆ Finset.univ.filter fun m' => cnt R m ≤ cnt R m' := by
      intro x hx; rcases Finset.mem_insert.1 hx with rfl | hx
      · exact Finset.mem_filter.2 ⟨Finset.mem_univ _, le_rfl⟩
      · exact Finset.mem_filter.2 ⟨Finset.mem_univ _, (g x m (Finset.mem_filter.1 hx).2 ne).le⟩
    have := Finset.card_le_card this
    rw [Finset.card_insert_of_not_mem (by simp [ne])] at this; omega
  · intro e; apply Finset.card_le_card; intro x hx
    refine Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩
    by_contra ne; have := g m x e ne; have := (Finset.mem_filter.1 hx).2; omega
theorem cnt_insert {R : Finset (Item M)} {m n : M} {p : Item M × Item M} (hp : p ∈ und R m n) (k : M) :
    cnt (insert (made p.1 p.2) R) k = cnt R k + if k = m + n then 1 else 0 := by
  have q := mem_und.1 hp
  have e : mean (made p.1 p.2) = m + n := by show mean p.1 + mean p.2 = _; rw [q.1.1.2, q.1.2.2]
  unfold cnt; rw [Finset.filter_insert, e]
  by_cases h : k = m + n
  · subst h; simp only [if_true]; rw [Finset.card_insert_of_not_mem]; intro h; exact q.2 (Finset.mem_filter.1 h).1
  · rw [if_neg (Ne.symm h), if_neg h]; rfl
theorem allow {k : ℕ} {R : Finset (Item M)} (g : Gap s k R) {m n : M} (h1 : s m = k → s n = k) (h2 : s (m + n) = k ∨ ∀ t, s t = k → cnt R (m + n) + 1 < cnt R t) :
    law s k (cnt R) m n :=
  ⟨fun h => (top_iff g n).2 (h1 ((top_iff g m).1 h)), h2.imp (top_iff g _).2 fun h x hx => h x ((top_iff g x).1 hx)⟩
theorem gap {k : ℕ} (le : ∀ m, s m ≤ k) {R : Finset (Item M)} (r : Reach F s (law s k) R) : Gap s k R := by
  induction r with
  | start => intro t m e ne; rw [cnt_S, cnt_S, e]; exact lt_of_le_of_ne (le m) ne
  | @act R m n p _ a hp ih =>
    intro t x e ne; rw [cnt_insert hp, cnt_insert hp]
    have := ih t x e ne
    by_cases hx : x = m + n
    · rcases a.2.2 with h | h
      · exact absurd (hx ▸ (top_iff ih _).1 h) ne
      · have := h t ((top_iff ih t).2 e); rw [if_pos hx, hx]; omega
    · rw [if_neg hx]; omega
theorem made_ne (u v : Item M) : made u v ≠ u ∧ made u v ≠ v := by
  constructor
  · intro h; have := congrArg sizeOf h; simp at this; omega
  · intro h; have := congrArg sizeOf h; simp at this
/-- a new thing brings a pair that is not yet done -/
theorem fresh {R : Finset (Item M)} (r : Reach F s L R) {z v : Item M} (hz : z ∉ R) :
    made z v ∉ insert z R ∧ made v z ∉ insert z R := by
  constructor <;> intro h <;> rcases Finset.mem_insert.1 h with h | h
  · exact (made_ne z v).1 h
  · exact hz ((closed r).2 _ _ h).1
  · exact (made_ne v z).2 h
  · exact hz ((closed r).2 _ _ h).2.1
theorem full_of {R : Finset (Item M)} {m n : M} (e : und R m n = ∅) : ∀ p ∈ all R m n, made p.1 p.2 ∈ R ∧ mean p.1 + mean p.2 = m + n := by
  intro p hp; have q := mem_all.1 hp
  refine ⟨?_, by rw [q.1.2, q.2.2]⟩
  by_contra no
  have : p ∈ und R m n := mem_und.2 ⟨q, no⟩
  rw [e] at this; exact Finset.not_mem_empty _ this
theorem und_or {R : Finset (Item M)} (m n : M) : (∃ p, p ∈ und R m n) ∨ und R m n = ∅ := by
  rcases Finset.eq_empty_or_nonempty (und R m n) with h | h
  · exact Or.inr h
  · exact Or.inl h
theorem le_later {R T : Finset (Item M)} (h : Later F L R T) (m : M) : cnt R m ≤ cnt T m := Finset.card_le_card (Finset.filter_subset_filter _ (sub_later h))
/-- one act: what it makes is one more, and nothing else changes -/
theorem act_one {R : Finset (Item M)} {m n : M} {p : Item M × Item M} (b : F.B m n = 1) (a : L (cnt R) m n) (hp : p ∈ und R m n) :
    Later F L R (insert (made p.1 p.2) R) ∧ cnt (insert (made p.1 p.2) R) (m + n) = cnt R (m + n) + 1 ∧ ∀ x, x ≠ m + n → cnt (insert (made p.1 p.2) R) x = cnt R x :=
  ⟨Later.act Later.refl ⟨b, a⟩ hp, by rw [cnt_insert hp, if_pos rfl], fun x h => by rw [cnt_insert hp, if_neg h, add_zero]⟩
section raise
variable {k : ℕ} {R : Finset (Item M)} {a b t w : M}
theorem pick {m : M} (h : 1 ≤ cnt R m) : ∃ i ∈ R, mean i = m := by
  obtain ⟨i, hi⟩ := Finset.card_pos.1 h; exact ⟨i, (Finset.mem_filter.1 hi).1, (Finset.mem_filter.1 hi).2⟩
/-- the line a, b, t with a and t top: t can be raised, and only top meanings grow -/
theorem lift_top (H : High F s k) (r : Reach F s (law s k) R) (ab : F.B a b = 1) (ht : t = a + b) (ta : s a = k) (tt : s t = k) (nw : s w ≠ k)
    (b1 : 1 ≤ cnt R b) : ∃ T, Later F (law s k) R T ∧ cnt R t + 1 ≤ cnt T t ∧ cnt T w = cnt R w := by
  have g := gap H.le r
  have ba : F.B b a = 1 := by rw [F.symm]; exact ab
  have e1 : b + a = t := by rw [ht, add_comm]
  have bt : F.B b t = 1 := by rw [ht, F.add, F.self, add_zero]; exact ba
  have e2 : b + t = a := by rw [ht, add_comm a b, ← add_assoc, F.two, zero_add]
  have wt : w ≠ t := fun h => nw (h ▸ tt); have wa : w ≠ a := fun h => nw (h ▸ ta)
  rcases und_or (R := R) b a with ⟨p, hp⟩ | f1
  · obtain ⟨l, c1, c2⟩ := act_one ba (allow g (fun _ => ta) (Or.inl (by rw [e1]; exact tt))) hp
    rw [e1] at c1 c2; exact ⟨_, l, c1.ge, c2 w wt⟩
  · rcases und_or (R := R) b t with ⟨p, hp⟩ | f2
    · obtain ⟨l, c1, c2⟩ := act_one bt (allow g (fun _ => tt) (Or.inl (by rw [e2]; exact ta))) hp
      rw [e2] at c1 c2
      have q := mem_und.1 hp
      have r' := reach_later r l
      have hz := (fresh r (z := made p.1 p.2) (v := p.1) q.2).2
      have ez : mean (made p.1 p.2) = a := by show mean p.1 + mean p.2 = a; rw [q.1.1.2, q.1.2.2, e2]
      obtain ⟨l', d1, d2⟩ := act_one (p := (p.1, made p.1 p.2)) ba (allow (gap H.le r') (fun _ => ta) (Or.inl (by rw [e1]; exact tt)))
        (mem_und.2 ⟨⟨⟨Finset.mem_insert_of_mem q.1.1.1, q.1.1.2⟩, Finset.mem_insert_self _ _, ez⟩, hz⟩)
      rw [e1] at d1 d2
      have ta' : t ≠ a := by rw [ht]; exact (sum_ne ab).1
      exact ⟨_, later_trans l l', by rw [d1, c2 t ta'], by rw [d2 w wt, c2 w wa]⟩
    · exfalso
      have h1 := enough r _ (full_of f1); have h2 := enough r _ (full_of f2)
      rw [card_all, e1, tt] at h1; rw [card_all, e2, ta] at h2
      have := H.two
      have := Nat.le_mul_of_pos_left (cnt R a) b1; have := Nat.le_mul_of_pos_left (cnt R t) b1; omega
/-- the line a, b, t with only t top, and t the least of the top ones -/
theorem lift_low (H : High F s k) (r : Reach F s (law s k) R) (ab : F.B a b = 1) (ht : t = a + b) (na : s a ≠ k) (nb : s b ≠ k) (tt : s t = k) (nw : s w ≠ k)
    (aw : a ≠ w) (_ : 1 ≤ cnt R a) (b1 : 1 ≤ cnt R b) (least : ∀ x, s x = k → cnt R t ≤ cnt R x) :
    ∃ T, Later F (law s k) R T ∧ cnt R t + 1 ≤ cnt T t ∧ cnt T w = cnt R w := by
  have g := gap H.le r
  have ba : F.B b a = 1 := by rw [F.symm]; exact ab
  have e1 : b + a = t := by rw [ht, add_comm]
  have bt : F.B b t = 1 := by rw [ht, F.add, F.self, add_zero]; exact ba
  have e2 : b + t = a := by rw [ht, add_comm a b, ← add_assoc, F.two, zero_add]
  have wt : w ≠ t := fun h => nw (h ▸ tt)
  rcases und_or (R := R) a b with ⟨p, hp⟩ | f1
  · obtain ⟨l, c1, c2⟩ := act_one ab (allow g (fun h => absurd h na) (Or.inl (by rw [← ht]; exact tt))) hp
    rw [← ht] at c1 c2; exact ⟨_, l, c1.ge, c2 w wt⟩
  rcases und_or (R := R) b a with ⟨p, hp⟩ | f2
  · obtain ⟨l, c1, c2⟩ := act_one ba (allow g (fun h => absurd h nb) (Or.inl (by rw [e1]; exact tt))) hp
    rw [e1] at c1 c2; exact ⟨_, l, c1.ge, c2 w wt⟩
  -- both orders are done, so t is more than twice as common as a, and a may be raised
  have dis : Disjoint (all R a b) (all R b a) := by
    rw [Finset.disjoint_left]; intro p h h'
    have e := (mem_all.1 h).1.2.symm.trans (mem_all.1 h').1.2
    rw [e, F.self] at ab; exact absurd ab (by decide)
  have big := enough (m := a) (n := b) r (all R a b ∪ all R b a) (by
    intro p h; rcases Finset.mem_union.1 h with h | h
    · exact full_of f1 p h
    · have := full_of f2 p h; exact ⟨this.1, by rw [this.2, add_comm]⟩)
  rw [Finset.card_union_of_disjoint dis, card_all, card_all, ← ht, tt] at big
  have two := H.two
  have m1 := Nat.le_mul_of_pos_right (cnt R a) b1; have m2 := Nat.le_mul_of_pos_left (cnt R a) b1
  have some : ∃ p, p ∈ und R b t := by
    rcases und_or (R := R) b t with h | f3
    · exact h
    · exfalso; have h := enough r _ (full_of f3); rw [card_all, e2] at h
      have := Nat.le_mul_of_pos_left (cnt R t) b1; omega
  obtain ⟨p, hp⟩ := some
  obtain ⟨l, c1, c2⟩ := act_one bt (allow g (fun h => absurd h nb) (Or.inr fun x hx => by rw [e2]; have := least x hx; omega)) hp
  rw [e2] at c1 c2
  have q := mem_und.1 hp
  have r' := reach_later r l
  have hz := (fresh r (z := made p.1 p.2) (v := p.1) q.2).2
  have ez : mean (made p.1 p.2) = a := by show mean p.1 + mean p.2 = a; rw [q.1.1.2, q.1.2.2, e2]
  obtain ⟨l', d1, d2⟩ := act_one (p := (p.1, made p.1 p.2)) ba (allow (gap H.le r') (fun h => absurd h nb) (Or.inl (by rw [e1]; exact tt)))
    (mem_und.2 ⟨⟨⟨Finset.mem_insert_of_mem q.1.1.1, q.1.1.2⟩, Finset.mem_insert_self _ _, ez⟩, hz⟩)
  rw [e1] at d1 d2
  have ta' : t ≠ a := by rw [ht]; exact (sum_ne ab).1
  exact ⟨_, later_trans l l', by rw [d1, c2 t ta'], by rw [d2 w wt, c2 w aw.symm]⟩
theorem s_le (r : Reach F s L R) (m : M) : s m ≤ cnt R m := by rw [← cnt_S (s := s) m]; exact Finset.card_le_card (Finset.filter_subset_filter _ (S_sub r))
/-- the least of the top meanings can be raised, and w stays as it is -/
theorem lift (H : High F s k) (r : Reach F s (law s k) R) (tt : s t = k) (nw : s w ≠ k) (w1 : 1 ≤ cnt R w) (least : ∀ x, s x = k → cnt R t ≤ cnt R x) :
    ∃ T, Later F (law s k) R T ∧ cnt R t + 1 ≤ cnt T t ∧ cnt T w = cnt R w := by
  have two := H.two
  obtain ⟨a, a1, h⟩ := H.idle t (by omega)
  have at' : F.B a t = 1 := by rw [F.symm]; exact h
  have ab : F.B a (a + t) = 1 := by rw [F.add, F.self, zero_add]; exact at'
  have ht : t = a + (a + t) := by rw [← add_assoc, F.two, zero_add]
  -- the third meaning of the line is there, or can be made
  have ready : ∃ R', Reach F s (law s k) R' ∧ Later F (law s k) R R' ∧ 1 ≤ cnt R' (a + t) ∧ cnt R' w = cnt R w ∧ cnt R' t = cnt R t ∧ ∀ x, s x = k → cnt R' t ≤ cnt R' x := by
    by_cases b1 : 1 ≤ cnt R (a + t)
    · exact ⟨R, r, Later.refl, b1, rfl, rfl, least⟩
    · have b0 : cnt R (a + t) = 0 := by omega
      have ne : w ≠ a + t := fun e => b1 (e ▸ w1)
      obtain ⟨u, hu, eu⟩ := pick (R := R) (m := a) (le_trans a1 (s_le r a)); obtain ⟨v, hv, ev⟩ := pick (R := R) (m := t) (by have := s_le r t; omega)
      have hp : (u, v) ∈ und R a t := mem_und.2 ⟨⟨⟨hu, eu⟩, hv, ev⟩, fun h => b1 (by have := cnt_pos h; rwa [show mean (made u v) = a + t by show mean u + mean v = _; rw [eu, ev]] at this)⟩
      obtain ⟨l, c1, c2⟩ := act_one at' (allow (gap H.le r) (fun _ => tt) (Or.inr fun x hx => by have := s_le r x; omega)) hp
      have tn : t ≠ a + t := (sum_ne at').2.symm
      refine ⟨_, reach_later r l, l, by omega, c2 w ne, c2 t tn, fun x hx => ?_⟩
      have := least x hx; have := le_later l x; rw [c2 t tn]; omega
  obtain ⟨R', r', l, b1, ew, et, least'⟩ := ready
  have fin : (∃ T, Later F (law s k) R' T ∧ cnt R' t + 1 ≤ cnt T t ∧ cnt T w = cnt R' w) → ∃ T, Later F (law s k) R T ∧ cnt R t + 1 ≤ cnt T t ∧ cnt T w = cnt R w :=
    fun ⟨T, l', h1, h2⟩ => ⟨T, later_trans l l', by rw [← et]; exact h1, by rw [h2, ew]⟩
  have a1' : 1 ≤ cnt R' a := le_trans a1 (s_le r' a)
  have ba : F.B (a + t) a = 1 := by rw [F.symm]; exact ab
  have ht' : t = (a + t) + a := by rw [add_comm]; exact ht
  by_cases ta : s a = k
  · exact fin (lift_top H r' ab ht ta tt nw b1)
  by_cases tb : s (a + t) = k
  · exact fin (lift_top H r' ba ht' tb tt nw a1')
  by_cases aw : a = w
  · exact fin (lift_low H r' ba ht' tb ta tt nw (fun e => (sum_ne at').1 (e.trans aw.symm)) b1 a1' least')
  · exact fin (lift_low H r' ab ht ta tb tt nw aw a1' b1 least')
/-- all top meanings can be raised past any number, and w stays as it is -/
theorem raise_all (H : High F s k) (nw : s w ≠ k) (d : ℕ) : ∀ (n : ℕ) (R : Finset (Item M)), Reach F s (law s k) R → 1 ≤ cnt R w →
    ((Finset.univ.filter fun m => s m = k).sum fun m => d + 1 - cnt R m) = n → ∃ T, Later F (law s k) R T ∧ (∀ t, s t = k → d < cnt T t) ∧ cnt T w = cnt R w := by
  intro n; induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro R r w1 hn
  by_cases done : ∀ t, s t = k → d < cnt R t
  · exact ⟨R, Later.refl, done, rfl⟩
  push_neg at done; obtain ⟨t0, e0, h0⟩ := done
  obtain ⟨t, ht, least⟩ := Finset.exists_min_image (Finset.univ.filter fun m => s m = k) (cnt R) ⟨t0, Finset.mem_filter.2 ⟨Finset.mem_univ _, e0⟩⟩
  have tt := (Finset.mem_filter.1 ht).2
  have least' : ∀ x, s x = k → cnt R t ≤ cnt R x := fun x hx => least x (Finset.mem_filter.2 ⟨Finset.mem_univ _, hx⟩)
  obtain ⟨R', l, h1, h2⟩ := lift H r tt nw w1 least'
  have lt : ((Finset.univ.filter fun m => s m = k).sum fun m => d + 1 - cnt R' m) < n := by
    rw [← hn]; refine Finset.sum_lt_sum (fun x _ => by have := le_later l x; omega) ⟨t, ht, by have := least' t0 e0; omega⟩
  obtain ⟨T, l', g1, g2⟩ := ih _ lt R' (reach_later r l) (by rw [h2]; exact w1) rfl
  exact ⟨T, later_trans l l', g1, by rw [g2, h2]⟩
end raise
theorem refused {k : ℕ} (le : ∀ m, s m ≤ k) {u v : Item M} (hu : s (mean u) = k) (hv : s (mean v) ≠ k) : ¬ Makeable F s (law s k) (made u v) := by
  rintro ⟨R, r, h⟩
  induction r with
  | start => exact no_made u v h
  | @act R m n p r a hp ih =>
    rcases Finset.mem_insert.1 h with h | h
    · injection h with h1 h2
      have q := mem_und.1 hp; have g := gap le r
      rw [← h1, ← h2] at q
      exact hv (by rw [q.1.2.2]; exact (top_iff g n).1 (a.2.1 ((top_iff g m).2 (by rw [← q.1.1.2]; exact hu))))
    · exact ih h
theorem law_demand {k : ℕ} (H : High F s k) : NoneShutOut F s (law s k) := by
  refine demand_of fun R r u v hu hv b mk => ?_
  have ok : s (mean u) = k → s (mean v) = k := fun h => by_contra fun h' => refused H.le h h' mk
  by_cases tw : s (mean u + mean v) = k
  · exact ⟨R, Later.refl, allow (gap H.le r) ok (Or.inl tw)⟩
  by_cases w1 : 1 ≤ cnt R (mean u + mean v)
  · obtain ⟨T, l, h1, h2⟩ := raise_all H tw (cnt R (mean u + mean v) + 1) _ R r w1 rfl
    exact ⟨T, l, allow (gap H.le (reach_later r l)) ok (Or.inr fun t ht => by rw [h2]; exact h1 t ht)⟩
  · exact ⟨R, Later.refl, allow (gap H.le r) ok (Or.inr fun t ht => by have := s_le r t; have := H.two; omega)⟩
theorem allow0 (F : Frame M) {k : ℕ} (le : ∀ m, s m ≤ k) {m n : M} (h1 : s m = k → s n = k) (h2 : s (m + n) = k ∨ s (m + n) + 1 < k) : law s k s m n := by
  have g : Gap s k (S s) := gap (F := F) le Reach.start
  have e : cnt (S s) = s := funext cnt_S
  have := allow g h1 (h2.imp id fun h t ht => by rw [cnt_S, cnt_S, ht]; exact h)
  rwa [e] at this
/-- **If some meaning is there twice or more, the whole answer for a start that hangs together.** Some fair law acts, meets the demand and
withholds a comparison for ever, exactly when the start is not both closed and equal. -/
theorem withholds_iff {k : ℕ} (H : High F s k) (one : ∃ m, s m = k)
    (join : ∀ u v, 1 ≤ s u → 1 ≤ s v → Relation.ReflTransGen (fun a b => 1 ≤ s a ∧ 1 ≤ s b ∧ F.B a b = 1) u v) :
    (∃ L, Fair F L ∧ Acts F s L ∧ NoneShutOut F s L ∧ Withholds F s L) ↔
      ¬ ((∀ u v, 1 ≤ s u → 1 ≤ s v → F.B u v = 1 → 1 ≤ s (u + v)) ∧ ∀ u v, 1 ≤ s u → 1 ≤ s v → s u = s v) := by
  have two := H.two
  constructor
  · rintro ⟨L, fair, act, N, u, v, hu, hv, o, no⟩ ⟨shut, same⟩
    have live : ∀ m, 1 ≤ s m → Live F s m := fun m h => ⟨h, H.idle m h⟩
    refine no (nothing_is_withheld fair ⟨fun u v lu lv h => live _ (shut u v lu.1 lv.1 h), fun u v lu lv => same u v lu.1 lv.1, fun u v lu lv => ?_⟩ N act u v hu hv o)
    exact Relation.ReflTransGen.mono (fun a b h => ⟨live a h.1, live b h.2.1, h.2.2⟩) (join u v lu.1 lv.1)
  · intro uneven
    have sm : ∀ {m}, 1 ≤ s m → Makeable F s (law s k) (start m 0) := fun h => ⟨_, Reach.start, mem_S.2 ⟨_, 0, h, rfl⟩⟩
    have out : ∃ t c, s t = k ∧ Makeable F s (law s k) c ∧ s (mean c) ≠ k ∧ F.B t (mean c) = 1 := by
      by_contra none; push_neg at none
      have none' : ∀ t c, s t = k → Makeable F s (law s k) c → F.B t (mean c) = 1 → s (mean c) = k := fun t c ht hc hb => by_contra fun h => none t c ht hc h hb
      obtain ⟨t0, e0⟩ := one
      have allk : ∀ m, 1 ≤ s m → s m = k := by
        intro m hm
        have j := join t0 m (by omega) hm
        induction j with
        | refl => exact e0
        | @tail x y _ e ih => exact none' x (start y 0) (ih e.1) (sm e.2.1) e.2.2
      refine uneven ⟨fun u v hu hv h => ?_, fun u v hu hv => by rw [allk u hu, allk v hv]⟩
      by_contra z
      have mk := act_at_start (L := law s k) hu hv h (allow0 F H.le (fun _ => allk v hv) (Or.inr (by omega)))
      have := none' u _ (allk u hu) mk (by show F.B u (u + v) = 1; rw [F.add, F.self, zero_add]; exact h)
      exact z (by rw [show mean (made (start u 0) (start v 0)) = u + v from rfl] at this; omega)
    obtain ⟨t, c, ht, hc, nc, b⟩ := out
    refine ⟨law s k, fair_keepTop _, ?_, law_demand H, start t 0, c, sm (by omega), hc, b, refused H.le ht nc⟩
    obtain ⟨a, a1, h⟩ := H.idle t (by omega)
    have at' : F.B a t = 1 := by rw [F.symm]; exact h
    have ab : F.B a (a + t) = 1 := by rw [F.add, F.self, zero_add]; exact at'
    have e1 : a + (a + t) = t := by rw [← add_assoc, F.two, zero_add]
    by_cases tb : s (a + t) = k
    · exact acts_of (act_at_start a1 (by omega) at' (allow0 F H.le (fun _ => ht) (Or.inl tb)))
    by_cases b1 : 1 ≤ s (a + t)
    · by_cases ta : s a = k
      · exact acts_of (act_at_start b1 a1 (by rw [F.symm]; exact ab) (allow0 F H.le (fun _ => ta) (Or.inl (by rw [add_comm, e1]; exact ht))))
      · exact acts_of (act_at_start a1 b1 ab (allow0 F H.le (fun h => absurd h ta) (Or.inl (by rw [e1]; exact ht))))
    · exact acts_of (act_at_start a1 (by omega) at' (allow0 F H.le (fun _ => ht) (Or.inr (by omega))))
end BalancedStart
#print axioms BalancedStart.no_law_stops
#print axioms BalancedStart.never_stops
#print axioms BalancedStart.everything_is_made
#print axioms BalancedStart.round_of_even
#print axioms BalancedStart.even_of_equal
#print axioms BalancedStart.chains_law_qualifies
#print axioms BalancedStart.withholds_iff
