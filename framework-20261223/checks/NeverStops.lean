import Mathlib
/-! # A rule that treats everyone alike never stops, unless the order of acts decides what there is

Agent-written, Dec 28, 2026 (Maldacena session). Lean 4.15.0, Mathlib v4.15.0. Steps 79, 81 and 93.

One pair: one x and one y at the start. A thing is how it was built (decision 2). Meanings are 0 = x, 1 = y, 2 = x + y, and two
different meanings m, n have the third one, -(m + n), as their sum. A law reads three numbers for an ordered pair (u, v) that is other:
how many things mean what u means, what v means, and what u + v means (step 81: a law that singles out nothing reads only counts).
Nothing else is asked of the law: it may refuse for a while and allow again later.

Two premises. The law allows the start (decision 1). And nothing that some run makes is ever shut out by which act went first
(`NoneShutOut`). The second is adopted, not derived: it is step 90's demand that what there is should not depend on a choice nobody
supplied. Without it `noCopy` is a counterexample: after [x, y] it never makes [y, x].
1. `ceiling_never_stops`: no run ever stops.
2. `no_meaning_left_behind`: things of each of the three meanings are made without end.
3. `nothing_is_withheld`: if u and v are made in some run and are other, so is [u, v]. The law may treat (u, v) and (v, u) differently.
4. `everything_is_made`: everything that can be built is made, as under "make every comparison".
5. `chains_law_qualifies`: that law meets the premises, so the theorems are about something.
The idea: a law on counts can not tell y from x + y. So a run has a mirror in which they trade places. Both runs begin with the same
start and the same first act, x with y; at that record there is one thing of each meaning. From there the mirror does with (x, x + y)
what the run does with (x, y). The two records are not the same: x with y was compared and x with x + y was not. That one difference is
what a law that stops, or withholds, would have to know. -/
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
#print axioms NeverStops.never_stops
#print axioms NeverStops.no_meaning_left_behind
#print axioms NeverStops.ceiling_never_stops
#print axioms NeverStops.nothing_is_withheld
#print axioms NeverStops.everything_is_made
#print axioms NeverStops.chains_law_qualifies
