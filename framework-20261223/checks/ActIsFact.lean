import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.BigOperators.Group.List
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.Tactic
/-! # When is an act a fact? Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027. (CHAIN step 290)
Signed things are a group G; z is the opposite sign. Any two things are silent (they change places freely) or other (they change places with z). A bank holds a signed thing at each place, 1 where nothing is. A hit of i on j: if the two are other, j becomes j times i, in its own place (step 286). A thing is charged if its square is z.
1. `turn`          for a charged a: leave what is silent to a, multiply by a what is other to it. This keeps all products, so it is a symmetry of the whole.
   `same_to_all`   no program tells a bank from the bank turned as a whole, whatever it compares or multiplies together, now or after any hits.
2. `only_a_name`   if the actor is charged and other to nothing held but its target, the hit is that turn: nothing inside tells that it was done.
3. `a_fact`        if the actor is other to a third thing held, one comparison comes out other than before: that of the target with the third.
   `fact_iff`      so a hit can be told from inside just when there is such a third.
4. `two_alone`     so where only two things are held no hit is ever a fact. -/
set_option linter.unusedVariables false
namespace ActIsFact
variable {G : Type*} [Group G] (z : G)
/-- the opposite sign -/
structure Sign : Prop where
  two : z * z = 1
  mid : ∀ g, g * z = z * g
  ne : z ≠ 1
def Silent (a b : G) : Prop := a * b = b * a
def Other (a b : G) : Prop := a * b = z * (b * a)
/-- any two are silent or other -/
def Two : Prop := ∀ a b : G, Silent a b ∨ Other z a b
variable {z}
theorem not_both (S : Sign z) {a b : G} (h : Silent a b) : ¬Other z a b := fun o => S.ne (by have e : z * (b * a) = b * a := o.symm.trans h; simpa using e)
theorem other_back (S : Sign z) {a b : G} (h : Other z a b) : Other z b a := by
  show b * a = z * (a * b); rw [show a * b = z * (b * a) from h, ← mul_assoc, S.two, one_mul]
theorem other_silent {a b c : G} (S : Sign z) (ha : Other z a c) (hb : Silent b c) : Other z (a * b) c := by
  show a * b * c = z * (c * (a * b)); rw [mul_assoc, show b * c = c * b from hb, ← mul_assoc, show a * c = z * (c * a) from ha]; simp only [mul_assoc]
theorem silent_other {a b c : G} (S : Sign z) (ha : Silent a c) (hb : Other z b c) : Other z (a * b) c := by
  show a * b * c = z * (c * (a * b)); rw [mul_assoc, show b * c = z * (c * b) from hb, ← mul_assoc, S.mid, mul_assoc, ← mul_assoc a, show a * c = c * a from ha]; simp only [mul_assoc]
theorem other_other {a b c : G} (S : Sign z) (ha : Other z a c) (hb : Other z b c) : Silent (a * b) c := by
  show a * b * c = c * (a * b); rw [mul_assoc, show b * c = z * (c * b) from hb, ← mul_assoc, S.mid, mul_assoc, ← mul_assoc a, show a * c = z * (c * a) from ha, mul_assoc z, ← mul_assoc z z, S.two, one_mul]; simp only [mul_assoc]
theorem silent_silent {a b c : G} (ha : Silent a c) (hb : Silent b c) : Silent (a * b) c := by
  show a * b * c = c * (a * b); rw [mul_assoc, show b * c = c * b from hb, ← mul_assoc, show a * c = c * a from ha, mul_assoc]

/-! ## 1. The turn of the whole -/
open Classical in
noncomputable def turnBy (a x : G) : G := if Other z x a then x * a else x
/-- **The turn by a charged thing keeps all products** -/
theorem turn_mul (S : Sign z) (T : Two z) {a : G} (charged : a * a = z) (x y : G) : turnBy (z := z) a (x * y) = turnBy (z := z) a x * turnBy (z := z) a y := by
  unfold turnBy
  rcases T x a with hx | hx <;> rcases T y a with hy | hy
  · rw [if_neg (not_both S (silent_silent hx hy)), if_neg (not_both S hx), if_neg (not_both S hy)]
  · rw [if_pos (silent_other S hx hy), if_neg (not_both S hx), if_pos hy, mul_assoc]
  · rw [if_pos (other_silent S hx hy), if_pos hx, if_neg (not_both S hy), mul_assoc, mul_assoc, show y * a = a * y from hy]
  · rw [if_neg (not_both S (other_other S hx hy)), if_pos hx, if_pos hy]
    exact Eq.symm <| calc x * a * (y * a) = x * (a * y) * a := by simp only [mul_assoc]
      _ = x * (z * (y * a)) * a := by rw [show a * y = z * (y * a) from other_back S hy]
      _ = x * z * y * (a * a) := by simp only [mul_assoc]
      _ = z * (x * y * z) := by rw [S.mid, charged]; simp only [mul_assoc]
      _ = x * y := by rw [S.mid, ← mul_assoc, S.two, one_mul]
theorem turn_inj (S : Sign z) (T : Two z) {a : G} (charged : a * a = z) {x y : G} (h : turnBy (z := z) a x = turnBy (z := z) a y) : x = y := by
  have self : Silent a a := rfl
  have keep : ∀ x, Other z x a → Other z (x * a) a := fun x h => other_silent S h self
  unfold turnBy at h
  by_cases hx : Other z x a <;> by_cases hy : Other z y a
  · rw [if_pos hx, if_pos hy] at h; exact mul_right_cancel h
  · rw [if_pos hx, if_neg hy] at h; exact absurd (h ▸ keep x hx) hy
  · rw [if_neg hx, if_pos hy] at h; exact absurd (h ▸ keep y hy) hx
  · rwa [if_neg hx, if_neg hy] at h
/-- the turn of the whole, as a map that keeps products -/
noncomputable def turn (S : Sign z) (T : Two z) (a : G) (charged : a * a = z) : G →* G where
  toFun := turnBy (z := z) a
  map_one' := by
    unfold turnBy; rw [if_neg (not_both S (show Silent 1 a by show 1 * a = a * 1; rw [one_mul, mul_one]))]
  map_mul' := turn_mul S T charged
theorem turn_z (S : Sign z) (T : Two z) (a : G) (charged : a * a = z) : turn S T a charged z = z := by
  show turnBy (z := z) a z = z; unfold turnBy; rw [if_neg (not_both S (show Silent z a from (S.mid a).symm))]

/-! ## 2. Programs in a bank -/
inductive Look | other (i j : ℕ) | same (i j : ℕ) | one (w : List ℕ) | minus (w : List ℕ)
inductive Prog (R : Type*) | say (r : R) | ask (q : Look) (k : Bool → Prog R) | act (i j : ℕ) (k : Prog R)
open Classical in
noncomputable def look : Look → (ℕ → G) → Bool
  | .other i j, s => decide (Other z (s i) (s j)) | .same i j, s => decide (s i = s j) | .one w, s => decide ((w.map s).prod = 1) | .minus w, s => decide ((w.map s).prod = z)
open Classical in
noncomputable def hit (i j : ℕ) (s : ℕ → G) : ℕ → G := Function.update s j (if Other z (s i) (s j) then s j * s i else s j)
noncomputable def run {R : Type*} : Prog R → (ℕ → G) → R | .say r, _ => r | .ask q k, s => run (k (look (z := z) q s)) s | .act i j k, s => run k (hit (z := z) i j s)
section
variable (f : G →* G) (fz : f z = z) (inj : ∀ x y, f x = f y → x = y)
include fz inj
theorem other_map (a b : G) : Other z (f a) (f b) ↔ Other z a b :=
  ⟨fun h => inj _ _ (by rw [map_mul, map_mul, map_mul, fz]; exact h), fun h => by show f a * f b = z * (f b * f a); rw [← map_mul, show a * b = z * (b * a) from h, map_mul, map_mul, fz]⟩
/-- **Turned as a whole, the bank is the same to everyone in it** -/
theorem same_to_all {R : Type*} : ∀ (p : Prog R) (s : ℕ → G), run (z := z) p (fun i => f (s i)) = run (z := z) p s
  | .say r, s => rfl
  | .ask q k, s => by
    have e : look (z := z) q (fun i => f (s i)) = look (z := z) q s := by
      have pm : ∀ w : List ℕ, (w.map fun i => f (s i)).prod = f (w.map s).prod := fun w => by rw [map_list_prod, List.map_map]; rfl
      cases q with
      | other i j => exact decide_eq_decide.2 (other_map f fz inj _ _)
      | same i j => exact decide_eq_decide.2 ⟨inj _ _, fun h => congrArg f h⟩
      | one w => simp only [look]; rw [pm]; exact decide_eq_decide.2 ⟨fun h => inj _ _ (by rw [h, map_one]), fun h => by rw [h, map_one]⟩
      | minus w => simp only [look]; rw [pm]; exact decide_eq_decide.2 ⟨fun h => inj _ _ (by rw [h, fz]), fun h => by rw [h, fz]⟩
    show run (k _) _ = run (k _) s; rw [e]; exact same_to_all _ s
  | .act i j k, s => by
    have e : hit (z := z) i j (fun i => f (s i)) = fun m => f (hit (z := z) i j s m) := by
      funext m; unfold hit
      by_cases c : m = j
      · subst c; rw [Function.update_self, Function.update_self]
        by_cases o : Other z (s i) (s m)
        · rw [if_pos o, if_pos ((other_map f fz inj _ _).2 o), map_mul]
        · rw [if_neg o, if_neg fun h => o ((other_map f fz inj _ _).1 h)]
      · rw [Function.update_of_ne c, Function.update_of_ne c]
    show run k _ = run k _; rw [e]; exact same_to_all k _
end

/-! ## 3. When an act is a fact -/
/-- **Only a name.** The actor is charged and other to nothing held but its target. Then no program tells the bank after the hit from the bank before it -/
theorem only_a_name (S : Sign z) (T : Two z) {R : Type*} (s : ℕ → G) (i j : ℕ) (charged : s i * s i = z) (alone : ∀ k, k ≠ j → ¬Other z (s i) (s k)) (p : Prog R) : run (z := z) p (hit (z := z) i j s) = run (z := z) p s := by
  have e : hit (z := z) i j s = fun k => turn S T (s i) charged (s k) := by
    funext k; show _ = turnBy (z := z) (s i) (s k); unfold turnBy
    by_cases c : k = j
    · subst c; rw [hit, Function.update_self]
      by_cases o : Other z (s i) (s k)
      · rw [if_pos o, if_pos (other_back S o)]
      · rw [if_neg o, if_neg fun h => o (other_back S h)]
    · rw [hit, Function.update_of_ne c, if_neg fun h => alone k c (other_back S h)]
  rw [e]; exact same_to_all (turn S T (s i) charged) (turn_z S T _ charged) (fun x y => turn_inj S T charged) p s
/-- **A fact.** The actor hits j, and is other to a third thing k. Then the comparison of j with k is not what it was -/
theorem a_fact (S : Sign z) (T : Two z) (s : ℕ → G) (i j k : ℕ) (kj : k ≠ j) (h : Other z (s i) (s j)) (third : Other z (s i) (s k)) : Other z (hit (z := z) i j s j) (hit (z := z) i j s k) ↔ ¬Other z (s j) (s k) := by
  have ej : hit (z := z) i j s j = s j * s i := by rw [hit, Function.update_self, if_pos h]
  have ek : hit (z := z) i j s k = s k := by rw [hit, Function.update_of_ne kj]
  rw [ej, ek]; rcases T (s j) (s k) with q | q
  · exact ⟨fun _ => not_both S q, fun _ => silent_other S q third⟩
  · exact ⟨fun o => absurd o (not_both S (other_other S q third)), fun n => absurd q n⟩
/-- **A hit by a charged thing can be told from inside just when the actor is other to a third thing that is held** -/
theorem fact_iff (S : Sign z) (T : Two z) (s : ℕ → G) (i j : ℕ) (charged : s i * s i = z) (h : Other z (s i) (s j)) :
    (∃ p : Prog Bool, run (z := z) p (hit (z := z) i j s) ≠ run (z := z) p s) ↔ ∃ k, k ≠ j ∧ Other z (s i) (s k) := by
  constructor
  · rintro ⟨p, hp⟩; by_contra no; push_neg at no; exact hp (only_a_name S T s i j charged no p)
  · rintro ⟨k, kj, o⟩
    refine ⟨.ask (.other j k) .say, fun e => ?_⟩
    have e' : Other z (hit (z := z) i j s j) (hit (z := z) i j s k) ↔ Other z (s j) (s k) := by classical exact decide_eq_decide.1 e
    have f := a_fact S T s i j k kj h o
    by_cases q : Other z (s j) (s k)
    · exact f.1 (e'.2 q) q
    · exact q (e'.1 (f.2 q))
/-- **Two alone.** Where only two things are held, both charged, no hit of one on the other is ever a fact -/
theorem two_alone (S : Sign z) (T : Two z) {R : Type*} (s : ℕ → G) (i j : ℕ) (charged : s i * s i = z) (only : ∀ k, k ≠ i → k ≠ j → s k = 1) (p : Prog R) : run (z := z) p (hit (z := z) i j s) = run (z := z) p s :=
  only_a_name S T s i j charged (fun k kj o => by
    by_cases ki : k = i
    · subst ki; exact not_both S (show Silent (s k) (s k) from rfl) o
    · rw [only k ki kj] at o; exact not_both S (show Silent (s i) 1 by show s i * 1 = 1 * s i; rw [one_mul, mul_one]) o) p
/-- there is such a register: the eight signed words of one pair -/
theorem there_is_one : Sign (QuaternionGroup.a 2 : QuaternionGroup 2) ∧ Two (QuaternionGroup.a 2 : QuaternionGroup 2) ∧ (QuaternionGroup.a 1 * QuaternionGroup.a 1 : QuaternionGroup 2) = QuaternionGroup.a 2 ∧ (QuaternionGroup.xa 0 * QuaternionGroup.xa 0 : QuaternionGroup 2) = QuaternionGroup.a 2 := by
  refine ⟨⟨by decide, by decide, by decide⟩, ?_, by decide, by decide⟩
  unfold Two Silent Other; decide
end ActIsFact
#print axioms ActIsFact.turn_mul
#print axioms ActIsFact.same_to_all
#print axioms ActIsFact.only_a_name
#print axioms ActIsFact.a_fact
#print axioms ActIsFact.fact_iff
#print axioms ActIsFact.two_alone
#print axioms ActIsFact.there_is_one
