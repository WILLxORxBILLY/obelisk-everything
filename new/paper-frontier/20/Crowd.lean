import Std
namespace Windows
set_option autoImplicit false
set_option maxHeartbeats 1000000

def energy (r n : Int) : List Int → Int
  | [] => 0
  | a :: L => (n*a-r)^2 + energy r n L
def squares : List Int → Int
  | [] => 0
  | a :: L => a*a+squares L

theorem variance (r n : Int) (L : List Int) :
    energy r n L = n*n*squares L - 2*n*r*L.sum + L.length*r*r ∧
    0 ≤ energy r n L := by
  induction L with
  | nil => simp [energy,squares]
  | cons a L ih =>
    have h : 0 ≤ (n*a-r)^2 := by
      by_cases hx : 0 ≤ n*a-r
      · rw [Int.pow_succ,Int.pow_one]
        exact Int.mul_nonneg hx hx
      · rw [show (n*a-r)^2 = (r-n*a)*(r-n*a) by grind]
        exact Int.mul_nonneg (by omega) (by omega)
    simp only [energy,squares,List.sum_cons,List.length_cons,Int.natCast_add,Int.natCast_one]
    grind

theorem crowd (L : List Int) (r n h S : Int) (hn : 0 < n)
    (size : L.length = n) (sum : L.sum = r)
    (area : squares L - r ≤ 2*h*S) :
    r*(r-n) ≤ 2*n*h*S := by
  have e := variance r n L
  have cmp := Int.mul_le_mul_of_nonneg_left area (Int.le_of_lt hn)
  have strong : n * (r*(r-n)) ≤ n * (2*n*h*S) := by
    have more := Int.mul_le_mul_of_nonneg_left cmp (Int.le_of_lt hn)
    rw [sum,size] at e
    have id : n * (r*(r-n)) = n * (n*(squares L-r)) - energy r n L := by grind
    rw [id,show n*(2*n*h*S) = n*(n*(2*h*S)) by grind]
    omega
  exact Int.le_of_mul_le_mul_left strong hn

theorem charge (S k h C n q b m M short i a o p u d : Int)
    (first : C-p ≤ i) (last : p-n*(h+q) ≤ o)
    (middle : C-short-(b+h+1)*m ≤ a)
    (apart : i+a+o ≤ u)
    (net : u-d ≤ h*k + 2*M*(q+1))
    (moves : u+d ≤ S) :
    4*C-2*n*(h+q)-2*(b+h+1)*m-2*M*(q+1) ≤ S+h*k+2*short := by
  rw [show 2*n*(h+q)=2*(n*(h+q)) by grind,show 2*(b+h+1)*m=2*((b+h+1)*m) by grind]
  omega

-- Exact product telescope in division-free form.
theorem step (h D E L A B : Int) (x : h*D ≤ (h-1)*E + L)
    (y : E ≤ h*A) (pos : 1 ≤ h) (slack : L ≤ h*(h-1)*B) :
    D ≤ (h-1)*(A+B) := by
  have z := Int.mul_le_mul_of_nonneg_left y (show 0 ≤ h-1 by omega)
  apply Int.le_of_mul_le_mul_left _ (show 0 < h by omega)
  rw [show h*((h-1)*(A+B)) = (h-1)*(h*A) + h*(h-1)*B by grind]
  omega
#print axioms crowd
#print axioms charge
#print axioms step
end Windows
