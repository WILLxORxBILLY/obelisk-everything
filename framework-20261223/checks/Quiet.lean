/-
Quiet.lean -- "a silent maker changes nothing", in place of four other demands. Lean 4.15.0 core only. No imports. No `sorry`.
Round 34 and steps 188, 196 put in: one table for both sides (the rule does not care which way one asks), no maker is preferred, the two of the start can change places (or: what a is to b, b is to a), and what is made is new to its makers.
Here asked is only `Quiet`: A SILENT MAKER CHANGES NOTHING. Let u and v make c. If u is silent to w, c is to w what v is to w; if v is silent to w, c is to w what u is to w. And the same for what w is to c. This is three of the four places of a table, the same everywhere; nothing is said of the fourth, a w that is other to both.
Two of the four clauses, `left_v` and `right_u`, do all the work, and with two answers give the other two (`Audit39.half_both_ways`, `half_gives_all`). So "both sides alike" and "no favourite" are not put in.
D a b is what a is to b, o is "silent". Put in as well: being other one way is enough to make something (`Audit39.only_two_way_make`).
1. `both_ways`     Let nothing be other to itself. If u is other to v, then v is other to u. For any number of answers. No start pair that can change places is asked.
                   Why: let u be other to v and v silent to u. Then v is silent to c = [u, v], and u is other to it. So c is to c what u is to c: other. c would be other to itself.
   `new_to_both`   and what is made is other to both its makers. So it is new to them; that need not be asked.
2. With two answers:  `line_two`  D a b = D b a.   `one_side`  what w is to c is what c is to w: a table for each side is one table.
   `itself`        "nothing is other to itself" need not be asked either, if what a thing makes WITH ITSELF is new to it (step 196's clause, for that one case). `other`: 1 and 2 together.
   `the_sum`       if besides the last place (w other to both) has one answer everywhere, also for c itself, it is no, and the rule is the sum (if c is left out, "yes" is possible: `Audit39.last_place_yes`). So no maker is preferred: `no_favourite`.
3. `one_rule`      any number of answers, a table L for one side and R for the other, silence changes nothing in either, and the two sides agree on made things in every start: then L = R, and the order of the makers does not matter. (B. Eckmann and P. Hilton, 1962.)
4. Each demand is needed. `without_quiet`: stone, paper, scissors.   `on_one_side`: asked on one side only.   `without_itself`: if a thing may be other to itself.
-/
namespace Quiet
variable {U A : Type}
/-- c is what u and v make, and a silent maker changes nothing -/
structure Quiet (o : A) (D : U → U → A) (u v c : U) : Prop where
  left_u : ∀ w, D u w = o → D c w = D v w
  left_v : ∀ w, D v w = o → D c w = D u w
  right_u : ∀ w, D w u = o → D w c = D w v
  right_v : ∀ w, D w v = o → D w c = D w u
/-! ## 1. Any number of answers -/
/-- **If u is other to v, then v is other to u.** -/
theorem both_ways {o : A} {D : U → U → A} (self : ∀ a, D a a = o) (makes : ∀ u v, D u v ≠ o → ∃ c, Quiet o D u v c) {u v : U} (uv : D u v ≠ o) : D v u ≠ o := fun vu => by
  obtain ⟨c, q⟩ := makes u v uv
  have uc : D u c = D u v := q.right_u u (self u)
  have vc : D v c = o := (q.right_v v (self v)).trans vu
  exact uv (uc.symm.trans ((q.left_v c vc).symm.trans (self c)))
/-- **What is made is other to both its makers.** To each it is what the other maker is. -/
theorem new_to_both {o : A} {D : U → U → A} (self : ∀ a, D a a = o) (makes : ∀ u v, D u v ≠ o → ∃ c, Quiet o D u v c) {u v c : U} (uv : D u v ≠ o) (q : Quiet o D u v c) :
    (D c u = D v u ∧ D c v = D u v ∧ D u c = D u v ∧ D v c = D v u) ∧ D c u ≠ o ∧ D c v ≠ o ∧ D u c ≠ o ∧ D v c ≠ o := by
  have a := q.left_u u (self u); have b := q.left_v v (self v); have a' := q.right_u u (self u); have b' := q.right_v v (self v)
  have vu := both_ways self makes uv
  exact ⟨⟨a, b, a', b'⟩, by rwa [a], by rwa [b], by rwa [a'], by rwa [b']⟩
/-! ## 2. Two answers -/
section
variable {D : U → U → Bool}
theorem line_two (self : ∀ a, D a a = false) (makes : ∀ u v, D u v = true → ∃ c, Quiet false D u v c) (a b : U) : D a b = D b a := by
  have key : ∀ a b, D a b = true → D b a = true := fun a b h => by
    have := both_ways self (fun u v uv => makes u v (by cases k : D u v with | true => rfl | false => exact absurd k uv)) (u := a) (v := b) (by rw [h]; decide)
    cases k : D b a with | true => rfl | false => exact absurd k this
  cases h : D a b with
  | true => exact (key a b h).symm
  | false => cases k : D b a with | false => rfl | true => rw [key b a k] at h; exact absurd h (by decide)
theorem one_side (self : ∀ a, D a a = false) (makes : ∀ u v, D u v = true → ∃ c, Quiet false D u v c) (c w : U) : D w c = D c w := line_two self makes w c
/-- what z makes with itself is new to it: not nothing, and not z again -/
def NewToItself (D : U → U → Bool) (z c : U) : Prop := D c z ≠ false ∧ D c z ≠ D z z
theorem itself (makes : ∀ z, D z z = true → ∃ c, NewToItself D z c) (z : U) : D z z = false := by
  cases h : D z z with
  | false => rfl
  | true => obtain ⟨c, a, b⟩ := makes z h; rw [h] at b; cases k : D c z with | false => exact absurd k a | true => exact absurd k b
/-- **What "other" needs.** A silent maker changes nothing; and what a thing makes with itself is new to it. -/
theorem other (makes : ∀ u v, D u v = true → ∃ c, Quiet false D u v c ∧ (u = v → NewToItself D u c)) :
    (∀ a, D a a = false) ∧ (∀ a b, D a b = D b a) ∧ ∀ u v c, D u v = true → Quiet false D u v c → D c u = true ∧ D c v = true := by
  have self := itself (D := D) fun z h => by obtain ⟨c, _, n⟩ := makes z z h; exact ⟨c, n rfl⟩
  have m : ∀ u v, D u v = true → ∃ c, Quiet false D u v c := fun u v h => (makes u v h).imp fun _ h => h.1
  have two := line_two self m
  exact ⟨self, two, fun u v c uv q => ⟨by rw [q.left_u u (self u), two]; exact uv, by rw [q.left_v v (self v)]; exact uv⟩⟩
/-- **The sum.** If the last place has one answer b everywhere, it is no. -/
theorem the_sum {m : U → U → U} {b : Bool} (self : ∀ a, D a a = false) (quiet : ∀ u v, D u v = true → Quiet false D u v (m u v)) (last : ∀ u v w, D u v = true → D u w = true → D v w = true → D (m u v) w = b)
    {u v : U} (uv : D u v = true) (w : U) : D (m u v) w = xor (D u w) (D v w) := by
  have two := line_two self fun u v h => ⟨m u v, quiet u v h⟩
  have q := quiet u v uv
  have no : b = false := by
    rw [← last u v (m u v) uv (by rw [q.right_u u (self u)]; exact uv) (by rw [q.right_v v (self v), two]; exact uv)]; exact self _
  cases a : D u w with
  | false => rw [q.left_u w a]; cases D v w <;> rfl
  | true => cases d : D v w with
    | false => rw [q.left_v w d, a]; rfl
    | true => rw [last u v w uv a d, no]; rfl
theorem no_favourite {m : U → U → U} {b : Bool} (self : ∀ a, D a a = false) (quiet : ∀ u v, D u v = true → Quiet false D u v (m u v)) (last : ∀ u v w, D u v = true → D u w = true → D v w = true → D (m u v) w = b)
    {u v : U} (uv : D u v = true) (w : U) : D (m u v) w = D (m v u) w := by
  have vu : D v u = true := by rw [line_two self fun u v h => ⟨m u v, quiet u v h⟩]; exact uv
  rw [the_sum self quiet last uv, the_sum self quiet last vu]; cases D u w <;> cases D v w <;> rfl
end
/-! ## 3. A table for each side -/
/-- **Two tables are one, and it prefers no maker.** `agree`: [u, v] against [p, q], opened from the one side first or from the other, for any four answers. -/
theorem one_rule {o : A} {L R : A → A → A} (l : ∀ s, L o s = s ∧ L s o = s) (r : ∀ s, R o s = s ∧ R s o = s) (agree : ∀ a b c d, L (R a b) (R c d) = R (L a c) (L b d)) :
    (∀ a b, L a b = R a b) ∧ (∀ a b, L a b = L b a) ∧ ∀ a b c, L (L a b) c = L a (L b c) := by
  have same : ∀ a b, L a b = R a b := fun a b => by have := agree a o o b; rwa [(r a).2, (r b).1, (l a).2, (l b).1] at this
  have turn : ∀ a b, L a b = R b a := fun a b => by have := agree o a b o; rwa [(r a).1, (r b).2, (l b).1, (l a).2] at this
  refine ⟨same, fun a b => (turn a b).trans (same b a).symm, fun a b c => ?_⟩
  have := agree a b o c; rwa [(r c).1, (l a).2, ← same, ← same] at this
/-! ## 4. Each demand is needed -/
/-- some thing of n can be looked for -/
instance someFin {n : Nat} (P : Fin n → Prop) [DecidablePred P] : Decidable (∃ x, P x) :=
  if h : ∀ x, ¬ P x then .isFalse fun ⟨x, k⟩ => h x k else .isTrue (Classical.byContradiction fun k => h fun x p => k ⟨x, p⟩)
/-- each beats the next -/
def ring (a b : Fin 3) : Bool := b == a + 1
/-- **Without it: stone, paper, scissors.** Nothing is other to itself, one table on both sides, no maker preferred, what is made is other to each maker one way or the other. But a silent maker does change something: u beats v, v is silent to u, and what they make beats u. -/
theorem without_quiet : (∀ a, ring a a = false) ∧ (∀ u v, ring u v = true → ∃ c, (∀ w, ring c w = !(ring u w || ring v w)) ∧ (∀ w, ring w c = !(ring w u || ring w v)) ∧ (ring c u = true ∨ ring u c = true) ∧ (ring c v = true ∨ ring v c = true)) ∧
    ring 0 1 = true ∧ ring 1 0 = false ∧ ¬ ∃ c, (∀ w, ring 0 w = false → ring c w = ring 1 w) ∧ (∀ w, ring 1 w = false → ring c w = ring 0 w) ∧ (∀ w, ring w 0 = false → ring w c = ring w 1) ∧ ∀ w, ring w 1 = false → ring w c = ring w 0 := by decide
/-- 0 is other to 1, and that is all -/
def arrow (a b : Fin 2) : Bool := a == 0 && b == 1
/-- **Asked on one side only,** a one-way difference stands: [0, 1] is 0 again as far as one asks it, and 1 again as far as one asks of it. -/
theorem on_one_side : (∀ a, arrow a a = false) ∧ arrow 0 1 = true ∧ arrow 1 0 = false ∧ (∀ u v, arrow u v = true → ∃ c, (∀ w, arrow u w = false → arrow c w = arrow v w) ∧ ∀ w, arrow v w = false → arrow c w = arrow u w) ∧
    ∀ u v, arrow u v = true → ∃ c, (∀ w, arrow w u = false → arrow w c = arrow w v) ∧ ∀ w, arrow w v = false → arrow w c = arrow w u := by decide
/-- by the rule "or": 0 is other to 1, and 2 is what they make -/
def orr (a b : Fin 3) : Bool := (a == 0 && b != 0) || (a == 2 && b != 0)
/-- **If a thing may be other to itself,** a one-way difference stands too. -/
theorem without_itself : orr 0 1 = true ∧ orr 1 0 = false ∧ orr 2 2 = true ∧ ∀ u v, orr u v = true → ∃ c, (∀ w, orr u w = false → orr c w = orr v w) ∧ (∀ w, orr v w = false → orr c w = orr u w) ∧ (∀ w, orr w u = false → orr w c = orr w v) ∧ ∀ w, orr w v = false → orr w c = orr w u := by decide
#print axioms both_ways
#print axioms new_to_both
#print axioms line_two
#print axioms other
#print axioms the_sum
#print axioms no_favourite
#print axioms one_rule
#print axioms without_quiet
#print axioms on_one_side
#print axioms without_itself
end Quiet
