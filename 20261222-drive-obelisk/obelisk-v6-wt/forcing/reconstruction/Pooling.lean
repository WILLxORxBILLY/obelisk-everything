import Frame
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Topology.Instances.RealVectorSpace
import Mathlib.Tactic.LinearCombination

/-!
A bounded weight with the parallelogram identity has a symmetric matrix.
The bound forces continuity along each line after polarization.
-/
namespace Forcing.Reconstruction.Pooling
noncomputable section

def plus (x y : V) : V := ⟨x.a+y.a,x.b+y.b,x.c+y.c,x.d+y.d⟩
def minus (x y : V) : V := ⟨x.a-y.a,x.b-y.b,x.c-y.c,x.d-y.d⟩
def scale (r : ℝ) (x : V) : V := ⟨r*x.a,r*x.b,r*x.c,r*x.d⟩
def origin : V := ⟨0,0,0,0⟩

def BoundedWeight (w : V → ℝ) : Prop := ∀ v, 0 ≤ w v ∧ w v ≤ dot v v
def Parallelogram (w : V → ℝ) : Prop :=
  ∀ x y, w (plus x y) + w (minus x y) = 2*w x + 2*w y

def cross (w : V → ℝ) (x y : V) := (w (plus x y) - w x - w y)/2

variable {w : V → ℝ}

theorem comm (w : V → ℝ) (x y : V) : cross w x y = cross w y x := by
  unfold cross
  rw [show plus x y = plus y x by ext <;> simp [plus,add_comm]]
  ring

theorem zero_weight (h : Parallelogram w) : w origin = 0 := by
  have g := h origin origin
  simp [origin,plus,minus] at g ⊢
  linarith

theorem diagonal (h : Parallelogram w) (x : V) : cross w x x = w x := by
  have g := h x x
  rw [show minus x x = origin by simp [minus,origin],zero_weight h] at g
  unfold cross
  linarith

theorem jensen (h : Parallelogram w) (x y z : V) :
    cross w (plus x y) z + cross w (minus x y) z = 2 * cross w x z := by
  have g := h (plus x z) y
  rw [show plus (plus x z) y = plus (plus x y) z by ext <;> simp only [plus] <;> ring,
      show minus (plus x z) y = plus (minus x y) z by ext <;> simp only [plus,minus] <;> ring] at g
  unfold cross
  linear_combination (g - h x y)/2

theorem cross_zero (h : Parallelogram w) (z : V) : cross w origin z = 0 := by
  simp [cross,zero_weight h,show plus origin z = z by simp [plus,origin]]

theorem twice (h : Parallelogram w) (x z : V) :
    cross w (plus x x) z = 2 * cross w x z := by
  have g := jensen h x x z
  rwa [show minus x x = origin by simp [minus,origin],cross_zero h,add_zero] at g

theorem additive (h : Parallelogram w) (x y z : V) :
    cross w (plus x y) z = cross w x z + cross w y z := by
  have g := jensen h (plus x y) (minus x y) z
  rw [show plus (plus x y) (minus x y) = plus x x by ext <;> simp only [plus,minus] <;> ring,
      show minus (plus x y) (minus x y) = plus y y by ext <;> simp only [plus,minus] <;> ring,
      twice h,twice h] at g
  linarith

theorem homogeneous (b : BoundedWeight w) (h : Parallelogram w) (x y : V) (r : ℝ) :
    cross w (scale r x) y = r * cross w x y := by
  let f : ℝ →+ ℝ :=
    { toFun := fun t => cross w (scale t x) y
      map_zero' := by rw [show scale 0 x = origin by simp [scale,origin],cross_zero h]
      map_add' := by
        intro s t
        rw [show scale (s+t) x = plus (scale s x) (scale t x) by simp [scale,plus,add_mul],
          additive h] }
  have hf : Continuous f := by
    apply f.continuous_of_isBounded_nhds_zero (Metric.ball_mem_nhds (0 : ℝ) zero_lt_one)
    refine (Metric.isBounded_closedBall (x := (0:ℝ)) (r := dot x x + dot y y)).subset ?_
    rintro _ ⟨t,ht,rfl⟩
    simp only [Metric.mem_ball,dist_zero_right,Real.norm_eq_abs,abs_lt] at ht
    rw [Metric.mem_closedBall,dist_zero_right,Real.norm_eq_abs,abs_le]
    change -(dot x x + dot y y) ≤ cross w (scale t x) y ∧ _
    have d : dot (scale t x) (scale t x) ≤ dot x x := by
      rw [show dot (scale t x) (scale t x) = t^2 * dot x x by simp only [dot,scale]; ring]
      exact mul_le_of_le_one_left ((b x).1.trans (b x).2) (by nlinarith [ht.1,ht.2])
    change _ ∧ cross w (scale t x) y ≤ _
    unfold cross
    constructor <;> linarith only [d,h (scale t x) y,(b (scale t x)).2,(b y).2,
      (b (plus (scale t x) y)).1,(b (minus (scale t x) y)).1]
  have g := map_real_smul f hf r 1
  rw [smul_eq_mul,mul_one,smul_eq_mul] at g
  change cross w (scale r x) y = r * cross w (scale 1 x) y at g
  rwa [show scale 1 x = x by simp [scale]] at g

def matrix (w : V → ℝ) (v : V) : V :=
  ⟨cross w v e₁,cross w v e₂,cross w v e₃,cross w v e₄⟩

theorem matrix_pair (b : BoundedWeight w) (h : Parallelogram w) (x y : V) :
    dot (matrix w x) y = cross w x y := by
  rw [comm w x y]
  have split : y = plus (plus (plus (scale y.a e₁) (scale y.b e₂))
      (scale y.c e₃)) (scale y.d e₄) := by simp [plus,scale,e₁,e₂,e₃,e₄]
  conv => rhs; arg 2; rw [split]
  rw [additive h,additive h,additive h,homogeneous b h,homogeneous b h,homogeneous b h,
    homogeneous b h,comm w e₁,comm w e₂,comm w e₃,comm w e₄]
  simp only [matrix,dot]
  ring

theorem matrix_linear (b : BoundedWeight w) (h : Parallelogram w) (x y : V) (r : ℝ) :
    matrix w (plus (scale r x) y) = plus (scale r (matrix w x)) (matrix w y) := by
  simp only [matrix,additive h,homogeneous b h]
  rfl

theorem represent (b : BoundedWeight w) (h : Parallelogram w) :
    Sym (matrix w) ∧ ∀ v, w v = dot (matrix w v) v := by
  constructor
  · intro x y
    rw [show dot x (matrix w y) = dot (matrix w y) x by unfold dot; ring,
      matrix_pair b h,matrix_pair b h,comm w]
  · intro v
    rw [matrix_pair b h,diagonal h]

theorem pair_of_sym {A : V → V} (s : Sym A) (q : ∀ v, w v = dot (A v) v) (x y : V) :
    cross w x y = dot (A x) y := by
  have split (u : V) : dot u (plus x y) = dot u x + dot u y := by
    simp only [dot,plus]; ring
  have split' (u : V) : dot (plus x y) u = dot x u + dot y u := by
    simp only [dot,plus]; ring
  have c (u v : V) : dot u v = dot v u := by unfold dot; ring
  unfold cross
  rw [q,q,q,split,s _ x,s _ y,split',split',← s x,← s y x,c (A y) x,← s x y,← s y y]
  ring

theorem unique (b : BoundedWeight w) (h : Parallelogram w) :
    ∃! A : V → V, Sym A ∧ ∀ v, w v = dot (A v) v := by
  refine ⟨matrix w,represent b h,?_⟩
  rintro A ⟨s,q⟩
  funext v
  simp [matrix,pair_of_sym s q,dot,e₁,e₂,e₃,e₄]

theorem iff_unique (b : BoundedWeight w) :
    Parallelogram w ↔ ∃! A : V → V, Sym A ∧ ∀ v, w v = dot (A v) v := by
  refine ⟨unique b,?_⟩
  rintro ⟨A,⟨s,q⟩,_⟩ x y
  have p : dot (A (plus x y)) (plus x y) =
      dot (A (plus x y)) x + dot (A (plus x y)) y := by
    simp only [dot,plus]; ring
  have m : dot (A (minus x y)) (minus x y) =
      dot (A (minus x y)) x - dot (A (minus x y)) y := by
    simp only [dot,minus]; ring
  rw [q,q,q,q,p,m,s _ x,s _ y,s (minus x y) x,s (minus x y) y]
  simp only [dot,plus,minus]
  ring

end
end Forcing.Reconstruction.Pooling

#print axioms Forcing.Reconstruction.Pooling.iff_unique

