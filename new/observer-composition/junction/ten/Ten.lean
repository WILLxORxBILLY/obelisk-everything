import Std

namespace Ten
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 3000

/-- Positive-turn closure. A missed turn adds no profile. -/
inductive Reach {X : Type} (seed : X → Prop) (turn : X → X → X) : X → Prop
  | start {x : X} : seed x → Reach seed turn x
  | step {a x : X} : Reach seed turn a → Reach seed turn x → Reach seed turn (turn a x)

theorem invariant {X : Type} {seed : X → Prop} {turn : X → X → X}
    {q : X → Prop} (base : ∀ x, seed x → q x)
    (safe : ∀ a x, q a → q x → q (turn a x)) {z : X}
    (h : Reach seed turn z) : q z := by
  induction h with
  | start h => exact base _ h
  | step _ _ ha hx => exact safe _ _ ha hx

def four : List Nat := [1,3,5,8]
def ten : List Nat := [1,2,3,5,6,7,8,13,14,15]
def b (x i : Nat) := (x / 2^i) % 2
def hit (a x : Nat) :=
  (b a 0 * b x 1 + b a 1 * b x 0 + b a 2 * b x 3 + b a 3 * b x 2) % 2
def t (a x : Nat) := if hit a x = 1 then x ^^^ a else x
abbrev fromPath := Reach (fun x => x ∈ four) t
theorem closed : ten.all (fun a => ten.all (fun x => ten.contains (t a x))) = true := by
  decide

theorem exactPath (z : Nat) : fromPath z ↔ z ∈ ten := by
  constructor
  · apply invariant
    · intro x h
      simp [four] at h
      rcases h with h | h | h | h <;> subst x <;> decide
    · intro a x ha hx
      have m := List.all_eq_true.mp (List.all_eq_true.mp closed a ha) x hx
      simpa using m
  · intro h
    have h1 : fromPath 1 := .start (by decide)
    have h3 : fromPath 3 := .start (by decide)
    have h5 : fromPath 5 := .start (by decide)
    have h8 : fromPath 8 := .start (by decide)
    have h2 : fromPath 2 := Reach.step h1 h3
    have h6 : fromPath 6 := Reach.step h3 h5
    have h13 : fromPath 13 := Reach.step h5 h8
    have h7 : fromPath 7 := Reach.step h1 h6
    have h14 : fromPath 14 := Reach.step h3 h13
    have h15 : fromPath 15 := Reach.step h2 h13
    simp [ten] at h
    rcases h with h|h|h|h|h|h|h|h|h|h <;> subst z <;> assumption

theorem fourthMissing : ¬fromPath 4 := by
  rw [exactPath]
  decide

/-- Sign of a hit in a quadratic refinement. True denotes the anisotropic level. -/
theorem quadratic {X : Type} (q : X → Bool) (hit : X → X → Bool)
    (add : X → X → X) (refines : ∀ a x, q (add a x) = (q a ^^ q x ^^ hit a x))
    {a x : X} (ha : q a = true) :
    q (if hit a x then add a x else x) = q x := by
  cases h : hit a x <;> simp [refines,ha,h]

def act (w : List Nat) (x : Nat) := w.foldl (fun y a => t a y) x
def wrap (w f : List Nat) := w ++ f ++ w.reverse
def comm (u v : List Nat) := u ++ v ++ u.reverse ++ v.reverse
def c : List Nat := [5,2]

theorem noBit : ∀ x : Fin 16, act [1,5,1,5] x.val = x.val := by decide
theorem yesBit : ∀ x : Fin 16, act [2,5,2,5] x.val = act c x.val := by decide
theorem recurse :
    ∀ x : Fin 16, act (wrap [3] (comm c (wrap [3,8,5] c))) x.val = act c x.val := by
  decide

/-- Polarization of the pivot frame on all four input bit combinations. -/
theorem correction (u v r : Bool) : (r ^^ (u && v) ^^ (u && v)) = r := by
  cases u <;> cases v <;> cases r <;> decide

#print axioms invariant
#print axioms closed
#print axioms exactPath
#print axioms fourthMissing
#print axioms quadratic
#print axioms noBit
#print axioms yesBit
#print axioms recurse
#print axioms correction
end Ten
