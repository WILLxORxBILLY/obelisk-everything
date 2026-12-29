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
10. `pair_nothing`: from one x and one y, on any number of pairs, nothing is withheld. The proof is `NeverStops.lean`, copied below word for word,
   and a bridge: on one pair a law that names nothing reads the counts of u, v and u + v only (`law_cut`), and the runs match step for step.
11. `whole_answer`: 9 and 10 in one statement.
12. `whole_answer_idle`: the same for any start whose acting part hangs together. Things that are silent to all the rest may be there in any number.
   A law may read how many there are, and still nothing changes (`idle_same`).
13. Several acting pieces, silent to each other. `piece_ignored`: if two of them differ in size, a fair law can leave the smaller one alone for ever. Size
   may be the number of meanings that are there, and then the law reads only which meanings are present. Its runs never end (`piece_goes_on`). `alike_nothing`: if they are all alike, each
   closed and equal, and shared turns can swap them, nothing is withheld.
   `Pairs.nothing`: if every piece is one x and one y, and shared turns can swap the pieces, nothing is withheld, though a law may read one piece while
   it acts in another. The proof is one long run and three mirrors of it (`Pairs.go_on`): each piece starts with x with y, then y with x, and two
   kinds of pair are never used up. In some mirror every kind becomes a withheld one, so the run would be bounded; but it always goes on.
14. Asking that something acts in every world where two are other excludes nothing from a given start. `every_world_adds_nothing`: take any fair law that
   permits something at each record it reaches; let it permit every pair in the worlds where it permits none. The new law meets the demand, and its runs
   are the same. So `piece_ignored_every_world`: a smaller piece can still be left alone.
Not settled: pieces of one size that are not alike; copies of a piece that allows withholding.
Throughout, `Reach`, `Makeable` and `NoneShutOut` are about the runs of the law itself: a record is reached when acts that the law allows lead to it. -/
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

/-! # One x and one y (the text of `NeverStops.lean`, word for word) -/
namespace NeverStops
inductive Item | x0 | y0 | made (u v : Item)
deriving DecidableEq
open Item
def mean : Item → Fin 3 | x0 => 0 | y0 => 1 | made u v => -(mean u + mean v)
/-- how many things mean `m` -/
def cnt (R : Finset Item) (m : Fin 3) : ℕ := (R.filter fun i => mean i = m).card
/-- the ordered pairs of kind (m, n) that are present and not yet compared -/
def und (R : Finset Item) (m n : Fin 3) : Finset (Item × Item) :=
  ((R.filter fun i => mean i = m) ×ˢ (R.filter fun i => mean i = n)).filter fun p => made p.1 p.2 ∉ R
/-- the pairs of kind (m, n) that have been compared -/
def don (R : Finset Item) (m n : Fin 3) : Finset (Item × Item) :=
  ((R.filter fun i => mean i = m) ×ˢ (R.filter fun i => mean i = n)).filter fun p => made p.1 p.2 ∈ R
variable (f : ℕ → ℕ → ℕ → Prop)
/-- the law lets things of meaning m and n be compared, at this record -/
def Allows (R : Finset Item) (m n : Fin 3) : Prop := m ≠ n ∧ f (cnt R m) (cnt R n) (cnt R (-(m + n)))
/-- the records that some run of allowed acts reaches, one act at a time -/
inductive Reach : Finset Item → Prop
  | start : Reach {x0, y0}
  | act {R : Finset Item} {m n : Fin 3} {p : Item × Item} : Reach R → Allows f R m n → p ∈ und R m n → Reach (insert (made p.1 p.2) R)
/-- nothing new is allowed -/
def Stuck (R : Finset Item) : Prop := ∀ m n, Allows f R m n → und R m n = ∅

/-! ## Counting -/
/-- what is present was made from what is present, out of two different meanings -/
def Closed (R : Finset Item) : Prop := x0 ∈ R ∧ y0 ∈ R ∧ ∀ u v, made u v ∈ R → u ∈ R ∧ v ∈ R ∧ mean u ≠ mean v
variable {f}
theorem mem_und {R : Finset Item} {m n : Fin 3} {p : Item × Item} : p ∈ und R m n ↔ ((p.1 ∈ R ∧ mean p.1 = m) ∧ (p.2 ∈ R ∧ mean p.2 = n)) ∧ made p.1 p.2 ∉ R := by
  simp [und]
theorem mem_don {R : Finset Item} {m n : Fin 3} {p : Item × Item} : p ∈ don R m n ↔ ((p.1 ∈ R ∧ mean p.1 = m) ∧ (p.2 ∈ R ∧ mean p.2 = n)) ∧ made p.1 p.2 ∈ R := by
  simp [don]
theorem closed_of_reach {R : Finset Item} (h : Reach f R) : Closed R := by
  induction h with
  | start => refine ⟨by simp, by simp, ?_⟩; intro u v k; simp at k
  | @act R m n p _ a hp ih =>
    have q := mem_und.1 hp
    refine ⟨Finset.mem_insert_of_mem ih.1, Finset.mem_insert_of_mem ih.2.1, ?_⟩
    intro u v k
    rcases Finset.mem_insert.1 k with k | k
    · injection k with k1 k2; subst k1; subst k2
      exact ⟨Finset.mem_insert_of_mem q.1.1.1, Finset.mem_insert_of_mem q.1.2.1, by rw [q.1.1.2, q.1.2.2]; exact a.1⟩
    · obtain ⟨a1, a2, a3⟩ := ih.2.2 u v k; exact ⟨Finset.mem_insert_of_mem a1, Finset.mem_insert_of_mem a2, a3⟩
theorem und_add_don (R : Finset Item) (m n : Fin 3) : (und R m n).card + (don R m n).card = cnt R m * cnt R n := by
  unfold und don cnt; rw [← Finset.card_product, add_comm]; exact Finset.filter_card_add_filter_neg_card_eq_card _
/-- a meaning is had by its start thing, if it has one, and by what was made of the two others -/
def st (k : Fin 3) : ℕ := if k = 2 then 0 else 1
theorem cnt_split {R : Finset Item} (c : Closed R) (m n : Fin 3) (h : m ≠ n) :
    cnt R (-(m + n)) = st (-(m + n)) + (don R m n).card + (don R n m).card := by
  classical
  set k : Fin 3 := -(m + n) with hk
  have e : (R.filter fun i => mean i = k) = ((({x0, y0} : Finset Item).filter fun i => mean i = k) ∪ (don R m n).image fun p => made p.1 p.2) ∪ (don R n m).image fun p => made p.1 p.2 := by
    ext i; simp only [Finset.mem_filter, Finset.mem_union, Finset.mem_image, mem_don, Finset.mem_insert, Finset.mem_singleton, Prod.exists]
    constructor
    · rintro ⟨hi, e⟩
      cases i with
      | x0 => exact Or.inl (Or.inl ⟨Or.inl rfl, e⟩)
      | y0 => exact Or.inl (Or.inl ⟨Or.inr rfl, e⟩)
      | made u v =>
        obtain ⟨a1, a2, a3⟩ := c.2.2 u v hi
        have g : ∀ a b m n : Fin 3, m ≠ n → a ≠ b → -(a + b) = -(m + n) → (a = m ∧ b = n) ∨ (a = n ∧ b = m) := by decide
        rcases g _ _ m n h a3 e with ⟨g1, g2⟩ | ⟨g1, g2⟩
        · exact Or.inl (Or.inr ⟨u, v, ⟨⟨⟨a1, g1⟩, a2, g2⟩, hi⟩, rfl⟩)
        · exact Or.inr ⟨u, v, ⟨⟨⟨a1, g1⟩, a2, g2⟩, hi⟩, rfl⟩
    · rintro ((⟨hi, e⟩ | ⟨u, v, ⟨⟨⟨_, g1⟩, _, g2⟩, hi⟩, rfl⟩) | ⟨u, v, ⟨⟨⟨_, g1⟩, _, g2⟩, hi⟩, rfl⟩)
      · rcases hi with rfl | rfl
        · exact ⟨c.1, e⟩
        · exact ⟨c.2.1, e⟩
      · exact ⟨hi, by show -(mean u + mean v) = _; rw [g1, g2]⟩
      · exact ⟨hi, by show -(mean u + mean v) = _; rw [g1, g2, add_comm]⟩
  have inj : Function.Injective fun p : Item × Item => made p.1 p.2 := by
    rintro ⟨a, b⟩ ⟨c, d⟩ h; simp at h; simp [h]
  unfold cnt; rw [e, Finset.card_union_of_disjoint, Finset.card_union_of_disjoint, Finset.card_image_of_injective _ inj, Finset.card_image_of_injective _ inj]
  · have g : ∀ k : Fin 3, (({x0, y0} : Finset Item).filter fun i => mean i = k).card = st k := by decide
    rw [g]
  · rw [Finset.disjoint_left]; intro i hi hj
    simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton, Finset.mem_image] at hi hj
    obtain ⟨p, _, rfl⟩ := hj; rcases hi.1 with h | h <;> cases h
  · rw [Finset.disjoint_left]; intro i hi hj
    simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton, Finset.mem_image] at hi hj
    obtain ⟨p, hp, rfl⟩ := hj; rcases hi with hi | ⟨q, hq, e⟩
    · rcases hi.1 with h | h <;> cases h
    · have := inj e; subst this; exact h ((mem_don.1 hq).1.1.2.symm.trans (mem_don.1 hp).1.1.2)
/-- one act: one more thing of the third meaning, one more pair of its kind done -/
theorem cnt_insert {R : Finset Item} {m n : Fin 3} {p : Item × Item} (hp : p ∈ und R m n) (k : Fin 3) :
    cnt (insert (made p.1 p.2) R) k = cnt R k + if k = -(m + n) then 1 else 0 := by
  have q := mem_und.1 hp
  have e : mean (made p.1 p.2) = -(m + n) := by show -(mean p.1 + mean p.2) = _; rw [q.1.1.2, q.1.2.2]
  unfold cnt; rw [Finset.filter_insert, e]
  by_cases h : k = -(m + n)
  · subst h; simp only [if_true]; rw [Finset.card_insert_of_not_mem]; intro h; exact q.2 (Finset.mem_filter.1 h).1
  · rw [if_neg (Ne.symm h), if_neg h]; rfl
theorem don_insert {R : Finset Item} (c : Closed R) {m n : Fin 3} {p : Item × Item} (hp : p ∈ und R m n) (a b : Fin 3) :
    (don (insert (made p.1 p.2) R) a b).card = (don R a b).card + if a = m ∧ b = n then 1 else 0 := by
  have q := mem_und.1 hp
  have old : ∀ r : Item × Item, made r.1 r.2 ∈ insert (made p.1 p.2) R → r.1 ∈ R ∧ r.2 ∈ R ∧ (r = p ∨ made r.1 r.2 ∈ R) := by
    intro r hr; rcases Finset.mem_insert.1 hr with h | h
    · injection h with h1 h2; have : r = p := Prod.ext h1 h2
      subst this; exact ⟨q.1.1.1, q.1.2.1, Or.inl rfl⟩
    · obtain ⟨a1, a2, _⟩ := c.2.2 _ _ h; exact ⟨a1, a2, Or.inr h⟩
  by_cases h : a = m ∧ b = n
  · obtain ⟨rfl, rfl⟩ := h
    have e : don (insert (made p.1 p.2) R) a b = insert p (don R a b) := by
      ext r; rw [Finset.mem_insert, mem_don, mem_don]; constructor
      · rintro ⟨⟨⟨_, g1⟩, _, g2⟩, hr⟩; obtain ⟨o1, o2, o | o⟩ := old r hr
        · exact Or.inl o
        · exact Or.inr ⟨⟨⟨o1, g1⟩, o2, g2⟩, o⟩
      · rintro (rfl | ⟨⟨⟨o1, g1⟩, o2, g2⟩, o⟩)
        · exact ⟨⟨⟨Finset.mem_insert_of_mem q.1.1.1, q.1.1.2⟩, Finset.mem_insert_of_mem q.1.2.1, q.1.2.2⟩, Finset.mem_insert_self _ _⟩
        · exact ⟨⟨⟨Finset.mem_insert_of_mem o1, g1⟩, Finset.mem_insert_of_mem o2, g2⟩, Finset.mem_insert_of_mem o⟩
    rw [e, Finset.card_insert_of_not_mem fun k => q.2 (mem_don.1 k).2]; simp
  · have e : don (insert (made p.1 p.2) R) a b = don R a b := by
      ext r; rw [mem_don, mem_don]; constructor
      · rintro ⟨⟨⟨_, g1⟩, _, g2⟩, hr⟩; obtain ⟨o1, o2, o | o⟩ := old r hr
        · subst o; exact absurd ⟨g1.symm.trans q.1.1.2, g2.symm.trans q.1.2.2⟩ h
        · exact ⟨⟨⟨o1, g1⟩, o2, g2⟩, o⟩
      · rintro ⟨⟨⟨o1, g1⟩, o2, g2⟩, o⟩
        exact ⟨⟨⟨Finset.mem_insert_of_mem o1, g1⟩, Finset.mem_insert_of_mem o2, g2⟩, Finset.mem_insert_of_mem o⟩
    rw [e, if_neg h]; rfl
theorem cnt_mono {R E : Finset Item} (h : R ⊆ E) (m : Fin 3) : cnt R m ≤ cnt E m := Finset.card_le_card (Finset.filter_subset_filter _ h)

/-! ## The first mirror: x and y trade places -/
def sw : Item → Item | x0 => y0 | y0 => x0 | made u v => made (sw u) (sw v)
def sg (m : Fin 3) : Fin 3 := 1 - m
theorem sw_sw : ∀ i, sw (sw i) = i | x0 => rfl | y0 => rfl | made u v => by simp only [sw, sw_sw u, sw_sw v]
theorem sw_inj : Function.Injective sw := fun a b h => by rw [← sw_sw a, h, sw_sw]
theorem mean_sw : ∀ i, mean (sw i) = sg (mean i)
  | x0 => rfl
  | y0 => rfl
  | made u v => by
    have g : ∀ a b : Fin 3, -(sg a + sg b) = sg (-(a + b)) := by decide
    show -(mean (sw u) + mean (sw v)) = _; rw [mean_sw u, mean_sw v]; exact g _ _
theorem mem_sw {R : Finset Item} {i : Item} : i ∈ R.image sw ↔ sw i ∈ R := by
  constructor
  · intro h; obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 h; rwa [sw_sw]
  · intro h; exact Finset.mem_image.2 ⟨_, h, sw_sw i⟩
theorem cnt_sw (R : Finset Item) (m : Fin 3) : cnt (R.image sw) m = cnt R (sg m) := by
  unfold cnt; rw [← Finset.card_image_of_injective (R.filter fun i => mean i = sg m) sw_inj]; congr 1; ext i
  have g : ∀ a b : Fin 3, sg a = sg b ↔ a = b := by decide
  simp only [Finset.mem_filter, mem_sw, mean_sw, g]
theorem allows_sw (R : Finset Item) (m n : Fin 3) : Allows f (R.image sw) m n ↔ Allows f R (sg m) (sg n) := by
  have g : ∀ a b : Fin 3, sg (-(a + b)) = -(sg a + sg b) := by decide
  have g' : ∀ a b : Fin 3, a ≠ b ↔ sg a ≠ sg b := by decide
  unfold Allows; rw [cnt_sw, cnt_sw, cnt_sw, g, g' m n]
theorem und_sw (R : Finset Item) (m n : Fin 3) (p : Item × Item) : p ∈ und (R.image sw) m n ↔ (sw p.1, sw p.2) ∈ und R (sg m) (sg n) := by
  have g : ∀ a b : Fin 3, sg a = sg b ↔ a = b := by decide
  rw [mem_und, mem_und]; simp only [mem_sw, mean_sw, g]; rfl
theorem reach_sw {R : Finset Item} (h : Reach f R) : Reach f (R.image sw) := by
  induction h with
  | start => have : ({x0, y0} : Finset Item).image sw = {x0, y0} := by decide
             rw [this]; exact Reach.start
  | @act R m n p _ a hp ih =>
    have g : ∀ a : Fin 3, sg (sg a) = a := by decide
    have e : (insert (made p.1 p.2) R).image sw = insert (made (sw p.1) (sw p.2)) (R.image sw) := by rw [Finset.image_insert]; rfl
    rw [e]
    refine Reach.act (p := (sw p.1, sw p.2)) (m := sg m) (n := sg n) ih ((allows_sw R _ _).2 (by rw [g, g]; exact a)) ((und_sw R _ _ _).2 ?_)
    simp only [sw_sw, g]; exact hp
theorem stuck_sw {R : Finset Item} (h : Stuck f R) : Stuck f (R.image sw) := by
  intro m n a; rw [Finset.eq_empty_iff_forall_not_mem]; intro p hp
  have := h _ _ ((allows_sw R m n).1 a); rw [Finset.eq_empty_iff_forall_not_mem] at this; exact this _ ((und_sw R m n p).1 hp)

/-! ## The second mirror: y and x + y trade places. The law can not see it, but the start is not the same. -/
def rh (m : Fin 3) : Fin 3 := -m
/-- a run and its mirror: the same counts, with y and x + y traded. At the start x with y was done, and x with x + y was not. -/
structure Mirror (R R' : Finset Item) : Prop where
  c : ∀ m, cnt R' (rh m) = cnt R m
  d : ∀ m n, (don R' (rh m) (rh n)).card + (if m = 0 ∧ n = 1 then 1 else 0) = (don R m n).card + (if m = 0 ∧ n = 2 then 1 else 0)
theorem mirror_allows {R R' : Finset Item} (M : Mirror R R') (m n : Fin 3) : Allows f R' (rh m) (rh n) ↔ Allows f R m n := by
  have g : ∀ a b : Fin 3, -(rh a + rh b) = rh (-(a + b)) := by decide
  have g' : ∀ a b : Fin 3, rh a ≠ rh b ↔ a ≠ b := by decide
  unfold Allows; rw [g, M.c, M.c, M.c, g']
theorem mirror_und {R R' : Finset Item} (M : Mirror R R') (m n : Fin 3) :
    (und R' (rh m) (rh n)).card + (if m = 0 ∧ n = 2 then 1 else 0) = (und R m n).card + (if m = 0 ∧ n = 1 then 1 else 0) := by
  have a := und_add_don R m n; have b := und_add_don R' (rh m) (rh n); have d := M.d m n; rw [M.c, M.c] at b; omega
/-- an act of the run can be mirrored, unless it uses up the last pair of x with x + y -/
theorem mirror_act {R R' : Finset Item} (h : Reach f R) (h' : Reach f R') (M : Mirror R R') {m n : Fin 3} {p : Item × Item}
    (a : Allows f R m n) (hp : p ∈ und R m n) (more : m = 0 → n = 2 → 2 ≤ (und R m n).card) :
    ∃ R'', Reach f R'' ∧ Mirror (insert (made p.1 p.2) R) R'' := by
  have pos : 0 < (und R m n).card := Finset.card_pos.2 ⟨p, hp⟩
  have pos' : 0 < (und R' (rh m) (rh n)).card := by
    have k := mirror_und M m n
    by_cases e : m = 0 ∧ n = 2
    · have := more e.1 e.2; rw [if_pos e] at k; omega
    · rw [if_neg e] at k; omega
  obtain ⟨q, hq⟩ := Finset.card_pos.1 pos'
  refine ⟨insert (made q.1 q.2) R', Reach.act h' ((mirror_allows M m n).2 a) hq, ?_, ?_⟩
  · intro k; rw [cnt_insert hq, cnt_insert hp, M.c]
    have g : ∀ k m n : Fin 3, (rh k = -(rh m + rh n)) ↔ k = -(m + n) := by decide
    simp only [g]
  · intro a b; rw [don_insert (closed_of_reach h') hq, don_insert (closed_of_reach h) hp]
    have g : ∀ a m : Fin 3, rh a = rh m ↔ a = m := by decide
    have := M.d a b; simp only [g]; omega

/-! ## The theorem -/
variable (f)
/-- some run stops, at `E`, and the order of acts does not decide what there is: no run makes anything outside `E`, and every run
that stops, stops at `E` -/
structure StopsAt (E : Finset Item) : Prop where
  reach : Reach f E
  stuck : Stuck f E
  all : ∀ R, Reach f R → R ⊆ E
  same : ∀ R, Reach f R → Stuck f R → R = E
variable {f}
/-- x compared with y -/
def w1 : Item := made x0 y0
def W : Finset Item := {made x0 y0, x0, y0}
theorem reach_W (s : f 1 1 0) : Reach f W := by
  have a : Allows f {x0, y0} 0 1 := by
    refine ⟨by decide, ?_⟩
    have e0 : cnt {x0, y0} 0 = 1 := by decide
    have e1 : cnt {x0, y0} 1 = 1 := by decide
    have e2 : cnt {x0, y0} (-(0 + 1)) = 0 := by decide
    rw [e0, e1, e2]; exact s
  exact Reach.act (p := (x0, y0)) Reach.start a (by decide)
theorem cnt_W : ∀ m, cnt W m = 1 := by decide
/-- the law must allow all six ordered pairs after the first act (step 93): else [x, y] and [y, x] are two ends -/
theorem goes_on {E : Finset Item} (s : f 1 1 0) (H : StopsAt f E) : f 1 1 1 := by
  by_contra no
  have k : Stuck f W := fun m n a => absurd (by have := a.2; rwa [cnt_W, cnt_W, cnt_W] at this) no
  have e := H.same _ (reach_W s) k
  have e' := H.same _ (reach_sw (reach_W s)) (stuck_sw k)
  have : W = W.image sw := e.trans e'.symm
  revert this; decide
theorem x_as_y {E : Finset Item} (H : StopsAt f E) : cnt E 0 = cnt E 1 := by
  have e := H.same _ (reach_sw H.reach) (stuck_sw H.stuck)
  have := cnt_sw E 1; rw [e] at this; rw [this]; rfl
/-- the last act used up its kind of pair, so the three counts can not be equal -/
theorem not_equal {E : Finset Item} (s : f 1 1 0) (H : StopsAt f E) : cnt E 1 ≠ cnt E 2 := by
  intro eq
  have eq0 := x_as_y H
  have c := closed_of_reach H.reach
  have all : ∀ k, cnt E k = cnt E 0 := by
    intro k; fin_cases k
    · rfl
    · exact eq0.symm
    · exact (eq0.trans eq).symm
  have key : ∃ m n, m ≠ n ∧ (und E m n).card = 0 ∧ (don E m n).card = cnt E m * cnt E n := by
    have h := H.reach
    cases h with
    | start =>
      have u := H.stuck 0 1 ⟨by decide, by
        have e0 : cnt {x0, y0} 0 = 1 := by decide
        have e1 : cnt {x0, y0} 1 = 1 := by decide
        have e2 : cnt {x0, y0} (-(0 + 1)) = 0 := by decide
        rw [e0, e1, e2]; exact s⟩
      revert u; decide
    | @act R m n p r a hp =>
      have only : ∀ q, q ∈ und R m n → q = p := by
        intro q hq; by_contra ne
        have rq : Reach f (insert (made q.1 q.2) R) := Reach.act r a hq
        have cq : ∀ k, cnt (insert (made q.1 q.2) R) k = cnt (insert (made p.1 p.2) R) k := fun k => by rw [cnt_insert hq, cnt_insert hp]
        have st : Stuck f (insert (made q.1 q.2) R) := by
          intro a' b' al
          have al' : Allows f (insert (made p.1 p.2) R) a' b' := by unfold Allows at al ⊢; rwa [cq, cq, cq] at al
          have u := H.stuck a' b' al'
          have t := und_add_don (insert (made p.1 p.2) R) a' b'; have t' := und_add_don (insert (made q.1 q.2) R) a' b'
          rw [don_insert (closed_of_reach r) hp, u] at t; rw [don_insert (closed_of_reach r) hq, cq, cq] at t'
          rw [← Finset.card_eq_zero]; simp only [Finset.card_empty] at t; omega
        have e := H.same _ rq st
        have mem : made q.1 q.2 ∈ insert (made p.1 p.2) R := by rw [← e]; exact Finset.mem_insert_self _ _
        rcases Finset.mem_insert.1 mem with k | k
        · injection k with k1 k2; exact ne (Prod.ext k1 k2)
        · exact (mem_und.1 hq).2 k
      have one : (und R m n).card = 1 := Finset.card_eq_one.2 ⟨p, Finset.eq_singleton_iff_unique_mem.2 ⟨hp, only⟩⟩
      have g : ∀ m n : Fin 3, m ≠ n → m ≠ -(m + n) ∧ n ≠ -(m + n) := by decide
      have t := und_add_don R m n
      have t' := und_add_don (insert (made p.1 p.2) R) m n
      have dn := don_insert (closed_of_reach r) hp m n
      have c1 := cnt_insert hp m; have c2 := cnt_insert hp n
      rw [if_neg (g m n a.1).1] at c1; rw [if_neg (g m n a.1).2] at c2; rw [if_pos ⟨rfl, rfl⟩] at dn
      refine ⟨m, n, a.1, ?_, ?_⟩
      · rw [c1, c2] at t'; simp only [Nat.add_zero] at t'; omega
      · rw [c1, c2]; simp only [Nat.add_zero]; omega
  obtain ⟨m, n, ne, _, dn⟩ := key
  have sp := cnt_split c m n ne
  rw [all (-(m + n)), dn, all m, all n] at sp
  have pos : 1 ≤ cnt E 0 := by
    have : x0 ∈ E.filter fun i => mean i = 0 := Finset.mem_filter.2 ⟨c.1, rfl⟩
    exact Finset.card_pos.2 ⟨_, this⟩
  have g1 : cnt E 0 = 1 := by nlinarith
  have f1 := goes_on s H
  have u1 := H.stuck 0 2 ⟨by decide, by rw [all 2, all (-(0 + 2)), g1]; exact f1⟩
  have u2 := H.stuck 2 0 ⟨by decide, by rw [all 2, all (-(2 + 0)), g1]; exact f1⟩
  have t1 := und_add_don E 0 2; have t2 := und_add_don E 2 0
  rw [u1, all 2, g1] at t1; rw [u2, all 2, g1] at t2
  have sp := cnt_split c 0 2 (by decide); rw [all, g1] at sp
  simp only [Finset.card_empty] at t1 t2; omega
/-- **One more act, beside the mirror.** With two things meaning x: the run stops, or its mirror stops, or both go on by one act
that does not use up the pairs of x with x + y. -/
theorem side_by_side {R R' : Finset Item} (r : Reach f R) (r' : Reach f R') (M : Mirror R R') (two : 2 ≤ cnt R 0) :
    Stuck f R ∨ Stuck f R' ∨ ∃ m n p S', (Allows f R m n ∧ p ∈ und R m n ∧ (m = 0 → n = 2 → 2 ≤ (und R m n).card)) ∧
      Reach f S' ∧ Mirror (insert (made p.1 p.2) R) S' := by
  by_cases stk : Stuck f R
  · exact Or.inl stk
  by_cases good : ∃ m n p, Allows f R m n ∧ p ∈ und R m n ∧ (m = 0 → n = 2 → 2 ≤ (und R m n).card)
  · obtain ⟨m, n, p, a, hp, more⟩ := good
    obtain ⟨R'', r'', M'⟩ := mirror_act r r' M a hp more
    exact Or.inr (Or.inr ⟨m, n, p, R'', ⟨a, hp, more⟩, r'', M'⟩)
  · -- only the last pair of x with x + y is left: then the mirror has stopped
    refine Or.inr (Or.inl ?_)
    have none : ∀ m n, Allows f R m n → ¬(m = 0 ∧ n = 2) → und R m n = ∅ := by
      intro m n a h; rw [Finset.eq_empty_iff_forall_not_mem]; intro p hp
      exact good ⟨m, n, p, a, hp, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
    have few : Allows f R 0 2 → (und R 0 2).card ≤ 1 := by
      intro a; by_contra h
      obtain ⟨p, hp⟩ := Finset.card_pos.1 (show 0 < (und R 0 2).card by omega)
      exact good ⟨0, 2, p, a, hp, fun _ _ => by omega⟩
    have some : Allows f R 0 2 ∧ (und R 0 2).card = 1 := by
      unfold Stuck at stk; push_neg at stk; obtain ⟨m, n, a, ne⟩ := stk
      by_cases h : m = 0 ∧ n = 2
      · obtain ⟨rfl, rfl⟩ := h
        have := few a; have := Finset.card_pos.2 (Finset.nonempty_iff_ne_empty.2 ne); exact ⟨a, by omega⟩
      · exact absurd (none m n a h) ne
    intro a b al
    have g : ∀ a : Fin 3, rh (rh a) = a := by decide
    have al' : Allows f R (rh a) (rh b) := (mirror_allows M (rh a) (rh b)).1 (by rw [g, g]; exact al)
    have mu := mirror_und M (rh a) (rh b); rw [g, g] at mu
    rw [← Finset.card_eq_zero]
    by_cases h2 : rh a = 0 ∧ rh b = 2
    · rw [if_pos h2, h2.1, h2.2] at mu; have := some.2
      rw [if_neg (by decide)] at mu; omega
    · rw [if_neg h2, none _ _ al' h2] at mu
      by_cases h1 : rh a = 0 ∧ rh b = 1
      · -- this would need all pairs of x with y used up and all but one of x with x + y: impossible with two things meaning x
        exfalso
        have c := closed_of_reach r
        have u1 := none _ _ al' h2; rw [h1.1, h1.2] at u1
        have t1 := und_add_don R 0 1; have t2 := und_add_don R 0 2; rw [u1] at t1
        have s1 := cnt_split c 0 1 (by decide); have s2 := cnt_split c 0 2 (by decide)
        have k1 : (-(0 + 1) : Fin 3) = 2 := by decide
        have k2 : (-(0 + 2) : Fin 3) = 1 := by decide
        have z1 : st 2 = 0 := rfl
        have z2 : st 1 = 1 := rfl
        rw [k1, z1] at s1; rw [k2, z2] at s2
        have h3 := some.2; simp only [Finset.card_empty] at t1
        have p1 : cnt R 0 * cnt R 1 ≤ cnt R 2 := by omega
        have p2 : cnt R 0 * cnt R 2 ≤ cnt R 1 := by omega
        have q1 : 1 ≤ cnt R 1 := by omega
        nlinarith
      · rw [if_neg h1] at mu; simpa using mu
/-- the run that both start from: x with y, then y with [x, y] -/
theorem begin_ (s : f 1 1 0) (f1 : f 1 1 1) : ∃ R R', Reach f R ∧ Reach f R' ∧ Mirror R R' ∧ 2 ≤ cnt R 0 := by
  have M0 : Mirror W W := ⟨by decide, by decide⟩
  have a : Allows f W 1 2 := ⟨by decide, by rw [cnt_W, cnt_W, cnt_W]; exact f1⟩
  have hp : ((y0, made x0 y0) : Item × Item) ∈ und W 1 2 := by decide
  obtain ⟨R', r', M⟩ := mirror_act (reach_W s) (reach_W s) M0 a hp (fun h => absurd h (by decide))
  exact ⟨_, R', Reach.act (reach_W s) a hp, r', M, by decide⟩
/-- **A law that singles out nothing never stops, unless the order of acts decides what there is.** One x and one y at the start, any
law on counts that allows the start (decision 1). -/
theorem never_stops (s : f 1 1 0) (E : Finset Item) : ¬ StopsAt f E := by
  intro H
  have no_end : ∀ {R R' : Finset Item}, Reach f R → Reach f R' → Mirror R R' → R = E ∨ R' = E → False := by
    intro R R' r r' M h
    have r1 : cnt R' 1 = cnt R 2 := M.c 2
    have r2 : cnt R' 2 = cnt R 1 := M.c 1
    have a1 := cnt_mono (H.all R r) 1; have a2 := cnt_mono (H.all R r) 2
    have b1 := cnt_mono (H.all R' r') 1; have b2 := cnt_mono (H.all R' r') 2
    refine not_equal s H ?_
    rcases h with h | h
    · rw [h] at r1 r2; omega
    · rw [h] at r1 r2; omega
  have go : ∀ (k : ℕ) (R R' : Finset Item), Reach f R → Reach f R' → Mirror R R' → 2 ≤ cnt R 0 → E.card - R.card = k → False := by
    intro k; induction k using Nat.strong_induction_on with
    | _ k ih =>
    intro R R' r r' M two hk
    rcases side_by_side r r' M two with h | h | ⟨m, n, p, S', ⟨a, hp, _⟩, q', N⟩
    · exact no_end r r' M (Or.inl (H.same R r h))
    · exact no_end r r' M (Or.inr (H.same R' r' h))
    · have q := Reach.act r a hp
      have le := Finset.card_le_card (H.all _ q)
      have cd : (insert (made p.1 p.2) R).card = R.card + 1 := Finset.card_insert_of_not_mem (mem_und.1 hp).2
      exact ih (E.card - (insert (made p.1 p.2) R).card) (by omega) _ S' q q' N (le_trans two (cnt_mono (Finset.subset_insert _ _) 0)) rfl
  obtain ⟨R, R', r, r', M, two⟩ := begin_ s (goes_on s H)
  exact go _ R R' r r' M two rfl
/-- **No meaning is left behind.** If no run of the law ever stops, then x, y and x + y are each made without end: for every number,
some run has more things of that meaning. No premise about the order of acts is used. -/
theorem no_meaning_left_behind (s : f 1 1 0) (go : ∀ R, Reach f R → ¬ Stuck f R) (m : Fin 3) (N : ℕ) : ∃ R, Reach f R ∧ N ≤ cnt R m := by
  have f1 : f 1 1 1 := by
    by_contra no
    exact go _ (reach_W s) fun m n a => absurd (by have := a.2; rwa [cnt_W, cnt_W, cnt_W] at this) no
  have long : ∀ k, ∃ R R', Reach f R ∧ Reach f R' ∧ Mirror R R' ∧ 2 ≤ cnt R 0 ∧ k ≤ R.card := by
    intro k; induction k with
    | zero => obtain ⟨R, R', r, r', M, two⟩ := begin_ s f1; exact ⟨R, R', r, r', M, two, Nat.zero_le _⟩
    | succ k ih =>
      obtain ⟨R, R', r, r', M, two, le⟩ := ih
      rcases side_by_side r r' M two with h | h | ⟨m, n, p, S', ⟨a, hp, _⟩, q', K⟩
      · exact absurd h (go R r)
      · exact absurd h (go R' r')
      · have cd : (insert (made p.1 p.2) R).card = R.card + 1 := Finset.card_insert_of_not_mem (mem_und.1 hp).2
        exact ⟨_, S', Reach.act r a hp, q', K, le_trans two (cnt_mono (Finset.subset_insert _ _) 0), by omega⟩
  obtain ⟨R, R', r, r', M, _, le⟩ := long (1 + 2 * (N * N) + 2 * N)
  have r1 : cnt R' 1 = cnt R 2 := M.c 2
  have r2 : cnt R' 2 = cnt R 1 := M.c 1
  -- the three counts add up, and things meaning x come from pairs of y with x + y
  have total : R.card = cnt R 0 + cnt R 1 + cnt R 2 := by
    have := Finset.card_eq_sum_card_fiberwise (f := mean) (s := R) (t := Finset.univ) (fun _ _ => Finset.mem_univ _)
    rw [this, Fin.sum_univ_three]; rfl
  have few : cnt R 0 ≤ 1 + 2 * (cnt R 1 * cnt R 2) := by
    have sp := cnt_split (closed_of_reach r) 1 2 (by decide)
    have k : (-(1 + 2) : Fin 3) = 0 := by decide
    have z : st 0 = 1 := rfl
    rw [k, z] at sp
    have t1 := und_add_don R 1 2; have t2 := und_add_don R 2 1; rw [Nat.mul_comm (cnt R 2)] at t2; omega
  have big : N ≤ cnt R 1 ∨ N ≤ cnt R 2 := by
    by_contra h; push_neg at h
    have : cnt R 1 * cnt R 2 ≤ N * N := Nat.mul_le_mul h.1.le h.2.le
    omega
  have one : ∃ Q, Reach f Q ∧ N ≤ cnt Q 1 := by
    rcases big with h | h
    · exact ⟨R, r, h⟩
    · exact ⟨R', r', by omega⟩
  fin_cases m
  · obtain ⟨Q, q, h⟩ := one
    exact ⟨_, reach_sw q, by rw [cnt_sw]; exact h⟩
  · exact one
  · rcases big with h | h
    · exact ⟨R', r', by show N ≤ cnt R' 2; omega⟩
    · exact ⟨R, r, h⟩

/-! ## Nothing is withheld -/
variable (f)
/-- the records that can be reached from `R` -/
inductive Later (R : Finset Item) : Finset Item → Prop
  | refl : Later R R
  | act {S : Finset Item} {m n : Fin 3} {p : Item × Item} : Later R S → Allows f S m n → p ∈ und S m n → Later R (insert (made p.1 p.2) S)
/-- some run makes it -/
def Makeable (c : Item) : Prop := ∃ R, Reach f R ∧ c ∈ R
/-- **The ceiling (step 90), one act at a time:** nothing that some run makes is ever shut out by which act went first. (If all runs
that leave no allowed act waiting for ever end with the same things, this holds: carry any run on.) -/
def NoneShutOut : Prop := ∀ R, Reach f R → ∀ c, Makeable f c → ∃ S, Later f R S ∧ c ∈ S
variable {f}
theorem reach_later {R S : Finset Item} (r : Reach f R) (l : Later f R S) : Reach f S := by
  induction l with
  | refl => exact r
  | act _ a hp ih => exact Reach.act ih a hp
theorem sub_later {R S : Finset Item} (l : Later f R S) : R ⊆ S := by
  induction l with
  | refl => exact Finset.Subset.refl _
  | act _ _ _ ih => exact ih.trans (Finset.subset_insert _ _)
/-- under the ceiling no run stops -/
theorem ceiling_never_stops (s : f 1 1 0) (N : NoneShutOut f) : ∀ E, Reach f E → ¬ Stuck f E := by
  intro E e stk
  have fixed : ∀ {S}, Later f E S → S = E := by
    intro S l; induction l with
    | refl => rfl
    | act _ a hp ih => subst ih; rw [stk _ _ a] at hp; exact absurd hp (Finset.not_mem_empty _)
  have all : ∀ R, Reach f R → R ⊆ E := by
    intro R r c hc; obtain ⟨S, l, h⟩ := N E e c ⟨R, r, hc⟩; rwa [fixed l] at h
  refine never_stops s E ⟨e, stk, all, ?_⟩
  intro R r stk'
  refine Finset.Subset.antisymm (all R r) ?_
  have fixed' : ∀ {S}, Later f R S → S = R := by
    intro S l; induction l with
    | refl => rfl
    | act _ a hp ih => subst ih; rw [stk' _ _ a] at hp; exact absurd hp (Finset.not_mem_empty _)
  intro c hc; obtain ⟨S, l, h⟩ := N R r c ⟨E, e, hc⟩; rwa [fixed' l] at h
/-- **What withholding means.** If u with v is never made, then once both are there, no pair of their kind is ever allowed again, and
every thing of that kind that any run makes is there already. -/
theorem withheld (N : NoneShutOut f) {R : Finset Item} (r : Reach f R) {u v : Item} (uR : u ∈ R) (vR : v ∈ R)
    (no : ¬ Makeable f (made u v)) : (∀ S, Later f R S → ¬ Allows f S (mean u) (mean v)) ∧
      ∀ a b, mean a = mean u → mean b = mean v → Makeable f (made a b) → made a b ∈ R := by
  have shut : ∀ S, Later f R S → ¬ Allows f S (mean u) (mean v) := by
    intro S l al
    have rs := reach_later r l
    exact no ⟨_, Reach.act (p := (u, v)) rs al (mem_und.2 ⟨⟨⟨sub_later l uR, rfl⟩, sub_later l vR, rfl⟩, fun h => no ⟨S, rs, h⟩⟩), Finset.mem_insert_self _ _⟩
  refine ⟨shut, ?_⟩
  intro a b ea eb mk
  obtain ⟨S, l, h⟩ := N R r _ mk
  induction l with
  | refl => exact h
  | @act S m n p l al hp ih =>
    rcases Finset.mem_insert.1 h with h | h
    · exfalso; injection h with h1 h2
      have q := mem_und.1 hp
      rw [← q.1.1.2, ← q.1.2.2, ← h1, ← h2, ea, eb] at al
      exact shut S l al
    · exact ih h
/-- the two orders of a kind can not both be withheld: the third meaning would stop growing -/
theorem not_both_orders (s : f 1 1 0) (N : NoneShutOut f) (u v u' v' : Item) (hu : Makeable f u) (hv : Makeable f v) (hu' : Makeable f u')
    (hv' : Makeable f v') (o : mean u ≠ mean v) (e1 : mean u' = mean v) (e2 : mean v' = mean u) (no : ¬ Makeable f (made u v)) :
    Makeable f (made u' v') := by
  by_contra no'
  obtain ⟨Q, q, uQ⟩ := hu
  obtain ⟨Q1, l1, vQ⟩ := N Q q v hv
  obtain ⟨Q2, l2, uQ'⟩ := N Q1 (reach_later q l1) u' hu'
  obtain ⟨R, l3, vR'⟩ := N Q2 (reach_later (reach_later q l1) l2) v' hv'
  have r := reach_later (reach_later (reach_later q l1) l2) l3
  have w1 := (withheld N r (sub_later l3 (sub_later l2 (sub_later l1 uQ))) (sub_later l3 (sub_later l2 vQ)) no).1
  have w2 := (withheld N r (sub_later l3 uQ') vR' no').1
  rw [e1, e2] at w2
  set k : Fin 3 := -(mean u + mean v) with hk
  have closed : ∀ {S}, Later f R S → ∀ c, c ∈ S → mean c = k → c ∈ R := by
    intro S l; induction l with
    | refl => intro c hc _; exact hc
    | @act S m n p l a hp ih =>
      intro c hc e
      rcases Finset.mem_insert.1 hc with rfl | hc
      · exfalso
        have q := mem_und.1 hp
        have e' : -(m + n) = -(mean u + mean v) := by rw [← q.1.1.2, ← q.1.2.2]; exact e
        have g : ∀ a b m n : Fin 3, m ≠ n → a ≠ b → -(m + n) = -(a + b) → (m = a ∧ n = b) ∨ (m = b ∧ n = a) := by decide
        rcases g _ _ m n a.1 o e' with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · exact w1 S l a
        · exact w2 S l a
      · exact ih c hc e
  obtain ⟨T, t, big⟩ := no_meaning_left_behind s (ceiling_never_stops s N) k (cnt R k + 1)
  have : cnt T k ≤ cnt R k := by
    apply Finset.card_le_card; intro c hc
    obtain ⟨hc, e⟩ := Finset.mem_filter.1 hc
    obtain ⟨S, l, cS⟩ := N R r c ⟨T, t, hc⟩
    exact Finset.mem_filter.2 ⟨closed l c cS e, e⟩
  omega
theorem makeable_sw {c : Item} (h : Makeable f c) : Makeable f (sw c) := by
  obtain ⟨R, r, hc⟩ := h; exact ⟨_, reach_sw r, Finset.mem_image_of_mem _ hc⟩
/-- x with x + y is never withheld. The run that never uses up these pairs goes on for ever. A withheld pair can only appear when they are
used up, so it never meets one. Then all its pairs of this kind are made in some run, and there are only finitely many of those. So the
run would be bounded. -/
theorem x_with_sum (s : f 1 1 0) (N : NoneShutOut f) (u v : Item) (hu : Makeable f u) (hv : Makeable f v) (eu : mean u = 0) (ev : mean v = 2) :
    Makeable f (made u v) := by
  by_contra no
  have go := ceiling_never_stops s N
  have f1 : f 1 1 1 := by
    by_contra no
    exact go _ (reach_W s) fun m n a => absurd (by have := a.2; rwa [cnt_W, cnt_W, cnt_W] at this) no
  -- the long run: pairs of x with x + y are always left, and none of its pairs of this kind is withheld
  have long : ∀ k, ∃ R R', Reach f R ∧ Reach f R' ∧ Mirror R R' ∧ 2 ≤ cnt R 0 ∧ 1 ≤ (und R 0 2).card ∧
      (∀ a b, a ∈ R → b ∈ R → mean a = 0 → mean b = 2 → Makeable f (made a b)) ∧ k ≤ R.card := by
    -- one act keeps "nothing withheld here"
    have keep : ∀ {R : Finset Item} {m n : Fin 3} {p : Item × Item}, Reach f R → Allows f R m n → p ∈ und R m n → 1 ≤ (und R 0 2).card →
        (∀ a b, a ∈ R → b ∈ R → mean a = 0 → mean b = 2 → Makeable f (made a b)) →
        ∀ a b, a ∈ insert (made p.1 p.2) R → b ∈ insert (made p.1 p.2) R → mean a = 0 → mean b = 2 → Makeable f (made a b) := by
      intro R m n p r al hp left ok a b ha hb ea eb
      by_contra bad
      have rn := Reach.act r al hp
      have inn := (withheld N rn ha hb bad).2
      obtain ⟨⟨c, d⟩, hcd⟩ := Finset.card_pos.1 left
      have q := mem_und.1 hcd
      have mk := ok c d q.1.1.1 q.1.2.1 q.1.1.2 q.1.2.2
      have h := inn c d (q.1.1.2.trans ea.symm) (q.1.2.2.trans eb.symm) mk
      rcases Finset.mem_insert.1 h with h | h
      · -- the act was that pair itself, so it made no x and no x + y
        injection h with h1 h2
        have old : ∀ z, z ∈ insert (made p.1 p.2) R → mean z ≠ 1 → z ∈ R := by
          intro z hz nz; rcases Finset.mem_insert.1 hz with rfl | hz
          · exfalso; apply nz; show -(mean p.1 + mean p.2) = 1
            rw [← h1, ← h2]; have := q.1.1.2; have := q.1.2.2; simp only at *; simp_all; decide
          · exact hz
        exact bad (ok a b (old a ha (by rw [ea]; decide)) (old b hb (by rw [eb]; decide)) ea eb)
      · exact q.2 h
    intro k; induction k with
    | zero =>
      have M0 : Mirror W W := ⟨by decide, by decide⟩
      have a : Allows f W 1 2 := ⟨by decide, by rw [cnt_W, cnt_W, cnt_W]; exact f1⟩
      have hp : ((y0, made x0 y0) : Item × Item) ∈ und W 1 2 := by decide
      obtain ⟨R', r', M⟩ := mirror_act (reach_W s) (reach_W s) M0 a hp (fun h => absurd h (by decide))
      have ax : Allows f W 0 2 := ⟨by decide, by rw [cnt_W, cnt_W, cnt_W]; exact f1⟩
      have okW : ∀ a b, a ∈ W → b ∈ W → mean a = 0 → mean b = 2 → Makeable f (made a b) := by
        intro a b ha hb ea eb
        by_cases h : made a b ∈ W
        · exact ⟨W, reach_W s, h⟩
        · exact ⟨_, Reach.act (p := (a, b)) (reach_W s) ax (mem_und.2 ⟨⟨⟨ha, ea⟩, hb, eb⟩, h⟩), Finset.mem_insert_self _ _⟩
      exact ⟨_, R', Reach.act (reach_W s) a hp, r', M, by decide, by decide, keep (reach_W s) a hp (by decide) okW, Nat.zero_le _⟩
    | succ k ih =>
      obtain ⟨R, R', r, r', M, two, left, ok, le⟩ := ih
      rcases side_by_side r r' M two with h | h | ⟨m, n, p, S', ⟨a, hp, more⟩, q', K⟩
      · exact absurd h (go R r)
      · exact absurd h (go R' r')
      · have cd : (insert (made p.1 p.2) R).card = R.card + 1 := Finset.card_insert_of_not_mem (mem_und.1 hp).2
        refine ⟨_, S', Reach.act r a hp, q', K, le_trans two (cnt_mono (Finset.subset_insert _ _) 0), ?_, keep r a hp left ok, by omega⟩
        have t := und_add_don R 0 2; have t' := und_add_don (insert (made p.1 p.2) R) 0 2
        rw [don_insert (closed_of_reach r) hp] at t'
        have c0 := cnt_mono (Finset.subset_insert (made p.1 p.2) R) 0; have c2 := cnt_mono (Finset.subset_insert (made p.1 p.2) R) 2
        have := Nat.mul_le_mul c0 c2
        by_cases h : (0 : Fin 3) = m ∧ (2 : Fin 3) = n
        · obtain ⟨rfl, rfl⟩ := h; have := more rfl rfl; rw [if_pos ⟨rfl, rfl⟩] at t'; omega
        · rw [if_neg h] at t'; omega
  -- a record that holds the withheld pair holds all of this kind that is ever made
  obtain ⟨Q, q, uQ⟩ := hu; obtain ⟨B, l, vB⟩ := N Q q v hv
  have b := reach_later q l; have uB := sub_later l uQ
  have inn := (withheld N b uB vB no).2
  set D := (don B 0 2).card with hD
  obtain ⟨R, R', r, _, _, two, left, ok, le⟩ := long (1 + 4 * D + 1)
  have bound : cnt R 0 * cnt R 2 ≤ D := by
    unfold cnt; rw [← Finset.card_product]; apply Finset.card_le_card
    rintro ⟨c, d⟩ h; simp only [Finset.mem_product, Finset.mem_filter] at h
    have h' := inn c d (h.1.2.trans eu.symm) (h.2.2.trans ev.symm) (ok c d h.1.1 h.2.1 h.1.2 h.2.2)
    obtain ⟨a1, a2, _⟩ := (closed_of_reach b).2.2 _ _ h'
    exact mem_don.2 ⟨⟨⟨a1, h.1.2⟩, a2, h.2.2⟩, h'⟩
  have pos2 : 1 ≤ cnt R 2 := by
    rcases Nat.eq_zero_or_pos (cnt R 2) with h | h
    · have := und_add_don R 0 2; rw [h] at this; omega
    · exact h
  have total : R.card = cnt R 0 + cnt R 1 + cnt R 2 := by
    have := Finset.card_eq_sum_card_fiberwise (f := mean) (s := R) (t := Finset.univ) (fun _ _ => Finset.mem_univ _)
    rw [this, Fin.sum_univ_three]; rfl
  have few : cnt R 1 ≤ 1 + 2 * (cnt R 0 * cnt R 2) := by
    have sp := cnt_split (closed_of_reach r) 0 2 (by decide)
    have k : (-(0 + 2) : Fin 3) = 1 := by decide
    have z : st 1 = 1 := rfl
    rw [k, z] at sp
    have t1 := und_add_don R 0 2; have t2 := und_add_don R 2 0; rw [Nat.mul_comm (cnt R 2)] at t2; omega
  have b0 : cnt R 0 ≤ cnt R 0 * cnt R 2 := Nat.le_mul_of_pos_right _ pos2
  have b2 : cnt R 2 ≤ cnt R 0 * cnt R 2 := Nat.le_mul_of_pos_left _ (by omega)
  omega

/-! ## The third mirror: every pair turned round, and the law with it -/
def rv : Item → Item | x0 => x0 | y0 => y0 | made u v => made (rv v) (rv u)
theorem rv_rv : ∀ i, rv (rv i) = i | x0 => rfl | y0 => rfl | made u v => by simp only [rv, rv_rv u, rv_rv v]
theorem rv_inj : Function.Injective rv := fun a b h => by rw [← rv_rv a, h, rv_rv]
theorem mean_rv : ∀ i, mean (rv i) = mean i
  | x0 => rfl
  | y0 => rfl
  | made u v => by show -(mean (rv v) + mean (rv u)) = -(mean u + mean v); rw [mean_rv u, mean_rv v, add_comm]
theorem mem_rv {R : Finset Item} {i : Item} : i ∈ R.image rv ↔ rv i ∈ R := by
  constructor
  · intro h; obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 h; rwa [rv_rv]
  · intro h; exact Finset.mem_image.2 ⟨_, h, rv_rv i⟩
theorem cnt_rv (R : Finset Item) (m : Fin 3) : cnt (R.image rv) m = cnt R m := by
  unfold cnt; rw [← Finset.card_image_of_injective (R.filter fun i => mean i = m) rv_inj]; congr 1; ext i
  simp only [Finset.mem_filter, mem_rv, mean_rv]
def flip (f : ℕ → ℕ → ℕ → Prop) : ℕ → ℕ → ℕ → Prop := fun a b c => f b a c
theorem allows_rv {R : Finset Item} {m n : Fin 3} (a : Allows f R m n) : Allows (flip f) (R.image rv) n m :=
  ⟨a.1.symm, by show f _ _ _; rw [cnt_rv, cnt_rv, cnt_rv, add_comm]; exact a.2⟩
theorem und_rv {R : Finset Item} {m n : Fin 3} {p : Item × Item} (h : p ∈ und R m n) : (rv p.2, rv p.1) ∈ und (R.image rv) n m := by
  have q := mem_und.1 h
  refine mem_und.2 ⟨⟨⟨mem_rv.2 (by rw [rv_rv]; exact q.1.2.1), (mean_rv _).trans q.1.2.2⟩, mem_rv.2 (by rw [rv_rv]; exact q.1.1.1), (mean_rv _).trans q.1.1.2⟩, ?_⟩
  intro k; have := mem_rv.1 k; simp only [rv, rv_rv] at this; exact q.2 this
theorem insert_rv (R : Finset Item) (p : Item × Item) : (insert (made p.1 p.2) R).image rv = insert (made (rv p.2) (rv p.1)) (R.image rv) := by
  rw [Finset.image_insert]; rfl
theorem reach_rv {R : Finset Item} (h : Reach f R) : Reach (flip f) (R.image rv) := by
  induction h with
  | start => have : ({x0, y0} : Finset Item).image rv = {x0, y0} := by decide
             rw [this]; exact Reach.start
  | @act R m n p _ a hp ih => rw [insert_rv]; exact Reach.act (p := (rv p.2, rv p.1)) ih (allows_rv a) (und_rv hp)
theorem later_rv {R S : Finset Item} (h : Later f R S) : Later (flip f) (R.image rv) (S.image rv) := by
  induction h with
  | refl => exact Later.refl
  | @act S m n p _ a hp ih => rw [insert_rv]; exact Later.act (p := (rv p.2, rv p.1)) ih (allows_rv a) (und_rv hp)
theorem makeable_rv {c : Item} (h : Makeable f c) : Makeable (flip f) (rv c) := by
  obtain ⟨R, r, hc⟩ := h; exact ⟨_, reach_rv r, Finset.mem_image_of_mem _ hc⟩
theorem ceiling_rv (N : NoneShutOut f) : NoneShutOut (flip f) := by
  intro R r c mk
  have im : ∀ R : Finset Item, (R.image rv).image rv = R := by
    intro R; ext i; rw [mem_rv, mem_rv, rv_rv]
  obtain ⟨S, l, h⟩ := N (R.image rv) (reach_rv r) (rv c) (makeable_rv mk)
  refine ⟨S.image rv, ?_, mem_rv.2 h⟩
  have := later_rv l; rwa [im] at this
/-- **Nothing is withheld.** Any law on counts that allows the start, under the ceiling: if u and v are made in some run and are other, then
[u, v] is made in some run. The law may treat the two orders of a pair differently. -/
theorem nothing_is_withheld (s : f 1 1 0) (N : NoneShutOut f) (u v : Item) (hu : Makeable f u) (hv : Makeable f v)
    (o : mean u ≠ mean v) : Makeable f (made u v) := by
  -- x with x + y, and then y with x + y by the first mirror
  have to_sum : ∀ {f : ℕ → ℕ → ℕ → Prop}, f 1 1 0 → NoneShutOut f → ∀ u v, Makeable f u → Makeable f v → mean u ≠ 2 → mean v = 2 → Makeable f (made u v) := by
    intro f s N u v hu hv eu ev
    have g : ∀ a : Fin 3, a ≠ 2 → a = 0 ∨ a = 1 := by decide
    rcases g _ eu with e | e
    · exact x_with_sum s N u v hu hv e ev
    · have h := x_with_sum s N (sw u) (sw v) (makeable_sw hu) (makeable_sw hv) (by rw [mean_sw, e]; decide) (by rw [mean_sw, ev]; decide)
      have := makeable_sw h; simpa only [sw, sw_sw] using this
  by_cases ev : mean v = 2
  · exact to_sum s N u v hu hv (fun h => o (h.trans ev.symm)) ev
  by_cases eu : mean u = 2
  · -- the other order, by the third mirror
    have h := to_sum (f := flip f) s (ceiling_rv N) (rv v) (rv u) (makeable_rv hv) (makeable_rv hu) (by rw [mean_rv]; exact ev) (by rw [mean_rv]; exact eu)
    have := makeable_rv h; simpa only [rv, rv_rv] using this
  · -- x with y: if it were withheld, so would y with x be, by the first mirror
    by_contra no
    have no' : ¬ Makeable f (made (sw u) (sw v)) := fun h => no (by have := makeable_sw h; simpa only [sw, sw_sw] using this)
    have g : ∀ a b : Fin 3, a ≠ 2 → b ≠ 2 → a ≠ b → sg a = b ∧ sg b = a := by decide
    have h := g _ _ eu ev o
    exact no' (not_both_orders s N u v (sw u) (sw v) hu hv (makeable_sw hu) (makeable_sw hv) o (by rw [mean_sw]; exact h.1) (by rw [mean_sw]; exact h.2) no)
/-- all that can be built: every comparison behind it was between two that are other -/
def Good : Item → Prop | x0 => True | y0 => True | made u v => Good u ∧ Good v ∧ mean u ≠ mean v
/-- **So everything that can be built is made:** the same things as under "make every comparison". -/
theorem everything_is_made (s : f 1 1 0) (N : NoneShutOut f) : ∀ c, Good c → Makeable f c
  | x0, _ => ⟨_, Reach.start, by simp⟩
  | y0, _ => ⟨_, Reach.start, by simp⟩
  | made u v, g => nothing_is_withheld s N u v (everything_is_made s N u g.1) (everything_is_made s N v g.2.1) g.2.2

/-- (the theorems are about something) the chain's law, "make every comparison", meets the ceiling -/
theorem chains_law_qualifies : NoneShutOut fun _ _ _ => True := by
  have good : ∀ {R}, Reach (fun _ _ _ => True) R → ∀ c, c ∈ R → Good c := by
    intro R r; induction r with
    | start => intro c hc; simp at hc; rcases hc with rfl | rfl <;> trivial
    | @act R m n p r a hp ih =>
      intro c hc; rcases Finset.mem_insert.1 hc with rfl | hc
      · have q := mem_und.1 hp
        exact ⟨ih _ q.1.1.1, ih _ q.1.2.1, by rw [q.1.1.2, q.1.2.2]; exact a.1⟩
      · exact ih c hc
  have trans : ∀ {R S T : Finset Item}, Later (fun _ _ _ => True) R S → Later (fun _ _ _ => True) S T → Later (fun _ _ _ => True) R T := by
    intro R S T h k; induction k with
    | refl => exact h
    | act _ a hp ih => exact Later.act ih a hp
  have build : ∀ c, Good c → ∀ R, Reach (fun _ _ _ => True) R → ∃ S, Later (fun _ _ _ => True) R S ∧ c ∈ S := by
    intro c; induction c with
    | x0 => intro _ R r; exact ⟨R, Later.refl, (closed_of_reach r).1⟩
    | y0 => intro _ R r; exact ⟨R, Later.refl, (closed_of_reach r).2.1⟩
    | made u v iu iv =>
      intro g R r
      obtain ⟨S, l, uS⟩ := iu g.1 R r
      obtain ⟨T, k, vT⟩ := iv g.2.1 S (reach_later r l)
      by_cases h : made u v ∈ T
      · exact ⟨T, trans l k, h⟩
      · exact ⟨_, Later.act (p := (u, v)) (trans l k) ⟨g.2.2, trivial⟩ (mem_und.2 ⟨⟨⟨sub_later k uS, rfl⟩, vT, rfl⟩, h⟩), Finset.mem_insert_self _ _⟩
  intro R r c hc; obtain ⟨Q, q, h⟩ := hc; exact build c (good q c h) R r
end NeverStops

/-! # One x and one y, in the same frame -/
namespace BalancedStart
set_option linter.unusedSectionVars false
open Item
section bridge
variable {M : Type*} [AddCommGroup M] [DecidableEq M] [Fintype M] {F : Frame M} {s : M → ℕ} {L : (M → ℕ) → M → M → Prop} {x y : M}
/-- the three meanings of one pair, and the things made of one x and one y -/
def mu (x y : M) (k : Fin 3) : M := if k = 0 then x else if k = 1 then y else x + y
def ph (x y : M) : NeverStops.Item → Item M | .x0 => start x 0 | .y0 => start y 0 | .made u v => made (ph x y u) (ph x y v)
def good : NeverStops.Item → Prop | .x0 => True | .y0 => True | .made u v => good u ∧ good v ∧ NeverStops.mean u ≠ NeverStops.mean v
/-- the counts q of the three meanings, as counts of all meanings -/
def cv (x y : M) (q : Fin 3 → ℕ) (m : M) : ℕ := if m = x then q 0 else if m = y then q 1 else if m = x + y then q 2 else 0
/-- the law keeps the turns by the three meanings of the pair; no other turn is used -/
def FairP (F : Frame M) (x y : M) (L : (M → ℕ) → M → M → Prop) : Prop :=
  ∀ (k : Fin 3) c u v, L c u v → L (fun m => c (turn F (mu x y k) m)) (turn F (mu x y k) u) (turn F (mu x y k) v)
theorem three_k : ∀ k : Fin 3, k = 0 ∨ k = 1 ∨ k = 2 := by decide
theorem mu_add (F : Frame M) : ∀ m n : Fin 3, m ≠ n → mu x y m + mu x y n = mu x y (-(m + n)) := by
  have a1 : x + (x + y) = y := by rw [← add_assoc, F.two, zero_add]
  have a2 : y + (x + y) = x := by rw [add_comm x y, ← add_assoc, F.two, zero_add]
  intro m n h
  rcases three_k m with rfl | rfl | rfl <;> rcases three_k n with rfl | rfl | rfl
  · exact absurd rfl h
  · rfl
  · exact a1
  · exact add_comm y x
  · exact absurd rfl h
  · exact a2
  · exact (add_comm _ _).trans a1
  · exact (add_comm _ _).trans a2
  · exact absurd rfl h
theorem mu_B (h : F.B x y = 1) : ∀ m n : Fin 3, m ≠ n → F.B (mu x y m) (mu x y n) = 1 := by
  have h' : F.B y x = 1 := by rw [F.symm]; exact h
  have b1 : F.B x (x + y) = 1 := by rw [F.add, F.self, zero_add]; exact h
  have b2 : F.B y (x + y) = 1 := by rw [F.add, F.self, add_zero]; exact h'
  intro m n k
  rcases three_k m with rfl | rfl | rfl <;> rcases three_k n with rfl | rfl | rfl
  · exact absurd rfl k
  · exact h
  · exact b1
  · exact h'
  · exact absurd rfl k
  · exact b2
  · exact (F.symm _ _).trans b1
  · exact (F.symm _ _).trans b2
  · exact absurd rfl k
theorem mu_inj (h : F.B x y = 1) : Function.Injective (mu x y) := by
  intro m n e; by_contra k; have := mu_B h m n k; rw [e, F.self] at this; exact absurd this (by decide)
theorem cv_mu (h : F.B x y = 1) (q : Fin 3 → ℕ) (k : Fin 3) : cv x y q (mu x y k) = q k := by
  have i := mu_inj h
  have n1 : y ≠ x := fun e => absurd (i (show mu x y 1 = mu x y 0 from e)) (by decide)
  have n2 : x + y ≠ x := fun e => absurd (i (show mu x y 2 = mu x y 0 from e)) (by decide)
  have n3 : x + y ≠ y := fun e => absurd (i (show mu x y 2 = mu x y 1 from e)) (by decide)
  have e1 : mu x y 1 = y := rfl
  have e2 : mu x y 2 = x + y := rfl
  unfold cv
  rcases three_k k with rfl | rfl | rfl
  · exact if_pos rfl
  · rw [e1, if_neg n1, if_pos rfl]
  · rw [e2, if_neg n2, if_neg n3, if_pos rfl]
theorem cv_out (q : Fin 3 → ℕ) {m : M} (h : ∀ k, m ≠ mu x y k) : cv x y q m = 0 := by
  have h0 : m ≠ x := h 0
  have h1 : m ≠ y := h 1
  have h2 : m ≠ x + y := h 2
  unfold cv; rw [if_neg h0, if_neg h1, if_neg h2]
theorem cv_ext (h : F.B x y = 1) {c : M → ℕ} {q : Fin 3 → ℕ} (h1 : ∀ k, c (mu x y k) = q k) (h2 : ∀ m, (∀ k, m ≠ mu x y k) → c m = 0) : c = cv x y q := by
  funext m; by_cases k : ∃ k, m = mu x y k
  · obtain ⟨k, rfl⟩ := k; rw [h1, cv_mu h]
  · push_neg at k; rw [h2 m k, cv_out q k]
/-- the turn by one of the three swaps the two others -/
def rho (k j : Fin 3) : Fin 3 := if j = k then k else -(k + j)
theorem rho_rho : ∀ k j, rho k (rho k j) = j := by decide
theorem turn_mu (h : F.B x y = 1) (k j : Fin 3) : turn F (mu x y k) (mu x y j) = mu x y (rho k j) := by
  unfold rho; by_cases e : j = k
  · rw [if_pos e, e, turn_zero F (F.self _)]
  · rw [if_neg e, turn_one F (mu_B h k j (Ne.symm e)), mu_add F j k e, add_comm]
theorem law_turn (h : F.B x y = 1) (fair : FairP F x y L) (k : Fin 3) (q : Fin 3 → ℕ) (m n : Fin 3) :
    L (cv x y q) (mu x y m) (mu x y n) ↔ L (cv x y fun j => q (rho k j)) (mu x y (rho k m)) (mu x y (rho k n)) := by
  have go : ∀ q m n, L (cv x y q) (mu x y m) (mu x y n) → L (cv x y fun j => q (rho k j)) (mu x y (rho k m)) (mu x y (rho k n)) := by
    intro q m n l
    have := fair k _ _ _ l
    rw [turn_mu h, turn_mu h] at this
    have e : (fun m => cv x y q (turn F (mu x y k) m)) = cv x y fun j => q (rho k j) := by
      refine cv_ext h (fun j => by rw [turn_mu h, cv_mu h]) fun m hm => cv_out q fun j e => hm (rho k j) ?_
      have := congrArg (turn F (mu x y k)) e; rwa [turn_turn, turn_mu h] at this
    rwa [e] at this
  refine ⟨go q m n, fun l => ?_⟩
  have := go _ _ _ l; simpa only [rho_rho] using this
/-- on one pair, a law that names nothing reads the counts of u, v and u + v only -/
def cut (L : (M → ℕ) → M → M → Prop) (x y : M) : ℕ → ℕ → ℕ → Prop := fun a b c => L (cv x y fun j => if j = 0 then a else if j = 1 then b else c) x y
theorem law_cut (h : F.B x y = 1) (fair : FairP F x y L) (q : Fin 3 → ℕ) (m n : Fin 3) (ne : m ≠ n) :
    L (cv x y q) (mu x y m) (mu x y n) ↔ cut L x y (q m) (q n) (q (-(m + n))) := by
  have end_ : ∀ q' : Fin 3 → ℕ, L (cv x y q') (mu x y 0) (mu x y 1) ↔ cut L x y (q' 0) (q' 1) (q' 2) := by
    intro q'; unfold cut
    have : q' = fun j => if j = 0 then q' 0 else if j = 1 then q' 1 else q' 2 := by
      funext j; rcases three_k j with rfl | rfl | rfl <;> rfl
    rw [← this]; exact Iff.rfl
  rcases three_k m with rfl | rfl | rfl <;> rcases three_k n with rfl | rfl | rfl
  · exact absurd rfl ne
  · exact end_ q
  · exact (law_turn h fair 0 q 0 2).trans (end_ _)
  · exact (law_turn h fair 2 q 1 0).trans (end_ _)
  · exact absurd rfl ne
  · exact (law_turn h fair 2 q 1 2).trans ((law_turn h fair 0 _ 0 2).trans (end_ _))
  · exact (law_turn h fair 1 q 2 0).trans ((law_turn h fair 0 _ 0 2).trans (end_ _))
  · exact (law_turn h fair 1 q 2 1).trans (end_ _)
  · exact absurd rfl ne
theorem ph_inj (h : F.B x y = 1) : Function.Injective (ph x y) := by
  have ne : x ≠ y := fun e => absurd (mu_inj h (show mu x y 0 = mu x y 1 from e)) (by decide)
  intro u; induction u with
  | x0 => intro v e; cases v with
    | x0 => rfl
    | y0 => unfold ph at e; injection e with e; exact absurd e ne
    | made _ _ => unfold ph at e; cases e
  | y0 => intro v e; cases v with
    | x0 => unfold ph at e; injection e with e; exact absurd e.symm ne
    | y0 => rfl
    | made _ _ => unfold ph at e; cases e
  | made a b iha ihb => intro v e; cases v with
    | x0 => unfold ph at e; cases e
    | y0 => unfold ph at e; cases e
    | made c d => rw [ph, ph] at e; injection e with e1 e2; rw [iha e1, ihb e2]
theorem mean_ph (F : Frame M) : ∀ {i}, good i → mean (ph x y i) = mu x y (NeverStops.mean i)
  | .x0, _ => rfl
  | .y0, _ => rfl
  | .made u v, h => by show mean (ph x y u) + mean (ph x y v) = _; rw [mean_ph F h.1, mean_ph F h.2.1, mu_add F _ _ h.2.2]; rfl
theorem cnt_ph (h : F.B x y = 1) {R : Finset NeverStops.Item} (g : ∀ i ∈ R, good i) : cnt (R.image (ph x y)) = cv x y (NeverStops.cnt R) := by
  refine cv_ext h (fun k => ?_) fun m hm => ?_
  · unfold cnt NeverStops.cnt; rw [← Finset.card_image_of_injective (R.filter fun i => NeverStops.mean i = k) (ph_inj h)]; congr 1; ext i
    simp only [Finset.mem_filter, Finset.mem_image]; constructor
    · rintro ⟨⟨j, hj, rfl⟩, e⟩; rw [mean_ph F (g j hj)] at e; exact ⟨j, ⟨hj, mu_inj h e⟩, rfl⟩
    · rintro ⟨j, ⟨hj, e⟩, rfl⟩; exact ⟨⟨j, hj, rfl⟩, by rw [mean_ph F (g j hj), e]⟩
  · unfold cnt; rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]; intro i hi e
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hi; rw [mean_ph F (g j hj)] at e; exact hm _ e.symm
theorem good_reach {f : ℕ → ℕ → ℕ → Prop} {R : Finset NeverStops.Item} (r : NeverStops.Reach f R) : ∀ i ∈ R, good i := by
  induction r with
  | start => intro i h; rcases Finset.mem_insert.1 h with rfl | h
             · trivial
             · rw [Finset.mem_singleton.1 h]; trivial
  | @act R m n p _ a hp ih =>
    intro i h; have q := NeverStops.mem_und.1 hp
    rcases Finset.mem_insert.1 h with rfl | h
    · exact ⟨ih _ q.1.1.1, ih _ q.1.2.1, by rw [q.1.1.2, q.1.2.2]; exact a.1⟩
    · exact ih i h
theorem allows_ph (h : F.B x y = 1) (fair : FairP F x y L) {R : Finset NeverStops.Item} (g : ∀ i ∈ R, good i) (m n : Fin 3) (ne : m ≠ n) :
    Allows F L (R.image (ph x y)) (mu x y m) (mu x y n) ↔ NeverStops.Allows (cut L x y) R m n := by
  unfold Allows NeverStops.Allows; rw [cnt_ph h g, law_cut h fair _ _ _ ne]
  exact ⟨fun k => ⟨ne, k.2⟩, fun k => ⟨mu_B h m n ne, k.2⟩⟩
/-- a step in the frame is a step there -/
theorem back_step (h : F.B x y = 1) (fair : FairP F x y L) {R : Finset NeverStops.Item} (g : ∀ i ∈ R, good i) {m' n' : M} {p' : Item M × Item M}
    (a : Allows F L (R.image (ph x y)) m' n') (hp : p' ∈ und (R.image (ph x y)) m' n') :
    ∃ m n p, NeverStops.Allows (cut L x y) R m n ∧ p ∈ NeverStops.und R m n ∧ p' = (ph x y p.1, ph x y p.2) := by
  have q := mem_und.1 hp
  obtain ⟨u, hu, eu⟩ := Finset.mem_image.1 q.1.1.1; obtain ⟨v, hv, ev⟩ := Finset.mem_image.1 q.1.2.1
  have mu' : mu x y (NeverStops.mean u) = m' := by rw [← mean_ph F (g u hu), eu]; exact q.1.1.2
  have mv' : mu x y (NeverStops.mean v) = n' := by rw [← mean_ph F (g v hv), ev]; exact q.1.2.2
  have ne : NeverStops.mean u ≠ NeverStops.mean v := fun e => by have := a.1; rw [← mu', ← mv', e, F.self] at this; exact absurd this (by decide)
  rw [← mu', ← mv'] at a
  refine ⟨_, _, (u, v), (allows_ph h fair g _ _ ne).1 a, NeverStops.mem_und.2 ⟨⟨⟨hu, rfl⟩, hv, rfl⟩, fun k => q.2 ?_⟩, Prod.ext eu.symm ev.symm⟩
  rw [← eu, ← ev]; exact Finset.mem_image_of_mem (ph x y) k
theorem forth_step (h : F.B x y = 1) {R : Finset NeverStops.Item} (g : ∀ i ∈ R, good i) {m n : Fin 3} {p : NeverStops.Item × NeverStops.Item}
    (hp : p ∈ NeverStops.und R m n) : (ph x y p.1, ph x y p.2) ∈ und (R.image (ph x y)) (mu x y m) (mu x y n) := by
  have q := NeverStops.mem_und.1 hp
  refine mem_und.2 ⟨⟨⟨Finset.mem_image_of_mem _ q.1.1.1, by rw [mean_ph F (g _ q.1.1.1), q.1.1.2]⟩, Finset.mem_image_of_mem _ q.1.2.1, by rw [mean_ph F (g _ q.1.2.1), q.1.2.2]⟩, fun k => q.2 ?_⟩
  obtain ⟨i, hi, e⟩ := Finset.mem_image.1 k
  have : i = p.1.made p.2 := ph_inj h (e.trans rfl)
  exact this ▸ hi
theorem forth (h : F.B x y = 1) (fair : FairP F x y L) (hs : ∀ m, s m = if m = x ∨ m = y then 1 else 0) {R : Finset NeverStops.Item} (r : NeverStops.Reach (cut L x y) R) :
    Reach F s L (R.image (ph x y)) := by
  induction r with
  | start =>
    have : ({NeverStops.Item.x0, NeverStops.Item.y0} : Finset NeverStops.Item).image (ph x y) = S s := by
      ext i; rw [Finset.image_insert, Finset.image_singleton, Finset.mem_insert, Finset.mem_singleton, mem_S]; constructor
      · rintro (rfl | rfl)
        · exact ⟨x, 0, by rw [hs, if_pos (Or.inl rfl)]; omega, rfl⟩
        · exact ⟨y, 0, by rw [hs, if_pos (Or.inr rfl)]; omega, rfl⟩
      · rintro ⟨m, j, k, rfl⟩; rw [hs] at k; split_ifs at k with e
        · obtain rfl : j = 0 := by omega
          rcases e with rfl | rfl
          · exact Or.inl rfl
          · exact Or.inr rfl
        · omega
    rw [this]; exact Reach.start
  | @act R m n p r a hp ih =>
    rw [Finset.image_insert]
    exact Reach.act (p := (ph x y p.1, ph x y p.2)) ih ((allows_ph h fair (good_reach r) m n a.1).2 a) (forth_step h (good_reach r) hp)
theorem back_reach (h : F.B x y = 1) (fair : FairP F x y L) (hs : ∀ m, s m = if m = x ∨ m = y then 1 else 0) {R' : Finset (Item M)} (r : Reach F s L R') :
    ∃ R, NeverStops.Reach (cut L x y) R ∧ R' = R.image (ph x y) := by
  induction r with
  | start =>
    refine ⟨_, NeverStops.Reach.start, ?_⟩
    ext i; rw [Finset.image_insert, Finset.image_singleton, Finset.mem_insert, Finset.mem_singleton, mem_S]; constructor
    · rintro ⟨m, j, k, rfl⟩; rw [hs] at k; split_ifs at k with e
      · obtain rfl : j = 0 := by omega
        rcases e with rfl | rfl
        · exact Or.inl rfl
        · exact Or.inr rfl
      · omega
    · rintro (rfl | rfl)
      · exact ⟨x, 0, by rw [hs, if_pos (Or.inl rfl)]; omega, rfl⟩
      · exact ⟨y, 0, by rw [hs, if_pos (Or.inr rfl)]; omega, rfl⟩
  | @act R' m' n' p' _ a hp ih =>
    obtain ⟨R, r, rfl⟩ := ih
    obtain ⟨m, n, p, a', hp', rfl⟩ := back_step h fair (good_reach r) a hp
    exact ⟨_, NeverStops.Reach.act r a' hp', by rw [Finset.image_insert]; rfl⟩
theorem back_later (h : F.B x y = 1) (fair : FairP F x y L) {R : Finset NeverStops.Item} (r : NeverStops.Reach (cut L x y) R) {T' : Finset (Item M)}
    (l : Later F L (R.image (ph x y)) T') : ∃ T, NeverStops.Later (cut L x y) R T ∧ T' = T.image (ph x y) := by
  induction l with
  | refl => exact ⟨R, NeverStops.Later.refl, rfl⟩
  | @act T' m' n' p' _ a hp ih =>
    obtain ⟨T, l, rfl⟩ := ih
    obtain ⟨m, n, p, a', hp', rfl⟩ := back_step h fair (good_reach (NeverStops.reach_later r l)) a hp
    exact ⟨_, NeverStops.Later.act l a' hp', by rw [Finset.image_insert]; rfl⟩
/-- **One x and one y, on any number of pairs: nothing is withheld.** -/
theorem pair_nothing (h : F.B x y = 1) (hs : ∀ m, s m = if m = x ∨ m = y then 1 else 0) (fair : FairP F x y L) (act : Acts F s L) (N : NoneShutOut F s L) :
    ¬ Withholds F s L := by
  have first : ∀ {R}, NeverStops.Reach (cut L x y) R → R = {NeverStops.Item.x0, NeverStops.Item.y0} ∨ cut L x y 1 1 0 := by
    intro R r; induction r with
    | start => exact Or.inl rfl
    | @act R m n p r a hp ih =>
      rcases ih with rfl | ih
      · right; have q := NeverStops.mem_und.1 hp
        have two : ∀ i ∈ ({NeverStops.Item.x0, NeverStops.Item.y0} : Finset NeverStops.Item), NeverStops.mean i = 0 ∨ NeverStops.mean i = 1 := by decide
        have hm := two _ q.1.1.1; have hn := two _ q.1.2.1; rw [q.1.1.2] at hm; rw [q.1.2.2] at hn
        have a2 := a.2
        have c0 : NeverStops.cnt {NeverStops.Item.x0, NeverStops.Item.y0} 0 = 1 := by decide
        have c1 : NeverStops.cnt {NeverStops.Item.x0, NeverStops.Item.y0} 1 = 1 := by decide
        have c2 : NeverStops.cnt {NeverStops.Item.x0, NeverStops.Item.y0} 2 = 0 := by decide
        have e1 : (-(0 + 1) : Fin 3) = 2 := by decide
        have e2 : (-(1 + 0) : Fin 3) = 2 := by decide
        rcases hm with rfl | rfl <;> rcases hn with rfl | rfl
        · exact absurd rfl a.1
        · rwa [e1, c0, c1, c2] at a2
        · rwa [e2, c0, c1, c2] at a2
        · exact absurd rfl a.1
      · exact Or.inr ih
  have s1 : cut L x y 1 1 0 := by
    obtain ⟨R', r', ne⟩ := act
    obtain ⟨R, r, rfl⟩ := back_reach h fair hs r'
    refine (first r).resolve_left fun e => ne ?_
    have st := forth h fair hs (NeverStops.Reach.start (f := cut L x y))
    subst e; obtain ⟨R0, r0, e0⟩ := back_reach h fair hs (Reach.start (F := F) (s := s) (L := L))
    apply Finset.Subset.antisymm _ (S_sub st)
    have sub := NeverStops.closed_of_reach r0
    rw [e0]; intro i hi; obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hi
    rcases Finset.mem_insert.1 hj with rfl | hj
    · exact Finset.mem_image_of_mem _ sub.1
    · rw [Finset.mem_singleton.1 hj]; exact Finset.mem_image_of_mem _ sub.2.1
  have mk : ∀ {c'}, Makeable F s L c' → ∃ c, NeverStops.Makeable (cut L x y) c ∧ good c ∧ c' = ph x y c := by
    rintro c' ⟨R', r', hc⟩; obtain ⟨R, r, rfl⟩ := back_reach h fair hs r'
    obtain ⟨c, hcR, rfl⟩ := Finset.mem_image.1 hc; exact ⟨c, ⟨R, r, hcR⟩, good_reach r c hcR, rfl⟩
  have mk' : ∀ {c}, NeverStops.Makeable (cut L x y) c → Makeable F s L (ph x y c) := by
    rintro c ⟨R, r, hc⟩; exact ⟨_, forth h fair hs r, Finset.mem_image_of_mem _ hc⟩
  have N' : NeverStops.NoneShutOut (cut L x y) := by
    intro R r c hc
    obtain ⟨T', l, hT⟩ := N _ (forth h fair hs r) _ (mk' hc)
    obtain ⟨T, l', rfl⟩ := back_later h fair r l
    obtain ⟨d, hd, e⟩ := Finset.mem_image.1 hT
    exact ⟨T, l', ph_inj h e ▸ hd⟩
  rintro ⟨u', v', hu, hv, o, no⟩
  obtain ⟨u, hu1, gu, rfl⟩ := mk hu; obtain ⟨v, hv1, gv, rfl⟩ := mk hv
  refine no (mk' (NeverStops.nothing_is_withheld s1 N' u v hu1 hv1 fun e => ?_))
  rw [mean_ph F gu, mean_ph F gv, e, F.self] at o; exact absurd o (by decide)
/-- **The whole answer, in one statement.** Any number of pairs; any start that hangs together, with every thing other to some start thing. Some law
that names nothing acts, shuts nothing out by order, and withholds a comparison for ever, exactly when the start is not both closed and equal, and is
not one x and one y. -/
theorem whole_answer (some : ∃ m, 1 ≤ s m) (idle : ∀ m, 1 ≤ s m → ∃ n, 1 ≤ s n ∧ F.B m n = 1)
    (join : ∀ u v, 1 ≤ s u → 1 ≤ s v → Relation.ReflTransGen (fun a b => 1 ≤ s a ∧ 1 ≤ s b ∧ F.B a b = 1) u v) :
    (∃ L, Fair F L ∧ Acts F s L ∧ NoneShutOut F s L ∧ Withholds F s L) ↔
      ¬ ((∀ u v, 1 ≤ s u → 1 ≤ s v → F.B u v = 1 → 1 ≤ s (u + v)) ∧ ∀ u v, 1 ≤ s u → 1 ≤ s v → s u = s v) ∧
      ¬ ∃ x y, F.B x y = 1 ∧ ∀ m, s m = if m = x ∨ m = y then 1 else 0 := by
  by_cases pair : ∃ x y, F.B x y = 1 ∧ ∀ m, s m = if m = x ∨ m = y then 1 else 0
  · refine ⟨?_, fun k => absurd pair k.2⟩
    rintro ⟨L, fair, act, N, w⟩; obtain ⟨x, y, h, hs⟩ := pair; exact absurd w (pair_nothing h hs (fun k => fair _) act N)
  · rw [the_answer some idle join pair]; exact ⟨fun k => ⟨k, pair⟩, fun k => k.1⟩
end bridge
end BalancedStart

/-! # Things that are silent to all the rest change nothing -/
namespace BalancedStart
set_option linter.unusedSectionVars false
open Item
section idle
variable {M : Type*} [AddCommGroup M] [DecidableEq M] [Fintype M] {F : Frame M} {s : M → ℕ} {L L0 : (M → ℕ) → M → M → Prop}
variable (F s) in
/-- there at the start, and silent to all that is there -/
def Idle (m : M) : Prop := 1 ≤ s m ∧ ¬ Live F s m
open Classical in
variable (F s) in
/-- the start without the idle things, and the idle things -/
noncomputable def s0 : M → ℕ := fun m => if Live F s m then s m else 0
open Classical in
variable (F s) in
noncomputable def ec : M → ℕ := fun m => if Idle F s m then s m else 0
open Classical in
variable (F s) in
noncomputable def Em : Finset (Item M) := (S s).filter fun i => Idle F s (mean i)
variable (F s) in
def Quiet (m : M) : Prop := ∀ a, Idle F s a → F.B a m = 0
theorem s0_pos {m : M} : 1 ≤ s0 F s m ↔ Live F s m := by
  unfold s0; split_ifs with h
  · exact ⟨fun _ => h, fun _ => h.1⟩
  · exact ⟨fun k => by omega, fun k => absurd k h⟩
theorem quiet_of {m : M} (h : 1 ≤ s m) : Quiet F s m := fun _ ha => (bit _).resolve_right fun b => ha.2 ⟨ha.1, m, h, b⟩
theorem quiet_add {m n : M} (h : Quiet F s m) (k : Quiet F s n) : Quiet F s (m + n) := fun a ha => by rw [F.add, h a ha, k a ha, add_zero]
/-- a sum of two quiet others is not idle -/
theorem not_idle {m n : M} (b : F.B m n = 1) (h : Quiet F s m) : ¬ Idle F s (m + n) := by
  intro k; have := h _ k; rw [F.add', F.self, zero_add, F.symm, b] at this; exact absurd this (by decide)
open Classical in
theorem mem_Em {i : Item M} : i ∈ Em F s ↔ i ∈ S s ∧ Idle F s (mean i) := by unfold Em; exact Finset.mem_filter
theorem S_split : S s = S (s0 F s) ∪ Em F s := by
  ext i; rw [Finset.mem_union, mem_Em, mem_S, mem_S]; constructor
  · rintro ⟨m, j, h, rfl⟩
    by_cases l : Live F s m
    · exact Or.inl ⟨m, j, by unfold s0; rw [if_pos l]; exact h, rfl⟩
    · exact Or.inr ⟨⟨m, j, h, rfl⟩, by show 1 ≤ s m; omega, l⟩
  · rintro (⟨m, j, h, rfl⟩ | h)
    · unfold s0 at h; split_ifs at h
      · exact ⟨m, j, h, rfl⟩
      · omega
    · exact h.1
/-- what is made without the idle things is quiet and not idle -/
theorem inv0 {R : Finset (Item M)} (r : Reach F (s0 F s) L0 R) : ∀ i ∈ R, Quiet F s (mean i) ∧ ¬ Idle F s (mean i) := by
  induction r with
  | start => intro i h; obtain ⟨m, j, h, rfl⟩ := mem_S.1 h
             have l : Live F s m := s0_pos.1 (by omega)
             exact ⟨quiet_of l.1, fun k => k.2 l⟩
  | @act R m n p _ a hp ih =>
    intro i h; rcases Finset.mem_insert.1 h with rfl | h
    · have q := mem_und.1 hp
      exact ⟨quiet_add (ih _ q.1.1.1).1 (ih _ q.1.2.1).1, not_idle (by rw [q.1.1.2, q.1.2.2]; exact a.1) (ih _ q.1.1.1).1⟩
    · exact ih i h
theorem cnt_join {R : Finset (Item M)} (g : ∀ i ∈ R, ¬ Idle F s (mean i)) : cnt (R ∪ Em F s) = fun m => cnt R m + ec F s m := by
  funext m; unfold cnt; rw [Finset.filter_union, Finset.card_union_of_disjoint]
  · congr 1; unfold ec; split_ifs with h
    · have : ((Em F s).filter fun i => mean i = m) = (S s).filter fun i => mean i = m := by
        ext i; rw [Finset.mem_filter, Finset.mem_filter, mem_Em]; constructor
        · rintro ⟨h1, h2⟩; exact ⟨h1.1, h2⟩
        · rintro ⟨h1, h2⟩; exact ⟨⟨h1, h2 ▸ h⟩, h2⟩
      rw [this]; exact cnt_S m
    · rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]; intro i hi e; exact h (e ▸ (mem_Em.1 hi).2)
  · rw [Finset.disjoint_left]; intro i h h'; exact g i (Finset.mem_filter.1 h).1 (mem_Em.1 (Finset.mem_filter.1 h').1).2
variable (F s L L0) in
/-- the two laws agree, with and without the idle things -/
def Match : Prop := ∀ R, Reach F (s0 F s) L0 R → ∀ m n p, F.B m n = 1 → p ∈ und R m n → (L0 (cnt R) m n ↔ L (fun m => cnt R m + ec F s m) m n)
theorem und_join {R : Finset (Item M)} (g : ∀ i ∈ R, Quiet F s (mean i) ∧ ¬ Idle F s (mean i)) {m n : M} (b : F.B m n = 1) {p : Item M × Item M} :
    p ∈ und (R ∪ Em F s) m n ↔ p ∈ und R m n := by
  have qt : ∀ i ∈ R ∪ Em F s, Quiet F s (mean i) := by
    intro i hi; rcases Finset.mem_union.1 hi with h | h
    · exact (g i h).1
    · exact quiet_of (mem_Em.1 h).2.1
  rw [mem_und, mem_und]; constructor
  · rintro ⟨⟨⟨h1, e1⟩, h2, e2⟩, no⟩
    have n1 : p.1 ∉ Em F s := fun k => by
      have := qt _ h2 _ (mem_Em.1 k).2; rw [e1, e2, b] at this; exact absurd this (by decide)
    have n2 : p.2 ∉ Em F s := fun k => by
      have := qt _ h1 _ (mem_Em.1 k).2; rw [e1, e2, F.symm, b] at this; exact absurd this (by decide)
    exact ⟨⟨⟨(Finset.mem_union.1 h1).resolve_right n1, e1⟩, (Finset.mem_union.1 h2).resolve_right n2, e2⟩, fun k => no (Finset.mem_union_left _ k)⟩
  · rintro ⟨⟨⟨h1, e1⟩, h2, e2⟩, no⟩
    exact ⟨⟨⟨Finset.mem_union_left _ h1, e1⟩, Finset.mem_union_left _ h2, e2⟩, fun k => (Finset.mem_union.1 k).elim no fun k => no_made _ _ (mem_Em.1 k).1⟩
theorem idle_forth (mt : Match F s L L0) {R : Finset (Item M)} (r : Reach F (s0 F s) L0 R) : Reach F s L (R ∪ Em F s) := by
  induction r with
  | start => rw [← S_split]; exact Reach.start
  | @act R m n p r a hp ih =>
    rw [Finset.insert_union]
    have g := inv0 r
    exact Reach.act ih ⟨a.1, by rw [cnt_join fun i h => (g i h).2]; exact (mt R r m n p a.1 hp).1 a.2⟩ ((und_join g a.1).2 hp)
theorem idle_back (mt : Match F s L L0) {R' : Finset (Item M)} (r : Reach F s L R') : ∃ R, Reach F (s0 F s) L0 R ∧ R' = R ∪ Em F s := by
  induction r with
  | start => exact ⟨_, Reach.start, S_split⟩
  | @act R' m n p _ a hp ih =>
    obtain ⟨R, r, rfl⟩ := ih
    have g := inv0 r
    have hp' := (und_join g a.1).1 hp
    have a2 := a.2; rw [cnt_join fun i h => (g i h).2] at a2
    exact ⟨_, Reach.act r ⟨a.1, (mt R r m n p a.1 hp').2 a2⟩ hp', by rw [Finset.insert_union]⟩
theorem idle_later (mt : Match F s L L0) {R T' : Finset (Item M)} (r : Reach F (s0 F s) L0 R) (l : Later F L (R ∪ Em F s) T') :
    ∃ T, Later F L0 R T ∧ T' = T ∪ Em F s := by
  induction l with
  | refl => exact ⟨R, Later.refl, rfl⟩
  | @act T' m n p _ a hp ih =>
    obtain ⟨T, l, rfl⟩ := ih
    have rT := reach_later r l; have g := inv0 rT
    have hp' := (und_join g a.1).1 hp
    have a2 := a.2; rw [cnt_join fun i h => (g i h).2] at a2
    exact ⟨_, Later.act l ⟨a.1, (mt T rT m n p a.1 hp').2 a2⟩ hp', by rw [Finset.insert_union]⟩
theorem idle_later' (mt : Match F s L L0) {R T : Finset (Item M)} (r : Reach F (s0 F s) L0 R) (l : Later F L0 R T) :
    Later F L (R ∪ Em F s) (T ∪ Em F s) := by
  induction l with
  | refl => exact Later.refl
  | @act T m n p l a hp ih =>
    rw [Finset.insert_union]
    have rT := reach_later r l; have g := inv0 rT
    exact Later.act ih ⟨a.1, by rw [cnt_join fun i h => (g i h).2]; exact (mt T rT m n p a.1 hp).1 a.2⟩ ((und_join g a.1).2 hp)
/-- **The idle things change nothing:** acting, shutting nothing out and withholding are the same with them and without them. -/
theorem idle_same (mt : Match F s L L0) : (Acts F s L ↔ Acts F (s0 F s) L0) ∧ (NoneShutOut F s L ↔ NoneShutOut F (s0 F s) L0) ∧ (Withholds F s L ↔ Withholds F (s0 F s) L0) := by
  have up : ∀ {c}, Makeable F (s0 F s) L0 c → Makeable F s L c := fun ⟨R, r, h⟩ => ⟨_, idle_forth mt r, Finset.mem_union_left _ h⟩
  have down : ∀ {c}, Makeable F s L c → Makeable F (s0 F s) L0 c ∨ c ∈ Em F s := by
    rintro c ⟨R', r', h⟩; obtain ⟨R, r, rfl⟩ := idle_back mt r'
    exact (Finset.mem_union.1 h).imp (fun h => ⟨R, r, h⟩) id
  have not_in : ∀ {c}, Makeable F (s0 F s) L0 c → c ∉ Em F s := fun ⟨R, r, h⟩ k => (inv0 r _ h).2 (mem_Em.1 k).2
  have qt : ∀ {c}, Makeable F s L c → Quiet F s (mean c) := fun h => (down h).elim (fun ⟨R, r, h⟩ => (inv0 r _ h).1) fun h => quiet_of (mem_Em.1 h).2.1
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · rintro ⟨R', r', ne⟩; obtain ⟨R, r, rfl⟩ := idle_back mt r'
    exact ⟨R, r, fun e => ne (by rw [e, ← S_split])⟩
  · rintro ⟨R, r, ne⟩; refine ⟨_, idle_forth mt r, fun e => ne (Finset.Subset.antisymm (fun i hi => ?_) (S_sub r))⟩
    have : i ∈ S (s0 F s) ∪ Em F s := by rw [← S_split, ← e]; exact Finset.mem_union_left _ hi
    exact (Finset.mem_union.1 this).resolve_right fun k => (inv0 r i hi).2 (mem_Em.1 k).2
  · intro N R r c hc
    obtain ⟨T', l, h⟩ := N _ (idle_forth mt r) c (up hc)
    obtain ⟨T, l', rfl⟩ := idle_later mt r l
    exact ⟨T, l', (Finset.mem_union.1 h).resolve_right (not_in hc)⟩
  · intro N R' r' c hc
    obtain ⟨R, r, rfl⟩ := idle_back mt r'
    rcases down hc with h | h
    · obtain ⟨T, l, k⟩ := N R r c h; exact ⟨_, idle_later' mt r l, Finset.mem_union_left _ k⟩
    · exact ⟨_, Later.refl, Finset.mem_union_right _ h⟩
  · rintro ⟨u, v, hu, hv, o, no⟩
    have nu : u ∉ Em F s := fun k => by have := qt hv _ (mem_Em.1 k).2; rw [o] at this; exact absurd this (by decide)
    have nv : v ∉ Em F s := fun k => by have := qt hu _ (mem_Em.1 k).2; rw [F.symm, o] at this; exact absurd this (by decide)
    exact ⟨u, v, (down hu).resolve_right nu, (down hv).resolve_right nv, o, fun k => no (up k)⟩
  · rintro ⟨u, v, hu, hv, o, no⟩
    exact ⟨u, v, up hu, up hv, o, fun k => (down k).elim no fun k => no_made _ _ (mem_Em.1 k).1⟩
open Classical in
/-- a law that does not look at the idle things -/
noncomputable def lv (F : Frame M) (c : M → ℕ) : M → ℕ := fun m => if 1 ≤ c m ∧ ∃ n, 1 ≤ c n ∧ F.B m n = 1 then c m else 0
theorem lv_turn (c : M → ℕ) (a : M) : lv F (fun m => c (turn F a m)) = fun m => lv F c (turn F a m) := by
  funext m; unfold lv
  have : (∃ n, 1 ≤ c (turn F a n) ∧ F.B m n = 1) ↔ ∃ n, 1 ≤ c n ∧ F.B (turn F a m) n = 1 := by
    constructor
    · rintro ⟨n, h1, h2⟩; exact ⟨turn F a n, h1, by rw [turn_B]; exact h2⟩
    · rintro ⟨n, h1, h2⟩; exact ⟨turn F a n, by rw [turn_turn]; exact h1, by have := turn_B F a (turn F a m) n; rw [turn_turn] at this; rw [this]; exact h2⟩
  simp only [this]
theorem fair_lv (h : Fair F L0) : Fair F fun c u v => L0 (lv F c) u v := fun a c u v k => by
  show L0 (lv F fun m => c (turn F a m)) _ _; rw [lv_turn]; exact h a _ _ _ k
theorem match_lv : Match F s (fun c u v => L0 (lv F c) u v) L0 := by
  intro R r m n p _ _
  have e : lv F (fun m => cnt R m + ec F s m) = cnt R := by
    have g := inv0 r
    have there : ∀ n, 1 ≤ cnt R n + ec F s n → Quiet F s n := by
      intro n h; by_cases k : 1 ≤ cnt R n
      · obtain ⟨i, hi, e⟩ := pick k; rw [← e]; exact (g i hi).1
      · unfold ec at h; split_ifs at h with j
        · exact quiet_of j.1
        · omega
    funext x; unfold lv
    by_cases id : Idle F s x
    · have z : cnt R x = 0 := by
        by_contra k; obtain ⟨i, hi, e⟩ := pick (R := R) (m := x) (by omega); exact (g i hi).2 (e ▸ id)
      rw [if_neg, z]; rintro ⟨_, n, h1, h2⟩
      rw [there n h1 x id] at h2; exact absurd h2 (by decide)
    · have z : ec F s x = 0 := if_neg id
      by_cases k : 1 ≤ cnt R x
      · suffices hx : 1 ≤ cnt R x + ec F s x ∧ ∃ n, 1 ≤ cnt R n + ec F s n ∧ F.B x n = 1 by
          rw [if_pos hx]; show cnt R x + ec F s x = cnt R x; omega
        refine ⟨by omega, ?_⟩
        obtain ⟨i, hi, e⟩ := pick k
        cases i with
        | start m j =>
          have h := (closed r).1 m j hi
          have l : Live F s m := s0_pos.1 (by omega)
          obtain ⟨n, h1, h2⟩ := l.2
          have ln := s0_pos.2 (live_pair l.1 h1 h2).2
          have := s_le r n
          exact ⟨n, by omega, by rw [← e]; exact h2⟩
        | made u v =>
          obtain ⟨hu, _, b⟩ := (closed r).2 u v hi
          refine ⟨mean u, by have := cnt_pos hu; omega, ?_⟩
          rw [← e]; show F.B (mean u + mean v) (mean u) = 1; rw [F.add', F.self, zero_add, F.symm]; exact b
      · rw [if_neg fun h => by have h1 : 1 ≤ cnt R x + ec F s x := h.1; omega]; omega
  show L0 (cnt R) m n ↔ L0 (lv F fun m => cnt R m + ec F s m) m n
  rw [e]
/-- **The whole answer, for any start whose acting part hangs together.** Things that are silent to all the rest may be there, in any number: a law may
read how many there are, and still nothing changes. -/
theorem whole_answer_idle (some : ∃ m, Live F s m)
    (join : ∀ u v, Live F s u → Live F s v → Relation.ReflTransGen (fun a b => Live F s a ∧ Live F s b ∧ F.B a b = 1) u v) :
    (∃ L, Fair F L ∧ Acts F s L ∧ NoneShutOut F s L ∧ Withholds F s L) ↔
      ¬ ((∀ u v, Live F s u → Live F s v → F.B u v = 1 → Live F s (u + v)) ∧ ∀ u v, Live F s u → Live F s v → s u = s v) ∧
      ¬ ∃ x y, F.B x y = 1 ∧ s x = 1 ∧ s y = 1 ∧ ∀ m, Live F s m → m = x ∨ m = y := by
  constructor
  · rintro ⟨L, fair, act, N, w⟩
    refine ⟨fun k => ?_, ?_⟩
    · obtain ⟨u, v, hu, hv, o, no⟩ := w
      exact no (nothing_is_withheld fair ⟨k.1, k.2, join⟩ N act u v hu hv o)
    · rintro ⟨x, y, h, sx, sy, only⟩
      have lxy := live_pair (F := F) (s := s) (by omega) (by omega) h
      have mt : Match F s L fun c u v => L (fun m => c m + ec F s m) u v := fun _ _ _ _ _ _ _ => Iff.rfl
      obtain ⟨e1, e2, e3⟩ := idle_same mt
      refine pair_nothing (F := F) (s := s0 F s) h (fun m => ?_) (fun k c u v l => ?_) (e1.1 act) (e2.1 N) (e3.1 w)
      · unfold s0; by_cases l : Live F s m
        · rw [if_pos l, if_pos (only m l)]; rcases only m l with rfl | rfl
          · exact sx
          · exact sy
        · rw [if_neg l, if_neg]; rintro (rfl | rfl)
          · exact l lxy.1
          · exact l lxy.2
      · -- the turns of the pair leave the idle things alone
        have sil : ∀ m, Idle F s m → F.B (mu x y k) m = 0 := by
          intro m hm
          have qx := quiet_of (F := F) (s := s) lxy.1.1; have qy := quiet_of (F := F) (s := s) lxy.2.1
          rw [F.symm]; rcases three_k k with rfl | rfl | rfl
          · exact qx m hm
          · exact qy m hm
          · exact quiet_add qx qy m hm
        have fix : ∀ m, ec F s (turn F (mu x y k) m) = ec F s m := by
          intro m; by_cases i : Idle F s m
          · rw [turn_zero F (sil m i)]
          · have i' : ¬ Idle F s (turn F (mu x y k) m) := fun j => i (by have := turn_turn F (mu x y k) m; rw [turn_zero F (sil _ j)] at this; rwa [this] at j)
            unfold ec; rw [if_neg i, if_neg i']
        have := fair (mu x y k) _ _ _ l
        simpa only [fix] using this
  · rintro ⟨nc, np⟩
    have pos := fun {m} => s0_pos (F := F) (s := s) (m := m)
    obtain ⟨m0, h0⟩ := some
    have eqs : ∀ {m}, Live F s m → s0 F s m = s m := fun h => if_pos h
    have np' : ¬ ∃ x y, F.B x y = 1 ∧ ∀ m, s0 F s m = if m = x ∨ m = y then 1 else 0 := by
      rintro ⟨x, y, h, hs⟩
      have lx : Live F s x := pos.1 (by rw [hs, if_pos (Or.inl rfl)])
      have ly : Live F s y := pos.1 (by rw [hs, if_pos (Or.inr rfl)])
      refine np ⟨x, y, h, by rw [← eqs lx, hs, if_pos (Or.inl rfl)], by rw [← eqs ly, hs, if_pos (Or.inr rfl)], fun m hm => ?_⟩
      by_contra k; have := pos.2 hm; rw [hs, if_neg k] at this; omega
    obtain ⟨L0, fair, act, N, w⟩ := (whole_answer (F := F) (s := s0 F s) ⟨m0, pos.2 h0⟩
      (fun m h => by obtain ⟨n, h1, h2⟩ := (pos.1 h).2; exact ⟨n, pos.2 (live_pair (pos.1 h).1 h1 h2).2, h2⟩)
      (fun u v hu hv => Relation.ReflTransGen.mono (fun a b h => ⟨pos.2 h.1, pos.2 h.2.1, h.2.2⟩) (join u v (pos.1 hu) (pos.1 hv)))).2
      ⟨fun k => nc ⟨fun u v hu hv h => pos.1 (k.1 u v (pos.2 hu) (pos.2 hv) h), fun u v hu hv => by have := k.2 u v (pos.2 hu) (pos.2 hv); rwa [eqs hu, eqs hv] at this⟩, np'⟩
    obtain ⟨e1, e2, e3⟩ := idle_same (F := F) (s := s) (match_lv (L0 := L0))
    exact ⟨_, fair_lv fair, e1.2 act, e2.2 N, e3.2 w⟩
end idle
end BalancedStart

/-! # Several pieces that are silent to each other -/
namespace BalancedStart
set_option linter.unusedSectionVars false
open Item
section pieces
variable {M : Type*} [AddCommGroup M] [DecidableEq M] [Fintype M] {F : Frame M} {s : M → ℕ} {w : ℕ → ℕ} {N : ℕ}
/-- joined through pairs of others that are there -/
def Conn (F : Frame M) (c : M → ℕ) : M → M → Prop := Relation.ReflTransGen fun a b => 1 ≤ c a ∧ 1 ≤ c b ∧ F.B a b = 1
open Classical in
/-- the size of the piece of u: with `w = id` the number of things in it, with `w = min 1` the number of meanings that are there -/
noncomputable def sz (F : Frame M) (w : ℕ → ℕ) (c : M → ℕ) (u : M) : ℕ := (Finset.univ.filter fun m => Conn F c u m).sum fun m => w (c m)
/-- the law: compare two others only in a piece of size N or more -/
def bigLaw (F : Frame M) (w : ℕ → ℕ) (N : ℕ) : (M → ℕ) → M → M → Prop := fun c u _ => N ≤ sz F w c u
theorem conn_symm {c : M → ℕ} {u v : M} (h : Conn F c u v) : Conn F c v u := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | tail _ e ih => exact Relation.ReflTransGen.head ⟨e.2.1, e.1, by rw [F.symm]; exact e.2.2⟩ ih
theorem conn_turn {c : M → ℕ} (a : M) {u v : M} (h : Conn F c u v) : Conn F (fun m => c (turn F a m)) (turn F a u) (turn F a v) := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | tail _ e ih => exact ih.tail ⟨by simp only [turn_turn]; exact e.1, by simp only [turn_turn]; exact e.2.1, by rw [turn_B]; exact e.2.2⟩
theorem conn_turn' {c : M → ℕ} (a : M) {u v : M} : Conn F (fun m => c (turn F a m)) (turn F a u) v ↔ Conn F c u (turn F a v) := by
  constructor
  · intro h; have := conn_turn a h; simpa only [turn_turn] using this
  · intro h; have := conn_turn a h; rwa [turn_turn] at this
open Classical in
theorem fair_bigLaw : Fair F (bigLaw F w N) := by
  intro a c u v h; unfold bigLaw at *
  have : sz F w (fun m => c (turn F a m)) (turn F a u) = sz F w c u := by
    unfold sz
    refine Finset.sum_nbij' (turn F a) (turn F a) ?_ ?_ (fun m _ => turn_turn F a m) (fun m _ => turn_turn F a m) fun _ _ => rfl
    · intro m hm; exact Finset.mem_filter.2 ⟨Finset.mem_univ _, (conn_turn' a).1 (Finset.mem_filter.1 hm).2⟩
    · intro m hm; exact Finset.mem_filter.2 ⟨Finset.mem_univ _, (conn_turn' a).2 (by rw [turn_turn]; exact (Finset.mem_filter.1 hm).2)⟩
  rw [this]; exact h
open Classical in
theorem sz_conn {c : M → ℕ} {u v : M} (h : Conn F c u v) : sz F w c u = sz F w c v := by
  unfold sz; congr 1; ext m; rw [Finset.mem_filter, Finset.mem_filter]
  exact and_congr_right fun _ => ⟨fun k => (conn_symm h).trans k, fun k => h.trans k⟩
open Classical in
theorem sz_mono (mono : Monotone w) {c c' : M → ℕ} (le : ∀ m, c m ≤ c' m) (u : M) : sz F w c u ≤ sz F w c' u := by
  unfold sz; refine le_trans (Finset.sum_le_sum fun m _ => mono (le m)) (Finset.sum_le_sum_of_subset fun m hm => ?_)
  refine Finset.mem_filter.2 ⟨Finset.mem_univ _, Relation.ReflTransGen.mono (fun a b h => ⟨le_trans h.1 (le a), le_trans h.2.1 (le b), h.2.2⟩) (Finset.mem_filter.1 hm).2⟩
/-- an idle start thing is silent to everything that is there -/
theorem idle_quiet {L : (M → ℕ) → M → M → Prop} {R : Finset (Item M)} (r : Reach F s L R) {m : M} (hm : 1 ≤ s m) (nl : ¬ Live F s m) : ∀ i ∈ R, F.B m (mean i) = 0 := by
  induction r with
  | start => intro i h; obtain ⟨n, j, h, rfl⟩ := mem_S.1 h; exact quiet_of (F := F) (s := s) (m := n) (by omega) m ⟨hm, nl⟩
  | @act R m' n p _ a hp ih =>
    intro i h; have q := mem_und.1 hp
    rcases Finset.mem_insert.1 h with rfl | h
    · show F.B m (mean p.1 + mean p.2) = 0; rw [F.add, ih _ q.1.1.1, ih _ q.1.2.1, add_zero]
    · exact ih i h
/-- there at the start, in a piece that is too small -/
def Small (F : Frame M) (s : M → ℕ) (w : ℕ → ℕ) (N : ℕ) (m : M) : Prop := Live F s m ∧ sz F w s m < N
theorem small_step {m n : M} (h : Small F s w N m) (k : 1 ≤ s n) (b : F.B m n = 1) : Small F s w N n :=
  ⟨(live_pair h.1.1 k b).2, by rw [← sz_conn (Relation.ReflTransGen.single ⟨h.1.1, k, b⟩)]; exact h.2⟩
/-- what is not a start thing of a small piece is silent to all small pieces -/
def Off (F : Frame M) (s : M → ℕ) (w : ℕ → ℕ) (N : ℕ) (m : M) : Prop := ∀ e, Small F s w N e → F.B m e = 0
theorem off_or {m : M} (h : 1 ≤ s m) : Small F s w N m ∨ Off F s w N m := by
  by_cases k : ∃ e, Small F s w N e ∧ F.B m e = 1
  · obtain ⟨e, he, b⟩ := k; exact Or.inl (small_step he h (by rw [F.symm]; exact b))
  · push_neg at k; exact Or.inr fun e he => (bit _).resolve_right (k e he)
open Classical in
/-- nothing is ever made in a small piece, so the law always sees it as it was -/
theorem small_still {R : Finset (Item M)} (r : Reach F s (bigLaw F w N) R) :
    (∀ i ∈ R, (∃ m j, i = start m j ∧ Small F s w N m) ∨ Off F s w N (mean i)) ∧ ∀ e, Small F s w N e → sz F w (cnt R) e < N := by
  have second : ∀ {R : Finset (Item M)}, Reach F s (bigLaw F w N) R → (∀ i ∈ R, (∃ m j, i = start m j ∧ Small F s w N m) ∨ Off F s w N (mean i)) →
      ∀ e, Small F s w N e → sz F w (cnt R) e < N := by
    intro R r h e he
    have there : ∀ {m n}, Small F s w N m → 1 ≤ cnt R n → F.B m n = 1 → Small F s w N n := by
      intro m n hm hn b; obtain ⟨i, hi, rfl⟩ := pick hn
      rcases h i hi with ⟨n, j, rfl, k⟩ | k
      · exact k
      · have := k m hm; rw [F.symm, b] at this; exact absurd this (by decide)
    have all : ∀ m, Conn F (cnt R) e m → Small F s w N m ∧ Conn F s e m := by
      intro m c; induction c with
      | refl => exact ⟨he, Relation.ReflTransGen.refl⟩
      | @tail a b _ k ih => have := there ih.1 k.2.1 k.2.2; exact ⟨this, ih.2.tail ⟨ih.1.1.1, this.1.1, k.2.2⟩⟩
    have same : ∀ m, Small F s w N m → cnt R m = s m := by
      intro m hm; apply le_antisymm _ (s_le r m); rw [← cnt_S (s := s) m]
      refine Finset.card_le_card fun i hi => ?_
      obtain ⟨hi, em⟩ := Finset.mem_filter.1 hi
      refine Finset.mem_filter.2 ⟨?_, em⟩
      rcases h i hi with ⟨n, j, rfl, _⟩ | k
      · exact mem_S.2 ⟨n, j, (closed r).1 n j hi, rfl⟩
      · obtain ⟨n, hn, b⟩ := hm.1.2
        have := k n (small_step hm hn b); rw [em, b] at this; exact absurd this (by decide)
    refine lt_of_le_of_lt ?_ he.2
    unfold sz
    rw [Finset.sum_congr rfl fun m hm => by rw [same m (all m (Finset.mem_filter.1 hm).2).1]]
    exact Finset.sum_le_sum_of_subset fun m hm => Finset.mem_filter.2 ⟨Finset.mem_univ _, (all m (Finset.mem_filter.1 hm).2).2⟩
  suffices h : ∀ i ∈ R, (∃ m j, i = start m j ∧ Small F s w N m) ∨ Off F s w N (mean i) from ⟨h, second r h⟩
  induction r with
  | start =>
    intro i h; obtain ⟨m, j, h, rfl⟩ := mem_S.1 h
    exact (off_or (w := w) (N := N) (F := F) (s := s) (m := m) (by omega)).imp (fun k => ⟨m, j, rfl, k⟩) id
  | @act R m n p r a hp ih =>
    have q := mem_und.1 hp
    have o1 : Off F s w N m := by
      rcases ih _ q.1.1.1 with ⟨m', j, e, k⟩ | k
      · have : mean p.1 = m' := by rw [e]; rfl
        rw [q.1.1.2] at this; subst this
        have := second r ih _ k; have a2 : N ≤ sz F w (cnt R) m := a.2; omega
      · rwa [q.1.1.2] at k
    have o2 : Off F s w N n := by
      rcases ih _ q.1.2.1 with ⟨n', j, e, k⟩ | k
      · have : mean p.2 = n' := by rw [e]; rfl
        rw [q.1.2.2] at this; subst this
        have := o1 _ k; rw [a.1] at this; exact absurd this (by decide)
      · rwa [q.1.2.2] at k
    intro i h; rcases Finset.mem_insert.1 h with rfl | h
    · right; intro e he; show F.B (mean p.1 + mean p.2) e = 0; rw [q.1.1.2, q.1.2.2, F.add', o1 e he, o2 e he, add_zero]
    · exact ih i h
/-- everything else is always in a piece that is large enough -/
theorem big_piece (mono : Monotone w) (top : ∀ m, Live F s m → ¬ Small F s w N m → N ≤ sz F w s m) {R : Finset (Item M)} (r : Reach F s (bigLaw F w N) R) :
    ∀ i ∈ R, (∀ m j, i = start m j → Live F s m ∧ ¬ Small F s w N m) → (∀ u v, i = made u v → Off F s w N (mean i)) → N ≤ sz F w (cnt R) (mean i) := by
  intro i; induction i with
  | start m j => intro _ h _; have := h m j rfl; exact le_trans (top m this.1 this.2) (sz_mono mono (s_le r) m)
  | made u v ihu _ =>
    intro hi _ h2
    obtain ⟨hu, hv, b⟩ := (closed r).2 u v hi
    have b' : F.B (mean u) (mean u + mean v) = 1 := by rw [F.add, F.self, zero_add]; exact b
    have e : sz F w (cnt R) (mean (made u v)) = sz F w (cnt R) (mean u) :=
      (sz_conn (Relation.ReflTransGen.single ⟨cnt_pos hu, cnt_pos hi, b'⟩)).symm
    rw [e]
    refine ihu hu (fun m j e => ?_) fun a c e => ?_
    · subst e
      have hm : 1 ≤ s m := by have := (closed r).1 m j hu; omega
      have small : ¬ Small F s w N m := fun k => by have := h2 _ _ rfl m k; rw [F.symm] at this; exact absurd (this.symm.trans b') (by decide)
      have lv : Live F s m := by
        rcases (small_still r).1 v hv with ⟨n, j', rfl, k⟩ | _
        · exact (live_pair hm k.1.1 b).1
        · by_contra nl
          exact absurd (((idle_quiet r hm nl) v hv).symm.trans b) (by decide)
      exact ⟨lv, small⟩
    · rcases (small_still r).1 u hu with ⟨m, j, e', _⟩ | k
      · rw [e] at e'; cases e'
      · exact k
/-- **A whole piece can be left alone.** If two acting pieces of the start differ in size, some fair law acts, shuts nothing out by order, and never
compares two others of the smaller piece. Size may be the number of things, or the number of meanings that are there: then the law reads only which
meanings are present. -/
theorem piece_ignored (mono : Monotone w) {d e : M} (hd : Live F s d) (he : Live F s e) (lt : sz F w s e < sz F w s d) :
    Fair F (bigLaw F w (sz F w s d)) ∧ Acts F s (bigLaw F w (sz F w s d)) ∧ NoneShutOut F s (bigLaw F w (sz F w s d)) ∧ Withholds F s (bigLaw F w (sz F w s d)) := by
  have hs : Small F s w (sz F w s d) e := ⟨he, lt⟩
  have st : ∀ {m}, 1 ≤ s m → Makeable F s (bigLaw F w (sz F w s d)) (start m 0) := fun h => ⟨_, Reach.start, mem_S.2 ⟨_, 0, by omega, rfl⟩⟩
  refine ⟨fair_bigLaw, ?_, demand_of fun R r u v hu hv b mk => ⟨R, Later.refl, ?_⟩, ?_⟩
  · obtain ⟨n, hn, b⟩ := hd.2; exact acts_of (act_at_start hd.1 hn b (le_refl (sz F w s d)))
  · -- [u, v] was made in some run, so u is not in a small piece
    obtain ⟨Q, q, hc⟩ := mk
    have off : Off F s w (sz F w s d) (mean (made u v)) := by
      rcases (small_still q).1 _ hc with ⟨m, j, e, _⟩ | k
      · cases e
      · exact k
    have b' : F.B (mean u + mean v) (mean u) = 1 := by rw [F.add', F.self, zero_add, F.symm]; exact b
    refine big_piece mono (fun m _ h => ?_) r u hu (fun m j e => ?_) fun a c e => ?_
    · by_contra k; exact h ⟨‹_›, by omega⟩
    · subst e
      have hm : 1 ≤ s m := by have := (closed r).1 m j hu; omega
      have small : ¬ Small F s w (sz F w s d) m := fun k => absurd ((off m k).symm.trans b') (by decide)
      refine ⟨?_, small⟩
      by_contra nl
      have qt := (idle_quiet r hm nl) v hv
      exact absurd (qt.symm.trans b) (by decide)
    · rcases (small_still r).1 u hu with ⟨m, j, e', _⟩ | k
      · rw [e] at e'; cases e'
      · exact k
  · obtain ⟨n, hn, b⟩ := he.2
    refine ⟨start e 0, start n 0, st he.1, st hn, b, fun ⟨R, r, h⟩ => ?_⟩
    rcases (small_still r).1 _ h with ⟨m, j, e', _⟩ | k
    · cases e'
    · have := k e hs; have b' : F.B (e + n) e = 1 := by rw [F.add', F.self, zero_add, F.symm]; exact b
      exact absurd (this.symm.trans b') (by decide)
end pieces
end BalancedStart

/-! ## Pieces that are all alike, each closed and equal -/
namespace BalancedStart
set_option linter.unusedSectionVars false
open Item
section copies
variable {M : Type*} [AddCommGroup M] [DecidableEq M] [Fintype M] {F : Frame M} {s : M → ℕ} {L : (M → ℕ) → M → M → Prop}
/-- several turns, one after another, and back -/
def go (F : Frame M) (l : List M) (m : M) : M := l.foldr (turn F) m
def og (F : Frame M) : List M → M → M | [], m => m | a :: l, m => og F l (turn F a m)
theorem og_go : ∀ (l : List M) (m : M), og F l (go F l m) = m
  | [], _ => rfl
  | a :: l, m => by show og F l (turn F a (turn F a (go F l m))) = m; rw [turn_turn, og_go l]
theorem go_og : ∀ (l : List M) (m : M), go F l (og F l m) = m
  | [], _ => rfl
  | a :: l, m => by show turn F a (go F l (og F l (turn F a m))) = m; rw [go_og l, turn_turn]
theorem go_add : ∀ (l : List M) (m n : M), go F l (m + n) = go F l m + go F l n
  | [], _, _ => rfl
  | a :: l, m, n => by show turn F a (go F l (m + n)) = _; rw [go_add l, turn_add]; rfl
theorem go_B : ∀ (l : List M) (m n : M), F.B (go F l m) (go F l n) = F.B m n
  | [], _, _ => rfl
  | a :: l, m, n => by show F.B (turn F a (go F l m)) (turn F a (go F l n)) = _; rw [turn_B, go_B l]
theorem fair_go (fair : Fair F L) : ∀ (l : List M) {c : M → ℕ} {u v : M}, L c u v → L (fun m => c (og F l m)) (go F l u) (go F l v)
  | [], _, _, _, h => h
  | a :: l, _, _, _, h => fair a _ _ _ (fair_go fair l h)
def rn (F : Frame M) (l : List M) : Item M → Item M | start m i => start (go F l m) i | made u v => made (rn F l u) (rn F l v)
def nr (F : Frame M) (l : List M) : Item M → Item M | start m i => start (og F l m) i | made u v => made (nr F l u) (nr F l v)
theorem nr_rn (l : List M) : ∀ i : Item M, nr F l (rn F l i) = i
  | start m i => by simp only [rn, nr, og_go]
  | made u v => by simp only [rn, nr, nr_rn l u, nr_rn l v]
theorem rn_nr (l : List M) : ∀ i : Item M, rn F l (nr F l i) = i
  | start m i => by simp only [rn, nr, go_og]
  | made u v => by simp only [rn, nr, rn_nr l u, rn_nr l v]
theorem rn_inj (l : List M) : Function.Injective (rn F l) := fun u v h => by rw [← nr_rn (F := F) l u, h, nr_rn]
theorem mean_rn (l : List M) : ∀ i : Item M, mean (rn F l i) = go F l (mean i)
  | start _ _ => rfl
  | made u v => by show mean (rn F l u) + mean (rn F l v) = go F l (mean u + mean v); rw [mean_rn l u, mean_rn l v, go_add]
theorem mem_rn {l : List M} {R : Finset (Item M)} {i : Item M} : i ∈ R.image (rn F l) ↔ nr F l i ∈ R := by
  constructor
  · intro h; obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 h; rwa [nr_rn]
  · intro h; exact Finset.mem_image.2 ⟨_, h, rn_nr l i⟩
theorem cnt_rn (l : List M) (R : Finset (Item M)) : cnt (R.image (rn F l)) = fun m => cnt R (og F l m) := by
  funext m; unfold cnt; rw [← Finset.card_image_of_injective (R.filter fun i => mean i = og F l m) (rn_inj (F := F) l)]; congr 1; ext i
  simp only [Finset.mem_filter, Finset.mem_image]; constructor
  · rintro ⟨⟨j, hj, rfl⟩, e⟩; refine ⟨j, ⟨hj, ?_⟩, rfl⟩; rw [mean_rn] at e; rw [← e, og_go]
  · rintro ⟨j, ⟨hj, e⟩, rfl⟩; exact ⟨⟨j, hj, rfl⟩, by rw [mean_rn, e, go_og]⟩
theorem allows_rn (fair : Fair F L) (l : List M) {R : Finset (Item M)} {m n : M} (h : Allows F L R m n) :
    Allows F L (R.image (rn F l)) (go F l m) (go F l n) := ⟨by rw [go_B]; exact h.1, by rw [cnt_rn]; exact fair_go fair l h.2⟩
theorem und_rn (l : List M) {R : Finset (Item M)} {m n : M} {p : Item M × Item M} (h : p ∈ und R m n) :
    (rn F l p.1, rn F l p.2) ∈ und (R.image (rn F l)) (go F l m) (go F l n) := by
  have q := mem_und.1 h
  refine mem_und.2 ⟨⟨⟨Finset.mem_image_of_mem _ q.1.1.1, by rw [mean_rn, q.1.1.2]⟩, Finset.mem_image_of_mem _ q.1.2.1, by rw [mean_rn, q.1.2.2]⟩, fun k => q.2 ?_⟩
  obtain ⟨j, hj, e⟩ := Finset.mem_image.1 k
  have : j = made p.1 p.2 := rn_inj l (e.trans rfl)
  exact this ▸ hj
theorem reach_rn (fair : Fair F L) (l : List M) (keep : ∀ m, s (go F l m) = s m) {R : Finset (Item M)} (h : Reach F s L R) : Reach F s L (R.image (rn F l)) := by
  induction h with
  | start =>
    have : (S s).image (rn F l) = S s := by
      ext i; rw [Finset.mem_image]; constructor
      · rintro ⟨j, hj, rfl⟩; obtain ⟨m, k, h, rfl⟩ := mem_S.1 hj; exact mem_S.2 ⟨_, k, by rw [keep]; exact h, rfl⟩
      · intro h; obtain ⟨m, k, h', rfl⟩ := mem_S.1 h
        exact ⟨start (og F l m) k, mem_S.2 ⟨_, k, by rw [← keep, go_og]; exact h', rfl⟩, by simp only [rn, go_og]⟩
    rw [this]; exact Reach.start
  | @act R m n p _ al hp ih => rw [Finset.image_insert]; exact Reach.act (p := (rn F l p.1, rn F l p.2)) ih (allows_rn fair l al) (und_rn l hp)
theorem makeable_rn (fair : Fair F L) (l : List M) (keep : ∀ m, s (go F l m) = s m) {c : Item M} (h : Makeable F s L c) : Makeable F s L (rn F l c) := by
  obtain ⟨R, r, hc⟩ := h; exact ⟨_, reach_rn fair l keep r, Finset.mem_image_of_mem _ hc⟩
variable (F s) in
/-- `shut`: the sum of two live others is live. `carry`: some shared turns keep the start and take any live ordered other pair to any other one. One closed
and equal piece is of this kind, and so are several, when shared turns can swap them. -/
structure Alike : Prop where
  shut : ∀ u v, Live F s u → Live F s v → F.B u v = 1 → Live F s (u + v)
  carry : ∀ m n m' n', Live F s m → Live F s n → Live F s m' → Live F s n' → F.B m n = 1 → F.B m' n' = 1 →
    ∃ l, (∀ x, s (go F l x) = s x) ∧ go F l m = m' ∧ go F l n = n'
theorem Alike.there (al : Alike F s) {R : Finset (Item M)} (r : Reach F s L R) : ∀ i ∈ R, 1 ≤ s (mean i) := by
  induction r with
  | start => intro i h; obtain ⟨m, j, h, rfl⟩ := mem_S.1 h; show 1 ≤ s m; omega
  | @act R m n p _ a hp ih =>
    intro i h; rcases Finset.mem_insert.1 h with rfl | h
    · have q := mem_und.1 hp
      have b : F.B (mean p.1) (mean p.2) = 1 := by rw [q.1.1.2, q.1.2.2]; exact a.1
      have l := live_pair (ih _ q.1.1.1) (ih _ q.1.2.1) b
      exact (al.shut _ _ l.1 l.2 b).1
    · exact ih i h
theorem Alike.live_of_und (al : Alike F s) {R : Finset (Item M)} (r : Reach F s L R) {m n : M} {p : Item M × Item M} (h : F.B m n = 1) (hp : p ∈ und R m n) :
    Live F s m ∧ Live F s n := by
  have q := mem_und.1 hp
  have a := al.there r _ q.1.1.1; have b := al.there r _ q.1.2.1; rw [q.1.1.2] at a; rw [q.1.2.2] at b
  exact live_pair a b h
/-- no fair law that shuts nothing out stops, once it acts -/
theorem Alike.goes_on (al : Alike F s) (fair : Fair F L) (NS : NoneShutOut F s L) (act : Acts F s L) : ∀ E, Reach F s L E → ¬ Stuck F L E := by
  intro E e st
  have all : ∀ T, Reach F s L T → T ⊆ E := fun T t c hc => holds_all NS e st ⟨T, t, hc⟩
  have ne : E ≠ S s := by
    obtain ⟨R0, r0, k⟩ := act; intro h; exact k (Finset.Subset.antisymm (h ▸ all R0 r0) (S_sub r0))
  -- the end is kept by every renaming that keeps the start
  have bal : ∀ l, (∀ x, s (go F l x) = s x) → ∀ m, cnt E (go F l m) = cnt E m := by
    intro l keep m
    have im : E.image (rn F l) = E := Finset.eq_of_subset_of_card_le (all _ (reach_rn fair l keep e)) (by rw [Finset.card_image_of_injective _ (rn_inj l)])
    have c := congrFun (cnt_rn (F := F) l E) (go F l m); rw [im, og_go] at c; exact c
  have split : ∃ R m n p, Reach F s L R ∧ Allows F L R m n ∧ p ∈ und R m n ∧ E = insert (made p.1 p.2) R := by
    cases e with
    | start => exact absurd rfl ne
    | @act R m n p r a hp => exact ⟨R, m, n, p, r, a, hp, rfl⟩
  obtain ⟨R, m, n, p, r, a, hp, eE⟩ := split
  have q := mem_und.1 hp
  obtain ⟨lm, ln⟩ := al.live_of_und r a.1 hp
  have lk := al.shut _ _ lm ln a.1
  have nm : F.B n m = 1 := by rw [F.symm]; exact a.1
  have km : F.B (m + n) m = 1 := by rw [F.add', F.self, nm, zero_add]
  have eq1 : cnt E n = cnt E m := by obtain ⟨l, k, h, _⟩ := al.carry m n n m lm ln ln lm a.1 nm; rw [← h]; exact bal l k m
  have eq2 : cnt E (m + n) = cnt E m := by obtain ⟨l, k, h, _⟩ := al.carry m n (m + n) m lm ln lk lm a.1 km; rw [← h]; exact bal l k m
  have pm : mean (made p.1 p.2) = m + n := by show mean p.1 + mean p.2 = _; rw [q.1.1.2, q.1.2.2]
  have full : ∀ p ∈ BalancedStart.all E m n, made p.1 p.2 ∈ E ∧ mean p.1 + mean p.2 = m + n := by
    rintro ⟨u, v⟩ h; obtain ⟨⟨hu, eu⟩, hv, ev⟩ := mem_all.1 h
    refine ⟨?_, by rw [eu, ev]⟩
    have old : ∀ x, x ∈ E → mean x ≠ m + n → x ∈ R := by
      intro x hx ne; rw [eE] at hx; rcases Finset.mem_insert.1 hx with rfl | hx
      · exact absurd pm ne
      · exact hx
    have uR := old u hu (by rw [eu]; exact (sum_ne a.1).1.symm); have vR := old v hv (by rw [ev]; exact (sum_ne a.1).2.symm)
    by_cases h : made u v ∈ R
    · rw [eE]; exact Finset.mem_insert_of_mem h
    · exact all _ (Reach.act (p := (u, v)) r a (mem_und.2 ⟨⟨⟨uR, eu⟩, vR, ev⟩, h⟩)) (Finset.mem_insert_self _ _)
  have big := enough e _ full
  rw [card_all, eq1, eq2] at big
  have pos : 1 ≤ cnt E m := by have := cnt_pos (R := E) (i := p.1) (by rw [eE]; exact Finset.mem_insert_of_mem q.1.1.1); rwa [q.1.1.2] at this
  have := Nat.le_mul_of_pos_left (cnt E m) pos; have := lk.1
  omega
/-- **Pieces that are all alike, each closed and equal: nothing is withheld,** though a law may read one piece while it acts in another. -/
theorem alike_nothing (al : Alike F s) (fair : Fair F L) (NS : NoneShutOut F s L) (act : Acts F s L) : ¬ Withholds F s L := by
  classical
  rintro ⟨u, v, hu, hv, o, no⟩
  have there : ∀ {c}, Makeable F s L c → 1 ≤ s (mean c) := fun ⟨R, r, h⟩ => al.there r _ h
  obtain ⟨lu, lv⟩ := live_pair (there hu) (there hv) o
  have twin : ∀ m n, (Live F s m ∧ Live F s n ∧ F.B m n = 1) → ∃ u v, Makeable F s L u ∧ Makeable F s L v ∧ mean u = m ∧ mean v = n ∧ ¬ Makeable F s L (made u v) := by
    rintro m n ⟨lm, ln, h⟩
    obtain ⟨l, keep, e1, e2⟩ := al.carry _ _ m n lu lv lm ln o h
    refine ⟨rn F l u, rn F l v, makeable_rn fair l keep hu, makeable_rn fair l keep hv, by rw [mean_rn, e1], by rw [mean_rn, e2], fun k => no ?_⟩
    have keep' : ∀ x, s (go F l.reverse x) = s x := by
      intro x; have : go F l.reverse x = og F l x := by
        have g : ∀ (l : List M) x, og F l x = go F l.reverse x := by
          intro l; induction l with
          | nil => intro x; rfl
          | cons a l ih => intro x; show og F l (turn F a x) = _; rw [ih]; unfold go; rw [List.reverse_cons, List.foldr_append]; rfl
        exact (g l x).symm
      rw [this, ← keep (og F l x), go_og]
    have := makeable_rn fair l.reverse keep' k
    have back : ∀ i : Item M, rn F l.reverse (rn F l i) = i := by
      have g : ∀ (l : List M) x, go F l.reverse x = og F l x := by
        intro l; induction l with
        | nil => intro x; rfl
        | cons a l ih => intro x; show go F (a :: l).reverse x = og F l (turn F a x); rw [← ih]; unfold go; rw [List.reverse_cons, List.foldr_append]; rfl
      intro i; induction i with
      | start m j => simp only [rn, g, og_go]
      | made a b ia ib => simp only [rn, ia, ib]
    have e : rn F l.reverse (made (rn F l u) (rn F l v)) = made u v := by simp only [rn, back]
    rwa [e] at this
  haveI : Nonempty (Item M) := ⟨u⟩
  choose! U V hU hV eU eV hno using twin
  let l : List (M × M) := ((Finset.univ : Finset (M × M)).filter fun p => Live F s p.1 ∧ Live F s p.2 ∧ F.B p.1 p.2 = 1).toList
  have inl : ∀ m n, (Live F s m ∧ Live F s n ∧ F.B m n = 1) → (m, n) ∈ l := fun m n h => Finset.mem_toList.2 (Finset.mem_filter.2 ⟨Finset.mem_univ _, h⟩)
  have isl : ∀ p ∈ l, Live F s p.1 ∧ Live F s p.2 ∧ F.B p.1 p.2 = 1 := fun p h => (Finset.mem_filter.1 (Finset.mem_toList.1 h)).2
  obtain ⟨R, r, all⟩ := gather NS (l.map (fun p => U p.1 p.2) ++ l.map fun p => V p.1 p.2) (by
    intro c hc; rcases List.mem_append.1 hc with h | h
    · obtain ⟨p, hp, rfl⟩ := List.mem_map.1 h; exact hU _ _ (isl p hp)
    · obtain ⟨p, hp, rfl⟩ := List.mem_map.1 h; exact hV _ _ (isl p hp))
  refine al.goes_on fair NS act R r fun m n a => ?_
  rw [Finset.eq_empty_iff_forall_not_mem]; intro p hp
  obtain ⟨lm, ln⟩ := al.live_of_und r a.1 hp
  have g : Live F s m ∧ Live F s n ∧ F.B m n = 1 := ⟨lm, ln, a.1⟩
  have uR := all (U m n) (List.mem_append.2 (Or.inl (List.mem_map.2 ⟨(m, n), inl m n g, rfl⟩)))
  have vR := all (V m n) (List.mem_append.2 (Or.inr (List.mem_map.2 ⟨(m, n), inl m n g, rfl⟩)))
  exact hno m n g ⟨_, Reach.act (p := (U m n, V m n)) r a (mem_und.2 ⟨⟨⟨uR, eU m n g⟩, vR, eV m n g⟩, fun h => hno m n g ⟨R, r, h⟩⟩), Finset.mem_insert_self _ _⟩
end copies
end BalancedStart

/-! ## Several copies of one x and one y -/
namespace BalancedStart
set_option linter.unusedSectionVars false
open Item
section manypairs
variable {M : Type*} [AddCommGroup M] [DecidableEq M] [Fintype M] {F : Frame M} {s : M → ℕ} {L : (M → ℕ) → M → M → Prop}
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {X Y : ι → M}
/-- the start is one x and one y in each of some pieces; the pieces are silent to each other; some shared turns keep the start and take any piece to any
other one -/
structure Pairs (F : Frame M) (s : M → ℕ) (X Y : ι → M) : Prop where
  xy : ∀ i, F.B (X i) (Y i) = 1
  xx : ∀ i j, i ≠ j → F.B (X i) (X j) = 0
  xy' : ∀ i j, i ≠ j → F.B (X i) (Y j) = 0
  yy : ∀ i j, i ≠ j → F.B (Y i) (Y j) = 0
  sx : ∀ i, s (X i) = 1
  sy : ∀ i, s (Y i) = 1
  s0 : ∀ m, (∀ i, m ≠ X i ∧ m ≠ Y i) → s m = 0
  same : ∀ i j, ∃ l, (∀ m, s (go F l m) = s m) ∧ go F l (X i) = X j ∧ go F l (Y i) = Y j
/-- the three meanings of piece i -/
abbrev nu (X Y : ι → M) (i : ι) (k : Fin 3) : M := mu (X i) (Y i) k
variable (H : Pairs F s X Y)
include H
theorem Pairs.cross {i j : ι} (h : i ≠ j) (m n : Fin 3) : F.B (nu X Y i m) (nu X Y j n) = 0 := by
  have a := H.xx i j h; have b := H.xy' i j h; have c := H.yy i j h; have d : F.B (Y i) (X j) = 0 := by rw [F.symm]; exact H.xy' j i (Ne.symm h)
  have key : ∀ m : Fin 3, F.B (nu X Y i m) (X j) = 0 ∧ F.B (nu X Y i m) (Y j) = 0 := by
    intro m; rcases three_k m with rfl | rfl | rfl
    · exact ⟨a, b⟩
    · exact ⟨d, c⟩
    · constructor
      · show F.B (X i + Y i) (X j) = 0; rw [F.add', a, d, add_zero]
      · show F.B (X i + Y i) (Y j) = 0; rw [F.add', b, c, add_zero]
  rcases three_k n with rfl | rfl | rfl
  · exact (key m).1
  · exact (key m).2
  · show F.B (nu X Y i m) (X j + Y j) = 0; rw [F.add, (key m).1, (key m).2, add_zero]
theorem Pairs.inj {i j : ι} {k l : Fin 3} (h : nu X Y i k = nu X Y j l) : i = j ∧ k = l := by
  have o : ∀ k : Fin 3, k ≠ k + 1 := by decide
  have e : i = j := by
    by_contra ne; have a := mu_B (H.xy i) k (k + 1) (o k); have b := H.cross (Ne.symm ne) l (k + 1)
    rw [show mu (X i) (Y i) k = nu X Y j l from h] at a; rw [a] at b; exact absurd b (by decide)
  subst e; exact ⟨rfl, mu_inj (H.xy i) h⟩
theorem Pairs.turn_nu (j i : ι) (e k : Fin 3) : turn F (nu X Y j e) (nu X Y i k) = nu X Y i (if j = i then rho e k else k) := by
  by_cases h : j = i
  · subst h; rw [if_pos rfl]; exact turn_mu (H.xy j) e k
  · rw [if_neg h, turn_zero F (H.cross h e k)]
/-- a start meaning is an x or a y -/
theorem Pairs.start_nu {m : M} (h : 1 ≤ s m) : ∃ i, m = nu X Y i 0 ∨ m = nu X Y i 1 := by
  by_contra no; push_neg at no; rw [H.s0 m no] at h; omega
theorem Pairs.s_nu (i : ι) (k : Fin 3) : s (nu X Y i k) = if k = 2 then 0 else 1 := by
  rcases three_k k with rfl | rfl | rfl
  · exact H.sx i
  · exact H.sy i
  · rw [if_pos rfl]; refine H.s0 _ fun j => ⟨fun e => ?_, fun e => ?_⟩
    · exact absurd (H.inj (show nu X Y i 2 = nu X Y j 0 from e)).2 (by decide)
    · exact absurd (H.inj (show nu X Y i 2 = nu X Y j 1 from e)).2 (by decide)
/-- everything made means one of the three of some piece -/
theorem Pairs.is_nu {R : Finset (Item M)} (r : Reach F s L R) : ∀ i ∈ R, ∃ j k, mean i = nu X Y j k := by
  induction r with
  | start => intro i h; obtain ⟨m, j, h, rfl⟩ := mem_S.1 h
             obtain ⟨i, h | h⟩ := H.start_nu (m := m) (by omega)
             · exact ⟨i, 0, h⟩
             · exact ⟨i, 1, h⟩
  | @act R m n p _ a hp ih =>
    intro i h; rcases Finset.mem_insert.1 h with rfl | h
    · have q := mem_und.1 hp
      obtain ⟨j, k, e⟩ := ih _ q.1.1.1; obtain ⟨j', k', e'⟩ := ih _ q.1.2.1
      have b := a.1; rw [← q.1.1.2, ← q.1.2.2, e, e'] at b
      have jj : j = j' := by by_contra ne; rw [H.cross ne] at b; exact absurd b (by decide)
      subst jj
      have kk : k ≠ k' := by rintro rfl; rw [F.self] at b; exact absurd b (by decide)
      exact ⟨j, _, by show mean p.1 + mean p.2 = _; rw [e, e']; exact mu_add F k k' kk⟩
    · exact ih i h
/-- an allowed act is in one piece -/
theorem Pairs.kind {R : Finset (Item M)} (r : Reach F s L R) {m n : M} {p : Item M × Item M} (b : F.B m n = 1) (hp : p ∈ und R m n) :
    ∃ i a c, a ≠ c ∧ m = nu X Y i a ∧ n = nu X Y i c := by
  have q := mem_und.1 hp
  obtain ⟨j, k, e⟩ := H.is_nu r _ q.1.1.1; obtain ⟨j', k', e'⟩ := H.is_nu r _ q.1.2.1
  rw [q.1.1.2] at e; rw [q.1.2.2] at e'; rw [e, e'] at b
  have jj : j = j' := by by_contra ne; rw [H.cross ne] at b; exact absurd b (by decide)
  subst jj
  exact ⟨j, k, k', by rintro rfl; rw [F.self] at b; exact absurd b (by decide), e, e'⟩
omit H

/-! ### Counting done and undone pairs -/
def Cn (X Y : ι → M) (R : Finset (Item M)) (i : ι) (k : Fin 3) : ℕ := cnt R (nu X Y i k)
def Un (X Y : ι → M) (R : Finset (Item M)) (i : ι) (a b : Fin 3) : ℕ := (und R (nu X Y i a) (nu X Y i b)).card
def dp (R : Finset (Item M)) (m n : M) : Finset (Item M × Item M) := (BalancedStart.all R m n).filter fun p => made p.1 p.2 ∈ R
def Dn (X Y : ι → M) (R : Finset (Item M)) (i : ι) (a b : Fin 3) : ℕ := (dp R (nu X Y i a) (nu X Y i b)).card
theorem mem_dp {R : Finset (Item M)} {m n : M} {p : Item M × Item M} : p ∈ dp R m n ↔ ((p.1 ∈ R ∧ mean p.1 = m) ∧ p.2 ∈ R ∧ mean p.2 = n) ∧ made p.1 p.2 ∈ R := by
  unfold dp; rw [Finset.mem_filter, mem_all]
theorem und_dp (R : Finset (Item M)) (i : ι) (a b : Fin 3) : Un X Y R i a b + Dn X Y R i a b = Cn X Y R i a * Cn X Y R i b := by
  unfold Un Dn Cn und dp; rw [← card_all, add_comm]; exact Finset.filter_card_add_filter_neg_card_eq_card _
include H
theorem Pairs.Cn_act {R : Finset (Item M)} {i : ι} {a b : Fin 3} (ab : a ≠ b) {p : Item M × Item M} (hp : p ∈ und R (nu X Y i a) (nu X Y i b)) (j : ι) (k : Fin 3) :
    Cn X Y (insert (made p.1 p.2) R) j k = Cn X Y R j k + if j = i ∧ k = -(a + b) then 1 else 0 := by
  unfold Cn; rw [cnt_insert hp, show nu X Y i a + nu X Y i b = nu X Y i (-(a + b)) from mu_add F a b ab]
  congr 1; exact if_congr ⟨fun h => H.inj h, fun h => by rw [h.1, h.2]⟩ rfl rfl
theorem Pairs.Dn_act {R : Finset (Item M)} (r : Reach F s L R) {i : ι} {a b : Fin 3} {p : Item M × Item M} (hp : p ∈ und R (nu X Y i a) (nu X Y i b))
    (j : ι) (c d : Fin 3) : Dn X Y (insert (made p.1 p.2) R) j c d = Dn X Y R j c d + if j = i ∧ c = a ∧ d = b then 1 else 0 := by
  have q := mem_und.1 hp
  have np : p ∉ dp R (nu X Y i a) (nu X Y i b) := fun h => q.2 (mem_dp.1 h).2
  have old : ∀ m n (t : Item M × Item M), t ∈ dp (insert (made p.1 p.2) R) m n → t = p ∨ t ∈ dp R m n := by
    intro m n t h; have k := mem_dp.1 h
    rcases Finset.mem_insert.1 k.2 with e | e
    · injection e with e1 e2; exact Or.inl (Prod.ext e1 e2)
    · obtain ⟨h1, h2, _⟩ := (closed r).2 _ _ e; exact Or.inr (mem_dp.2 ⟨⟨⟨h1, k.1.1.2⟩, h2, k.1.2.2⟩, e⟩)
  have up : ∀ m n (t : Item M × Item M), t ∈ dp R m n → t ∈ dp (insert (made p.1 p.2) R) m n := by
    intro m n t h; have k := mem_dp.1 h
    exact mem_dp.2 ⟨⟨⟨Finset.mem_insert_of_mem k.1.1.1, k.1.1.2⟩, Finset.mem_insert_of_mem k.1.2.1, k.1.2.2⟩, Finset.mem_insert_of_mem k.2⟩
  unfold Dn; by_cases h : j = i ∧ c = a ∧ d = b
  · obtain ⟨rfl, rfl, rfl⟩ := h; rw [if_pos ⟨rfl, rfl, rfl⟩, ← Finset.card_insert_of_not_mem np]; congr 1; ext t; rw [Finset.mem_insert]; constructor
    · exact old _ _ t
    · rintro (rfl | h)
      · exact mem_dp.2 ⟨⟨⟨Finset.mem_insert_of_mem q.1.1.1, q.1.1.2⟩, Finset.mem_insert_of_mem q.1.2.1, q.1.2.2⟩, Finset.mem_insert_self _ _⟩
      · exact up _ _ t h
  · rw [if_neg h, add_zero]; congr 1; ext t; constructor
    · intro k; rcases old _ _ t k with rfl | k
      · exfalso; have k := (mem_dp.1 k).1; rw [q.1.1.2, q.1.2.2] at k
        have e1 := H.inj k.1.2; have e2 := H.inj k.2.2; exact h ⟨e1.1.symm, e1.2.symm, e2.2.symm⟩
      · exact k
    · exact up _ _ t
/-- a line: start thing and done pairs, both ways round, are different things of the third meaning -/
theorem Pairs.line {R : Finset (Item M)} (r : Reach F s L R) (i : ι) {a b : Fin 3} (ab : a ≠ b) :
    (if -(a + b) = 2 then 0 else 1) + Dn X Y R i a b + Dn X Y R i b a ≤ Cn X Y R i (-(a + b)) := by
  have dis : Disjoint (dp R (nu X Y i a) (nu X Y i b)) (dp R (nu X Y i b) (nu X Y i a)) := by
    rw [Finset.disjoint_left]; intro p h h'; exact ab (H.inj ((mem_dp.1 h).1.1.2.symm.trans (mem_dp.1 h').1.1.2)).2
  have e : nu X Y i a + nu X Y i b = nu X Y i (-(a + b)) := mu_add F a b ab
  have big := enough (m := nu X Y i a) (n := nu X Y i b) r (dp R (nu X Y i a) (nu X Y i b) ∪ dp R (nu X Y i b) (nu X Y i a)) (by
    intro p h; rcases Finset.mem_union.1 h with h | h
    · have k := mem_dp.1 h; exact ⟨k.2, by rw [k.1.1.2, k.1.2.2]⟩
    · have k := mem_dp.1 h; exact ⟨k.2, by rw [k.1.1.2, k.1.2.2, add_comm]⟩)
  rw [Finset.card_union_of_disjoint dis, e, H.s_nu] at big; unfold Dn Cn; omega
omit H

/-! ### Mirrors: one for each piece -/
/-- code 2 changes nothing; code 0 swaps y and x + y; code 1 swaps x and x + y -/
def ga (e k : Fin 3) : Fin 3 := if e = 2 then k else rho e k
/-- the mirror works in a piece once its first act is done -/
def gR (X Y : ι → M) (R : Finset (Item M)) (e : ι → Fin 3) (i : ι) (k : Fin 3) : Fin 3 := if Cn X Y R i 2 = 0 then k else ga (e i) k
def off (a b : Fin 3) : ℕ := if a = 0 ∧ b = 1 then 1 else 0
/-- R' is R seen in the mirrors e. The one difference: x with y was done first in each piece, so in the mirror the pair that x with y goes to is one behind -/
structure Mir (F : Frame M) (s : M → ℕ) (L : (M → ℕ) → M → M → Prop) (X Y : ι → M) (e : ι → Fin 3) (R R' : Finset (Item M)) : Prop where
  reach : Reach F s L R'
  size : R'.card = R.card
  cn : ∀ i k, Cn X Y R' i (gR X Y R e i k) = Cn X Y R i k
  dn : ∀ i a b, a ≠ b → Dn X Y R' i (gR X Y R e i a) (gR X Y R e i b) + (if Cn X Y R i 2 = 0 then 0 else off a b) =
    Dn X Y R i a b + if Cn X Y R i 2 = 0 then 0 else off (ga (e i) a) (ga (e i) b)
theorem ga_ga : ∀ e k : Fin 3, ga e (ga e k) = k := by decide
theorem gR_gR (R : Finset (Item M)) (e : ι → Fin 3) (i : ι) (k : Fin 3) : gR X Y R e i (gR X Y R e i k) = k := by
  unfold gR; split_ifs
  · rfl
  · exact ga_ga _ _
theorem gR_ne (R : Finset (Item M)) (e : ι → Fin 3) (i : ι) {a b : Fin 3} (h : a ≠ b) : gR X Y R e i a ≠ gR X Y R e i b := fun k => h (by rw [← gR_gR (X := X) (Y := Y) R e i a, k, gR_gR])
theorem gR_third (R : Finset (Item M)) (e : ι → Fin 3) (i : ι) {a b : Fin 3} (h : a ≠ b) : gR X Y R e i (-(a + b)) = -(gR X Y R e i a + gR X Y R e i b) := by
  have g : ∀ e a b : Fin 3, a ≠ b → ga e (-(a + b)) = -(ga e a + ga e b) := by decide
  unfold gR; split_ifs
  · rfl
  · exact g _ _ _ h
/-- how many undone pairs the mirror shows -/
theorem Mir.un {e : ι → Fin 3} {R R' : Finset (Item M)} (m : Mir F s L X Y e R R') (i : ι) {a b : Fin 3} (ab : a ≠ b) :
    Un X Y R' i (gR X Y R e i a) (gR X Y R e i b) + (if Cn X Y R i 2 = 0 then 0 else off (ga (e i) a) (ga (e i) b)) =
      Un X Y R i a b + if Cn X Y R i 2 = 0 then 0 else off a b := by
  have h1 := und_dp (X := X) (Y := Y) R i a b; have h2 := und_dp (X := X) (Y := Y) R' i (gR X Y R e i a) (gR X Y R e i b)
  rw [m.cn, m.cn] at h2; have := m.dn i a b ab; omega
/-- the turns that make the mirror -/
noncomputable def wd (X Y : ι → M) (R : Finset (Item M)) (e : ι → Fin 3) : List M :=
  ((Finset.univ : Finset ι).toList.filter fun i => Cn X Y R i 2 ≠ 0 ∧ e i ≠ 2).map fun i => nu X Y i (e i)
include H
theorem Pairs.go_wd (R : Finset (Item M)) (e : ι → Fin 3) (i : ι) (k : Fin 3) : go F (wd X Y R e) (nu X Y i k) = nu X Y i (gR X Y R e i k) := by
  have g : ∀ l : List ι, l.Nodup → go F (l.map fun i => nu X Y i (e i)) (nu X Y i k) = nu X Y i (if i ∈ l then rho (e i) k else k) := by
    intro l; induction l with
    | nil => intro _; simp only [List.not_mem_nil, if_false]; rfl
    | cons j l ih =>
      intro nd; obtain ⟨n1, n2⟩ := List.nodup_cons.1 nd
      show turn F (nu X Y j (e j)) (go F (l.map fun i => nu X Y i (e i)) (nu X Y i k)) = _
      rw [ih n2, H.turn_nu]; congr 1
      by_cases h : j = i
      · subst h; rw [if_pos rfl, if_neg n1, if_pos (List.mem_cons_self _ _)]
      · rw [if_neg h]; exact if_congr ⟨fun k => List.mem_cons_of_mem _ k, fun k => (List.mem_cons.1 k).resolve_left (Ne.symm h)⟩ rfl rfl
  unfold wd; rw [g _ ((Finset.nodup_toList _).filter _)]; congr 1; unfold gR ga
  simp only [List.mem_filter, Finset.mem_toList, Finset.mem_univ, true_and, decide_eq_true_eq]
  by_cases h : Cn X Y R i 2 = 0
  · simp [h]
  · by_cases h' : e i = 2 <;> simp [h, h']
/-- the counts of the mirror are the counts, turned -/
theorem Pairs.mir_cnt {e : ι → Fin 3} {R R' : Finset (Item M)} (r : Reach F s L R) (m : Mir F s L X Y e R R') :
    (fun m => cnt R (og F (wd X Y R e) m)) = cnt R' := by
  funext x
  by_cases h : ∃ j k, x = nu X Y j k
  · obtain ⟨j, k, rfl⟩ := h
    have e1 : nu X Y j k = go F (wd X Y R e) (nu X Y j (gR X Y R e j k)) := by rw [H.go_wd, gR_gR]
    have := m.cn j (gR X Y R e j k); rw [gR_gR] at this
    show cnt R (og F _ (nu X Y j k)) = _; conv_lhs => rw [e1, og_go]
    exact this.symm
  · have z : ∀ {T : Finset (Item M)}, Reach F s L T → ∀ x, (¬ ∃ j k, x = nu X Y j k) → cnt T x = 0 := by
      intro T t x h; by_contra k; obtain ⟨i, hi, rfl⟩ := pick (R := T) (m := x) (by omega); exact h (H.is_nu t i hi)
    show cnt R (og F _ x) = _; rw [z m.reach x h, z r]; rintro ⟨j, k, e1⟩
    exact h ⟨j, _, by rw [← go_og (F := F) (wd X Y R e) x, e1, H.go_wd]⟩
/-- what the law allows, it allows in the mirror -/
theorem Pairs.mir_law (fair : Fair F L) {e : ι → Fin 3} {R R' : Finset (Item M)} (r : Reach F s L R) (m : Mir F s L X Y e R R') {i : ι} {a b : Fin 3}
    (l : L (cnt R) (nu X Y i a) (nu X Y i b)) : L (cnt R') (nu X Y i (gR X Y R e i a)) (nu X Y i (gR X Y R e i b)) := by
  have := fair_go fair (wd X Y R e) l
  rw [H.go_wd, H.go_wd] at this
  rwa [H.mir_cnt r m] at this
/-- a turn inside a piece whose two other counts are the same changes nothing for the law -/
theorem Pairs.even_law (fair : Fair F L) {R : Finset (Item M)} (r : Reach F s L R) (i : ι) (k : Fin 3) (ev : ∀ c, Cn X Y R i (rho k c) = Cn X Y R i c) {a b : Fin 3}
    (l : L (cnt R) (nu X Y i a) (nu X Y i b)) : L (cnt R) (nu X Y i (rho k a)) (nu X Y i (rho k b)) := by
  have := fair (nu X Y i k) _ _ _ l
  rw [H.turn_nu, H.turn_nu, if_pos rfl, if_pos rfl] at this
  have c : (fun m => cnt R (turn F (nu X Y i k) m)) = cnt R := by
    funext x
    by_cases h : ∃ j c, x = nu X Y j c
    · obtain ⟨j, c, rfl⟩ := h; show cnt R (turn F _ _) = _; rw [H.turn_nu]; split_ifs with e
      · subst e; exact ev c
      · rfl
    · have z : ∀ x, (¬ ∃ j c, x = nu X Y j c) → cnt R x = 0 := by
        intro x h; by_contra k; obtain ⟨i, hi, rfl⟩ := pick (R := R) (m := x) (by omega); exact h (H.is_nu r i hi)
      show cnt R (turn F _ x) = _; rw [z x h, z]; rintro ⟨j, c, e⟩
      exact h ⟨j, _, by rw [← turn_turn F (nu X Y i k) x, e, H.turn_nu]⟩
  rwa [c] at this
/-- one act on both sides of the mirrors -/
theorem Pairs.mir_act (fair : Fair F L) {e : ι → Fin 3} {R R' : Finset (Item M)} (r : Reach F s L R) (m : Mir F s L X Y e R R') {i : ι} {a b : Fin 3} (ab : a ≠ b)
    {p : Item M × Item M} (hp : p ∈ und R (nu X Y i a) (nu X Y i b)) (l : L (cnt R) (nu X Y i a) (nu X Y i b))
    (first : Cn X Y R i 2 = 0 → a = 0 ∧ b = 1 ∧ (∀ c d, c ≠ d → Dn X Y R i c d = 0) ∧ Cn X Y R i 0 = 1 ∧ Cn X Y R i 1 = 1)
    (keep : Cn X Y R i 2 ≠ 0 → off (ga (e i) a) (ga (e i) b) + 1 ≤ Un X Y R i a b + off a b) : ∃ R'', Mir F s L X Y e (insert (made p.1 p.2) R) R'' := by
  have u := m.un i ab
  have pos : 0 < Un X Y R i a b := Finset.card_pos.2 ⟨p, hp⟩
  have some : 0 < Un X Y R' i (gR X Y R e i a) (gR X Y R e i b) := by
    by_cases z : Cn X Y R i 2 = 0
    · rw [if_pos z, if_pos z] at u; omega
    · rw [if_neg z, if_neg z] at u; have := keep z; omega
  obtain ⟨p', hp'⟩ := Finset.card_pos.1 some
  have ab' := gR_ne (X := X) (Y := Y) R e i ab
  have r' := Reach.act m.reach ⟨mu_B (H.xy i) _ _ ab', H.mir_law fair r m l⟩ hp'
  have t2 : (-(0 + 1) : Fin 3) = 2 := by decide
  -- the piece where the act is done has begun after it; the other pieces are as they were
  have new2 : Cn X Y (insert (made p.1 p.2) R) i 2 ≠ 0 := by
    rw [H.Cn_act ab hp]; by_cases z : Cn X Y R i 2 = 0
    · obtain ⟨rfl, rfl, _⟩ := first z; rw [if_pos ⟨rfl, t2.symm⟩]; omega
    · omega
  have other : ∀ j, j ≠ i → ∀ k, Cn X Y (insert (made p.1 p.2) R) j k = Cn X Y R j k := fun j h k => by rw [H.Cn_act ab hp, if_neg fun q => h q.1, add_zero]
  have gi : ∀ k, gR X Y (insert (made p.1 p.2) R) e i k = ga (e i) k := fun k => if_neg new2
  have go' : ∀ j, j ≠ i → ∀ k, gR X Y (insert (made p.1 p.2) R) e j k = gR X Y R e j k := fun j h k => by unfold gR; rw [other j h]
  refine ⟨insert (made p'.1 p'.2) R', r', ?_, ?_, ?_⟩
  · rw [Finset.card_insert_of_not_mem (mem_und.1 hp').2, Finset.card_insert_of_not_mem (mem_und.1 hp).2, m.size]
  · intro j k
    by_cases ji : j = i
    · subst ji
      rw [gi, H.Cn_act ab' hp', H.Cn_act ab hp]
      by_cases z : Cn X Y R j 2 = 0
      · -- the first act of the piece: all three counts are one after it
        obtain ⟨rfl, rfl, _, c0, c1⟩ := first z
        have g1 : ∀ k, gR X Y R e j k = k := fun k => if_pos z
        have cn' := fun k => m.cn j k
        simp only [g1] at cn'
        have one : ∀ k, Cn X Y R j k + (if j = j ∧ k = -(0 + 1) then 1 else 0) = 1 := by
          intro k; rcases three_k k with rfl | rfl | rfl <;> rw [t2]
          · rw [c0, if_neg fun h => absurd h.2 (by decide)]
          · rw [c1, if_neg fun h => absurd h.2 (by decide)]
          · rw [z, if_pos ⟨rfl, rfl⟩]
        rw [cn', g1, g1, one, one]
      · have g3 : ∀ k, gR X Y R e j k = ga (e j) k := fun k => if_neg z
        rw [← g3, m.cn, ← gR_third R e j ab]; congr 1
        exact if_congr ⟨fun h => ⟨rfl, by rw [← gR_gR (X := X) (Y := Y) R e j k, h.2, gR_gR]⟩, fun h => ⟨rfl, by rw [h.2]⟩⟩ rfl rfl
    · rw [go' j ji, other j ji, H.Cn_act ab' hp', m.cn, if_neg fun h => ji h.1, add_zero]
  · intro j c d cd
    by_cases ji : j = i
    · subst ji
      rw [if_neg new2, if_neg new2, gi, gi, H.Dn_act m.reach hp', H.Dn_act r hp]
      by_cases z : Cn X Y R j 2 = 0
      · obtain ⟨rfl, rfl, d0, _, _⟩ := first z
        have g1 : ∀ k, gR X Y R e j k = k := fun k => if_pos z
        have dn' : ∀ c d, c ≠ d → Dn X Y R' j c d = 0 := by
          intro c d cd; have := m.dn j c d cd; rw [if_pos z, if_pos z, g1, g1, d0 c d cd] at this; exact this
        have ne : ga (e j) c ≠ ga (e j) d := fun h => cd (by rw [← ga_ga (e j) c, h, ga_ga])
        rw [dn' _ _ ne, d0 _ _ cd, g1, g1]
        unfold off; simp only [true_and]; omega
      · have g3 : ∀ k, gR X Y R e j k = ga (e j) k := fun k => if_neg z
        have h := m.dn j c d cd; rw [if_neg z, if_neg z, g3, g3] at h
        have c1 : (j = j ∧ ga (e j) c = gR X Y R e j a ∧ ga (e j) d = gR X Y R e j b) ↔ (j = j ∧ c = a ∧ d = b) := by
          rw [g3, g3]
          have back : ∀ {k l}, ga (e j) k = ga (e j) l → k = l := fun h => by have := congrArg (ga (e j)) h; rwa [ga_ga, ga_ga] at this
          exact ⟨fun h => ⟨rfl, back h.2.1, back h.2.2⟩, fun h => ⟨rfl, by rw [h.2.1], by rw [h.2.2]⟩⟩
        rw [if_congr c1 rfl rfl]; omega
    · have h := m.dn j c d cd
      have d1 := H.Dn_act m.reach hp' j (gR X Y R e j c) (gR X Y R e j d); have d2 := H.Dn_act r hp j c d
      rw [if_neg fun h => ji h.1, add_zero] at d1 d2
      rw [go' j ji, go' j ji, other j ji, d1, d2]; exact h
omit H
end manypairs
section manypairs2
variable {M : Type*} [AddCommGroup M] [DecidableEq M] [Fintype M] {F : Frame M} {s : M → ℕ} {L : (M → ℕ) → M → M → Prop}
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {X Y : ι → M}
theorem go_rev (l : List M) : ∀ x, go F l.reverse x = og F l x := by
  induction l with
  | nil => intro x; rfl
  | cons a l ih => intro x; show go F (a :: l).reverse x = og F l (turn F a x); rw [← ih]; unfold go; rw [List.reverse_cons, List.foldr_append]; rfl
theorem og_rev (l : List M) (x : M) : og F l.reverse x = go F l x := by rw [← go_rev, List.reverse_reverse]
theorem rn_rev (l : List M) : ∀ i : Item M, rn F l.reverse (rn F l i) = i
  | start m j => by simp only [rn, go_rev, og_go]
  | made a b => by simp only [rn, rn_rev l a, rn_rev l b]
theorem makeable_back (fair : Fair F L) (l : List M) (keep : ∀ m, s (go F l m) = s m) {c : Item M} (h : Makeable F s L (rn F l c)) : Makeable F s L c := by
  have := makeable_rn fair l.reverse (fun x => by rw [go_rev, ← keep (og F l x), go_og]) h
  rwa [rn_rev] at this
/-- once a withheld pair is there, all of its kind that any run makes is there -/
theorem shut_in (NS : NoneShutOut F s L) {R : Finset (Item M)} (r : Reach F s L R) {u v : Item M} (hu : u ∈ R) (hv : v ∈ R) (o : F.B (mean u) (mean v) = 1)
    (no : ¬ Makeable F s L (made u v)) : ∀ a b, mean a = mean u → mean b = mean v → Makeable F s L (made a b) → made a b ∈ R := by
  intro a b ea eb mk
  obtain ⟨T, l, h⟩ := NS R r _ mk
  induction l with
  | refl => exact h
  | @act T m n p l al hp ih =>
    rcases Finset.mem_insert.1 h with h | h
    · exfalso; injection h with h1 h2
      have q := mem_und.1 hp; rw [← h1, ← h2] at q
      have rT := reach_later r l
      have a2 := al.2; rw [← q.1.1.2, ← q.1.2.2, ea, eb] at a2
      exact no ⟨_, Reach.act (p := (u, v)) rT ⟨o, a2⟩ (mem_und.2 ⟨⟨⟨sub_later l hu, rfl⟩, sub_later l hv, rfl⟩, fun k => no ⟨T, rT, k⟩⟩), Finset.mem_insert_self _ _⟩
    · exact ih h
variable (H : Pairs F s X Y)
include H
/-- and what the mirror allows, the law allows -/
theorem Pairs.mir_back (fair : Fair F L) {e : ι → Fin 3} {R R' : Finset (Item M)} (r : Reach F s L R) (m : Mir F s L X Y e R R') {i : ι} {a b : Fin 3}
    (l : L (cnt R') (nu X Y i (gR X Y R e i a)) (nu X Y i (gR X Y R e i b))) : L (cnt R) (nu X Y i a) (nu X Y i b) := by
  have := fair_go fair (wd X Y R e).reverse l
  rw [go_rev, go_rev, ← H.go_wd, ← H.go_wd, og_go, og_go] at this
  have c : (fun m => cnt R' (og F (wd X Y R e).reverse m)) = cnt R := by
    funext x; rw [og_rev, ← H.mir_cnt r m]; show cnt R (og F _ (go F _ x)) = _; rw [og_go]
  rwa [c] at this
omit H
/-- the stages of a piece: not begun; one act done, x with y; later: both orders of the start pair are done, and two kinds are never used up -/
def P0 (X Y : ι → M) (R : Finset (Item M)) (i : ι) : Prop := Cn X Y R i 0 = 1 ∧ Cn X Y R i 1 = 1 ∧ Cn X Y R i 2 = 0 ∧ ∀ c d, c ≠ d → Dn X Y R i c d = 0
def P1 (X Y : ι → M) (R : Finset (Item M)) (i : ι) : Prop := (∀ k, Cn X Y R i k = 1) ∧ Dn X Y R i 0 1 = 1 ∧ ∀ c d, c ≠ d → ¬ (c = 0 ∧ d = 1) → Dn X Y R i c d = 0
def P2 (X Y : ι → M) (R : Finset (Item M)) (i : ι) : Prop := 1 ≤ Dn X Y R i 0 1 ∧ 1 ≤ Dn X Y R i 1 0 ∧ 1 ≤ Un X Y R i 0 2 ∧ 1 ≤ Un X Y R i 2 1
structure Fam (F : Frame M) (s : M → ℕ) (L : (M → ℕ) → M → M → Prop) (X Y : ι → M) (R : Finset (Item M)) : Prop where
  reach : Reach F s L R
  stage : ∀ i, P0 X Y R i ∨ P1 X Y R i ∨ P2 X Y R i
  mir : ∀ e, ∃ R', Mir F s L X Y e R R'
include H
theorem Pairs.fam_start : Fam F s L X Y (S s) := by
  have c : ∀ i k, Cn X Y (S s) i k = if k = 2 then 0 else 1 := fun i k => by unfold Cn; rw [cnt_S, H.s_nu]
  have d : ∀ i a b, Dn X Y (S s) i a b = 0 := by
    intro i a b; unfold Dn; rw [Finset.card_eq_zero, Finset.eq_empty_iff_forall_not_mem]; intro p hp; exact no_made _ _ (mem_dp.1 hp).2
  have z : ∀ i, Cn X Y (S s) i 2 = 0 := fun i => by rw [c, if_pos rfl]
  refine ⟨Reach.start, fun i => Or.inl ⟨by rw [c]; rfl, by rw [c]; rfl, z i, fun _ _ _ => d _ _ _⟩, fun e => ⟨S s, Reach.start, rfl, fun i k => ?_, fun i a b _ => ?_⟩⟩
  · unfold gR; rw [if_pos (z i)]
  · rw [if_pos (z i), if_pos (z i), d, d]
theorem Pairs.C_pos {R : Finset (Item M)} (r : Reach F s L R) (i : ι) : 1 ≤ Cn X Y R i 0 ∧ 1 ≤ Cn X Y R i 1 := by
  have h0 := s_le r (nu X Y i 0); have h1 := s_le r (nu X Y i 1); rw [H.s_nu] at h0 h1
  exact ⟨h0, h1⟩
theorem Pairs.P2_two {R : Finset (Item M)} (r : Reach F s L R) {i : ι} (h : P2 X Y R i) : 2 ≤ Cn X Y R i 2 := by
  have l := H.line r i (show (0 : Fin 3) ≠ 1 by decide); have t : (-(0 + 1) : Fin 3) = 2 := by decide
  rw [t] at l; have := h.1; have := h.2.1; omega
/-- **The run can always go on, or some mirror of it has stopped.** -/
theorem Pairs.go_on (fair : Fair F L) {R : Finset (Item M)} (f : Fam F s L X Y R) (ns : ∀ R', Reach F s L R' → R'.card = R.card → ¬ Stuck F L R') :
    ∃ R1, Fam F s L X Y R1 ∧ R1.card = R.card + 1 := by
  classical
  have r := f.reach
  have cp := H.C_pos r
  have ud := und_dp (X := X) (Y := Y) R
  -- one act, on both sides of all mirrors
  have act : ∀ i a b, a ≠ b → 1 ≤ Un X Y R i a b → L (cnt R) (nu X Y i a) (nu X Y i b) →
      (Cn X Y R i 2 = 0 → a = 0 ∧ b = 1 ∧ (∀ c d, c ≠ d → Dn X Y R i c d = 0) ∧ Cn X Y R i 0 = 1 ∧ Cn X Y R i 1 = 1) →
      (Cn X Y R i 2 ≠ 0 → ∀ e, off (ga e a) (ga e b) + 1 ≤ Un X Y R i a b + off a b) →
      (∀ R1, Reach F s L R1 → (∀ j k, Cn X Y R1 j k = Cn X Y R j k + if j = i ∧ k = -(a + b) then 1 else 0) →
        (∀ j c d, Dn X Y R1 j c d = Dn X Y R j c d + if j = i ∧ c = a ∧ d = b then 1 else 0) → P0 X Y R1 i ∨ P1 X Y R1 i ∨ P2 X Y R1 i) →
      ∃ R1, Fam F s L X Y R1 ∧ R1.card = R.card + 1 := by
    intro i a b ab u l first keep new
    obtain ⟨p, hp⟩ := Finset.card_pos.1 (show 0 < (und R (nu X Y i a) (nu X Y i b)).card from u)
    have r1 := Reach.act r ⟨mu_B (H.xy i) a b ab, l⟩ hp
    have c1 := H.Cn_act ab hp; have d1 := H.Dn_act r hp
    refine ⟨_, ⟨r1, fun j => ?_, fun e => ?_⟩, Finset.card_insert_of_not_mem (mem_und.1 hp).2⟩
    · by_cases ji : j = i
      · rw [ji]; exact new _ r1 c1 d1
      · have c2 : ∀ k, Cn X Y (insert (made p.1 p.2) R) j k = Cn X Y R j k := fun k => by rw [c1, if_neg fun h => ji h.1, add_zero]
        have d2 : ∀ c d, Dn X Y (insert (made p.1 p.2) R) j c d = Dn X Y R j c d := fun c d => by rw [d1, if_neg fun h => ji h.1, add_zero]
        have u2 : ∀ c d, Un X Y (insert (made p.1 p.2) R) j c d = Un X Y R j c d := fun c d => by
          have h1 := und_dp (X := X) (Y := Y) (insert (made p.1 p.2) R) j c d; have h2 := ud j c d; rw [c2, c2, d2] at h1; omega
        unfold P0 P1 P2; simp only [c2, d2, u2]; exact f.stage j
    · obtain ⟨R', m⟩ := f.mir e; exact H.mir_act fair r m ab hp l first fun h => keep h (e i)
  have t01 : (-(0 + 1) : Fin 3) = 2 := by decide
  have t10 : (-(1 + 0) : Fin 3) = 2 := by decide
  by_cases ha : ∃ i, P0 X Y R i ∧ L (cnt R) (nu X Y i 0) (nu X Y i 1)
  · obtain ⟨i, ⟨c0, c1, c2, d0⟩, l⟩ := ha
    refine act i 0 1 (by decide) (by have := ud i 0 1; rw [c0, c1, d0 0 1 (by decide)] at this; omega) l (fun _ => ⟨rfl, rfl, d0, c0, c1⟩) (fun h => absurd c2 h) fun R1 _ c d => Or.inr (Or.inl ⟨fun k => ?_, ?_, fun x y xy n => ?_⟩)
    · rw [c, t01]; rcases three_k k with rfl | rfl | rfl
      · rw [c0, if_neg fun h => absurd h.2 (by decide)]
      · rw [c1, if_neg fun h => absurd h.2 (by decide)]
      · rw [c2, if_pos ⟨rfl, rfl⟩]
    · rw [d, d0 0 1 (by decide), if_pos ⟨rfl, rfl, rfl⟩]
    · rw [d, d0 x y xy, if_neg fun h => n h.2]
  by_cases hb : ∃ i, P1 X Y R i ∧ L (cnt R) (nu X Y i 1) (nu X Y i 0)
  · obtain ⟨i, ⟨c1, d1, d0⟩, l⟩ := hb
    have z : Dn X Y R i 1 0 = 0 := d0 1 0 (by decide) (by decide)
    have u1 : Un X Y R i 1 0 = 1 := by have := ud i 1 0; rw [c1, c1, z] at this; omega
    refine act i 1 0 (by decide) (by omega) l (fun h => by rw [c1] at h; omega) (fun _ e => ?_) fun R1 _ c d => Or.inr (Or.inr ?_)
    · have : ∀ e : Fin 3, off (ga e 1) (ga e 0) = 0 := by decide
      rw [this, u1]; omega
    · have c' : ∀ k, Cn X Y R1 i k = if k = 2 then 2 else 1 := by
        intro k; rw [c, c1, t10]; rcases three_k k with rfl | rfl | rfl
        · rw [if_neg fun h => absurd h.2 (by decide)]; rfl
        · rw [if_neg fun h => absurd h.2 (by decide)]; rfl
        · rw [if_pos ⟨rfl, rfl⟩]; rfl
      have h02 := und_dp (X := X) (Y := Y) R1 i 0 2; have h21 := und_dp (X := X) (Y := Y) R1 i 2 1
      rw [c', c', d, d0 0 2 (by decide) (by decide), if_neg fun h => absurd h.2.1 (by decide)] at h02
      rw [c', c', d, d0 2 1 (by decide) (by decide), if_neg fun h => absurd h.2.1 (by decide)] at h21
      have e02 : (if (0 : Fin 3) = 2 then 2 else 1) * (if (2 : Fin 3) = 2 then 2 else 1) = 2 := by decide
      have e21 : (if (2 : Fin 3) = 2 then 2 else 1) * (if (1 : Fin 3) = 2 then 2 else 1) = 2 := by decide
      rw [e02] at h02; rw [e21] at h21
      refine ⟨by rw [d, d1]; omega, by rw [d, z, if_pos ⟨rfl, rfl, rfl⟩], by omega, by omega⟩
  by_cases hc : ∃ i a b, a ≠ b ∧ P2 X Y R i ∧ L (cnt R) (nu X Y i a) (nu X Y i b) ∧ 1 ≤ Un X Y R i a b ∧ ¬ (a = 0 ∧ b = 2 ∧ Un X Y R i 0 2 = 1) ∧ ¬ (a = 2 ∧ b = 1 ∧ Un X Y R i 2 1 = 1)
  · obtain ⟨i, a, b, ab, st, l, u, n1, n2⟩ := hc
    have two := H.P2_two r st
    refine act i a b ab u l (fun h => by omega) (fun _ e => ?_) fun R1 _ c d => Or.inr (Or.inr ?_)
    · have : ∀ e a b : Fin 3, a ≠ b → off (ga e a) (ga e b) = 0 ∨ (off (ga e a) (ga e b) = 1 ∧ (off a b = 1 ∨ (a = 0 ∧ b = 2) ∨ (a = 2 ∧ b = 1))) := by decide
      rcases this e a b ab with h | ⟨h, k | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩
      · omega
      · omega
      · have := st.2.2.1; have : Un X Y R i 0 2 ≠ 1 := fun k => n1 ⟨rfl, rfl, k⟩; omega
      · have := st.2.2.2; have : Un X Y R i 2 1 ≠ 1 := fun k => n2 ⟨rfl, rfl, k⟩; omega
    · have mono : ∀ k, Cn X Y R i k ≤ Cn X Y R1 i k := fun k => by rw [c]; omega
      have h1 := und_dp (X := X) (Y := Y) R1 i 0 2; have h2 := und_dp (X := X) (Y := Y) R1 i 2 1
      have m1 := Nat.mul_le_mul (mono 0) (mono 2); have m2 := Nat.mul_le_mul (mono 2) (mono 1)
      have k1 := ud i 0 2; have k2 := ud i 2 1
      obtain ⟨s1, s2, s3, s4⟩ := st
      rw [d] at h1 h2
      refine ⟨by rw [d]; omega, by rw [d]; omega, ?_, ?_⟩
      · by_cases h : i = i ∧ (0 : Fin 3) = a ∧ (2 : Fin 3) = b
        · obtain ⟨_, rfl, rfl⟩ := h; have : Un X Y R i 0 2 ≠ 1 := fun k => n1 ⟨rfl, rfl, k⟩; rw [if_pos ⟨rfl, rfl, rfl⟩] at h1; omega
        · rw [if_neg h] at h1; omega
      · by_cases h : i = i ∧ (2 : Fin 3) = a ∧ (1 : Fin 3) = b
        · obtain ⟨_, rfl, rfl⟩ := h; have : Un X Y R i 2 1 ≠ 1 := fun k => n2 ⟨rfl, rfl, k⟩; rw [if_pos ⟨rfl, rfl, rfl⟩] at h2; omega
        · rw [if_neg h] at h2; omega
  -- nothing is left but last pairs of the two kinds: in each piece one mirror has no act
  exfalso
  let e : ι → Fin 3 := fun i => if L (cnt R) (nu X Y i 0) (nu X Y i 2) ∧ Un X Y R i 0 2 = 1 then 0 else if L (cnt R) (nu X Y i 2) (nu X Y i 1) ∧ Un X Y R i 2 1 = 1 then 1 else 2
  obtain ⟨R', m⟩ := f.mir e
  refine ns R' m.reach m.size fun m' n' al => ?_
  rw [Finset.eq_empty_iff_forall_not_mem]; intro p' hp'
  obtain ⟨i, a', b', ab', rfl, rfl⟩ := H.kind m.reach al.1 hp'
  obtain ⟨a, rfl⟩ : ∃ a, a' = gR X Y R e i a := ⟨_, (gR_gR R e i a').symm⟩
  obtain ⟨b, rfl⟩ : ∃ b, b' = gR X Y R e i b := ⟨_, (gR_gR R e i b').symm⟩
  have ab : a ≠ b := fun h => ab' (by rw [h])
  have l := H.mir_back fair r m al.2
  have u := m.un i ab
  have pos : 0 < Un X Y R' i (gR X Y R e i a) (gR X Y R e i b) := Finset.card_pos.2 ⟨p', hp'⟩
  rcases f.stage i with st | st | st
  · obtain ⟨c0, c1, c2, d0⟩ := st
    rw [if_pos c2, if_pos c2] at u
    have h := ud i a b; rw [d0 a b ab] at h
    have ev : ∀ c, Cn X Y R i (rho 2 c) = Cn X Y R i c := by
      intro c; rcases three_k c with rfl | rfl | rfl
      · exact c1.trans c0.symm
      · exact c0.trans c1.symm
      · rfl
    rcases three_k a with rfl | rfl | rfl <;> rcases three_k b with rfl | rfl | rfl
    · exact ab rfl
    · exact ha ⟨i, ⟨c0, c1, c2, d0⟩, l⟩
    · rw [c2, Nat.mul_zero] at h; omega
    · exact ha ⟨i, ⟨c0, c1, c2, d0⟩, H.even_law fair r i 2 ev l⟩
    · exact ab rfl
    · rw [c2, Nat.mul_zero] at h; omega
    · rw [c2, Nat.zero_mul] at h; omega
    · rw [c2, Nat.zero_mul] at h; omega
    · exact ab rfl
  · have ev : ∀ k c, Cn X Y R i (rho k c) = Cn X Y R i c := fun k c => by rw [st.1, st.1]
    have g : ∀ a b : Fin 3, a ≠ b → (∃ k, rho k a = 1 ∧ rho k b = 0) ∨ ∃ k k', rho k' (rho k a) = 1 ∧ rho k' (rho k b) = 0 := by decide
    rcases g a b ab with ⟨k, h1, h2⟩ | ⟨k, k', h1, h2⟩
    · have := H.even_law fair r i k (ev k) l; rw [h1, h2] at this; exact hb ⟨i, st, this⟩
    · have := H.even_law fair r i k' (ev k') (H.even_law fair r i k (ev k) l); rw [h1, h2] at this; exact hb ⟨i, st, this⟩
  · have two := H.P2_two r st
    rw [if_neg (by omega), if_neg (by omega)] at u
    have t02 : (-(0 + 2) : Fin 3) = 1 := by decide
    have t21 : (-(2 + 1) : Fin 3) = 0 := by decide
    have l1 := H.line r i (show (0 : Fin 3) ≠ 2 by decide); have l2 := H.line r i (show (2 : Fin 3) ≠ 1 by decide); have l3 := H.line r i (show (0 : Fin 3) ≠ 1 by decide)
    rw [t02, if_neg (by decide)] at l1; rw [t21, if_neg (by decide)] at l2; rw [t01, if_pos rfl] at l3
    have k1 := ud i 0 2; have k2 := ud i 2 1; have k3 := ud i 0 1
    obtain ⟨p0, p1⟩ := cp i
    obtain ⟨s1, s2, s3, s4⟩ := st
    have a1 := Nat.le_mul_of_pos_left (Cn X Y R i 2) p0; have a2 := Nat.le_mul_of_pos_right (Cn X Y R i 2) p1
    have a3 := Nat.le_mul_of_pos_left (Cn X Y R i 1) p0; have a4 := Nat.le_mul_of_pos_right (Cn X Y R i 0) p1
    have a5 := Nat.mul_le_mul_left (Cn X Y R i 0) two; have a6 := Nat.mul_le_mul_right (Cn X Y R i 1) two
    by_cases h02 : L (cnt R) (nu X Y i 0) (nu X Y i 2) ∧ Un X Y R i 0 2 = 1
    · have ei : e i = 0 := if_pos h02
      rw [ei] at u
      by_cases z : 1 ≤ Un X Y R i a b
      · by_cases c1 : a = 0 ∧ b = 2 ∧ Un X Y R i 0 2 = 1
        · obtain ⟨rfl, rfl, k⟩ := c1; have o1 : off (ga 0 0) (ga 0 2) = 1 := by decide
          have o2 : off 0 2 = 0 := by decide
          rw [o1, o2, k] at u; omega
        · by_cases c2 : a = 2 ∧ b = 1 ∧ Un X Y R i 2 1 = 1
          · have := h02.2; have := c2.2.2; omega
          · exact hc ⟨i, a, b, ab, ⟨s1, s2, s3, s4⟩, l, z, c1, c2⟩
      · have o : off a b = 1 := by unfold off at u ⊢; split_ifs at u ⊢ <;> omega
        have : a = 0 ∧ b = 1 := by unfold off at o; split_ifs at o with h; exact h
        obtain ⟨rfl, rfl⟩ := this; have := h02.2; omega
    · by_cases h21 : L (cnt R) (nu X Y i 2) (nu X Y i 1) ∧ Un X Y R i 2 1 = 1
      · have ei : e i = 1 := by show (if _ then _ else _) = _; rw [if_neg h02, if_pos h21]
        rw [ei] at u
        by_cases z : 1 ≤ Un X Y R i a b
        · by_cases c1 : a = 0 ∧ b = 2 ∧ Un X Y R i 0 2 = 1
          · obtain ⟨rfl, rfl, k⟩ := c1; exact h02 ⟨l, k⟩
          · by_cases c2 : a = 2 ∧ b = 1 ∧ Un X Y R i 2 1 = 1
            · obtain ⟨rfl, rfl, k⟩ := c2; have o1 : off (ga 1 2) (ga 1 1) = 1 := by decide
              have o2 : off 2 1 = 0 := by decide
              rw [o1, o2, k] at u; omega
            · exact hc ⟨i, a, b, ab, ⟨s1, s2, s3, s4⟩, l, z, c1, c2⟩
        · have o : off a b = 1 := by unfold off at u ⊢; split_ifs at u ⊢ <;> omega
          have : a = 0 ∧ b = 1 := by unfold off at o; split_ifs at o with h; exact h
          obtain ⟨rfl, rfl⟩ := this; have := h21.2; omega
      · have ei : e i = 2 := by show (if _ then _ else _) = _; rw [if_neg h02, if_neg h21]
        have g2 : ∀ k, ga 2 k = k := fun k => if_pos rfl
        rw [ei, g2, g2] at u
        refine hc ⟨i, a, b, ab, ⟨s1, s2, s3, s4⟩, l, by omega, ?_, ?_⟩
        · rintro ⟨rfl, rfl, k⟩; exact h02 ⟨l, k⟩
        · rintro ⟨rfl, rfl, k⟩; exact h21 ⟨l, k⟩
omit H
end manypairs2
section manypairs3
variable {M : Type*} [AddCommGroup M] [DecidableEq M] [Fintype M] {F : Frame M} {s : M → ℕ} {L : (M → ℕ) → M → M → Prop}
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {X Y : ι → M}
theorem ga_le (e a b : Fin 3) : off (ga e a) (ga e b) ≤ 1 := by unfold off; split_ifs <;> omega
variable (H : Pairs F s X Y)
include H
/-- a piece with no x + y has not begun -/
theorem Pairs.not_begun {R : Finset (Item M)} (f : Fam F s L X Y R) {i : ι} (z : Cn X Y R i 2 = 0) : P0 X Y R i := by
  rcases f.stage i with h | h | h
  · exact h
  · have := h.1 2; omega
  · have := H.P2_two f.reach h; omega
/-- **No fair law that acts and shuts nothing out stops.** -/
theorem Pairs.goes_on (fair : Fair F L) (NS : NoneShutOut F s L) (act : Acts F s L) : ∀ E, Reach F s L E → ¬ Stuck F L E := by
  intro E e st
  have all : ∀ T, Reach F s L T → T ⊆ E := fun T t c hc => holds_all NS e st ⟨T, t, hc⟩
  have ne : E ≠ S s := by
    obtain ⟨R0, r0, k⟩ := act; intro h; exact k (Finset.Subset.antisymm (h ▸ all R0 r0) (S_sub r0))
  have grow : ∀ k, (S s).card + k ≤ E.card → ∃ R, Fam F s L X Y R ∧ R.card = (S s).card + k := by
    intro k; induction k with
    | zero => intro _; exact ⟨_, H.fam_start, rfl⟩
    | succ k ih =>
      intro h; obtain ⟨R, f, c⟩ := ih (by omega)
      obtain ⟨R1, f1, c1⟩ := H.go_on fair f fun R' r' c' st' => by
        have := Finset.card_le_card (show E ⊆ R' from fun i hi => holds_all NS r' st' ⟨E, e, hi⟩); omega
      exact ⟨R1, f1, by omega⟩
  have le := Finset.card_le_card (S_sub e)
  obtain ⟨R, f, c⟩ := grow (E.card - (S s).card) (by omega)
  obtain rfl : R = E := Finset.eq_of_subset_of_card_le (all R f.reach) (by omega)
  -- the end is its own mirror, in every mirror
  have mirr : ∀ (e : ι → Fin 3) i k, Cn X Y R i (gR X Y R e i k) = Cn X Y R i k := by
    intro e i k; obtain ⟨R', m⟩ := f.mir e
    obtain rfl : R' = R := Finset.eq_of_subset_of_card_le (all R' m.reach) (by rw [m.size])
    exact m.cn i k
  have split : ∃ R0 m n p, Reach F s L R0 ∧ Allows F L R0 m n ∧ p ∈ und R0 m n ∧ R = insert (made p.1 p.2) R0 := by
    cases e with
    | start => exact absurd rfl ne
    | @act R0 m n p r a hp => exact ⟨R0, m, n, p, r, a, hp, rfl⟩
  obtain ⟨R0, m, n, p, r, a, hp, eR⟩ := split
  obtain ⟨i, x, y, xy, rfl, rfl⟩ := H.kind r a.1 hp
  have q := mem_und.1 hp
  have cA := H.Cn_act xy hp; have dA := H.Dn_act r hp; rw [← eR] at cA dA
  have sub : R0 ⊆ R := by rw [eR]; exact Finset.subset_insert _ _
  have ud := und_dp (X := X) (Y := Y) R
  have t3 : ∀ x y : Fin 3, x ≠ y → x ≠ -(x + y) ∧ y ≠ -(x + y) := by decide
  -- every pair of the last kind is done in the end
  have full : Un X Y R i x y = 0 := by
    unfold Un; rw [Finset.card_eq_zero, Finset.eq_empty_iff_forall_not_mem]; intro u hu
    have k := mem_und.1 hu
    have old : ∀ t ∈ R, ∀ c, mean t = nu X Y i c → c ≠ -(x + y) → t ∈ R0 := by
      intro t ht c et hc; rw [eR] at ht; rcases Finset.mem_insert.1 ht with rfl | ht
      · exfalso; have : mean (made p.1 p.2) = nu X Y i (-(x + y)) := by show mean p.1 + mean p.2 = _; rw [q.1.1.2, q.1.2.2]; exact mu_add F x y xy
        exact hc (H.inj (et.symm.trans this)).2
      · exact ht
    have u1 := old _ k.1.1.1 x k.1.1.2 (t3 x y xy).1; have u2 := old _ k.1.2.1 y k.1.2.2 (t3 x y xy).2
    refine k.2 (all _ (Reach.act (p := u) r a (mem_und.2 ⟨⟨⟨u1, k.1.1.2⟩, u2, k.1.2.2⟩, fun h => k.2 (sub h)⟩)) (Finset.mem_insert_self _ _))
  have px : 1 ≤ Cn X Y R i x := by have := cnt_pos (sub q.1.1.1); rwa [q.1.1.2] at this
  have py : 1 ≤ Cn X Y R i y := by have := cnt_pos (sub q.1.2.1); rwa [q.1.2.2] at this
  have u1 := ud i x y; rw [full, Nat.zero_add] at u1
  have begun : Cn X Y R i 2 ≠ 0 := fun z => by
    have := (H.not_begun f z).2.2.2 x y xy; rw [this] at u1; have := Nat.mul_le_mul px py; omega
  -- all three counts are one number
  have e1 : Cn X Y R i 2 = Cn X Y R i 1 := by have := mirr (fun _ => 0) i 1; unfold gR at this; rw [if_neg begun] at this; exact this
  have e0 : Cn X Y R i 2 = Cn X Y R i 0 := by have := mirr (fun _ => 1) i 0; unfold gR at this; rw [if_neg begun] at this; exact this
  have eq : ∀ k, Cn X Y R i k = Cn X Y R i 2 := by intro k; rcases three_k k with rfl | rfl | rfl <;> [exact e0.symm; exact e1.symm; rfl]
  have ln := H.line f.reach i xy
  rw [eq x, eq y] at u1; rw [u1, eq (-(x + y))] at ln
  have big := Nat.le_mul_of_pos_left (Cn X Y R i 2) (Nat.pos_of_ne_zero begun)
  have third : -(x + y) = 2 := by by_contra h; rw [if_neg h] at ln; omega
  have z : Dn X Y R i y x = 0 := by omega
  have one : Cn X Y R i 2 = 1 := by
    by_contra h; have : 2 ≤ Cn X Y R i 2 := by omega
    have := Nat.mul_le_mul_right (Cn X Y R i 2) this; omega
  -- so the last act was the first act of the piece, and its other order was allowed too
  have c0 : ∀ k, k ≠ 2 → Cn X Y R0 i k = 1 := fun k hk => by have := cA i k; rw [eq k, one, third, if_neg fun h => hk h.2] at this; omega
  have ev : ∀ c, Cn X Y R0 i (rho 2 c) = Cn X Y R0 i c := by
    intro c; rcases three_k c with rfl | rfl | rfl
    · exact (c0 1 (by decide)).trans (c0 0 (by decide)).symm
    · exact (c0 0 (by decide)).trans (c0 1 (by decide)).symm
    · rfl
  have l := H.even_law fair r i 2 ev a.2
  have sw : ∀ x y : Fin 3, x ≠ y → -(x + y) = 2 → rho 2 x = y ∧ rho 2 y = x ∧ x ≠ 2 ∧ y ≠ 2 := by decide
  obtain ⟨s1, s2, s3, s4⟩ := sw x y xy third
  rw [s1, s2] at l
  have d0 := dA i y x; have u0 := und_dp (X := X) (Y := Y) R0 i y x; rw [c0 y s4, c0 x s3] at u0
  obtain ⟨p2, hp2⟩ := Finset.card_pos.1 (show 0 < (und R0 (nu X Y i y) (nu X Y i x)).card by unfold Un at u0; omega)
  have inR := all _ (Reach.act r ⟨mu_B (H.xy i) y x (Ne.symm xy), l⟩ hp2) (Finset.mem_insert_self _ _)
  have k := mem_und.1 hp2
  have : 0 < Dn X Y R i y x := Finset.card_pos.2 ⟨p2, mem_dp.2 ⟨⟨⟨sub k.1.1.1, k.1.1.2⟩, sub k.1.2.1, k.1.2.2⟩, inR⟩⟩
  omega
/-- the size of a record, by kinds -/
theorem Pairs.size_le {R : Finset (Item M)} (r : Reach F s L R) (B : ℕ) (h : ∀ i a b, a ≠ b → Dn X Y R i a b ≤ B) :
    R.card ≤ (S s).card + Fintype.card (ι × Fin 3 × Fin 3) * B := by
  classical
  have sub : R ⊆ S s ∪ ((Finset.univ : Finset (ι × Fin 3 × Fin 3)).filter fun t => t.2.1 ≠ t.2.2).biUnion fun t => (dp R (nu X Y t.1 t.2.1) (nu X Y t.1 t.2.2)).image fun p => made p.1 p.2 := by
    intro c hc; cases c with
    | start m j => exact Finset.mem_union_left _ (mem_S.2 ⟨m, j, (closed r).1 m j hc, rfl⟩)
    | made u v =>
      obtain ⟨hu, hv, b⟩ := (closed r).2 u v hc
      obtain ⟨i, a, eu⟩ := H.is_nu r u hu; obtain ⟨j, c, ev⟩ := H.is_nu r v hv
      rw [eu, ev] at b
      have ij : i = j := by by_contra k; rw [H.cross k] at b; exact absurd b (by decide)
      subst ij
      have ac : a ≠ c := by rintro rfl; rw [F.self] at b; exact absurd b (by decide)
      exact Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨(i, a, c), Finset.mem_filter.2 ⟨Finset.mem_univ _, ac⟩, Finset.mem_image.2 ⟨(u, v), mem_dp.2 ⟨⟨⟨hu, eu⟩, hv, ev⟩, hc⟩, rfl⟩⟩)
  refine le_trans (Finset.card_le_card sub) (le_trans (Finset.card_union_le _ _) (Nat.add_le_add_left (le_trans Finset.card_biUnion_le ?_) _))
  refine le_trans (Finset.sum_le_card_nsmul _ _ B fun t ht => le_trans Finset.card_image_le (h t.1 t.2.1 t.2.2 (Finset.mem_filter.1 ht).2)) ?_
  rw [smul_eq_mul]; exact Nat.mul_le_mul_right _ (Finset.card_filter_le _ _)
/-- the turn by x + y swaps x and y of a piece, and keeps the start -/
theorem Pairs.swap_keep (i : ι) (m : M) : s (turn F (nu X Y i 2) m) = s m := by
  by_cases h : ∃ j k, m = nu X Y j k
  · obtain ⟨j, k, rfl⟩ := h; rw [H.turn_nu, H.s_nu, H.s_nu]; split_ifs with e h1 h2 h2
    · rfl
    · exact absurd h1 (by revert h2; revert k; decide)
    · exact absurd h2 (by revert h1; revert k; decide)
    · rfl
    · rfl
    · rfl
  · have z : ∀ m, (¬ ∃ j k, m = nu X Y j k) → s m = 0 := fun m h => H.s0 m fun j => ⟨fun e => h ⟨j, 0, e⟩, fun e => h ⟨j, 1, e⟩⟩
    rw [z m h, z]; rintro ⟨j, k, e⟩; exact h ⟨j, _, by rw [← turn_turn F (nu X Y i 2) m, e, H.turn_nu]⟩
/-- **Several copies of one x and one y: nothing is withheld,** though a law may read one copy while it acts in another. -/
theorem Pairs.nothing (fair : Fair F L) (NS : NoneShutOut F s L) (act : Acts F s L) : ¬ Withholds F s L := by
  classical
  rintro ⟨u0, v0, hu0, hv0, o, no⟩
  have mk_nu : ∀ {c}, Makeable F s L c → ∃ j k, mean c = nu X Y j k := fun ⟨R, r, h⟩ => H.is_nu r _ h
  obtain ⟨i0, m0, em⟩ := mk_nu hu0; obtain ⟨j0, n0, en⟩ := mk_nu hv0
  rw [em, en] at o
  have ij : i0 = j0 := by by_contra k; rw [H.cross k] at o; exact absurd o (by decide)
  subst ij
  have mn : m0 ≠ n0 := by rintro rfl; rw [F.self] at o; exact absurd o (by decide)
  -- a withheld pair has a withheld twin in every piece, and one with x and y swapped
  have twin1 : ∀ i, ∃ u v, Makeable F s L u ∧ Makeable F s L v ∧ mean u = nu X Y i m0 ∧ mean v = nu X Y i n0 ∧ ¬ Makeable F s L (made u v) := by
    intro i; obtain ⟨l, keep, h1, h2⟩ := H.same i0 i
    have h3 : ∀ k, go F l (nu X Y i0 k) = nu X Y i k := by
      intro k; rcases three_k k with rfl | rfl | rfl
      · exact h1
      · exact h2
      · show go F l (X i0 + Y i0) = X i + Y i; rw [go_add, h1, h2]
    exact ⟨rn F l u0, rn F l v0, makeable_rn fair l keep hu0, makeable_rn fair l keep hv0, by rw [mean_rn, em, h3], by rw [mean_rn, en, h3], fun k => no (makeable_back fair l keep k)⟩
  let sw : Bool → Fin 3 → Fin 3 := fun t k => if t then rho 2 k else k
  have twin : ∀ t : ι × Bool, ∃ u v, Makeable F s L u ∧ Makeable F s L v ∧ mean u = nu X Y t.1 (sw t.2 m0) ∧ mean v = nu X Y t.1 (sw t.2 n0) ∧ ¬ Makeable F s L (made u v) := by
    rintro ⟨i, t⟩; obtain ⟨u, v, hu, hv, eu, ev, k⟩ := twin1 i
    cases t with
    | false => exact ⟨u, v, hu, hv, eu, ev, k⟩
    | true =>
      have keep : ∀ m, s (go F [nu X Y i 2] m) = s m := fun m => H.swap_keep i m
      have g : ∀ k, go F [nu X Y i 2] (nu X Y i k) = nu X Y i (rho 2 k) := fun k => by show turn F (nu X Y i 2) (nu X Y i k) = _; rw [H.turn_nu, if_pos rfl]
      exact ⟨rn F [nu X Y i 2] u, rn F [nu X Y i 2] v, makeable_rn fair _ keep hu, makeable_rn fair _ keep hv, by rw [mean_rn, eu, g]; rfl, by rw [mean_rn, ev, g]; rfl, fun h => k (makeable_back fair _ keep h)⟩
  choose U V hU hV eU eV hno using twin
  obtain ⟨Rg, rg, hg⟩ := gather NS ((Finset.univ : Finset (ι × Bool)).toList.map U ++ (Finset.univ : Finset (ι × Bool)).toList.map V) (by
    intro c hc; rcases List.mem_append.1 hc with h | h
    · obtain ⟨t, _, rfl⟩ := List.mem_map.1 h; exact hU t
    · obtain ⟨t, _, rfl⟩ := List.mem_map.1 h; exact hV t)
  have inU : ∀ t, U t ∈ Rg := fun t => hg _ (List.mem_append.2 (Or.inl (List.mem_map.2 ⟨t, Finset.mem_toList.2 (Finset.mem_univ _), rfl⟩)))
  have inV : ∀ t, V t ∈ Rg := fun t => hg _ (List.mem_append.2 (Or.inr (List.mem_map.2 ⟨t, Finset.mem_toList.2 (Finset.mem_univ _), rfl⟩)))
  have sne : ∀ t, sw t m0 ≠ sw t n0 := by
    intro t; cases t with
    | false => exact mn
    | true => intro h; have := congrArg (rho 2) h; simp only [sw, if_true, rho_rho] at this; exact mn this
  -- so no run has more than so many things of these kinds
  have few : ∀ R', Reach F s L R' → ∀ i t, Dn X Y R' i (sw t m0) (sw t n0) ≤ Rg.card := by
    intro R' r' i t
    have mi : Function.Injective fun p : Item M × Item M => made p.1 p.2 := by rintro ⟨a, b⟩ ⟨c, d⟩ h; simp at h; simp [h]
    unfold Dn; rw [← Finset.card_image_of_injective _ mi]; apply Finset.card_le_card
    intro c hc; obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hc
    have k := mem_dp.1 hp
    exact shut_in NS rg (inU (i, t)) (inV (i, t)) (by rw [eU, eV]; exact mu_B (H.xy i) _ _ (sne t)) (hno (i, t)) p.1 p.2 (k.1.1.2.trans (eU (i, t)).symm) (k.1.2.2.trans (eV (i, t)).symm) ⟨R', r', k.2⟩
  -- three mirrors take every kind to one of these
  have three : ∀ m0 n0 a b : Fin 3, m0 ≠ n0 → a ≠ b → ∃ e : Fin 3, ∃ t : Bool, ga e a = (if t then rho 2 m0 else m0) ∧ ga e b = (if t then rho 2 n0 else n0) := by decide
  have bound : ∀ R, Fam F s L X Y R → R.card ≤ (S s).card + Fintype.card (ι × Fin 3 × Fin 3) * (Rg.card + 1) := by
    intro R f; refine H.size_le f.reach _ fun i a b ab => ?_
    by_cases z : Cn X Y R i 2 = 0
    · rw [(H.not_begun f z).2.2.2 a b ab]; exact Nat.zero_le _
    · obtain ⟨e, t, h1, h2⟩ := three m0 n0 a b mn ab
      obtain ⟨R', m⟩ := f.mir fun _ => e
      have d := m.dn i a b ab; rw [if_neg z, if_neg z] at d
      have g : ∀ k, gR X Y R (fun _ => e) i k = ga e k := fun k => if_neg z
      rw [g, g, h1, h2] at d
      have k := few R' m.reach i t
      have : off a b ≤ 1 := by unfold off; split_ifs <;> omega
      have k' : Dn X Y R' i (if t then rho 2 m0 else m0) (if t then rho 2 n0 else n0) ≤ Rg.card := k
      omega
  have grow : ∀ k, ∃ R, Fam F s L X Y R ∧ R.card = (S s).card + k := by
    intro k; induction k with
    | zero => exact ⟨_, H.fam_start, rfl⟩
    | succ k ih =>
      obtain ⟨R, f, c⟩ := ih
      obtain ⟨R1, f1, c1⟩ := H.go_on fair f fun R' r' _ => H.goes_on fair NS act R' r'
      exact ⟨R1, f1, by omega⟩
  obtain ⟨R, f, c⟩ := grow (Fintype.card (ι × Fin 3 × Fin 3) * (Rg.card + 1) + 1)
  have := bound R f; omega
omit H
end manypairs3
end BalancedStart

/-! ## The law that leaves a small piece alone always has a next act -/
namespace BalancedStart
section always
variable {M : Type*} [AddCommGroup M] [DecidableEq M] [Fintype M] {F : Frame M} {s : M → ℕ} {w : ℕ → ℕ} {N : ℕ}
/-- **At every reached record it allows some pair that is not yet done,** if some acting piece of the start is large enough. -/
theorem piece_goes_on (mono : Monotone w) {d : M} (hd : Live F s d) (big : N ≤ sz F w s d) {R : Finset (Item M)} (r : Reach F s (bigLaw F w N) R) :
    ∃ m n p, Allows F (bigLaw F w N) R m n ∧ p ∈ und R m n := by
  classical
  -- the things that are in a large piece and have an other there; take a longest one
  let Q := R.filter fun i => N ≤ sz F w (cnt R) (mean i) ∧ ∃ v ∈ R, F.B (mean i) (mean v) = 1
  have ne : Q.Nonempty := by
    obtain ⟨n, hn, b⟩ := hd.2
    have st : ∀ {m}, 1 ≤ s m → Item.start m 0 ∈ R := fun h => S_sub r (mem_S.2 ⟨_, 0, by omega, rfl⟩)
    exact ⟨Item.start d 0, Finset.mem_filter.2 ⟨st hd.1, le_trans big (sz_mono mono (s_le r) d), Item.start n 0, st hn, b⟩⟩
  obtain ⟨z, hz, top⟩ := Finset.exists_max_image Q sizeOf ne
  obtain ⟨zR, zN, v, vR, b⟩ := Finset.mem_filter.1 hz
  refine ⟨mean z, mean v, (z, v), ⟨b, zN⟩, mem_und.2 ⟨⟨⟨zR, rfl⟩, vR, rfl⟩, fun h => ?_⟩⟩
  have b' : F.B (mean z) (mean z + mean v) = 1 := by rw [F.add, F.self, zero_add]; exact b
  have e : sz F w (cnt R) (mean (Item.made z v)) = sz F w (cnt R) (mean z) := (sz_conn (Relation.ReflTransGen.single ⟨cnt_pos zR, cnt_pos h, b'⟩)).symm
  have := top _ (Finset.mem_filter.2 ⟨h, by rw [e]; exact zN, z, zR, by rw [F.symm]; exact b'⟩)
  simp at this; omega
end always
end BalancedStart
/-! ## Asking that something acts in every world where two are other -/
namespace BalancedStart
section every_world
variable {M : Type*} [AddCommGroup M] [DecidableEq M] [Fintype M] {F : Frame M} {s : M → ℕ} {L0 : (M → ℕ) → M → M → Prop} {w : ℕ → ℕ} {N : ℕ}
/-- the law permits some other pair that is there -/
def Permits (F : Frame M) (L : (M → ℕ) → M → M → Prop) (c : M → ℕ) : Prop := ∃ u v, 1 ≤ c u ∧ 1 ≤ c v ∧ F.B u v = 1 ∧ L c u v
/-- something acts in every world where two are other -/
def EveryWorld (F : Frame M) (L : (M → ℕ) → M → M → Prop) : Prop := ∀ c, (∃ u v, 1 ≤ c u ∧ 1 ≤ c v ∧ F.B u v = 1) → Permits F L c
/-- the law L0, and in a world where L0 permits nothing, every pair -/
def patch (F : Frame M) (L0 : (M → ℕ) → M → M → Prop) : (M → ℕ) → M → M → Prop := fun c u v => L0 c u v ∨ ¬ Permits F L0 c
omit [DecidableEq M] [Fintype M] in
theorem patch_every : EveryWorld F (patch F L0) := by
  rintro c ⟨u, v, hu, hv, b⟩
  by_cases h : Permits F L0 c
  · obtain ⟨u, v, hu, hv, b, l⟩ := h; exact ⟨u, v, hu, hv, b, Or.inl l⟩
  · exact ⟨u, v, hu, hv, b, Or.inr h⟩
theorem fair_patch (fair : Fair F L0) : Fair F (patch F L0) := by
  rintro a c u v (h | h)
  · exact Or.inl (fair a c u v h)
  · refine Or.inr fun ⟨x, y, hx, hy, b, l⟩ => h ⟨turn F a x, turn F a y, hx, hy, by rw [turn_B]; exact b, ?_⟩
    have := fair a _ _ _ l; simpa only [turn_turn] using this
/-- where L0 always permits something, the two laws have the same runs -/
theorem patch_reach (always : ∀ R, Reach F s L0 R → Permits F L0 (cnt R)) {R : Finset (Item M)} : Reach F s (patch F L0) R ↔ Reach F s L0 R := by
  constructor
  · intro r; induction r with
    | start => exact Reach.start
    | act _ a hp ih => exact Reach.act ih ⟨a.1, a.2.resolve_right fun h => h (always _ ih)⟩ hp
  · intro r; induction r with
    | start => exact Reach.start
    | act _ a hp ih => exact Reach.act ih ⟨a.1, Or.inl a.2⟩ hp
/-- **The demand adds nothing from a given start.** Take any fair law that permits something at each record it reaches. Then a fair law that permits
something in every world where two are other has the same runs from that start: it acts, shuts out nothing by order, and withholds, exactly as the first. -/
theorem every_world_adds_nothing (always : ∀ R, Reach F s L0 R → Permits F L0 (cnt R)) :
    EveryWorld F (patch F L0) ∧ (Fair F L0 → Fair F (patch F L0)) ∧ (Acts F s L0 → Acts F s (patch F L0)) ∧
    (NoneShutOut F s L0 → NoneShutOut F s (patch F L0)) ∧ (Withholds F s L0 → Withholds F s (patch F L0)) := by
  have same := fun {R} => patch_reach (R := R) always
  have mk : ∀ {c}, Makeable F s (patch F L0) c ↔ Makeable F s L0 c := fun {c} =>
    ⟨fun ⟨R, r, h⟩ => ⟨R, same.1 r, h⟩, fun ⟨R, r, h⟩ => ⟨R, same.2 r, h⟩⟩
  refine ⟨patch_every, fair_patch, fun ⟨R, r, ne⟩ => ⟨R, same.2 r, ne⟩, fun NS R r c hc => ?_, fun ⟨u, v, hu, hv, o, no⟩ => ⟨u, v, mk.2 hu, mk.2 hv, o, fun h => no (mk.1 h)⟩⟩
  obtain ⟨T, l, h⟩ := NS R (same.1 r) c (mk.1 hc)
  refine ⟨T, ?_, h⟩
  clear h; induction l with
  | refl => exact Later.refl
  | act _ a hp ih => exact Later.act ih ⟨a.1, Or.inl a.2⟩ hp
/-- **So a smaller piece can still be left alone,** by a law that acts in every world where two are other: "if some piece has size N or more, act only in
such pieces; else act everywhere". With size = the number of meanings that are there, it reads only which meanings are present. -/
theorem piece_ignored_every_world (mono : Monotone w) {d e : M} (hd : Live F s d) (he : Live F s e) (lt : sz F w s e < sz F w s d) :
    ∃ L, EveryWorld F L ∧ Fair F L ∧ Acts F s L ∧ NoneShutOut F s L ∧ Withholds F s L := by
  obtain ⟨f, a, n, wh⟩ := piece_ignored mono hd he lt
  have always : ∀ R, Reach F s (bigLaw F w (sz F w s d)) R → Permits F (bigLaw F w (sz F w s d)) (cnt R) := by
    intro R r; obtain ⟨m, n, p, al, hp⟩ := piece_goes_on mono hd le_rfl r
    have q := mem_und.1 hp
    have h1 := cnt_pos q.1.1.1; have h2 := cnt_pos q.1.2.1; rw [q.1.1.2] at h1; rw [q.1.2.2] at h2
    exact ⟨m, n, h1, h2, al.1, al.2⟩
  obtain ⟨e1, e2, e3, e4, e5⟩ := every_world_adds_nothing (F := F) (s := s) always
  exact ⟨_, e1, e2 f, e3 a, e4 n, e5 wh⟩
end every_world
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
#print axioms BalancedStart.pair_nothing
#print axioms BalancedStart.whole_answer
#print axioms BalancedStart.idle_same
#print axioms BalancedStart.whole_answer_idle
#print axioms BalancedStart.piece_ignored
#print axioms BalancedStart.alike_nothing
#print axioms BalancedStart.Pairs.nothing
#print axioms BalancedStart.piece_goes_on
#print axioms BalancedStart.every_world_adds_nothing
#print axioms BalancedStart.piece_ignored_every_world
