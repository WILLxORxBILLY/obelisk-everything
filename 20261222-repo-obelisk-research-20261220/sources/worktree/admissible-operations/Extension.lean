import Witness
namespace Extension
open Calibration
abbrev E := D × D
def encode (x : D) : E :=
  (x, if pair x 1 then (if pair x 4 then 3 else 1) else (if pair x 4 then 2 else 0))
def omega (z t : E) : Bool := pair z.1 t.1 != pair z.2 t.2
def turn (q : D) (z : E) : E :=
  if omega (encode q) z then (add z.1 q, add z.2 (encode q).2) else z
def lift (a : D) (z : E) : E :=
  let r : D := if pair a 4 then (if pair a 1 then 5 else 1) else (if pair a 1 then 4 else 0)
  let t := turn a z
  if r = 0 then turn 5 (turn 4 (turn 1 t)) else turn r t

theorem realizes : ∀ a x : D, a ≠ 0 →
    lift a (encode x) = encode (Witness.step a x) := by decide +kernel
theorem defect : pair 1 8 ≠ pair (Witness.step 2 1) (Witness.step 2 8) := by decide

def run (z : E) : List D → E
  | [] => z
  | a :: w => run (lift a z) w
def visible (x : D) : List D → D
  | [] => x
  | a :: w => visible (Witness.step a x) w
theorem words (w : List D) (ok : ∀ a ∈ w, a ≠ 0) (x : D) :
    run (encode x) w = encode (visible x w) := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    rw [run,visible,realizes a x (ok a (by simp))]
    exact ih (fun q h => ok q (List.mem_cons_of_mem a h)) _
#print axioms realizes
#print axioms defect
#print axioms words
end Extension
