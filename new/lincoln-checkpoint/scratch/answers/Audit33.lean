/-
Audit33.lean -- audit of ANSWERS.md and Answers.lean (round 33). Lean 4.15.0, core only. No `sorry`. Imports Answers. Otherness is the same both ways throughout (n = id).
1. `one_start_is_enough`   three answers fail already in ONE start: x, y, w with x to y the one kind of other and y to w the other kind, whatever x is to w. "In every start" is not needed for that.
2. `works_if`              two equations that are enough for a table to work in every start.   `opened_both_ways`, `silent_to_itself`: and they are needed.
3. Without "a silent maker changes nothing", but with no priority of a maker and "new to its own two makers":
   `each_its_own`          still each answer is its own opposite.
   `four_kinds`            two answers are of one kind if they make silence together. Two kinds of other bring a third. So never three kinds in all.   `one_kind`: answers of one kind can not be told apart two makings on.
4. `third_one_step_down`   but with four answers a third one IS met between a made thing and its maker. "Only between start items" is true for three answers, not in general.
5. `turning`               and four answers can work that are no yes-or-no questions at once: no such question goes with the table.
6. `first_maker_leads`     with priority of a maker three answers do work, at every depth, and each made thing can be told from nothing and from each of its makers. So "new" alone does not do it.
-/
import Answers
namespace Audit33
open Answers Th
variable {A : Type}
/-! ## 1. One start is enough -/
theorem agree {I : Type} {z : A} {t : A → A → A} {D : Th I → Th I → A} (o : Obeys z id t D) : ∀ b, There z D b → ∀ a, There z D a → D a b = ext t (fun i j => D (item i) (item j)) a b := by
  intro b; induction b with
  | item j =>
    intro _ a; induction a with
    | item i => exact fun _ => rfl
    | made u v iu iv => intro h; rw [o.table u v (item j) h trivial, iu h.1, iv h.2.1]; rfl
  | made w x iw ix => intro h a ha; rw [o.back (made w x) a h ha]; show D (made w x) a = _; rw [o.table w x a h ha, o.back a w ha h.1, o.back a x ha h.2.1]; show t (D a w) (D a x) = _; rw [iw h.1 a ha, ix h.2.1 a ha]; rfl
/-- is it there? -/
def th {I : Type} [DecidableEq A] (z : A) (t : A → A → A) (D0 : I → I → A) : Th I → Bool | item _ => true | made u v => th z t D0 u && th z t D0 v && decide (ext t D0 u v ≠ z)
theorem th_there {I : Type} [DecidableEq A] {z : A} {t : A → A → A} {D : Th I → Th I → A} (o : Obeys z id t D) : ∀ a, th z t (fun i j => D (item i) (item j)) a = true → There z D a := by
  intro a; induction a with
  | item _ => exact fun _ => trivial
  | made u v iu iv =>
    intro h; simp only [th, Bool.and_eq_true, decide_eq_true_eq] at h
    exact ⟨iu h.1.1, iv h.1.2, by rw [agree o v (iv h.1.2) u (iu h.1.1)]; exact h.2⟩
def tb (p q r s : Fin 3) : Fin 3 → Fin 3 → Fin 3 | 0, b => b | a, 0 => a | 1, 1 => p | 1, 2 => q | 2, 1 => r | _, _ => s
def st (s : Fin 3) : Fin 3 → Fin 3 → Fin 3 | 0, 0 | 1, 1 | 2, 2 => 0 | 0, 1 | 1, 0 => 1 | 1, 2 | 2, 1 => 2 | _, _ => s
def selfs : List (Th (Fin 3)) := [made (item 0) (item 1), made (item 1) (item 2), made (item 0) (item 2)]
def looks : List (Th (Fin 3) × Th (Fin 3)) :=
  let x := item 0; let y := item 1; let w := item 2; let a := made x y; let b := made y w
  [(a, b), (a, made w y), (a, made y b), (a, made w b), (a, made w x), (a, made x w), (a, made x (made x w))]
theorem no_table : ∀ p q r s k : Fin 3, (∃ a ∈ selfs, th 0 (tb p q r s) (st k) a = true ∧ ext (tb p q r s) (st k) a a ≠ 0) ∨
    ∃ c ∈ looks, th 0 (tb p q r s) (st k) c.1 = true ∧ th 0 (tb p q r s) (st k) c.2 = true ∧ ext (tb p q r s) (st k) c.1 c.2 ≠ ext (tb p q r s) (st k) c.2 c.1 := by decide
/-- **One start is enough.** Three answers 0, 1, 2, the same both ways, a silent maker changes nothing. Let there be just one start, of three items, in which both kinds of other are met: x to y is 1 and y to w is 2. No table works in it. -/
theorem one_start_is_enough {t : Fin 3 → Fin 3 → Fin 3} (quiet : ∀ a, t 0 a = a ∧ t a 0 = a) {D : Th (Fin 3) → Th (Fin 3) → Fin 3} (o : Obeys 0 id t D) (xy : D (item 0) (item 1) = 1) (yw : D (item 1) (item 2) = 2) : False := by
  have i : ∀ k : Fin 3, There 0 D (item k) := fun _ => trivial
  have et : t = tb (t 1 1) (t 1 2) (t 2 1) (t 2 2) := by
    funext a b
    match a, b with
    | 0, b => exact (quiet b).1.trans (by cases b using Fin.cases <;> rfl)
    | 1, 0 => exact (quiet 1).2
    | 2, 0 => exact (quiet 2).2
    | 1, 1 => rfl
    | 1, 2 => rfl
    | 2, 1 => rfl
    | 2, 2 => rfl
  have e0 : (fun i j => D (item i) (item j)) = st (D (item 0) (item 2)) := by
    funext a b
    match a, b with
    | 0, 0 => exact o.self _ (i 0)
    | 1, 1 => exact o.self _ (i 1)
    | 2, 2 => exact o.self _ (i 2)
    | 0, 1 => exact xy
    | 1, 0 => exact (o.back _ _ (i 0) (i 1)).trans xy
    | 1, 2 => exact yw
    | 2, 1 => exact (o.back _ _ (i 1) (i 2)).trans yw
    | 0, 2 => rfl
    | 2, 0 => exact o.back _ _ (i 0) (i 2)
  have h := no_table (t 1 1) (t 1 2) (t 2 1) (t 2 2) (D (item 0) (item 2))
  rw [← et, ← e0] at h
  rcases h with ⟨a, _, h, n⟩ | ⟨c, _, h1, h2, n⟩
  · have ha := th_there o a h
    exact n ((agree o a ha a ha).symm.trans (o.self a ha))
  · have h1 := th_there o _ h1; have h2 := th_there o _ h2
    exact n ((agree o _ h2 _ h1).symm.trans ((o.back _ _ h2 h1).trans (agree o _ h1 _ h2)))
/-! ## 2. When a table works in every start -/
theorem works_if {z : A} {t : A → A → A} (med : ∀ a b c d, t (t a b) (t c d) = t (t a c) (t b d)) (sil : ∀ d, t (t z d) (t d z) = z) : Works z id t := by
  intro I D0 self back
  have left : ∀ u v w, ext t D0 (made u v) w = t (ext t D0 u w) (ext t D0 v w) := fun u v w => by
    induction w with
    | item j => rfl
    | made w x iw ix => simp only [ext]; rw [iw, ix, med]
  have bk : ∀ b a, ext t D0 b a = ext t D0 a b := fun b a => by
    induction a with
    | item i =>
      induction b with
      | item j => exact back i j
      | made w x iw ix => rw [left, iw, ix]; rfl
    | made u v iu iv => rw [left, ← iu, ← iv]; rfl
  have sf : ∀ a, ext t D0 a a = z := fun a => by
    induction a with
    | item i => exact self i
    | made u v iu iv =>
      rw [left]; show t (t (ext t D0 u u) (ext t D0 u v)) (t (ext t D0 v u) (ext t D0 v v)) = z
      rw [iu, iv, bk v u]; exact sil _
  exact ⟨ext t D0, fun _ _ => rfl, ⟨fun a _ => sf a, fun a b _ _ => bk b a, fun u v w _ _ => left u v w⟩⟩
theorem opened_both_ways {z : A} {t : A → A → A} (some_other : ∃ e : A, e ≠ z) (w : Works z id t) (a b c d : A) : t (t a b) (t c d) = t (t a c) (t b d) := by
  obtain ⟨e, he⟩ := some_other
  obtain ⟨D, h, o⟩ := w (Fin 4) (four z id a b c d e) (fun i => by match i with | 0 => rfl | 1 => rfl | 2 => rfl | 3 => rfl) (fun i j => by
    match i, j with
    | 0, 0 => rfl
    | 1, 1 => rfl
    | 2, 2 => rfl
    | 3, 3 => rfl
    | 0, 1 => rfl
    | 0, 2 => rfl
    | 0, 3 => rfl
    | 1, 2 => rfl
    | 1, 3 => rfl
    | 2, 3 => rfl
    | 1, 0 => rfl
    | 2, 0 => rfl
    | 3, 0 => rfl
    | 2, 1 => rfl
    | 3, 1 => rfl
    | 3, 2 => rfl)
  have i : ∀ k : Fin 4, There z D (item k) := fun _ => trivial
  have uv : There z D (made (item 0) (item 1)) := ⟨trivial, trivial, by rw [h]; exact he⟩
  have wx : There z D (made (item 2) (item 3)) := ⟨trivial, trivial, by rw [h]; exact he⟩
  have l : ∀ k : Fin 4, D (item k) (made (item 2) (item 3)) = t (D (item 2) (item k)) (D (item 3) (item k)) := fun k => by rw [o.back _ _ wx (i k)]; exact o.table _ _ _ wx (i k)
  have m : ∀ k : Fin 4, D (item k) (made (item 0) (item 1)) = t (D (item 0) (item k)) (D (item 1) (item k)) := fun k => by rw [o.back _ _ uv (i k)]; exact o.table _ _ _ uv (i k)
  have e1 := o.table _ _ _ uv wx
  have e2 := o.back _ _ wx uv
  rw [o.table _ _ _ wx uv, m, m, h, h, h, h] at e2
  rw [l, l, h, h, h, h] at e1
  exact e1.symm.trans e2
theorem silent_to_itself {z : A} {t : A → A → A} (w : Works z id t) {d : A} (hd : d ≠ z) : t (t z d) (t d z) = z := by
  classical
  obtain ⟨D, h, o⟩ := w Bool (fun i j => if i = j then z else d) (fun i => by simp) (fun i j => by cases i <;> cases j <;> rfl)
  have uv : There z D (made (item false) (item true)) := ⟨trivial, trivial, by rw [h]; simpa using hd⟩
  have := o.self _ uv
  rw [o.table _ _ _ uv uv, o.back _ (item false) uv trivial, o.back _ (item true) uv trivial, o.table _ _ (item false) uv trivial, o.table _ _ (item true) uv trivial, h, h, h, h] at this
  simpa using this
/-! ## 3. No priority of a maker, and new to its own two makers -/
section
variable {z : A} {t : A → A → A} (some_other : ∃ e : A, e ≠ z) (w : Works z id t) (cm : ∀ a b, t a b = t b a) (new : ∀ d, d ≠ z → t z d ≠ z)
include some_other w cm new
theorem zero_zero : t z z = z := by
  have med := opened_both_ways some_other w
  obtain ⟨e, he⟩ := some_other
  have s0 : ∀ d, d ≠ z → t (t z z) (t d d) = z := fun d hd => by rw [med]; have := silent_to_itself w hd; rwa [cm d z] at this
  have sf : ∀ d, d ≠ z → t (t z d) (t z d) = z := fun d hd => by have := silent_to_itself w hd; rwa [cm d z] at this
  refine Classical.byContradiction fun h => ?_
  have h1 := s0 (t z e) (new e he)
  rw [sf e he, cm] at h1; exact new _ h h1
/-- **Each answer is still its own opposite.** -/
theorem each_its_own (d : A) : t d d = z := by
  have med := opened_both_ways some_other w
  have zz := zero_zero some_other w cm new
  by_cases hd : d = z
  · rw [hd]; exact zz
  · refine Classical.byContradiction fun h => new _ h ?_
    have : t (t z z) (t d d) = z := by rw [med]; have := silent_to_itself w hd; rwa [cm d z] at this
    rwa [zz] at this
/-- **Never three kinds.** Two answers are of one kind if they make silence together. Let a and b be two kinds of other. Then what silence makes with a, what it makes with b, and what a makes with b are three kinds of other, no two alike. -/
theorem four_kinds {a b : A} (ha : a ≠ z) (hb : b ≠ z) (ab : t a b ≠ z) : (t z a ≠ z ∧ t z b ≠ z ∧ t a b ≠ z) ∧ t (t z a) (t z b) ≠ z ∧ t (t a b) (t z a) ≠ z ∧ t (t a b) (t z b) ≠ z := by
  have med := opened_both_ways some_other w
  have own := each_its_own some_other w cm new
  have zz := zero_zero some_other w cm new
  refine ⟨⟨new a ha, new b hb, ab⟩, ?_, ?_, ?_⟩
  · rw [med, zz]; exact new _ ab
  · rw [cm z a, med, own]; exact new _ (by rw [cm]; exact new b hb)
  · rw [cm a b, cm z b, med, own]; exact new _ (by rw [cm]; exact new a ha)
/-- **One kind can not be told apart two makings on.** -/
theorem one_kind {a b : A} (ab : t a b = z) : t z (t z a) = t z (t z b) := by
  have med := opened_both_ways some_other w
  have own := each_its_own some_other w cm new
  have h1 : t (t a b) (t z b) = t (t a z) (t b b) := med _ _ _ _
  rw [ab, own, cm a z, cm (t z a) z] at h1; exact h1.symm
end
/-! ## 4 to 6. Tables that work -/
/-- 0 silent; 1, 2 and 3 all of one kind; silence makes 2 of 3 and 1 of 1 and of 2 -/
def tl : Fin 4 → Fin 4 → Fin 4 | 0, 0 => 0 | 0, 3 | 3, 0 => 2 | 0, _ | _, 0 => 1 | _, _ => 0
/-- **Four answers, no priority, new: and a third answer is met one step down.** If u is 3 to v, then [u, v] is 2 to u. A made thing meets 1 and 2, three answers with silence. -/
theorem third_one_step_down : Works 0 id tl ∧ (∀ a b, tl a b = tl b a) ∧ (∀ d, d ≠ 0 → tl 0 d ≠ 0) ∧ tl 0 3 = 2 ∧ tl 0 1 = 1 := ⟨works_if (by decide) (by decide), by decide, by decide, by decide, by decide⟩
/-- 1 to 2, 2 to 3, 3 to 1 -/
def turnA : Fin 4 → Fin 4 | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 1
def tu (a b : Fin 4) : Fin 4 := turnA ⟨a.1 ^^^ b.1, Nat.xor_lt_two_pow (n := 2) a.isLt b.isLt⟩
/-- **Four answers that are no yes-or-no questions at once.** The table works, has no priority and is new. But no yes-or-no reading goes with it, but the one that always says no. A silent maker turns the answer: 1, 2, 3, 1. -/
theorem turning : (Works 0 id tu ∧ (∀ a b, tu a b = tu b a) ∧ (∀ d, d ≠ 0 → tu 0 d ≠ 0)) ∧ ∀ q : Fin 4 → Bool, (∀ a b, q (tu a b) = xor (q a) (q b)) → ∀ a, q a = false := by
  refine ⟨⟨works_if (by decide) (by decide), by decide, by decide⟩, fun q h => ?_⟩
  have h0 : q 0 = false := by have := h 0 0; rw [show tu 0 0 = 0 by decide] at this; rw [this]; cases q 0 <;> rfl
  have h1 : q 2 = q 1 := by have := h 0 1; rwa [show tu 0 1 = 2 by decide, h0, Bool.false_xor] at this
  have h2 : q 3 = q 2 := by have := h 0 2; rwa [show tu 0 2 = 3 by decide, h0, Bool.false_xor] at this
  have h3 : q 1 = false := by have := h 1 2; rw [show tu 1 2 = 1 by decide, h1] at this; rw [this]; cases q 1 <;> rfl
  intro a; match a with
  | 0 => exact h0
  | 1 => exact h3
  | 2 => exact h1.trans h3
  | 3 => exact h2.trans (h1.trans h3)
/-- what the first maker is to w, but the other way of being other if the second is silent to w -/
def lead : Fin 3 → Fin 3 → Fin 3 | 0, _ => 0 | 1, 0 => 2 | 1, _ => 1 | 2, 0 => 1 | 2, _ => 2
/-- **With priority of a maker three answers work,** at every depth. And each made thing can be told from nothing and from each of its two makers, by them: for d not silent, [u, v] is `lead 0 d` to u and `lead d 0` to v; nothing is 0 to both, u is 0 to u and d to v, v is d to u and 0 to v. -/
theorem first_maker_leads : Works 0 id lead ∧ ∀ d, d ≠ 0 → (lead 0 d ≠ 0 ∨ lead d 0 ≠ 0) ∧ (lead 0 d ≠ 0 ∨ lead d 0 ≠ d) ∧ (lead 0 d ≠ d ∨ lead d 0 ≠ 0) := ⟨works_if (by decide) (by decide), by decide⟩
end Audit33
#print axioms Audit33.one_start_is_enough
#print axioms Audit33.works_if
#print axioms Audit33.opened_both_ways
#print axioms Audit33.silent_to_itself
#print axioms Audit33.each_its_own
#print axioms Audit33.four_kinds
#print axioms Audit33.one_kind
#print axioms Audit33.third_one_step_down
#print axioms Audit33.turning
#print axioms Audit33.first_maker_leads
