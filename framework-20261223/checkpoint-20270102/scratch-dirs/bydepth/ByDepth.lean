/-
ByDepth.lean -- what the law "every positive pair performs" makes, in every order. Lean 4.15.0 core only. No `sorry`. Any size.
WHAT IS COMPARED: derivations, one by one. An `Item` IS its derivation (F13, F14): a start item, named by its place in the start list, or [u, v]
made from two items. `same_in_every_order` says, for each derivation x: x is present at some act of a complete run if and only if x is Good.
Good does not mention the run. So any two complete runs make the same SET of derivations.
It does not count copies: if a run performs the same pair twice, `present` does not see it. "No copies" is a premise wherever items are counted.
It says nothing about when a derivation appears, nor about shares along a run. Two start items with one meaning are two items.
A run is any sequence of single acts (F20). A run is complete if no positive pair of present items waits for ever.
Sorting by depth gives the rounds. To read shares along that sort is to choose an order (`sort_is_a_schedule`, Exists.lean).
-/
namespace ByDepth
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
deriving DecidableEq
variable {V : Type} (add : V → V → V) (B : V → V → Bool) (first : List V)
/-- decision 2: a made item has the summed meaning -/
def mean [Inhabited V] : Item → V
  | .start i => first.getD i default
  | .made u v => add (mean u) (mean v)
/-- the longest chain of acts behind an item -/
def depth : Item → Nat
  | .start _ => 0
  | .made u v => max (depth u) (depth v) + 1
variable [Inhabited V]
/-- what the law allows to exist: every act behind the item was on a positive pair -/
def Good : Item → Prop
  | .start i => i < first.length
  | .made u v => Good u ∧ Good v ∧ B (mean add first u) (mean add first v) = true
/-- what is present after t acts of the run h -/
def present (h : Nat → Item × Item) : Nat → Item → Prop
  | 0, x => ∃ i, i < first.length ∧ x = .start i
  | t+1, x => present h t x ∨ x = .made (h t).1 (h t).2
/-- a run: every act is by a present item on a present item that it is other to -/
def Run (h : Nat → Item × Item) : Prop := ∀ t, present first h t (h t).1 ∧ present first h t (h t).2 ∧ B (mean add first (h t).1) (mean add first (h t).2) = true
def Complete (h : Nat → Item × Item) : Prop := ∀ t u v, present first h t u → present first h t v → B (mean add first u) (mean add first v) = true → ∃ s, h s = (u, v)
variable {add B first}
omit [Inhabited V] in
theorem stays (h : Nat → Item × Item) (x : Item) : ∀ t s, t ≤ s → present first h t x → present first h s x
  | t, 0, l, p => by have : t = 0 := by omega
                     rw [this] at p; exact p
  | t, s+1, l, p => by
      by_cases e : t = s + 1
      · rw [← e]; exact p
      · exact Or.inl (stays h x t s (by omega) p)
/-- **1. Derivation by derivation: x is made in a complete run exactly when every act behind x was on a positive pair.** -/
theorem same_in_every_order (h : Nat → Item × Item) (r : Run add B first h) (c : Complete add B first h) (x : Item) : (∃ t, present first h t x) ↔ Good add B first x := by
  constructor
  · rintro ⟨t, p⟩
    induction t generalizing x with
    | zero => obtain ⟨i, hi, e⟩ := p; rw [e]; exact hi
    | succ t ih =>
        rcases p with p | e
        · exact ih x p
        · rw [e]; exact ⟨ih _ (r t).1, ih _ (r t).2.1, (r t).2.2⟩
  · intro g
    induction x with
    | start i => exact ⟨0, i, g, rfl⟩
    | made u v iu iv =>
        obtain ⟨a, pa⟩ := iu g.1; obtain ⟨b, pb⟩ := iv g.2.1
        obtain ⟨s, e⟩ := c (max a b) u v (stays h u _ _ (Nat.le_max_left _ _) pa) (stays h v _ _ (Nat.le_max_right _ _) pb) g.2.2
        exact ⟨s + 1, Or.inr (by rw [e])⟩

/-! ## 2. Sorted by depth, they are the rounds -/
variable (add B first)
/-- one round: the start, and one item for each ordered positive pair of the items so far -/
def upTo : Nat → List Item
  | 0 => (List.range first.length).map .start
  | d+1 => (List.range first.length).map .start ++
      (upTo d).flatMap (fun u => ((upTo d).filter (fun v => B (mean add first u) (mean add first v))).map (fun v => .made u v))
variable {add B first}
theorem upTo_iff : ∀ (d : Nat) (x : Item), x ∈ upTo add B first d ↔ Good add B first x ∧ depth x ≤ d := by
  intro d; induction d with
  | zero =>
      intro x; cases x with
      | start i => simp [upTo, Good, depth]
      | made u v => simp [upTo, depth]
  | succ d ih =>
      intro x; cases x with
      | start i => simp [upTo, Good, depth]
      | made u v =>
          simp only [upTo, List.mem_append, List.mem_map, List.mem_range, List.mem_flatMap, List.mem_filter, ih, Good, depth]
          constructor
          · rintro (⟨i, _, e⟩ | ⟨u', ⟨gu, du⟩, v', ⟨⟨gv, dv⟩, b⟩, e⟩)
            · cases e
            · cases e; exact ⟨⟨gu, gv, b⟩, by omega⟩
          · rintro ⟨⟨gu, gv, b⟩, k⟩
            exact Or.inr ⟨u, ⟨gu, by omega⟩, v, ⟨⟨gv, by omega⟩, b⟩, rfl⟩
/-- no item is listed twice -/
theorem once : ∀ d, (upTo add B first d).Nodup := by
  have st : ((List.range first.length).map Item.start).Nodup := by
    unfold List.Nodup; rw [List.pairwise_map]; exact (List.nodup_range _).imp (fun {a b} h e => h (by cases e; rfl))
  intro d; induction d with
  | zero => exact st
  | succ d ih =>
      unfold upTo; unfold List.Nodup at st ih ⊢; rw [List.pairwise_append]
      refine ⟨st, ?_, ?_⟩
      · rw [List.pairwise_flatMap]
        refine ⟨fun u _ => ?_, ih.imp (fun {a b} h x hx y hy e => ?_)⟩
        · rw [List.pairwise_map]; exact (ih.filter _).imp (fun {a b} h e => h (by cases e; rfl))
        · obtain ⟨_, _, e1⟩ := List.mem_map.mp hx; obtain ⟨_, _, e2⟩ := List.mem_map.mp hy
          rw [← e1, ← e2] at e; cases e; exact h rfl
      · intro x hx y hy exy
        rw [← exy] at hy
        obtain ⟨i, _, e⟩ := List.mem_map.mp hx
        obtain ⟨u, _, hv⟩ := List.mem_flatMap.mp hy
        obtain ⟨v, _, e2⟩ := List.mem_map.mp hv
        rw [← e] at e2; cases e2
/-- **So in every complete run, the items of depth at most d are the same finite list, each made once: the items of round d.** -/
theorem rounds_are_depth (h : Nat → Item × Item) (r : Run add B first h) (c : Complete add B first h) (d : Nat) (x : Item) :
    x ∈ upTo add B first d ↔ (∃ t, present first h t x) ∧ depth x ≤ d := by rw [upTo_iff, same_in_every_order h r c]

/-! ## 3. Their counts by meaning obey the round rule -/
def total : List Nat → Nat | [] => 0 | a :: l => a + total l
variable [DecidableEq V]
/-- how many listed items mean w -/
def tally (add : V → V → V) (first : List V) (L : List Item) (w : V) : Nat := L.countP (fun x => mean add first x == w)
structure Rules (add : V → V → V) (B : V → V → Bool) : Prop where
  silent : ∀ x, B x x = false
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
  comm : ∀ x y, add x y = add y x
  back : ∀ x u, add (add x u) u = x
theorem count_flat (p : Item → Bool) (f : Item → List Item) : ∀ L : List Item, (L.flatMap f).countP p = total (L.map (fun u => (f u).countP p))
  | [] => rfl
  | a :: L => by simp only [List.flatMap_cons, List.countP_append, List.map_cons, total, count_flat p f L]
/-- group a sum over items by meaning; S lists the meanings, each once -/
theorem group (S : List V) (nd : S.Nodup) (g : V → Nat) : ∀ L : List Item, (∀ x, x ∈ L → mean add first x ∈ S) →
    total (L.map (fun x => g (mean add first x))) = total (S.map (fun u => tally add first L u * g u))
  | [], _ => by
      have : ∀ S : List V, total (S.map (fun u => tally add first [] u * g u)) = 0 := by
        intro S; induction S with
        | nil => rfl
        | cons a S ih => simp only [List.map_cons, total, ih]; simp [tally]
      rw [this]; rfl
  | x :: L, m => by
      have ih := group S nd g L (fun y hy => m y (List.mem_cons_of_mem _ hy))
      have hx := m x (List.mem_cons_self _ _)
      simp only [List.map_cons, total, ih]
      have tc : ∀ u, tally add first (x :: L) u = tally add first L u + (if mean add first x = u then 1 else 0) := by
        intro u; simp only [tally, List.countP_cons, beq_iff_eq]
      have k : ∀ T : List V, T.Nodup → total (T.map (fun u => tally add first (x :: L) u * g u)) = (if mean add first x ∈ T then g (mean add first x) else 0) + total (T.map (fun u => tally add first L u * g u)) := by
        intro T; induction T with
        | nil => intro _; simp [total]
        | cons a T it =>
            intro n; have n' := List.nodup_cons.mp n
            simp only [List.map_cons, total]; rw [it n'.2, tc a]
            by_cases e : mean add first x = a
            · rw [if_pos e, if_neg (by rw [e]; exact n'.1), if_pos (by rw [e]; exact List.mem_cons_self _ _), e, Nat.add_mul, Nat.one_mul]; omega
            · have q : (mean add first x ∈ a :: T) = (mean add first x ∈ T) := by simp [e]
              rw [if_neg e, Nat.add_zero]; simp only [q]; omega
      rw [k S nd, if_pos hx]
/-- **the round rule**: count(d+1, w) = start(w) + sum over u other to w of count(d, u) * count(d, w + u) -/
theorem round_rule (R : Rules add B) (S : List V) (nd : S.Nodup) (d : Nat) (m : ∀ x, x ∈ upTo add B first d → mean add first x ∈ S) (w : V) :
    tally add first (upTo add B first (d+1)) w = tally add first (upTo add B first 0) w +
      total (S.map (fun u => if B u w then tally add first (upTo add B first d) u * tally add first (upTo add B first d) (add w u) else 0)) := by
  have one : ∀ u : Item, (((upTo add B first d).filter (fun v => B (mean add first u) (mean add first v))).map (fun v => Item.made u v)).countP (fun x => mean add first x == w) =
      if B (mean add first u) w then tally add first (upTo add B first d) (add w (mean add first u)) else 0 := by
    intro u; rw [List.countP_map, List.countP_filter]
    cases b : B (mean add first u) w
    · simp only [Bool.false_eq_true, if_false]; rw [List.countP_eq_zero]; intro v _ h
      simp only [Function.comp, mean, Bool.and_eq_true, beq_iff_eq] at h
      have := R.addR (mean add first u) (mean add first u) (mean add first v)
      rw [h.1, R.silent, h.2, b] at this; cases this
    · simp only [if_true, tally]; congr 1; funext v
      simp only [Function.comp, mean]
      by_cases e : mean add first v = add w (mean add first u)
      · have f : add (mean add first u) (mean add first v) = w := by rw [e, R.comm, R.back]
        have g : B (mean add first u) (mean add first v) = true := by rw [e, R.addR, b, R.silent]; rfl
        rw [f, g]; simp [e]
      · have f : ¬ add (mean add first u) (mean add first v) = w := fun h => e (by rw [← h, R.comm (mean add first u), R.back])
        rw [beq_false_of_ne f, beq_false_of_ne e]; rfl
  show (upTo add B first (d+1)).countP _ = _
  conv => lhs; unfold upTo
  rw [List.countP_append, count_flat]
  show _ + total ((upTo add B first d).map _) = _
  congr 1
  rw [show (fun u => (((upTo add B first d).filter (fun v => B (mean add first u) (mean add first v))).map (fun v => Item.made u v)).countP (fun x => mean add first x == w)) =
      fun u => (if B (mean add first u) w then tally add first (upTo add B first d) (add w (mean add first u)) else 0) from funext one]
  refine (group S nd (fun m => if B m w then tally add first (upTo add B first d) (add w m) else 0) (upTo add B first d) m).trans ?_
  refine congrArg total (List.map_congr_left (fun u _ => ?_))
  dsimp only; cases B u w <;> simp
#print axioms same_in_every_order
#print axioms rounds_are_depth
#print axioms once
#print axioms round_rule
end ByDepth
