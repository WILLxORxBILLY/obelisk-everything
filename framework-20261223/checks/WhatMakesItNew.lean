/-! # What makes an entry a new thing

Agent-written, Dec 28, 2026 (Maldacena session). Lean 4.15.0 core only. No decision is assumed.

A list of entries, and some readings of an entry that are kept. Judgments are the register's: F15 (`covers`) and F16 (`force`),
over every query that D7's grammar builds from the readings. Results:
1. An entry adds nothing to any judgment exactly when something already there gives the same answer to every kept reading.
2. So a comparison made again adds nothing, whatever is kept about what a thing is: comparisons, sign or construction.
   Only a reading of *when* it was made can tell it apart.
3. F21: two histories are one state when no future tells them apart. A repeat never changes the state. -/
namespace WhatMakesItNew
/-- D7's grammar over the kept readings -/
inductive Query (ι : Type) | leaf (i : ι) | one | other (p q : Query ι) | change (p q : Query ι)
def eval {ι E : Type} (read : ι → E → Bool) : Query ι → E → Bool
  | .leaf i, e => read i e
  | .one, _ => true
  | .other p q, e => xor (eval read p e) (eval read q e)
  | .change p q, e => eval read p e && eval read q e
def Covers {ι E : Type} (read : ι → E → Bool) (R : List E) (K : List (Query ι)) (q : Query ι) : Prop :=
  ∀ u, u ∈ R → ∀ v, v ∈ R → (∀ k, k ∈ K → eval read k u = eval read k v) → eval read q u = eval read q v
/-- which answers occur at the kept values: this is all that `force` reports (forced 0, forced 1, free, infeasible) -/
def Occurs {ι E : Type} (read : ι → E → Bool) (R : List E) (K : List (Query ι × Bool)) (q : Query ι) (b : Bool) : Prop :=
  ∃ u, u ∈ R ∧ (∀ k, k ∈ K → eval read k.1 u = k.2) ∧ eval read q u = b
def SameAnswers {ι E : Type} (read : ι → E → Bool) (R R' : List E) : Prop :=
  (∀ K q, Covers read R K q ↔ Covers read R' K q) ∧ (∀ K q b, Occurs read R K q b ↔ Occurs read R' K q b)
/-- nothing kept tells the two apart (`.obl`'s `perp` calls such a pair hidden twins) -/
def Twins {ι E : Type} (read : ι → E → Bool) (e e' : E) : Prop := ∀ i, read i e = read i e'
theorem eval_twins {ι E : Type} (read : ι → E → Bool) {e e' : E} (t : Twins read e e') : ∀ q, eval read q e = eval read q e'
  | .leaf i => t i
  | .one => rfl
  | .other p q => by simp only [eval, eval_twins read t p, eval_twins read t q]
  | .change p q => by simp only [eval, eval_twins read t p, eval_twins read t q]
theorem twin_adds_nothing {ι E : Type} (read : ι → E → Bool) (R : List E) (e e' : E) (he : e' ∈ R) (t : Twins read e e') :
    SameAnswers read (e :: R) R := by
  have back : ∀ u, u ∈ e :: R → ∃ u', u' ∈ R ∧ ∀ q, eval read q u = eval read q u' := fun u hu => by
    rcases List.mem_cons.1 hu with rfl | hu
    · exact ⟨e', he, eval_twins read t⟩
    · exact ⟨u, hu, fun _ => rfl⟩
  constructor
  · intro K q; constructor
    · intro c u hu v hv k; exact c u (List.mem_cons_of_mem _ hu) v (List.mem_cons_of_mem _ hv) k
    · intro c u hu v hv k
      obtain ⟨u', hu', eu⟩ := back u hu; obtain ⟨v', hv', ev⟩ := back v hv
      rw [eu q, ev q]; exact c u' hu' v' hv' fun s hs => by rw [← eu s, ← ev s]; exact k s hs
  · intro K q b; constructor
    · rintro ⟨u, hu, k, a⟩; obtain ⟨u', hu', eu⟩ := back u hu
      exact ⟨u', hu', fun s hs => by rw [← eu]; exact k s hs, by rw [← eu]; exact a⟩
    · rintro ⟨u, hu, k, a⟩; exact ⟨u, List.mem_cons_of_mem _ hu, k, a⟩
/-- **1. The exact test for "new".** With finitely many kept readings: an entry changes no judgment exactly when it has a twin
among what is already there. -/
theorem adds_nothing_iff_twin {ι E : Type} (read : ι → E → Bool) (all : List ι) (every : ∀ i, i ∈ all) (R : List E) (e : E) :
    SameAnswers read (e :: R) R ↔ ∃ e', e' ∈ R ∧ Twins read e e' := by
  constructor
  · intro h
    have a : Occurs read (e :: R) (all.map fun i => (.leaf i, read i e)) .one true :=
      ⟨e, List.mem_cons_self _ _, fun k hk => by obtain ⟨i, _, rfl⟩ := List.mem_map.1 hk; rfl, rfl⟩
    obtain ⟨e', he, k, _⟩ := (h.2 _ _ _).1 a
    exact ⟨e', he, fun i => (k _ (List.mem_map.2 ⟨i, every i, rfl⟩)).symm⟩
  · rintro ⟨e', he, t⟩; exact twin_adds_nothing read R e e' he t

/-! ## Things, and when they were made -/
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
deriving DecidableEq
/-- an entry of the history: what was made, and when -/
abbrev Entry := Item × Nat
/-- **2. Made again, it has a twin, unless a reading of *when* is kept.** `read` may use anything about what the thing is:
its comparisons, its sign, how it was built. -/
theorem again_is_not_new {ι : Type} (read : ι → Entry → Bool) (no_when : ∀ i c t t', read i (c, t) = read i (c, t'))
    (R : List Entry) (c : Item) (t t' : Nat) (before : (c, t) ∈ R) : SameAnswers read ((c, t') :: R) R :=
  twin_adds_nothing read R _ _ before fun i => no_when i c t' t
/-- so if it does count as new, something kept reads when -/
theorem new_needs_when {ι : Type} (read : ι → Entry → Bool) (R : List Entry) (c : Item) (t t' : Nat) (before : (c, t) ∈ R)
    (new : ¬ SameAnswers read ((c, t') :: R) R) : ∃ i, read i (c, t') ≠ read i (c, t) :=
  Classical.byContradiction fun h => new (twin_adds_nothing read R _ _ before fun i =>
    Classical.byContradiction fun k => h ⟨i, k⟩)

/-! ## F21: the state is what some future can still tell -/
abbrev Act := Item × Item
def make (p : Act) : Item := .made p.1 p.2
/-- everything present after a history, newest act first, repeats listed again -/
def present (first : List Item) (h : List Act) : List Item := h.map make ++ first
theorem same_of_members {ι E : Type} (read : ι → E → Bool) (R R' : List E) (m : ∀ e, e ∈ R ↔ e ∈ R') : SameAnswers read R R' :=
  ⟨fun _ _ => ⟨fun c u hu v hv => c u ((m u).2 hu) v ((m v).2 hv), fun c u hu v hv => c u ((m u).1 hu) v ((m v).1 hv)⟩,
   fun _ _ _ => ⟨fun ⟨u, hu, r⟩ => ⟨u, (m u).1 hu, r⟩, fun ⟨u, hu, r⟩ => ⟨u, (m u).2 hu, r⟩⟩⟩
/-- h ~ h': the same answers after every continuation (F21, F22) -/
def SameState {ι : Type} (read : ι → Item → Bool) (first : List Item) (h h' : List Act) : Prop :=
  ∀ t, SameAnswers read (present first (t ++ h)) (present first (t ++ h'))
/-- **3. A repeat never changes the state,** whatever is read of a thing, now or after any future. -/
theorem repeat_never_changes_the_state {ι : Type} (read : ι → Item → Bool) (first : List Item) (h : List Act) (p : Act)
    (hp : p ∈ h) : SameState read first (p :: h) h := fun t => by
  refine same_of_members read _ _ fun e => ?_
  simp only [present, List.mem_append, List.mem_map, List.mem_cons]
  constructor
  · rintro (⟨q, hq | rfl | hq, e⟩ | hf)
    · exact Or.inl ⟨q, Or.inl hq, e⟩
    · exact Or.inl ⟨_, Or.inr hp, e⟩
    · exact Or.inl ⟨q, Or.inr hq, e⟩
    · exact Or.inr hf
  · rintro (⟨q, hq | hq, e⟩ | hf)
    · exact Or.inl ⟨q, Or.inl hq, e⟩
    · exact Or.inl ⟨q, Or.inr (Or.inr hq), e⟩
    · exact Or.inr hf
/-- reading how a thing was built: one yes-or-no reading for each construction -/
def built (c : Item) (e : Item) : Bool := decide (e = c)
/-- **4. With construction kept, an act changes the state exactly when what it makes is not there yet.** -/
theorem act_changes_the_state_iff (first : List Item) (h : List Act) (p : Act) :
    SameState built first (p :: h) h ↔ make p ∈ present first h := by
  constructor
  · intro s
    have a : Occurs built (present first (p :: h)) [] (.leaf (make p)) true := ⟨make p, by simp [present], by simp, by simp [eval, built]⟩
    obtain ⟨u, hu, _, e⟩ := ((s []).2 _ _ _).1 a
    have e' : u = make p := by simpa [eval, built] using e
    exact e' ▸ hu
  · intro m t
    refine same_of_members built _ _ fun e => ?_
    have m' : make p ∈ present first (t ++ h) := by
      simp only [present, List.map_append, List.append_assoc] at m ⊢; exact List.mem_append.2 (Or.inr m)
    have x : present first (t ++ p :: h) = t.map make ++ make p :: present first h := by simp [present]
    have y : present first (t ++ h) = t.map make ++ present first h := by simp [present]
    rw [y] at m'; rw [x, y]; simp only [List.mem_append, List.mem_cons] at m' ⊢
    constructor
    · rintro (k | rfl | k)
      · exact Or.inl k
      · exact m'
      · exact Or.inr k
    · rintro (k | k)
      · exact Or.inl k
      · exact Or.inr (Or.inr k)

/-! ## "A correction creates a new accountable occurrence" (invariant 14) -/
/-- **5. A correction is not a repeat.** Turn x by a, then turn the result by a again: the meaning is that of x, the
construction is not. So it is a new thing by the test above, the first time it is made. -/
theorem correction_is_another_construction (x a : Item) : Item.made (.made x a) a ≠ x := fun h => by
  have := congrArg sizeOf h; simp at this; omega
theorem correction_changes_the_state (first : List Item) (h : List Act) (x a : Item)
    (not_yet : Item.made (.made x a) a ∉ present first h) : ¬ SameState built first ((.made x a, a) :: h) h :=
  fun s => not_yet ((act_changes_the_state_iff first h _).1 s)
end WhatMakesItNew
#print axioms WhatMakesItNew.adds_nothing_iff_twin
#print axioms WhatMakesItNew.again_is_not_new
#print axioms WhatMakesItNew.new_needs_when
#print axioms WhatMakesItNew.repeat_never_changes_the_state
#print axioms WhatMakesItNew.act_changes_the_state_iff
#print axioms WhatMakesItNew.correction_is_another_construction
#print axioms WhatMakesItNew.correction_changes_the_state
