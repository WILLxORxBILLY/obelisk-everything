import Comparisons
import Ball

namespace Forcing.Reconstruction
noncomputable section

def along (v u : V) (t : ℝ) : V :=
  ⟨v.a + t*u.a, v.b + t*u.b, v.c + t*u.c, v.d + t*u.d⟩

private theorem dot_flip (u v : V) : dot u v = dot v u := by
  simp only [dot]; ring
private theorem expand (x v u : V) (t : ℝ) :
    dot x (along v u t) = dot x v + t*dot x u := by simp only [dot,along]; ring
private theorem expand_left (x v u : V) (t : ℝ) :
    dot (along v u t) x = dot v x + t*dot u x := by simp only [dot,along]; ring

/-- The zero of any nonnegative quadratic reading has no cross term. -/
private theorem at_zero {A : V → V} (h : Sym A) (pos : ∀ x, 0 ≤ score A x)
    (u : V) (zero : score A u = 0) (v : V) : dot (A u) v = 0 := by
  have test (t : ℝ) : 0 ≤ score A v + 2*t*dot (A u) v := by
    have s := pos (along v u t)
    unfold score at s zero ⊢
    rw [expand,h _ v,h _ u,expand_left,expand_left,← h v v,← h v u,← h u v,← h u u,
      zero,h v u,dot_flip v (A u)] at s
    linarith
  by_contra e
  have n0 : 2*dot (A u) v ≠ 0 := mul_ne_zero (by norm_num) e
  have t := test ((-score A v - 1)/(2*dot (A u) v))
  rw [mul_comm (2:ℝ),mul_assoc,div_mul_cancel₀ _ n0] at t
  linarith

def complement (A : V → V) (v : V) : V :=
  ⟨v.a-(A v).a,v.b-(A v).b,v.c-(A v).c,v.d-(A v).d⟩

theorem comp_dot (A : V → V) (x y : V) :
    dot (complement A x) y = dot x y - dot (A x) y := by simp only [dot,complement]; ring

theorem comp_sym {A : V → V} (h : Sym A) : Sym (complement A) := by
  intro u v
  rw [comp_dot,dot_flip u (complement A v),comp_dot,h u v,dot_flip u v,dot_flip (A v)]

/-- This is a test on weights, with no overlap formula in its assumptions. -/
def Calibrated (u : V) (w : V → ℝ) : Prop :=
  (∀ v, 0 ≤ w v ∧ w v ≤ n v) ∧ w u = 1 ∧ w (antipode u) = 0

def transition (u v : V) := (dot u v)^2 + (dot (K u) v)^2

theorem resolve (u v w : V) : n u * dot w v =
    dot w u*dot u v + dot w (K u)*dot (K u) v +
    dot w (antipode u)*dot (antipode u) v +
    dot w (K (antipode u))*dot (K (antipode u)) v := by
  simp only [n,dot,antipode,K]; ring

theorem unique_weight {A : V → V} (h : Sym A) (ord : NoOrder A) {u : V} (hu : n u = 1)
    (cal : Calibrated u (score A)) : score A = transition u := by
  obtain ⟨bd,hit,miss⟩ := cal
  have pos : ∀ x, 0 ≤ score A x := fun x => (bd x).1
  have neg (v : V) : score (complement A) v = n v - score A v := comp_dot A v v
  have pos' : ∀ x, 0 ≤ score (complement A) x := fun x => by
    rw [neg]; exact sub_nonneg.mpr (bd x).2
  have kn : n (K u) = 1 := by
    rw [← hu]; simp only [n,dot,K]; ring
  have yes (x v : V) (unit : n x = 1) (hx : score A x = 1) :
      dot (A v) x = dot x v := by
    have z := at_zero (comp_sym h) pos' x (by rw [neg,unit,hx,sub_self]) v
    rw [comp_dot] at z
    rw [h,dot_flip v (A x)]
    exact (sub_eq_zero.mp z).symm
  have no (x v : V) (hx : score A x = 0) : dot (A v) x = 0 := by
    rw [h,dot_flip v (A x)]
    exact at_zero h pos x hx v
  funext v
  have a := resolve u v (A v)
  rw [hu,one_mul,yes u v hu hit,yes (K u) v kn ((necessary ord u).trans hit),
    no _ v miss, no _ v ((necessary ord (antipode u)).trans miss)] at a
  unfold score transition
  rw [a]; ring

def detector (u : V) : V → V := obs
  (u.a^2+u.c^2) (u.b^2+u.d^2) (u.a*u.b+u.c*u.d) (u.a*u.d-u.b*u.c)

theorem realizes (u : V) : Sym (detector u) ∧ NoOrder (detector u) ∧
    score (detector u) = transition u := by
  have h : Sym (detector u) := sym_obs _ _ _ _
  refine ⟨h,(complex_iff h).mpr ⟨_,_,_,_,rfl⟩,?_⟩
  funext v; simp only [score,detector,obs,transition,dot,K]; ring

theorem born_valid {u : V} (hu : n u = 1) : Calibrated u (transition u) := by
  refine ⟨fun v => ⟨by unfold transition; positivity,?_⟩,?_,?_⟩
  · have r := resolve u v v
    rw [hu,one_mul,dot_flip v u,dot_flip v (K u),dot_flip v (antipode u),
      dot_flip v (K (antipode u))] at r
    unfold n transition
    nlinarith only [r,sq_nonneg (dot (antipode u) v),sq_nonneg (dot (K (antipode u)) v)]
  · have z : dot (K u) u = 0 := by simp only [dot,K]; ring
    change (n u)^2 + (dot (K u) u)^2 = 1
    rw [hu,z]; norm_num
  · obtain ⟨_,a,b,_⟩ := antipode_values u
    simp [transition,a,b]

theorem overlap (u v : V) :
    2 * transition u v = n u * n v + rx u * rx v + ry u * ry v + rz u * rz v := by
  simp only [transition,n,dot,K,X,Y,Z,rx,ry,rz]; ring

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.unique_weight
#print axioms Forcing.Reconstruction.realizes
#print axioms Forcing.Reconstruction.born_valid
#print axioms Forcing.Reconstruction.overlap
