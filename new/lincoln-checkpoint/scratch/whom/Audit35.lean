/-
Audit35.lean -- audit of TOWHOM.md and ToWhom.lean (round 35). Lean 4.15.0, core only. No `sorry`. Imports ToWhom, and Silence (for frames).
1. `one_side_not_enough`     with a table on one side only, someone in the world of the two alone may notice what neither maker does. `other_half`: but for "w is other to c" one side is enough.
2. `only_others`             if only others make, the world of the two alone is smaller, and the result holds as before.
3. `any_answers`             the result holds for any number of answers.
4. `could_be_noticed`        a law that reads the meanings of the two and nothing else, in every record, names nothing, and calls new what someone COULD notice: u and v do not mean the same. It makes something of the silent a and c of a row.
                             So "only those two" and "meanings only", taken as the chain's Lean has them, do not give "to its own two makers". What excludes this law is "no anchor beyond the pair".
5. `on_one_pair`             on one pair nothing of this matters: what two silent ones make is silent to all.
6. `a_part_may_2`            an example for "a part may" in which every thing is other to something.
7. `enough_for_two_worlds`   "someone notices, one way or the other" can stand in round 34's `two_way_world` and `one_way_world` for "not nothing, as the two see it".
-/
import ToWhom
import Silence
import Audit34
namespace Audit35
open ToWhom
variable {U : Type}
/-! ## 1, 2, 3 -/
/-- things 0 to 3. 3 to 2 is the only difference beside 0 to 2 -/
def lone (a b : Fin 4) : Bool := b == 2 && (a == 0 || a == 3)
/-- **One side is not enough.** By the sum on the one side: 3 is made of 0 and 1, 2 is made of 0 and 0. 3 is silent to 0 and 1 and they to it. But 3 is other to 2. -/
theorem one_side_not_enough : (∀ a, lone a a = false) ∧ (∀ w, lone 3 w = xor (lone 0 w) (lone 1 w)) ∧ (∀ w, lone 2 w = xor (lone 0 w) (lone 0 w)) ∧ (lone 3 0 = false ∧ lone 3 1 = false ∧ lone 0 3 = false ∧ lone 1 3 = false) ∧ lone 3 2 = true := by decide
/-- the world of the two alone, with a table on one side only -/
inductive Own1 (D : U → U → Bool) (t : Bool → Bool → Bool) (u v : U) : U → Prop
  | first : Own1 D t u v u
  | second : Own1 D t u v v
  | made {c p q : U} : Own1 D t u v p → Own1 D t u v q → (∀ w, D c w = t (D p w) (D q w)) → Own1 D t u v c
theorem other_half {D : U → U → Bool} {t : Bool → Bool → Bool} (self : ∀ a, D a a = false) {u v c : U} (m : ∀ w, D c w = t (D u w) (D v w)) (uc : D u c = false) (vc : D v c = false) : ∀ w, Own1 D t u v w → D w c = false := by
  have t00 : t false false = false := by have := m c; rwa [self, uc, vc, eq_comm] at this
  intro w h; induction h with
  | first => exact uc
  | second => exact vc
  | made _ _ n ip iq => rw [n, ip, iq]; exact t00
/-- the world of the two alone if only others make -/
inductive OwnOthers (D : U → U → Bool) (t r : Bool → Bool → Bool) (u v : U) : U → Prop
  | first : OwnOthers D t r u v u
  | second : OwnOthers D t r u v v
  | made {c p q : U} : OwnOthers D t r u v p → OwnOthers D t r u v q → D p q = true → Made D t r c p q → OwnOthers D t r u v c
theorem only_others {D : U → U → Bool} {t r : Bool → Bool → Bool} (self : ∀ a, D a a = false) {u v c : U} (m : Made D t r c u v) :
    ((∃ w, OwnOthers D t r u v w ∧ D c w = true) ↔ D c u = true ∨ D c v = true) ∧ ((∃ w, OwnOthers D t r u v w ∧ D w c = true) ↔ D u c = true ∨ D v c = true) := by
  have up : ∀ {w}, OwnOthers D t r u v w → Own D t r u v w := fun h => by
    induction h with
    | first => exact .first
    | second => exact .second
    | made _ _ _ n ip iq => exact .made ip iq n
  exact ⟨⟨fun ⟨w, h, e⟩ => (to_its_makers self m).1.1 ⟨w, up h, e⟩, fun h => h.elim (fun h => ⟨u, .first, h⟩) fun h => ⟨v, .second, h⟩⟩,
    ⟨fun ⟨w, h, e⟩ => (to_its_makers self m).2.1 ⟨w, up h, e⟩, fun h => h.elim (fun h => ⟨u, .first, h⟩) fun h => ⟨v, .second, h⟩⟩⟩
/-- any set of answers, z for silent -/
inductive OwnA {A : Type} (D : U → U → A) (t r : A → A → A) (u v : U) : U → Prop
  | first : OwnA D t r u v u
  | second : OwnA D t r u v v
  | made {c p q : U} : OwnA D t r u v p → OwnA D t r u v q → (∀ w, D c w = t (D p w) (D q w)) → (∀ w, D w c = r (D w p) (D w q)) → OwnA D t r u v c
theorem any_answers {A : Type} {z : A} {D : U → U → A} {t r : A → A → A} (self : ∀ a, D a a = z) {u v c : U} (m : ∀ w, D c w = t (D u w) (D v w)) (n : ∀ w, D w c = r (D w u) (D w v)) :
    (D c u = z → D c v = z → ∀ w, OwnA D t r u v w → D c w = z) ∧ (D u c = z → D v c = z → ∀ w, OwnA D t r u v w → D w c = z) := by
  constructor
  · intro cu cv
    have r0 : r z z = z := by have := n c; rwa [self, cu, cv, eq_comm] at this
    intro w h; induction h with
    | first => exact cu
    | second => exact cv
    | made _ _ _ k ip iq => rw [k, ip, iq]; exact r0
  · intro uc vc
    have t0 : t z z = z := by have := m c; rwa [self, uc, vc, eq_comm] at this
    intro w h; induction h with
    | first => exact uc
    | second => exact vc
    | made _ _ k _ ip iq => rw [k, ip, iq]; exact t0
/-! ## 4. Someone could notice -/
section
open OnlyThoseTwo Thing Silence
variable {M : Type} (F : Frame M)
theorem turn_back (a m : M) : turn F a (turn F a m) = m := by
  cases h : F.B a m with
  | false => rw [turn_zero F h, turn_zero F h]
  | true => rw [turn_one F h, turn_one F (by rw [F.B_add, h, F.self]; rfl), F.back]
/-- u and v do not mean the same -/
def differ : Law M := fun _ u v => mean F u ≠ mean F v
theorem could_be_noticed : (OnlyTwo (differ F) ∧ ByMeaning F (differ F) ∧ NoNames F (differ F) ∧ ∀ R u v, F.B (mean F u) (mean F v) = true → differ F R u v) ∧
    two.B (mean two a) (mean two c) = false ∧ differ two [] a c ∧ two.B (mean two (made a c)) (mean two d) = true := by
  refine ⟨⟨fun _ _ _ _ h => h, fun _ _ _ _ _ h k l => fun e => l (h.trans (e.trans k.symm)), fun s _ u v h => fun e => h ?_, fun _ u v h => fun e => ?_⟩, by decide, by unfold differ; decide, by decide⟩
  · rw [mean_turnT, mean_turnT] at e; have := congrArg (turn F s) e; rwa [turn_back, turn_back] at this
  · rw [e, F.self] at h; cases h
/-! ## 5. One pair -/
/-- **On one pair,** u and v each other to something and silent to each other: what they would make is silent to all. No one ever notices, whoever is there. -/
theorem on_one_pair (u v : Thing (Fin 4)) (hu : ∃ m, one.B (mean one u) m = true) (hv : ∃ m, one.B (mean one v) m = true) (s : one.B (mean one u) (mean one v) = false) : ∀ m, one.B (mean one (made u v)) m = false := by
  have key : ∀ a b k : Fin 4, one.B a k = true → ∀ l, one.B b l = true → one.B a b = false → ∀ m, one.B (one.add a b) m = false := by decide
  obtain ⟨k, hk⟩ := hu; obtain ⟨l, hl⟩ := hv
  exact key _ _ k hk l hl s
end
/-! ## 6. A part may, with nothing silent to all -/
/-- items p, q, r, v: p-q, q-r, p-v, q-v. As sums of those: 0 p, 1 q, 2 r, 3 v, 4 = [p, q], 5 = [4, r], 6 = [5, v], 7 an item that means what 5 means -/
def items (i : Fin 8) (j : Fin 4) : Bool := match i with | 0 => j == 0 | 1 => j == 1 | 2 => j == 2 | 3 => j == 3 | 4 => j == 0 || j == 1 | 5 => j != 3 | 6 => true | 7 => j != 3
def net (i j : Fin 4) : Bool := (i.1, j.1) ∈ ([(0, 1), (1, 0), (1, 2), (2, 1), (0, 3), (3, 0), (1, 3), (3, 1)] : List (Nat × Nat))
def par (a b : Fin 8) : Bool := [0, 1, 2, 3].foldl (fun s i => [0, 1, 2, 3].foldl (fun s j => xor s (items a i && items b j && net i j)) s) false
/-- **A part may, and every thing is other to something.** 5 is made of 4 and 2, both others, and 4 of 0 and 1. 5 and 3 are silent to each other, and neither notices 6, what they make. A part of 5, thing 1, does. A start item 7 means what 5 means, and with 3 alone nobody notices. -/
theorem a_part_may_2 : (∀ a, par a a = false) ∧ (∀ a, ∃ b, par a b = true) ∧ (Made par xor xor 4 0 1 ∧ par 0 1 = true) ∧ (Made par xor xor 5 4 2 ∧ par 4 2 = true) ∧ (Made par xor xor 6 5 3 ∧ par 5 3 = false) ∧
    (par 6 5 = false ∧ par 6 3 = false ∧ par 6 1 = true) ∧ (∀ w, par 7 w = par 5 w) ∧ ∀ w, Own par xor xor 7 3 w → par 6 w = false := by
  have m : Made par xor xor 6 7 3 := by unfold Made; decide
  exact ⟨by decide, by decide, by unfold Made; decide, by unfold Made; decide, by unfold Made; decide, by decide, by decide, (nobody_else (by decide) m).1 (by decide) (by decide)⟩
/-! ## 7. Round 34 with the weaker demand -/
/-- in the world of the two alone, someone notices what they make, or it notices someone -/
def NewToSomeone (D : U → U → Bool) (t : Bool → Bool → Bool) (u v : U) : Prop := ∀ c, Made D t t c u v → ∃ w, Own D t t u v w ∧ (D c w = true ∨ D w c = true)
theorem not_nothing {D : U → U → Bool} {t : Bool → Bool → Bool} (w : Audit34.Sides D t) {u v : U} (uv : D u v = true) (n : NewToSomeone D t u v) : ∃ c, Made D t t c u v ∧ ¬ (D c u = false ∧ D c v = false) := by
  obtain ⟨c, r, l⟩ := w.makes u v uv
  refine ⟨c, ⟨r, l⟩, fun ⟨cu, cv⟩ => ?_⟩
  have m : Made D t t c u v := ⟨r, l⟩
  obtain ⟨x, o, h⟩ := n c m
  have k := to_its_makers w.self m
  have : D u c = true ∨ D v c = true := by
    rcases h with h | h
    · rcases k.1.1 ⟨x, o, h⟩ with h | h
      · rw [cu] at h; cases h
      · rw [cv] at h; cases h
    · exact k.2.1 ⟨x, o, h⟩
  -- the four answers are read off the same three places of the table
  have a := r u; have b := r v; have a' := l u; have b' := l v
  rw [w.self, cu] at a; rw [w.self, uv, cv] at b; rw [w.self, uv] at a'; rw [w.self] at b'
  rw [w.fair true false] at b
  rcases this with h | h
  · rw [a', ← b] at h; cases h
  · rw [b', w.fair, ← a] at h; cases h
/-- rows decide whether c is noticed: any two things with the rows of [u, v] say the same -/
theorem enough_for_two_worlds {D : U → U → Bool} {t : Bool → Bool → Bool} (w : Audit34.Sides D t) {u v : U} (uv : D u v = true) (n : NewToSomeone D t u v) : Audit34.NotNothing D t u v := by
  obtain ⟨c, m, h⟩ := not_nothing w uv n
  exact fun c' r k => h ⟨(m.1 u).trans ((r u).symm.trans k.1), (m.1 v).trans ((r v).symm.trans k.2)⟩
end Audit35
#print axioms Audit35.one_side_not_enough
#print axioms Audit35.other_half
#print axioms Audit35.only_others
#print axioms Audit35.any_answers
#print axioms Audit35.could_be_noticed
#print axioms Audit35.on_one_pair
#print axioms Audit35.a_part_may_2
#print axioms Audit35.enough_for_two_worlds
