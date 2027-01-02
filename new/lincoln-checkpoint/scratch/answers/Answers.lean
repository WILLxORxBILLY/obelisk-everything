/-
Answers.lean -- why does a comparison have just two answers? Lean 4.15.0 core only. No imports. No `sorry`.
Step 184 finds that the sum is the one rule for made things, and says what is still put in: "that a comparison has two answers, F2". Here the answers may be any set A, with one of them, z, for "silent".
Asked, in every start:
  back    what b is to a is fixed by what a is to b, the same way everywhere: n. (Going back twice changes nothing.)   self   nothing is other to itself.
  table   what [u, v] is to w is fixed by what u is to w and what v is to w, the same way everywhere: t.               quiet  a maker that is silent to w changes nothing: [u, v] is to w what the other maker is. (An answer means the same at every depth.)
All of it is asked only of things that are there: start items, and what two others make.
1. `a_group`        then the answers can be added: t is a sum, in any order, and what b is to a is the opposite of what a is to b. Nothing more is forced:
   `any_group_works`  every way of adding with opposites gives a comparison that meets all of it.
2. `its_own_opposite`  if otherness is the same both ways (F2: n changes nothing), each answer is its own opposite: d and d make silence.
   `no_mark`        and it is the same both ways just when the two ends can change places. (That is F2's own line said again. Decision 3 is about the law and does not give it.)
3. `no_third_alone` then a third answer brings a fourth. `never_three`. So the answers are 2, 4, 8, ... in number, never 3. `one_question`: with more than two, a comparison is several yes-or-no questions asked at once. Nothing here picks two over
                    four: D1 does ("yields exactly one bit"). "Never three" does not need every start (`Audit33.one_start_is_enough`), or else not `quiet` (`Audit33.four_kinds`).
   `two_is_xor`     with two answers it is the comparison of F2 and F8.
4. `three_if_marked`  without "the same both ways" three answers do work: a is 1 to b and b is 2 to a. Each two others then have a first and a second.
   `counting_if_self` without "nothing is other to itself" endlessly many do: the answers may be counts, 0, 1, 2, 3, ...
-/
namespace Answers
/-- written-out things over the items I -/
inductive Th (I : Type) | item (i : I) | made (u v : Th I)
open Th
variable {A : Type}
/-- what is there: items, and what two others make -/
def There {I : Type} (z : A) (D : Th I → Th I → A) : Th I → Prop | item _ => True | made u v => There z D u ∧ There z D v ∧ D u v ≠ z
structure Obeys {I : Type} (z : A) (n : A → A) (t : A → A → A) (D : Th I → Th I → A) : Prop where
  self : ∀ a, There z D a → D a a = z
  back : ∀ a b, There z D a → There z D b → D b a = n (D a b)
  table : ∀ u v w, There z D (made u v) → There z D w → D (made u v) w = t (D u w) (D v w)
/-- the rule works in every start -/
def Works (z : A) (n : A → A) (t : A → A → A) : Prop :=
  ∀ (I : Type) (D0 : I → I → A), (∀ i, D0 i i = z) → (∀ i j, D0 j i = n (D0 i j)) → ∃ D, (∀ i j, D (item i) (item j) = D0 i j) ∧ Obeys z n t D
/-- the answers can be added, and n is the opposite -/
structure Adds (z : A) (n : A → A) (t : A → A → A) : Prop where
  comm : ∀ a b, t a b = t b a
  assoc : ∀ a b c, t (t a b) c = t a (t b c)
  zero : ∀ a, t z a = a
  opp : ∀ a, t a (n a) = z
  both : ∀ a b, n (t a b) = t (n a) (n b)
/-- four items u, v, w, x: u to w is a, u to x is b, v to w is c, v to x is d, and e is u to v and w to x -/
def four (z : A) (n : A → A) (a b c d e : A) : Fin 4 → Fin 4 → A
  | 0, 0 | 1, 1 | 2, 2 | 3, 3 => z
  | 0, 1 => e | 1, 0 => n e | 0, 2 => a | 2, 0 => n a | 0, 3 => b | 3, 0 => n b
  | 1, 2 => c | 2, 1 => n c | 1, 3 => d | 3, 1 => n d | 2, 3 => e | 3, 2 => n e
/-- **The answers can be added.** -/
theorem a_group {z : A} {n : A → A} {t : A → A → A} (nn : ∀ a, n (n a) = a) (nz : n z = z) (quiet : ∀ a, t z a = a ∧ t a z = a) (some_other : ∃ e : A, e ≠ z) (w : Works z n t) : Adds z n t := by
  obtain ⟨e, he⟩ := some_other
  -- the two ways to compare [u, v] with [w, x]
  have swap : ∀ a b c d, t (n (t (n a) (n b))) (n (t (n c) (n d))) = n (t (n (t a c)) (n (t b d))) := fun a b c d => by
    obtain ⟨D, h, o⟩ := w (Fin 4) (four z n a b c d e) (fun i => by match i with | 0 => rfl | 1 => rfl | 2 => rfl | 3 => rfl) (fun i j => by
      match i, j with
      | 0, 0 => exact nz.symm
      | 1, 1 => exact nz.symm
      | 2, 2 => exact nz.symm
      | 3, 3 => exact nz.symm
      | 0, 1 => rfl
      | 0, 2 => rfl
      | 0, 3 => rfl
      | 1, 2 => rfl
      | 1, 3 => rfl
      | 2, 3 => rfl
      | 1, 0 => exact (nn _).symm
      | 2, 0 => exact (nn _).symm
      | 3, 0 => exact (nn _).symm
      | 2, 1 => exact (nn _).symm
      | 3, 1 => exact (nn _).symm
      | 3, 2 => exact (nn _).symm)
    have i : ∀ k : Fin 4, There z D (item k) := fun _ => trivial
    have uv : There z D (made (item 0) (item 1)) := ⟨trivial, trivial, by rw [h]; exact he⟩
    have wx : There z D (made (item 2) (item 3)) := ⟨trivial, trivial, by rw [h]; exact he⟩
    have l : ∀ k : Fin 4, D (item k) (made (item 2) (item 3)) = n (t (D (item 2) (item k)) (D (item 3) (item k))) := fun k => by rw [o.back _ _ wx (i k), o.table _ _ _ wx (i k)]
    have m : ∀ k : Fin 4, D (item k) (made (item 0) (item 1)) = n (t (D (item 0) (item k)) (D (item 1) (item k))) := fun k => by rw [o.back _ _ uv (i k), o.table _ _ _ uv (i k)]
    have e1 := o.table _ _ _ uv wx
    have e2 := o.back _ _ wx uv
    rw [o.table _ _ _ wx uv, m, m, h, h, h, h] at e2
    rw [l, l, h, h, h, h] at e1
    exact e1.symm.trans e2
  let s : A → A → A := fun a b => n (t (n a) (n b))
  have sz : ∀ a, s z a = a ∧ s a z = a := fun a => ⟨by show n (t (n z) (n a)) = a; rw [nz, (quiet _).1, nn], by show n (t (n a) (n z)) = a; rw [nz, (quiet _).2, nn]⟩
  have ex : ∀ a b c d, t (s a b) (s c d) = s (t a c) (t b d) := swap
  have ts : ∀ a d, t a d = s a d := fun a d => by have := ex a z z d; rwa [(sz a).2, (sz d).1, (quiet a).2, (quiet d).1] at this
  have cm : ∀ b c, t b c = t c b := fun b c => by have := ex z b c z; rw [(sz b).1, (sz c).2, (quiet c).1, (quiet b).2] at this; rw [this, ← ts]
  refine ⟨cm, fun a c d => ?_, fun a => (quiet a).1, fun d => ?_, fun a b => ?_⟩
  · have := ex a z c d; rw [(sz a).2, (quiet d).1, ← ts, ← ts] at this; exact this.symm
  · by_cases hd : d = z
    · rw [hd, nz]; exact (quiet z).1
    · obtain ⟨D, h, o⟩ := w Bool (fun i j => if i = j then z else if i then n d else d) (fun i => by simp) (fun i j => by cases i <;> cases j <;> simp [nz, nn])
      have uv : There z D (made (item false) (item true)) := ⟨trivial, trivial, by rw [h]; simpa using hd⟩
      have := o.self _ uv
      rw [o.table _ _ _ uv uv, o.back _ (item false) uv trivial, o.back _ (item true) uv trivial, o.table _ _ (item false) uv trivial, o.table _ _ (item true) uv trivial, h, h, h, h] at this
      simpa [nn, quiet] using this
  · have := ts (n a) (n b); show n (t a b) = _; rw [this]; show _ = n (t (n (n a)) (n (n b))); rw [nn, nn]
/-! ## Every group works -/
section
variable {z : A} {n : A → A} {t : A → A → A} (g : Adds z n t)
include g
theorem Adds.four' (a b c d : A) : t (t a b) (t c d) = t (t a c) (t b d) := by rw [g.assoc, g.assoc, ← g.assoc b, g.comm b c, g.assoc c]
theorem Adds.nz : n z = z := by have := g.opp z; rwa [g.zero] at this
theorem Adds.nn (a : A) : n (n a) = a := by
  have : t (t a (n a)) (n (n a)) = t a (t (n a) (n (n a))) := g.assoc _ _ _
  rw [g.opp, g.opp, g.zero, g.comm a, g.zero] at this; exact this
end
def row {I : Type} (t : A → A → A) (D0 : I → I → A) : Th I → I → A | item i, j => D0 i j | made u v, j => t (row t D0 u j) (row t D0 v j)
def ext {I : Type} (t : A → A → A) (D0 : I → I → A) : Th I → Th I → A | s, item j => row t D0 s j | s, made w x => t (ext t D0 s w) (ext t D0 s x)
/-- **And nothing more is forced:** every way of adding with opposites works, in every start, for all things. -/
theorem any_group_works {z : A} {n : A → A} {t : A → A → A} (g : Adds z n t) : Works z n t := by
  intro I D0 self back
  have left : ∀ u v w, ext t D0 (made u v) w = t (ext t D0 u w) (ext t D0 v w) := fun u v w => by
    induction w with
    | item j => rfl
    | made w x iw ix => simp only [ext]; rw [iw, ix, g.four']
  have bk : ∀ b a, ext t D0 b a = n (ext t D0 a b) := fun b a => by
    induction a with
    | item i =>
      induction b with
      | item j => exact back i j
      | made w x iw ix => rw [left, iw, ix]; exact (g.both _ _).symm
    | made u v iu iv => rw [left, g.both, ← iu, ← iv]; rfl
  have sf : ∀ a, ext t D0 a a = z := fun a => by
    induction a with
    | item i => exact self i
    | made u v iu iv =>
      rw [left]; show t (t (ext t D0 u u) (ext t D0 u v)) (t (ext t D0 v u) (ext t D0 v v)) = z
      rw [iu, iv, g.zero, g.comm _ z, g.zero, bk v u]; exact g.opp _
  exact ⟨ext t D0, fun _ _ => rfl, ⟨fun a _ => sf a, fun a b _ _ => bk b a, fun u v w _ _ => left u v w⟩⟩
/-! ## The same both ways -/
/-- **Each answer is its own opposite,** if what b is to a is what a is to b. -/
theorem its_own_opposite {z : A} {t : A → A → A} (g : Adds z id t) (d : A) : t d d = z := g.opp d
/-- the two ends of a difference can change places just when it is the same both ways -/
theorem no_mark (D0 : Bool → Bool → A) (self : D0 false false = D0 true true) : (∀ i j, D0 (!i) (!j) = D0 i j) ↔ D0 true false = D0 false true :=
  ⟨fun h => h false true, fun h i j => by
    cases i <;> cases j
    · exact self.symm
    · exact h
    · exact h.symm
    · exact self⟩
/-- **No third answer alone:** two answers that are not silent and not the same make a fourth. -/
theorem no_third_alone {z : A} {t : A → A → A} (g : Adds z id t) {a b : A} (ha : a ≠ z) (hb : b ≠ z) (ab : a ≠ b) : t a b ≠ z ∧ t a b ≠ a ∧ t a b ≠ b := by
  have r : ∀ a b, t (t a b) b = a := fun a b => by rw [g.assoc, its_own_opposite g, g.comm, g.zero]
  refine ⟨fun h => ab ?_, fun h => hb ?_, fun h => ha ?_⟩
  · have := r a b; rw [h, g.zero] at this; exact this.symm
  · have := r b a; rw [g.comm b a, h, its_own_opposite g] at this; exact this.symm
  · have := r a b; rw [h, its_own_opposite g] at this; exact this.symm
theorem never_three (z : Fin 3) (t : Fin 3 → Fin 3 → Fin 3) : ¬ Adds z id t := fun g => by
  have pick : ∀ z : Fin 3, ∃ a b : Fin 3, a ≠ z ∧ b ≠ z ∧ a ≠ b ∧ ∀ c, c = z ∨ c = a ∨ c = b := fun z => by
    match z with
    | 0 => exact ⟨1, 2, by decide⟩
    | 1 => exact ⟨0, 2, by decide⟩
    | 2 => exact ⟨0, 1, by decide⟩
  obtain ⟨a, b, ha, hb, ab, all⟩ := pick z
  obtain ⟨h1, h2, h3⟩ := no_third_alone g ha hb ab
  rcases all (t a b) with h | h | h
  · exact h1 h
  · exact h2 h
  · exact h3 h
/-- with two answers it is exactly-one-of-the-two -/
theorem two_is_xor {t : Bool → Bool → Bool} (g : Adds false id t) : t = xor := by
  funext a b; cases a <;> cases b
  · exact g.zero _
  · exact g.zero _
  · exact (g.comm _ _).trans (g.zero _)
  · exact its_own_opposite g true
/-- **Several questions at once.** Any yes-or-no reading q of the answers that goes with the sum turns such a comparison into one of F2 and F8. -/
theorem one_question {I : Type} {z : A} {t : A → A → A} (q : A → Bool) (qz : q z = false) (qt : ∀ a b, q (t a b) = xor (q a) (q b)) {D : Th I → Th I → A} (o : Obeys z id t D) :
    (∀ a, There z D a → q (D a a) = false) ∧ (∀ a b, There z D a → There z D b → q (D b a) = q (D a b)) ∧ ∀ u v w, There z D (made u v) → There z D w → q (D (made u v) w) = xor (q (D u w)) (q (D v w)) :=
  ⟨fun a h => by rw [o.self a h, qz], fun a b ha hb => by rw [o.back a b ha hb]; rfl, fun u v w h hw => by rw [o.table u v w h hw, qt]⟩
/-! ## Each premise removed -/
/-- **Three answers, if the two ends are marked:** a is 1 to b and b is 2 to a. -/
theorem three_if_marked : Works (0 : Fin 3) (fun a => 0 - a) (fun a b => a + b) ∧ (0 : Fin 3) - 1 ≠ 1 := ⟨any_group_works ⟨by decide, by decide, by decide, by decide, by decide⟩, by decide⟩
/-- **Counts, if a thing may be other to itself:** the answers 0, 1, 2, ... with their sum are the same both ways, have a table, and a silent maker changes nothing. -/
theorem counting_if_self : ∃ D : Th Unit → Th Unit → Nat, D (item ()) (item ()) = 1 ∧ (∀ a b, D b a = D a b) ∧ (∀ u v w, D (made u v) w = D u w + D v w) ∧ D (made (item ()) (item ())) (made (item ()) (item ())) = 4 := by
  let c : Th Unit → Nat := fun s => Th.rec (fun _ => 1) (fun _ _ a b => a + b) s
  exact ⟨fun a b => c a * c b, rfl, fun a b => Nat.mul_comm _ _, fun u v w => Nat.add_mul (c u) (c v) (c w), rfl⟩
#print axioms a_group
#print axioms any_group_works
#print axioms its_own_opposite
#print axioms no_mark
#print axioms no_third_alone
#print axioms never_three
#print axioms two_is_xor
#print axioms one_question
#print axioms three_if_marked
#print axioms counting_if_self
end Answers
