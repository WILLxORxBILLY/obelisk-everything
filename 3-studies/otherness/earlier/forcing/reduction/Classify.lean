import Records
import Dense

namespace Forcing.Reconstruction.Raw
noncomputable section

/-- The response to repeating a record, after removing offset and linear drift. -/
def excess (w : R → ℝ) (v : R) := w (v+v) - 2*w v + w 0

private theorem add_excess {w : R → ℝ} (h : Law w) (v : R) :
    excess w (v + H v) = excess w v + excess w (H v) := by
  have a := h 0 v
  have b := h 0 (v+v)
  simp only [zero_add,addH] at a b
  unfold excess
  rw [show v+H v+(v+H v)=v+v+(H v+H v) by ac_rfl]
  linarith only [a,b]

def poly (a b c d e f g i j l : ℝ) (v : R) :=
  a*(v 0:ℝ)^2 + b*(v 1:ℝ)^2 + c*(v 2:ℝ)^2 + d*(v 3:ℝ)^2 +
  2*(e*(v 0:ℝ)*(v 1:ℝ) + f*(v 0:ℝ)*(v 2:ℝ) + g*(v 0:ℝ)*(v 3:ℝ) +
     i*(v 1:ℝ)*(v 2:ℝ) + j*(v 1:ℝ)*(v 3:ℝ) + l*(v 2:ℝ)*(v 3:ℝ))

set_option maxHeartbeats 800000 in
theorem constrain (a b c d e f g i j l : ℝ)
    (h : ∀ v, poly a b c d e f g i j l (v + H v) =
        poly a b c d e f g i j l v + poly a b c d e f g i j l (H v)) :
    c = (a+b)/2+e ∧ d = (a+b)/2-e ∧ g = -f ∧ i = -f ∧ j = -f ∧ l = (a-b)/2 := by
  have u := h ![1,0,0,0]
  have v := h ![0,1,0,0]
  have r := h ![0,0,1,0]
  have s := h ![0,0,0,1]
  have m := h ![1,0,1,0]
  have n := h ![1,0,0,1]
  have o := h ![0,1,1,0]
  have p := h ![0,1,0,1]
  norm_num [poly,H] at u v r s m n o p
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith only [u,v,r,s,m,n,o,p]

set_option maxHeartbeats 600000 in
theorem excess_form {w : R → ℝ} (h : Law w) :
    ∃ p q x y, ∀ v, excess w v = score (obs p q x y) (liftR v) := by
  obtain ⟨a,b,c,d,e,f,g,i,j,l,t⟩ := rational_form (general_bilinear addH ontoH h)
  have eq : excess w = poly a b c d e f g i j l := funext t
  have h' := add_excess h
  rw [eq] at h'
  obtain ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩ := constrain _ _ _ _ _ _ _ _ _ _ h'
  refine ⟨a,b,e,2*k*f,fun v => ?_⟩
  rw [eq]
  simp only [poly,score,obs,dot,liftR,align,raw]
  linear_combination
    (-(a+b+2*e)*(v 2:ℝ)^2 + (2*e-a-b)*(v 3:ℝ)^2 + 2*(b-a)*(v 2:ℝ)*(v 3:ℝ)
      + 4*f*((v 1:ℝ)*((v 2:ℝ)+(v 3:ℝ)) - (v 0:ℝ)*((v 2:ℝ)-(v 3:ℝ)))) * kk

theorem form {w : R → ℝ} (h : Law w) (pos : ∀ v, 0 ≤ w v) {z : R}
    (dark : w z = 0) (opp : w (-z) = 0) :
    ∃ p q x y, (∀ v, w v = score (obs p q x y) (liftR v)) ∧
      (∀ v, 0 ≤ score (obs p q x y) v) := by
  obtain ⟨base,_,pair⟩ := pool h pos dark opp
  obtain ⟨p,q,x,y,eq⟩ := excess_form h
  have out (v : R) : w v = score (obs (p/2) (q/2) (x/2) (y/2)) (liftR v) := by
    have e := eq v
    have r := pair v v
    rw [sub_self,base] at r
    unfold excess at e
    rw [base] at e
    simp only [score,obs,dot] at e ⊢
    linear_combination (e-r)/2
  refine ⟨_,_,_,_,out,dense_nonneg ?_⟩
  intro a b c d
  have e := out ![a,b,c,d]
  exact (pos ![a,b,c,d]).trans_eq e

end
end Forcing.Reconstruction.Raw
#print axioms Forcing.Reconstruction.Raw.excess_form
#print axioms Forcing.Reconstruction.Raw.form
