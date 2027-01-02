import Std
namespace Feedback
set_option autoImplicit false
set_option maxHeartbeats 1500000
-- L_i residents need either one of r near places or an inward crossing.
inductive Near (r : Nat) : List Nat → List Nat → Prop where
  | nil : Near r [] []
  | cons {l j L J} : l ≤ r+j → Near r L J → Near r (l::L) (j::J)
theorem windows (r : Nat) (L J : List Nat) (pair : Near r L J) :
    L.sum ≤ L.length*r + J.sum := by
  induction pair with
  | nil => simp
  | cons h _ ih =>
    simp only [List.length_cons,List.sum_cons,Nat.add_mul,Nat.one_mul]
    omega

-- Sum all cross-cut constraints. k is the number of swaps at each edge.
theorem total (R n h : Nat) (k : Nat → Nat)
    (l : Nat) (localBound : ∀ i, 1 ≤ i → i ≤ l → R ≤ n*i+h*k i) :
    2*l*R ≤ n*l*(l+1)+2*h*((List.range l).map (fun i => k (i+1))).sum := by
  induction l with
  | zero => simp
  | succ l ih =>
    have a := ih fun i e f => localBound i e (by omega)
    have b := localBound (l+1) (by omega) (by omega)
    rw [List.range_succ,List.map_append,List.sum_append]
    simp only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,Nat.add_zero]
    grind

-- A is a lower bound for S. B bounds the swaps outside the entire strip.
theorem step (G S k A B n l h R : Int)
    (cut : G ≤ S+h*k+2*R) (lower : A ≤ S)
    (strip : 2*l*R ≤ n*l*(l+1)+2*h*(S-B))
    (pos : 0 ≤ l) (slope : 2*h ≤ l*(h-1)) :
    l*G+l*(h-1)*A-n*l*(l+1)-2*h*(A-B) ≤ l*h*(S+k) := by
  have a := Int.mul_le_mul_of_nonneg_left cut pos
  have b := Int.mul_le_mul_of_nonneg_left lower (show 0 ≤ l*(h-1)-2*h by omega)
  grind

-- Induction comparison for any positive target majorant F. Error and
-- farther feedback together must fit the one-step margin.
theorem compareStep (h l D next far F Fn Ff error : Int)
    (p : 1 ≤ h) (q : 1 ≤ l)
    (stepBound : l*h*D ≤ l*(h-1)*next+l*error+2*h*far)
    (nh : next ≤ Fn) (fh : far ≤ Ff)
    (budget : l*error+2*h*Ff ≤ l*(h*F-(h-1)*Fn)) : D ≤ F := by
  have a := Int.mul_le_mul_of_nonneg_left nh
    (show 0 ≤ l*(h-1) from Int.mul_nonneg (by omega) (by omega))
  have b := Int.mul_le_mul_of_nonneg_left fh (show 0 ≤ 2*h by omega)
  have v : l*h*D ≤ l*h*F := by grind
  exact Int.le_of_mul_le_mul_left v (Int.mul_pos (by omega) (by omega))

#print axioms windows
#print axioms total
#print axioms step
#print axioms compareStep
end Feedback
