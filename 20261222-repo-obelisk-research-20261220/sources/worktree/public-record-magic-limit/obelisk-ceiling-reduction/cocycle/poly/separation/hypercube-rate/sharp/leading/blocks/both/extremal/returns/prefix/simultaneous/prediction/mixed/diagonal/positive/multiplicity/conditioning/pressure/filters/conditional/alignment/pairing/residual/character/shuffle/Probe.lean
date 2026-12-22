import Obelisk
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
open Finset Real
noncomputable section
namespace Layer

-- Constant-modulus signed link from a subset to its one-letter extension.
theorem planted (n k : ℝ) (hn : 0 < n) (hk : k = n/2) :
    ((k+1)*(n-k))/(n*n) = 1/4 + 1/(2*n) := by
  rw [hk]
  field_simp
  ring

theorem flipBack (x y : ℝ) (hx : x^2 = 1) (hy : y^2 = 1) :
    (x*y)^2 = 1 := by rw [mul_pow,hx,hy,mul_one]

-- The two oriented exchanges in the commutator cancel on compatible pairs.
theorem commExchange (a b : ℝ) (p : a=b ∨ a= -b) (hb : |b|=1) :
    a-b=0 ∨ |a-b|=2 := by
  rcases p with h|h
  · exact Or.inl (sub_eq_zero.mpr h)
  · right
    rw [h,show -b-b= -2*b by ring,abs_mul,hb]
    norm_num

theorem step (x y z e : ℝ) (nonneg : 0 ≤ x) (cs : x^2 ≤ z)
    (defect : z ≤ x*y+e*x) : x=0 ∨ x ≤ y+e := by
  rcases nonneg.eq_or_lt with h|h
  · exact Or.inl h.symm
  · right
    apply le_of_mul_le_mul_left _ h
    linarith

theorem ladder (s : ℕ → ℝ) (e : ℝ) (hs : ∀ j, 0 ≤ s j)
    (he : 0 ≤ e) (h : ∀ j, s j=0 ∨ s j ≤ s (j+1)+e) (n : ℕ) :
    s 0 ≤ s n + n*e := by
  induction n with
  | zero => simp
  | succ j ih =>
    push_cast
    rcases h j with hz|hz
    · linarith [hs (j+1)]
    · linarith

theorem rayleigh (v w : ℕ → ℝ) (n : ℕ) (a b : ℝ)
    (hv : ∀ i, 0 ≤ v i)
    (hw : ∀ i < n, a ≤ w i)
    (upper : 2 * ∑ i ∈ range n, v i * v (i+1) * w i ≤ b) :
    2 * a * (∑ i ∈ range n, v i * v (i+1)) ≤ b := by
  rw [mul_assoc, mul_sum]
  refine le_trans (mul_le_mul_of_nonneg_left ?_ (by norm_num : (0:ℝ) ≤ 2)) upper
  refine sum_le_sum fun i hi => ?_
  rw [mul_comm a]
  exact mul_le_mul_of_nonneg_left (hw i (mem_range.mp hi)) (mul_nonneg (hv _) (hv _))

theorem band (s : ℕ → ℝ) (e b c : ℝ) (n : ℕ)
    (hs : ∀ j, 0 ≤ s j) (he : 0 ≤ e) (hc : 0 < c)
    (h : ∀ j, s j=0 ∨ s j ≤ s (j+1)+e)
    (test : ∀ a : ℝ, 0 < a → (∀ i < n, a^2 ≤ s i) → 2*a*c ≤ b) :
    4*c^2*(s 0 - n*e) ≤ b^2 := by
  by_cases hl : 0 < s 0 - n*e
  · have t := test (Real.sqrt (s 0 - n*e)) (Real.sqrt_pos.mpr hl) (by
      intro i hi
      rw [Real.sq_sqrt hl.le]
      have hin : (i:ℝ) ≤ n := by exact_mod_cast hi.le
      linarith [ladder s e hs he h i, mul_le_mul_of_nonneg_right hin he])
    have g := pow_le_pow_left₀ (by positivity) t 2
    rw [mul_pow,mul_pow,Real.sq_sqrt hl.le] at g
    linarith
  · exact le_trans (mul_nonpos_of_nonneg_of_nonpos (by positivity) (le_of_not_gt hl))
      (sq_nonneg _)

theorem defectBound (s b c x d : ℝ) (hc : 1/2 ≤ c^2)
    (ht : 1-c^2 ≤ d) (hd : 0 ≤ d) (hb : b^2 ≤ 3)
    (banded : 4*c^2*(s-x) ≤ b^2) :
    4*s ≤ b^2 + 4*x + 6*d := by
  have h₁ : b^2*(1-c^2) ≤ 3*d :=
    (mul_le_mul_of_nonneg_left ht (sq_nonneg b)).trans
      (mul_le_mul_of_nonneg_right hb hd)
  have h₂ := mul_le_mul_of_nonneg_right hc hd
  apply le_of_mul_le_mul_left _ (show 0 < c^2 by linarith)
  linarith

theorem upperRoot {b r a : ℝ} (hb : 0 < b) (hr : 0 ≤ r)
    (h : b^2 ≤ 4*r) (g : 4*r ≤ b^2+a) :
    0 ≤ 2*Real.sqrt r-b ∧ (2*Real.sqrt r-b)*b ≤ a := by
  have t := Real.sq_sqrt hr
  have h₁ : b ≤ 2*Real.sqrt r := by nlinarith [Real.sqrt_nonneg r]
  constructor
  · linarith
  · nlinarith [mul_nonneg (sub_nonneg.mpr h₁) (Real.sqrt_nonneg r)]

-- Triangle data determine an edge signing up to vertex switching.
variable {V : Type}
def tri (g : V → V → ℤ) (i j k : V) := g i j * g j k * g k i
def switched (g : V → V → ℤ) (u : V → ℤ) (i j : V) := u i * g i j * u j

theorem invariant (g : V → V → ℤ) (u : V → ℤ) (h : ∀ i, u i * u i = 1)
    (i j k : V) : tri (switched g u) i j k = tri g i j k := by
  unfold tri switched
  calc
    _ = (u i*u i)*(u j*u j)*(u k*u k)*(g i j*g j k*g k i) := by ring
    _ = _ := by rw [h,h,h];ring

theorem anchor (f g : V → V → ℤ) (a : V)
    (hf : ∀ i, f i a = f a i) (hg : ∀ i, g i a = g a i)
    (g2 : ∀ i, g a i * g a i = 1)
    (same : ∀ i j, tri f a i j = tri g a i j) :
    g = switched f (fun i => f a i*g a i) := by
  funext i j
  have h := same i j
  unfold tri at h
  rw [hf,hg] at h
  unfold switched
  symm
  calc
    _ = (f a i*f i j*f a j) * g a i*g a j := by ring
    _ = (g a i*g i j*g a j) * g a i*g a j := by rw [h]
    _ = (g a i*g a i)*(g a j*g a j)*g i j := by ring
    _ = _ := by rw [g2,g2];ring

theorem quotient (f g : V → V → ℤ) (a : V)
    (hf : ∀ i, f i a = f a i) (hg : ∀ i, g i a = g a i)
    (f2 : ∀ i, f a i * f a i = 1) (g2 : ∀ i, g a i * g a i = 1) :
    (∀ i j, tri f a i j = tri g a i j) ↔
      ∃ u, (∀ i, u i * u i = 1) ∧ g = switched f u := by
  constructor
  · intro h
    refine ⟨fun i => f a i*g a i,?_,anchor f g a hf hg g2 h⟩
    intro i
    rw [mul_mul_mul_comm,f2,g2,mul_one]
  · rintro ⟨u,hu,rfl⟩ i j
    exact (invariant f u hu a i j).symm

theorem observable {X Z : Type} (read : X → V → V → ℤ) (target : X → Z) (a : V)
    (sym : ∀ x i, read x i a = read x a i)
    (unit : ∀ x i, read x a i * read x a i = 1)
    (fixed : ∀ x y u, (∀ i, u i*u i = 1) → read y = switched (read x) u →
      target x = target y) :
    ∃ d : {r // ∃ x, tri (read x) a = r} → Z,
      ∀ x, d ⟨tri (read x) a,x,rfl⟩ = target x := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y h
  obtain ⟨u,hu,eq⟩ := (quotient (read x) (read y) a (sym x) (sym y) (unit x) (unit y)).mp
    (fun i j => congrFun (congrFun h i) j)
  exact fixed x y u hu eq

end Layer

namespace Layer
theorem cosPrice {b v c e n : ℝ} (hc : 1/2 ≤ c^2) (ht : 1-c^2 ≤ 10/n^2)
    (hb : b^2 ≤ 3) (ineq : 4*c^2*(v-n*e) ≤ b^2) :
    4*v ≤ b^2 + 4*(n*e) + 60/n^2 := by
  have h := defectBound v b c (n*e) (10/n^2) hc ht (by positivity) hb ineq
  convert h using 1
  ring

-- Insertion in position j of the sorted word.  The gauge is the product
-- over the suffix whose position parity changes, times the new letter's power.
theorem suffixGauge (u pre post : ℤ) (p q : ℕ)
    (h : pre*pre = 1) (k : u*u = 1) :
    (pre * u^(q+p)) * (pre*post * u^p) = post * u^q := by
  have h₁ : u^p*u^p = 1 := by rw [← mul_pow,k,one_pow]
  rw [pow_add]
  calc
    _ = (pre*pre)*(u^p*u^p)*post*u^q := by ring
    _ = _ := by rw [h,h₁];ring

theorem hexagon {A : Type} [Ring A] (x y z : A)
    (a b c : A) (xx : x*x=1) (yy : y*y=1) (zz : z*z=1)
    (xy : x*y=a*(y*x)) (xz : x*z=b*(z*x)) (yz : y*z=c*(z*y))
    (ya : y*b=b*y) :
    (x*y*z)*(x*y*z) = a*b*c := by
  have t : x*y*z=a*(b*(c*(z*y*x))) := by
    calc
      x*y*z = a*(y*(x*z)) := by rw [xy];simp [mul_assoc]
      _ = a*(b*(y*z*x)) := by rw [xz,← mul_assoc y b,ya];simp [mul_assoc]
      _ = _ := by rw [yz];simp [mul_assoc]
  conv_lhs => lhs;rw [t]
  have inv : z*y*x*(x*y*z) = 1 := by
    rw [← mul_assoc,← mul_assoc,mul_assoc (z*y) x x,xx,mul_one,
        mul_assoc z y y,yy,mul_one,zz]
  rw [mul_assoc a, mul_assoc b, mul_assoc c, inv,mul_one,mul_assoc]
end Layer

namespace Layer
theorem tripleCounts (x y : Fin 4 → ℝ)
    (total : x 0+x 1+x 2+x 3 = y 0+y 1+y 2+y 3)
    (edges : x 1+2*x 2+3*x 3 = y 1+2*y 2+3*y 3)
    (wedges : x 2+3*x 3 = y 2+3*y 3)
    (triangles : x 3 = y 3) : x = y := by
  funext i
  have h₂ : x 2 = y 2 := by linarith
  have h₁ : x 1 = y 1 := by linarith
  have h₀ : x 0 = y 0 := by linarith
  refine Fin.cases h₀ ?_ i
  intro j
  refine Fin.cases h₁ ?_ j
  intro k
  refine Fin.cases h₂ ?_ k
  intro l
  have hz : l = 0 := Subsingleton.elim _ _
  subst l
  exact triangles

theorem negativeTriples (x₁ x₂ x₃ e w : ℝ) (edges : x₁+2*x₂+3*x₃=e)
    (wedges : x₂+3*x₃=w) : x₁+x₃=e-2*w+4*x₃ := by linarith

theorem antitrade (a b : ℝ) (p : a^2+b^2 ≤ 1) : (a+b)^2 ≤ 2 := by
  nlinarith [sq_nonneg (a-b)]

theorem regularUpper {n d mass squares : ℝ} (nd : 0 < d) (nn : 0 ≤ n)
    (edge : d*squares ≤ n*d/2) (cs : mass^2 ≤ n*squares) :
    mass^2 ≤ n^2/2 := by
  have h : squares ≤ n/2 := by apply le_of_mul_le_mul_left _ nd; linarith
  linarith [mul_le_mul_of_nonneg_left h nn]

theorem filler {N D T C t k : ℕ} (h : T=k*C+t) (fit : k*(D+1)+12*D*t ≤ N) :
    k*C+t=T ∧ k*(D+1)+12*D*t+(N-(k*(D+1)+12*D*t))=N := by
  exact ⟨h.symm,Nat.add_sub_of_le fit⟩

theorem sparseUnique (n d a : ℝ) (small : 4*d < n) (side : 2*a ≤ n)
    (cross : n-a ≤ 2*d) : False := by linarith

theorem hexRecovery {X : Type} (f : X → Bool) (x y : X) (h : f x ≠ f y) :
    ¬ ∃ decode : {r // ∃ _z : X, (0:ℕ)=r} → Bool,
      ∀ z : X, decode ⟨0,z,rfl⟩ = f z := by
  intro e
  exact h ((Obelisk.recovery_iff_constant_on_fibres (fun _ : X => (0:ℕ)) f).mp e x y rfl)
end Layer
#print axioms Layer.planted
#print axioms Layer.flipBack
#print axioms Layer.commExchange
#print axioms Layer.step
#print axioms Layer.ladder
#print axioms Layer.rayleigh
#print axioms Layer.band
#print axioms Layer.defectBound
#print axioms Layer.upperRoot
#print axioms Layer.invariant
#print axioms Layer.anchor
#print axioms Layer.quotient
#print axioms Layer.observable
#print axioms Layer.cosPrice
#print axioms Layer.suffixGauge
#print axioms Layer.hexagon
#print axioms Layer.tripleCounts
#print axioms Layer.negativeTriples
#print axioms Layer.antitrade
#print axioms Layer.regularUpper
#print axioms Layer.filler
#print axioms Layer.sparseUnique
#print axioms Layer.hexRecovery
