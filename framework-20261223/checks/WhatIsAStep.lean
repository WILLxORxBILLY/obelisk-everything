/-! # What counts as a step

Agent-written, Dec 28, 2026 (Maldacena session). Lean 4.15.0 core only.

Step 26e says that a turn done twice is the same as nothing. Step 89 says that it makes a new thing. Both use F21. They differ in what
may be read of a thing. Here a *view* is any set of yes-or-no readings of a thing, and a comparison is a *step* when it changes the
state (F21, F22: some judgment comes out different, now or later). Results:
1. For any view, finite or not: a comparison is no step exactly when what it makes has a twin among what is there.
2. Read comparisons only, one x and one y: exactly one step ever happens.
3. Read any `k` things: at most 2^k steps ever happen, for any start and any run.
4. Every comparison made for the first time is a step exactly when the view tells every two constructions apart. That is what
   decision 2 says a thing is ("an item is a derivation"). -/
namespace WhatIsAStep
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
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
deriving DecidableEq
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

theorem same_symm {ι E : Type} (read : ι → E → Bool) {R R' : List E} (h : SameAnswers read R R') : SameAnswers read R' R :=
  ⟨fun K q => (h.1 K q).symm, fun K q b => (h.2 K q b).symm⟩
theorem same_trans {ι E : Type} (read : ι → E → Bool) {R R' R'' : List E} (h : SameAnswers read R R') (h' : SameAnswers read R' R'') : SameAnswers read R R'' :=
  ⟨fun K q => (h.1 K q).trans (h'.1 K q), fun K q b => (h.2 K q b).trans (h'.2 K q b)⟩
/-- a list is finite, so finitely many readings are enough to tell `e` from all in it that can be told from it -/
theorem pins {ι E : Type} (read : ι → E → Bool) (e : E) : ∀ R : List E, ∃ K : List (Query ι × Bool), (∀ k, k ∈ K → eval read k.1 e = k.2) ∧
    ∀ u, u ∈ R → (∀ k, k ∈ K → eval read k.1 u = k.2) → Twins read e u
  | [] => ⟨[], by simp, by simp⟩
  | r :: R => by
    obtain ⟨K, k1, k2⟩ := pins read e R
    by_cases t : Twins read e r
    · exact ⟨K, k1, fun u hu h => (List.mem_cons.1 hu).elim (fun e' => e' ▸ t) fun hu => k2 u hu h⟩
    · obtain ⟨i, hi⟩ := Classical.not_forall.1 t
      refine ⟨(.leaf i, read i e) :: K, ?_, ?_⟩
      · intro k hk; rcases List.mem_cons.1 hk with rfl | hk
        · rfl
        · exact k1 k hk
      · intro u hu h; rcases List.mem_cons.1 hu with rfl | hu
        · exact absurd (h _ (List.mem_cons_self _ _)).symm hi
        · exact k2 u hu fun k hk => h k (List.mem_cons_of_mem _ hk)
/-- the exact test of step 89, now for any view, finite or not -/
theorem adds_nothing_iff_twin {ι E : Type} (read : ι → E → Bool) (R : List E) (e : E) :
    SameAnswers read (e :: R) R ↔ ∃ e', e' ∈ R ∧ Twins read e e' := by
  constructor
  · intro h; obtain ⟨K, k1, k2⟩ := pins read e R
    obtain ⟨u, hu, k, _⟩ := (h.2 K .one true).1 ⟨e, List.mem_cons_self _ _, k1, rfl⟩
    exact ⟨u, hu, k2 u hu k⟩
  · rintro ⟨e', he, t⟩; exact twin_adds_nothing read R e e' he t

/-- a comparison is a step when it changes the state -/
def Step {ι : Type} (read : ι → Item → Bool) (first : List Item) (h : List Act) (p : Act) : Prop := ¬ SameState read first (p :: h) h
/-- **1. No step exactly when what is made has a twin there.** Any view, any start, any history, all futures. -/
theorem no_step_iff_twin {ι : Type} (read : ι → Item → Bool) (first : List Item) (h : List Act) (p : Act) :
    SameState read first (p :: h) h ↔ ∃ e, e ∈ present first h ∧ Twins read (make p) e := by
  constructor
  · intro s; exact (adds_nothing_iff_twin read (present first h) (make p)).1 (s [])
  · rintro ⟨e, he, t⟩ w
    have m : e ∈ present first (w ++ h) := by
      simp only [present, List.map_append, List.append_assoc] at he ⊢; exact List.mem_append.2 (Or.inr he)
    refine same_trans read (same_of_members read _ (make p :: present first (w ++ h)) fun a => ?_) (twin_adds_nothing read _ _ e m t)
    simp only [present, List.map_append, List.map_cons, List.mem_append, List.mem_cons]
    constructor
    · rintro ((k | rfl | k) | k)
      · exact Or.inr (Or.inl (Or.inl k))
      · exact Or.inl rfl
      · exact Or.inr (Or.inl (Or.inr k))
      · exact Or.inr (Or.inr k)
    · rintro (rfl | (k | k) | k)
      · exact Or.inl (Or.inr (Or.inl rfl))
      · exact Or.inl (Or.inl k)
      · exact Or.inl (Or.inr (Or.inr k))
      · exact Or.inr k

/-! ## Lawful histories: only present things that are other are compared -/
variable {V : Type} (mean : Item → V) (B : V → V → Bool)
def Lawful (first : List Item) : List Act → Prop
  | [] => True
  | p :: h => Lawful first h ∧ p.1 ∈ present first h ∧ p.2 ∈ present first h ∧ B (mean p.1) (mean p.2) = true

/-! ## 2. Comparisons only -/
def x : Item := .start 0
def y : Item := .start 1
/-- x = 1, y = 2, x + y = 3, nothing = 0 -/
def mean1 : Item → Nat | .start 0 => 1 | .start _ => 2 | .made u v => Nat.xor (mean1 u) (mean1 v)
def B1 (a b : Nat) : Bool := a != b && a != 0 && b != 0
/-- all that a comparison can say: is it other to the anchor of meaning `a`? (F3) -/
def compares (a : Fin 4) (e : Item) : Bool := B1 a.val (mean1 e)
theorem three : ∀ h, Lawful mean1 B1 [x, y] h → ∀ e, e ∈ present [x, y] h → mean1 e = 1 ∨ mean1 e = 2 ∨ mean1 e = 3
  | [], _, e, he => by
    simp only [present, List.map_nil, List.nil_append, List.mem_cons, List.mem_nil_iff, or_false] at he
    rcases he with rfl | rfl <;> decide
  | p :: h, l, e, he => by
    simp only [present, List.map_cons, List.cons_append, List.mem_cons] at he
    rcases he with rfl | he
    · have a := three h l.1 _ l.2.1; have b := three h l.1 _ l.2.2.1; have c := l.2.2.2
      show Nat.xor (mean1 p.1) (mean1 p.2) = 1 ∨ Nat.xor (mean1 p.1) (mean1 p.2) = 2 ∨ Nat.xor (mean1 p.1) (mean1 p.2) = 3
      rcases a with a | a | a <;> rcases b with b | b | b <;> rw [a, b] at c ⊢ <;> revert c <;> decide
    · exact three h l.1 e he
theorem all_there : ∀ h, Lawful mean1 B1 [x, y] h → h ≠ [] → ∃ e, e ∈ present [x, y] h ∧ mean1 e = 3
  | [], _, n => absurd rfl n
  | [p], l, _ => by
    refine ⟨make p, by simp [present], ?_⟩
    have a := l.2.1; have b := l.2.2.1; have c := l.2.2.2
    simp only [present, List.map_nil, List.nil_append, List.mem_cons, List.mem_nil_iff, or_false] at a b
    show Nat.xor (mean1 p.1) (mean1 p.2) = 3
    rcases a with a | a <;> rcases b with b | b <;> rw [a, b] at c ⊢ <;> revert c <;> decide
  | p :: q :: h, l, _ => by
    obtain ⟨e, he, m⟩ := all_there (q :: h) l.1 (by simp)
    exact ⟨e, by simp only [present, List.map_cons, List.cons_append, List.mem_cons] at he ⊢; exact Or.inr he, m⟩
/-- **2. By comparisons alone, exactly one step ever happens** from one x and one y: the first comparison. After it, no
comparison changes the state, whichever it is and however long the run. -/
theorem one_step_only (h : List Act) (p : Act) (l : Lawful mean1 B1 [x, y] (p :: h)) : Step compares [x, y] h p ↔ h = [] := by
  unfold Step; rw [no_step_iff_twin]
  constructor
  · intro n; apply Classical.byContradiction; intro ne; apply n
    have x_in : x ∈ present [x, y] h := by simp [present]
    have y_in : y ∈ present [x, y] h := by simp [present]
    obtain ⟨z, hz, mz⟩ := all_there h l.1 ne
    rcases three (p :: h) l (make p) (by simp [present]) with m | m | m
    · exact ⟨x, x_in, fun a => by show B1 _ _ = B1 _ _; rw [m]; rfl⟩
    · exact ⟨y, y_in, fun a => by show B1 _ _ = B1 _ _; rw [m]; rfl⟩
    · exact ⟨z, hz, fun a => by show B1 _ _ = B1 _ _; rw [m, mz]⟩
  · rintro rfl ⟨e, he, t⟩
    obtain ⟨z, hz, mz⟩ := all_there [p] l (by simp)
    have mp : mean1 (make p) = 3 := by
      have a := l.2.1; have b := l.2.2.1; have c := l.2.2.2
      simp only [present, List.map_nil, List.nil_append, List.mem_cons, List.mem_nil_iff, or_false] at a b
      show Nat.xor (mean1 p.1) (mean1 p.2) = 3
      rcases a with a | a <;> rcases b with b | b <;> rw [a, b] at c ⊢ <;> revert c <;> decide
    simp only [present, List.map_nil, List.nil_append, List.mem_cons, List.mem_nil_iff, or_false] at he
    have t3 := t 3; unfold compares at t3; rw [mp] at t3
    rcases he with rfl | rfl <;> revert t3 <;> decide

/-! ## 3. Finitely many readings -/
def vec {ι : Type} (read : ι → Item → Bool) (all : List ι) (e : Item) : List Bool := all.map fun i => read i e
/-- the different answers present -/
def kinds {ι : Type} (read : ι → Item → Bool) (all : List ι) : List Item → List (List Bool)
  | [] => []
  | e :: R => if vec read all e ∈ kinds read all R then kinds read all R else vec read all e :: kinds read all R
theorem kinds_nodup {ι : Type} (read : ι → Item → Bool) (all : List ι) : ∀ R, (kinds read all R).Nodup
  | [] => List.nodup_nil
  | e :: R => by
    unfold kinds; split
    · exact kinds_nodup read all R
    · next k => exact List.nodup_cons.2 ⟨k, kinds_nodup read all R⟩
theorem mem_kinds {ι : Type} (read : ι → Item → Bool) (all : List ι) (w : List Bool) : ∀ R, w ∈ kinds read all R ↔ ∃ e, e ∈ R ∧ vec read all e = w
  | [] => by simp [kinds]
  | e :: R => by
    unfold kinds; split
    · next k =>
      rw [mem_kinds read all w R]; constructor
      · rintro ⟨u, hu, q⟩; exact ⟨u, List.mem_cons_of_mem _ hu, q⟩
      · rintro ⟨u, hu, q⟩; rcases List.mem_cons.1 hu with rfl | hu
        · rw [q] at k; exact (mem_kinds read all w R).1 k
        · exact ⟨u, hu, q⟩
    · rw [List.mem_cons, mem_kinds read all w R]; constructor
      · rintro (q | ⟨u, hu, q⟩)
        · exact ⟨e, List.mem_cons_self _ _, q.symm⟩
        · exact ⟨u, List.mem_cons_of_mem _ hu, q⟩
      · rintro ⟨u, hu, q⟩; rcases List.mem_cons.1 hu with rfl | hu
        · exact Or.inl q.symm
        · exact Or.inr ⟨u, hu, q⟩
/-- there are at most 2^k different lists of k bits -/
theorem few_vectors : ∀ (k : Nat) (l : List (List Bool)), l.Nodup → (∀ w, w ∈ l → w.length = k) → l.length ≤ 2 ^ k
  | 0, l, nd, len => by
    match l, nd, len with
    | [], _, _ => simp
    | [_], _, _ => simp
    | a :: b :: l, nd, len =>
      have ha := List.length_eq_zero.1 (len a (by simp)); have hb := List.length_eq_zero.1 (len b (by simp))
      rw [ha, hb] at nd; simp at nd
  | k + 1, l, nd, len => by
    have part : ∀ c : Bool, (l.filter fun w => w.head? == some c).length ≤ 2 ^ k := fun c => by
      have nd' : ((l.filter fun w => w.head? == some c).map List.tail).Nodup := by
        unfold List.Nodup; rw [List.pairwise_map]
        have q : (l.filter fun w => w.head? == some c).Pairwise (· ≠ ·) := nd.sublist (List.filter_sublist l)
        refine q.imp_of_mem fun {a b} ha hb ne e => ne ?_
        have ha := (List.mem_filter.1 ha).2; have hb := (List.mem_filter.1 hb).2
        match a, b, ha, hb, e with
        | a0 :: a, b0 :: b, ha, hb, e => simp at ha hb e; rw [ha, hb, e]
        | [], _, ha, _, _ => simp at ha
        | _ :: _, [], _, hb, _ => simp at hb
      have := few_vectors k _ nd' fun w hw => by
        obtain ⟨u, hu, rfl⟩ := List.mem_map.1 hw
        rw [List.length_tail, len u (List.mem_filter.1 hu).1]; rfl
      rwa [List.length_map] at this
    have split : l.length = (l.filter fun w => w.head? == some true).length + (l.filter fun w => w.head? == some false).length := by
      have go : ∀ l : List (List Bool), (∀ w, w ∈ l → w.length = k + 1) →
          l.length = (l.filter fun w => w.head? == some true).length + (l.filter fun w => w.head? == some false).length := by
        intro l; induction l with
        | nil => intro _; rfl
        | cons a l ih =>
          intro len; have i := ih fun w hw => len w (List.mem_cons_of_mem _ hw)
          match a, len a (List.mem_cons_self _ _) with
          | true :: a, _ => simp [List.filter_cons]; omega
          | false :: a, _ => simp [List.filter_cons]; omega
      exact go l len
    have a := part true; have b := part false; rw [Nat.pow_succ]; omega
/-- how many steps a history has had, by a view of finitely many readings -/
def steps {ι : Type} (read : ι → Item → Bool) (all : List ι) (first : List Item) : List Act → Nat
  | [] => 0
  | p :: h => steps read all first h + if vec read all (make p) ∈ kinds read all (present first h) then 0 else 1
/-- (what `steps` counts are steps) -/
theorem steps_counts {ι : Type} (read : ι → Item → Bool) (all : List ι) (every : ∀ i, i ∈ all) (first : List Item) (h : List Act) (p : Act) :
    Step read first h p ↔ vec read all (make p) ∉ kinds read all (present first h) := by
  unfold Step; rw [no_step_iff_twin, mem_kinds]
  refine not_congr ⟨?_, ?_⟩
  · rintro ⟨e, he, t⟩; exact ⟨e, he, List.map_congr_left fun i _ => (t i).symm⟩
  · rintro ⟨e, he, q⟩; exact ⟨e, he, fun i => (List.map_inj_left.1 q i (every i)).symm⟩
/-- **3. With `k` readings there are at most 2^k steps,** for any start and however long the run. -/
theorem few_steps {ι : Type} (read : ι → Item → Bool) (all : List ι) (first : List Item) (h : List Act) : steps read all first h ≤ 2 ^ all.length := by
  have e : ∀ h, steps read all first h + (kinds read all first).length = (kinds read all (present first h)).length := by
    intro h; induction h with
    | nil => simp [steps, present]
    | cons p h ih =>
      have q : present first (p :: h) = make p :: present first h := rfl
      rw [q]
      by_cases m : vec read all (make p) ∈ kinds read all (present first h)
      · simp only [steps, kinds, if_pos m]; omega
      · simp only [steps, kinds, if_neg m, List.length_cons]; omega
  have b := few_vectors all.length _ (kinds_nodup read all (present first h)) fun w hw => by
    obtain ⟨u, _, rfl⟩ := (mem_kinds read all w _).1 hw; simp [vec]
  have := e h; omega

/-! ## 4. When is every first-time comparison a step? -/
/-- what a lawful history can make: every act behind it was on a pair that is other -/
def Good (first : List Item) : Item → Prop
  | .start i => .start i ∈ first
  | .made u v => Good first u ∧ Good first v ∧ B (mean u) (mean v) = true
theorem present_good (first : List Item) (hf : ∀ e, e ∈ first → ∃ i, e = .start i) : ∀ h, Lawful mean B first h → ∀ e, e ∈ present first h → Good mean B first e
  | [], _, e, he => by
    simp only [present, List.map_nil, List.nil_append] at he
    obtain ⟨i, rfl⟩ := hf e he; exact he
  | p :: h, l, e, he => by
    simp only [present, List.map_cons, List.cons_append, List.mem_cons] at he
    rcases he with rfl | he
    · exact ⟨present_good first hf h l.1 _ l.2.1, present_good first hf h l.1 _ l.2.2.1, l.2.2.2⟩
    · exact present_good first hf h l.1 e he
/-- the acts behind a thing -/
def build : Item → List Act
  | .start _ => []
  | .made u v => (u, v) :: (build u ++ build v)
def size : Item → Nat
  | .start _ => 1
  | .made u v => size u + size v
theorem size_pos : ∀ c, 0 < size c
  | .start _ => Nat.one_pos
  | .made u v => by have := size_pos u; unfold size; omega
theorem mem_present_append (first : List Item) (h h' : List Act) (e : Item) : e ∈ present first (h ++ h') ↔ e ∈ present first h ∨ e ∈ present first h' := by
  simp only [present, List.map_append, List.mem_append]
  constructor
  · rintro ((k | k) | k)
    · exact Or.inl (Or.inl k)
    · exact Or.inr (Or.inl k)
    · exact Or.inr (Or.inr k)
  · rintro ((k | k) | (k | k))
    · exact Or.inl (Or.inl k)
    · exact Or.inr k
    · exact Or.inl (Or.inr k)
    · exact Or.inr k
theorem lawful_append (first : List Item) : ∀ h h', Lawful mean B first h → Lawful mean B first h' → Lawful mean B first (h ++ h')
  | [], _, _, l' => l'
  | p :: h, h', l, l' => ⟨lawful_append first h h' l.1 l', (mem_present_append first h h' _).2 (Or.inl l.2.1),
      (mem_present_append first h h' _).2 (Or.inl l.2.2.1), l.2.2.2⟩
theorem build_makes (first : List Item) : ∀ c, Good mean B first c → c ∈ present first (build c) ∧ Lawful mean B first (build c)
  | .start i, g => ⟨by simpa [present, build] using g, trivial⟩
  | .made u v, g => by
    have a := build_makes first u g.1; have b := build_makes first v g.2.1
    exact ⟨by simp [present, build, make], lawful_append mean B first _ _ a.2 b.2,
      (mem_present_append first _ _ _).2 (Or.inl a.1), (mem_present_append first _ _ _).2 (Or.inr b.1), g.2.2⟩
/-- nothing behind a thing is bigger than it, and only the thing itself is as big -/
theorem build_small : ∀ c p, p ∈ build c → make p = c ∨ size (make p) < size c
  | .start _, p, hp => by simp [build] at hp
  | .made u v, p, hp => by
    simp only [build, List.mem_cons, List.mem_append] at hp
    have a := size_pos u; have b := size_pos v
    rcases hp with rfl | hp | hp
    · exact Or.inl rfl
    · rcases build_small u p hp with e | e
      · exact Or.inr (by rw [e]; show size u < size u + size v; omega)
      · exact Or.inr (by show _ < size u + size v; omega)
    · rcases build_small v p hp with e | e
      · exact Or.inr (by rw [e]; show size v < size u + size v; omega)
      · exact Or.inr (by show _ < size u + size v; omega)
/-- **4. Every comparison made for the first time is a step, exactly when the view tells every two constructions apart**
(two start things may still look alike: nothing made them). So "a thing is how it was built" (decision 2) says the same as "each new
comparison is a step". Any frame, any start, any view. -/
theorem every_first_time_is_a_step_iff {ι : Type} (read : ι → Item → Bool) (first : List Item) (hf : ∀ e, e ∈ first → ∃ i, e = .start i) :
    (∀ h p, Lawful mean B first (p :: h) → make p ∉ present first h → Step read first h p) ↔
    (∀ c u v, Good mean B first c → Good mean B first (.made u v) → c ≠ .made u v → ¬ Twins read (.made u v) c) := by
  constructor
  · intro every
    -- the bigger of the two can always be made last, with the other already there
    have last : ∀ c u v, Good mean B first c → Good mean B first (.made u v) → c ≠ .made u v → size c ≤ size (.made u v) → ¬ Twins read (.made u v) c := by
      intro c u v gc gd ne le t
      have a := build_makes mean B first c gc; have b := build_makes mean B first u gd.1; have d := build_makes mean B first v gd.2.1
      have l : Lawful mean B first (build c ++ (build u ++ build v)) := lawful_append mean B first _ _ a.2 (lawful_append mean B first _ _ b.2 d.2)
      have hu : u ∈ present first (build c ++ (build u ++ build v)) := (mem_present_append first _ _ _).2 (Or.inr ((mem_present_append first _ _ _).2 (Or.inl b.1)))
      have hv : v ∈ present first (build c ++ (build u ++ build v)) := (mem_present_append first _ _ _).2 (Or.inr ((mem_present_append first _ _ _).2 (Or.inr d.1)))
      have hc : c ∈ present first (build c ++ (build u ++ build v)) := (mem_present_append first _ _ _).2 (Or.inl a.1)
      have pu := size_pos u; have pv := size_pos v
      have not_yet : make (u, v) ∉ present first (build c ++ (build u ++ build v)) := by
        intro m; simp only [present, List.map_append, List.mem_append, List.mem_map] at m
        have sz : size (make (u, v)) = size u + size v := rfl
        have le' : size c ≤ size u + size v := le
        rcases m with (⟨q, hq, e⟩ | ⟨q, hq, e⟩ | ⟨q, hq, e⟩) | m
        · rcases build_small c q hq with k | k
          · exact ne (k.symm.trans e)
          · rw [e, sz] at k; omega
        · rcases build_small u q hq with k | k
          · rw [e] at k; have := congrArg size k; rw [sz] at this; omega
          · rw [e, sz] at k; omega
        · rcases build_small v q hq with k | k
          · rw [e] at k; have := congrArg size k; rw [sz] at this; omega
          · rw [e, sz] at k; omega
        · obtain ⟨i, e⟩ := hf _ m; cases e
      exact every _ (u, v) ⟨l, hu, hv, gd.2.2⟩ not_yet ((no_step_iff_twin read first _ _).2 ⟨c, hc, t⟩)
    intro c u v gc gd ne
    by_cases le : size c ≤ size (.made u v)
    · exact last c u v gc gd ne le
    · intro t
      match c, gc, ne, le, t with
      | .start i, _, _, le, _ => have := size_pos u; have := size_pos v; exact le (by show 1 ≤ size u + size v; omega)
      | .made c1 c2, gc, ne, le, t => exact last (.made u v) c1 c2 gd gc (fun e => ne e.symm) (by omega) fun i => (t i).symm
  · intro apart h p l new s
    obtain ⟨e, he, t⟩ := (no_step_iff_twin read first h p).1 s
    exact apart e p.1 p.2 (present_good mean B first hf h l.1 e he) (present_good mean B first hf (p :: h) l (make p) (by simp [present]))
      (fun k => new (by have : make p = e := k.symm; rw [this]; exact he)) t

/-! ## 5. No finite list of readings is enough -/
/-- x compared with y, the result with y, and so on -/
def chain : Nat → Item
  | 0 => x
  | n + 1 => .made (chain n) y
def chain_acts : Nat → List Act
  | 0 => []
  | n + 1 => (chain n, y) :: chain_acts n
theorem chain_mean : ∀ n, mean1 (chain n) = 1 ∨ mean1 (chain n) = 3
  | 0 => Or.inl rfl
  | n + 1 => by rcases chain_mean n with e | e <;> simp only [chain, mean1, y, e] <;> decide
theorem chain_lawful : ∀ n, Lawful mean1 B1 [x, y] (chain_acts n) ∧ chain n ∈ present [x, y] (chain_acts n)
  | 0 => ⟨trivial, by simp [present, chain, chain_acts]⟩
  | n + 1 => by
    have a := chain_lawful n
    refine ⟨⟨a.1, a.2, by simp [present], ?_⟩, by simp [present, chain, chain_acts, make]⟩
    show B1 (mean1 (chain n)) 2 = true
    rcases chain_mean n with e | e <;> rw [e] <;> rfl
theorem chain_size : ∀ n, size (chain n) = n + 1
  | 0 => rfl
  | n + 1 => by simp only [chain, size, chain_size n, y]
theorem chain_new (n : Nat) : make (chain n, y) ∉ present [x, y] (chain_acts n) := by
  have small : ∀ n e, e ∈ present [x, y] (chain_acts n) → size e ≤ n + 1 := by
    intro n; induction n with
    | zero => intro e he; simp only [present, chain_acts, List.map_nil, List.nil_append, List.mem_cons, List.mem_nil_iff, or_false] at he
              rcases he with rfl | rfl <;> exact Nat.le_refl 1
    | succ n ih =>
      intro e he; simp only [present, chain_acts, List.map_cons, List.cons_append, List.mem_cons] at he
      rcases he with rfl | he
      · show size (chain n) + 1 ≤ _; rw [chain_size]; omega
      · have := ih e he; omega
  intro m; have := small n _ m
  have k : size (make (chain n, y)) = n + 2 := by show size (chain n) + 1 = _; rw [chain_size]
  omega
/-- **5. By any finite list of readings, some comparison made for the first time is no step.** So the endless run of new steps
(step 54) can not be seen by finitely many yes-or-no questions about a thing. -/
theorem finite_views_miss_steps {ι : Type} (read : ι → Item → Bool) (all : List ι) (every : ∀ i, i ∈ all) :
    ∃ n, ¬ Step read [x, y] (chain_acts n) (chain n, y) := by
  apply Classical.byContradiction; intro no
  have all_steps : ∀ n, steps read all [x, y] (chain_acts n) = n := by
    intro n; induction n with
    | zero => rfl
    | succ n ih =>
      have s : Step read [x, y] (chain_acts n) (chain n, y) := Classical.byContradiction fun k => no ⟨n, k⟩
      show steps read all [x, y] (chain_acts n) + _ = _
      rw [ih, if_neg ((steps_counts read all every _ _ _).1 s)]
  have := few_steps read all [x, y] (chain_acts (2 ^ all.length + 1)); rw [all_steps] at this; omega

end WhatIsAStep
#print axioms WhatIsAStep.adds_nothing_iff_twin
#print axioms WhatIsAStep.no_step_iff_twin
#print axioms WhatIsAStep.one_step_only
#print axioms WhatIsAStep.steps_counts
#print axioms WhatIsAStep.few_steps
#print axioms WhatIsAStep.every_first_time_is_a_step_iff
#print axioms WhatIsAStep.chain_new
#print axioms WhatIsAStep.finite_views_miss_steps
