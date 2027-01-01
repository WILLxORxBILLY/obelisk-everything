import Std
set_option autoImplicit false
namespace Score

def weight (n j : Nat) : Int :=
  (j : Int)*j - 3*n*j + (n : Int)*n
def total (n : Nat) : Nat → Int
  | 0 => 0
  | j+1 => total n j + weight n (j+1)

theorem step (n i j : Nat) :
    weight n i - weight n j =
      ((j : Int)-i)*(3*n-i-j) := by unfold weight; grind

theorem decreasing (n i j : Nat) (h : i ≤ j) (u : j ≤ n) :
    weight n j ≤ weight n i := by
  have a : 0 ≤ (j : Int)-i := by omega
  have b : 0 ≤ 3*(n : Int)-i-j := by omega
  have c := Int.mul_nonneg a b
  rw [←step] at c
  omega

theorem up (n k i j : Nat) (p : 0 < weight n k) (b : k ≤ n)
    (h : i ≤ j) (u : j ≤ k) :
    total n i + j ≤ total n j + i := by
  induction j with
  | zero => have : i = 0 := by omega
            simp [this]
  | succ j ih =>
    by_cases e : i = j+1
    · simp [e]
    have a := ih (by omega) (by omega)
    have q := decreasing n (j+1) k u b
    rw [total]
    omega

theorem down (n k j : Nat) (p : weight n (k+1) < 0)
    (h : k ≤ j) (u : j ≤ n) :
    total n j + j ≤ total n k + k := by
  induction j with
  | zero => have : k = 0 := by omega
            simp [this]
  | succ j ih =>
    by_cases e : k = j+1
    · simp [e]
    have a := ih (by omega) (by omega)
    have q := decreasing n (k+1) (j+1) (by omega) u
    rw [total]
    omega

-- The floor index is characterized here by the adjacent integer signs.
theorem peak (n k j : Nat) (p : 0 < weight n k)
    (r : weight n (k+1) < 0) (b : k ≤ n) (u : j ≤ n) (ne : j ≠ k) :
    total n j + 1 ≤ total n k := by
  by_cases h : j ≤ k
  · have a := up n k j k p b h (by omega)
    omega
  · have a := down n k j r (by omega) u
    omega

theorem support (g t x y : Int) :
    (1+g*y)*(1+t*x)-(1+g*x)*(1+t*y) = (g-t)*(y-x) := by grind

theorem cylinder (a b c d x y : Int) :
    (c+d*y)*(a+b*x)-(c+d*x)*(a+b*y) = (a*d-b*c)*(y-x) := by grind

theorem strip (a c d : Int) : (-c ≤ 2*d+c-2*a ∧ 2*d+c-2*a ≤ c) ↔
    (a-c ≤ d ∧ d ≤ a) := by omega

theorem offPath (a c gap pad : Int) (p : 0 ≤ pad) (r : pad ≤ a)
    (g : 0 ≤ gap) (h : gap ≤ c-a) :
    a-c ≤ pad-gap ∧ pad-gap ≤ a := by omega

theorem matched (a c gap pad : Int) (u : a ≤ c) (r : pad ≤ a)
    (g : 0 ≤ gap) (h : gap ≤ pad) :
    a-c ≤ pad-gap ∧ pad-gap ≤ a := by omega

theorem removeSign (a b : Int) (e : a*b = 1 ∨ a*b = -1) :
    (a*b)*(a*b) = 1 := by rcases e with h | h <;> rw [h] <;> decide

#print axioms step
#print axioms decreasing
#print axioms up
#print axioms down
#print axioms peak
#print axioms support
#print axioms cylinder
#print axioms strip
#print axioms offPath
#print axioms matched
#print axioms removeSign
end Score
