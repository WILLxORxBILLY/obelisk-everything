/-
Missing.lean -- "all" or "none": what exactly is missing? Lean 4.15.0 core only. No `sorry`.
A law here reads which meanings are present (decision 4, least view) and is nameless; it acts at F2's least start x, y (decision 1 at one start).
The worlds are those that x and y can make: some of x, y, x + y.
-/
import State
namespace Missing
open Bit Start State
variable {V : Type} {add : V → V → V} {B : V → V → Bool}
/-- a world made of some of u, v, u + v -/
def In (add : V → V → V) (u v : V) (M : V → Prop) : Prop := ∀ w, M w → three add u v w
def Has (B : V → V → Bool) (M : V → Prop) : Prop := ∃ p q, M p ∧ M q ∧ B p q = true
def Acts (B : V → V → Bool) (L : Law V Prop) (M : V → Prop) : Prop := ∃ p q, M p ∧ M q ∧ B p q = true ∧ L M p q = true
/-- the five things that were put forward, and the conclusion -/
def AtThree (add : V → V → V) (B : V → V → Bool) (L : Law V Prop) (u v : V) : Prop := Acts B L (three add u v)
def EveryStart (add : V → V → V) (B : V → V → Bool) (L : Law V Prop) (u v : V) : Prop := ∀ M, In add u v M → Has B M → Acts B L M
def TotalPick (add : V → V → V) (B : V → V → Bool) (L : Law V Prop) (u v : V) : Prop := ∃ sel : (V → Prop) → V × V, ∀ M, In add u v M → Has B M → M (sel M).1 ∧ M (sel M).2 ∧ B (sel M).1 (sel M).2 = true ∧ L M (sel M).1 (sel M).2 = true
def NeverStopped (add : V → V → V) (B : V → V → Bool) (L : Law V Prop) (u v : V) : Prop := ∀ M M', In add u v M' → (∀ w, M w → M' w) → ∀ p q, M p → M q → B p q = true → L M p q = true → L M' p q = true
def PairOnly (add : V → V → V) (B : V → V → Bool) (L : Law V Prop) (u v : V) : Prop := ∃ f : Bool → Bool, ∀ M, In add u v M → ∀ p q, M p → M q → L M p q = f (B p q)
def All (add : V → V → V) (B : V → V → Bool) (L : Law V Prop) (u v : V) : Prop := ∀ M, In add u v M → ∀ p q, M p → M q → B p q = true → L M p q = true
theorem two_turn (R : Rules add B) (a p q : V) : (fun x => two p q (turn add B a x)) = two (turn add B a p) (turn add B a q) := by
  funext x; apply propext; constructor
  · rintro (h | h)
    · exact .inl (by rw [← h, turn_twice R])
    · exact .inr (by rw [← h, turn_twice R])
  · rintro (h | h)
    · exact .inl (by rw [h, turn_twice R])
    · exact .inr (by rw [h, turn_twice R])
/-- a law that acts at u, v acts on every two members when just those two are there -/
theorem at_two (R : Rules add B) {u v : V} (uv : B u v = true) (L : Law V Prop) (n : Nameless add B L) (d1 : Acts B L (two u v)) :
    ∀ p q, three add u v p → three add u v q → B p q = true → L (two p q) p q = true := by
  let Q : V → V → Prop := fun p q => L (two p q) p q = true
  have inv : ∀ a p q, three add u v a → three add u v p → three add u v q → (Q (turn add B a p) (turn add B a q) ↔ Q p q) := by
    intro a p q _ _ _
    have k := n a (two p q) p q; rw [two_turn R] at k
    show L _ _ _ = true ↔ L _ _ _ = true; rw [k]
  have c := three_closed R u v
  have h := three_hangs R uv
  have U : three add u v u := .inl rfl
  have W : three add u v v := .inr (.inl rfl)
  have q0 : Q u v := by
    obtain ⟨p, q, hp, hq, pq, l⟩ := d1
    rcases hp with a | a <;> rcases hq with b | b <;> subst a <;> subst b
    · rw [R.silent] at pq; cases pq
    · exact l
    · have e : two q p = two p q := by funext x; exact propext or_comm
      have k : Q p q := by show L (two p q) p q = true; rw [← e]; exact l
      exact flip R c Q inv W U pq k
    · rw [R.silent] at pq; cases pq
  exact fun p q hp hq pq => all_alike R c h Q inv U W uv hp hq pq q0
/-- a world with an other pair p, q is just those two, or all three -/
theorem two_or_three (R : Rules add B) {u v : V} (uv : B u v = true) {M : V → Prop} (i : In add u v M) {p q : V} (hp : M p) (hq : M q) (pq : B p q = true) : M = two p q ∨ M = three add u v := by
  obtain ⟨vu, uz, vz, zu, zv⟩ := reads R uv
  have cover : ∀ w, three add u v w → w = p ∨ w = q ∨ w = add p q := by
    obtain ⟨s1, s2, s3, s4⟩ := sums R u v
    have c := R.comm v u
    rcases i p hp with a | a | a <;> rcases i q hq with b | b | b <;> subst a <;> subst b <;> first
      | (rw [R.silent] at pq; cases pq)
      | (rintro w (h | h | h) <;> simp_all)
  by_cases t : M (add p q)
  · refine .inr (funext fun w => propext ⟨i w, fun h => ?_⟩)
    rcases cover w h with e | e | e <;> subst e <;> assumption
  · refine .inl (funext fun w => propext ⟨fun h => ?_, fun h => h.elim (fun e => e ▸ hp) (fun e => e ▸ hq)⟩)
    rcases cover w (i w h) with e | e | e
    · exact .inl e
    · exact .inr e
    · subst e; exact absurd h t
/-- **1. They are all one thing.** For a nameless law that acts at x, y, each of these says the same: something acts at x, y, x+y; something acts at every start; some selection is total; an added thing never stops a pair; the law reads the pair's own comparison only; every other pair acts, always. -/
theorem one_missing_thing (R : Rules add B) {u v : V} (uv : B u v = true) (L : Law V Prop) (n : Nameless add B L) (d1 : Acts B L (two u v)) :
    (AtThree add B L u v ↔ All add B L u v) ∧ (EveryStart add B L u v ↔ All add B L u v) ∧ (TotalPick add B L u v ↔ All add B L u v) ∧ (NeverStopped add B L u v ↔ All add B L u v) := by
  have c := three_closed R u v
  have h := three_hangs R uv
  have U : three add u v u := .inl rfl
  have W : three add u v v := .inr (.inl rfl)
  have in3 : In add u v (three add u v) := fun _ h => h
  have even : ∀ a x, three add u v a → three add u v (turn add B a x) = three add u v x := fun a x ha => propext ⟨fun k => by have := turn_stays c R ha k; rw [turn_twice R] at this; exact this, turn_stays c R ha⟩
  have a_all : AtThree add B L u v → All add B L u v := by
    rintro ⟨p, q, hp, hq, pq, l⟩ M i x y hx hy xy
    rcases two_or_three R uv i hx hy xy with e | e
    · rw [e]; exact at_two R uv L n d1 x y (i x hx) (i y hy) xy
    · rw [e]; rw [← l]; exact one_bit R c h L n _ even (i x hx) (i y hy) xy hp hq pq
  have all_e : All add B L u v → EveryStart add B L u v := fun k M i ⟨p, q, hp, hq, pq⟩ => ⟨p, q, hp, hq, pq, k M i p q hp hq pq⟩
  have e_a : EveryStart add B L u v → AtThree add B L u v := fun k => k _ in3 ⟨u, v, U, W, uv⟩
  have e_t : EveryStart add B L u v → TotalPick add B L u v := by
    intro k
    refine ⟨fun M => @dite _ (In add u v M ∧ Has B M) (Classical.propDecidable _) (fun h => (Classical.choose (k M h.1 h.2), Classical.choose (Classical.choose_spec (k M h.1 h.2)))) (fun _ => (u, v)), fun M i hM => ?_⟩
    have hh : In add u v M ∧ Has B M := ⟨i, hM⟩
    simp only [dif_pos hh]
    exact Classical.choose_spec (Classical.choose_spec (k M hh.1 hh.2))
  have t_a : TotalPick add B L u v → AtThree add B L u v := fun ⟨sel, k⟩ => ⟨_, _, k _ in3 ⟨u, v, U, W, uv⟩⟩
  have all_n : All add B L u v → NeverStopped add B L u v := fun k M M' i s p q hp hq pq _ => k M' i p q (s p hp) (s q hq) pq
  have n_a : NeverStopped add B L u v → AtThree add B L u v := fun k =>
    ⟨u, v, U, W, uv, k (two u v) _ in3 (fun w h => h.elim .inl (fun e => .inr (.inl e))) u v (.inl rfl) (.inr rfl) uv (at_two R uv L n d1 u v U W uv)⟩
  exact ⟨⟨a_all, fun k => e_a (all_e k)⟩, ⟨fun k => a_all (e_a k), all_e⟩, ⟨fun k => a_all (t_a k), fun k => e_t (all_e k)⟩, ⟨fun k => a_all (n_a k), all_n⟩⟩
/-- the same for "the law reads the pair's own comparison only" -/
theorem pair_only (R : Rules add B) {u v : V} (uv : B u v = true) (L : Law V Prop) (n : Nameless add B L) (d1 : Acts B L (two u v)) (k : PairOnly add B L u v) : All add B L u v := by
  obtain ⟨f, hf⟩ := k
  have i2 : In add u v (two u v) := fun w h => h.elim .inl (fun e => .inr (.inl e))
  obtain ⟨p, q, hp, hq, pq, l⟩ := d1
  have ft : f true = true := by have := hf _ i2 p q hp hq; rw [pq, l] at this; exact this.symm
  exact fun M i x y hx hy xy => by rw [hf M i x y hx hy, xy]; exact ft
/-- **2. And it cannot be proved from the rest.** Two laws meet every premise, and one says "all" where the other says "none". -/
theorem independent (R : Rules add B) {u v : V} (uv : B u v = true) :
    (Nameless add B (every B) ∧ Acts B (every B) (two u v) ∧ All add B (every B) u v) ∧
    (Nameless add B (noCopy add B) ∧ Acts B (noCopy add B) (two u v) ∧ ¬ All add B (noCopy add B) u v ∧ ∀ p q, three add u v p → three add u v q → B p q = true → noCopy add B (three add u v) p q = false) := by
  have none3 : ∀ p q, three add u v p → three add u v q → B p q = true → noCopy add B (three add u v) p q = false := fun p q hp hq pq => (go_or_stop (three_closed R u v) hp hq pq).2
  refine ⟨⟨every_nameless R, ⟨u, v, .inl rfl, .inr rfl, uv, uv⟩, fun _ _ _ _ _ _ pq => pq⟩, noCopy_nameless R, ⟨u, v, .inl rfl, .inr rfl, uv, ?_⟩, fun k => ?_, none3⟩
  · have a : ¬ two u v (add u v) := by
      obtain ⟨_, uz, vz, _, _⟩ := reads R uv
      rintro (h | h)
      · rw [h, R.silent] at uz; cases uz
      · rw [h, R.silent] at vz; cases vz
    unfold noCopy; simp [uv, a]
  · have a := k _ (fun _ h => h) u v (.inl rfl) (.inr (.inl rfl)) uv
    rw [none3 u v (.inl rfl) (.inr (.inl rfl)) uv] at a; cases a
#print axioms one_missing_thing
#print axioms pair_only
#print axioms independent
end Missing
