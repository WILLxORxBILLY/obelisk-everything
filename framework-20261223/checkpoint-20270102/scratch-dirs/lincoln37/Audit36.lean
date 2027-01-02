/-
Audit36.lean -- audit of TURN.md and Turn.lean (round 36). Lean 4.15.0, core only. No `sorry`. Imports Turn.
1. `sum_keeps`            the sum gives "the turn changes no comparison" and "no maker is preferred". `sum_iff`: so the sum is just these two and the answer no. The two alone are weaker than the sum (`Turn.nine`).
2. `nothing_happens`      without "no maker is preferred" the turn may do nothing at all: [u, v] is v again, on any comparison.
3. `if_yes_linked`        answer yes: any two things that hang together, by however long a way, are other or the same to all.
4. `ring_stands_still`    stone, paper, scissors does not come out of the turn: there a turn that changes no comparison changes nothing.   `one_way_beside`: and if "the same both ways" is not asked, one-way and two-way stand together.
5. `five`                 the five things modulo 5: all is met but "twice is no turn".
6. `seven_lines`          seven things, each other to the six others, [u, v] the third on their line: 1 to 4 are met and a turn done twice is no turn. But the turn does not carry the makings along. So such worlds need not be Fischer spaces.
7. `from_the_crossing`    let u be other to w just when the turn by u changes w. If turns carry each other along (F19, the crossing), twice is no turn, u leaves itself, and things with the same turn are the same, then F2's lines 1 and 2 and "the turn changes no comparison" all follow.
-/
import Turn
namespace Audit36
open Turn
variable {U : Type} {D : U → U → Bool} {m : U → U → U}
/-! ## 1. The sum gives the turn -/
theorem sum_keeps (self : ∀ a, D a a = false) (sym : ∀ a b, D a b = D b a) (sum : ∀ u v, D u v = true → ∀ k, D (m u v) k = xor (D u k) (D v k)) : World D m := by
  refine ⟨self, sym, fun u v w => ?_, fun u v uv k => ?_⟩
  · have r : ∀ a u v, D u v = true → D a (m u v) = xor (D u a) (D v a) := fun a u v h => by rw [sym]; exact sum u v h a
    cases uv : D u v <;> cases uw : D u w
    · rw [turn_silent uv, turn_silent uw]
    · rw [turn_silent uv, turn_other uw, r v u w uw, uv, sym w v, Bool.false_xor]
    · rw [turn_other uv, turn_silent uw, sum u v uv, uw, Bool.false_xor]
    · rw [turn_other uv, turn_other uw, sum u v uv, r u u w uw, r v u w uw, self, uv, sym w u, uw, sym w v]; cases D v w <;> rfl
  · rw [sum u v uv, sum v u ((sym v u).trans uv)]; cases D u k <;> cases D v k <;> rfl
/-- **The sum is just the turn, no maker preferred, and the answer no.** -/
theorem sum_iff : (World D m ∧ Uniform D m false) ↔ (∀ a, D a a = false) ∧ (∀ a b, D a b = D b a) ∧ ∀ u v, D u v = true → ∀ k, D (m u v) k = xor (D u k) (D v k) :=
  ⟨fun ⟨w, n⟩ => ⟨w.self, w.sym, fun _ _ uv k => if_no w n uv k⟩, fun ⟨self, sym, sum⟩ => ⟨sum_keeps self sym sum, fun u v k uv uk vk _ => by rw [sum u v uv, uk, vk]; rfl⟩⟩
/-! ## 2. Without "no maker is preferred" -/
theorem nothing_happens (D : U → U → Bool) : ∀ u v w, D (T D (fun _ v => v) u v) (T D (fun _ v => v) u w) = D v w := fun u v w => by simp [T]
/-! ## 3. The answer yes -/
/-- a and b hang together -/
inductive Linked (D : U → U → Bool) (a : U) : U → Prop
  | here : Linked D a a
  | step {b c : U} : Linked D a b → D b c = true → Linked D a c
theorem if_yes_linked (w : World D m) (y : Uniform D m true) {a b : U} (l : Linked D a b) : D a b = true ∨ Same D a b := by
  induction l with
  | here => exact .inr fun _ => rfl
  | @step b c _ bc ih =>
    rcases ih with ab | s
    · cases ac : D a c with
      | true => exact .inl rfl
      | false => exact .inr (if_yes w y ab bc ac)
    · exact .inl ((s c).trans bc)
/-! ## 4. Without "the same both ways" -/
def ring (a b : Fin 3) : Bool := b == a + 1
theorem ring_stands_still (m : Fin 3 → Fin 3 → Fin 3) (keeps : ∀ u v w, ring (T ring m u v) (T ring m u w) = ring v w) : ∀ u v, ring u v = true → m u v = v := fun u v uv => by
  have h := keeps u v (u + 2)
  have s : ∀ u : Fin 3, ring u (u + 2) = false := by decide
  rw [turn_other uv, turn_silent (s u)] at h
  revert h uv; generalize m u v = c; clear s; revert c; exact (by decide : ∀ u v c : Fin 3, ring u v = true → ring c (u + 2) = ring v (u + 2) → c = v) u v
/-- 0, 2, 3 each other to the two others; 1 is other to all three, and none of them to 1 -/
def beside (a b : Fin 4) : Bool := a != b && b != 1
/-- the turn by 1 takes 0 to 2, 2 to 3, 3 to 0; two of 0, 2, 3 make the third -/
def mk4 : Fin 4 → Fin 4 → Fin 4 | 1, 0 => 2 | 1, 2 => 3 | 1, 3 => 0 | 0, 2 => 3 | 0, 3 => 2 | 2, 0 => 3 | 2, 3 => 0 | 3, 0 => 2 | 3, 2 => 0 | _, b => b
theorem one_way_beside : (∀ a, beside a a = false) ∧ (∀ u v w, beside (T beside mk4 u v) (T beside mk4 u w) = beside v w) ∧ (∀ u v, beside u v = true → beside v u = true → ∀ w, beside (mk4 u v) w = beside (mk4 v u) w ∧ beside w (mk4 u v) = beside w (mk4 v u)) ∧
    (∀ u v, beside u v = true → beside (mk4 u v) v = true ∧ beside v (mk4 u v) = true ∧ beside u (mk4 u v) = true) ∧ beside 0 2 = true ∧ beside 2 0 = true ∧ beside 1 0 = true ∧ beside 0 1 = false := by decide
/-! ## 5. Five -/
def half (u v : Fin 5) : Fin 5 := 3 * (u + v)
theorem five : World (fun a b : Fin 5 => a != b) half ∧ (∀ u v : Fin 5, half u v + half u v = u + v) ∧ (half 0 1 = 3 ∧ half 0 3 = 4 ∧ half 1 3 = 2) ∧ (∃ u v, T (fun a b : Fin 5 => a != b) half u (T (fun a b : Fin 5 => a != b) half u v) ≠ v) ∧
    ((0 : Fin 5) != 1) = true ∧ (half 0 1 != 2) = true := by
  refine ⟨⟨by decide, by decide, by decide, by decide⟩, by decide, by decide, ⟨0, 1, by decide⟩, by decide, by decide⟩
/-! ## 6. Seven -/
/-- the third on the line of a and b; the lines are x, x + 1, x + 3 modulo 7 -/
def on (a b : Fin 7) : Fin 7 :=
  let d := b - a
  if d = 1 then a + 3 else if d = 2 then a + 6 else if d = 3 then a + 1 else if d = 4 then a + 5 else if d = 5 then a + 4 else if d = 6 then a + 2 else a
theorem seven_lines : let D : Fin 7 → Fin 7 → Bool := fun a b => a != b
    World D on ∧ (∀ u v, on u v = on v u) ∧ (∀ u v, T D on u (T D on u v) = v) ∧ (∀ u v k, D u v = true → D u k = true → D v k = true → k ≠ on u v → D (on u v) k = true) ∧
      ¬ ∀ u v w, T D on u (T D on v w) = T D on (T D on u v) (T D on u w) :=
  ⟨⟨by decide, by decide, by decide, by decide⟩, by decide, by decide, by decide, by decide⟩
/-! ## 7. From the crossing -/
/-- **Turns that carry each other along.** R u is the turn by u. u is other to w just when R u changes w. -/
theorem from_the_crossing {R : U → U → U} (D : U → U → Bool) (other : ∀ u w, D u w = false ↔ R u w = w) (own : ∀ u, R u u = u) (twice : ∀ u w, R u (R u w) = w) (cross : ∀ u v w, R u (R v w) = R (R u v) (R u w))
    (one : ∀ a b, (∀ w, R a w = R b w) → a = b) (fair : ∀ u v, D u v = true → ∀ w, D (R u v) w = D (R v u) w) : World D R := by
  have eq : ∀ {a b : Bool}, (a = false ↔ b = false) → a = b := fun {a b} h => by
    cases a <;> cases b
    · rfl
    · exact absurd (h.1 rfl) (by decide)
    · exact absurd (h.2 rfl) (by decide)
    · rfl
  have t : ∀ u w, T D R u w = R u w := fun u w => by
    cases h : D u w with
    | true => exact turn_other h
    | false => rw [turn_silent h]; exact ((other u w).1 h).symm
  have flip : ∀ u v, R u v = v → R v u = u := fun u v h => one _ _ fun w => by
    -- the turn by R v u is v, then u, then v; and v, u change nothing about each other
    have a := cross v u (R v w); rw [twice] at a
    have b := cross u v w; rw [h] at b
    rw [← a, b, twice]
  refine ⟨fun a => (other a a).2 (own a), fun a b => eq ⟨fun h => (other b a).2 (flip a b ((other a b).1 h)), fun h => (other a b).2 (flip b a ((other b a).1 h))⟩, fun u v w => ?_, fair⟩
  rw [t, t]
  refine eq ⟨fun h => (other v w).2 ?_, fun h => (other _ _).2 ?_⟩
  · have := (other _ _).1 h; rw [← cross] at this
    have := congrArg (R u) this; rwa [twice, twice] at this
  · rw [← cross, (other v w).1 h]
end Audit36
#print axioms Audit36.sum_keeps
#print axioms Audit36.sum_iff
#print axioms Audit36.nothing_happens
#print axioms Audit36.if_yes_linked
#print axioms Audit36.ring_stands_still
#print axioms Audit36.one_way_beside
#print axioms Audit36.five
#print axioms Audit36.seven_lines
#print axioms Audit36.from_the_crossing
