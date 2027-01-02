import Std

/- Independent replay of the reduced C76 decorated-edge criterion.
   The identification of full stabilizers with this relation is an input
   from the mixed-boundary calculation, outside this finite lemma. -/
namespace MarkedTriangle

def full (twisted : Bool) (a b : Nat) : Bool :=
  b % 4 == (a + (if twisted then 2 else 0)) % 4

theorem close (t : Bool) (a b c : Nat)
    (ab : full t a b = true) (bc : full t b c = true) :
    full t a c = !t := by
  cases t <;> simp [full] at * <;> omega

def counts (twisted : Bool) : Nat × Nat :=
  let triples := (List.range 8).flatMap fun a =>
    (List.range 8).flatMap fun b => (List.range 8).map fun c => (a,b,c)
  let two := triples.filter fun (a,b,c) => full twisted a b && full twisted b c
  (two.length, (two.filter fun (a,_,c) => full twisted a c).length)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 3000000 in
theorem census : counts false = (32,32) ∧ counts true = (32,0) := by
  decide +kernel

#print axioms close
#print axioms census

end MarkedTriangle
