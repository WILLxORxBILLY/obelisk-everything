/-
Forced.lean -- single acts, and an act is forced only if it is the one positive pair that every symmetry of the comparisons fixes.
How far can that go? Lean 4.15.0 core only. No `sorry`. Any items, any number of them (also endless).
Primitives used: a comparison that is symmetric and silent on itself (F2), and fusion: the new item [u, v] reads B(u, -) + B(v, -) (F7).
-/
namespace Forced
variable {I : Type}
/-- a symmetry: a permutation of the items that keeps every comparison -/
structure Sym (B : I → I → Bool) where
  to : I → I
  inv : I → I
  left : ∀ x, inv (to x) = x
  right : ∀ x, to (inv x) = x
  keep : ∀ x y, B (to x) (to y) = B x y
/-- the unordered pair {a, b} is fixed by every symmetry -/
def Fixed (B : I → I → Bool) (a b : I) : Prop := ∀ s : Sym B, (s.to a = a ∧ s.to b = b) ∨ (s.to a = b ∧ s.to b = a)
def Same (a b u v : I) : Prop := (a = u ∧ b = v) ∨ (a = v ∧ b = u)
/-- **{u, v} is the forced act:** it is positive, every symmetry fixes it, and no other positive pair is fixed -/
structure Only (B : I → I → Bool) (u v : I) : Prop where
  pos : B u v = true
  fixed : Fixed B u v
  one : ∀ a b, B a b = true → Fixed B a b → Same a b u v
/-- F2 -/
structure Other (B : I → I → Bool) : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
/-- the comparisons after u and v made [u, v]; `none` is the new item (F7: it reads the sum of its makers) -/
def after (B : I → I → Bool) (u v : I) : Option I → Option I → Bool
  | some x, some y => B x y
  | none, some y => xor (B u y) (B v y)
  | some x, none => xor (B u x) (B v x)
  | none, none => false
theorem after_other {B : I → I → Bool} (h : Other B) (u v : I) : Other (after B u v) where
  silent := fun x => by cases x <;> simp [after, h.silent]
  sym := fun x y => by cases x <;> cases y <;> simp [after]; exact h.sym _ _
/-- a symmetry that fixes {u, v} carries over, with the new item fixed -/
def lift {B : I → I → Bool} (u v : I) (s : Sym B) (f : (s.to u = u ∧ s.to v = v) ∨ (s.to u = v ∧ s.to v = u)) : Sym (after B u v) where
  to := Option.map s.to
  inv := Option.map s.inv
  left := fun x => by cases x <;> simp [s.left]
  right := fun x => by cases x <;> simp [s.right]
  keep := by
    have k : ∀ y, xor (B u (s.to y)) (B v (s.to y)) = xor (B u y) (B v y) := by
      intro y
      rcases f with ⟨a, b⟩ | ⟨a, b⟩
      · have p := s.keep u y; have q := s.keep v y; rw [a] at p; rw [b] at q; rw [p, q]
      · have p := s.keep u y; have q := s.keep v y; rw [a] at p; rw [b] at q; rw [p, q, Bool.xor_comm]
    intro x y
    cases x <;> cases y
    · rfl
    · exact k _
    · exact k _
    · exact s.keep _ _
/-- **1. The next forced act.** After the forced act {u, v}, a positive pair that every symmetry fixes is {u, v} again, or the new item with one of its own two makers. -/
theorem next {B : I → I → Bool} {u v : I} (o : Only B u v) (p q : Option I) (pos : after B u v p q = true) (fx : Fixed (after B u v) p q) :
    Same p q (some u) (some v) ∨ Same p q none (some u) ∨ Same p q none (some v) := by
  -- the new item with an old item t
  have key : ∀ t, xor (B u t) (B v t) = true → (∀ s : Sym B, s.to t = t) → t = u ∨ t = v := by
    intro t d ft
    have stay : ∀ s : Sym B, s.to u = u ∧ s.to v = v := by
      intro s
      rcases o.fixed s with f | ⟨a, b⟩
      · exact f
      · have k := s.keep u t; rw [a, ft s] at k; rw [k] at d; simp at d
    cases hu : B u t
    · rw [hu] at d; have d : B v t = true := by simpa using d
      rcases o.one v t d (fun s => .inl ⟨(stay s).2, ft s⟩) with ⟨a, b⟩ | ⟨_, b⟩
      · exact .inr b
      · exact .inl b
    · rcases o.one u t hu (fun s => .inl ⟨(stay s).1, ft s⟩) with ⟨_, b⟩ | ⟨a, b⟩
      · exact .inr b
      · exact .inl b
  cases p with
  | none =>
    cases q with
    | none => cases pos
    | some t =>
      have ft : ∀ s : Sym B, s.to t = t := fun s => by
        rcases fx (lift u v s (o.fixed s)) with ⟨_, b⟩ | ⟨a, _⟩
        · exact Option.some.inj b
        · cases a
      rcases key t pos ft with e | e
      · exact .inr (.inl (.inl ⟨rfl, by rw [e]⟩))
      · exact .inr (.inr (.inl ⟨rfl, by rw [e]⟩))
  | some t =>
    cases q with
    | none =>
      have ft : ∀ s : Sym B, s.to t = t := fun s => by
        rcases fx (lift u v s (o.fixed s)) with ⟨a, _⟩ | ⟨a, _⟩
        · exact Option.some.inj a
        · cases a
      rcases key t pos ft with e | e
      · exact .inr (.inl (.inr ⟨by rw [e], rfl⟩))
      · exact .inr (.inr (.inr ⟨by rw [e], rfl⟩))
    | some r =>
      have f : Fixed B t r := fun s => by
        rcases fx (lift u v s (o.fixed s)) with ⟨a, b⟩ | ⟨a, b⟩
        · exact .inl ⟨Option.some.inj a, Option.some.inj b⟩
        · exact .inr ⟨Option.some.inj a, Option.some.inj b⟩
      rcases o.one t r pos f with ⟨a, b⟩ | ⟨a, b⟩
      · exact .inl (.inl ⟨by rw [a], by rw [b]⟩)
      · exact .inl (.inr ⟨by rw [a], by rw [b]⟩)
/-- **2. It comes back.** The new item with its maker u makes an item that reads exactly as the other maker v (F13: [[a,b],b] is a). -/
theorem comes_back {B : I → I → Bool} (h : Other B) (u v : I) : ∀ z : Option I, after (after B u v) none (some u) none (some z) = after B u v (some v) z := by
  intro z; cases z with
  | none => simp only [after, h.silent, h.sym v u]; cases B u v <;> rfl
  | some x => simp only [after]; cases B u x <;> cases B v x <;> rfl
/-- two items with one row can be swapped; that is a symmetry -/
def swapTwins [DecidableEq I] {B : I → I → Bool} (h : Other B) (a b : I) (t : ∀ z, B a z = B b z) : Sym B where
  to := fun x => if x = a then b else if x = b then a else x
  inv := fun x => if x = a then b else if x = b then a else x
  left := fun x => by by_cases p : x = a <;> by_cases q : x = b <;> by_cases r : b = a <;> simp_all
  right := fun x => by by_cases p : x = a <;> by_cases q : x = b <;> by_cases r : b = a <;> simp_all
  keep := by
    have row : ∀ x z, B (if x = a then b else if x = b then a else x) z = B x z := by
      intro x z; by_cases p : x = a
      · simp [p, t z]
      · by_cases q : x = b
        · subst q; simp [p, t z]
        · simp [p, q]
    intro x y; rw [row, h.sym, row, h.sym]
/-- **3. The end.** If the second forced act is not a repeat, then after it no third one can be new: whatever is fixed and positive is that second act again. -/
theorem no_third [DecidableEq I] {B : I → I → Bool} (h : Other B) {u v : I} (o2 : Only (after B u v) none (some u)) (c d : Option (Option I))
    (pos : after (after B u v) none (some u) c d = true) (fx : Fixed (after (after B u v) none (some u)) c d) : Same c d (some none) (some (some u)) := by
  have h1 := after_other h u v
  have h2 := after_other h1 none (some u)
  have uv : u ≠ v := fun e => by have := o2.pos; simp only [after, h.silent, e] at this; cases this
  have twin : ∀ z, after (after B u v) none (some u) none z = after (after B u v) none (some u) (some (some v)) z := by
    intro z; cases z with
    | none => have := comes_back h u v (some v); simp only [after, h.silent] at this ⊢; rw [this]
    | some z => rw [comes_back h u v z]; rfl
  let s := swapTwins h2 none (some (some v)) twin
  have s0 : s.to none = some (some v) := rfl
  have moved : ∀ e : Option I, e ≠ some v → ¬ Fixed (after (after B u v) none (some u)) none (some e) := by
    intro e ne f
    rcases f s with ⟨a, _⟩ | ⟨a, _⟩
    · rw [s0] at a; cases a
    · rw [s0] at a; exact ne (Option.some.inj a).symm
  have turn : ∀ e : Option I, Fixed (after (after B u v) none (some u)) (some e) none → Fixed (after (after B u v) none (some u)) none (some e) := by
    intro e f s; rcases f s with ⟨x, y⟩ | ⟨x, y⟩
    · exact .inl ⟨y, x⟩
    · exact .inr ⟨y, x⟩
  have n1 : (none : Option I) ≠ some v := fun e => by cases e
  have n2 : some u ≠ some v := fun e => uv (Option.some.inj e)
  rcases next o2 c d pos fx with r | r | r
  · exact r
  · rcases r with ⟨a, b⟩ | ⟨a, b⟩
    · subst a; subst b; exact absurd fx (moved _ n1)
    · subst a; subst b; exact absurd (turn _ fx) (moved _ n1)
  · rcases r with ⟨a, b⟩ | ⟨a, b⟩
    · subst a; subst b; exact absurd fx (moved _ n2)
    · subst a; subst b; exact absurd (turn _ fx) (moved _ n2)
theorem order_free (B : I → I → Bool) (u v : I) : after B u v = after B v u := by
  funext x y; cases x <;> cases y <;> simp [after, Bool.xor_comm]
/-- **4. All of it.** Let {u, v} be forced, and then {p, q}. Either {p, q} is {u, v} again. Or it is the new item with one maker w, it gives back
the row of the other maker, and after it nothing but that same act can be forced. So no start forces more than two new items, or more than one new row. -/
theorem at_most_two [DecidableEq I] {B : I → I → Bool} (h : Other B) {u v : I} (o : Only B u v) {p q : Option I} (o2 : Only (after B u v) p q) :
    Same p q (some u) (some v) ∨ ∃ w w', Same w w' u v ∧ Same p q none (some w) ∧
      (∀ z : Option I, after (after B u v) none (some w) none (some z) = after B u v (some w') z) ∧
      (∀ c d, after (after B u v) none (some w) c d = true → Fixed (after (after B u v) none (some w)) c d → Same c d (some none) (some (some w))) := by
  have flip : ∀ {a b : Option I}, Same p q a b → Only (after B u v) a b := by
    intro a b s; rcases s with ⟨x, y⟩ | ⟨x, y⟩
    · subst x; subst y; exact o2
    · subst x; subst y
      exact ⟨by rw [(after_other h u v).sym]; exact o2.pos, fun s => (o2.fixed s).elim (fun e => .inl ⟨e.2, e.1⟩) (fun e => .inr ⟨e.2, e.1⟩),
        fun a b k f => (o2.one a b k f).elim (fun e => .inr e) (fun e => .inl e)⟩
  rcases next o p q o2.pos o2.fixed with r | r | r
  · exact .inl r
  · exact .inr ⟨u, v, .inl ⟨rfl, rfl⟩, r, comes_back h u v, no_third h (flip r)⟩
  · refine .inr ⟨v, u, .inr ⟨rfl, rfl⟩, r, ?_, ?_⟩
    · rw [order_free B u v]; exact comes_back h v u
    · have k := flip r; rw [order_free B u v] at k ⊢; exact no_third h k
/-- **5. With direction, nothing is ever forced.** If "u on v" and "v on u" are two acts, then whenever every symmetry fixes one, every symmetry fixes the other, and it is positive too.
So there is never exactly one. -/
theorem directed_never {B : I → I → Bool} (h : Other B) (u v : I) (pos : B u v = true) (fx : ∀ s : Sym B, s.to u = u ∧ s.to v = v) :
    B v u = true ∧ (∀ s : Sym B, s.to v = v ∧ s.to u = u) ∧ (v, u) ≠ (u, v) :=
  ⟨by rw [h.sym]; exact pos, fun s => ⟨(fx s).2, (fx s).1⟩, fun e => by
    have k : v = u := congrArg Prod.fst e
    rw [k, h.silent] at pos; cases pos⟩
/-- the smallest start with a forced act: x and y, other to each other (F2) -/
def two : Bool → Bool → Bool := fun a b => a != b
theorem two_other : Other two := ⟨by decide, by decide⟩
theorem two_forced : Only two false true :=
  ⟨rfl, fun s => by
    have k := s.keep false true
    revert k; generalize s.to false = a; generalize s.to true = b; revert a b; decide,
   fun a b k _ => by cases a <;> cases b <;> first | exact .inl ⟨rfl, rfl⟩ | exact .inr ⟨rfl, rfl⟩ | cases k⟩
#print axioms at_most_two
#print axioms two_forced
#print axioms directed_never
#print axioms next
#print axioms comes_back
#print axioms no_third
end Forced
