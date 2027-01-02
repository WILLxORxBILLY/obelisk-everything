import Std
namespace Echo

-- The two possible local reports at fixed external record.
theorem obstruction {X Y Z : Type} {view : X → Y} {need : X → Z}
    {x y : X} (same : view x = view y) (split : need x ≠ need y) :
    ¬ ∃ f : Y → Z, ∀ a, f (view a) = need a := by
  rintro ⟨f,h⟩
  exact split ((h x).symm.trans ((congrArg f same).trans (h y)))

-- Agreement lifts through every common finite adaptive continuation.
theorem lift {X R A : Type} (r : X → R) (step : X → A → X)
    (h : ∀ x y a, r x = r y → r (step x a) = r (step y a))
    (x y : X) (same : r x = r y) (policy : List (R → A)) :
    r (policy.foldl (fun z f => step z (f (r z))) x) =
    r (policy.foldl (fun z f => step z (f (r z))) y) := by
  induction policy generalizing x y with
  | nil => exact same
  | cons f fs ih =>
    simp only [List.foldl_cons]
    apply ih
    rw [same]
    exact h x y _ same

-- Packed x + 8f. pop on the low six bits.
def parity (k : Nat) : Bool :=
  (((k ^^^ (k >>> 1) ^^^ (k >>> 2) ^^^ (k >>> 3) ^^^
      (k >>> 4) ^^^ (k >>> 5)) &&& 1) == 1)
def pair (a b : Nat) : Bool :=
  parity (((a >>> 3) ||| ((a &&& 7) <<< 3)) &&& b)
def turn (a b : Nat) := if pair a b then a ^^^ b else b
def sweep (u v w a : Nat) := turn w (turn v (turn u a))
def test (u v w : Nat) (t : Bool) : Bool :=
  let z := sweep u v w 13
  ((pair 13 z && pair 51 z) == t) &&
  (pair 13 z == pair 13 (u ^^^ v ^^^ w)) &&
  (sweep u v w z == 13) &&
  !(pair u v || pair v w || pair w u)

-- BEGIN GENERATED
set_option maxRecDepth 8192 in
set_option maxHeartbeats 4000000 in
theorem checked : (
    test 9 18 36 true &&
    test 41 18 37 true &&
    test 9 50 38 false &&
    test 41 50 39 false &&
    test 25 19 36 false &&
    test 57 19 37 false &&
    test 57 51 38 false &&
    test 25 51 39 false &&
    test 9 52 22 false &&
    test 25 52 23 false &&
    test 57 53 22 false &&
    test 41 53 23 false &&
    test 26 11 36 false &&
    test 58 43 37 false &&
    test 58 11 38 false &&
    test 26 43 39 false &&
    test 18 44 13 false &&
    test 26 44 15 true &&
    test 58 13 46 false &&
    test 50 46 15 false &&
    test 19 60 29 false &&
    test 11 60 30 false &&
    test 43 29 63 false &&
    test 51 30 63 false &&
    test 60 13 22 false &&
    test 44 29 23 true &&
    test 52 30 15 false &&
    test 53 46 63 false) = true := by decide +kernel
-- END GENERATED
#print axioms obstruction
#print axioms lift
#print axioms checked
end Echo
