/-
Audit45.lean -- audit of EVERYTHING.md and Everything.lean (round 45). Lean 4.15.0, core only. No `sorry`. Imports Everything.
1. `making_it_ends_it`   a thing that means the whole, made once more: the whole is nothing. `its_twin_brings_it_back`: once more again, and it means the whole again.
   `not_at_first`        so when x and y have made their first thing, that thing does not mean the whole. The whole is nothing then.
2. `not_one_word`        no thing means the whole both before and after the first act. `not_for_two_starts`: none means it both for the start x, y and for x, x, y.
   `copies`              from x, x, y it is y that means the whole, for ever, and [x, y] never does.
3. `at_any_moment`       of things that mean x, y or [x, y], any number of each: the whole is nothing, or it means x, or y, or [x, y]. So in the bare frame, act by act too. Which one, that changes.
4. `the_rest`            what a makes with a thing that means the whole means all the rest: all but a. An act between two others, so any law of the pair allows it.
   `a_law_that_asks`     but a law that asks of u and v also "is u other to [x, y]?" leaves out two others.
5. `sorts_overlap`       x, y and z, z silent to all: the whole is one thing, and also two silent things side by side.
   `three_sorts`         three sorts that do exclude each other.
6. `quiet_world`         two worlds may be there, and one thing means the whole, if the whole says nothing in the other one.
-/
import Everything
namespace Audit45
open Worlds Past Audit43 Everything
variable {U : Type} {D : U → U → Bool} {m : U → U → U}
/-! ## 1. The thing itself is one of all -/
/-- **Made once more, the whole is nothing.** -/
theorem making_it_ends_it {c : U} {l : List U} (k : Means D c l) (w : U) : together D w (c :: l) = false := by
  rw [one_more, k w]; cases together D w l <;> rfl
/-- c' means what c means -/
theorem its_twin_brings_it_back {c c' : U} {l : List U} (k : Means D c l) (e : ∀ w, D w c' = D w c) : Means D c (c' :: c :: l) := fun w => by
  rw [one_more, making_it_ends_it k, e]; cases D w c <;> rfl
theorem start_means (h : World D m) {x y : U} (xy : D x y = true) : Means D (m x y) [x, y] := the_first_thing h xy .start
/-- **When it comes it does not mean the whole.** -/
theorem not_at_first (h : World D m) {x y : U} (xy : D x y = true) : ¬ Means D (m x y) [m x y, x, y] := fun k => by
  have a := k x; rw [making_it_ends_it (start_means h xy), h.two x (m x y), h.sum x y xy, h.self, h.two y x, xy] at a; cases a
/-! ## 2. No word -/
theorem not_one_word (h : World D m) {x y : U} (xy : D x y = true) : ¬ ∃ c, Means D c [x, y] ∧ Means D c [m x y, x, y] := fun ⟨c, a, b⟩ => by
  have e := (a x).symm.trans (b x); rw [making_it_ends_it (start_means h xy)] at e
  have : together D x [x, y] = true := by show xor (D x x) (xor (D x y) false) = true; rw [h.self, xy]; rfl
  rw [this] at e; cases e
theorem not_for_two_starts (h : World D m) {x y : U} (xy : D x y = true) : ¬ ∃ c, Means D c [x, y] ∧ Means D c [x, x, y] := fun ⟨c, a, b⟩ => by
  have e := (a y).symm.trans (b y); have yx : D y x = true := (h.two _ _).trans xy
  have p : together D y [x, y] = true := by show xor (D y x) (xor (D y y) false) = true; rw [h.self, yx]; rfl
  have q : together D y [x, x, y] = false := by show xor (D y x) (xor (D y x) (xor (D y y) false)) = false; rw [h.self, yx]; rfl
  rw [p, q] at e; cases e
theorem copies (h : World D m) {x y : U} (xy : D x y = true) {l : List U} (b : Both D m [x, x, y] l) : Means D y l ∧ ¬ Means D (m x y) l := by
  have k : Means D y l := fun w => by
    rw [the_whole_is_the_start h b]; show _ = xor (D w x) (xor (D w x) (xor (D w y) false)); cases D w x <;> cases D w y <;> rfl
  refine ⟨k, fun k' => ?_⟩
  have e := (k y).trans (k' y).symm
  rw [h.self, h.two y (m x y), h.sum x y xy, xy, h.self] at e; cases e
/-! ## 3. At any moment -/
theorem at_any_moment (h : World D m) {x y : U} (xy : D x y = true) (l : List U) (three : ∀ a, a ∈ l → (∀ w, D w a = D w x) ∨ (∀ w, D w a = D w y) ∨ (∀ w, D w a = D w (m x y))) :
    (∀ w, together D w l = false) ∨ Means D x l ∨ Means D y l ∨ Means D (m x y) l := by
  have s : ∀ w, D w (m x y) = xor (D w x) (D w y) := fun w => by rw [h.two w, h.sum x y xy, h.two x, h.two y]
  induction l with
  | nil => exact .inl fun _ => rfl
  | cons a l ih =>
    have ih := ih fun b k => three b (List.mem_cons_of_mem _ k)
    have ta : ∀ w, together D w (a :: l) = xor (D w a) (together D w l) := fun _ => rfl
    rcases three a (List.mem_cons_self _ _) with e | e | e <;> rcases ih with i | i | i | i
    · exact .inr (.inl fun w => by rw [ta, e, i]; cases D w x <;> rfl)
    · exact .inl fun w => by rw [ta, e, ← i]; cases D w x <;> rfl
    · exact .inr (.inr (.inr fun w => by rw [ta, e, ← i, s]))
    · exact .inr (.inr (.inl fun w => by rw [ta, e, ← i, s]; cases D w x <;> cases D w y <;> rfl))
    · exact .inr (.inr (.inl fun w => by rw [ta, e, i]; cases D w y <;> rfl))
    · exact .inr (.inr (.inr fun w => by rw [ta, e, ← i, s]; cases D w x <;> cases D w y <;> rfl))
    · exact .inl fun w => by rw [ta, e, ← i]; cases D w y <;> rfl
    · exact .inr (.inl fun w => by rw [ta, e, ← i, s]; cases D w x <;> cases D w y <;> rfl)
    · exact .inr (.inr (.inr fun w => by rw [ta, e, i]; cases D w (m x y) <;> rfl))
    · exact .inr (.inr (.inl fun w => by rw [ta, e, ← i, s]; cases D w x <;> cases D w y <;> rfl))
    · exact .inr (.inl fun w => by rw [ta, e, ← i, s]; cases D w x <;> cases D w y <;> rfl)
    · exact .inl fun w => by rw [ta, e, ← i]; cases D w (m x y) <;> rfl
/-! ## 4. What it is good for, and what not -/
/-- **What a makes with the whole is the rest.** -/
theorem the_rest (h : World D m) {a c : U} {l : List U} (k : Means D c (a :: l)) (ac : D a c = true) : Means D (m a c) l := fun w => by
  rw [h.two w (m a c), h.sum a c ac, h.two a w, h.two c w, k w, one_more]; cases D w a <;> cases together D w l <;> rfl
/-- **A law that asks a third thing leaves out two others:** [x, y] and x. -/
theorem a_law_that_asks (h : World D m) {x y : U} (xy : D x y = true) : (D x y && D x (m x y)) = true ∧ D (m x y) x = true ∧ (D (m x y) x && D (m x y) (m x y)) = false := by
  have yx : D y x = true := (h.two _ _).trans xy
  have e : D (m x y) x = true := by rw [h.sum x y xy, h.self, yx]; rfl
  exact ⟨by rw [xy, h.two x, e]; rfl, e, by rw [h.self, e]; rfl⟩
/-! ## 5. The three sorts -/
theorem sorts_overlap (h : World D m) {x y z : U} (xy : D x y = true) (quiet : ∀ w, D w z = false) {l : List U} (b : Both D m [z, x, y] l) :
    Means D (m x y) l ∧ (Audit41.ByTwo D m [z, x, y] (m x y) ∧ Audit41.ByTwo D m [z, x, y] z) ∧ [z, m x y].Pairwise (fun a b => D a b = false) ∧ ∀ w, together D w l = together D w [z, m x y] := by
  have s : ∀ w, together D w [z, x, y] = D w (m x y) := fun w => by
    rw [one_more, quiet, Bool.false_xor]; exact (start_means h xy w).symm
  have hx : x ∈ [z, x, y] := List.mem_cons_of_mem _ (List.mem_cons_self _ _)
  have hy : y ∈ [z, x, y] := List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_self _ _))
  refine ⟨fun w => by rw [the_whole_is_the_start h b, s], ⟨.made (.there hx) (.there hy) xy, .there (List.mem_cons_self _ _)⟩, ?_, fun w => ?_⟩
  · exact List.pairwise_cons.2 ⟨fun a k => by rw [h.two]; exact quiet a, List.pairwise_singleton _ _⟩
  · rw [the_whole_is_the_start h b, s, one_more, quiet, Bool.false_xor]; show _ = xor _ false; rw [Bool.xor_false]
/-- **Nothing; or not nothing and one thing; or no one thing, and then two or more silent ones.** Just one of the three. -/
theorem three_sorts (h : World D m) (s : List U) :
    let nothing := ∀ l, Both D m s l → ∀ w, together D w l = false
    let one := ∃ c, Audit41.ByTwo D m s c ∧ ∀ l, Both D m s l → Means D c l
    nothing ∨ (¬ nothing ∧ one) ∨ (¬ nothing ∧ ¬ one ∧ ∃ a b p, (∀ e, e ∈ a :: b :: p → Audit41.ByTwo D m s e) ∧ (a :: b :: p).Pairwise (fun a b => D a b = false) ∧ ∀ l, Both D m s l → ∀ w, together D w l = together D w (a :: b :: p)) := by
  intro nothing one
  rcases Classical.em nothing with n | n
  · exact .inl n
  · rcases Classical.em one with o | o
    · exact .inr (.inl ⟨n, o⟩)
    · rcases nothing_one_or_more h s with k | k | k
      · exact absurd k n
      · exact absurd k o
      · exact .inr (.inr ⟨n, o, k⟩)
/-! ## 6. Worlds -/
/-- **A second world that adds up to nothing does no harm.** Here: u, v and a third that means what they make, beside x and y. -/
theorem quiet_world (h : World D m) {x y u v : U} (xy : D x y = true) (uv : D u v = true) {l : List U} (b : Both D m [m u v, u, v, x, y] l) : Means D (m x y) l := fun w => by
  rw [the_whole_is_the_start h b, start_means h xy w]
  show _ = xor (D w (m u v)) (xor (D w u) (xor (D w v) (together D w [x, y])))
  rw [h.two w (m u v), h.sum u v uv, h.two u w, h.two v w]; cases D w u <;> cases D w v <;> cases together D w [x, y] <;> rfl
end Audit45
#print axioms Audit45.making_it_ends_it
#print axioms Audit45.its_twin_brings_it_back
#print axioms Audit45.not_at_first
#print axioms Audit45.not_one_word
#print axioms Audit45.not_for_two_starts
#print axioms Audit45.copies
#print axioms Audit45.at_any_moment
#print axioms Audit45.the_rest
#print axioms Audit45.a_law_that_asks
#print axioms Audit45.sorts_overlap
#print axioms Audit45.three_sorts
#print axioms Audit45.quiet_world
