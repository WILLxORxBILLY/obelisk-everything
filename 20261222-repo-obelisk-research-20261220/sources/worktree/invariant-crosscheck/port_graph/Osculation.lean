import Reconstruct
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Instances.Rat
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.Derivative

namespace Anonymous
open Filter Topology Polynomial
noncomputable section

def NS (x : ℚ) := ∃ r : ℚ, r ≠ 0 ∧ x = r^2

theorem ns_pos {x : ℚ} (h : NS x) : 0 < x := by
  obtain ⟨r,n,rfl⟩ := h
  exact sq_pos_of_ne_zero n

theorem ns_mul {x y : ℚ} (hx : NS x) (hy : NS y) : NS (x*y) := by
  obtain ⟨r,n,rfl⟩ := hx
  obtain ⟨s,m,rfl⟩ := hy
  exact ⟨r*s,mul_ne_zero n m,(mul_pow r s 2).symm⟩

theorem ns_cancel {x y : ℚ} (hx : NS x) : NS (x*y) ↔ NS y := by
  refine ⟨?_,ns_mul hx⟩
  obtain ⟨r,n,rfl⟩ := hx
  rintro ⟨s,m,e⟩
  refine ⟨s/r,div_ne_zero m n,?_⟩
  rw [div_pow,← e,mul_comm,mul_div_cancel_right₀ _ (pow_ne_zero _ n)]

/- A polynomial with a simple zero can be made negative, avoiding any
   finite exceptional set. At a double zero the sign of its next factor matters. -/
theorem choose_side (p : ℚ[X]) (n : p.eval 0 ≠ 0)
    {L : ℚ → Prop} (ok : ∀ᶠ t in 𝓝[≠] (0:ℚ), L t) :
    ∃ t, L t ∧ t * p.eval t < 0 := by
  rcases lt_or_gt_of_ne n with neg|pos
  · have ev := p.continuousAt.eventually_lt continuousAt_const neg
    have both := (ok.filter_mono (nhdsGT_le_nhdsNE 0)).and (ev.filter_mono nhdsWithin_le_nhds)
    have gt : ∀ᶠ t in 𝓝[>] (0:ℚ), 0 < t := self_mem_nhdsWithin
    obtain ⟨t,⟨k,lt⟩,g⟩ := (both.and gt).exists
    exact ⟨t,k,mul_neg_of_pos_of_neg g lt⟩
  · have ev := continuousAt_const.eventually_lt p.continuousAt pos
    have both := (ok.filter_mono (nhdsLT_le_nhdsNE 0)).and (ev.filter_mono nhdsWithin_le_nhds)
    have lt : ∀ᶠ t in 𝓝[<] (0:ℚ), t < 0 := self_mem_nhdsWithin
    obtain ⟨t,⟨k,g⟩,l⟩ := (both.and lt).exists
    exact ⟨t,k,mul_neg_of_neg_of_pos l g⟩

theorem choose_double (p : ℚ[X]) (n : p.eval 0 = 0) (d : (derivative p).eval 0 < 0)
    {L : ℚ → Prop} (ok : ∀ᶠ t in 𝓝[≠] (0:ℚ), L t) :
    ∃ t, L t ∧ t * p.eval t < 0 := by
  obtain ⟨q,rfl⟩ := X_dvd_iff.mpr ((p.coeff_zero_eq_eval_zero).trans n)
  simp only [derivative_mul,derivative_X,eval_add,eval_X,eval_mul,one_mul,zero_mul,add_zero] at d
  have ev := q.continuousAt.eventually_lt continuousAt_const d
  have ne : ∀ᶠ t in 𝓝[≠] (0:ℚ), t ≠ 0 := self_mem_nhdsWithin
  obtain ⟨t,⟨k,z⟩,l⟩ := ((ok.and ne).and (ev.filter_mono nhdsWithin_le_nhds)).exists
  refine ⟨t,k,?_⟩
  rw [eval_mul,eval_X,← mul_assoc,← sq]
  exact mul_neg_of_pos_of_neg (sq_pos_of_ne_zero z) l

theorem near_nonzero {p : ℚ[X]} (n : p ≠ 0) :
    ∀ᶠ t in 𝓝[≠] (0:ℚ), p.eval t ≠ 0 :=
  nhdsNE_le_cofinite 0 (finite_setOfPred_isRoot n).compl_mem_cofinite

variable (a b c : ℚ)
def U := (X-C a)*(X-C b)*(X-C c)
def V := (X-C a)*(X-C b)+(X-C a)*(X-C c)+(X-C b)*(X-C c)
def W := (X-C a)+(X-C b)+(X-C c)
def A := 4*U a b c*W a b c-(V a b c)^2
def D := (A a b c)^2
def E := V a b c*A a b c-8*(U a b c)^2
def N := X*D a b c-8*U a b c*E a b c

theorem dN : derivative (N a b c) = -3*D a b c + 24*X*U a b c*A a b c - 12*V a b c*E a b c := by
  have du : derivative (U a b c) = V a b c := by simp [U,V,derivative_mul]; ring
  have dv : derivative (V a b c) = 2*W a b c := by simp [V,W,derivative_mul]; ring
  have dw : derivative (W a b c) = 3 := by simp [W]; ring
  have da : derivative (A a b c) = 12*U a b c := by
    simp [A,derivative_mul,du,dv,dw,pow_two]; ring
  simp [N,D,E,derivative_mul,du,dv,da,pow_two]
  unfold A
  ring

theorem osculate (u v w h : ℚ) (root : u+v*h+w*h^2+h^3=0) (hn : h ≠ 0)
    (k : ℚ) (hk : k = 4*u*w-v^2) (kn : k ≠ 0) :
    h * (h + 8*u*(v*k-8*u^2)/k^2) = ((8*u^2+4*u*v*h+k*h^2)/(k*h))^2 := by
  field_simp
  subst k
  linear_combination -64*u^3*root

theorem root_square (t e : ℚ) (he : e = a ∨ e = b ∨ e = c)
    (te : t ≠ e) (dn : (D a b c).eval t ≠ 0)
    (ne : (N a b c).eval t ≠ e*(D a b c).eval t) :
    NS ((t-e)*((N a b c).eval t/(D a b c).eval t-e)) := by
  have root : (U a b c).eval t+(V a b c).eval t*(e-t)+(W a b c).eval t*(e-t)^2+(e-t)^3 = 0 := by
    rcases he with rfl|rfl|rfl <;> simp [U,V,W] <;> ring
  have kn : (A a b c).eval t ≠ 0 := by simpa [D] using dn
  have key := osculate _ _ _ _ root (sub_ne_zero.mpr te.symm) _ (by simp [A] : (A a b c).eval t = _) kn
  have nz := mul_ne_zero (sub_ne_zero.mpr te) (sub_ne_zero.mpr (mt (div_eq_iff dn).mp ne))
  unfold NS
  have same : (t-e)*((N a b c).eval t/(D a b c).eval t-e) =
      (e-t)*((e-t)+8*(U a b c).eval t*((V a b c).eval t*(A a b c).eval t-8*((U a b c).eval t)^2)/((A a b c).eval t)^2) := by
    simp only [N,D,E,eval_sub,eval_mul,eval_pow,eval_X,eval_ofNat]
    field_simp
    ring
  refine ⟨_,?_,same.trans key⟩
  intro z
  exact nz (by rw [same,key,z]; norm_num)
end
end Anonymous
-- AUDIT
#print axioms Anonymous.ns_pos
#print axioms Anonymous.ns_mul
#print axioms Anonymous.ns_cancel
#print axioms Anonymous.choose_side
#print axioms Anonymous.choose_double
#print axioms Anonymous.near_nonzero
#print axioms Anonymous.dN
#print axioms Anonymous.osculate
#print axioms Anonymous.root_square
