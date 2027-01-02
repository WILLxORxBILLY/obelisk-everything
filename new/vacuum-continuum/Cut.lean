import Std
/- Core components only. Lean 4.19.0. -/
namespace Cut
abbrev Q := Bool × Bool
def add (u v : Q) : Q := (xor u.1 v.1, xor u.2 v.2)
def B (u v : Q) : Bool := xor (u.1 && v.2) (u.2 && v.1)
def T (u v : Q) : Q := if B u v then add u v else v
def R (p : Q × Q) : Q × Q := (T p.1 p.2, p.1)

theorem passage : ∀ a x y : Q, T a (T x y) = T (T a x) (T a y) := by
  rintro ⟨a,b⟩ ⟨c,d⟩ ⟨e,f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
theorem cycle : ∀ a b : Q, B a b = true → R (R (R (a,b))) = (a,b) := by
  rintro ⟨a,b⟩ ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def k (n m : Int) := m*(n-m)
theorem jump (n m : Int) : k n (m+1) - k n m = n-1-2*m := by
  unfold k
  simp only [Int.add_mul, Int.one_mul, Int.mul_sub, Int.mul_add, Int.mul_one]
  omega
theorem curvature (n m : Int) : k n (m+1) - 2*k n m + k n (m-1) = -2 := by
  have h := jump n (m-1)
  rw [Int.sub_add_cancel] at h
  have := jump n m
  omega
theorem defect (n m : Int) : k n (m+1) - 2*(k n m-1) + k n (m-1) = 0 := by
  have := curvature n m
  omega

theorem repaired (n i j : Int) (eq : k n i = k n j)
    (side : 2*i > n ↔ 2*j > n) : i = j := by
  have z : (i-j)*(n-i-j) = 0 := by
    unfold k at eq
    simp only [Int.sub_mul, Int.mul_sub] at *
    rw [Int.mul_comm j i]
    omega
  rcases Int.mul_eq_zero.mp z with h | h <;> omega

#print axioms passage
#print axioms cycle
#print axioms jump
#print axioms curvature
#print axioms defect
#print axioms repaired
end Cut
