/-
ToWhom.lean -- "a made thing is new": new to whom? Lean 4.15.0 core only. No imports. No `sorry`.
Decision 2 says "a new item" and not to whom. Round 32 ("silence makes nothing"), round 34 and step 188 read it as: new to its own two makers. Can that be got from something weaker: new to SOMEONE who is there, now or later?
D a b is the answer of a to b; it is not asked that it is the same both ways. Nothing is other to itself. What a made thing is to w goes by a table t, what w is to it by a table r. `Made D t r c u v`: c is made of u and v.
"Notices": c is other to w (D c w), or w is other to c (D w c).
1. `nobody_else`      take two things and nothing else, and all that can be made of them, silent ones too (`Own`). If neither of the two notices c, nothing there ever does.
   `to_its_makers`    so in that world someone notices c just when one of its own two makers does.
2. `a_third_may`      with a third thing there this is false: c may be noticed by the third only. Then whether c is new hangs on something else than the two.
3. `a_part_may`       and it is false if the two were themselves made: a part of u may notice c when u and v do not. Then whether c is new hangs on how u was made, not on what it means: `same_meaning`.
So: let the answer "is it new?" be the same in every record ("Yes, only those two") and the same for any two that mean the same (decision 4), and take the record that holds just two such items. Then "new to someone who is there" is
"new to its own two makers". (Not so for "someone who COULD be there": `Audit35.could_be_noticed`. The table must hold on both sides: `Audit35.one_side_not_enough`.)
4. `for_the_sum`      with the sum as the rule: someone in the world of the two alone notices what they make just when they are other. So there silence makes nothing new to anyone.
-/
namespace ToWhom
variable {U : Type}
/-- c is made of u and v -/
def Made (D : U → U → Bool) (t r : Bool → Bool → Bool) (c u v : U) : Prop := (∀ w, D c w = t (D u w) (D v w)) ∧ ∀ w, D w c = r (D w u) (D w v)
/-- the world of u and v alone: the two, and everything made of what is there, whether other or not -/
inductive Own (D : U → U → Bool) (t r : Bool → Bool → Bool) (u v : U) : U → Prop
  | first : Own D t r u v u
  | second : Own D t r u v v
  | made {c p q : U} : Own D t r u v p → Own D t r u v q → Made D t r c p q → Own D t r u v c
/-- **Nobody else notices.** If c is silent to both its makers, it is silent to all that is ever made of them; and if both are silent to it, so is all that is ever made of them. -/
theorem nobody_else {D : U → U → Bool} {t r : Bool → Bool → Bool} (self : ∀ a, D a a = false) {u v c : U} (m : Made D t r c u v) :
    (D c u = false → D c v = false → ∀ w, Own D t r u v w → D c w = false) ∧ (D u c = false → D v c = false → ∀ w, Own D t r u v w → D w c = false) := by
  constructor
  · intro cu cv
    have r00 : r false false = false := by have := m.2 c; rwa [self, cu, cv, eq_comm] at this
    intro w h; induction h with
    | first => exact cu
    | second => exact cv
    | made _ _ n ip iq => rw [n.2, ip, iq]; exact r00
  · intro uc vc
    have t00 : t false false = false := by have := m.1 c; rwa [self, uc, vc, eq_comm] at this
    intro w h; induction h with
    | first => exact uc
    | second => exact vc
    | made _ _ n ip iq => rw [n.1, ip, iq]; exact t00
/-- **To its own two makers.** In the world of the two alone, someone notices c just when one of the two does. -/
theorem to_its_makers {D : U → U → Bool} {t r : Bool → Bool → Bool} (self : ∀ a, D a a = false) {u v c : U} (m : Made D t r c u v) :
    ((∃ w, Own D t r u v w ∧ D c w = true) ↔ D c u = true ∨ D c v = true) ∧ ((∃ w, Own D t r u v w ∧ D w c = true) ↔ D u c = true ∨ D v c = true) := by
  have no : ∀ {b : Bool}, ¬ b = true → b = false := fun {b} h => by cases b <;> first | rfl | exact absurd rfl h
  refine ⟨⟨fun ⟨w, h, e⟩ => ?_, fun h => h.elim (fun h => ⟨u, .first, h⟩) fun h => ⟨v, .second, h⟩⟩, ⟨fun ⟨w, h, e⟩ => ?_, fun h => h.elim (fun h => ⟨u, .first, h⟩) fun h => ⟨v, .second, h⟩⟩⟩
  · by_cases a : D c u = true
    · exact .inl a
    · by_cases b : D c v = true
      · exact .inr b
      · have := (nobody_else self m).1 (no a) (no b) w h; rw [e] at this; cases this
  · by_cases a : D u c = true
    · exact .inl a
    · by_cases b : D v c = true
      · exact .inr b
      · have := (nobody_else self m).2 (no a) (no b) w h; rw [e] at this; cases this
/-! ## With something else there -/
/-- 0 and 1 are silent to each other; 2 is other to 0 only; 3 is made of 0 and 1 by the sum -/
def third (a b : Fin 4) : Bool := (a == 2 && (b == 0 || b == 3)) || (b == 2 && (a == 0 || a == 3))
/-- **A third may.** 3, made of 0 and 1, is noticed by 2 and by neither of its makers. -/
theorem a_third_may : (∀ a, third a a = false) ∧ (∀ a b, third a b = third b a) ∧ Made third xor xor 3 0 1 ∧ third 0 1 = false ∧ third 3 0 = false ∧ third 3 1 = false ∧ third 3 2 = true := by
  unfold Made; decide
/-- p, q, v start; p and q are other; v is silent to both. 3 = [p, q]; 4 = [3, v]; 5 is a start item that means what 3 means -/
def parts (a b : Fin 6) : Bool :=
  let m : Fin 6 → Fin 4 := fun i => match i with | 0 => 1 | 1 => 2 | 2 => 0 | 3 => 3 | 4 => 3 | 5 => 3
  m a != 0 && m b != 0 && m a != m b
/-- **A part may.** 4 is made of 3 and 2, which are silent to each other and to it. But 0, a part of 3, notices it. -/
theorem a_part_may : (∀ a, parts a a = false) ∧ Made parts xor xor 3 0 1 ∧ parts 0 1 = true ∧ Made parts xor xor 4 3 2 ∧ parts 3 2 = false ∧ parts 4 3 = false ∧ parts 4 2 = false ∧ parts 4 0 = true := by
  unfold Made; decide
/-- **The same meaning, and no part.** 5 means what 3 means: no comparison tells them apart. 4 is made of 5 and 2 as well as of 3 and 2. In the world of 5 and 2 alone nobody notices it. -/
theorem same_meaning : (∀ w, parts 5 w = parts 3 w) ∧ Made parts xor xor 4 5 2 ∧ ∀ w, Own parts xor xor 5 2 w → parts 4 w = false := by
  have m : Made parts xor xor 4 5 2 := by unfold Made; decide
  exact ⟨by decide, m, (nobody_else (by decide) m).1 (by decide) (by decide)⟩
/-! ## With the sum -/
/-- **Someone notices just when the two are other.** -/
theorem for_the_sum {D : U → U → Bool} (self : ∀ a, D a a = false) (sym : ∀ a b, D a b = D b a) {u v c : U} (m : Made D xor xor c u v) : (∃ w, Own D xor xor u v w ∧ D c w = true) ↔ D u v = true := by
  rw [(to_its_makers self m).1, m.1 u, m.1 v, self, self, sym v u]
  cases D u v <;> decide
#print axioms nobody_else
#print axioms to_its_makers
#print axioms a_third_may
#print axioms a_part_may
#print axioms same_meaning
#print axioms for_the_sum
end ToWhom
