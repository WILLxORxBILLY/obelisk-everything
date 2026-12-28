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
The idea of 5 and 8: call the most common meanings at the start the top ones. The law `keepTop` never begins with a top meaning and ends with one that
is not, and it never lets another meaning catch up. It knows the top ones by their counts alone, for ever (`top_iff`). Any other act is only put
off, because the top ones can be raised past any number while the rest waits (`raise_all`).
6. `star_withholds`: from one x and one of each of two or more y's, silent to each other, a fair law withholds [x, y] for ever and goes on.
7. `one_of_each`: from one thing each of three meanings or more, that hang together, no three or four of which add up to nothing, some fair law
   withholds a comparison for ever. The law does both orders of the pairs whose sum can not be mistaken for one of them (`Clear`), one pair at a time.
   `leaf_end`, `star_of_same`: if there is no such pair, every pair has a loose end, so the start is a star, and 6 applies.
8. `line_withholds`: if the start has a triangle (three that are other, one the sum of the two others), first raise every meaning that is on one,
   and keep those on top for ever. `hub_withholds`: if it has none, but two pairs make the same sum, raise those sums first.
9. `the_answer`: any number of pairs, any start that hangs together, with every thing other to some start thing, but one x and one y: some fair
   law acts, meets the demand and withholds a comparison for ever, exactly when the start is not both closed and equal.
   One x and one y is `NeverStops.lean`: there nothing is withheld. -/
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

/-! ## One thing of each meaning: x, and two or more others of x that are silent to each other -/
/-- the start has one x, and one of each y in Y; x is other to every y, and the y's are silent to each other; there are two y's or more -/
structure Star (F : Frame M) (s : M → ℕ) (x : M) (Y : Finset M) : Prop where
  two : 2 ≤ Y.card
  xy : ∀ y ∈ Y, F.B x y = 1
  yy : ∀ y ∈ Y, ∀ y' ∈ Y, F.B y y' = 0
  hs : ∀ m, s m = if m = x ∨ m ∈ Y then 1 else 0
section star
variable {x : M} {Y : Finset M} {R : Finset (Item M)}
/-- like a y: a sum of y's that is other to x -/
def YL (F : Frame M) (x : M) (Y : Finset M) (m : M) : Prop := m ∈ AddSubgroup.closure (Y : Set M) ∧ F.B x m = 1
/-- like x: x and a sum of y's -/
def XL (x : M) (Y : Finset M) (m : M) : Prop := m + x ∈ AddSubgroup.closure (Y : Set M)
theorem B_zero (a : M) : F.B a 0 = 0 := by
  have := F.add a 0 0; rw [add_zero] at this; have g : ∀ x : ZMod 2, x = x + x → x = 0 := by decide
  exact g _ this
theorem B_neg (a m : M) : F.B a (-m) = F.B a m := by rw [neg_eq_of_add_eq_zero_left (F.two m)]
theorem Star.flat (H : Star F s x Y) {v w : M} (hv : v ∈ AddSubgroup.closure (Y : Set M)) (hw : w ∈ AddSubgroup.closure (Y : Set M)) : F.B v w = 0 := by
  have one : ∀ y ∈ Y, ∀ w ∈ AddSubgroup.closure (Y : Set M), F.B y w = 0 := by
    intro y hy w hw
    induction hw using AddSubgroup.closure_induction with
    | mem w h => exact H.yy y hy w h
    | one => exact B_zero y
    | mul a b _ _ ha hb => rw [F.add, ha, hb, add_zero]
    | inv a _ ha => rw [B_neg, ha]
  induction hv using AddSubgroup.closure_induction with
  | mem v h => exact one v h w hw
  | one => rw [F.symm]; exact B_zero w
  | mul a b _ _ ha hb => rw [F.add', ha, hb, add_zero]
  | inv a _ ha => rw [F.symm, B_neg, F.symm, ha]
theorem back (F : Frame M) (m x : M) : m + x + x = m := by rw [add_assoc, F.two, add_zero]
theorem Star.xy' (H : Star F s x Y) {p q : M} (hp : XL x Y p) (hq : YL F x Y q) : F.B p q = 1 := by
  have := H.flat hp hq.1; rw [F.add', hq.2] at this
  have g : ∀ z : ZMod 2, z + 1 = 0 → z = 1 := by decide
  exact g _ this
theorem Star.apart (H : Star F s x Y) {p : M} (hp : XL x Y p) (hq : YL F x Y p) : False := by
  have := H.xy' hp hq; rw [F.self] at this; exact absurd this (by decide)
theorem Star.to_x {p q : M} (hp : XL x Y p) (hq : YL F x Y q) : XL x Y (q + p) := by
  have : q + p + x = q + (p + x) := by abel
  unfold XL; rw [this]; exact AddSubgroup.add_mem _ hq.1 hp
theorem Star.to_y (H : Star F s x Y) {p q : M} (hp : XL x Y p) (hq : XL x Y q) (h : F.B p q = 1) : YL F x Y (p + q) := by
  have e : p + q = (p + x) + (q + x) := by
    have : p + x + (q + x) = p + q + (x + x) := by abel
    rw [this, F.two, add_zero]
  refine ⟨by rw [e]; exact AddSubgroup.add_mem _ hp hq, ?_⟩
  have f := H.flat hp hq
  rw [F.add, F.add', F.add', F.self, h, F.symm p x] at f; rw [F.add]
  have g : ∀ a b : ZMod 2, 1 + b + (a + 0) = 0 → a + b = 1 := by decide
  exact g _ _ f
theorem Star.x_x (_ : Star F s x Y) : XL x Y x := by unfold XL; rw [F.two]; exact AddSubgroup.zero_mem _
theorem Star.y_y (H : Star F s x Y) {y : M} (h : y ∈ Y) : YL F x Y y := ⟨AddSubgroup.subset_closure h, H.xy y h⟩
theorem Star.sx (H : Star F s x Y) : s x = 1 := by rw [H.hs, if_pos (Or.inl rfl)]
theorem Star.sy (H : Star F s x Y) {y : M} (h : y ∈ Y) : s y = 1 := by rw [H.hs, if_pos (Or.inr h)]
theorem Star.start_kind (H : Star F s x Y) {m : M} (h : 1 ≤ s m) : m = x ∨ m ∈ Y := by
  by_contra no; rw [H.hs, if_neg no] at h; omega
/-- everything made is like x or like a y -/
theorem Star.kinds (H : Star F s x Y) (r : Reach F s L R) : ∀ i ∈ R, XL x Y (mean i) ∨ YL F x Y (mean i) := by
  induction r with
  | start =>
    intro i h; obtain ⟨m, j, h, rfl⟩ := mem_S.1 h
    rcases H.start_kind (m := m) (by omega) with rfl | h
    · exact Or.inl H.x_x
    · exact Or.inr (H.y_y h)
  | @act R m n p _ a hp ih =>
    intro i h; rcases Finset.mem_insert.1 h with rfl | h
    · have q := mem_und.1 hp
      have b : F.B (mean p.1) (mean p.2) = 1 := by rw [q.1.1.2, q.1.2.2]; exact a.1
      show XL x Y (mean p.1 + mean p.2) ∨ YL F x Y (mean p.1 + mean p.2)
      rcases ih _ q.1.1.1 with h1 | h1 <;> rcases ih _ q.1.2.1 with h2 | h2
      · exact Or.inr (H.to_y h1 h2 b)
      · exact Or.inl (by rw [add_comm]; exact Star.to_x h1 h2)
      · exact Or.inl (Star.to_x h2 h1)
      · exact absurd (H.flat h1.1 h2.1) (by rw [b]; decide)
    · exact ih i h

/-- how many present meanings are other to m -/
def deg (F : Frame M) (c : M → ℕ) (m : M) : ℕ := (Finset.univ.filter fun n => 1 ≤ c n ∧ F.B m n = 1).card
def Most (c : M → ℕ) (t : M) : Prop := ∀ m, c m ≤ c t
def Low (c : M → ℕ) : Prop := ∀ m, c m ≤ 1
def Line (F : Frame M) (c : M → ℕ) : Prop := ∃ p q, 1 ≤ c p ∧ 1 ≤ c q ∧ F.B p q = 1 ∧ 1 ≤ c (p + q)
/-- the law. While nothing is there twice: begin with the meaning that has fewer others; then compare two with as many others, if their sum is
there. After that the most common meanings are like y: never begin with one that is other to them and end with one that is not, and never let a
meaning that is other to them catch up. -/
def starLaw (F : Frame M) : (M → ℕ) → M → M → Prop := fun c u v =>
  (Low c ∧ ((c (u + v) = 0 ∧ ¬ Line F c ∧ deg F c u < deg F c v) ∨ (1 ≤ c (u + v) ∧ deg F c u = deg F c v))) ∨
  (¬ Low c ∧ ∀ t, Most c t → ¬ (F.B u t = 1 ∧ F.B v t = 0) ∧ (F.B (u + v) t = 0 ∨ c (u + v) + 1 < c t))
theorem deg_turn (c : M → ℕ) (a m : M) : deg F (fun m => c (turn F a m)) (turn F a m) = deg F c m := by
  unfold deg
  refine Finset.card_nbij' (turn F a) (turn F a) ?_ ?_ ?_ ?_
  · intro n hn; have := (Finset.mem_filter.1 hn).2; refine Finset.mem_filter.2 ⟨Finset.mem_univ _, this.1, ?_⟩
    have h := turn_B F a m (turn F a n); rw [turn_turn] at h; rw [← h]; exact this.2
  · intro n hn; have := (Finset.mem_filter.1 hn).2; exact Finset.mem_filter.2 ⟨Finset.mem_univ _, by show 1 ≤ c (turn F a (turn F a n)); rw [turn_turn]; exact this.1, by rw [turn_B]; exact this.2⟩
  · intro n _; exact turn_turn F a n
  · intro n _; exact turn_turn F a n
theorem fair_starLaw : Fair F (starLaw F) := by
  intro a c u v h
  have low : Low (fun m => c (turn F a m)) ↔ Low c := ⟨fun h m => by have := h (turn F a m); simpa only [turn_turn] using this, fun h m => h _⟩
  have line : Line F (fun m => c (turn F a m)) → Line F c := by
    rintro ⟨p, q, h1, h2, h3, h4⟩; exact ⟨turn F a p, turn F a q, h1, h2, by rw [turn_B]; exact h3, by rw [← turn_add]; exact h4⟩
  unfold starLaw; rw [low, deg_turn, deg_turn, ← turn_add]; simp only [turn_turn]
  rcases h with ⟨l, h⟩ | ⟨l, h⟩
  · exact Or.inl ⟨l, h.imp (fun g => ⟨g.1, fun k => g.2.1 (line k), g.2.2⟩) id⟩
  · refine Or.inr ⟨l, fun t ht => ?_⟩
    have ht' : Most c (turn F a t) := fun m => by have := ht (turn F a m); simpa only [turn_turn] using this
    have := h _ ht'
    have e : ∀ u, F.B (turn F a u) t = F.B u (turn F a t) := fun u => by have := turn_B F a u (turn F a t); rwa [turn_turn] at this
    rw [e, e, e]; exact this

/-! ### The two first acts -/
theorem Star.new (H : Star F s x Y) {y : M} (hy : y ∈ Y) : s (y + x) = 0 := by
  have h : XL x Y (y + x) := Star.to_x H.x_x (H.y_y hy)
  rw [H.hs, if_neg]; rintro (e | e)
  · have : y = 0 := by have e' : y + x + x = x + x := by rw [e]
                       rwa [back F, F.two] at e'
    have b := H.xy y hy; rw [this, B_zero] at b; exact absurd b (by decide)
  · exact H.apart h (H.y_y e)
theorem Star.deg_y (H : Star F s x Y) {y : M} (hy : y ∈ Y) : deg F s y = 1 := by
  have : (Finset.univ.filter fun n => 1 ≤ s n ∧ F.B y n = 1) = {x} := by
    ext n; rw [Finset.mem_filter, Finset.mem_singleton]; constructor
    · rintro ⟨_, h1, h2⟩; rcases H.start_kind h1 with h | h
      · exact h
      · rw [H.yy y hy n h] at h2; exact absurd h2 (by decide)
    · rintro rfl; exact ⟨Finset.mem_univ _, by rw [H.sx], by rw [F.symm]; exact H.xy y hy⟩
  unfold deg; rw [this, Finset.card_singleton]
theorem Star.deg_x (H : Star F s x Y) : 2 ≤ deg F s x := by
  refine le_trans H.two (Finset.card_le_card fun y hy => Finset.mem_filter.2 ⟨Finset.mem_univ _, by rw [H.sy hy], H.xy y hy⟩)
theorem Star.low (H : Star F s x Y) : Low s := fun m => by rw [H.hs]; split_ifs <;> omega
theorem Star.no_line (H : Star F s x Y) : ¬ Line F s := by
  rintro ⟨p, q, h1, h2, h3, h4⟩
  rcases H.start_kind h1 with rfl | h1 <;> rcases H.start_kind h2 with rfl | h2
  · rw [F.self] at h3; exact absurd h3 (by decide)
  · rw [add_comm, H.new h2] at h4; omega
  · rw [H.new h1] at h4; omega
  · rw [H.yy p h1 q h2] at h3; exact absurd h3 (by decide)
/-- the counts after the first act -/
def after (s : M → ℕ) (w : M) : M → ℕ := fun m => s m + if m = w then 1 else 0
theorem Star.after_kind (H : Star F s x Y) {y m : M} (h : 1 ≤ after s (y + x) m) : (m = x ∨ m = y + x) ∨ m ∈ Y := by
  unfold after at h; by_cases e : m = y + x
  · exact Or.inl (Or.inr e)
  · rw [if_neg e] at h; rcases H.start_kind (m := m) (by omega) with h | h
    · exact Or.inl (Or.inl h)
    · exact Or.inr h
theorem Star.after_low (H : Star F s x Y) {y : M} (hy : y ∈ Y) : Low (after s (y + x)) := fun m => by
  unfold after; split_ifs with e
  · rw [e, H.new hy]
  · exact H.low m
theorem Star.xw (H : Star F s x Y) {y : M} (hy : y ∈ Y) : F.B x (y + x) = 1 := by rw [F.add, F.self, add_zero]; exact H.xy y hy
theorem Star.wy (H : Star F s x Y) {y y' : M} (hy : y ∈ Y) (hy' : y' ∈ Y) : F.B (y + x) y' = 1 := H.xy' (Star.to_x H.x_x (H.y_y hy)) (H.y_y hy')
theorem Star.after_deg (H : Star F s x Y) {y : M} (hy : y ∈ Y) :
    deg F (after s (y + x)) x = Y.card + 1 ∧ deg F (after s (y + x)) (y + x) = Y.card + 1 ∧ ∀ y' ∈ Y, deg F (after s (y + x)) y' = 2 := by
  have ax : 1 ≤ after s (y + x) x := by unfold after; rw [H.sx]; omega
  have aw : 1 ≤ after s (y + x) (y + x) := by unfold after; rw [if_pos rfl]; omega
  have ay : ∀ y' ∈ Y, 1 ≤ after s (y + x) y' := fun y' h => by unfold after; rw [H.sy h]; omega
  have nw : y + x ∉ Y := fun h => H.apart (Star.to_x H.x_x (H.y_y hy)) (H.y_y h)
  have nx : x ∉ Y := fun h => H.apart H.x_x (H.y_y h)
  have ne : x ≠ y + x := fun e => by have := H.new hy; rw [← e, H.sx] at this; omega
  refine ⟨?_, ?_, ?_⟩
  · have : (Finset.univ.filter fun n => 1 ≤ after s (y + x) n ∧ F.B x n = 1) = insert (y + x) Y := by
      ext n; rw [Finset.mem_filter, Finset.mem_insert]; constructor
      · rintro ⟨_, h1, h2⟩; rcases H.after_kind h1 with (rfl | h) | h
        · rw [F.self] at h2; exact absurd h2 (by decide)
        · exact Or.inl h
        · exact Or.inr h
      · rintro (rfl | h)
        · exact ⟨Finset.mem_univ _, aw, H.xw hy⟩
        · exact ⟨Finset.mem_univ _, ay n h, H.xy n h⟩
    unfold deg; rw [this, Finset.card_insert_of_not_mem nw]
  · have : (Finset.univ.filter fun n => 1 ≤ after s (y + x) n ∧ F.B (y + x) n = 1) = insert x Y := by
      ext n; rw [Finset.mem_filter, Finset.mem_insert]; constructor
      · rintro ⟨_, h1, h2⟩; rcases H.after_kind h1 with (h | rfl) | h
        · exact Or.inl h
        · rw [F.self] at h2; exact absurd h2 (by decide)
        · exact Or.inr h
      · rintro (rfl | h)
        · exact ⟨Finset.mem_univ _, ax, by rw [F.symm]; exact H.xw hy⟩
        · exact ⟨Finset.mem_univ _, ay n h, H.wy hy h⟩
    unfold deg; rw [this, Finset.card_insert_of_not_mem nx]
  · intro y' hy'
    have : (Finset.univ.filter fun n => 1 ≤ after s (y + x) n ∧ F.B y' n = 1) = {x, y + x} := by
      ext n; rw [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]; constructor
      · rintro ⟨_, h1, h2⟩; rcases H.after_kind h1 with h | h
        · exact h
        · rw [H.yy y' hy' n h] at h2; exact absurd h2 (by decide)
      · rintro (rfl | rfl)
        · exact ⟨Finset.mem_univ _, ax, by rw [F.symm]; exact H.xy y' hy'⟩
        · exact ⟨Finset.mem_univ _, aw, by rw [F.symm]; exact H.wy hy hy'⟩
    unfold deg; rw [this, Finset.card_pair ne]
/-- after two acts: some meaning like y is there twice or more, and it is ahead of every meaning like x -/
def Ahead (F : Frame M) (x : M) (Y : Finset M) (R : Finset (Item M)) : Prop := ∃ t, YL F x Y t ∧ 2 ≤ cnt R t ∧ ∀ m, XL x Y m → cnt R m < cnt R t
theorem Ahead.most (H : Star F s x Y) (r : Reach F s L R) (h : Ahead F x Y R) {t : M} (ht : Most (cnt R) t) :
    YL F x Y t ∧ 2 ≤ cnt R t ∧ ∀ m, XL x Y m → cnt R m < cnt R t := by
  obtain ⟨t0, _, h2, h3⟩ := h
  have := ht t0
  obtain ⟨i, hi, e⟩ := pick (R := R) (m := t) (by omega)
  refine ⟨?_, by omega, fun m hm => by have := h3 m hm; omega⟩
  rcases H.kinds r i hi with k | k
  · rw [e] at k; have := h3 t k; omega
  · rw [e] at k; exact k
theorem Ahead.not_low (h : Ahead F x Y R) : ¬ Low (cnt R) := by obtain ⟨t, _, h2, _⟩ := h; intro l; have := l t; omega
theorem most_exists (c : M → ℕ) : ∃ t, Most c t := by
  obtain ⟨t, _, h⟩ := Finset.exists_max_image Finset.univ c ⟨0, Finset.mem_univ _⟩; exact ⟨t, fun m => h m (Finset.mem_univ _)⟩
variable (F s x Y) in
/-- the record after the first act -/
def One (R : Finset (Item M)) : Prop := ∃ y ∈ Y, Reach F s (starLaw F) R ∧ cnt R = after s (y + x)
theorem Star.x_first_no (H : Star F s x Y) (r : Reach F s (starLaw F) R) (ph : R = S s ∨ One F s x Y R ∨ Ahead F x Y R) {m n : M} {p : Item M × Item M}
    (a : Allows F (starLaw F) R m n) (hp : p ∈ und R m n) (hm : XL x Y m) (hn : YL F x Y n) : False := by
  have q := mem_und.1 hp
  have pm : 1 ≤ cnt R m := by have := cnt_pos q.1.1.1; rwa [q.1.1.2] at this
  have pn : 1 ≤ cnt R n := by have := cnt_pos q.1.2.1; rwa [q.1.2.2] at this
  rcases ph with rfl | ⟨y, hy, _, e⟩ | g
  · have e : cnt (S s) = s := funext cnt_S
    have al := a.2; rw [e] at al pm pn
    have mx : m = x := (H.start_kind pm).resolve_right fun h => H.apart hm (H.y_y h)
    have ny : n ∈ Y := (H.start_kind pn).resolve_left fun h => H.apart (h ▸ H.x_x) hn
    subst mx
    rcases al with ⟨_, ⟨_, _, h⟩ | ⟨h, _⟩⟩ | ⟨h, _⟩
    · have := H.deg_x; rw [H.deg_y ny] at h; omega
    · rw [add_comm, H.new ny] at h; omega
    · exact h H.low
  · have al := a.2; rw [e] at al pm pn
    have ny : n ∈ Y := (H.after_kind pn).resolve_left (by
      rintro (h | h)
      · exact H.apart (h ▸ H.x_x) hn
      · exact H.apart (h ▸ Star.to_x H.x_x (H.y_y hy)) hn)
    have dm : deg F (after s (y + x)) m = Y.card + 1 := by
      rcases H.after_kind pm with (h | h) | h
      · rw [h]; exact (H.after_deg hy).1
      · rw [h]; exact (H.after_deg hy).2.1
      · exact absurd (H.y_y h) fun h => H.apart hm h
    have dn := (H.after_deg hy).2.2 n ny
    have two := H.two
    rcases al with ⟨_, ⟨_, h, _⟩ | ⟨_, h⟩⟩ | ⟨h, _⟩
    · refine h ⟨y, x, ?_, ?_, by rw [F.symm]; exact H.xy y hy, ?_⟩
      · unfold after; rw [H.sy hy]; omega
      · unfold after; rw [H.sx]; omega
      · unfold after; rw [if_pos rfl]; omega
    · rw [dm, dn] at h; omega
    · exact h (H.after_low hy)
  · obtain ⟨t, ht⟩ := most_exists (cnt R)
    have k := g.most H r ht
    rcases a.2 with ⟨h, _⟩ | ⟨_, h⟩
    · exact g.not_low h
    · exact (h t ht).1 ⟨H.xy' hm k.1, H.flat hn.1 k.1.1⟩
theorem Star.phase (H : Star F s x Y) (r : Reach F s (starLaw F) R) : R = S s ∨ One F s x Y R ∨ Ahead F x Y R := by
  induction r with
  | start => exact Or.inl rfl
  | @act R m n p r a hp ih =>
    have q := mem_und.1 hp
    have pm : 1 ≤ cnt R m := by have := cnt_pos q.1.1.1; rwa [q.1.1.2] at this
    have pn : 1 ≤ cnt R n := by have := cnt_pos q.1.2.1; rwa [q.1.2.2] at this
    have km : XL x Y m ∨ YL F x Y m := by have := H.kinds r _ q.1.1.1; rwa [q.1.1.2] at this
    have kn : XL x Y n ∨ YL F x Y n := by have := H.kinds r _ q.1.2.1; rwa [q.1.2.2] at this
    have no := H.x_first_no r ih a hp
    have r' := Reach.act r a hp
    have ci := cnt_insert hp
    rcases ih with rfl | ⟨y, hy, _, e⟩ | g
    · have e : cnt (S s) = s := funext cnt_S
      have b := a.1; rw [e] at pm pn ci
      -- the first act is some y with x
      have : m ∈ Y ∧ n = x := by
        rcases H.start_kind pm with h1 | h1 <;> rcases H.start_kind pn with h2 | h2
        · rw [h1, h2, F.self] at b; exact absurd b (by decide)
        · exact (no (h1 ▸ H.x_x) (H.y_y h2)).elim
        · exact ⟨h1, h2⟩
        · rw [H.yy m h1 n h2] at b; exact absurd b (by decide)
      obtain ⟨hm, rfl⟩ := this
      exact Or.inr (Or.inl ⟨m, hm, r', funext ci⟩)
    · right; right
      have b := a.1; have al := a.2; rw [e] at pm pn al ci
      have two := H.two; have d := H.after_deg hy
      have eq : 1 ≤ after s (y + x) (m + n) ∧ deg F (after s (y + x)) m = deg F (after s (y + x)) n := by
        rcases al with ⟨_, ⟨_, h, _⟩ | h⟩ | ⟨h, _⟩
        · refine absurd ⟨y, x, ?_, ?_, by rw [F.symm]; exact H.xy y hy, ?_⟩ h
          · unfold after; rw [H.sy hy]; omega
          · unfold after; rw [H.sx]; omega
          · unfold after; rw [if_pos rfl]; omega
        · exact h
        · exact absurd (H.after_low hy) h
      -- the second act is x with y + x, or y + x with x
      have sum : m + n = y := by
        rcases H.after_kind pm with (h1 | h1) | h1 <;> rcases H.after_kind pn with (h2 | h2) | h2
        · rw [h1, h2, F.self] at b; exact absurd b (by decide)
        · rw [h1, h2, add_comm]; exact back F y x
        · have := eq.2; rw [h1, d.1, d.2.2 n h2] at this; omega
        · rw [h1, h2]; exact back F y x
        · rw [h1, h2, F.self] at b; exact absurd b (by decide)
        · have := eq.2; rw [h1, d.2.1, d.2.2 n h2] at this; omega
        · have := eq.2; rw [h2, d.1, d.2.2 m h1] at this; omega
        · have := eq.2; rw [h2, d.2.1, d.2.2 m h1] at this; omega
        · rw [H.yy m h1 n h2] at b; exact absurd b (by decide)
      refine ⟨y, H.y_y hy, ?_, fun k hk => ?_⟩
      · rw [ci, if_pos sum.symm]; unfold after; rw [H.sy hy]; omega
      · have ne : k ≠ m + n := fun h => H.apart hk (by rw [h, sum]; exact H.y_y hy)
        rw [ci, ci, if_neg ne, if_pos sum.symm]
        have := H.after_low hy k; unfold after at this ⊢; rw [H.sy hy]; omega
    · right; right
      obtain ⟨t, ht⟩ := most_exists (cnt R)
      obtain ⟨t1, t2, t3⟩ := g.most H r ht
      have al := (a.2.resolve_left fun h => g.not_low h.1).2 t ht
      refine ⟨t, t1, by rw [ci]; omega, fun k hk => ?_⟩
      rw [ci, ci]; have := t3 k hk
      by_cases h : k = m + n
      · have b1 : F.B (m + n) t = 1 := H.xy' (h ▸ hk) t1
        have := al.2.resolve_left (by rw [b1]; decide)
        rw [if_pos h, h]; omega
      · rw [if_neg h]; omega
theorem Star.ahead_later (H : Star F s x Y) (r : Reach F s (starLaw F) R) (g : Ahead F x Y R) {T : Finset (Item M)} (l : Later F (starLaw F) R T) : Ahead F x Y T := by
  rcases H.phase (reach_later r l) with rfl | ⟨y, hy, _, e⟩ | h
  · obtain ⟨t, _, h2, _⟩ := g; have := le_later l t; rw [cnt_S] at this; have := H.low t; omega
  · obtain ⟨t, _, h2, _⟩ := g; have := le_later l t; rw [e] at this; have := H.after_low hy t; omega
  · exact h
/-- from any record, the law can get some meaning like y ahead -/
theorem Star.to_ahead (H : Star F s x Y) (r : Reach F s (starLaw F) R) : ∃ T, Later F (starLaw F) R T ∧ Ahead F x Y T := by
  obtain ⟨y0, h0⟩ : ∃ y, y ∈ Y := Finset.card_pos.1 (by have := H.two; omega)
  have second : ∀ {R}, Reach F s (starLaw F) R → One F s x Y R → ∃ T, Later F (starLaw F) R T ∧ Ahead F x Y T := by
    rintro R r ⟨y, hy, _, e⟩
    have d := H.after_deg hy
    have ax : 1 ≤ cnt R x := by rw [e]; unfold after; rw [H.sx]; omega
    have aw : 1 ≤ cnt R (y + x) := by rw [e]; unfold after; rw [if_pos rfl]; omega
    obtain ⟨u, hu, eu⟩ := pick ax; obtain ⟨v, hv, ev⟩ := pick aw
    have sum : x + (y + x) = y := by rw [add_comm]; exact back F y x
    have al : Allows F (starLaw F) R x (y + x) := ⟨H.xw hy, by
      rw [e]; exact Or.inl ⟨H.after_low hy, Or.inr ⟨by rw [sum]; unfold after; rw [H.sy hy]; omega, by rw [d.1, d.2.1]⟩⟩⟩
    -- the pair is not done yet: a thing made from v would be there with v before it, but only one act was done
    have no : made u v ∉ R := by
      intro h
      have c1 : cnt R y = 1 := by
        have : y ≠ y + x := fun h => by have := H.new hy; rw [← h, H.sy hy] at this; omega
        rw [e]; unfold after; rw [H.sy hy, if_neg this]
      have st : start y 0 ∈ R := S_sub r (mem_S.2 ⟨y, 0, by rw [H.sy hy]; omega, rfl⟩)
      have mk : mean (made u v) = y := by show mean u + mean v = y; rw [eu, ev, sum]
      have two : ({start y 0, made u v} : Finset (Item M)).card ≤ cnt R y := Finset.card_le_card (by
        intro i hi; rcases Finset.mem_insert.1 hi with rfl | hi
        · exact Finset.mem_filter.2 ⟨st, rfl⟩
        · rw [Finset.mem_singleton.1 hi]; exact Finset.mem_filter.2 ⟨h, mk⟩)
      rw [Finset.card_pair (by intro h; cases h), c1] at two; omega
    have hp : (u, v) ∈ und R x (y + x) := mem_und.2 ⟨⟨⟨hu, eu⟩, hv, ev⟩, no⟩
    refine ⟨_, Later.act Later.refl al hp, y, H.y_y hy, ?_, fun k hk => ?_⟩
    · rw [cnt_insert hp, sum, if_pos rfl, e]; unfold after; rw [H.sy hy]; omega
    · have ne : k ≠ y := fun h => H.apart hk (h ▸ H.y_y hy)
      rw [cnt_insert hp, cnt_insert hp, sum, if_neg ne, if_pos rfl, e]
      have := H.after_low hy k; unfold after at this ⊢; rw [H.sy hy]; omega
  rcases H.phase r with rfl | o | g
  · have e : cnt (S s) = s := funext cnt_S
    have al : Allows F (starLaw F) (S s) y0 x := ⟨by rw [F.symm]; exact H.xy y0 h0, by
      rw [e]; exact Or.inl ⟨H.low, Or.inl ⟨H.new h0, H.no_line, by rw [H.deg_y h0]; have := H.deg_x; omega⟩⟩⟩
    have hp : (start y0 0, start x 0) ∈ und (S s) y0 x := mem_und.2 ⟨⟨⟨mem_S.2 ⟨y0, 0, by rw [H.sy h0]; omega, rfl⟩, rfl⟩, mem_S.2 ⟨x, 0, by rw [H.sx]; omega, rfl⟩, rfl⟩, no_made _ _⟩
    have r' := Reach.act r al hp
    obtain ⟨T, l, g⟩ := second r' ⟨y0, h0, r', funext fun k => by rw [cnt_insert hp, e]; rfl⟩
    exact ⟨T, later_trans (Later.act Later.refl al hp) l, g⟩
  · exact second r o
  · exact ⟨R, Later.refl, g⟩

/-! ### The y's can be raised past any number -/
theorem Star.ok (H : Star F s x Y) (r : Reach F s (starLaw F) R) (g : Ahead F x Y R) {u v : M} (h1 : XL x Y v)
    (h2 : YL F x Y (u + v) ∨ ∀ t, Most (cnt R) t → cnt R (u + v) + 1 < cnt R t) : starLaw F (cnt R) u v :=
  Or.inr ⟨g.not_low, fun t ht => by
    have k := g.most H r ht
    exact ⟨fun h => by have := H.xy' h1 k.1; rw [h.2] at this; exact absurd this (by decide), h2.imp (fun h => H.flat h.1 k.1.1) fun h => h t ht⟩⟩
theorem Star.lift (H : Star F s x Y) (r : Reach F s (starLaw F) R) (g : Ahead F x Y R) {y w : M} (hy : y ∈ Y) (hw : XL x Y w) (w1 : 1 ≤ cnt R w) :
    ∃ T, Later F (starLaw F) R T ∧ cnt R y + 1 ≤ cnt T y ∧ cnt T w = cnt R w := by
  have ky := H.y_y hy
  have kq : XL x Y (y + x) := Star.to_x H.x_x ky
  have yx : F.B y x = 1 := by rw [F.symm]; exact H.xy y hy
  have wy : w ≠ y := fun h => H.apart hw (h ▸ ky)
  -- y + x is there, or can be made
  have ready : ∃ R', Reach F s (starLaw F) R' ∧ Later F (starLaw F) R R' ∧ Ahead F x Y R' ∧ 1 ≤ cnt R' (y + x) ∧ cnt R' w = cnt R w ∧ cnt R' y = cnt R y := by
    by_cases b1 : 1 ≤ cnt R (y + x)
    · exact ⟨R, r, Later.refl, g, b1, rfl, rfl⟩
    · obtain ⟨u, hu, eu⟩ := pick (R := R) (m := y) (by have := s_le r y; rw [H.sy hy] at this; exact this)
      obtain ⟨v, hv, ev⟩ := pick (R := R) (m := x) (by have := s_le r x; rw [H.sx] at this; exact this)
      have hp : (u, v) ∈ und R y x := mem_und.2 ⟨⟨⟨hu, eu⟩, hv, ev⟩, fun h => b1 (by have := cnt_pos h; rwa [show mean (made u v) = y + x by show mean u + mean v = _; rw [eu, ev]] at this)⟩
      obtain ⟨l, c1, c2⟩ := act_one yx (H.ok r g H.x_x (Or.inr fun t ht => by have := (g.most H r ht).2.1; omega)) hp
      exact ⟨_, reach_later r l, l, H.ahead_later r g l, by omega, c2 w fun h => b1 (h ▸ w1), c2 y (sum_ne yx).1.symm⟩
  obtain ⟨R', r', l, g', b1, ew, ey⟩ := ready
  have fin : (∃ T, Later F (starLaw F) R' T ∧ cnt R' y + 1 ≤ cnt T y ∧ cnt T w = cnt R' w) → ∃ T, Later F (starLaw F) R T ∧ cnt R y + 1 ≤ cnt T y ∧ cnt T w = cnt R w :=
    fun ⟨T, l', h1, h2⟩ => ⟨T, later_trans l l', by rw [← ey]; exact h1, by rw [h2, ew]⟩
  -- a and b are x and y + x, with a not w
  have core : ∀ a b, XL x Y a → XL x Y b → F.B a b = 1 → a + b = y → a ≠ w → 1 ≤ cnt R' a → 1 ≤ cnt R' b → ∃ T, Later F (starLaw F) R' T ∧ cnt R' y + 1 ≤ cnt T y ∧ cnt T w = cnt R' w := by
    intro a b ka kb ab e aw a1 b1
    have ba : F.B b a = 1 := by rw [F.symm]; exact ab
    have e1 : b + a = y := by rw [add_comm]; exact e
    have yb : F.B y b = 1 := by rw [F.symm]; exact H.xy' kb ky
    have e2 : y + b = a := by rw [← e]; exact back F a b
    rcases und_or (R := R') a b with ⟨p, hp⟩ | f1
    · obtain ⟨l, c1, c2⟩ := act_one ab (H.ok r' g' kb (Or.inl (by rw [e]; exact ky))) hp
      rw [e] at c1 c2; exact ⟨_, l, c1.ge, c2 w wy⟩
    rcases und_or (R := R') b a with ⟨p, hp⟩ | f2
    · obtain ⟨l, c1, c2⟩ := act_one ba (H.ok r' g' ka (Or.inl (by rw [e1]; exact ky))) hp
      rw [e1] at c1 c2; exact ⟨_, l, c1.ge, c2 w wy⟩
    have dis : Disjoint (all R' a b) (all R' b a) := by
      rw [Finset.disjoint_left]; intro p h h'
      have e := (mem_all.1 h).1.2.symm.trans (mem_all.1 h').1.2
      rw [e, F.self] at ab; exact absurd ab (by decide)
    have big := enough (m := a) (n := b) r' (all R' a b ∪ all R' b a) (by
      intro p h; rcases Finset.mem_union.1 h with h | h
      · exact full_of f1 p h
      · have := full_of f2 p h; exact ⟨this.1, by rw [this.2, add_comm]⟩)
    rw [Finset.card_union_of_disjoint dis, card_all, card_all, e, H.sy hy] at big
    have m1 := Nat.le_mul_of_pos_right (cnt R' a) b1; have m2 := Nat.le_mul_of_pos_left (cnt R' a) b1
    have some : ∃ p, p ∈ und R' y b := by
      rcases und_or (R := R') y b with h | f3
      · exact h
      · exfalso; have h := enough r' _ (full_of f3); rw [card_all, e2] at h
        have := Nat.le_mul_of_pos_right (cnt R' y) b1; omega
    obtain ⟨p, hp⟩ := some
    obtain ⟨l, c1, c2⟩ := act_one yb (H.ok r' g' kb (Or.inr fun t ht => by rw [e2]; have := ht y; omega)) hp
    rw [e2] at c1 c2
    have q := mem_und.1 hp
    have r2 := reach_later r' l
    have hz := (fresh r' (z := made p.1 p.2) (v := p.2) q.2).2
    have ez : mean (made p.1 p.2) = a := by show mean p.1 + mean p.2 = a; rw [q.1.1.2, q.1.2.2, e2]
    obtain ⟨l', d1, d2⟩ := act_one (p := (p.2, made p.1 p.2)) ba (H.ok r2 (H.ahead_later r' g' l) ka (Or.inl (by rw [e1]; exact ky)))
      (mem_und.2 ⟨⟨⟨Finset.mem_insert_of_mem q.1.2.1, q.1.2.2⟩, Finset.mem_insert_self _ _, ez⟩, hz⟩)
    rw [e1] at d1 d2
    have ya : y ≠ a := fun h => H.apart ka (h ▸ ky)
    exact ⟨_, later_trans l l', by rw [d1, c2 y ya], by rw [d2 w wy, c2 w aw.symm]⟩
  have x1 : 1 ≤ cnt R' x := by have := s_le r' x; rwa [H.sx] at this
  have sum : x + (y + x) = y := by rw [add_comm]; exact back F y x
  by_cases h : x = w
  · exact fin (core (y + x) x kq H.x_x (by rw [F.symm]; exact H.xw hy) (back F y x) (fun e => by
      have := H.new hy; rw [e, ← h, H.sx] at this; omega) b1 x1)
  · exact fin (core x (y + x) H.x_x kq (H.xw hy) sum h x1 b1)
theorem Star.raise (H : Star F s x Y) {y w : M} (hy : y ∈ Y) (hw : XL x Y w) : ∀ (d : ℕ) (R : Finset (Item M)), Reach F s (starLaw F) R → Ahead F x Y R → 1 ≤ cnt R w →
    ∃ T, Later F (starLaw F) R T ∧ d ≤ cnt T y ∧ cnt T w = cnt R w := by
  intro d; induction d with
  | zero => intro R _ _ _; exact ⟨R, Later.refl, Nat.zero_le _, rfl⟩
  | succ d ih =>
    intro R r g w1
    obtain ⟨T, l, h1, h2⟩ := ih R r g w1
    obtain ⟨U, l', k1, k2⟩ := H.lift (reach_later r l) (H.ahead_later r g l) hy hw (by rw [h2]; exact w1)
    exact ⟨U, later_trans l l', by omega, by rw [k2, h2]⟩
/-- **From such a start a fair law can withhold for ever and go on.** It never makes [x, y]. -/
theorem star_withholds (H : Star F s x Y) : Fair F (starLaw F) ∧ Acts F s (starLaw F) ∧ NoneShutOut F s (starLaw F) ∧ Withholds F s (starLaw F) := by
  obtain ⟨y, hy⟩ : ∃ y, y ∈ Y := Finset.card_pos.1 (by have := H.two; omega)
  have refused : ∀ {u v}, XL x Y (mean u) → YL F x Y (mean v) → ¬ Makeable F s (starLaw F) (made u v) := by
    rintro u v hu hv ⟨R, r, h⟩
    induction r with
    | start => exact no_made u v h
    | @act R m n p r a hp ih =>
      rcases Finset.mem_insert.1 h with h | h
      · injection h with h1 h2
        have q := mem_und.1 hp; rw [← h1, ← h2] at q
        exact H.x_first_no r (H.phase r) a hp (by rw [← q.1.1.2]; exact hu) (by rw [← q.1.2.2]; exact hv)
      · exact ih h
  have mk : Makeable F s (starLaw F) (made (start y 0) (start x 0)) := act_at_start (by rw [H.sy hy]) (by rw [H.sx]) (by rw [F.symm]; exact H.xy y hy)
    (Or.inl ⟨H.low, Or.inl ⟨H.new hy, H.no_line, by rw [H.deg_y hy]; have := H.deg_x; omega⟩⟩)
  refine ⟨fair_starLaw, acts_of mk, demand_of fun R r u v hu hv b mk => ?_, start x 0, start y 0, ⟨_, Reach.start, mem_S.2 ⟨x, 0, by rw [H.sx]; omega, rfl⟩⟩,
    ⟨_, Reach.start, mem_S.2 ⟨y, 0, by rw [H.sy hy]; omega, rfl⟩⟩, H.xy y hy, refused H.x_x (H.y_y hy)⟩
  obtain ⟨T, l, g⟩ := H.to_ahead r
  have rT := reach_later r l
  rcases H.kinds r u hu with ku | ku <;> rcases H.kinds r v hv with kv | kv
  · exact ⟨T, l, H.ok rT g kv (Or.inl (H.to_y ku kv b))⟩
  · exact absurd mk (refused ku kv)
  · have kw : XL x Y (mean u + mean v) := Star.to_x kv ku
    by_cases w1 : 1 ≤ cnt T (mean u + mean v)
    · obtain ⟨U, l', h1, h2⟩ := H.raise hy kw (cnt T (mean u + mean v) + 2) T rT g w1
      exact ⟨U, later_trans l l', H.ok (reach_later rT l') (H.ahead_later rT g l') kv (Or.inr fun t ht => by rw [h2]; have := ht y; omega)⟩
    · exact ⟨T, l, H.ok rT g kv (Or.inr fun t ht => by have := (g.most H rT ht).2.1; omega)⟩
  · exact absurd (H.flat ku.1 kv.1) (by rw [b]; decide)
end star

/-! ## One thing of each meaning, when no three and no four of them add up to nothing -/
/-- P is the start: one thing of each meaning in P. No sum of two others is in P, and no two pairs of others have the same sum. -/
structure Free (F : Frame M) (s : M → ℕ) (P : Finset M) : Prop where
  hs : ∀ m, s m = if m ∈ P then 1 else 0
  no3 : ∀ a ∈ P, ∀ b ∈ P, F.B a b = 1 → a + b ∉ P
  no4 : ∀ a ∈ P, ∀ b ∈ P, ∀ c ∈ P, ∀ d ∈ P, F.B a b = 1 → F.B c d = 1 → a + b = c + d → (a = c ∧ b = d) ∨ (a = d ∧ b = c)
section free
variable {P : Finset M} {R : Finset (Item M)}
/-- how many of Q are other to m -/
def dg (F : Frame M) (Q : Finset M) (m : M) : ℕ := (Q.filter fun n => F.B m n = 1).card
/-- those that are other to b: with a, and without a -/
def com (F : Frame M) (P : Finset M) (a b : M) : Finset M := P.filter fun m => F.B m b = 1 ∧ F.B m a = 1
def exc (F : Frame M) (P : Finset M) (a b : M) : Finset M := P.filter fun m => m ≠ a ∧ F.B m b = 1 ∧ F.B m a = 0
/-- a can be mistaken for a + b, as far as these numbers tell -/
def Same (F : Frame M) (P : Finset M) (a b : M) : Prop := ∀ h : ℕ → ℕ, ((com F P a b).sum fun m => h (dg F P m)) = (exc F P a b).sum fun m => h (dg F P m + 1)

/-! ### If a renaming takes a + b to a, then `Same` -/
theorem two_ways (m a : M) : F.B m a = 1 ∨ F.B m a = 0 := (bit _).symm
theorem dg_other {a b m : M} (ha : a ∈ P) (hw : a + b ∉ P) :
    dg F ((insert (a + b) P).erase a) m + (if F.B m a = 1 then 1 else 0) = dg F P m + if F.B m (a + b) = 1 then 1 else 0 := by
  unfold dg
  have ne : a + b ≠ a := fun e => hw (by rw [e]; exact ha)
  have e1 : (((insert (a + b) P).erase a).filter fun n => F.B m n = 1) = ((insert (a + b) P).filter fun n => F.B m n = 1).erase a := by
    ext n; simp only [Finset.mem_filter, Finset.mem_erase]; tauto
  have c1 : (((insert (a + b) P).erase a).filter fun n => F.B m n = 1).card + (if F.B m a = 1 then 1 else 0) = ((insert (a + b) P).filter fun n => F.B m n = 1).card := by
    rw [e1]; split_ifs with h
    · exact Finset.card_erase_add_one (Finset.mem_filter.2 ⟨Finset.mem_insert_of_mem ha, h⟩)
    · rw [Finset.erase_eq_of_not_mem (show a ∉ ((insert (a + b) P).filter fun n => F.B m n = 1) from fun k => h (Finset.mem_filter.1 k).2), add_zero]
  rw [c1, Finset.filter_insert]; split_ifs with h
  · rw [Finset.card_insert_of_not_mem fun k => hw (Finset.mem_filter.1 k).1]
  · rfl
theorem dg_cases {a b m : M} (ha : a ∈ P) (hw : a + b ∉ P) :
    (F.B m b = 1 ∧ F.B m a = 1 → dg F ((insert (a + b) P).erase a) m + 1 = dg F P m) ∧
    (F.B m b = 1 ∧ F.B m a = 0 → dg F ((insert (a + b) P).erase a) m = dg F P m + 1) ∧
    (F.B m b = 0 → dg F ((insert (a + b) P).erase a) m = dg F P m) := by
  have h := dg_other (F := F) (m := m) ha hw
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨h1, h2⟩; rw [F.add, h1, h2, if_pos rfl, if_neg (by decide)] at h; exact h
  · rintro ⟨h1, h2⟩; rw [F.add, h1, h2, if_neg (by decide), if_pos (by decide)] at h; exact h
  · intro h1; rw [F.add, h1, add_zero] at h; split_ifs at h <;> omega
theorem same_of_map {a b : M} (ha : a ∈ P) (hw : a + b ∉ P) (g : M → M) (inj : Function.Injective g)
    (gB : ∀ m n, F.B (g m) (g n) = F.B m n) (im : P.image g = (insert (a + b) P).erase a) : Same F P a b := by
  set Q := (insert (a + b) P).erase a with hQ
  have dq : ∀ m, dg F Q (g m) = dg F P m := by
    intro m; unfold dg; rw [← im, Finset.filter_image, Finset.card_image_of_injective _ inj]; simp only [gB]
  have sums : ∀ f : ℕ → ℕ, (P.sum fun m => f (dg F P m)) = Q.sum fun m => f (dg F Q m) := by
    intro f; rw [← im, Finset.sum_image fun x _ y _ h => inj h]; exact Finset.sum_congr rfl fun m _ => by rw [im, dq]
  have ne : a + b ≠ a := fun e => hw (by rw [e]; exact ha)
  have hQ' : Q = insert (a + b) (P.erase a) := by rw [hQ, Finset.erase_insert_of_ne ne]
  have nw : a + b ∉ P.erase a := fun h => hw (Finset.mem_of_mem_erase h)
  -- P without a, in three parts
  have part : ∀ f : M → ℕ, (P.erase a).sum f = (com F P a b).sum f + (exc F P a b).sum f + ((P.erase a).filter fun m => F.B m b = 0).sum f := by
    intro f
    have na : a ∉ com F P a b := fun h => by have := (Finset.mem_filter.1 h).2.2; rw [F.self] at this; exact absurd this (by decide)
    rw [← Finset.sum_filter_add_sum_filter_not (P.erase a) fun m => F.B m b = 1]
    congr 1
    · rw [← Finset.sum_filter_add_sum_filter_not ((P.erase a).filter fun m => F.B m b = 1) fun m => F.B m a = 1]
      congr 1
      · apply Finset.sum_congr _ fun _ _ => rfl
        ext m; simp only [com, Finset.mem_filter, Finset.mem_erase]; constructor
        · rintro ⟨⟨⟨_, h1⟩, h2⟩, h3⟩; exact ⟨h1, h2, h3⟩
        · rintro ⟨h1, h2, h3⟩; exact ⟨⟨⟨fun e => na (Finset.mem_filter.2 ⟨e ▸ h1, e ▸ h2, e ▸ h3⟩), h1⟩, h2⟩, h3⟩
      · apply Finset.sum_congr _ fun _ _ => rfl
        ext m; simp only [exc, Finset.mem_filter, Finset.mem_erase]; constructor
        · rintro ⟨⟨⟨h0, h1⟩, h2⟩, h3⟩; exact ⟨h1, h0, h2, (two_ways m a).resolve_left h3⟩
        · rintro ⟨h1, h0, h2, h3⟩; exact ⟨⟨⟨h0, h1⟩, h2⟩, by rw [h3]; decide⟩
    · apply Finset.sum_congr _ fun _ _ => rfl
      ext m; simp only [Finset.mem_filter]; refine and_congr_right fun _ => ⟨fun h => (two_ways m b).resolve_left h, fun h => by rw [h]; decide⟩
  have cases := fun m => dg_cases (F := F) (m := m) ha hw
  have eq : ∀ f : ℕ → ℕ, f (dg F P a) + ((com F P a b).sum fun m => f (dg F P m)) + ((exc F P a b).sum fun m => f (dg F P m)) =
      f (dg F Q (a + b)) + ((com F P a b).sum fun m => f (dg F Q m)) + (exc F P a b).sum fun m => f (dg F P m + 1) := by
    intro f
    have h := sums f
    rw [← Finset.add_sum_erase P _ ha, hQ', Finset.sum_insert nw, ← hQ', part, part] at h
    have h1 : ((exc F P a b).sum fun m => f (dg F Q m)) = (exc F P a b).sum fun m => f (dg F P m + 1) := by
      refine Finset.sum_congr rfl fun m hm => ?_; have := (Finset.mem_filter.1 hm).2; rw [(cases m).2.1 this.2]
    have h2 : (((P.erase a).filter fun m => F.B m b = 0).sum fun m => f (dg F Q m)) = ((P.erase a).filter fun m => F.B m b = 0).sum fun m => f (dg F P m) := by
      refine Finset.sum_congr rfl fun m hm => ?_; rw [(cases m).2.2 (Finset.mem_filter.1 hm).2]
    rw [h1, h2] at h; omega
  -- a and a + b: how many are other to them
  have da : dg F P a = (com F P a b).card + (P.filter fun m => F.B m a = 1 ∧ F.B m b = 0).card := by
    unfold dg com; rw [← Finset.card_union_of_disjoint]
    · congr 1; ext m; simp only [Finset.mem_filter, Finset.mem_union, F.symm a m]
      rcases two_ways (F := F) m b with h | h <;> simp [h]
    · rw [Finset.disjoint_left]; intro m h h'
      have h1 := (Finset.mem_filter.1 h).2.1; rw [(Finset.mem_filter.1 h').2.2] at h1; exact absurd h1 (by decide)
  have dw : dg F Q (a + b) = (exc F P a b).card + (P.filter fun m => F.B m a = 1 ∧ F.B m b = 0).card := by
    unfold dg exc; rw [← Finset.card_union_of_disjoint]
    · congr 1; ext m; rw [hQ']; simp only [Finset.mem_filter, Finset.mem_union, Finset.mem_insert, Finset.mem_erase, F.symm (a + b) m, F.add m a b]
      constructor
      · rintro ⟨rfl | ⟨h1, h2⟩, h⟩
        · rw [← F.add, F.self] at h; exact absurd h (by decide)
        · rcases two_ways (F := F) m a with k | k <;> rcases two_ways (F := F) m b with l | l <;> rw [k, l] at h
          · exact absurd h (by decide)
          · exact Or.inr ⟨h2, k, l⟩
          · exact Or.inl ⟨h2, h1, l, k⟩
          · exact absurd h (by decide)
      · rintro (⟨h2, h1, l, k⟩ | ⟨h2, k, l⟩)
        · exact ⟨Or.inr ⟨h1, h2⟩, by rw [k, l]; decide⟩
        · refine ⟨Or.inr ⟨fun e => ?_, h2⟩, by rw [k, l]; decide⟩
          rw [e, F.self] at k; exact absurd k (by decide)
    · rw [Finset.disjoint_left]; intro m h h'
      have h1 := (Finset.mem_filter.1 h).2.2.2; rw [(Finset.mem_filter.1 h').2.1] at h1; exact absurd h1 (by decide)
  have pos : ∀ m ∈ com F P a b, dg F Q m + 1 = dg F P m := fun m hm => (cases m).1 (Finset.mem_filter.1 hm).2
  have card : (com F P a b).card = (exc F P a b).card := by
    have h := eq id; simp only [id] at h
    have h1 : ((com F P a b).sum fun m => dg F P m) = ((com F P a b).sum fun m => dg F Q m) + (com F P a b).card := by
      rw [Finset.card_eq_sum_ones, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun m hm => (pos m hm).symm
    have h2 : ((exc F P a b).sum fun m => dg F P m + 1) = ((exc F P a b).sum fun m => dg F P m) + (exc F P a b).card := by
      rw [Finset.card_eq_sum_ones, ← Finset.sum_add_distrib]
    rw [h1, h2, da, dw] at h; omega
  intro h
  have e := eq fun n => (Finset.range (n + 1)).sum h
  have e1 : ((com F P a b).sum fun m => (Finset.range (dg F P m + 1)).sum h) = ((com F P a b).sum fun m => (Finset.range (dg F Q m + 1)).sum h) + (com F P a b).sum fun m => h (dg F P m) := by
    rw [← Finset.sum_add_distrib]; refine Finset.sum_congr rfl fun m hm => ?_; rw [← pos m hm, Finset.sum_range_succ]
  have e2 : ((exc F P a b).sum fun m => (Finset.range (dg F P m + 1 + 1)).sum h) = ((exc F P a b).sum fun m => (Finset.range (dg F P m + 1)).sum h) + (exc F P a b).sum fun m => h (dg F P m + 1) := by
    rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun m _ => Finset.sum_range_succ _ _
  simp only at e; rw [e1, e2, da, dw, card] at e; omega

/-! ### If every pair can be mistaken, every pair has an end with one other only -/
theorem nb_split {a b : M} (ha : a ∈ P) (ab : F.B a b = 1) (f : M → ℕ) :
    ((P.filter fun m => F.B b m = 1).sum f) = f a + (com F P a b).sum f + (exc F P a b).sum f := by
  have e : (P.filter fun m => F.B b m = 1) = insert a (com F P a b ∪ exc F P a b) := by
    ext m; simp only [com, exc, Finset.mem_filter, Finset.mem_insert, Finset.mem_union, F.symm b m]; constructor
    · rintro ⟨h1, h2⟩; by_cases e : m = a
      · exact Or.inl e
      · rcases two_ways (F := F) m a with k | k
        · exact Or.inr (Or.inl ⟨h1, h2, k⟩)
        · exact Or.inr (Or.inr ⟨h1, e, h2, k⟩)
    · rintro (rfl | ⟨h1, h2, _⟩ | ⟨h1, _, h2, _⟩)
      · exact ⟨ha, ab⟩
      · exact ⟨h1, h2⟩
      · exact ⟨h1, h2⟩
  have d : Disjoint (com F P a b) (exc F P a b) := by
    rw [Finset.disjoint_left]; intro m h h'; have h1 := (Finset.mem_filter.1 h).2.2; rw [(Finset.mem_filter.1 h').2.2.2] at h1; exact absurd h1 (by decide)
  have na : a ∉ com F P a b ∪ exc F P a b := by
    intro h; rcases Finset.mem_union.1 h with h | h
    · have := (Finset.mem_filter.1 h).2.2; rw [F.self] at this; exact absurd this (by decide)
    · exact (Finset.mem_filter.1 h).2.1 rfl
  rw [e, Finset.sum_insert na, Finset.sum_union d, add_assoc]
def odd (n : ℕ) : ℕ := n % 2
def evn (n : ℕ) : ℕ := (n + 1) % 2
/-- the numbers of odd and even neighbours of b -/
theorem Same.count {a b : M} (h : Same F P a b) (ha : a ∈ P) (ab : F.B a b = 1) :
    dg F P b = 2 * (exc F P a b).card + 1 ∧ (com F P a b).card = (exc F P a b).card ∧
    ((P.filter fun m => F.B b m = 1).sum fun m => odd (dg F P m)) + evn (dg F P a) = ((P.filter fun m => F.B b m = 1).sum fun m => evn (dg F P m)) + odd (dg F P a) := by
  have c : (com F P a b).card = (exc F P a b).card := by have := h fun _ => 1; simpa using this
  refine ⟨?_, c, ?_⟩
  · have := nb_split (F := F) ha ab fun _ => 1
    simp only [← Finset.card_eq_sum_ones] at this; unfold dg; omega
  · rw [nb_split ha ab, nb_split ha ab]
    have h1 := h odd; have h2 := h evn
    have e1 : ((exc F P a b).sum fun m => odd (dg F P m + 1)) = (exc F P a b).sum fun m => evn (dg F P m) := rfl
    have e2 : ((exc F P a b).sum fun m => evn (dg F P m + 1)) = (exc F P a b).sum fun m => odd (dg F P m) := Finset.sum_congr rfl fun m _ => by unfold odd evn; omega
    rw [e1] at h1; rw [e2] at h2; omega
theorem odd_evn (Q : Finset M) (f : M → ℕ) : (Q.sum fun m => odd (f m)) + (Q.sum fun m => evn (f m)) = Q.card := by
  rw [← Finset.sum_add_distrib, Finset.card_eq_sum_ones]; exact Finset.sum_congr rfl fun m _ => by unfold odd evn; omega
theorem some_of_sum {Q : Finset M} {f : M → ℕ} (h : 1 ≤ Q.sum f) : ∃ m ∈ Q, 1 ≤ f m := by
  by_contra no; push_neg at no
  have : Q.sum f = 0 := Finset.sum_eq_zero fun m hm => by have := no m hm; omega
  omega
/-- **The counting lemma.** -/
theorem leaf_end (sym : ∀ a ∈ P, ∀ b ∈ P, F.B a b = 1 → Same F P a b ∨ Same F P b a) {a b : M} (ha : a ∈ P) (hb : b ∈ P) (ab : F.B a b = 1)
    (h : Same F P a b) : dg F P b = 1 := by
  by_contra big
  -- the end that can be mistaken has an even number of others
  have even : ∀ {a b}, a ∈ P → b ∈ P → F.B a b = 1 → Same F P a b → dg F P b ≠ 1 → dg F P a % 2 = 0 := by
    intro a b ha hb ab h big
    by_contra oa
    obtain ⟨c1, _, c3⟩ := h.count ha ab
    have tot := odd_evn (P.filter fun m => F.B b m = 1) (dg F P)
    have cb : (P.filter fun m => F.B b m = 1).card = dg F P b := rfl
    have oa1 : odd (dg F P a) = 1 := by unfold odd; omega
    have ea1 : evn (dg F P a) = 0 := by unfold evn; omega
    rw [oa1, ea1] at c3
    obtain ⟨m, hm, m1⟩ := some_of_sum (Q := P.filter fun m => F.B b m = 1) (f := fun m => evn (dg F P m)) (by omega)
    obtain ⟨mP, bm⟩ := Finset.mem_filter.1 hm
    have mb : F.B m b = 1 := by rw [F.symm]; exact bm
    rcases sym m mP b hb mb with k | k
    · obtain ⟨_, _, k3⟩ := k.count mP mb
      have om : odd (dg F P m) = 0 := by unfold evn at m1; unfold odd; omega
      have em : evn (dg F P m) = 1 := by unfold evn at m1 ⊢; omega
      rw [om, em] at k3; omega
    · have := (k.count hb bm).1; unfold evn at m1; omega
  obtain ⟨c1, c2, c3⟩ := h.count ha ab
  have ea := even ha hb ab h big
  have oa0 : odd (dg F P a) = 0 := by unfold odd; exact ea
  have ea1 : evn (dg F P a) = 1 := by unfold evn; omega
  -- every odd neighbour of b has b as its only other
  have leaf : ∀ m ∈ P, F.B m b = 1 → dg F P m % 2 = 1 → dg F P m = 1 := by
    intro m mP mb om; by_contra big'
    have bm : F.B b m = 1 := by rw [F.symm]; exact mb
    rcases sym m mP b hb mb with k | k
    · have := even mP hb mb k big; omega
    · have := even hb mP bm k big'; omega
  -- so the neighbours of b that are not other to a are the odd ones, and the rest have two others
  have ce : ∀ m ∈ com F P a b, odd (dg F P m) = 0 := by
    intro m hm; obtain ⟨mP, mb, ma⟩ := Finset.mem_filter.1 hm
    by_contra o
    have one := leaf m mP mb (by unfold odd at o; omega)
    have two : ({a, b} : Finset M).card ≤ dg F P m := Finset.card_le_card (by
      intro x hx; rcases Finset.mem_insert.1 hx with rfl | hx
      · exact Finset.mem_filter.2 ⟨ha, ma⟩
      · rw [Finset.mem_singleton.1 hx]; exact Finset.mem_filter.2 ⟨hb, mb⟩)
    rw [Finset.card_pair (by rintro rfl; rw [F.self] at ab; exact absurd ab (by decide))] at two; omega
  have o1 : ((exc F P a b).sum fun m => evn (dg F P m)) = 0 := by rw [show ((exc F P a b).sum fun m => evn (dg F P m)) = (exc F P a b).sum fun m => odd (dg F P m + 1) from rfl, ← h odd]; exact Finset.sum_eq_zero ce
  have ed : ∀ m ∈ exc F P a b, dg F P m = 1 := by
    intro m hm
    have z : evn (dg F P m) = 0 := Finset.sum_eq_zero_iff.1 o1 m hm
    exact leaf m (Finset.mem_filter.1 hm).1 (Finset.mem_filter.1 hm).2.2.1 (by unfold evn at z; omega)
  have t := h fun n => if n = 2 then 1 else 0
  have t1 : ((exc F P a b).sum fun m => if dg F P m + 1 = 2 then 1 else 0) = (exc F P a b).card := by
    rw [Finset.card_eq_sum_ones]; exact Finset.sum_congr rfl fun m hm => by rw [if_pos (by rw [ed m hm])]
  rw [t1] at t
  obtain ⟨m, hm, m2⟩ := some_of_sum (Q := com F P a b) (f := fun m => if dg F P m = 2 then 1 else 0) (by omega)
  have dm : dg F P m = 2 := by by_contra k; rw [if_neg k] at m2; omega
  obtain ⟨mP, _, ma⟩ := Finset.mem_filter.1 hm
  rcases sym m mP a ha ma with k | k
  · have := (k.count mP ma).1; omega
  · have := (k.count ha (by rw [F.symm]; exact ma)).1; omega
/-- **A start that hangs together, where every pair can be mistaken, is a star.** -/
theorem star_of_same (hs : ∀ m, s m = if m ∈ P then 1 else 0) (three : 3 ≤ P.card)
    (join : ∀ u ∈ P, ∀ v ∈ P, Relation.ReflTransGen (fun a b => a ∈ P ∧ b ∈ P ∧ F.B a b = 1) u v)
    (sym : ∀ a ∈ P, ∀ b ∈ P, F.B a b = 1 → Same F P a b ∨ Same F P b a) : ∃ x Y, Star F s x Y := by
  have only : ∀ {b x y}, dg F P b = 1 → x ∈ P → y ∈ P → F.B b x = 1 → F.B b y = 1 → x = y := by
    intro b x y one hx hy h1 h2; by_contra ne
    have : ({x, y} : Finset M).card ≤ dg F P b := Finset.card_le_card (by
      intro z hz; rcases Finset.mem_insert.1 hz with rfl | hz
      · exact Finset.mem_filter.2 ⟨hx, h1⟩
      · rw [Finset.mem_singleton.1 hz]; exact Finset.mem_filter.2 ⟨hy, h2⟩)
    rw [Finset.card_pair ne] at this; omega
  have ends : ∀ a ∈ P, ∀ b ∈ P, F.B a b = 1 → dg F P b = 1 ∨ dg F P a = 1 := by
    intro a ha b hb ab
    rcases sym a ha b hb ab with h | h
    · exact Or.inl (leaf_end sym ha hb ab h)
    · exact Or.inr (leaf_end sym hb ha (by rw [F.symm]; exact ab) h)
  -- a pair: b is a loose end, x is the middle
  obtain ⟨p, hp, q, hq, ne⟩ := Finset.one_lt_card.1 (show 1 < P.card by omega)
  obtain ⟨x, b, hx, hb, xb, one⟩ : ∃ x b, x ∈ P ∧ b ∈ P ∧ F.B x b = 1 ∧ dg F P b = 1 := by
    rcases Relation.ReflTransGen.cases_head (join p hp q hq) with e | ⟨r, ⟨_, hr, pr⟩, _⟩
    · exact absurd e ne
    · rcases ends p hp r hr pr with h | h
      · exact ⟨p, r, hp, hr, pr, h⟩
      · exact ⟨r, p, hr, hp, by rw [F.symm]; exact pr, h⟩
  have bx : F.B b x = 1 := by rw [F.symm]; exact xb
  -- x has more than one other
  have more : dg F P x ≠ 1 := by
    intro o
    have all : ∀ v ∈ P, v = b ∨ v = x := by
      intro v hv
      have j := join b hb v hv
      induction j with
      | refl => exact Or.inl rfl
      | @tail y z _ e ih =>
        rcases ih e.1 with rfl | rfl
        · exact Or.inr (only one e.2.1 hx e.2.2 bx)
        · exact Or.inl (only o e.2.1 hb e.2.2 xb)
    have : P ⊆ {b, x} := fun v hv => by rcases all v hv with rfl | rfl <;> simp
    have := Finset.card_le_card this; have := Finset.card_insert_le b ({x} : Finset M); rw [Finset.card_singleton] at this; omega
  have leaves : ∀ y ∈ P, F.B x y = 1 → dg F P y = 1 := fun y hy h => (ends x hx y hy h).resolve_right more
  have all : ∀ v ∈ P, v = x ∨ F.B x v = 1 := by
    intro v hv
    have j := join b hb v hv
    induction j with
    | refl => exact Or.inr xb
    | @tail y z _ e ih =>
      rcases ih e.1 with rfl | h
      · exact Or.inr e.2.2
      · exact Or.inl (only (leaves y e.1 h) e.2.1 hx e.2.2 (by rw [F.symm]; exact h))
  refine ⟨x, P.erase x, ⟨?_, ?_, ?_, ?_⟩⟩
  · rw [Finset.card_erase_of_mem hx]; omega
  · intro y hy; exact (all y (Finset.mem_of_mem_erase hy)).resolve_left (Finset.ne_of_mem_erase hy)
  · intro y hy z hz
    rcases two_ways (F := F) y z with h | h
    · have yP := Finset.mem_of_mem_erase hy
      have xy := (all y yP).resolve_left (Finset.ne_of_mem_erase hy)
      exact absurd (only (leaves y yP xy) (Finset.mem_of_mem_erase hz) hx h (by rw [F.symm]; exact xy)) (Finset.ne_of_mem_erase hz)
    · exact h
  · intro m; rw [hs]; congr 1; apply propext; constructor
    · intro h; by_cases e : m = x
      · exact Or.inl e
      · exact Or.inr (Finset.mem_erase.2 ⟨e, h⟩)
    · rintro (rfl | h)
      · exact hx
      · exact Finset.mem_of_mem_erase h
end free

/-! ### The law: both orders of the pairs that can not be mistaken, one pair at a time -/
section pairs
variable {P : Finset M} {R : Finset (Item M)}
/-- two others whose sum can not be mistaken for either of them -/
def Clear (F : Frame M) (P : Finset M) (u v : M) : Prop := u ∈ P ∧ v ∈ P ∧ F.B u v = 1 ∧ ¬ Same F P u v ∧ ¬ Same F P v u
theorem Clear.symm {u v : M} (h : Clear F P u v) : Clear F P v u := ⟨h.2.1, h.1, by rw [F.symm]; exact h.2.2.1, h.2.2.2.2, h.2.2.2.1⟩
/-- the counts when the pairs with sums in T are done both ways round; and when one more sum, w, is there once -/
def cA (P T : Finset M) : M → ℕ := fun m => if m ∈ P then 1 else if m ∈ T then 2 else 0
def cH (P T : Finset M) (w : M) : M → ℕ := fun m => if m = w then 1 else cA P T m
def Wanted (F : Frame M) (P : Finset M) (c : M → ℕ) (u v : M) : Prop :=
  Clear F P u v ∧ ∃ T : Finset M, (c = cA P T ∧ u + v ∉ T) ∨ (u + v ∉ T ∧ c = cH P T (u + v))
/-- the law: what is wanted, up to shared turns -/
inductive pairLaw (F : Frame M) (P : Finset M) : (M → ℕ) → M → M → Prop
  | base {c : M → ℕ} {u v : M} : Wanted F P c u v → pairLaw F P c u v
  | turn {c : M → ℕ} {u v : M} (a : M) : pairLaw F P c u v → pairLaw F P (fun m => c (turn F a m)) (turn F a u) (turn F a v)
theorem fair_pairLaw : Fair F (pairLaw F P) := fun a _ _ _ h => pairLaw.turn a h
theorem pairLaw.inv {c : M → ℕ} {u v : M} (h : pairLaw F P c u v) : ∃ g : M → M, Function.Injective g ∧ (∀ m n, g (m + n) = g m + g n) ∧
    (∀ m n, F.B (g m) (g n) = F.B m n) ∧ ∃ c0 u0 v0, Wanted F P c0 u0 v0 ∧ (∀ m, c (g m) = c0 m) ∧ u = g u0 ∧ v = g v0 := by
  induction h with
  | @base c u v h => exact ⟨id, Function.injective_id, fun _ _ => rfl, fun _ _ => rfl, c, u, v, h, fun _ => rfl, rfl, rfl⟩
  | @turn c u v a _ ih =>
    obtain ⟨g, i, ad, b, c0, u0, v0, w, e, e1, e2⟩ := ih
    refine ⟨fun m => BalancedStart.turn F a (g m), fun m n h => i ?_, fun m n => ?_, fun m n => ?_, c0, u0, v0, w, fun m => ?_, by rw [e1], by rw [e2]⟩
    · have := congrArg (BalancedStart.turn F a) h; simpa only [turn_turn] using this
    · simp only [ad, turn_add]
    · simp only [turn_B, b]
    · simp only [turn_turn, e]
def ones (c : M → ℕ) : Finset M := Finset.univ.filter fun m => c m = 1
theorem ones_A (T : Finset M) : ones (cA P T) = P := by
  ext m; unfold ones cA; rw [Finset.mem_filter]; constructor
  · rintro ⟨_, h⟩; by_contra n; rw [if_neg n] at h; split_ifs at h; omega
  · intro h; exact ⟨Finset.mem_univ _, if_pos h⟩
theorem ones_H (T : Finset M) (w : M) : ones (cH P T w) = insert w P := by
  ext m; have k : m ∈ ones (cA P T) ↔ m ∈ P := by rw [ones_A]
  rw [Finset.mem_insert, ← k]; unfold ones cH; simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  by_cases e : m = w
  · simp [e]
  · rw [if_neg e]; simp [e]
theorem ones_map {c c0 : M → ℕ} {g : M → M} (i : Function.Injective g) (e : ∀ m, c (g m) = c0 m) : (ones c0).image g = ones c := by
  have sj := Finite.surjective_of_injective i
  ext m; rw [Finset.mem_image]; constructor
  · rintro ⟨n, hn, rfl⟩; exact Finset.mem_filter.2 ⟨Finset.mem_univ _, by rw [e]; exact (Finset.mem_filter.1 hn).2⟩
  · intro h; obtain ⟨n, rfl⟩ := sj m; exact ⟨n, Finset.mem_filter.2 ⟨Finset.mem_univ _, by rw [← e]; exact (Finset.mem_filter.1 h).2⟩, rfl⟩
theorem same_ren {g : M → M} (i : Function.Injective g) (b : ∀ m n, F.B (g m) (g n) = F.B m n) (im : P.image g = P) {u v : M}
    (h : Same F P (g u) (g v)) : Same F P u v := by
  have d : ∀ m, dg F P (g m) = dg F P m := by
    intro m; unfold dg; conv_lhs => rw [← im]
    rw [Finset.filter_image, Finset.card_image_of_injective _ i]; simp only [b]
  have e1 : com F P (g u) (g v) = (com F P u v).image g := by
    unfold com; conv_lhs => rw [← im]
    rw [Finset.filter_image]; simp only [b]
  have e2 : exc F P (g u) (g v) = (exc F P u v).image g := by
    unfold exc; conv_lhs => rw [← im]
    rw [Finset.filter_image]; simp only [b, i.ne_iff]
  intro f; have := h f
  rw [e1, e2, Finset.sum_image fun x _ y _ h => i h, Finset.sum_image fun x _ y _ h => i h] at this; simpa only [d] using this
/-- when no pair is half done, the law allows the clear pairs that are not begun, and nothing else -/
theorem law_A (H : Free F s P) {T : Finset M} {m n : M} (h : pairLaw F P (cA P T) m n) : Clear F P m n ∧ m + n ∉ T := by
  obtain ⟨g, i, ad, b, c0, u0, v0, ⟨cl, T0, w⟩, e, rfl, rfl⟩ := h.inv
  have im := ones_map i e; rw [ones_A] at im
  rcases w with ⟨rfl, nT⟩ | ⟨nT, rfl⟩
  · rw [ones_A] at im
    have inP : ∀ {x}, x ∈ P → g x ∈ P := fun h => by have := Finset.mem_image_of_mem g h; rwa [im] at this
    refine ⟨⟨inP cl.1, inP cl.2.1, by rw [b]; exact cl.2.2.1, fun h => cl.2.2.2.1 (same_ren i b im h), fun h => cl.2.2.2.2 (same_ren i b im h)⟩, fun hT => ?_⟩
    have z := e (u0 + v0); rw [ad] at z
    have nP : g u0 + g v0 ∉ P := H.no3 _ (inP cl.1) _ (inP cl.2.1) (by rw [b]; exact cl.2.2.1)
    unfold cA at z; rw [if_neg nP, if_pos hT, if_neg (H.no3 _ cl.1 _ cl.2.1 cl.2.2.1), if_neg nT] at z; omega
  · rw [ones_H] at im
    have := congrArg Finset.card im
    rw [Finset.card_image_of_injective _ i, Finset.card_insert_of_not_mem (H.no3 _ cl.1 _ cl.2.1 cl.2.2.1)] at this; omega
/-- when the pair a, b is half done, the law allows that pair, and nothing else -/
theorem law_H (H : Free F s P) {T : Finset M} {a b' m n : M} (cl' : Clear F P a b') (h : pairLaw F P (cH P T (a + b')) m n) :
    (m = a ∧ n = b') ∨ (m = b' ∧ n = a) := by
  obtain ⟨g, i, ad, b, c0, u0, v0, ⟨cl, T0, w⟩, e, rfl, rfl⟩ := h.inv
  have im := ones_map i e; rw [ones_H] at im
  have nw := H.no3 _ cl'.1 _ cl'.2.1 cl'.2.2.1
  rcases w with ⟨rfl, _⟩ | ⟨_, rfl⟩
  · rw [ones_A] at im
    have := congrArg Finset.card im
    rw [Finset.card_image_of_injective _ i, Finset.card_insert_of_not_mem nw] at this; omega
  · rw [ones_H] at im
    have nw0 := H.no3 _ cl.1 _ cl.2.1 cl.2.2.1
    have inQ : ∀ {x}, x ∈ insert (u0 + v0) P → g x = a + b' ∨ g x ∈ P := fun h => by
      have := Finset.mem_image_of_mem g h; rw [im] at this; exact Finset.mem_insert.1 this
    have xy : F.B (g u0) (g v0) = 1 := by rw [b]; exact cl.2.2.1
    have hz : g (u0 + v0) = g u0 + g v0 := ad _ _
    -- if the new thing goes to a start thing z, the third thing y of the line has z + y = a + b'
    have bad : ∀ z y, z ∈ P → y ∈ P → F.B z y = 1 → z + y = a + b' → g (u0 + v0) = z → False := by
      intro z y hz hy zy e gz
      have ns : ¬ Same F P z y := by
        rcases H.no4 _ cl'.1 _ cl'.2.1 _ hz _ hy cl'.2.2.1 zy e.symm with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · exact cl'.2.2.2.1
        · exact cl'.2.2.2.2
      refine ns (same_of_map hz (H.no3 _ hz _ hy zy) g i b ?_)
      rw [e, ← im, Finset.image_insert, gz, Finset.erase_insert]
      rw [← gz]; intro h; obtain ⟨p, hp, e⟩ := Finset.mem_image.1 h; exact nw0 (i e ▸ hp)
    have three : ∀ x y : M, x + (x + y) = y := fun x y => by rw [← add_assoc, F.two, zero_add]
    rcases inQ (Finset.mem_insert_of_mem cl.1) with hx | hx
    · -- g u0 = a + b'
      have hy : g v0 ∈ P := (inQ (Finset.mem_insert_of_mem cl.2.1)).resolve_left fun h => by rw [hx, h, F.self] at xy; exact absurd xy (by decide)
      have hz' : g (u0 + v0) ∈ P := (inQ (Finset.mem_insert_self _ _)).resolve_left fun h => by
        rw [hz, hx] at h; exact (sum_ne (F := F) (m := a + b') (n := g v0) (by rw [← hx]; exact xy)).1 h
      refine (bad _ (g v0) hz' hy ?_ ?_ rfl).elim
      · rw [hz, F.add', F.self, xy, add_zero]
      · rw [hz, add_assoc, F.two, add_zero, hx]
    · rcases inQ (Finset.mem_insert_of_mem cl.2.1) with hy | hy
      · -- g v0 = a + b'
        have hz' : g (u0 + v0) ∈ P := (inQ (Finset.mem_insert_self _ _)).resolve_left fun h => by
          rw [hz, hy] at h; exact (sum_ne (F := F) (m := g u0) (n := a + b') (by rw [← hy]; exact xy)).2 h
        refine (bad _ (g u0) hz' hx ?_ ?_ rfl).elim
        · rw [hz, F.add', F.self, zero_add, F.symm]; exact xy
        · rw [hz, add_comm, three, hy]
      · rcases inQ (Finset.mem_insert_self _ _) with h | h
        · rw [hz] at h; exact H.no4 _ hx _ hy _ cl'.1 _ cl'.2.1 xy cl'.2.2.1 h
        · exact absurd (hz ▸ h) (H.no3 _ hx _ hy xy)

/-! ### Where a run can be -/
def th (u v : M) : Item M := made (start u 0) (start v 0)
def PhA (F : Frame M) (s : M → ℕ) (P : Finset M) (R : Finset (Item M)) (T : Finset M) : Prop :=
  cnt R = cA P T ∧ (∀ t ∈ T, t ∉ P) ∧ ∀ i, i ∈ R ↔ i ∈ S s ∨ ∃ a b, Clear F P a b ∧ a + b ∈ T ∧ i = th a b
def PhH (F : Frame M) (s : M → ℕ) (P : Finset M) (R : Finset (Item M)) (T : Finset M) (a b : M) : Prop :=
  Clear F P a b ∧ a + b ∉ T ∧ cnt R = cH P T (a + b) ∧ (∀ t ∈ T, t ∉ P) ∧ ∀ i, i ∈ R ↔ i ∈ S s ∨ (∃ a b, Clear F P a b ∧ a + b ∈ T ∧ i = th a b) ∨ i = th a b
theorem Free.start0 (H : Free F s P) {i : Item M} : i ∈ S s ↔ ∃ m ∈ P, i = start m 0 := by
  rw [mem_S]; constructor
  · rintro ⟨m, j, h, rfl⟩; rw [H.hs] at h; split_ifs at h with k
    · exact ⟨m, k, by congr; omega⟩
    · omega
  · rintro ⟨m, h, rfl⟩; exact ⟨m, 0, by rw [H.hs, if_pos h]; omega, rfl⟩
theorem PhA.zero (H : Free F s P) : PhA F s P (S s) ∅ := by
  refine ⟨?_, fun t h => absurd h (Finset.not_mem_empty _), fun i => ⟨Or.inl, ?_⟩⟩
  · funext m; rw [cnt_S, H.hs]; unfold cA; simp
  · rintro (h | ⟨_, _, _, h, _⟩)
    · exact h
    · exact absurd h (Finset.not_mem_empty _)
/-- a thing whose meaning is in P is a start thing -/
theorem PhA.pure (H : Free F s P) {T : Finset M} (h : PhA F s P R T) {i : Item M} (hi : i ∈ R) (mP : mean i ∈ P) : i = start (mean i) 0 := by
  rcases (h.2.2 i).1 hi with k | ⟨a, b, cl, _, rfl⟩
  · obtain ⟨m, _, rfl⟩ := H.start0.1 k; rfl
  · exact absurd mP (H.no3 _ cl.1 _ cl.2.1 cl.2.2.1)
theorem PhH.pure (H : Free F s P) {T : Finset M} {a b : M} (h : PhH F s P R T a b) {i : Item M} (hi : i ∈ R) (mP : mean i ∈ P) : i = start (mean i) 0 := by
  rcases (h.2.2.2.2 i).1 hi with k | ⟨a, b, cl, _, rfl⟩ | rfl
  · obtain ⟨m, _, rfl⟩ := H.start0.1 k; rfl
  · exact absurd mP (H.no3 _ cl.1 _ cl.2.1 cl.2.2.1)
  · exact absurd mP (H.no3 _ h.1.1 _ h.1.2.1 h.1.2.2.1)
theorem th_inj {a b c d : M} (h : th a b = th c d) : a = c ∧ b = d := by
  unfold th at h; injection h with h1 h2; injection h1 with h1; injection h2 with h2; exact ⟨h1, h2⟩
theorem th_not_start (a b : M) : th a b ∉ S s := no_made _ _
/-- the first of a pair -/
theorem PhA.step (H : Free F s P) {T : Finset M} {a b : M} (h : PhA F s P R T) (cl : Clear F P a b) (nT : a + b ∉ T) :
    (start a 0, start b 0) ∈ und R a b ∧ PhH F s P (insert (th a b) R) T a b := by
  have hp : (start a 0, start b 0) ∈ und R a b := by
    refine mem_und.2 ⟨⟨⟨(h.2.2 _).2 (Or.inl (H.start0.2 ⟨a, cl.1, rfl⟩)), rfl⟩, (h.2.2 _).2 (Or.inl (H.start0.2 ⟨b, cl.2.1, rfl⟩)), rfl⟩, fun k => ?_⟩
    rcases (h.2.2 _).1 k with k | ⟨c, d, _, hT, e⟩
    · exact no_made _ _ k
    · obtain ⟨rfl, rfl⟩ := th_inj (a := a) (b := b) e; exact nT hT
  refine ⟨hp, cl, nT, ?_, h.2.1, fun i => ?_⟩
  · funext m; have := cnt_insert hp m; rw [show insert (th a b) R = insert (made (start a 0) (start b 0)) R from rfl, this, h.1]; unfold cH
    by_cases e : m = a + b
    · rw [if_pos e, if_pos e, e]; unfold cA; rw [if_neg (H.no3 _ cl.1 _ cl.2.1 cl.2.2.1), if_neg nT]
    · rw [if_neg e, if_neg e, add_zero]
  · rw [Finset.mem_insert, h.2.2 i]; constructor
    · rintro (h | h | h)
      · exact Or.inr (Or.inr h)
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
    · rintro (h | h | h)
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h)
      · exact Or.inl h
/-- the second of a pair -/
theorem PhH.step (H : Free F s P) {T : Finset M} {a b : M} (h : PhH F s P R T a b) :
    (start b 0, start a 0) ∈ und R b a ∧ PhA F s P (insert (th b a) R) (insert (a + b) T) := by
  obtain ⟨cl, nT, hc, hT, hm⟩ := h
  have ne : a ≠ b := by rintro rfl; have := cl.2.2.1; rw [F.self] at this; exact absurd this (by decide)
  have nP := H.no3 _ cl.1 _ cl.2.1 cl.2.2.1
  have hp : (start b 0, start a 0) ∈ und R b a := by
    refine mem_und.2 ⟨⟨⟨(hm _).2 (Or.inl (H.start0.2 ⟨b, cl.2.1, rfl⟩)), rfl⟩, (hm _).2 (Or.inl (H.start0.2 ⟨a, cl.1, rfl⟩)), rfl⟩, fun k => ?_⟩
    rcases (hm _).1 k with k | ⟨c, d, _, hT, e⟩ | e
    · exact no_made _ _ k
    · obtain ⟨rfl, rfl⟩ := th_inj (a := b) (b := a) e; rw [add_comm] at hT; exact nT hT
    · exact ne (th_inj (a := b) (b := a) e).2
  refine ⟨hp, ?_, ?_, fun i => ?_⟩
  · funext m; have := cnt_insert hp m; rw [show insert (th b a) R = insert (made (start b 0) (start a 0)) R from rfl, this, hc, add_comm b a]; unfold cH
    by_cases e : m = a + b
    · rw [if_pos e, if_pos e, e]; unfold cA; rw [if_neg nP, if_pos (Finset.mem_insert_self _ _)]
    · rw [if_neg e, if_neg e, add_zero]; unfold cA
      by_cases k : m ∈ P
      · rw [if_pos k, if_pos k]
      · rw [if_neg k, if_neg k]; simp only [Finset.mem_insert, e, false_or]
  · intro t ht; rcases Finset.mem_insert.1 ht with rfl | ht
    · exact nP
    · exact hT t ht
  · rw [Finset.mem_insert, hm i]; constructor
    · rintro (rfl | h | ⟨c, d, k, l, e⟩ | rfl)
      · exact Or.inr ⟨b, a, cl.symm, by rw [add_comm]; exact Finset.mem_insert_self _ _, rfl⟩
      · exact Or.inl h
      · exact Or.inr ⟨c, d, k, Finset.mem_insert_of_mem l, e⟩
      · exact Or.inr ⟨a, b, cl, Finset.mem_insert_self _ _, rfl⟩
    · rintro (h | ⟨c, d, k, l, rfl⟩)
      · exact Or.inr (Or.inl h)
      · rcases Finset.mem_insert.1 l with l | l
        · rcases H.no4 _ k.1 _ k.2.1 _ cl.1 _ cl.2.1 k.2.2.1 cl.2.2.1 l with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
          · exact Or.inr (Or.inr (Or.inr rfl))
          · exact Or.inl rfl
        · exact Or.inr (Or.inr (Or.inl ⟨c, d, k, l, rfl⟩))
theorem Free.phase (H : Free F s P) (r : Reach F s (pairLaw F P) R) : (∃ T, PhA F s P R T) ∨ ∃ T a b, PhH F s P R T a b := by
  induction r with
  | start => exact Or.inl ⟨∅, PhA.zero H⟩
  | @act R m n p r al hp ih =>
    have q := mem_und.1 hp
    rcases ih with ⟨T, h⟩ | ⟨T, a, b, h⟩
    · have a2 := al.2; rw [h.1] at a2
      obtain ⟨cl, nT⟩ := law_A H a2
      have e1 := PhA.pure H h q.1.1.1 (by rw [q.1.1.2]; exact cl.1); have e2 := PhA.pure H h q.1.2.1 (by rw [q.1.2.2]; exact cl.2.1)
      rw [q.1.1.2] at e1; rw [q.1.2.2] at e2
      refine Or.inr ⟨T, m, n, ?_⟩
      rw [e1, e2]; exact (PhA.step H h cl nT).2
    · have a2 := al.2; rw [h.2.2.1] at a2
      have mn := law_H H h.1 a2
      have mP : m ∈ P ∧ n ∈ P := by rcases mn with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> [exact ⟨h.1.1, h.1.2.1⟩; exact ⟨h.1.2.1, h.1.1⟩]
      have e1 := PhH.pure H h q.1.1.1 (by rw [q.1.1.2]; exact mP.1); have e2 := PhH.pure H h q.1.2.1 (by rw [q.1.2.2]; exact mP.2)
      rw [q.1.1.2] at e1; rw [q.1.2.2] at e2
      rcases mn with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact absurd ((h.2.2.2.2 _).2 (Or.inr (Or.inr rfl))) (by have := q.2; rw [e1, e2] at this; exact this)
      · refine Or.inl ⟨insert (n + m) T, ?_⟩
        rw [e1, e2]; exact (PhH.step H h).2
theorem PhH.close (H : Free F s P) {T : Finset M} {a b : M} (h : PhH F s P R T a b) :
    Later F (pairLaw F P) R (insert (th b a) R) ∧ PhA F s P (insert (th b a) R) (insert (a + b) T) := by
  obtain ⟨hp, k⟩ := PhH.step H h
  refine ⟨Later.act Later.refl ⟨by rw [F.symm]; exact h.1.2.2.1, ?_⟩ hp, k⟩
  exact pairLaw.base ⟨h.1.symm, T, Or.inr ⟨by rw [add_comm]; exact h.2.1, by rw [add_comm b a]; exact h.2.2.1⟩⟩
/-- from any record, all clear pairs can still be done -/
theorem Free.finish (H : Free F s P) : ∀ (k : ℕ) (R : Finset (Item M)) (T : Finset M), PhA F s P R T → (Finset.univ \ T).card = k →
    ∃ R' T', Later F (pairLaw F P) R R' ∧ PhA F s P R' T' ∧ ∀ a b, Clear F P a b → a + b ∈ T' := by
  intro k; induction k using Nat.strong_induction_on with
  | _ k ih =>
  intro R T h hk
  by_cases done : ∀ a b, Clear F P a b → a + b ∈ T
  · exact ⟨R, T, Later.refl, h, done⟩
  push_neg at done; obtain ⟨a, b, cl, nT⟩ := done
  obtain ⟨hp, h1⟩ := PhA.step H h cl nT
  have l1 : Later F (pairLaw F P) R (insert (th a b) R) := Later.act Later.refl ⟨cl.2.2.1, pairLaw.base ⟨cl, T, Or.inl ⟨h.1, nT⟩⟩⟩ hp
  obtain ⟨l2, h2⟩ := PhH.close H h1
  have lt : (Finset.univ \ insert (a + b) T).card < k := by
    rw [← hk]; refine Finset.card_lt_card ⟨Finset.sdiff_subset_sdiff (Finset.Subset.refl _) (Finset.subset_insert _ _), fun h => ?_⟩
    have := h (Finset.mem_sdiff.2 ⟨Finset.mem_univ (a + b), nT⟩); exact (Finset.mem_sdiff.1 this).2 (Finset.mem_insert_self _ _)
  obtain ⟨R', T', l, g⟩ := ih _ lt _ _ h2 rfl
  exact ⟨R', T', later_trans (later_trans l1 l2) l, g⟩
theorem pair_withholds (H : Free F s P) {a b : M} (cl : Clear F P a b) :
    Fair F (pairLaw F P) ∧ Acts F s (pairLaw F P) ∧ NoneShutOut F s (pairLaw F P) ∧ Withholds F s (pairLaw F P) := by
  have s1 : ∀ {m}, m ∈ P → 1 ≤ s m := fun h => by rw [H.hs, if_pos h]
  have what : ∀ {R i}, Reach F s (pairLaw F P) R → i ∈ R → i ∈ S s ∨ ∃ a b, Clear F P a b ∧ i = th a b := by
    intro R i r hi; rcases H.phase r with ⟨T, h⟩ | ⟨T, a, b, h⟩
    · rcases (h.2.2 i).1 hi with k | ⟨a, b, k, _, e⟩
      · exact Or.inl k
      · exact Or.inr ⟨a, b, k, e⟩
    · rcases (h.2.2.2.2 i).1 hi with k | ⟨a, b, k, _, e⟩ | e
      · exact Or.inl k
      · exact Or.inr ⟨a, b, k, e⟩
      · exact Or.inr ⟨a, b, h.1, e⟩
  have mk : Makeable F s (pairLaw F P) (th a b) := by
    refine act_at_start (s1 cl.1) (s1 cl.2.1) cl.2.2.1 (pairLaw.base ⟨cl, ∅, Or.inl ⟨?_, Finset.not_mem_empty _⟩⟩)
    rw [← (PhA.zero (F := F) H).1]; exact (funext cnt_S).symm
  refine ⟨fair_pairLaw, acts_of mk, ?_, start a 0, th a b, ⟨_, Reach.start, H.start0.2 ⟨a, cl.1, rfl⟩⟩, mk, ?_, ?_⟩
  · rintro R r c ⟨Q, q, hc⟩
    have fin : ∃ R', Later F (pairLaw F P) R R' ∧ c ∈ R' := by
      have go : ∀ {R T}, PhA F s P R T → ∃ R', Later F (pairLaw F P) R R' ∧ c ∈ R' := by
        intro R T h; obtain ⟨R', T', l, h', all⟩ := H.finish _ R T h rfl
        refine ⟨R', l, (h'.2.2 c).2 ?_⟩
        rcases what q hc with k | ⟨a, b, k, e⟩
        · exact Or.inl k
        · exact Or.inr ⟨a, b, k, all a b k, e⟩
      rcases H.phase r with ⟨T, h⟩ | ⟨T, a, b, h⟩
      · exact go h
      · obtain ⟨l, h'⟩ := PhH.close H h
        obtain ⟨R', l', k⟩ := go h'; exact ⟨R', later_trans l l', k⟩
    exact fin
  · show F.B a (a + b) = 1; rw [F.add, F.self, zero_add]; exact cl.2.2.1
  · rintro ⟨R, r, h⟩
    rcases what r h with k | ⟨c, d, _, e⟩
    · exact no_made _ _ k
    · unfold th at e; injection e with _ e; cases e
/-- **One thing of each of three meanings or more, that hang together, no three or four of which add up to nothing: some fair law withholds a
comparison for ever.** On any number of pairs. For one thing each of two meanings nothing is withheld (`NeverStops.lean`). -/
theorem one_of_each (H : Free F s P) (three : 3 ≤ P.card) (join : ∀ u ∈ P, ∀ v ∈ P, Relation.ReflTransGen (fun a b => a ∈ P ∧ b ∈ P ∧ F.B a b = 1) u v) :
    ∃ L, Fair F L ∧ Acts F s L ∧ NoneShutOut F s L ∧ Withholds F s L := by
  by_cases sym : ∀ a ∈ P, ∀ b ∈ P, F.B a b = 1 → Same F P a b ∨ Same F P b a
  · obtain ⟨x, Y, st⟩ := star_of_same H.hs three join sym; exact ⟨_, star_withholds st⟩
  · push_neg at sym; obtain ⟨a, ha, b, hb, ab, h1, h2⟩ := sym
    exact ⟨_, pair_withholds H ⟨ha, hb, ab, h1, h2⟩⟩
end pairs

/-! ## The general way: raise a set of meanings to the top first, and keep it there -/
section stage
variable {T : Finset M} {N : ℕ} {I : (M → ℕ) → M → M → Prop} {R : Finset (Item M)}
def tot (c : M → ℕ) : ℕ := Finset.univ.sum c
/-- the law: `I` until there are N things, then `keepTop` -/
def staged (N : ℕ) (T : Finset M) (I : (M → ℕ) → M → M → Prop) : (M → ℕ) → M → M → Prop :=
  fun c u v => (tot c < N ∧ I c u v) ∨ (N ≤ tot c ∧ keepTop T.card c u v)
theorem tot_turn (c : M → ℕ) (a : M) : tot (fun m => c (turn F a m)) = tot c :=
  Finset.sum_nbij' (turn F a) (turn F a) (fun _ _ => Finset.mem_univ _) (fun _ _ => Finset.mem_univ _) (fun m _ => turn_turn F a m) (fun m _ => turn_turn F a m) fun _ _ => rfl
theorem fair_staged (h : Fair F I) : Fair F (staged N T I) := by
  intro a c u v k; unfold staged; rw [tot_turn]
  exact k.imp (fun k => ⟨k.1, h a c u v k.2⟩) fun k => ⟨k.1, fair_keepTop _ a c u v k.2⟩
theorem tot_act {m n : M} {p : Item M × Item M} (hp : p ∈ und R m n) : tot (cnt (insert (made p.1 p.2) R)) = tot (cnt R) + 1 := by
  unfold tot; rw [Finset.sum_congr rfl fun k _ => cnt_insert hp k, Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ (m + n), if_pos (Finset.mem_univ _)]
def TGap (T : Finset M) (R : Finset (Item M)) : Prop := (∀ t ∈ T, ∀ m, m ∉ T → cnt R m < cnt R t) ∧ ∀ t ∈ T, 2 ≤ cnt R t
theorem top_iffT (g : TGap T R) (m : M) : top T.card (cnt R) m ↔ m ∈ T := by
  unfold top; constructor
  · intro h; by_contra ne
    have : insert m T ⊆ Finset.univ.filter fun m' => cnt R m ≤ cnt R m' := by
      intro x hx; rcases Finset.mem_insert.1 hx with rfl | hx
      · exact Finset.mem_filter.2 ⟨Finset.mem_univ _, le_rfl⟩
      · exact Finset.mem_filter.2 ⟨Finset.mem_univ _, (g.1 x hx m ne).le⟩
    have := Finset.card_le_card this
    rw [Finset.card_insert_of_not_mem ne] at this; omega
  · intro e; apply Finset.card_le_card; intro x hx
    by_contra ne; have := g.1 m e x ne; have := (Finset.mem_filter.1 hx).2; omega
theorem allowT (g : TGap T R) (hN : N ≤ tot (cnt R)) {m n : M} (h1 : m ∈ T → n ∈ T) (h2 : m + n ∈ T ∨ ∀ t ∈ T, cnt R (m + n) + 1 < cnt R t) :
    staged N T I (cnt R) m n :=
  Or.inr ⟨hN, fun h => (top_iffT g n).2 (h1 ((top_iffT g m).1 h)), h2.imp (top_iffT g _).2 fun h x hx => h x ((top_iffT g x).1 hx)⟩
/-- what has to be shown for a first stage -/
structure Stage (F : Frame M) (s : M → ℕ) (T : Finset M) (N : ℕ) (I : (M → ℕ) → M → M → Prop) : Prop where
  fair : Fair F I
  some : T.Nonempty
  low : tot s < N
  goes : ∀ R, Reach F s (staged N T I) R → tot (cnt R) < N → ∃ m n p, F.B m n = 1 ∧ I (cnt R) m n ∧ p ∈ und R m n
  kind : ∀ R, Reach F s (staged N T I) R → tot (cnt R) < N → ∀ m n p, F.B m n = 1 → I (cnt R) m n → p ∈ und R m n → m ∈ T → n ∈ T
  arrive : ∀ R, Reach F s (staged N T I) R → tot (cnt R) = N → TGap T R
  lift : ∀ R, Reach F s (staged N T I) R → N ≤ tot (cnt R) → TGap T R → ∀ t ∈ T, ∀ w, w ∉ T → 1 ≤ cnt R w → (∀ x ∈ T, cnt R t ≤ cnt R x) →
    ∃ U, Later F (staged N T I) R U ∧ cnt R t + 1 ≤ cnt U t ∧ cnt U w = cnt R w
theorem tot_later (h : Later F L R U) : tot (cnt R) ≤ tot (cnt U) := Finset.sum_le_sum fun m _ => le_later h m
theorem Stage.phase (St : Stage F s T N I) (r : Reach F s (staged N T I) R) : tot (cnt R) < N ∨ (N ≤ tot (cnt R) ∧ TGap T R) := by
  induction r with
  | start => left; rw [show cnt (S s) = s from funext cnt_S]; exact St.low
  | @act R m n p r a hp ih =>
    have e := tot_act hp; have r' := Reach.act r a hp
    rcases ih with h | ⟨h, g⟩
    · by_cases k : tot (cnt R) + 1 < N
      · exact Or.inl (by rw [e]; exact k)
      · exact Or.inr ⟨by rw [e]; omega, St.arrive _ r' (by rw [e]; omega)⟩
    · have kt := (a.2.resolve_left fun k => by omega).2
      refine Or.inr ⟨by rw [e]; omega, fun t ht x hx => ?_, fun t ht => by rw [cnt_insert hp]; have := g.2 t ht; omega⟩
      rw [cnt_insert hp, cnt_insert hp]; have := g.1 t ht x hx
      by_cases hm : x = m + n
      · rcases kt.2 with k | k
        · exact absurd (hm ▸ (top_iffT g _).1 k) hx
        · have := k t ((top_iffT g t).2 ht); rw [if_pos hm, hm]; omega
      · rw [if_neg hm]; omega
theorem Stage.to_gap (St : Stage F s T N I) : ∀ (k : ℕ) (R : Finset (Item M)), Reach F s (staged N T I) R → N - tot (cnt R) = k →
    ∃ U, Later F (staged N T I) R U ∧ N ≤ tot (cnt U) ∧ TGap T U := by
  intro k; induction k with
  | zero => intro R r h; rcases St.phase r with k | k
            · omega
            · exact ⟨R, Later.refl, k⟩
  | succ k ih =>
    intro R r h
    obtain ⟨m, n, p, b, i, hp⟩ := St.goes R r (by omega)
    have a : Allows F (staged N T I) R m n := ⟨b, Or.inl ⟨by omega, i⟩⟩
    obtain ⟨U, l, g⟩ := ih _ (Reach.act r a hp) (by rw [tot_act hp]; omega)
    exact ⟨U, later_trans (Later.act Later.refl a hp) l, g⟩
theorem Stage.raise (St : Stage F s T N I) {w : M} (nw : w ∉ T) (d : ℕ) : ∀ (n : ℕ) (R : Finset (Item M)), Reach F s (staged N T I) R → N ≤ tot (cnt R) → TGap T R →
    1 ≤ cnt R w → (T.sum fun m => d + 1 - cnt R m) = n → ∃ U, Later F (staged N T I) R U ∧ (∀ t ∈ T, d < cnt U t) ∧ cnt U w = cnt R w := by
  intro n; induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro R r hN g w1 hn
  by_cases done : ∀ t ∈ T, d < cnt R t
  · exact ⟨R, Later.refl, done, rfl⟩
  push_neg at done; obtain ⟨t0, e0, h0⟩ := done
  obtain ⟨t, ht, least⟩ := Finset.exists_min_image T (cnt R) St.some
  obtain ⟨R', l, h1, h2⟩ := St.lift R r hN g t ht w nw w1 least
  have lt : (T.sum fun m => d + 1 - cnt R' m) < n := by
    rw [← hn]; exact Finset.sum_lt_sum (fun x _ => by have := le_later l x; omega) ⟨t, ht, by have := least t0 e0; omega⟩
  have r' := reach_later r l; have hN' := le_trans hN (tot_later l)
  obtain ⟨U, l', g1, g2⟩ := ih _ lt R' r' hN' ((St.phase r').resolve_left (by omega)).2 (by rw [h2]; exact w1) rfl
  exact ⟨U, later_trans l l', g1, by rw [g2, h2]⟩
/-- **What a first stage gives.** -/
theorem Stage.gives (St : Stage F s T N I) : Fair F (staged N T I) ∧ Acts F s (staged N T I) ∧ NoneShutOut F s (staged N T I) ∧
    (∀ u v, mean u ∈ T → mean v ∉ T → ¬ Makeable F s (staged N T I) (made u v)) ∧ ∃ U, Reach F s (staged N T I) U ∧ N ≤ tot (cnt U) ∧ TGap T U := by
  have refused : ∀ u v, mean u ∈ T → mean v ∉ T → ¬ Makeable F s (staged N T I) (made u v) := by
    rintro u v hu hv ⟨R, r, h⟩
    induction r with
    | start => exact no_made u v h
    | @act R m n p r a hp ih =>
      rcases Finset.mem_insert.1 h with h | h
      · injection h with h1 h2
        have q := mem_und.1 hp; rw [← h1, ← h2] at q
        have hm : m ∈ T := by rw [← q.1.1.2]; exact hu
        have hn : n ∉ T := by rw [← q.1.2.2]; exact hv
        rcases St.phase r with k | ⟨k, g⟩
        · exact hn (St.kind R r k m n p a.1 (a.2.resolve_right fun h => by omega).2 hp hm)
        · exact hn ((top_iffT g n).1 ((a.2.resolve_left fun h => by omega).2.1 ((top_iffT g m).2 hm)))
      · exact ih h
  refine ⟨fair_staged St.fair, ?_, demand_of fun R r u v hu hv b mk => ?_, refused, ?_⟩
  · obtain ⟨m, n, p, b, i, hp⟩ := St.goes _ Reach.start (by rw [show cnt (S s) = s from funext cnt_S]; exact St.low)
    exact acts_of ⟨_, Reach.act Reach.start ⟨b, Or.inl ⟨by rw [show cnt (S s) = s from funext cnt_S]; exact St.low, i⟩⟩ hp, Finset.mem_insert_self _ _⟩
  · have ok : mean u ∈ T → mean v ∈ T := fun h => by_contra fun h' => refused u v h h' mk
    obtain ⟨U, l, hN, g⟩ := St.to_gap _ R r rfl
    have rU := reach_later r l
    by_cases tw : mean u + mean v ∈ T
    · exact ⟨U, l, allowT g hN ok (Or.inl tw)⟩
    by_cases w1 : 1 ≤ cnt U (mean u + mean v)
    · obtain ⟨V, l', h1, h2⟩ := St.raise tw (cnt U (mean u + mean v) + 1) _ U rU hN g w1 rfl
      have hN' := le_trans hN (tot_later l')
      exact ⟨V, later_trans l l', allowT ((St.phase (reach_later rU l')).resolve_left (by omega)).2 hN' ok (Or.inr fun t ht => by rw [h2]; exact h1 t ht)⟩
    · exact ⟨U, l, allowT g hN ok (Or.inr fun t ht => by have := g.2 t ht; omega)⟩
  · obtain ⟨U, l, hN, g⟩ := St.to_gap _ _ Reach.start rfl
    exact ⟨U, reach_later Reach.start l, hN, g⟩
end stage

/-! ### A start with a triangle: raise every meaning that is on one -/
section lines
variable {P D : Finset M} {R : Finset (Item M)}
def ind (P : Finset M) (m : M) : ℕ := if m ∈ P then 1 else 0
theorem ind_mem {m : M} (h : m ∈ P) : ind P m = 1 := if_pos h
theorem ind_not {m : M} (h : m ∉ P) : ind P m = 0 := if_neg h
theorem mem_ind {m : M} (h : 1 ≤ ind P m) : m ∈ P := by by_contra k; rw [ind_not k] at h; omega
theorem tot_ind (P : Finset M) : tot (ind P) = P.card := by unfold tot ind; simp
/-- the meanings of the start that are the sum of two others of the start -/
def lam (F : Frame M) (P : Finset M) : Finset M := P.filter fun p => ∃ q ∈ P, ∃ r ∈ P, F.B q r = 1 ∧ q + r = p
/-- the first stage: u with v when their sum is there exactly once -/
def I1 : (M → ℕ) → M → M → Prop := fun c u v => 1 ≤ c u ∧ 1 ≤ c v ∧ c (u + v) = 1
theorem fair_I1 : Fair F I1 := by
  intro a c u v h; unfold I1; simp only [← turn_add, turn_turn]; exact h
theorem tri_mem {q r : M} (hq : q ∈ P) (hr : r ∈ P) (b : F.B q r = 1) (h : q + r ∈ P) : q ∈ lam F P ∧ r ∈ lam F P ∧ q + r ∈ lam F P := by
  have b' : F.B r q = 1 := by rw [F.symm]; exact b
  refine ⟨Finset.mem_filter.2 ⟨hq, r, hr, q + r, h, ?_, ?_⟩, Finset.mem_filter.2 ⟨hr, q, hq, q + r, h, ?_, ?_⟩, Finset.mem_filter.2 ⟨h, q, hq, r, hr, b, rfl⟩⟩
  · rw [F.add, F.self, add_zero]; exact b'
  · rw [add_comm q r, ← add_assoc, F.two, zero_add]
  · rw [F.add, F.self, zero_add]; exact b
  · rw [← add_assoc, F.two, zero_add]
theorem line_counts (hs : s = ind P) (r : Reach F s (staged (P.card + (lam F P).card) (lam F P) I1) R) (h : tot (cnt R) ≤ P.card + (lam F P).card) :
    ∃ D ⊆ lam F P, cnt R = fun m => ind P m + ind D m := by
  induction r with
  | start => exact ⟨∅, Finset.empty_subset _, funext fun m => by rw [cnt_S, hs, ind_not (Finset.not_mem_empty m), add_zero]⟩
  | @act R m n p r a hp ih =>
    rw [tot_act hp] at h
    obtain ⟨D, sub, e⟩ := ih (by omega)
    obtain ⟨h1, h2, h3⟩ := (a.2.resolve_right fun k => by omega).2
    rw [e] at h1 h2 h3; simp only at h1 h2 h3
    have inP : ∀ {x}, 1 ≤ ind P x + ind D x → x ∈ P := by
      intro x hx; by_cases k : x ∈ P
      · exact k
      · rw [ind_not k, zero_add] at hx; exact (Finset.mem_filter.1 (sub (mem_ind hx))).1
    have wP := inP (x := m + n) (by omega)
    have wD : m + n ∉ D := fun k => by rw [ind_mem wP, ind_mem k] at h3; omega
    refine ⟨insert (m + n) D, Finset.insert_subset (tri_mem (inP h1) (inP h2) a.1 wP).2.2 sub, funext fun x => ?_⟩
    rw [cnt_insert hp, e]; simp only
    by_cases k : x = m + n
    · rw [if_pos k, k, ind_not wD, ind_mem (Finset.mem_insert_self _ _)]
    · rw [if_neg k, add_zero]; congr 1; unfold ind; simp only [Finset.mem_insert, k, false_or]
theorem tot_two (P D : Finset M) : tot (fun m => ind P m + ind D m) = P.card + D.card := by
  rw [← tot_ind P, ← tot_ind D]; exact Finset.sum_add_distrib
theorem line_stage (hs : s = ind P) (ne : (lam F P).Nonempty) : Stage F s (lam F P) (P.card + (lam F P).card) I1 := by
  have s1 : ∀ {m}, m ∈ P → s m = 1 := fun h => by rw [hs]; exact ind_mem h
  have st0 : ∀ {R m}, Reach F s (staged (P.card + (lam F P).card) (lam F P) I1) R → m ∈ P → start m 0 ∈ R := fun r h => S_sub r (mem_S.2 ⟨_, 0, by rw [s1 h]; omega, rfl⟩)
  refine ⟨fair_I1, ne, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hs, tot_ind]; have := Finset.card_pos.2 ne; omega
  · intro R r h
    obtain ⟨D, sub, e⟩ := line_counts hs r (by omega)
    rw [e, tot_two] at h
    obtain ⟨f, hf, nf⟩ : ∃ f ∈ lam F P, f ∉ D := by
      by_contra k; push_neg at k; have := Finset.card_le_card (show lam F P ⊆ D from k); omega
    obtain ⟨fP, q, hq, u, hu, b, rfl⟩ := Finset.mem_filter.1 hf
    have c1 : cnt R (q + u) = 1 := by rw [e]; simp only; rw [ind_mem fP, ind_not nf]
    refine ⟨q, u, (start q 0, start u 0), b, ⟨?_, ?_, c1⟩, mem_und.2 ⟨⟨⟨st0 r hq, rfl⟩, st0 r hu, rfl⟩, fun k => ?_⟩⟩
    · have := s_le r q; rw [s1 hq] at this; exact this
    · have := s_le r u; rw [s1 hu] at this; exact this
    · have two : ({start (q + u) 0, made (start q 0) (start u 0)} : Finset (Item M)).card ≤ cnt R (q + u) := Finset.card_le_card (by
        intro i hi; rcases Finset.mem_insert.1 hi with rfl | hi
        · exact Finset.mem_filter.2 ⟨st0 r fP, rfl⟩
        · rw [Finset.mem_singleton.1 hi]; exact Finset.mem_filter.2 ⟨k, rfl⟩)
      rw [Finset.card_pair (by intro h; cases h), c1] at two; omega
  · intro R r h m n p b i _ _
    obtain ⟨D, sub, e⟩ := line_counts hs r (by omega)
    obtain ⟨h1, h2, h3⟩ := i; rw [e] at h1 h2 h3; simp only at h1 h2 h3
    have inP : ∀ {x}, 1 ≤ ind P x + ind D x → x ∈ P := by
      intro x hx; by_cases k : x ∈ P
      · exact k
      · rw [ind_not k, zero_add] at hx; exact (Finset.mem_filter.1 (sub (mem_ind hx))).1
    exact (tri_mem (inP h1) (inP h2) b (inP (by omega))).2.1
  · intro R r h
    obtain ⟨D, sub, e⟩ := line_counts hs r (by omega)
    rw [e, tot_two] at h
    obtain rfl := Finset.eq_of_subset_of_card_le sub (by omega)
    refine ⟨fun t ht m hm => ?_, fun t ht => ?_⟩
    · rw [e]; simp only; rw [ind_mem ht, ind_mem (Finset.mem_filter.1 ht).1, ind_not hm]
      have : ind P m ≤ 1 := by unfold ind; split_ifs <;> omega
      omega
    · rw [e]; simp only; rw [ind_mem ht, ind_mem (Finset.mem_filter.1 ht).1]
  · intro R r hN g t ht w nw w1 least
    obtain ⟨tP, q, hq, u, hu, b, e⟩ := Finset.mem_filter.1 ht
    have m3 := tri_mem hq hu b (by rw [e]; exact tP)
    have ba : F.B u q = 1 := by rw [F.symm]; exact b
    have e1 : u + q = t := by rw [add_comm]; exact e
    have bt : F.B u t = 1 := by rw [← e, F.add, F.self, add_zero]; exact ba
    have e2 : u + t = q := by rw [← e, add_comm q u, ← add_assoc, F.two, zero_add]
    have wt : w ≠ t := fun h => nw (h ▸ ht); have wq : w ≠ q := fun h => nw (h ▸ m3.1)
    rcases und_or (R := R) u q with ⟨p, hp⟩ | f1
    · obtain ⟨l, c1, c2⟩ := act_one ba (allowT g hN (fun _ => m3.1) (Or.inl (by rw [e1]; exact ht))) hp
      rw [e1] at c1 c2; exact ⟨_, l, c1.ge, c2 w wt⟩
    rcases und_or (R := R) u t with ⟨p, hp⟩ | f2
    · obtain ⟨l, c1, c2⟩ := act_one bt (allowT g hN (fun _ => ht) (Or.inl (by rw [e2]; exact m3.1))) hp
      rw [e2] at c1 c2
      have k := mem_und.1 hp
      have hz := (fresh r (z := made p.1 p.2) (v := p.1) k.2).2
      have ez : mean (made p.1 p.2) = q := by show mean p.1 + mean p.2 = q; rw [k.1.1.2, k.1.2.2, e2]
      have hN' := le_trans hN (tot_later l)
      have g' : TGap (lam F P) (insert (made p.1 p.2) R) := by
        refine ⟨fun x hx m hm => ?_, fun x hx => le_trans (g.2 x hx) (le_later l x)⟩
        rw [c2 m fun h => hm (h ▸ m3.1)]; exact lt_of_lt_of_le (g.1 x hx m hm) (le_later l x)
      obtain ⟨l', d1, d2⟩ := act_one (p := (p.1, made p.1 p.2)) ba (allowT g' hN' (fun _ => m3.1) (Or.inl (by rw [e1]; exact ht)))
        (mem_und.2 ⟨⟨⟨Finset.mem_insert_of_mem k.1.1.1, k.1.1.2⟩, Finset.mem_insert_self _ _, ez⟩, hz⟩)
      rw [e1] at d1 d2
      have tq : t ≠ q := by rw [← e]; exact (sum_ne b).1
      exact ⟨_, later_trans l l', by rw [d1, c2 t tq], by rw [d2 w wt, c2 w wq]⟩
    · exfalso
      have h1 := enough r _ (full_of f1); have h2 := enough r _ (full_of f2)
      rw [card_all, e1, s1 tP] at h1; rw [card_all, e2, s1 hq] at h2
      have u1 : 1 ≤ cnt R u := by have := s_le r u; rw [s1 hu] at this; exact this
      have := Nat.le_mul_of_pos_left (cnt R q) u1; have := Nat.le_mul_of_pos_left (cnt R t) u1; omega
theorem line_withholds (hs : s = ind P) (ne : (lam F P).Nonempty)
    (join : ∀ u ∈ P, ∀ v ∈ P, Relation.ReflTransGen (fun a b => a ∈ P ∧ b ∈ P ∧ F.B a b = 1) u v)
    (gap : ∃ a ∈ P, ∃ b ∈ P, F.B a b = 1 ∧ a + b ∉ P) : ∃ L, Fair F L ∧ Acts F s L ∧ NoneShutOut F s L ∧ Withholds F s L := by
  have St := line_stage (F := F) hs ne
  obtain ⟨f, a, N, no, U, rU, hN, g⟩ := St.gives
  have sP : ∀ {m}, m ∈ P → start m 0 ∈ S s := fun h => mem_S.2 ⟨_, 0, by rw [hs, ind_mem h]; omega, rfl⟩
  refine ⟨_, f, a, N, ?_⟩
  by_cases all : ∀ m ∈ P, m ∈ lam F P
  · -- every start meaning is on a triangle: a sum that is not there is not on top
    obtain ⟨u, hu, v, hv, b, nP⟩ := gap
    have hw : u + v ∉ lam F P := fun h => nP (Finset.mem_filter.1 h).1
    have nU : made (start u 0) (start v 0) ∉ U ∨ made (start u 0) (start v 0) ∈ U := (em _).symm
    have mk : Makeable F s (staged (P.card + (lam F P).card) (lam F P) I1) (made (start u 0) (start v 0)) := by
      -- at the first record with the triangle meanings on top, the sum is not there
      obtain ⟨V, l, hV⟩ := N U rU (start u 0) ⟨_, Reach.start, sP hu⟩
      rcases nU with k | k
      · by_cases z : cnt U (u + v) + 1 < 2
        · refine ⟨_, Reach.act (p := (start u 0, start v 0)) rU ⟨b, allowT g hN (fun _ => all v hv) (Or.inr fun t ht => by have := g.2 t ht; show cnt U (u + v) + 1 < _; omega)⟩
            (mem_und.2 ⟨⟨⟨S_sub rU (sP hu), rfl⟩, S_sub rU (sP hv), rfl⟩, k⟩), Finset.mem_insert_self _ _⟩
        · obtain ⟨W, l, h1, h2⟩ := St.raise hw (cnt U (u + v) + 1) _ U rU hN g (by omega) rfl
          have rW := reach_later rU l; have hN' := le_trans hN (tot_later l)
          by_cases k' : made (start u 0) (start v 0) ∈ W
          · exact ⟨W, rW, k'⟩
          · exact ⟨_, Reach.act (p := (start u 0, start v 0)) rW ⟨b, allowT ((St.phase rW).resolve_left (by omega)).2 hN' (fun _ => all v hv) (Or.inr fun t ht => by rw [h2]; exact h1 t ht)⟩
              (mem_und.2 ⟨⟨⟨S_sub rW (sP hu), rfl⟩, S_sub rW (sP hv), rfl⟩, k'⟩), Finset.mem_insert_self _ _⟩
      · exact ⟨U, rU, k⟩
    exact ⟨start u 0, _, ⟨_, Reach.start, sP hu⟩, mk, by show F.B u (u + v) = 1; rw [F.add, F.self, zero_add]; exact b, no _ _ (all u hu) hw⟩
  · push_neg at all; obtain ⟨m, hm, nm⟩ := all
    obtain ⟨t, ht⟩ := ne
    have edge : ∃ t ∈ lam F P, ∃ n ∈ P, n ∉ lam F P ∧ F.B t n = 1 := by
      by_contra none; push_neg at none
      have : m ∈ lam F P := by
        have j := join t (Finset.mem_filter.1 ht).1 m hm
        clear nm hm
        induction j with
        | refl => exact ht
        | @tail x y _ e ih => by_contra k; exact none x ih y e.2.1 k e.2.2
      exact nm this
    obtain ⟨t, ht, n, hn, nn, b⟩ := edge
    exact ⟨start t 0, start n 0, ⟨_, Reach.start, sP (Finset.mem_filter.1 ht).1⟩, ⟨_, Reach.start, sP hn⟩, b, no _ _ ht nn⟩
end lines

/-! ### No triangle, but a sum that two pairs make: it is the one meaning on two lines -/
section hubs
variable {P D : Finset M} {R : Finset (Item M)}
/-- a second pair with the same sum -/
def Second (F : Frame M) (c : M → ℕ) (u v : M) : Prop := ∃ a b, c a = 1 ∧ c b = 1 ∧ F.B a b = 1 ∧ a + b = u + v ∧ a ≠ u ∧ a ≠ v
def Hub (F : Frame M) (c : M → ℕ) : Prop := ∃ u v, c u = 1 ∧ c v = 1 ∧ F.B u v = 1 ∧ c (u + v) = 1 ∧ Second F c u v
/-- the first stage: two that are there once, whose sum another pair makes too; finish a sum that is there once before the next -/
def I2 (F : Frame M) : (M → ℕ) → M → M → Prop := fun c u v => c u = 1 ∧ c v = 1 ∧ Second F c u v ∧ (c (u + v) = 1 ∨ (c (u + v) = 0 ∧ ¬ Hub F c))
theorem second_turn {c : M → ℕ} {u v : M} (a : M) (h : Second F c u v) : Second F (fun m => c (turn F a m)) (turn F a u) (turn F a v) := by
  obtain ⟨x, y, h1, h2, h3, h4, h5, h6⟩ := h
  have inj : ∀ {p q}, turn F a p = turn F a q → p = q := fun h => by have := congrArg (turn F a) h; rwa [turn_turn, turn_turn] at this
  exact ⟨turn F a x, turn F a y, by simp only [turn_turn]; exact h1, by simp only [turn_turn]; exact h2, by rw [turn_B]; exact h3, by rw [← turn_add, ← turn_add, h4], fun h => h5 (inj h), fun h => h6 (inj h)⟩
theorem hub_turn {c : M → ℕ} (a : M) (h : Hub F c) : Hub F fun m => c (turn F a m) := by
  obtain ⟨u, v, h1, h2, h3, h4, h5⟩ := h
  exact ⟨turn F a u, turn F a v, by simp only [turn_turn]; exact h1, by simp only [turn_turn]; exact h2, by rw [turn_B]; exact h3, by simp only [← turn_add, turn_turn]; exact h4, second_turn a h5⟩
theorem fair_I2 : Fair F (I2 F) := by
  intro a c u v h; unfold I2; simp only [← turn_add, turn_turn]
  refine ⟨h.1, h.2.1, second_turn a h.2.2.1, h.2.2.2.imp id fun k => ⟨k.1, fun h => k.2 ?_⟩⟩
  have := hub_turn (F := F) a h; simpa only [turn_turn] using this
/-- the sums that two pairs of the start make -/
def hubs (F : Frame M) (P : Finset M) : Finset M := Finset.univ.filter fun w => ∃ a ∈ P, ∃ b ∈ P, ∃ c ∈ P, ∃ d ∈ P, F.B a b = 1 ∧ F.B c d = 1 ∧ a + b = w ∧ c + d = w ∧ c ≠ a ∧ c ≠ b
theorem tot_three (P D : Finset M) (w : M) : tot (fun m => ind P m + 2 * ind D m) = P.card + 2 * D.card ∧
    tot (fun m => ind P m + 2 * ind D m + if m = w then 1 else 0) = P.card + 2 * D.card + 1 := by
  have h : tot (fun m => ind P m + 2 * ind D m) = P.card + 2 * D.card := by
    rw [← tot_ind P, ← tot_ind D]; unfold tot; rw [Finset.sum_add_distrib, Finset.mul_sum]
  refine ⟨h, ?_⟩
  rw [← h]; unfold tot; rw [Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ w, if_pos (Finset.mem_univ _)]
variable (F P) in
/-- where a run of the first stage can be -/
def HA (R : Finset (Item M)) (D : Finset M) : Prop := D ⊆ hubs F P ∧ cnt R = fun m => ind P m + 2 * ind D m
variable (F P) in
def HB (R : Finset (Item M)) (D : Finset M) (w : M) : Prop := D ⊆ hubs F P ∧ w ∈ hubs F P ∧ w ∉ D ∧ cnt R = fun m => ind P m + 2 * ind D m + if m = w then 1 else 0
theorem hub_not (no3 : ∀ a ∈ P, ∀ b ∈ P, F.B a b = 1 → a + b ∉ P) {w : M} (h : w ∈ hubs F P) : w ∉ P := by
  obtain ⟨_, a, ha, b, hb, _, _, _, _, ab, _, e, _⟩ := Finset.mem_filter.1 h; rw [← e]; exact no3 a ha b hb ab
theorem one_A (no3 : ∀ a ∈ P, ∀ b ∈ P, F.B a b = 1 → a + b ∉ P) (sub : D ⊆ hubs F P) {m : M} : ind P m + 2 * ind D m = 1 ↔ m ∈ P := by
  constructor
  · intro h; by_contra k; rw [ind_not k] at h; unfold ind at h; split_ifs at h <;> omega
  · intro h; rw [ind_mem h, ind_not fun k => hub_not no3 (sub k) h]
theorem one_B (no3 : ∀ a ∈ P, ∀ b ∈ P, F.B a b = 1 → a + b ∉ P) (sub : D ⊆ hubs F P) {w : M} (hw : w ∈ hubs F P) (nD : w ∉ D) {m : M} :
    (ind P m + 2 * ind D m + if m = w then 1 else 0) = 1 ↔ m ∈ P ∨ m = w := by
  by_cases k : m = w
  · subst k; rw [if_pos rfl, ind_not (hub_not no3 hw), ind_not nD]; simp
  · rw [if_neg k, add_zero, one_A no3 sub]; simp [k]
/-- what the first stage allows -/
theorem step_A (no3 : ∀ a ∈ P, ∀ b ∈ P, F.B a b = 1 → a + b ∉ P) (h : HA F P R D) {m n : M} (b : F.B m n = 1) (i : I2 F (cnt R) m n) :
    m ∈ P ∧ n ∈ P ∧ m + n ∈ hubs F P ∧ m + n ∉ D := by
  obtain ⟨sub, e⟩ := h
  obtain ⟨h1, h2, ⟨x, y, k1, k2, k3, k4, k5, k6⟩, h4⟩ := i
  rw [e] at h1 h2 k1 k2 h4; simp only at h1 h2 k1 k2 h4
  have hm := (one_A no3 sub).1 h1; have hn := (one_A no3 sub).1 h2; have hx := (one_A no3 sub).1 k1; have hy := (one_A no3 sub).1 k2
  refine ⟨hm, hn, Finset.mem_filter.2 ⟨Finset.mem_univ _, m, hm, n, hn, x, hx, y, hy, b, k3, rfl, k4, k5, k6⟩, fun k => ?_⟩
  rw [ind_not (no3 m hm n hn b), ind_mem k] at h4; rcases h4 with h | h <;> omega
theorem step_B (no3 : ∀ a ∈ P, ∀ b ∈ P, F.B a b = 1 → a + b ∉ P) {w : M} (h : HB F P R D w) {m n : M} (b : F.B m n = 1) (i : I2 F (cnt R) m n) :
    m ∈ P ∧ n ∈ P ∧ m + n = w := by
  obtain ⟨sub, hw, nD, e⟩ := h
  have o := fun {m} => one_B (m := m) no3 sub hw nD
  have hub : Hub F (cnt R) := by
    obtain ⟨_, a, ha, b, hb, c, hc, d, hd, ab, cd, e1, e2, n1, n2⟩ := Finset.mem_filter.1 hw
    rw [e]
    exact ⟨a, b, o.2 (Or.inl ha), o.2 (Or.inl hb), ab, o.2 (Or.inr e1), c, d, o.2 (Or.inl hc), o.2 (Or.inl hd), cd, by rw [e1, e2], n1, n2⟩
  obtain ⟨h1, h2, ⟨x, y, k1, k2, k3, k4, k5, k6⟩, h4⟩ := i
  have h4 := h4.resolve_right fun k => k.2 hub
  rw [e] at h1 h2 k1 k2 h4
  have hm := o.1 h1; have hn := o.1 h2; have hx := o.1 k1; have hy := o.1 k2
  have c2 : ∀ {p q r : M}, p + q = r → q = r + p := fun {p q r} h => by rw [← h, add_comm p q, add_assoc, F.two, add_zero]
  rcases o.1 h4 with z | z
  · -- the sum is a start meaning: then w is on both lines, and the two pairs are one
    exfalso
    rcases hm with hm | rfl
    · rcases hn with hn | rfl
      · exact no3 m hm n hn b z
      · rcases hx with hx | rfl
        · rcases hy with hy | rfl
          · exact no3 x hx y hy k3 (by rw [k4]; exact z)
          · exact k5 (add_right_cancel k4)
        · exact k6 rfl
    · rcases hx with hx | rfl
      · rcases hy with hy | rfl
        · exact no3 x hx y hy k3 (by rw [k4]; exact z)
        · exact k6 (add_left_cancel ((add_comm _ _).trans k4))
      · exact k5 rfl
  · have ne := sum_ne b
    exact ⟨hm.resolve_right fun h => ne.1 (z.trans h.symm), hn.resolve_right fun h => ne.2 (z.trans h.symm), z⟩
theorem hub_counts (hs : s = ind P) (no3 : ∀ a ∈ P, ∀ b ∈ P, F.B a b = 1 → a + b ∉ P)
    (r : Reach F s (staged (P.card + 2 * (hubs F P).card) (hubs F P) (I2 F)) R) (h : tot (cnt R) ≤ P.card + 2 * (hubs F P).card) :
    (∃ D, HA F P R D) ∨ ∃ D w, HB F P R D w := by
  induction r with
  | start => exact Or.inl ⟨∅, Finset.empty_subset _, funext fun m => by rw [cnt_S, hs, ind_not (Finset.not_mem_empty m)]; rfl⟩
  | @act R m n p r a hp ih =>
    rw [tot_act hp] at h
    have i := (a.2.resolve_right fun k => by omega).2
    rcases ih (by omega) with ⟨D, k⟩ | ⟨D, w, k⟩
    · obtain ⟨_, _, hw, nD⟩ := step_A no3 k a.1 i
      exact Or.inr ⟨D, m + n, k.1, hw, nD, funext fun x => by rw [cnt_insert hp, k.2]⟩
    · obtain ⟨_, _, e⟩ := step_B no3 k a.1 i
      refine Or.inl ⟨insert w D, Finset.insert_subset k.2.1 k.1, funext fun x => ?_⟩
      rw [cnt_insert hp, k.2.2.2, e]; simp only
      by_cases z : x = w
      · rw [if_pos z, z, ind_not k.2.2.1, ind_mem (Finset.mem_insert_self _ _)]
      · rw [if_neg z]; unfold ind; simp only [Finset.mem_insert, z, false_or, add_zero]
theorem hub_stage (hs : s = ind P) (no3 : ∀ a ∈ P, ∀ b ∈ P, F.B a b = 1 → a + b ∉ P) (ne : (hubs F P).Nonempty) :
    Stage F s (hubs F P) (P.card + 2 * (hubs F P).card) (I2 F) := by
  have s1 : ∀ {m}, m ∈ P → s m = 1 := fun h => by rw [hs]; exact ind_mem h
  have st0 : ∀ {R m}, Reach F s (staged (P.card + 2 * (hubs F P).card) (hubs F P) (I2 F)) R → m ∈ P → start m 0 ∈ R := fun r h => S_sub r (mem_S.2 ⟨_, 0, by rw [s1 h]; omega, rfl⟩)
  have pos := Finset.card_pos.2 ne
  refine ⟨fair_I2, ne, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hs, tot_ind]; omega
  · intro R r h
    rcases hub_counts hs no3 r (by omega) with ⟨D, sub, e⟩ | ⟨D, w, sub, hw, nD, e⟩
    · rw [e, (tot_three P D 0).1] at h
      obtain ⟨w, hw, nD⟩ : ∃ w ∈ hubs F P, w ∉ D := by
        by_contra k; push_neg at k; have := Finset.card_le_card (show hubs F P ⊆ D from k); omega
      obtain ⟨_, a, ha, b, hb, c, hc, d, hd, ab, cd, e1, e2, n1, n2⟩ := Finset.mem_filter.1 hw
      have o := fun {m} => one_A (m := m) no3 sub
      have c0 : cnt R w = 0 := by rw [e]; simp only; rw [ind_not (hub_not no3 hw), ind_not nD]
      have nh : ¬ Hub F (cnt R) := by
        rintro ⟨u, v, h1, h2, h3, h4, _⟩; rw [e] at h1 h2 h4; exact no3 u (o.1 h1) v (o.1 h2) h3 (o.1 h4)
      refine ⟨a, b, (start a 0, start b 0), ab, ⟨by rw [e]; exact o.2 ha, by rw [e]; exact o.2 hb, ⟨c, d, by rw [e]; exact o.2 hc, by rw [e]; exact o.2 hd, cd, by rw [e1, e2], n1, n2⟩, Or.inr ⟨by rw [e1]; exact c0, nh⟩⟩,
        mem_und.2 ⟨⟨⟨st0 r ha, rfl⟩, st0 r hb, rfl⟩, fun k => ?_⟩⟩
      have := cnt_pos k; rw [show mean (made (start a 0) (start b 0)) = w from e1, c0] at this; omega
    · obtain ⟨_, a, ha, b, hb, c, hc, d, hd, ab, cd, e1, e2, n1, n2⟩ := Finset.mem_filter.1 hw
      have o := fun {m} => one_B (m := m) no3 sub hw nD
      have c1 : cnt R w = 1 := by rw [e]; exact o.2 (Or.inr rfl)
      have ad : a ≠ d := by
        rintro rfl; have : c + a = a + b := by rw [e2, e1]
        rw [add_comm c a] at this; exact n2 (add_left_cancel this)
      by_cases k : made (start a 0) (start b 0) ∈ R
      · refine ⟨c, d, (start c 0, start d 0), cd, ⟨by rw [e]; exact o.2 (Or.inl hc), by rw [e]; exact o.2 (Or.inl hd), ⟨a, b, by rw [e]; exact o.2 (Or.inl ha), by rw [e]; exact o.2 (Or.inl hb), ab, by rw [e1, e2], n1.symm, ad⟩, Or.inl (by rw [e2]; exact c1)⟩,
          mem_und.2 ⟨⟨⟨st0 r hc, rfl⟩, st0 r hd, rfl⟩, fun k' => ?_⟩⟩
        have two : ({made (start a 0) (start b 0), made (start c 0) (start d 0)} : Finset (Item M)).card ≤ cnt R w := Finset.card_le_card (by
          intro i hi; rcases Finset.mem_insert.1 hi with rfl | hi
          · exact Finset.mem_filter.2 ⟨k, e1⟩
          · rw [Finset.mem_singleton.1 hi]; exact Finset.mem_filter.2 ⟨k', e2⟩)
        rw [Finset.card_pair (by intro h; injection h with h _; injection h with h; exact n1 h.symm), c1] at two; omega
      · exact ⟨a, b, (start a 0, start b 0), ab, ⟨by rw [e]; exact o.2 (Or.inl ha), by rw [e]; exact o.2 (Or.inl hb), ⟨c, d, by rw [e]; exact o.2 (Or.inl hc), by rw [e]; exact o.2 (Or.inl hd), cd, by rw [e1, e2], n1, n2⟩, Or.inl (by rw [e1]; exact c1)⟩,
          mem_und.2 ⟨⟨⟨st0 r ha, rfl⟩, st0 r hb, rfl⟩, k⟩⟩
  · intro R r h m n p b i _ hm
    rcases hub_counts hs no3 r (by omega) with ⟨D, k⟩ | ⟨D, w, k⟩
    · exact absurd (step_A no3 k b i).1 (hub_not no3 hm)
    · exact absurd (step_B no3 k b i).1 (hub_not no3 hm)
  · intro R r h
    rcases hub_counts hs no3 r (by omega) with ⟨D, sub, e⟩ | ⟨D, w, sub, hw, nD, e⟩
    · rw [e, (tot_three P D 0).1] at h
      obtain rfl := Finset.eq_of_subset_of_card_le sub (by omega)
      refine ⟨fun t ht m hm => ?_, fun t ht => ?_⟩
      · rw [e]; simp only; rw [ind_mem ht, ind_not (hub_not no3 ht), ind_not hm]
        have : ind P m ≤ 1 := by unfold ind; split_ifs <;> omega
        omega
      · rw [e]; simp only; rw [ind_mem ht]; omega
    · rw [e, (tot_three P D w).2] at h; omega
  · intro R r hN g t ht w nw w1 least
    obtain ⟨_, a, ha, b, hb, c, hc, d, hd, ab, cd, e1, e2, n1, n2⟩ := Finset.mem_filter.1 ht
    have nT : ∀ {m : M}, m ∈ P → m ∉ hubs F P := fun h k => hub_not no3 k h
    have p1 : ∀ {m : M}, m ∈ P → 1 ≤ cnt R m := fun {m} h => by have := s_le r m; rwa [s1 h] at this
    have wt : w ≠ t := fun h => nw (h ▸ ht)
    have ba : F.B b a = 1 := by rw [F.symm]; exact ab
    have dc : F.B d c = 1 := by rw [F.symm]; exact cd
    have e1' : b + a = t := by rw [add_comm]; exact e1
    have e2' : d + c = t := by rw [add_comm]; exact e2
    have direct : ∀ x y, x ∈ P → F.B x y = 1 → x + y = t → (∃ p, p ∈ und R x y) → ∃ U, Later F (staged (P.card + 2 * (hubs F P).card) (hubs F P) (I2 F)) R U ∧ cnt R t + 1 ≤ cnt U t ∧ cnt U w = cnt R w := by
      rintro x y hx xy e ⟨p, hp⟩
      obtain ⟨l, c1, c2⟩ := act_one xy (allowT g hN (fun h => absurd h (nT hx)) (Or.inl (by rw [e]; exact ht))) hp
      rw [e] at c1 c2; exact ⟨_, l, c1.ge, c2 w wt⟩
    rcases und_or (R := R) a b with h | f1
    · exact direct a b ha ab e1 h
    rcases und_or (R := R) b a with h | f2
    · exact direct b a hb ba e1' h
    rcases und_or (R := R) c d with h | f3
    · exact direct c d hc cd e2 h
    -- three kinds of pair are done, so t is well above a and b
    have ne : a ≠ b := by rintro rfl; rw [F.self] at ab; exact absurd ab (by decide)
    have d1 : Disjoint (all R a b) (all R b a) := by
      rw [Finset.disjoint_left]; intro p h h'; exact ne ((mem_all.1 h).1.2.symm.trans (mem_all.1 h').1.2)
    have d2 : Disjoint (all R a b ∪ all R b a) (all R c d) := by
      rw [Finset.disjoint_left]; intro p h h'; have k := (mem_all.1 h').1.2
      rcases Finset.mem_union.1 h with h | h
      · exact n1 (k.symm.trans (mem_all.1 h).1.2)
      · exact n2 (k.symm.trans (mem_all.1 h).1.2)
    have big := enough (m := a) (n := b) r (all R a b ∪ all R b a ∪ all R c d) (by
      intro p h; rcases Finset.mem_union.1 h with h | h
      · rcases Finset.mem_union.1 h with h | h
        · exact full_of f1 p h
        · have := full_of f2 p h; exact ⟨this.1, by rw [this.2, add_comm]⟩
      · have := full_of f3 p h; exact ⟨this.1, by rw [this.2, e1, e2]⟩)
    rw [Finset.card_union_of_disjoint d2, Finset.card_union_of_disjoint d1, card_all, card_all, card_all, e1] at big
    have cd1 := Nat.mul_le_mul (p1 hc) (p1 hd)
    have core : ∀ x y, x ∈ P → y ∈ P → F.B x y = 1 → x + y = t → x ≠ w → 2 * (cnt R x * cnt R y) + 1 ≤ cnt R t → ∃ U, Later F (staged (P.card + 2 * (hubs F P).card) (hubs F P) (I2 F)) R U ∧ cnt R t + 1 ≤ cnt U t ∧ cnt U w = cnt R w := by
      intro x y hx hy xy e xw big
      have yx : F.B y x = 1 := by rw [F.symm]; exact xy
      have e' : y + x = t := by rw [add_comm]; exact e
      have yt : F.B y t = 1 := by rw [← e', F.add, F.self, zero_add]; exact yx
      have e3 : y + t = x := by rw [← e', ← add_assoc, F.two, zero_add]
      have m1 := Nat.le_mul_of_pos_right (cnt R x) (p1 hy)
      have some : ∃ p, p ∈ und R y t := by
        rcases und_or (R := R) y t with h | f
        · exact h
        · exfalso; have h := enough r _ (full_of f); rw [card_all, e3] at h
          have := Nat.le_mul_of_pos_left (cnt R t) (p1 hy); have := p1 hx; omega
      obtain ⟨p, hp⟩ := some
      obtain ⟨l, c1, c2⟩ := act_one yt (allowT g hN (fun h => absurd h (nT hy)) (Or.inr fun z hz => by rw [e3]; have := least z hz; have := p1 hx; omega)) hp
      rw [e3] at c1 c2
      have q := mem_und.1 hp
      have hz := (fresh r (z := made p.1 p.2) (v := p.1) q.2).2
      have ez : mean (made p.1 p.2) = x := by show mean p.1 + mean p.2 = x; rw [q.1.1.2, q.1.2.2, e3]
      have hN' := le_trans hN (tot_later l)
      have g' : TGap (hubs F P) (insert (made p.1 p.2) R) := by
        refine ⟨fun z hz m hm => ?_, fun z hz => le_trans (g.2 z hz) (le_later l z)⟩
        by_cases k : m = x
        · rw [k, c1]; have := least z hz; have := le_later l z; have := p1 hx; omega
        · rw [c2 m k]; exact lt_of_lt_of_le (g.1 z hz m hm) (le_later l z)
      obtain ⟨l', d1, d2⟩ := act_one (p := (p.1, made p.1 p.2)) yx (allowT g' hN' (fun h => absurd h (nT hy)) (Or.inl (by rw [e']; exact ht)))
        (mem_und.2 ⟨⟨⟨Finset.mem_insert_of_mem q.1.1.1, q.1.1.2⟩, Finset.mem_insert_self _ _, ez⟩, hz⟩)
      rw [e'] at d1 d2
      have tx : t ≠ x := fun h => nT hx (h ▸ ht)
      exact ⟨_, later_trans l l', by rw [d1, c2 t tx], by rw [d2 w wt, c2 w xw.symm]⟩
    by_cases aw : a = w
    · exact core b a hb ha ba e1' (fun h => ne (aw.trans h.symm)) (by rw [Nat.mul_comm (cnt R b)] at big ⊢; omega)
    · exact core a b ha hb ab e1 aw (by rw [Nat.mul_comm (cnt R b)] at big; omega)
theorem hub_withholds (hs : s = ind P) (no3 : ∀ a ∈ P, ∀ b ∈ P, F.B a b = 1 → a + b ∉ P) (ne : (hubs F P).Nonempty) :
    ∃ L, Fair F L ∧ Acts F s L ∧ NoneShutOut F s L ∧ Withholds F s L := by
  have St := hub_stage (F := F) hs no3 ne
  obtain ⟨f, a, N, no, U, rU, hN, g⟩ := St.gives
  obtain ⟨t, ht⟩ := ne
  obtain ⟨_, x, hx, y, hy, _, _, _, _, xy, _, e, _⟩ := Finset.mem_filter.1 ht
  obtain ⟨i, hi, ei⟩ := pick (R := U) (m := t) (by have := g.2 t ht; omega)
  refine ⟨_, f, a, N, i, start x 0, ⟨U, rU, hi⟩, ⟨_, Reach.start, mem_S.2 ⟨x, 0, by rw [hs, ind_mem hx]; omega, rfl⟩⟩, ?_, no _ _ (by rw [ei]; exact ht) fun h => hub_not no3 h hx⟩
  show F.B (mean i) x = 1; rw [ei, ← e, F.add', F.self, zero_add, F.symm]; exact xy
end hubs

/-- **One thing of each meaning, any number of pairs, the whole answer but for one x and one y.** If three meanings or more are there once each, hang
together, and are not closed, some fair law acts, meets the demand and withholds a comparison for ever. (Closed: `everything_is_made`.) -/
theorem one_each_open {P : Finset M} (hs : ∀ m, s m = if m ∈ P then 1 else 0) (three : 3 ≤ P.card)
    (join : ∀ u ∈ P, ∀ v ∈ P, Relation.ReflTransGen (fun a b => a ∈ P ∧ b ∈ P ∧ F.B a b = 1) u v)
    (gap : ∃ a ∈ P, ∃ b ∈ P, F.B a b = 1 ∧ a + b ∉ P) : ∃ L, Fair F L ∧ Acts F s L ∧ NoneShutOut F s L ∧ Withholds F s L := by
  have hs' : s = ind P := funext hs
  by_cases tri : (lam F P).Nonempty
  · exact line_withholds hs' tri join gap
  have no3 : ∀ a ∈ P, ∀ b ∈ P, F.B a b = 1 → a + b ∉ P := fun a ha b hb ab h => tri ⟨_, (tri_mem ha hb ab h).2.2⟩
  by_cases hub : (hubs F P).Nonempty
  · exact hub_withholds hs' no3 hub
  refine one_of_each ⟨hs, no3, fun a ha b hb c hc d hd ab cd e => ?_⟩ three join
  by_cases h1 : a = c
  · exact Or.inl ⟨h1, by rw [h1] at e; exact add_left_cancel e⟩
  by_cases h2 : a = d
  · exact Or.inr ⟨h2, by rw [h2, add_comm c d] at e; exact add_left_cancel e⟩
  exact absurd ⟨a + b, Finset.mem_filter.2 ⟨Finset.mem_univ _, c, hc, d, hd, a, ha, b, hb, cd, ab, e.symm, rfl, h1, h2⟩⟩ hub
/-- **The whole answer, any number of pairs.** Let the start hang together, with every thing other to some start thing, and let it not be one x and
one y. Then some fair law acts, meets the demand and withholds a comparison for ever, exactly when the start is not both closed and equal. -/
theorem the_answer (some : ∃ m, 1 ≤ s m) (idle : ∀ m, 1 ≤ s m → ∃ n, 1 ≤ s n ∧ F.B m n = 1)
    (join : ∀ u v, 1 ≤ s u → 1 ≤ s v → Relation.ReflTransGen (fun a b => 1 ≤ s a ∧ 1 ≤ s b ∧ F.B a b = 1) u v)
    (pair : ¬ ∃ x y, F.B x y = 1 ∧ ∀ m, s m = if m = x ∨ m = y then 1 else 0) :
    (∃ L, Fair F L ∧ Acts F s L ∧ NoneShutOut F s L ∧ Withholds F s L) ↔
      ¬ ((∀ u v, 1 ≤ s u → 1 ≤ s v → F.B u v = 1 → 1 ≤ s (u + v)) ∧ ∀ u v, 1 ≤ s u → 1 ≤ s v → s u = s v) := by
  obtain ⟨m0, _, top⟩ := Finset.exists_max_image Finset.univ s ⟨0, Finset.mem_univ _⟩
  have top' : ∀ m, s m ≤ s m0 := fun m => top m (Finset.mem_univ _)
  by_cases big : 2 ≤ s m0
  · exact withholds_iff ⟨top', big, idle⟩ ⟨m0, rfl⟩ join
  have small : ∀ m, s m ≤ 1 := fun m => by have := top' m; omega
  constructor
  · rintro ⟨L, fair, act, N, u, v, hu, hv, o, no⟩ ⟨shut, same⟩
    have live : ∀ m, 1 ≤ s m → Live F s m := fun m h => ⟨h, idle m h⟩
    refine no (nothing_is_withheld fair ⟨fun u v lu lv h => live _ (shut u v lu.1 lv.1 h), fun u v lu lv => same u v lu.1 lv.1, fun u v lu lv => ?_⟩ N act u v hu hv o)
    exact Relation.ReflTransGen.mono (fun a b h => ⟨live a h.1, live b h.2.1, h.2.2⟩) (join u v lu.1 lv.1)
  · intro uneven
    set P : Finset M := Finset.univ.filter fun m => 1 ≤ s m with hP
    have inP : ∀ {m}, m ∈ P ↔ 1 ≤ s m := fun {m} => by rw [hP, Finset.mem_filter]; simp
    have hs : ∀ m, s m = if m ∈ P then 1 else 0 := by
      intro m; have := small m; split_ifs with h
      · have := inP.1 h; omega
      · have : ¬ 1 ≤ s m := fun k => h (inP.2 k); omega
    refine one_each_open hs ?_ (fun u hu v hv => Relation.ReflTransGen.mono (fun a b h => ⟨inP.2 h.1, inP.2 h.2.1, h.2.2⟩) (join u v (inP.1 hu) (inP.1 hv))) ?_
    · obtain ⟨x, hx⟩ := some; obtain ⟨y, hy, xy⟩ := idle x hx
      have ne : x ≠ y := by rintro rfl; rw [F.self] at xy; exact absurd xy (by decide)
      by_contra few
      have sub : ({x, y} : Finset M) ⊆ P := by
        intro m hm; rcases Finset.mem_insert.1 hm with rfl | hm
        · exact inP.2 hx
        · rw [Finset.mem_singleton.1 hm]; exact inP.2 hy
      have e := Finset.eq_of_subset_of_card_le sub (by rw [Finset.card_pair ne]; omega)
      exact pair ⟨x, y, xy, fun m => by rw [hs m, ← e]; simp only [Finset.mem_insert, Finset.mem_singleton]⟩
    · by_contra none; push_neg at none
      exact uneven ⟨fun u v hu hv h => inP.1 (none u (inP.2 hu) v (inP.2 hv) h), fun u v hu hv => by have := small u; have := small v; omega⟩
end BalancedStart
#print axioms BalancedStart.no_law_stops
#print axioms BalancedStart.never_stops
#print axioms BalancedStart.everything_is_made
#print axioms BalancedStart.round_of_even
#print axioms BalancedStart.even_of_equal
#print axioms BalancedStart.chains_law_qualifies
#print axioms BalancedStart.withholds_iff
#print axioms BalancedStart.star_withholds
#print axioms BalancedStart.leaf_end
#print axioms BalancedStart.star_of_same
#print axioms BalancedStart.one_of_each
#print axioms BalancedStart.line_withholds
#print axioms BalancedStart.hub_withholds
#print axioms BalancedStart.one_each_open
#print axioms BalancedStart.the_answer
