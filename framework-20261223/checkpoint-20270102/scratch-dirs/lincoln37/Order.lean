/-
Order.lean -- can the turn come first, and "other" come out of it? For finished worlds, by meanings. Lean 4.15.0, core only. No `sorry`. Imports Turn.
Here "other" is not given at the start. Each thing u is a change: R u w is what u makes of w. When two results are the same is taken for granted, and that is a comparison too (`Audit37.lines_from_sameness`). Asked is (`Carry`)
  inj, onto   a change can be undone;
  carry       what a thing does moves along with it: if u changes v into R u v, then R u v does to the changed things what v did to them before (F19, the crossing).
And "u is other to w" is SAID to be: it matters in which order the two are done (`Other`).
1. `not_to_itself`, `both_ways`   F2's lines 1 and 2 are then in the words: a thing is the same as itself, and sameness goes both ways.
2. `changes`       u is other to w just when u changes what w does. Said in this way the two lines are not in the words: they follow from the carrying, and fail without it (`Audit37.changed_both_ways`, `without_the_carrying`).
                   So two others make something that is not the same as w, and silence makes nothing new.
   `keeps`         no change changes who is other to whom.
3. `is_world`      with "no maker is preferred" (`Fair`) this is a world of `Turn.lean`. So three of the four places of the table follow, and what is made is other to both its makers.
   `the_sum`       and with the answer no to the last question (`No`) the rule is the sum, in every world.
   `on_one_pair`   from one x and one y, "a change done twice is no change" does as well as `No`: all is the same to all as x, y or [x, y].
4. `back_again`    the other way: let the sum be given, and no two things the same to all. Then the turns meet `Carry`, `Fair` and `No`, and two things are other just when the order of their turns matters. So, by meanings, the two starts have the same finished worlds.
                   What tells them apart: how things were made (`Audit37.not_for_things`), and a world before all is made (`Audit37.before_the_first_making`).
5. Each demand is needed. `five_fair`: without `No` or "twice", one pair makes five things.   `five_twice`: with "twice" and without `Fair`, five again.   `eight`: `No` and "twice" without `Fair`.
-/
import Turn
namespace Order
open Turn
variable {U : Type} {R : U → U → U}
structure Carry (R : U → U → U) : Prop where
  inj : ∀ u a b, R u a = R u b → a = b
  onto : ∀ u b, ∃ a, R u a = b
  carry : ∀ u v w, R u (R v w) = R (R u v) (R u w)
/-- **the order matters** -/
def Other (R : U → U → U) (u w : U) : Prop := ¬ ∀ k, R u (R w k) = R w (R u k)
/-- a and b do the same -/
def Alike (R : U → U → U) (a b : U) : Prop := ∀ k, R a k = R b k
/-! ## 1. By what the words mean -/
theorem not_to_itself (a : U) : ¬ Other R a a := fun h => h fun _ => rfl
theorem both_ways {a b : U} (h : Other R a b) : Other R b a := fun g => h fun k => (g k).symm
/-! ## 2. From the carrying -/
/-- **u is other to w just when u changes what w does.** -/
theorem changes (c : Carry R) (u w : U) : Other R u w ↔ ¬ Alike R (R u w) w := by
  refine ⟨fun h a => h fun k => ?_, fun h g => h fun k => ?_⟩
  · rw [c.carry]; exact a _
  · obtain ⟨l, rfl⟩ := c.onto u k
    rw [← c.carry]; exact g l
theorem silence_makes_nothing (c : Carry R) {u w : U} (h : ¬ Other R u w) : Alike R (R u w) w := Classical.byContradiction fun n => h ((changes c u w).2 n)
/-- **No change changes who is other to whom.** -/
theorem keeps (c : Carry R) (u v w : U) : Other R (R u v) (R u w) ↔ Other R v w := by
  have e : ∀ a b k, R (R u a) (R (R u b) (R u k)) = R u (R a (R b k)) := fun a b k => by rw [← c.carry u b k, ← c.carry u a]
  refine ⟨fun h g => h fun k => ?_, fun h g => h fun k => ?_⟩
  · obtain ⟨l, rfl⟩ := c.onto u k
    rw [e, e, g l]
  · have := g (R u k); rw [e, e] at this; exact c.inj u _ _ this
theorem like_left {a b : U} (s : Alike R a b) (k : U) : Other R a k ↔ Other R b k := by
  refine ⟨fun h g => h fun l => ?_, fun h g => h fun l => ?_⟩
  · rw [s, s]; exact g l
  · rw [← s, ← s]; exact g l
theorem like_right {a b : U} (s : Alike R a b) (k : U) : Other R k a ↔ Other R k b :=
  ⟨fun h => both_ways ((like_left s k).1 (both_ways h)), fun h => both_ways ((like_left s k).2 (both_ways h))⟩
/-! ## 3. The world -/
open Classical in
/-- the answer as a bit -/
noncomputable def bit (R : U → U → U) (u w : U) : Bool := decide (Other R u w)
theorem bit_yes {u w : U} : bit R u w = true ↔ Other R u w := by simp [bit]
theorem bit_no {u w : U} : bit R u w = false ↔ ¬ Other R u w := by simp [bit]
theorem bit_eq {a b c d : U} (h : Other R a b ↔ Other R c d) : bit R a b = bit R c d := by simp only [bit]; exact decide_eq_decide.2 h
/-- no maker is preferred -/
def Fair (R : U → U → U) : Prop := ∀ u v, Other R u v → ∀ w, Other R (R u v) w ↔ Other R (R v u) w
/-- the answer no: what is other to both makers is not other to what they make -/
def No (R : U → U → U) : Prop := ∀ u v k, Other R u v → Other R u k → Other R v k → ¬ Other R (R u v) k
theorem turn_like (c : Carry R) (u w : U) : Alike R (T (bit R) R u w) (R u w) := by
  cases h : bit R u w with
  | true => rw [turn_other h]; exact fun _ => rfl
  | false => rw [turn_silent h]; exact fun k => (silence_makes_nothing c (bit_no.1 h) k).symm
theorem is_world (c : Carry R) (f : Fair R) : World (bit R) R where
  self := fun a => bit_no.2 (not_to_itself a)
  sym := fun _ _ => bit_eq ⟨both_ways, both_ways⟩
  keeps := fun u v w => bit_eq (((like_left (turn_like c u v) _).trans (like_right (turn_like c u w) _)).trans (keeps c u v w))
  fair := fun u v uv w => bit_eq (f u v (bit_yes.1 uv) w)
/-- what two others make is other to both, and does the same as neither -/
theorem new (c : Carry R) (f : Fair R) {u v : U} (uv : Other R u v) : Other R (R u v) u ∧ Other R (R u v) v ∧ ¬ Alike R (R u v) u ∧ ¬ Alike R (R u v) v := by
  obtain ⟨_, _, _, a, b⟩ := three_places (is_world c f) (bit_yes.2 uv)
  exact ⟨bit_yes.1 a, bit_yes.1 b, fun s => not_to_itself u ((like_left s u).1 (bit_yes.1 a)), fun s => not_to_itself v ((like_left s v).1 (bit_yes.1 b))⟩
/-- **The sum, in every world.** -/
theorem the_sum (c : Carry R) (f : Fair R) (n : No R) {u v : U} (uv : Other R u v) (k : U) : bit R (R u v) k = xor (bit R u k) (bit R v k) :=
  if_no (is_world c f) (fun u v k uv uk vk _ => bit_no.2 (n u v k (bit_yes.1 uv) (bit_yes.1 uk) (bit_yes.1 vk))) (bit_yes.2 uv) k
theorem on_one_pair (c : Carry R) (f : Fair R) (twice : ∀ u v, Alike R (R u (R u v)) v) {x y : U} (xy : Other R x y) :
    (∀ a, Of (bit R) R x y a → Same (bit R) a x ∨ Same (bit R) a y ∨ Same (bit R) a (R x y)) ∧
      ∀ u v k, Of (bit R) R x y u → Of (bit R) R x y v → Of (bit R) R x y k → bit R u v = true → bit R (R u v) k = xor (bit R u k) (bit R v k) := by
  refine one_pair (is_world c f) (fun u v k => bit_eq ?_) (bit_yes.2 xy)
  cases h : bit R u v with
  | false => rw [turn_silent h, turn_silent h]
  | true => rw [turn_other h]; exact (like_left (turn_like c u _) k).trans (like_left (twice u v) k)
/-! ## 4. The other way -/
section
variable {D : U → U → Bool} {m : U → U → U}
theorem row (sum : ∀ u v, D u v = true → ∀ k, D (m u v) k = xor (D u k) (D v k)) (u w k : U) : D (T D m u w) k = xor (D w k) (D u w && D u k) := by
  cases h : D u w with
  | true => rw [turn_other h, sum u w h]; cases D u k <;> cases D w k <;> rfl
  | false => rw [turn_silent h]; cases D w k <;> rfl
/-- **The sum gives it all back.** -/
theorem back_again (self : ∀ a, D a a = false) (sym : ∀ a b, D a b = D b a) (sum : ∀ u v, D u v = true → ∀ k, D (m u v) k = xor (D u k) (D v k)) (one : ∀ a b, Same D a b → a = b) :
    Carry (T D m) ∧ (∀ u w, D u w = true ↔ Other (T D m) u w) ∧ Fair (T D m) ∧ No (T D m) ∧ ∀ u w, T D m u (T D m u w) = w := by
  have r := row (D := D) (m := m) sum
  have s : ∀ u w k, D k (T D m u w) = xor (D k w) (D u w && D k u) := fun u w k => by rw [sym, r, sym w k, sym u k]
  have twice : ∀ u w, T D m u (T D m u w) = w := fun u w => one _ _ fun k => by
    rw [r, s, r, self]; cases D w k <;> cases D u w <;> cases D u k <;> rfl
  have c : Carry (T D m) := ⟨fun u a b h => by rw [← twice u a, h, twice], fun u b => ⟨_, twice u b⟩, fun u v w => one _ _ fun k => by
    simp only [r, s, self, sym v u, sym w u, sym w v]
    cases D w k <;> cases D v w <;> cases D v k <;> cases D u w <;> cases D u v <;> cases D u k <;> rfl⟩
  have o : ∀ u w, D u w = true ↔ Other (T D m) u w := fun u w => by
    refine ⟨fun h g => ?_, fun h => ?_⟩
    · have := congrArg (D · w) (g u)
      simp only [r, s, self, sym w u, h] at this
      exact absurd this (by decide)
    · cases e : D u w with
      | true => rfl
      | false =>
        refine absurd (fun k => one _ _ fun l => ?_) h
        simp only [r, s, sym w u, e]
        cases D k l <;> cases D w k <;> cases D w l <;> cases D u k <;> cases D u l <;> rfl
  refine ⟨c, o, fun u v uv w => ?_, fun u v k uv uk vk h => ?_, twice⟩
  · have e := (o u v).2 uv
    rw [← o, ← o, r, r, sym v u, e]; cases D u w <;> cases D v w <;> decide
  · have := (o _ _).2 h
    rw [r, (o _ _).2 uv, (o _ _).2 uk, (o _ _).2 vk] at this; cases this
end
/-! ## 5. Each demand is needed -/
/-- halfway from u to v, five things in a ring -/
def halfway (u v : Fin 5) : Fin 5 := 3 * (u + v)
/-- **Without `No` or "twice" one pair makes five.** -/
theorem five_fair : (∀ u a b, halfway u a = halfway u b → a = b) ∧ (∀ u v w, halfway u (halfway v w) = halfway (halfway u v) (halfway u w)) ∧ (∀ u v, halfway u v = halfway v u) ∧ (∀ u v, u ≠ v → Other halfway u v) ∧
    (halfway 0 1 = 3 ∧ halfway 0 3 = 4 ∧ halfway 1 3 = 2) ∧ halfway 0 (halfway 0 1) ≠ 1 ∧ Other halfway (halfway 0 1) 2 := by unfold Other; decide
/-- v on the other side of u -/
def mirror (u v : Fin 5) : Fin 5 := 2 * u - v
/-- **Without `Fair` one pair makes five, though twice is no change.** -/
theorem five_twice : (∀ u v w, mirror u (mirror v w) = mirror (mirror u v) (mirror u w)) ∧ (∀ u v, mirror u (mirror u v) = v) ∧ (∀ u v, u ≠ v → Other mirror u v) ∧
    (mirror 0 1 = 4 ∧ mirror 1 0 = 2 ∧ mirror 1 4 = 3) ∧ Other mirror (mirror 0 1) 2 ∧ ¬ Other mirror (mirror 1 0) 2 := by unfold Other; decide
def mirror8 (u v : Fin 8) : Fin 8 := 2 * u - v
/-- `No` and "twice" without `Fair`: what 0 and 1 make is silent to 1, and what 1 and 0 make is not -/
theorem eight : (∀ u v w, mirror8 u (mirror8 v w) = mirror8 (mirror8 u v) (mirror8 u w)) ∧ (∀ u v, mirror8 u (mirror8 u v) = v) ∧ No mirror8 ∧ Other mirror8 0 1 ∧ ¬ Other mirror8 (mirror8 0 1) 1 ∧ Other mirror8 (mirror8 1 0) 1 := by unfold No Other; decide +kernel
end Order
#print axioms Order.not_to_itself
#print axioms Order.both_ways
#print axioms Order.changes
#print axioms Order.keeps
#print axioms Order.is_world
#print axioms Order.new
#print axioms Order.the_sum
#print axioms Order.on_one_pair
#print axioms Order.back_again
#print axioms Order.five_fair
#print axioms Order.five_twice
#print axioms Order.eight
