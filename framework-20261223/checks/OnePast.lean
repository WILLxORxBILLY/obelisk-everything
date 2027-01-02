/-! # Two next things in one past. Core Lean 4.15.0. Agent-written, Jan 2, 2027. (CHAIN step 402)
A thing is a start thing or made of two. A path goes down into its past: left to the one that is acted on, right to the one that acts.
1. `down`       a path and then one more step.
2. `two_next_two_places`  if the past of z holds [x, p] and [x, q], and p is not q, then x stands at two different places in the past of z.
By `past_is_a_pick` (closure/twins/Past.lean, with f = the same) of all things of a depth, each once, at most 4 ^ (j + 1) / m have one thing at two places within the top j steps, m the least number of things of one meaning at the depth where these steps end. So two next things of one thing are as rare as that. -/
namespace OnePast
inductive Th (I : Type) | leaf : I → Th I | act : Th I → Th I → Th I
variable {I : Type}
def sub : List Bool → Th I → Option (Th I)
  | [], x => some x
  | _ :: _, .leaf _ => none
  | false :: a, .act x _ => sub a x
  | true :: a, .act _ y => sub a y
theorem down : ∀ (a : List Bool) (z x p : Th I), sub a z = some (.act x p) → sub (a ++ [false]) z = some x
  | [], z, x, p, h => by simp only [sub, Option.some.injEq] at h; subst h; rfl
  | c :: a, .leaf _, x, p, h => by simp [sub] at h
  | false :: a, .act u v, x, p, h => by simp only [List.cons_append, sub] at h ⊢; exact down a u x p h
  | true :: a, .act u v, x, p, h => by simp only [List.cons_append, sub] at h ⊢; exact down a v x p h
theorem two_next_two_places (z x p q : Th I) (a b : List Bool) (ne : p ≠ q) (ha : sub a z = some (.act x p)) (hb : sub b z = some (.act x q)) :
    a ++ [false] ≠ b ++ [false] ∧ sub (a ++ [false]) z = some x ∧ sub (b ++ [false]) z = some x := by
  refine ⟨fun h => ?_, down a z x p ha, down b z x q hb⟩
  have e : a = b := List.append_cancel_right h
  rw [e, hb] at ha; injection ha with h1; injection h1 with _ h2; exact ne h2.symm
end OnePast
#print axioms OnePast.down
#print axioms OnePast.two_next_two_places
