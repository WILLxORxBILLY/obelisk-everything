/-
NoneToSpare.lean -- is the list of step 204 as short as it can be? Lean 4.15.0 core only. No `sorry`. Imports OwnWays.
Agent-written, Dec 31, 2026 (Maldacena session). Step 208. Step 204 asks: something is other to something; what two others make goes by a rule of their own, without names, on both sides; it is new to both; four ways or more are allowed.
1. `exactly`    With four ways allowed, the worlds that meet the list are just these: nothing is other to itself; what a is to b, b is to a; a thing is other to all it is other to in one way; and any two others have a thing there that is their sum. So the list says that and no more.
2. None of its clauses can be left out. For each there is a world of one, two or three things that meets all the others, with four ways allowed, and is not of that kind:
   `without_not_nothing`  one of two things is other to itself, and with itself makes nothing.
   `without_not_first`, `without_not_second`   two things, and what they make is one of them again: nothing is ever made.
   `without_itself`       one thing, other to itself.                 `without_one_way`   two things, the one other to the other, and not back; nothing is made.
   `without_left`, `without_right`   three things each; only what others are to c, or only what c is to others, goes by a rule.
   `without_no_names`     three things, three ways.
   `without_something`    all silent: then the list asks for nothing.
   That four ways are allowed can not be left out: `OwnWays.two_ways_only`; three: side by side (step 188); one: stone, paper, scissors (step 188).
-/
import OwnWays
namespace NoneToSpare
open OwnWays
variable {U A : Type} [DecidableEq A] {o : A}
/-- the rules without names, for four ways or more: k for (silent, r), l for (s, silent), m for the same way twice, j for two different ways: none, the first, the second -/
def sort (o : A) (k l m : Bool) (j : Fin 3) (s r : A) : A :=
  if s = o then (if r = o then o else if k then r else o) else if r = o then (if l then s else o) else if s = r then (if m then s else o) else if j = 0 then o else if j = 1 then s else r
omit [DecidableEq A] in
theorem swap_o {p q : A} (p0 : p ≠ o) (q0 : q ≠ o) : swap p q o = o := swap_n (Ne.symm p0) (Ne.symm q0)
omit [DecidableEq A] in
theorem swap_swap (p q s : A) : swap p q (swap p q s) = s := by
  rcases Classical.em (s = p) with h | h
  · rw [h, swap_l, swap_r]
  · rcases Classical.em (s = q) with k | k
    · rw [k, swap_r, swap_l]
    · rw [swap_n h k, swap_n h k]
omit [DecidableEq A] in
theorem swap_eq {p q s r : A} : swap p q s = swap p q r ↔ s = r := ⟨fun h => by rw [← swap_swap p q s, h, swap_swap], fun h => by rw [h]⟩
theorem swap_eq_o {p q s : A} (p0 : p ≠ o) (q0 : q ≠ o) : swap p q s = o ↔ s = o := by
  constructor
  · intro h; exact swap_eq.1 (h.trans (swap_o p0 q0).symm)
  · intro h; rw [h, swap_o p0 q0]
/-- they name no way -/
theorem nameless (k l m : Bool) (j : Fin 3) : Nameless o (sort o k l m j) := fun p q p0 q0 s r => by
  have so := swap_o (o := o) p0 q0
  unfold sort
  by_cases a : s = o <;> by_cases b : r = o <;> by_cases c : s = r <;> cases k <;> cases l <;> cases m <;> by_cases d : j = 0 <;> by_cases e : j = 1 <;>
    simp [swap_eq_o p0 q0, swap_eq, a, b, c, d, e, so]
/-- the sum: a silent maker changes nothing, the same way twice is none; (two different ways do not meet) -/
def sum (o : A) : A → A → A := sort o true true false 0
/-- **Exactly these worlds.** -/
theorem exactly {D : U → U → A} {p q r d : A} (h3 : Three o p q r) (d0 : d ≠ o) (dp : d ≠ p) (dq : d ≠ q) (dr : d ≠ r) :
    World o D ↔ (∀ a, D a a = o) ∧ (∀ a b, D a b = D b a) ∧ (∀ u v w, D u w ≠ o → D v w ≠ o → D u w = D v w) ∧ ∀ u v, D u v ≠ o → ∃ c, ∀ w, D c w = sum o (D u w) (D v w) := by
  constructor
  · intro W
    obtain ⟨a, b, k⟩ := own_ways h3 W
    have f : ∀ u v w, D u w ≠ o → D v w ≠ o → D u w = D v w := fun u v w => four h3 d0 dp dq dr W
    refine ⟨a, b, f, fun u v uv => ?_⟩
    obtain ⟨c, t, s, m⟩ := W u v uv
    refine ⟨c, fun w => ?_⟩
    obtain ⟨k1, k2, k3, _⟩ := k u v c t s uv m w
    unfold sum sort
    by_cases x : D u w = o
    · by_cases y : D v w = o
      · rw [k1 y]; simp [x, y]
      · rw [k2 x]; simp [x, y]
    · by_cases y : D v w = o
      · rw [k1 y]; simp [x, y]
      · have e := f u v w x y; rw [k3 e]; simp [x, y, e]
  · intro ⟨a, b, _, g⟩ u v uv
    obtain ⟨c, h⟩ := g u v uv
    have cu : D c u = D u v := by rw [h, a u, b v u]; simp [sum, sort, uv]
    have cv : D c v = D u v := by rw [h, a v]; simp [sum, sort, uv]
    exact ⟨c, sum o, sum o, h, fun w => by rw [b w c, h, b u w, b v w], nameless _ _ _ _, nameless _ _ _ _, fun e => uv (cu.symm.trans e.1), fun e => uv ((cu.symm.trans e.1).trans (a u)), fun e => uv ((cv.symm.trans e.2).trans (a v))⟩
/-! ## No clause can be left out. Answers 0 to 4: silent and four ways. -/
/-- some thing of n can be looked for -/
instance someFin {n : Nat} (P : Fin n → Prop) [DecidablePred P] : Decidable (∃ x, P x) :=
  if h : ∀ x, ¬ P x then .isFalse fun ⟨x, k⟩ => h x k else .isTrue (Classical.byContradiction fun k => h fun x p => k ⟨x, p⟩)
instance someBool (P : Bool → Prop) [DecidablePred P] : Decidable (∃ x, P x) :=
  if h : P true ∨ P false then .isTrue (h.elim (fun p => ⟨_, p⟩) fun p => ⟨_, p⟩) else .isFalse fun ⟨x, p⟩ => h (by cases x; exact .inr p; exact .inl p)
abbrev Left {n : Nat} (D : Fin n → Fin n → Fin 5) (u v c : Fin n) : Prop := ∃ k l m : Bool, ∃ j : Fin 3, ∀ w, D c w = sort 0 k l m j (D u w) (D v w)
abbrev Right {n : Nat} (D : Fin n → Fin n → Fin 5) (u v c : Fin n) : Prop := ∃ k l m : Bool, ∃ j : Fin 3, ∀ w, D w c = sort 0 k l m j (D w u) (D w v)
abbrev NotNothing {n : Nat} (D : Fin n → Fin n → Fin 5) (u v c : Fin n) : Prop := ¬ (D c u = 0 ∧ D c v = 0)
abbrev NotFirst {n : Nat} (D : Fin n → Fin n → Fin 5) (u v c : Fin n) : Prop := ¬ (D c u = D u u ∧ D c v = D u v)
abbrev NotSecond {n : Nat} (D : Fin n → Fin n → Fin 5) (u v c : Fin n) : Prop := ¬ (D c u = D v u ∧ D c v = D v v)
/-- read a small world from its lines -/
def read {n : Nat} (l : List (List (Fin 5))) (a b : Fin n) : Fin 5 := (l.getD a.1 []).getD b.1 0
def D1 : Fin 2 → Fin 2 → Fin 5 := read [[0, 0], [0, 1]]
theorem without_not_nothing : (∀ u v, D1 u v ≠ 0 → ∃ c, Left D1 u v c ∧ Right D1 u v c ∧ NotFirst D1 u v c ∧ NotSecond D1 u v c) ∧ D1 1 1 = 1 := by decide
def D2 : Fin 2 → Fin 2 → Fin 5 := read [[0, 1], [1, 0]]
theorem without_not_first : (∀ u v, D2 u v ≠ 0 → ∃ c, Left D2 u v c ∧ Right D2 u v c ∧ NotNothing D2 u v c ∧ NotSecond D2 u v c) ∧ D2 0 1 = 1 ∧ ¬ ∃ c, ∀ w, D2 c w = sum 0 (D2 0 w) (D2 1 w) := by decide
theorem without_not_second : (∀ u v, D2 u v ≠ 0 → ∃ c, Left D2 u v c ∧ Right D2 u v c ∧ NotNothing D2 u v c ∧ NotFirst D2 u v c) ∧ D2 0 1 = 1 ∧ ¬ ∃ c, ∀ w, D2 c w = sum 0 (D2 0 w) (D2 1 w) := by decide
def D3 : Fin 1 → Fin 1 → Fin 5 := read [[1]]
theorem without_itself : (∀ u v, u ≠ v → D3 u v ≠ 0 → ∃ c, Left D3 u v c ∧ Right D3 u v c ∧ NotNothing D3 u v c ∧ NotFirst D3 u v c ∧ NotSecond D3 u v c) ∧ D3 0 0 = 1 := by decide
def D4 : Fin 2 → Fin 2 → Fin 5 := read [[0, 1], [0, 0]]
theorem without_one_way : (∀ u v, D4 u v ≠ 0 → D4 v u ≠ 0 → ∃ c, Left D4 u v c ∧ Right D4 u v c ∧ NotNothing D4 u v c ∧ NotFirst D4 u v c ∧ NotSecond D4 u v c) ∧ D4 0 1 = 1 ∧ D4 1 0 = 0 := by decide
def D5 : Fin 3 → Fin 3 → Fin 5 := read [[4, 0, 4], [3, 0, 3], [1, 0, 1]]
theorem without_left : (∀ u v, D5 u v ≠ 0 → ∃ c, Right D5 u v c ∧ NotNothing D5 u v c ∧ NotFirst D5 u v c ∧ NotSecond D5 u v c) ∧ D5 0 0 = 4 := by decide
def D6 : Fin 3 → Fin 3 → Fin 5 := read [[0, 1, 2], [1, 0, 2], [1, 1, 0]]
theorem without_right : (∀ u v, D6 u v ≠ 0 → ∃ c, Left D6 u v c ∧ NotNothing D6 u v c ∧ NotFirst D6 u v c ∧ NotSecond D6 u v c) ∧ D6 0 2 = 2 ∧ D6 2 0 = 1 := by decide
def D7 : Fin 3 → Fin 3 → Fin 5 := read [[0, 1, 2], [1, 0, 0], [3, 0, 0]]
/-- each pair has its own rule on each side, but it may name ways: alike in, alike out -/
theorem without_no_names : (∀ u v, D7 u v ≠ 0 → ∃ c, (∀ w w', D7 u w = D7 u w' → D7 v w = D7 v w' → D7 c w = D7 c w') ∧ (∀ w w', D7 w u = D7 w' u → D7 w v = D7 w' v → D7 w c = D7 w' c) ∧
    NotNothing D7 u v c ∧ NotFirst D7 u v c ∧ NotSecond D7 u v c) ∧ D7 0 2 = 2 ∧ D7 2 0 = 3 := by decide
omit [DecidableEq A] in
/-- all silent: nothing is asked, and nothing is made -/
theorem without_something : World o (fun _ _ : U => o) := fun _ _ h => (h rfl).elim
#print axioms nameless
#print axioms exactly
#print axioms without_not_nothing
#print axioms without_left
#print axioms without_right
#print axioms without_no_names
#print axioms without_something
end NoneToSpare
