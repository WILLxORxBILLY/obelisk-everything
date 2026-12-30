import Std

namespace Bloch

-- For signs x,y and selected origin bit j, expand
-- (1+t(x+y)/2)(1+(-1)^j t(x-y)/2).
-- These are its linear and quadratic coefficient identities.
def sgn (v : Bool) : Int := if v then -1 else 1

theorem flag_identity : ∀ x y j : Bool,
    (sgn x + sgn y) + sgn j * (sgn x - sgn y) =
       2 * (if j then sgn y else sgn x) ∧
    (sgn x + sgn y) * (sgn x - sgn y) = 0 := by decide

def src (c q a b : Bool) := c ^^ (if c then b else a) ^^ q

theorem split : ∀ c a b : Bool,
    src c false a b ≠ src c true a b := by decide

theorem reuse : src false false false false ≠ src false false true false := by decide

-- Integer numerator of the two output matrices m_++ and d_++ at scale 100.
def u : List Int := [45,7,7,1]
def v : List Int := [2,20,0,2]
def r : List Int := [0,2,-2,0]
def w : List Int := [7,25,1,3]
def dot (x y : List Int) := (List.zipWith (· * ·) x y).sum

theorem nonzero_entry : dot u v - dot r w = 184 := by decide

theorem five (n : Nat) (h : 5 ∣ n*n) : 5 ∣ n := by
  have h0 := Nat.mod_eq_zero_of_dvd h
  rw [Nat.mul_mod] at h0
  have small := Nat.mod_lt n (by decide : 0 < 5)
  have rem : n % 5 = 0 ∨ n % 5 = 1 ∨ n % 5 = 2 ∨ n % 5 = 3 ∨ n % 5 = 4 := by omega
  apply Nat.dvd_of_mod_eq_zero
  rcases rem with e | e | e | e | e
  · exact e
  all_goals rw [e] at h0
  all_goals contradiction

-- On a nonempty finite positive sector of dimension n, the trace
-- required of the sum of five signs would be an integer k with k²=5n².
theorem trace_obstruction (n : Nat) : 0 < n → ∀ k : Nat, k*k ≠ 5*(n*n) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn k eq
    obtain ⟨a, rfl⟩ := five k ⟨n*n,eq⟩
    have e : 5*(a*a) = n*n := by
      apply Nat.eq_of_mul_eq_mul_left (by decide : 0 < 5)
      rw [← eq]
      simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    obtain ⟨b, rfl⟩ := five n ⟨a*a,e.symm⟩
    apply ih b (by omega) (by omega) a
    apply Nat.eq_of_mul_eq_mul_left (by decide : 0 < 5)
    rw [e]
    simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

#print axioms flag_identity
#print axioms split
#print axioms reuse
#print axioms nonzero_entry
#print axioms trace_obstruction

end Bloch
