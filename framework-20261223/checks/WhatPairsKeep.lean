/-! # What turns of pairs keep. Lean 4.15.0, core only. Agent-written, Dec 31, 2026. (CHAIN step 222)
Meanings: two of them can be other or silent; two others x, y have a third, x + y. An amount f for each meaning, added up over all things there are. When does a rule for two others keep the sum?
1. `only_the_count`: if the turn (x becomes x + y, y stays) keeps it, for all things of some kind that can be there, then f is the same for any two others of them. So f is the same all along things linked by "other"
(`along`). `apart_is_silent`: things that a kept amount tells apart are silent to each other. `one_count`: if every meaning can be there, one number stands for all things that are other to anything: how many there are.
2. `nine_rules`: the same for every rule for two others that reads the two only and names nothing. Such a rule sends each of the two to one of x, y, x + y, the same way for all pairs. Of the nine, one does nothing and one swaps the two; those keep every f. The other seven keep the count only. 3. `bare_keeps_nothing`. 4. `pairs_too`. 5. `made_is_kept`. -/
namespace WhatPairsKeep
structure Meanings where
  V : Type
  add : V → V → V
  other : V → V → Prop
  comm : ∀ x y, add x y = add y x
  back : ∀ x y, add x (add x y) = y
  sym : ∀ {x y}, other x y → other y x
  third : ∀ {x y}, other x y → other x (add x y)
variable (M : Meanings) (f : M.V → Int)
theorem only_the_count (there : M.V → Prop) (kept : ∀ x y, there x → there y → M.other x y → f x + f y = f (M.add x y) + f y) {x y : M.V} (hx : there x) (hy : there y) (h : M.other x y) : f x = f y := by
  have a := kept x y hx hy h
  have b := kept y x hy hx (M.sym h)
  rw [M.comm y x] at b
  omega
inductive Linked : M.V → M.V → Prop
  | here (x) : Linked x x
  | on {x y z} : Linked x y → M.other y z → Linked x z
theorem along (same : ∀ {x y}, M.other x y → f x = f y) {x y : M.V} (h : Linked M x y) : f x = f y := by
  induction h with
  | here => rfl
  | on _ o ih => exact ih.trans (same o)
inductive Pick | first | second | third
def Pick.of : Pick → M.V → M.V → M.V
  | .first, x, _ => x
  | .second, _, y => y
  | .third, x, y => M.add x y
theorem nine_rules (p q : Pick) (kept : ∀ x y, M.other x y → f x + f y = f (p.of M x y) + f (q.of M x y)) :
    (p = .first ∧ q = .second) ∨ (p = .second ∧ q = .first) ∨ ∀ {x y}, M.other x y → f x = f y := by
  have main : ∀ {x y}, M.other x y → (f x + f y = f (p.of M x y) + f (q.of M x y)) ∧ (f y + f x = f (p.of M y x) + f (q.of M y x)) ∧
      (f x + f (M.add x y) = f (p.of M x (M.add x y)) + f (q.of M x (M.add x y))) := fun h => ⟨kept _ _ h, kept _ _ (M.sym h), kept _ _ (M.third h)⟩
  cases p <;> cases q <;> first
    | exact Or.inl ⟨rfl, rfl⟩
    | exact Or.inr (Or.inl ⟨rfl, rfl⟩)
    | (refine Or.inr (Or.inr ?_); intro x y h; obtain ⟨a, b, c⟩ := main h; simp only [Pick.of, M.back, M.comm y x] at a b c; omega)
/-- the rule that does nothing and the swap keep every amount -/
theorem these_keep_all (x y : M.V) : f x + f y = f (Pick.first.of M x y) + f (Pick.second.of M x y) ∧ f x + f y = f (Pick.second.of M x y) + f (Pick.first.of M x y) :=
  ⟨rfl, Int.add_comm _ _⟩
/-- **What a kept amount tells apart is silent to each other.** If the turn keeps f, and f is not the same at x and y, then x and y are not other. So if a direction is kept, things that go different ways do nothing to each other. -/
theorem apart_is_silent (there : M.V → Prop) (kept : ∀ x y, there x → there y → M.other x y → f x + f y = f (M.add x y) + f y) {x y : M.V} (hx : there x) (hy : there y) (d : f x ≠ f y) : ¬ M.other x y :=
  fun h => d (only_the_count M f there kept hx hy h)
/-- **One count.** `both`: the comparison goes through a sum (F8). Two meanings that are each other to something have a common one that both are other to. So if every meaning can be there, f is one and the same on all things that are other to anything. -/
theorem common (both : ∀ x y z, M.other x (M.add y z) ↔ (M.other x y ∧ ¬ M.other x z) ∨ (¬ M.other x y ∧ M.other x z)) {x y : M.V} (hx : ∃ z, M.other x z) (hy : ∃ z, M.other y z) : ∃ z, M.other x z ∧ M.other y z := by
  obtain ⟨a, ha⟩ := hx
  obtain ⟨b, hb⟩ := hy
  rcases Classical.em (M.other y a) with h | h
  · exact ⟨a, ha, h⟩
  rcases Classical.em (M.other x b) with k | k
  · exact ⟨b, k, hb⟩
  exact ⟨M.add a b, (both x a b).2 (Or.inl ⟨ha, k⟩), (both y a b).2 (Or.inr ⟨h, hb⟩)⟩
theorem one_count (both : ∀ x y z, M.other x (M.add y z) ↔ (M.other x y ∧ ¬ M.other x z) ∨ (¬ M.other x y ∧ M.other x z))
    (kept : ∀ x y, M.other x y → f x + f y = f (M.add x y) + f y) {x y : M.V} (hx : ∃ z, M.other x z) (hy : ∃ z, M.other y z) : f x = f y := by
  obtain ⟨z, a, b⟩ := common M both hx hy
  have k := fun x y => only_the_count M f (fun _ => True) (fun x y _ _ h => kept x y h) (x := x) (y := y) trivial trivial
  exact (k x z a).trans (k y z b).symm
/-- **3. The bare register: a firing adds x + y, and both makers stay (decision 2).** If that keeps the sum, f is nothing at x, at y and at x + y, for any two others. So no amount is kept that is something at a thing that is other to anything. -/
theorem bare_keeps_nothing (kept : ∀ x y, M.other x y → f x + f y = f x + f y + f (M.add x y)) {x y : M.V} (h : M.other x y) : f x = 0 ∧ f y = 0 ∧ f (M.add x y) = 0 := by
  have a := kept x y h
  have b := kept x _ (M.third h)
  have c := kept y _ (M.third (M.sym h))
  rw [M.back] at b c
  omega
/-- **4. Sums over pairs keep no more.** g reads two things; it is added up over all pairs there are. If the turn keeps that with only x and y there, and with any third thing w there, then g (x, w) = g (y, w) for any two others x, y. -/
theorem pairs_too (g : M.V → M.V → Int) (two : ∀ x y, M.other x y → g x y = g (M.add x y) y)
    (three : ∀ x y w, M.other x y → g x y + g x w + g y w = g (M.add x y) y + g (M.add x y) w + g y w) {x y : M.V} (h : M.other x y) (w : M.V) : g x w = g y w := by
  have a := two x y h
  have b := three x y w h
  have c := two y x (M.sym h)
  have d := three y x w (M.sym h)
  rw [M.comm y x] at c d
  omega
/-- **5. What the turns do keep: all that can be made.** `Made S m`: m comes from the things in S by adding, as often as one likes. With the turner there, a turn changes nothing in that. So all that is read off it is kept: how many independent things there are, and the table of "other" on them. -/
inductive Made (S : M.V → Prop) : M.V → Prop
  | here {m} : S m → Made S m
  | add {m n} : Made S m → Made S n → Made S (M.add m n)
theorem all_from {S T : M.V → Prop} (h : ∀ m, S m → Made M T m) {m : M.V} (p : Made M S m) : Made M T m := by
  induction p with
  | here s => exact h _ s
  | add _ _ a b => exact .add a b
theorem made_is_kept (R : M.V → Prop) (x y m : M.V) : Made M (fun a => a = x ∨ a = y ∨ R a) m ↔ Made M (fun a => a = M.add x y ∨ a = y ∨ R a) m := by
  constructor
  · refine all_from M fun a h => ?_
    rcases h with rfl | rfl | r
    · have e : a = M.add y (M.add a y) := by rw [M.comm a y, M.back]
      rw [e]; exact .add (.here (Or.inr (Or.inl rfl))) (.here (Or.inl (by rw [← e])))
    · exact .here (Or.inr (Or.inl rfl))
    · exact .here (Or.inr (Or.inr r))
  · refine all_from M fun a h => ?_
    rcases h with rfl | rfl | r
    · exact .add (.here (Or.inl rfl)) (.here (Or.inr (Or.inl rfl)))
    · exact .here (Or.inr (Or.inl rfl))
    · exact .here (Or.inr (Or.inr r))
end WhatPairsKeep
#print axioms WhatPairsKeep.only_the_count
#print axioms WhatPairsKeep.along
#print axioms WhatPairsKeep.nine_rules
#print axioms WhatPairsKeep.these_keep_all
#print axioms WhatPairsKeep.bare_keeps_nothing
#print axioms WhatPairsKeep.pairs_too
#print axioms WhatPairsKeep.made_is_kept
#print axioms WhatPairsKeep.apart_is_silent
#print axioms WhatPairsKeep.common
#print axioms WhatPairsKeep.one_count
