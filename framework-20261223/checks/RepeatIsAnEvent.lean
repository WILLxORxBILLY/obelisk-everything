/-! # The same comparison made again: one more event, no new thing

Agent-written, Dec 28, 2026 (Maldacena session). Lean 4.15.0 core only. An attack on CHAIN step 85.

A run is its trace, newest act first (F20). From the trace alone two lists can be read:
`events`, one entry for every act, and `things`, each construction once (decision 2: "an item is a derivation"; F13, F14).
So whoever has the trace has both, and no bit is needed to say which one is real. What differs is what a count of each depends on. -/
namespace RepeatIsAnEvent
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
deriving DecidableEq
abbrev Act := Item × Item
/-- a trace: which ordered pairs were compared, newest first -/
abbrev Trace := List Act
def make (p : Act) : Item := .made p.1 p.2
def events (first : List Item) : Trace → List Item
  | [] => first
  | p :: h => make p :: events first h
def things (first : List Item) : Trace → List Item
  | [] => first
  | p :: h => if make p ∈ things first h then things first h else make p :: things first h

theorem mem_events (first : List Item) (m : Item) : ∀ h, m ∈ events first h ↔ m ∈ first ∨ ∃ p, p ∈ h ∧ make p = m
  | [] => by simp [events]
  | p :: h => by
    simp only [events, List.mem_cons, mem_events first m h]
    constructor
    · rintro (e | e | ⟨q, hq, e⟩)
      · exact Or.inr ⟨p, Or.inl rfl, e.symm⟩
      · exact Or.inl e
      · exact Or.inr ⟨q, Or.inr hq, e⟩
    · rintro (e | ⟨q, rfl | hq, e⟩)
      · exact Or.inr (Or.inl e)
      · exact Or.inl e.symm
      · exact Or.inr (Or.inr ⟨q, hq, e⟩)
/-- **1. Both lists hold the same constructions,** so every question about what is present has one answer (step 85's
"what does not depend on the bit") -/
theorem same_present (first : List Item) (m : Item) : ∀ h, m ∈ things first h ↔ m ∈ events first h
  | [] => Iff.rfl
  | p :: h => by
    unfold things events; split
    · next k => rw [same_present first m h, List.mem_cons]
                exact ⟨Or.inr, fun e => e.elim (fun e => e ▸ (same_present first (make p) h).1 k) id⟩
    · rw [List.mem_cons, List.mem_cons, same_present first m h]
theorem things_nodup (first : List Item) (nd : first.Nodup) : ∀ h, (things first h).Nodup
  | [] => nd
  | p :: h => by
    unfold things; split
    · exact things_nodup first nd h
    · next k => exact List.nodup_cons.2 ⟨k, things_nodup first nd h⟩

/-- **2. Make a comparison again: the things do not change, and there is one more event.** -/
theorem again (first : List Item) (h : Trace) (p : Act) (hp : p ∈ h) :
    things first (p :: h) = things first h ∧ (events first (p :: h)).length = (events first h).length + 1 := by
  constructor
  · have k : make p ∈ things first h := (same_present first _ h).2 ((mem_events first _ h).2 (Or.inr ⟨p, hp, rfl⟩))
    show (if make p ∈ things first h then _ else _) = _
    rw [if_pos k]
  · rfl

theorem count_nodup : ∀ (l : List Item), l.Nodup → ∀ a, List.count a l = if a ∈ l then 1 else 0
  | [], _, a => by simp
  | b :: l, nd, a => by
    have h := List.nodup_cons.1 nd
    by_cases e : a = b
    · subst e; rw [List.count_cons_self, List.count_eq_zero_of_not_mem h.1]; simp
    · rw [List.count_cons_of_ne e, count_nodup l h.2 a]; simp [e]
/-- **3. A count of things depends only on which comparisons were made,** not on the order and not on how often. -/
theorem order_and_repeats_do_not_matter (first : List Item) (nd : first.Nodup) (h h' : Trace) (same : ∀ p, p ∈ h ↔ p ∈ h')
    (P : Item → Bool) : (things first h).countP P = (things first h').countP P := by
  have mem : ∀ a, a ∈ things first h ↔ a ∈ things first h' := fun a => by
    rw [same_present, same_present, mem_events, mem_events]
    exact or_congr Iff.rfl (exists_congr fun p => and_congr (same p) Iff.rfl)
  have p : (things first h).Perm (things first h') := List.perm_iff_count.2 fun a => by
    rw [count_nodup _ (things_nodup first nd h), count_nodup _ (things_nodup first nd h')]; simp only [mem a]
  exact p.countP_eq P

/-! ## What the law says about how often -/
variable {V : Type} (mean : Item → V) (B : V → V → Bool)
/-- a run of the law "a comparison that comes out other may be made": the two are present, and they are other. It reads
the present state only (decision 4) and favors no pair (decision 3). -/
def Runs (first : List Item) : Trace → Prop
  | [] => True
  | p :: h => Runs first h ∧ p.1 ∈ events first h ∧ p.2 ∈ events first h ∧ B (mean p.1) (mean p.2) = true
theorem was_allowed (first : List Item) (p : Act) : ∀ h, Runs mean B first h → p ∈ h →
    p.1 ∈ events first h ∧ p.2 ∈ events first h ∧ B (mean p.1) (mean p.2) = true
  | [], _, hp => by cases hp
  | q :: h, r, hp => by
    rcases List.mem_cons.1 hp with rfl | hp
    · exact ⟨List.mem_cons_of_mem _ r.2.1, List.mem_cons_of_mem _ r.2.2.1, r.2.2.2⟩
    · have k := was_allowed first p h r.1 hp
      exact ⟨List.mem_cons_of_mem _ k.1, List.mem_cons_of_mem _ k.2.1, k.2.2⟩
/-- **4. The law never forbids a repeat, and never says how many.** After any run, any comparison already made may be made
`n` more times: the same things, and `n` more events, for every `n`. So a count of events is not fixed by the law and by
which comparisons were made. It needs something more: how often. -/
theorem law_leaves_how_often_open (first : List Item) (h : Trace) (r : Runs mean B first h) (p : Act) (hp : p ∈ h) (n : Nat) :
    Runs mean B first (List.replicate n p ++ h) ∧ things first (List.replicate n p ++ h) = things first h ∧
    (events first (List.replicate n p ++ h)).length = (events first h).length + n := by
  induction n with
  | zero => exact ⟨r, rfl, rfl⟩
  | succ n ih =>
    have hp' : p ∈ List.replicate n p ++ h := List.mem_append.2 (Or.inr hp)
    have a := again first _ p hp'
    refine ⟨⟨ih.1, was_allowed mean B first p _ ih.1 hp'⟩, a.1.trans ih.2.1, ?_⟩
    have b := a.2; rw [ih.2.2] at b; exact b

/-! ## One x and one y -/
def x : Item := .start 0
def y : Item := .start 1
/-- meanings: x = 1, y = 2, x + y = 3 -/
def mean1 : Item → Nat | .start 0 => 1 | .start _ => 2 | .made u v => Nat.xor (mean1 u) (mean1 v)
def B1 (a b : Nat) : Bool := a != b && a != 0 && b != 0
def counts (l : List Item) : Nat × Nat × Nat := (l.countP (mean1 · == 1), l.countP (mean1 · == 2), l.countP (mean1 · == 3))
/-- **5. Two deep, step 58's numbers need no rounds.** The ten comparisons that can be made among x, y, [x, y] and [y, x]
give (5, 5, 2) things, in whatever order they are made and however often. -/
def ten : Trace := [(x, y), (y, x), (x, .made x y), (.made x y, x), (x, .made y x), (.made y x, x), (y, .made x y), (.made x y, y), (y, .made y x), (.made y x, y)]
theorem two_deep (h : Trace) (same : ∀ p, p ∈ h ↔ p ∈ ten) : counts (things [x, y] h) = (5, 5, 2) := by
  have k := order_and_repeats_do_not_matter [x, y] (by decide) h ten same
  unfold counts; rw [k, k, k]; decide
/-- a run in rounds that makes every present pair again makes [x, y] and [y, x] twice: 14 events, (5, 5, 4), and the same things -/
def in_rounds : Trace := ten ++ [(x, y), (y, x)]
theorem rounds : counts (events [x, y] in_rounds) = (5, 5, 4) ∧ counts (things [x, y] in_rounds) = (5, 5, 2) := by decide
/-- **6. Counted by events, any share can come out,** from the same one comparison made again and again: one x, one y, and any
number of events that mean x + y, while there is one thing that means x + y. -/
theorem any_number (n : Nat) : let h := List.replicate n (x, y) ++ [(x, y)]
    Runs mean1 B1 [x, y] h ∧ counts (things [x, y] h) = (1, 1, 1) ∧ (events [x, y] h).length = 3 + n := by
  have k := law_leaves_how_often_open mean1 B1 [x, y] [(x, y)] ⟨trivial, by decide, by decide, by decide⟩ (x, y) (by decide) n
  exact ⟨k.1, by rw [k.2.1]; decide, k.2.2⟩
end RepeatIsAnEvent
#print axioms RepeatIsAnEvent.same_present
#print axioms RepeatIsAnEvent.again
#print axioms RepeatIsAnEvent.order_and_repeats_do_not_matter
#print axioms RepeatIsAnEvent.law_leaves_how_often_open
#print axioms RepeatIsAnEvent.two_deep
#print axioms RepeatIsAnEvent.rounds
#print axioms RepeatIsAnEvent.any_number
