import Std

/-! The trace inequality entry by entry, over Gaussian integer
coordinates including arbitrary common rational scale. -/
namespace MemoryCut

def sq (x : Int) := x*x

theorem cross (a b : Int) : 2*(a*b) ≤ sq a+sq b := by
  have h : 0 ≤ (a-b)*(a-b) := by
    by_cases h : 0 ≤ a-b
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm b a] at h
  unfold sq
  omega

theorem entry (a b c d : Int) :
    2*(a*c+b*d) ≤ (sq a+sq b)+(sq c+sq d) := by
  have x := cross a c
  have y := cross b d
  omega

def mass (t : Int × Int × Int × Int) := sq t.1+sq t.2.1+sq t.2.2.1+sq t.2.2.2
def paired (t : Int × Int × Int × Int) := t.1*t.2.2.1+t.2.1*t.2.2.2

theorem trace_estimate (terms : List (Int × Int × Int × Int)) :
    2*(terms.map paired).sum ≤ (terms.map mass).sum := by
  induction terms with
  | nil => simp
  | cons t rest ih =>
    rcases t with ⟨a,b,c,d⟩
    have e := entry a b c d
    simp only [List.map_cons,List.sum_cons,paired,mass] at *
    omega

theorem sixBits (n p : Int) (h : 512*p ≤ 320*n) :
    8*p ≤ 5*n := by omega

theorem perfect (K n : Nat) (pos : 0<n)
    (h : 512*n ≤ (256+K)*n) : 256 ≤ K := by
  have a := Nat.le_of_mul_le_mul_right h pos
  omega

theorem trade (K k n : Nat) (pos : 0<n)
    (h : 32*n ≤ (16+K*k)*n) : 16 ≤ K*k := by
  have a := Nat.le_of_mul_le_mul_right h pos
  omega

#print axioms trace_estimate
#print axioms sixBits
#print axioms perfect
#print axioms trade
end MemoryCut
