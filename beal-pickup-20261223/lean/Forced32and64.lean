import Init
set_option maxRecDepth 100000
/-!
Section 27: the finite steps of the proofs that lengths 32 and 64 are forced at p = 7 (sections 21a and
21b), checked by the Lean kernel.  Every multiset of 7 residues d (mod 16) of the short list's deviations
is visited (as a nondecreasing list), with mu_j = 7^-1 * sum d^j (mod 16), 7^-1 = 7 (mod 16).

* `step32`: for d with sum 0 (mod 16) and 2, 4 or 6 odd entries, no even N in 0..32 has
  N = 2 mu_4 (mod 16) and 2 N = mu_6 (mod 16) (i.e. N = mu_6/2 (mod 8), mu_6 even).
* `step64even`: same d, no even N in 0..64 has N = 4 mu_4 (mod 16) and N = mu_6 (mod 8).
* `step64odd`: for d with sum 0 (mod 16) and an even number of odd entries, mu_4 is even.

The reductions from "same six means" to these statements are the written proofs in sections 21a and
21b; this file checks the exhaustive part.
-/
namespace Forced

def pw (x j : Nat) : Nat := x ^ j

/-- all nondecreasing lists of length k with entries in [lo, 16) satisfy p -/
def allNd (p : List Nat → Bool) : Nat → Nat → List Nat → Bool
  | 0, _, acc => p acc
  | k + 1, lo, acc => (List.range (16 - lo)).all fun i => allNd p k (lo + i) ((lo + i) :: acc)

def mu (d : List Nat) (j : Nat) : Nat := (7 * (d.map fun x => pw x j).sum) % 16
def odds (d : List Nat) : Nat := (d.filter fun x => x % 2 == 1).length

def ok32 (d : List Nat) : Bool :=
  if d.sum % 16 == 0 && (odds d == 2 || odds d == 4 || odds d == 6) then
    (List.range 17).all fun h =>
      let N := 2 * h
      !((N + 16 * 4 - 2 * mu d 4) % 16 == 0 && (2 * N + 16 * 4 - mu d 6) % 16 == 0)
  else true

def ok64even (d : List Nat) : Bool :=
  if d.sum % 16 == 0 && (odds d == 2 || odds d == 4 || odds d == 6) then
    (List.range 33).all fun h =>
      let N := 2 * h
      !((N + 16 * 4 - 4 * mu d 4 % 16) % 16 == 0 && (N + 8 * 4 - mu d 6 % 8) % 8 == 0)
  else true

def ok64odd (d : List Nat) : Bool :=
  if d.sum % 16 == 0 && odds d % 2 == 0 then mu d 4 % 2 == 0 else true

theorem step32 : allNd ok32 7 0 [] = true := by decide +kernel
theorem step64even : allNd ok64even 7 0 [] = true := by decide +kernel
theorem step64odd : allNd ok64odd 7 0 [] = true := by decide +kernel

end Forced
#print axioms Forced.step32
#print axioms Forced.step64even
#print axioms Forced.step64odd
