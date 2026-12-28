/-! # Read by a rule. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
One pair, x and y, fired again and again. A thing is how it was made (decision 2). What kind of reading tells [x, y] from [y, x], and still works when
firing is repeated? An item cannot (F3). A reader made for one thing fails at the next firing. A rule on meanings can, and if it singles out no meaning, it is the sign. -/
namespace ReadByARule
inductive M where
  | x | y | z
deriving DecidableEq
inductive Th where
  | x | y
  | made (u v : Th)
deriving DecidableEq
open M
/-- the third meaning; for two alike the value is not used -/
def third : M → M → M
  | .x, .y => z | .y, .x => z | .y, .z => x | .z, .y => x | .z, .x => y | .x, .z => y
  | p, _ => p
def mean : Th → M
  | .x => x
  | .y => y
  | .made u v => third (mean u) (mean v)
/-- what firing makes: only two of other meaning fire -/
inductive Made : Th → Prop
  | x : Made .x
  | y : Made .y
  | fire (u v : Th) : Made u → Made v → mean u ≠ mean v → Made (.made u v)
/-! ## 1. An item cannot tell the two apart -/
/-- **1.** An item's answers add up over firing (F3, F8). So it answers [u, v] and [v, u] alike, always. -/
theorem an_item_never_tells (W : Th → Bool) (adds : ∀ u v, W (.made u v) = xor (W u) (W v)) (u v : Th) : W (.made u v) = W (.made v u) := by
  rw [adds, adds]; exact Bool.xor_comm _ _
/-! ## 2. A reader made for one thing does not last -/
def t : Th := .made .x .y
def s : Th := .made .y .x
/-- a reader that answers `d` otherwise, and adds up everywhere else -/
def only (d : Th) : Th → Bool
  | .x => false
  | .y => false
  | .made u v => xor (xor (only d u) (only d v)) (decide (Th.made u v = d))
/-- **2.** W reads t, V reads s. There is a made thing u that means x and that W and V answer as they answer x. Fire each with y: the two results mean the
same, and W answers them otherwise. So the meaning and the answers at hand are not the state of F21: this reader also has to know that x is x itself. -/
theorem does_not_last : ∃ u, Made u ∧ mean u = mean .x ∧ only t u = only t .x ∧ only s u = only s .x ∧
    mean (.made u .y) = mean (.made .x .y) ∧ only t (.made u .y) ≠ only t (.made .x .y) := by
  refine ⟨.made s (.made s .x), ?_, by decide, by decide, by decide, by decide, by decide⟩
  have hs : Made s := .fire _ _ .y .x (by decide)
  exact .fire _ _ hs (.fire _ _ hs .x (by decide)) (by decide)
/-! ## 3. A rule lasts -/
/-- a rule b on meanings: the answers add up, but for one bit that depends on the two meanings that fire -/
def rd (b : M → M → Bool) : Th → Bool
  | .x => false
  | .y => false
  | .made u v => xor (xor (rd b u) (rd b v)) (b (mean u) (mean v))
/-- **3.** What means the same and is answered alike goes on so, whatever fires next. So the meaning and the answer are a state (F21). -/
theorem a_rule_lasts (b : M → M → Bool) (u u' v v' : Th) (h : mean u = mean u') (a : rd b u = rd b u') (h' : mean v = mean v') (a' : rd b v = rd b v') :
    mean (.made u v) = mean (.made u' v') ∧ rd b (.made u v) = rd b (.made u' v') := by
  simp only [mean, rd, h, a, h', a', and_self]
/-- **4. A constant is only the name of "+".** Adding one bit to the rule changes the answer on the things that mean z, and on no other. So it changes no
comparison of two things with one meaning. -/
theorem a_constant_is_a_name (b : M → M → Bool) (k : Bool) (d : Th) (m : Made d) :
    rd (fun p r => xor (b p r) k) d = xor (rd b d) (k && decide (mean d = z)) := by
  induction m with
  | x => cases k <;> rfl
  | y => cases k <;> rfl
  | fire u v _ _ o iu iv =>
    have key : ∀ (p r : M) (c e f : Bool), p ≠ r →
        xor (xor (xor e (k && decide (p = z))) (xor f (k && decide (r = z)))) (xor c k) = xor (xor (xor e f) c) (k && decide (third p r = z)) := by
      intro p r c e f o
      cases p <;> cases r <;> first | exact absurd rfl o | (cases c <;> cases e <;> cases f <;> cases k <;> rfl)
    simp only [rd, iu, iv, mean]; exact key _ _ _ _ _ o
theorem same_comparisons (b : M → M → Bool) (k : Bool) (d e : Th) (m : Made d) (n : Made e) (h : mean d = mean e) :
    xor (rd (fun p r => xor (b p r) k) d) (rd (fun p r => xor (b p r) k) e) = xor (rd b d) (rd b e) := by
  rw [a_constant_is_a_name b k d m, a_constant_is_a_name b k e n, h]
  cases rd b d <;> cases rd b e <;> cases (k && decide (mean e = z)) <;> rfl
/-! ## 4. The rule is forced -/
/-- the round: x to y to z to x -/
def nx : M → M
  | .x => y | .y => z | .z => x
/-- x and y change places -/
def sw : M → M
  | .x => y | .y => x | .z => z
/-- the sign: 1 when the pair fires against the round -/
def sign (p r : M) : Bool := decide (p = nx r)
/-- the rule stays the same, up to the name of "+" (4), when the three meanings change names by g -/
def Same (g : M → M) (b : M → M → Bool) : Prop := ∃ k, ∀ p r, p ≠ r → b (g p) (g r) = xor (b p r) k
/-- **5. Forced.** A rule that singles out no meaning reads nothing, or it is the sign, up to the name of "+". Only the round is needed. -/
theorem it_is_the_sign (b : M → M → Bool) (h : Same nx b) :
    (∃ k, ∀ p r, p ≠ r → b p r = k) ∨ ∃ k, ∀ p r, p ≠ r → b p r = xor (sign p r) k := by
  obtain ⟨k, a⟩ := h
  have a1 := a x y (by decide); have a2 := a y z (by decide); have a3 := a z x (by decide)
  have a4 := a y x (by decide); have a5 := a z y (by decide); have a6 := a x z (by decide)
  simp only [nx] at a1 a2 a3 a4 a5 a6
  by_cases e : b x y = b y x
  · left; refine ⟨b x y, fun p r o => ?_⟩
    revert e a1 a2 a3 a4 a5 a6
    cases p <;> cases r <;> first | exact absurd rfl o | (cases b x y <;> cases b y x <;> cases b y z <;> cases b z y <;> cases b z x <;> cases b x z <;> cases k <;> decide)
  · right; refine ⟨b x y, fun p r o => ?_⟩
    revert e a1 a2 a3 a4 a5 a6
    cases p <;> cases r <;> first | exact absurd rfl o | (cases b x y <;> cases b y x <;> cases b y z <;> cases b z y <;> cases b z x <;> cases b x z <;> cases k <;> decide)
/-- the sign stays the same under the round and under the swap, and those two make all six changes of names -/
theorem the_sign_singles_none : Same nx sign ∧ Same sw sign :=
  ⟨⟨false, fun p r o => by cases p <;> cases r <;> first | exact absurd rfl o | rfl⟩, true, fun p r o => by cases p <;> cases r <;> first | exact absurd rfl o | rfl⟩
/-- **6. It tells every [u, v] from [v, u],** for every two that fire. -/
theorem it_tells_every_two (u v : Th) (o : mean u ≠ mean v) : rd sign (.made u v) ≠ rd sign (.made v u) := by
  simp only [rd]; revert o; generalize mean u = p; generalize mean v = r; intro o
  cases p <;> cases r <;> first | exact absurd rfl o | (cases rd sign u <;> cases rd sign v <;> decide)
/-- **7. And it needs no new item.** Three meanings, each with two signs: six, all reached. -/
theorem all_six (p : M) (e : Bool) : ∃ d, Made d ∧ mean d = p ∧ rd sign d = e := by
  have ht : Made t := .fire _ _ .x .y (by decide)
  have hs : Made s := .fire _ _ .y .x (by decide)
  cases p <;> cases e
  · exact ⟨.x, .x, rfl, rfl⟩
  · exact ⟨.made t .y, .fire _ _ ht .y (by decide), by decide, by decide⟩
  · exact ⟨.y, .y, rfl, rfl⟩
  · exact ⟨.made .x t, .fire _ _ .x ht (by decide), by decide, by decide⟩
  · exact ⟨t, ht, by decide, by decide⟩
  · exact ⟨s, hs, by decide, by decide⟩
end ReadByARule
#print axioms ReadByARule.an_item_never_tells
#print axioms ReadByARule.does_not_last
#print axioms ReadByARule.a_rule_lasts
#print axioms ReadByARule.a_constant_is_a_name
#print axioms ReadByARule.same_comparisons
#print axioms ReadByARule.it_is_the_sign
#print axioms ReadByARule.the_sign_singles_none
#print axioms ReadByARule.it_tells_every_two
#print axioms ReadByARule.all_six
