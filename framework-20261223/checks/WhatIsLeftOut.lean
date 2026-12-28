/-! # Which rules can a question tell apart? Any start, any size

Agent-written, Dec 27, 2026 (Maldacena session). Lean 4.15.0 core only.

`NoQueryTells.lean` covers one pair. Here the start is any list, and `B` and `add` are any at all: no premise on them.
A rule says which comparisons get made. Only a comparison that comes out "other" leaves an item (decision 2).
Result: a question can tell a rule from "make them all" exactly when the rule leaves a sum out. Refusing copies never shows. -/
namespace WhatIsLeftOut
variable {V : Type}
/-- the grammar of D7; a leaf is a comparison with an anchor (F3). The constant is not needed. -/
inductive Query (V : Type) | leaf (a : V) | other (p q : Query V) | change (p q : Query V)
def eval (B : V → V → Bool) : Query V → V → Bool
  | .leaf a, x => B a x
  | .other p q, x => xor (eval B p x) (eval B q x)
  | .change p q, x => eval B p x && eval B q x
/-- F15 -/
def Recovers (B : V → V → Bool) (R : List V) (S : List (Query V)) (q : Query V) : Prop :=
  ∀ u, u ∈ R → ∀ v, v ∈ R → (∀ s, s ∈ S → eval B s u = eval B s v) → eval B q u = eval B q v
/-- F16 -/
def Occurs (B : V → V → Bool) (R : List V) (S : List (Query V × Bool)) (q : Query V) (b : Bool) : Prop :=
  ∃ u, u ∈ R ∧ (∀ s, s ∈ S → eval B s.1 u = s.2) ∧ eval B q u = b
def SameMeanings (R R' : List V) : Prop := ∀ m, m ∈ R ↔ m ∈ R'
/-- every judgment comes out the same -/
def SameAnswers (B : V → V → Bool) (R R' : List V) : Prop :=
  (∀ S q, Recovers B R S q ↔ Recovers B R' S q) ∧ (∀ S q b, Occurs B R S q b ↔ Occurs B R' S q b)

theorem same_answers_of_same (B : V → V → Bool) (R R' : List V) (h : SameMeanings R R') : SameAnswers B R R' :=
  ⟨fun _ _ => ⟨fun r u hu v hv => r u ((h u).2 hu) v ((h v).2 hv), fun r u hu v hv => r u ((h u).1 hu) v ((h v).1 hv)⟩,
   fun _ _ _ => ⟨fun ⟨u, hu, r⟩ => ⟨u, (h u).1 hu, r⟩, fun ⟨u, hu, r⟩ => ⟨u, (h u).2 hu, r⟩⟩⟩

/-- **1. Judgments see exactly which meanings are present.** `A` is any list of anchors that tells meanings apart
(F7: items that no comparison separates have one meaning). -/
theorem answers_are_meanings (B : V → V → Bool) (A : List V) (apart : ∀ m m', (∀ a, a ∈ A → B a m = B a m') → m = m')
    (R R' : List V) : SameAnswers B R R' ↔ SameMeanings R R' := by
  constructor
  · intro h m
    have pin : ∀ T : List V, Occurs B T (A.map fun a => (Query.leaf a, B a m)) (.other (.leaf m) (.leaf m)) false ↔ m ∈ T := by
      intro T; constructor
      · rintro ⟨u, hu, k, _⟩
        have e : u = m := apart u m fun a ha => k (.leaf a, B a m) (List.mem_map.2 ⟨a, ha, rfl⟩)
        exact e ▸ hu
      · intro hm
        refine ⟨m, hm, ?_, by simp [eval]⟩
        intro s hs; rcases List.mem_map.1 hs with ⟨a, _, rfl⟩; rfl
    exact (pin R).symm.trans ((h.2 _ _ _).trans (pin R'))
  · exact same_answers_of_same B R R'

/-! ## Runs -/
/-- any rule: it may read the round, the whole record and the pair -/
abbrev Law (V : Type) := Nat → List V → V → V → Bool
/-- One entry for every comparison made, and the same pair may be made again in a later round. So the lists count acts, not
items: by step 85 an item is its derivation, and a repeat makes nothing new. The meanings present are the same either way. -/
def round (B : V → V → Bool) (add : V → V → V) (L : Law V) (n : Nat) (R : List V) : List V :=
  R ++ R.flatMap fun u => R.filterMap fun v => if B u v && L n R u v then some (add u v) else none
def run (B : V → V → Bool) (add : V → V → V) (L : Law V) (start : List V) : Nat → List V
  | 0 => start
  | n + 1 => round B add L n (run B add L start n)
def every : Law V := fun _ _ _ _ => true
/-- the rule of step 79: refuse a pair whose sum is already there -/
def noCopy [DecidableEq V] (add : V → V → V) : Law V := fun _ R u v => !(decide (add u v ∈ R))

variable (B : V → V → Bool) (add : V → V → V)
theorem mem_round (L : Law V) (n : Nat) (R : List V) (m : V) :
    m ∈ round B add L n R ↔ m ∈ R ∨ ∃ u, u ∈ R ∧ ∃ v, v ∈ R ∧ (B u v && L n R u v) = true ∧ add u v = m := by
  simp only [round, List.mem_append, List.mem_flatMap, List.mem_filterMap]
  constructor
  · rintro (h | ⟨u, hu, v, hv, h⟩)
    · exact Or.inl h
    · split at h
      · next k => exact Or.inr ⟨u, hu, v, hv, k, Option.some.inj h⟩
      · cases h
  · rintro (h | ⟨u, hu, v, hv, k, e⟩)
    · exact Or.inl h
    · exact Or.inr ⟨u, hu, v, hv, by rw [if_pos k, e]⟩
theorem stays (L : Law V) (s : List V) (n : Nat) (m : V) (h : m ∈ run B add L s n) : m ∈ run B add L s (n + 1) :=
  (mem_round B add L n _ m).2 (Or.inl h)
/-- no rule makes a meaning that "make them all" has not made by the same round -/
theorem never_ahead (L : Law V) (s : List V) : ∀ n m, m ∈ run B add L s n → m ∈ run B add every s n := by
  intro n; induction n with
  | zero => intro m h; exact h
  | succ n ih =>
    intro m h
    rcases (mem_round B add L n _ m).1 h with h | ⟨u, hu, v, hv, k, e⟩
    · exact stays B add every s n m (ih m h)
    · have b : B u v = true := by cases c : B u v <;> simp [c] at k ⊢
      exact (mem_round B add every n _ m).2 (Or.inr ⟨u, ih u hu, v, ih v hv, by simp [b, every], e⟩)

/-- the rule leaves nothing out: the sum of any two present things that are other is there by the next round -/
def LeavesNothingOut (L : Law V) (s : List V) : Prop :=
  ∀ n u v, u ∈ run B add L s n → v ∈ run B add L s n → B u v = true → add u v ∈ run B add L s (n + 1)

/-- **2. Same meanings at every round, exactly when nothing is left out.** -/
theorem same_iff_nothing_left_out (L : Law V) (s : List V) :
    (∀ n, SameMeanings (run B add L s n) (run B add every s n)) ↔ LeavesNothingOut B add L s := by
  constructor
  · intro h n u v hu hv b
    exact (h (n + 1) _).2 ((mem_round B add every n _ _).2 (Or.inr ⟨u, (h n u).1 hu, v, (h n v).1 hv, by simp [b, every], rfl⟩))
  · intro h n; induction n with
    | zero => intro m; exact Iff.rfl
    | succ n ih =>
      intro m
      refine ⟨never_ahead B add L s (n + 1) m, fun hm => ?_⟩
      rcases (mem_round B add every n _ m).1 hm with hm | ⟨u, hu, v, hv, k, e⟩
      · exact stays B add L s n m ((ih m).2 hm)
      · have b : B u v = true := by cases c : B u v <;> simp [c] at k ⊢
        exact e ▸ h n u v ((ih u).2 hu) ((ih v).2 hv) b

/-- **3. A question can tell the rule from "make them all" exactly when the rule leaves a sum out.** -/
theorem no_question_tells_iff (A : List V) (apart : ∀ m m', (∀ a, a ∈ A → B a m = B a m') → m = m') (L : Law V) (s : List V) :
    (∀ n, SameAnswers B (run B add L s n) (run B add every s n)) ↔ LeavesNothingOut B add L s :=
  (forall_congr' fun _ => answers_are_meanings B A apart _ _).trans (same_iff_nothing_left_out B add L s)

/-- **4. Refusing copies never shows,** from any start: every judgment is the same at every round. -/
theorem refusing_copies_never_shows (L : Law V) (s : List V)
    (h : ∀ n R u v, B u v = true → L n R u v = false → add u v ∈ R) (n : Nat) :
    SameAnswers B (run B add L s n) (run B add every s n) := by
  refine same_answers_of_same B _ _ ((same_iff_nothing_left_out B add L s).2 ?_ n)
  intro n u v hu hv b
  cases c : L n (run B add L s n) u v
  · exact stays B add L s n _ (h n _ u v b c)
  · exact (mem_round B add L n _ _).2 (Or.inr ⟨u, hu, v, hv, by simp [b, c], rfl⟩)
theorem noCopy_never_shows [DecidableEq V] (s : List V) (n : Nat) :
    SameAnswers B (run B add (noCopy add) s n) (run B add every s n) :=
  refusing_copies_never_shows B add _ s (fun _ R u v _ c => by simpa [noCopy] using c) n

/-- **5. Late is not left out.** If each sum comes at some later round, the rule makes every meaning in the end. -/
theorem late_is_the_same_in_the_end (L : Law V) (s : List V)
    (h : ∀ n u v, u ∈ run B add L s n → v ∈ run B add L s n → B u v = true → ∃ k, add u v ∈ run B add L s k) :
    ∀ n m, m ∈ run B add every s n → ∃ k, m ∈ run B add L s k := by
  have up : ∀ j k m, m ∈ run B add L s k → m ∈ run B add L s (k + j) := by
    intro j; induction j with
    | zero => intro k m h; exact h
    | succ j ih => intro k m h; exact stays B add L s (k + j) m (ih k m h)
  intro n; induction n with
  | zero => intro m hm; exact ⟨0, hm⟩
  | succ n ih =>
    intro m hm
    rcases (mem_round B add every n _ m).1 hm with hm | ⟨u, hu, v, hv, k, e⟩
    · exact ih m hm
    · have b : B u v = true := by cases c : B u v <;> simp [c] at k ⊢
      rcases ih u hu with ⟨i, hi⟩; rcases ih v hv with ⟨j, hj⟩
      have hi' := up j i u hi
      have hj' := up i j v hj
      rw [Nat.add_comm] at hj'
      rcases h (i + j) u v hi' hj' b with ⟨r, hr⟩
      exact ⟨r, e ▸ hr⟩

/-- **5b. In the end the meanings are the same exactly when no sum is left out for good.** -/
theorem same_in_the_end_iff (L : Law V) (s : List V) :
    (∀ m, (∃ n, m ∈ run B add every s n) ↔ ∃ k, m ∈ run B add L s k) ↔
      ∀ n u v, u ∈ run B add L s n → v ∈ run B add L s n → B u v = true → ∃ k, add u v ∈ run B add L s k := by
  constructor
  · intro h n u v hu hv b
    exact (h _).1 ⟨n + 1, (mem_round B add every n _ _).2
      (Or.inr ⟨u, never_ahead B add L s n u hu, v, never_ahead B add L s n v hv, by simp [b, every], rfl⟩)⟩
  · intro h m
    exact ⟨fun ⟨n, hm⟩ => late_is_the_same_in_the_end B add L s h n m hm, fun ⟨k, hm⟩ => ⟨k, never_ahead B add L s k m hm⟩⟩

/-! ## Two pairs: a rule that singles out nobody, and shows -/
def bit (n i : Nat) : Bool := (n >>> i) % 2 == 1
/-- two pairs, silent to each other: bits 0, 1 are one pair and bits 2, 3 the other -/
def B2 (x y : Nat) : Bool := xor (xor (bit x 0 && bit y 1) (bit x 1 && bit y 0)) (xor (bit x 2 && bit y 3) (bit x 3 && bit y 2))
/-- four things in a row, each other to the next one only -/
def row : List Nat := [1, 2, 5, 8]
/-- it reads only how many things are present -/
def few : Law Nat := fun _ R _ _ => decide (R.length < 5)
theorem a_row : B2 1 2 = true ∧ B2 2 5 = true ∧ B2 5 8 = true ∧ B2 1 5 = false ∧ B2 1 8 = false ∧ B2 2 8 = false := by decide
/-- after one round `few` stops, with a sum of two others left out -/
theorem few_leaves_out : ¬ LeavesNothingOut B2 Nat.xor few row := by
  intro h
  have := h 1 1 7 (by decide) (by decide) (by decide)
  revert this; decide
/-- the question that shows it: "is anything here other to 1, 5 and 8, and silent to 2?" -/
def pins : List (Query Nat × Bool) := [(.leaf 1, true), (.leaf 2, false), (.leaf 5, true)]
theorem a_question_shows_it :
    ¬ Occurs B2 (run B2 Nat.xor few row 2) pins (.leaf 8) true ∧ Occurs B2 (run B2 Nat.xor every row 2) pins (.leaf 8) true := by
  constructor
  · rintro ⟨u, hu, k, e⟩
    have h : ∀ u, u ∈ run B2 Nat.xor few row 2 → ¬ (eval B2 (.leaf 1) u = true ∧ eval B2 (.leaf 2) u = false ∧
        eval B2 (.leaf 5) u = true ∧ eval B2 (.leaf 8) u = true) := by decide
    exact h u hu ⟨k (.leaf 1, true) (by simp [pins]), k (.leaf 2, false) (by simp [pins]), k (.leaf 5, true) (by simp [pins]), e⟩
  · refine ⟨6, by decide, ?_, by decide⟩
    intro s hs; simp only [pins, List.mem_cons, List.mem_nil_iff, or_false] at hs
    rcases hs with rfl | rfl | rfl <;> decide

/-! ## What counting can show -/
def sum {α : Type} : List α → (α → Int) → Int | [], _ => 0 | x :: xs, g => g x + sum xs g
theorem sum_zero {α : Type} : ∀ l : List α, sum l (fun _ => 0) = 0 | [] => rfl | _ :: xs => by simp [sum, sum_zero xs]
theorem sum_add {α : Type} (g h : α → Int) : ∀ l : List α, sum l (fun x => g x + h x) = sum l g + sum l h
  | [] => rfl | x :: xs => by simp only [sum, sum_add g h xs]; omega
theorem sum_neg {α : Type} (g : α → Int) : ∀ l : List α, sum l (fun x => - g x) = - sum l g
  | [] => rfl | x :: xs => by simp only [sum, sum_neg g xs]; omega
theorem sum_append {α : Type} (g : α → Int) (k : List α) : ∀ l : List α, sum (l ++ k) g = sum l g + sum k g
  | [] => by simp [sum]
  | x :: xs => by
    have h := sum_append g k xs
    show g x + sum (xs ++ k) g = (g x + sum xs g) + sum k g
    omega
theorem sum_swap {α : Type} (f : α → α → Int) (k : List α) : ∀ l : List α,
    sum l (fun x => sum k (fun y => f x y)) = sum k (fun y => sum l (fun x => f x y))
  | [] => by simp [sum, sum_zero] | x :: xs => by simp only [sum, sum_swap f k xs]; rw [← sum_add]
/-- (this step is `Net.traces_cancel`) -/
theorem cancel {α : Type} (f : α → α → Int) (anti : ∀ x y, f x y = - f y x) (l : List α) : sum l (fun x => sum l (fun y => f x y)) = 0 := by
  have h := sum_swap f l l
  have e : (fun y => sum l (fun x => f x y)) = fun y => - sum l (fun x => f y x) := by
    funext y; rw [← sum_neg]; congr; funext x; exact anti x y
  rw [e, sum_neg] at h; omega
theorem sum_made {I : Type} (g : I → Int) (c : I → I → Bool) (tr : I → I → I) (k : List I) : ∀ l : List I,
    sum (l.flatMap fun u => k.filterMap fun v => if c u v then some (tr u v) else none) g
      = sum l (fun u => sum k (fun v => if c u v then g (tr u v) else 0))
  | [] => rfl
  | u :: l => by
    have inner : ∀ k : List I, sum (k.filterMap fun v => if c u v then some (tr u v) else none) g = sum k (fun v => if c u v then g (tr u v) else 0) := by
      intro k; induction k with
      | nil => rfl
      | cons v k ih => cases h : c u v <;> simp [List.filterMap_cons, h, sum, ih]
    simp only [List.flatMap_cons, sum_append, sum, inner, sum_made g c tr k l]

/-- one batch of comparisons, each made in both orders or not at all, adds nothing to a count with signs -/
theorem batch_adds_nothing {I : Type} (B : I → I → Bool) (tr : I → I → I) (g : I → Int)
    (sym : ∀ u v, B u v = B v u) (opposite : ∀ u v, B u v = true → g (tr u v) = - g (tr v u))
    (l : I → I → Bool) (both : ∀ u v, l u v = l v u) (R : List I) :
    sum (R.flatMap fun u => R.filterMap fun v => if B u v && l u v then some (tr u v) else none) g = 0 := by
  rw [sum_made g (fun u v => B u v && l u v)]
  apply cancel; intro u v
  cases b : B u v
  · have b' : B v u = false := by rw [← sym, b]
    simp [b, b']
  · have b' : B v u = true := by rw [← sym, b]
    cases c : l u v
    · have c' : l v u = false := by rw [← both, c]
      simp [b, b', c, c']
    · have c' : l v u = true := by rw [← both, c]
      simpa [b, b', c, c'] using opposite u v b

/-- **6. A count with signs shows no rule at all.** `g` is any reading of the items in which the two orders of a pair
that is other give opposite amounts (the order sign, step 26). If the rule makes both orders of a comparison or neither,
the total never moves: any start, any rule of that kind, any round. -/
theorem signed_count_shows_no_rule {I : Type} (B : I → I → Bool) (tr : I → I → I) (g : I → Int)
    (sym : ∀ u v, B u v = B v u) (opposite : ∀ u v, B u v = true → g (tr u v) = - g (tr v u))
    (L : Law I) (both : ∀ n R u v, L n R u v = L n R v u) (s : List I) : ∀ n, sum (run B tr L s n) g = sum s g := by
  intro n; induction n with
  | zero => rfl
  | succ n ih =>
    show sum (round B tr L n (run B tr L s n)) g = _
    unfold round
    have h := batch_adds_nothing B tr g sym opposite (L n (run B tr L s n)) (both n _) (run B tr L s n)
    rw [sum_append, h, ih]; omega

/-- one pair with signs: a word is (x, z, minus), as in `Net.lean` -/
structure W where (x z minus : Bool) deriving DecidableEq
def Bw (p q : W) : Bool := xor (p.x && q.z) (p.z && q.x)
def mul (p q : W) : W := ⟨xor p.x q.x, xor p.z q.z, xor (xor p.minus q.minus) (p.z && q.x)⟩
def val (mx mz : Bool) (w : W) : Int := if w.x = mx ∧ w.z = mz then (if w.minus then -1 else 1) else 0
theorem one_pair_with_signs (mx mz : Bool) (L : Law W) (both : ∀ n R u v, L n R u v = L n R v u) (s : List W) (n : Nat) :
    sum (run Bw mul L s n) (val mx mz) = sum s (val mx mz) := by
  refine signed_count_shows_no_rule Bw mul (val mx mz) ?_ ?_ L both s n
  · rintro ⟨a, b, c⟩ ⟨d, e, f⟩; cases a <;> cases b <;> cases d <;> cases e <;> rfl
  · rintro ⟨a, b, c⟩ ⟨d, e, f⟩; cases mx <;> cases mz <;> cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide
/-- the premise is needed: a rule that makes one order only moves the signed count of x + y -/
def oneOrder : Law W := fun _ _ u _ => u.x && !u.z
theorem one_order_moves_it : sum [⟨true, false, false⟩, ⟨false, true, false⟩] (val true true) = 0 ∧
    sum (run Bw mul oneOrder [⟨true, false, false⟩, ⟨false, true, false⟩] 1) (val true true) = 1 := by decide

/-! ### Plain counts, one pair. A rule that singles out nobody reads four counts (step 81): of 0, u, v, u + v. -/
/-- the counts of x, y, x + y after a round: what was kept, plus one item for each comparison made. Keep the present
counts, and every pair is made again each round; keep the start, and every pair is made once ever (step 58). -/
def next (f : Nat → Nat → Nat → Nat → Bool) (z : Nat) (keep c : Nat × Nat × Nat) : Nat × Nat × Nat :=
  let m := fun a b d => ((if f z a b d then 1 else 0) + (if f z b a d then 1 else 0)) * (a * b)
  (keep.1 + m c.2.1 c.2.2 c.1, keep.2.1 + m c.1 c.2.2 c.2.1, keep.2.2 + m c.1 c.2.1 c.2.2)
/-- **7. From an even start, plain counts stay even under every such rule.** So the shares show no rule. -/
theorem even_stays_even (f : Nat → Nat → Nat → Nat → Bool) (z s k : Nat) : ∃ j, next f z (s, s, s) (k, k, k) = (j, j, j) := ⟨_, rfl⟩
def all4 : Nat → Nat → Nat → Nat → Bool := fun _ _ _ _ => true
def noCopy4 : Nat → Nat → Nat → Nat → Bool := fun _ _ _ w => w == 0
/-- from one x and one y the plain counts do show it. "Make them all, once each" gives (1,1,2), then (5,5,2) (step 58).
Refusing copies stops at (1,1,2). -/
theorem uneven_start_shows : next all4 0 (1, 1, 0) (1, 1, 0) = (1, 1, 2) ∧ next all4 0 (1, 1, 0) (1, 1, 2) = (5, 5, 2) ∧
    next noCopy4 0 (1, 1, 0) (1, 1, 0) = (1, 1, 2) ∧ next noCopy4 0 (1, 1, 2) (1, 1, 2) = (1, 1, 2) := by decide
end WhatIsLeftOut
#print axioms WhatIsLeftOut.answers_are_meanings
#print axioms WhatIsLeftOut.same_iff_nothing_left_out
#print axioms WhatIsLeftOut.no_question_tells_iff
#print axioms WhatIsLeftOut.refusing_copies_never_shows
#print axioms WhatIsLeftOut.noCopy_never_shows
#print axioms WhatIsLeftOut.late_is_the_same_in_the_end
#print axioms WhatIsLeftOut.same_in_the_end_iff
#print axioms WhatIsLeftOut.few_leaves_out
#print axioms WhatIsLeftOut.a_question_shows_it
#print axioms WhatIsLeftOut.batch_adds_nothing
#print axioms WhatIsLeftOut.signed_count_shows_no_rule
#print axioms WhatIsLeftOut.one_pair_with_signs
#print axioms WhatIsLeftOut.one_order_moves_it
#print axioms WhatIsLeftOut.even_stays_even
#print axioms WhatIsLeftOut.uneven_start_shows
