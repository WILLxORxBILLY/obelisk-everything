/-
Own.lean -- a pair sees the world by its own two probes. Lean 4.15.0 core only. No `sorry`. Any world, closed or not, any number of pairs, endless too.
F3: q_a(x) = D(a, x). The law asks everything present, but only by the two queries of the pair. (Not P2: P2 has the pair itself as its only probes.) Then anything present is of one of four kinds:
like u, like v, other to both, silent to both. The first two are always there (u and v themselves). So two questions are left:
is something other to both there? is something silent to both there?
-/
import Start
namespace Own
open Bit Start
variable {V : Type} {add : V → V → V} {B : V → V → Bool}
/-- the two questions a pair can ask of the world -/
def Both (B : V → V → Bool) (M : V → Prop) (u v : V) : Prop := ∃ w, M w ∧ B u w = true ∧ B v w = true
def Neither (B : V → V → Bool) (M : V → Prop) (u v : V) : Prop := ∃ w, M w ∧ B u w = false ∧ B v w = false
/-- a law that reads the world by the pair's own probes, one rule f for every pair (names do not matter), whether and not how many -/
def OwnProbes (B : V → V → Bool) (L : (V → Prop) → V → V → Prop) : Prop := ∃ f : Prop → Prop → Prop, ∀ M u v, B u v = true → (L M u v ↔ f (Both B M u v) (Neither B M u v))
/-- at the world M some other pair that is present may act -/
def ActsAt (B : V → V → Bool) (L : (V → Prop) → V → V → Prop) (M : V → Prop) : Prop := ∃ p q, M p ∧ M q ∧ B p q = true ∧ L M p q
/-- add a bystander: something silent to everything -/
def plus (M : V → Prop) (s : V) : V → Prop := fun w => M w ∨ w = s
/-- **Four small starts decide every world.** The starts: x, y; x, y, x+y; and each of these with a bystander. If the law acts at these four, then in every world every other pair may act, both ways round. -/
theorem four_starts (R : Rules add B) {u v s : V} (uv : B u v = true) (sil : ∀ w, B w s = false) (L : (V → Prop) → V → V → Prop) (o : OwnProbes B L)
    (a1 : ActsAt B L (two u v)) (a2 : ActsAt B L (three add u v)) (a3 : ActsAt B L (plus (two u v) s)) (a4 : ActsAt B L (plus (three add u v) s)) :
    ∀ M x y, B x y = true → L M x y := by
  obtain ⟨f, hf⟩ := o
  obtain ⟨vu, uz, vz, zu, zv⟩ := reads R uv
  have ss : ∀ w, B s w = false := fun w => by rw [R.sym]; exact sil w
  -- in a world of two: nothing other to both, nothing silent to both
  have t2 : ∀ p q, two u v p → two u v q → B p q = true → ¬ Both B (two u v) p q ∧ ¬ Neither B (two u v) p q := by
    rintro p q (hp | hp) (hq | hq) pq <;> subst hp <;> subst hq <;> first
      | (rw [R.silent] at pq; cases pq)
      | (constructor <;> rintro ⟨w, h | h, a, b⟩ <;> subst h <;> simp_all [R.silent])
  -- in a world of three: the third is other to both, nothing is silent to both
  have t3 : ∀ p q, three add u v p → three add u v q → B p q = true → Both B (three add u v) p q ∧ ¬ Neither B (three add u v) p q := by
    have U : three add u v u := .inl rfl
    have W : three add u v v := .inr (.inl rfl)
    have Z : three add u v (add u v) := .inr (.inr rfl)
    have no : ∀ p q, three add u v p → three add u v q → B p q = true → ¬ Neither B (three add u v) p q := by
      rintro p q (hp | hp | hp) (hq | hq | hq) pq ⟨w, h | h | h, a, b⟩ <;> subst hp <;> subst hq <;> subst h <;> simp_all [R.silent]
    rintro p q hp hq pq
    refine ⟨?_, no p q hp hq pq⟩
    rcases hp with hp | hp | hp <;> rcases hq with hq | hq | hq <;> subst hp <;> subst hq
    · rw [R.silent] at pq; cases pq
    · exact ⟨_, Z, uz, vz⟩
    · exact ⟨_, W, uv, zv⟩
    · exact ⟨_, Z, vz, uz⟩
    · rw [R.silent] at pq; cases pq
    · exact ⟨_, U, vu, zu⟩
    · exact ⟨_, W, zv, uv⟩
    · exact ⟨_, U, zu, vu⟩
    · rw [R.silent] at pq; cases pq
  -- a bystander is in no other pair; it is silent to both; it is not other to both
  have old : ∀ (M : V → Prop) p q, plus M s p → plus M s q → B p q = true → M p ∧ M q := by
    rintro M p q (hp | hp) (hq | hq) pq
    · exact ⟨hp, hq⟩
    · subst hq; rw [sil] at pq; cases pq
    · subst hp; rw [ss] at pq; cases pq
    · subst hp; rw [ss] at pq; cases pq
  have by_n : ∀ (M : V → Prop) p q, Neither B (plus M s) p q := fun M p q => ⟨s, .inr rfl, sil p, sil q⟩
  have by_b : ∀ (M : V → Prop) p q, Both B (plus M s) p q ↔ Both B M p q := fun M p q => by
    constructor
    · rintro ⟨w, h | h, a, b⟩
      · exact ⟨w, h, a, b⟩
      · subst h; rw [sil] at a; cases a
    · rintro ⟨w, h, a, b⟩; exact ⟨w, .inl h, a, b⟩
  have no : ∀ {p : Prop}, ¬ p → p = False := fun h => propext ⟨h, False.elim⟩
  have yes : ∀ {p : Prop}, p → p = True := fun h => propext ⟨fun _ => trivial, fun _ => h⟩
  have f00 : f False False := by
    obtain ⟨p, q, hp, hq, pq, l⟩ := a1
    have k := (hf _ p q pq).mp l; have t := t2 p q hp hq pq; rw [no t.1, no t.2] at k; exact k
  have f10 : f True False := by
    obtain ⟨p, q, hp, hq, pq, l⟩ := a2
    have k := (hf _ p q pq).mp l; have t := t3 p q hp hq pq; rw [yes t.1, no t.2] at k; exact k
  have f01 : f False True := by
    obtain ⟨p, q, hp, hq, pq, l⟩ := a3
    have k := (hf _ p q pq).mp l; have m := old _ p q hp hq pq
    rw [propext (by_b _ p q), no (t2 p q m.1 m.2 pq).1, yes (by_n _ p q)] at k; exact k
  have f11 : f True True := by
    obtain ⟨p, q, hp, hq, pq, l⟩ := a4
    have k := (hf _ p q pq).mp l; have m := old _ p q hp hq pq
    rw [propext (by_b _ p q), yes (t3 p q m.1 m.2 pq).1, yes (by_n _ p q)] at k; exact k
  intro M x y xy
  refine (hf M x y xy).mpr ?_
  by_cases a : Both B M x y <;> by_cases b : Neither B M x y
  · rw [yes a, yes b]; exact f11
  · rw [yes a, no b]; exact f10
  · rw [no a, yes b]; exact f01
  · rw [no a, no b]; exact f00
/-- there is always a silent meaning to serve as bystander: u + u (F6, F7) -/
theorem bystander (R : Rules add B) (u : V) : ∀ w, B w (add u u) = false := fun w => by rw [R.addR]; cases B w u <;> rfl
/-- the four starts are four different cases: what an other pair sees there is no/no, yes/no, no/yes, yes/yes. So none of them can be left out: the law that says "no" in one case only is an own-probe law. -/
def allBut (B : V → V → Bool) (c d : Prop) : (V → Prop) → V → V → Prop := fun M x y => ¬ ((Both B M x y ↔ c) ∧ (Neither B M x y ↔ d))
theorem allBut_own (B : V → V → Bool) (c d : Prop) : OwnProbes B (allBut B c d) := ⟨fun a b => ¬ ((a ↔ c) ∧ (b ↔ d)), fun _ _ _ _ => Iff.rfl⟩
/-- "act unless something other to both is there" (on one pair, and only there, this is `noCopy`) does nothing at x, y, x+y -/
theorem frozen_at_three (R : Rules add B) {u v : V} (uv : B u v = true) (L : (V → Prop) → V → V → Prop) (h : ∀ M x y, B x y = true → (L M x y ↔ ¬ Both B M x y)) : ¬ ActsAt B L (three add u v) := by
  obtain ⟨vu, uz, vz, zu, zv⟩ := reads R uv
  rintro ⟨p, q, hp, hq, pq, l⟩
  refine (h _ p q pq).mp l ?_
  rcases hp with hp | hp | hp <;> rcases hq with hq | hq | hq <;> subst hp <;> subst hq
  · rw [R.silent] at pq; cases pq
  · exact ⟨_, .inr (.inr rfl), uz, vz⟩
  · exact ⟨_, .inr (.inl rfl), uv, zv⟩
  · exact ⟨_, .inr (.inr rfl), vz, uz⟩
  · rw [R.silent] at pq; cases pq
  · exact ⟨_, .inl rfl, vu, zu⟩
  · exact ⟨_, .inr (.inl rfl), zv, uv⟩
  · exact ⟨_, .inl rfl, zu, vu⟩
  · rw [R.silent] at pq; cases pq
#print axioms four_starts
#print axioms bystander
#print axioms allBut_own
#print axioms frozen_at_three
end Own
