import Integer
import IncidenceH
import Range
import Sharp
import Balance

/-! No division of input records. One equality on finite signed collections. -/
namespace Forcing.Reconstruction.Copies
noncomputable section

abbrev Bag := Fin 4 → ℤ

def H (v : Bag) : Bag := ![-v 2-v 3, v 3-v 2, v 0+v 1, v 0-v 1]
def flipPair (v : Bag) : Bag := ![-v 1,v 0,-v 3,v 2]
def realize (v : Bag) : V := align ⟨v 0,v 1,v 2,v 3⟩
def extend (v : Bag) : Raw.R := fun i => v i

/-- H agrees with the filling and erasing map on the original marks. -/
theorem same_H (v : Bag) : extend (H v) = Raw.H (extend v) := by
  funext i; fin_cases i <;> simp [extend,H,Raw.H]

def Balance (w : Bag → ℝ) : Prop :=
  ∀ x y, w (x+y) + w (x-y) = w (H x) + w (H y)

theorem hz : H 0 = 0 := by funext i; fin_cases i <;> simp [H]

theorem double {w : Bag → ℝ} (h : Balance w) (v : Bag) :
    w (H v) - w 0 = 2*(w v - w 0) := by
  have g := h v 0
  rw [hz,add_zero,sub_zero] at g
  linarith

theorem pooling {w : Bag → ℝ} (h : Balance w) (v t : Bag) :
    w (v+t) + w (v-t) = 2*w v + 2*w t - 2*w 0 := balance_pool hz h v t

def poly (a b c d e f g i j l : ℝ) (v : Bag) :=
  a*(v 0:ℝ)^2 + b*(v 1:ℝ)^2 + c*(v 2:ℝ)^2 + d*(v 3:ℝ)^2 +
  2*(e*(v 0:ℝ)*(v 1:ℝ) + f*(v 0:ℝ)*(v 2:ℝ) + g*(v 0:ℝ)*(v 3:ℝ) +
     i*(v 1:ℝ)*(v 2:ℝ) + j*(v 1:ℝ)*(v 3:ℝ) + l*(v 2:ℝ)*(v 3:ℝ))

set_option maxHeartbeats 800000 in
theorem constrain (a b c d e f g i j l : ℝ)
    (h : ∀ v, poly a b c d e f g i j l (H v) =
        2*poly a b c d e f g i j l v) :
    c = (a+b)/2+e ∧ d = (a+b)/2-e ∧ g = -f ∧ i = -f ∧ j = -f ∧ l = (a-b)/2 := by
  have u := h ![1,0,0,0]
  have v := h ![0,1,0,0]
  have r := h ![0,0,1,0]
  have s := h ![0,0,0,1]
  have m := h ![1,0,1,0]
  have n := h ![1,0,0,1]
  have o := h ![0,1,1,0]
  have p := h ![0,1,0,1]
  have w := h ![1,1,0,0]
  have t := h ![0,0,1,1]
  norm_num [poly,H] at u v r s m n o p w t
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith only [u,v,r,s,m,n,o,p,w,t]

set_option maxHeartbeats 600000 in
theorem form {w : Bag → ℝ} (h : Balance w) :
    ∃ p q x y, ∀ v, w v - w 0 = score (obs p q x y) (realize v) := by
  obtain ⟨a,b,c,d,e,f,g,i,j,l,t⟩ := integer_form (balance_bilinear hz h)
  have eq (v : Bag) : 2*(w v - w 0) = poly a b c d e f g i j l v := by
    have u := pooling h v v
    rw [sub_self] at u
    exact (show 2*(w v - w 0) = w (v+v) - 2*w v + w 0 by linarith).trans (t v)
  have h' (v : Bag) : poly a b c d e f g i j l (H v) = 2*poly a b c d e f g i j l v := by
    rw [← eq,← eq,double h]
  obtain ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩ := constrain _ _ _ _ _ _ _ _ _ _ h'
  refine ⟨a/2,b/2,e/2,k*f,fun v => ?_⟩
  have o := eq v
  simp only [poly] at o
  simp only [score,obs,dot,realize,align]
  linear_combination o/2 +
    (-(a+b+2*e)*(v 2:ℝ)^2 + (2*e-a-b)*(v 3:ℝ)^2 + 2*(b-a)*(v 2:ℝ)*(v 3:ℝ)
      + 4*f*((v 1:ℝ)*((v 2:ℝ)+(v 3:ℝ)) - (v 0:ℝ)*((v 2:ℝ)-(v 3:ℝ)))) / 2 * kk

end
end Forcing.Reconstruction.Copies
#print axioms Forcing.Reconstruction.Copies.form
