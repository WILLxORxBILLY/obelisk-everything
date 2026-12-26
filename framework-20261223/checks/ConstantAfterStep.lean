/-! # Step 57: after the first step the constant is no longer derivable (settles C1 under decision 1)
Framework session, Dec 26. Lean 4.15.0 core.

The constant row (1 against every item) is derivable from comparison rows by free XOR exactly when
some profile q is other to every item's profile: the XOR of the rows of a set of items is the row of
their summed profile q, since B is additive.
* `no_constant_after_step` (every frame): if the world holds x, y and x + y, no q is other to all
  three. A performed step on a positive pair (x, y) puts x + y into the world (steps 51–54), so after
  the first step the constant is never derivable again.
* `constant_before_step`: before any step, the one supplied pair {a, b} does derive it (q = a + b),
  which is step 2 for two items.
* `world_never_derives_constant`: in every world the process reaches from the first pair, after
  one round or more, no profile is other to all of it.
So decision 1 (a step has happened) forces C1: in the process, the constant is not derived from
comparisons, and if it is used it is primitive. This is how `.obl` treats it. -/
namespace ConstantAfterStep

theorem no_constant_after_step {V : Type} (add : V → V → V) (B : V → V → Bool)
    (hadd : ∀ q y z, B q (add y z) = xor (B q y) (B q z)) (x y q : V) :
    ¬ (B q x = true ∧ B q y = true ∧ B q (add x y) = true) := by
  intro ⟨h1, h2, h3⟩
  rw [hadd, h1, h2] at h3
  cases h3

def bit (w i : Nat) : Nat := (w >>> i) % 2
def B2 (x y : Nat) : Bool :=
  (bit x 0 * bit y 1 + bit x 1 * bit y 0 + bit x 2 * bit y 3 + bit x 3 * bit y 2) % 2 == 1
def round (S : List Nat) : List Nat :=
  (S ++ S.flatMap fun x => (S.filter fun y => B2 x y).map fun y => x ^^^ y).eraseDups
def rounds : Nat → List Nat → List Nat
  | 0, S => S
  | n + 1, S => rounds n (round S)
/-- some profile is other to every item of the world -/
def derivesConstant (S : List Nat) : Bool := (List.range 16).any fun q => S.all fun p => B2 q p

theorem constant_before_step : derivesConstant [1, 2] = true := by decide
theorem world_never_derives_constant :
    (List.range 10).all (fun n => !(derivesConstant (rounds (n + 1) [1, 2]))) = true := by decide
/-- the same holds from the mutually other five: before firing it derives no constant either
(an odd mutually other set, step 2), and after a round it still cannot -/
def five : List Nat := [1, 2, 7, 11, 15]
theorem five_no_constant : derivesConstant five = false ∧ derivesConstant (round five) = false := by decide
end ConstantAfterStep
#print axioms ConstantAfterStep.no_constant_after_step
#print axioms ConstantAfterStep.constant_before_step
#print axioms ConstantAfterStep.world_never_derives_constant
