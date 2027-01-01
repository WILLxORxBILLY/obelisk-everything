import Gate

namespace Gate
open Axis

def summary (x : G) (neg : Bool) : G × List Nat × List Bool :=
  let z := issue H x (ask neg)
  (z.1,[a,b,c,d,e].map (fun i => z.2.1.count i),z.2.2)

theorem collision (x : G) (m : Mask H x) : summary x true = summary x false := by
  unfold summary
  rw [accepted H crossH x m, accepted H crossH x m]
  rfl

theorem noSummaryReader (x : G) (m : Mask H x) :
    ¬ ∃ read : G × List Nat × List Bool → Bool,
        ∀ n, read (summary x n) = phase (paid n) := by
  rintro ⟨read,ok⟩
  have h := congrArg read (collision x m)
  rw [ok true, ok false, (literal true).1, (literal false).1] at h
  contradiction

-- A variable sign choice at each paid occurrence, relative to the grouped
-- squares section. No measurement of a physical sign is assumed.
def tilt (f : Axis → Bool) : List Axis → Bool
  | [] => false
  | i :: w => f i ^^ tilt f w

def observedSign (first second : Axis → Bool) (neg : Bool) :=
  phase (paid neg) ^^ tilt first [a,b,c,d] ^^
    tilt second (d :: (if neg then [a,b,c] else [c,b,a]))

def change (first second : Axis → Bool) :=
  tilt first [a,b,c,d] ^^ tilt second [a,b,c,d]

theorem correction (f g : Axis → Bool) (n : Bool) :
    observedSign f g n = (n ^^ change f g) := by
  unfold observedSign change
  rw [(literal n).1]
  cases n <;> simp only [Bool.false_eq_true, ↓reduceIte, tilt, Bool.xor_false]
  all_goals simp only [Bool.xor_comm, Bool.xor_left_comm]

theorem stable (f : Axis → Bool) (n : Bool) : observedSign f f n = n := by
  rw [correction]
  simp [change]

def plus : Axis → Bool := fun _ => false
def reverseA : Axis → Bool := fun i => i == a

-- Even the whole grade trace may be supplied, with the branch identified.
-- Both worlds expose the same observation y for a fixed request.
theorem noHiddenRead {Y : Type} (y : Y) (n : Bool) :
    ¬ ∃ read : Y → Bool, ∀ f, read y = observedSign plus f n := by
  rintro ⟨read,ok⟩
  have heq := (ok plus).symm.trans (ok reverseA)
  rw [stable, correction] at heq
  cases n <;> contradiction

end Gate
#print axioms Gate.collision
#print axioms Gate.noSummaryReader
#print axioms Gate.correction
#print axioms Gate.stable
#print axioms Gate.noHiddenRead
