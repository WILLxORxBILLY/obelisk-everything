/-! # The same pair performed twice: one item or two? Lean 4.15.0, core only.
Agent-written, Dec 28, 2026. An attack on CHAIN step 85, asked for by the session that wrote it.
F11, line 31: "Canonical identity of shared nodes is by name, not by structural equality, unless the spec chooses hash-consing". So whether a
second [u, v] is the same item is one bit. Below, `once = true` means same construction, same item. `once = false` means each performance has its
own name. Every theorem says what does, or does not, depend on that bit. -/
namespace OnceOrAgain
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
deriving DecidableEq
structure State where
  record : List Item
  trace : List (Item × Item)
/-- one act on the ordered pair p. The trace gets an entry either way (F20). -/
def act (once : Bool) (s : State) (p : Item × Item) : State :=
  ⟨if once && decide (Item.made p.1 p.2 ∈ s.record) then s.record else s.record ++ [Item.made p.1 p.2], s.trace ++ [p]⟩
def run (once : Bool) (s : State) (l : List (Item × Item)) : State := l.foldl (act once) s
theorem act_mem (once : Bool) (s : State) (p : Item × Item) (i : Item) :
    i ∈ (act once s p).record ↔ i ∈ s.record ∨ i = Item.made p.1 p.2 := by
  unfold act
  by_cases h : (once && decide (Item.made p.1 p.2 ∈ s.record)) = true
  · simp only [h, if_true]
    have k : Item.made p.1 p.2 ∈ s.record := by simp at h; exact h.2
    exact ⟨Or.inl, fun o => o.elim id fun e => e ▸ k⟩
  · simp only [h]; simp
/-- **1. The two readings hold the same constructions and the same trace, after any acts at all.** So no question about which constructions, or
which meanings, are present can tell them apart. Only how many times one is there can. -/
theorem same_constructions (l : List (Item × Item)) : ∀ s t : State, (∀ i, i ∈ s.record ↔ i ∈ t.record) → s.trace = t.trace →
    (∀ i, i ∈ (run true s l).record ↔ i ∈ (run false t l).record) ∧ (run true s l).trace = (run false t l).trace := by
  induction l with
  | nil => intro s t h k; exact ⟨h, k⟩
  | cons p l ih =>
    intro s t h k
    refine ih (act true s p) (act false t p) (fun i => ?_) (by simp [act, k])
    rw [act_mem, act_mem, h i]
/-- **2. The bit is what decides a repeat:** one item, or one more -/
theorem the_bit (s : State) (u v : Item) (h : Item.made u v ∈ s.record) :
    (act true s (u, v)).record.length = s.record.length ∧ (act false s (u, v)).record.length = s.record.length + 1 := by
  simp [act, h]

/-! ## One pair, from one x and one y, every positive ordered pair in every round -/
def mean : Item → Nat
  | .start 0 => 1
  | .start _ => 2
  | .made u v => Nat.xor (mean u) (mean v)
def B (a b : Nat) : Bool := a != b && a != 0 && b != 0
def pairs (R : List Item) : List (Item × Item) := R.flatMap fun u => (R.filter fun v => B (mean u) (mean v)).map fun v => (u, v)
def round (once : Bool) (s : State) : State := run once s (pairs s.record)
def begin : State := ⟨[.start 0, .start 1], []⟩
def count (s : State) (m : Nat) : Nat := (s.record.filter fun d => mean d == m).length
def counts (s : State) : Nat × Nat × Nat := (count s 1, count s 2, count s 3)
/-- **3. Two rounds:** the same 12 acts, two of them repeats. With the two start items that is 12 items under one reading and 14 under the other. -/
theorem two_rounds : counts (round true (round true begin)) = (5, 5, 2) ∧ counts (round false (round false begin)) = (5, 5, 4) ∧
    (round true (round true begin)).trace.length = 12 ∧ (round false (round false begin)).trace.length = 12 := by decide
/-- the counts when each performance is its own item: a of x, the same of y, c of x + y. (That the rounds above give these counts is checked for
three rounds, by the `#eval` at the end, not proved for all.) -/
def next (w : Nat × Nat) : Nat × Nat := (w.1 + 2 * (w.1 * w.2), w.2 + 2 * (w.1 * w.1))
def after : Nat → Nat × Nat
  | 0 => (1, 0)
  | n + 1 => next (after n)
/-- **4. The lead of x + y still flips in every round.** So step 58's "never settles" does not need the bit. Its numbers do. -/
theorem still_flips (a c : Nat) (h : 1 ≤ a) :
    (c < a → (next (a, c)).1 < (next (a, c)).2) ∧ (a < c → (next (a, c)).2 < (next (a, c)).1) := by
  constructor
  · intro k
    obtain ⟨d, rfl⟩ : ∃ d, a = c + d + 1 := ⟨a - c - 1, by omega⟩
    show c + d + 1 + 2 * ((c + d + 1) * c) < c + 2 * ((c + d + 1) * (c + d + 1))
    have e : (c + d + 1) * (c + d + 1) = (c + d + 1) * c + (c + d + 1) * (d + 1) := by rw [← Nat.mul_add]; rfl
    have g : d + 1 ≤ (c + d + 1) * (d + 1) := Nat.le_mul_of_pos_left _ h
    omega
  · intro k
    obtain ⟨d, rfl⟩ : ∃ d, c = a + d + 1 := ⟨c - a - 1, by omega⟩
    show a + d + 1 + 2 * (a * a) < a + 2 * (a * (a + d + 1))
    have e : a * (a + d + 1) = a * a + a * (d + 1) := by rw [← Nat.mul_add]; rfl
    have g : d + 1 ≤ a * (d + 1) := Nat.le_mul_of_pos_left _ h
    omega
theorem never_level : ∀ n, 1 ≤ (after n).1 ∧ ((after n).2 < (after n).1 ∧ (after (n + 1)).1 < (after (n + 1)).2 ∨
    (after n).1 < (after n).2 ∧ (after (n + 1)).2 < (after (n + 1)).1) := by
  intro n
  induction n with
  | zero => decide
  | succ n ih =>
    have p : 1 ≤ (after (n + 1)).1 := Nat.le_trans ih.1 (Nat.le_add_right _ _)
    refine ⟨p, ?_⟩
    rcases ih.2 with ⟨_, h⟩ | ⟨_, h⟩
    · exact Or.inr ⟨h, (still_flips _ _ p).2 h⟩
    · exact Or.inl ⟨h, (still_flips _ _ p).1 h⟩
#eval ([0, 1, 2, 3].map fun n => (counts (n.repeat (round false) begin), after n))
end OnceOrAgain
#print axioms OnceOrAgain.same_constructions
#print axioms OnceOrAgain.the_bit
#print axioms OnceOrAgain.two_rounds
#print axioms OnceOrAgain.still_flips
#print axioms OnceOrAgain.never_level
