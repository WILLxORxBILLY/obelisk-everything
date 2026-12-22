import Transvection
import Mathlib.Tactic.LinearCombination

/- A register has two binary coordinates. No finiteness assumption on the
original charge space is needed for the identities. -/
noncomputable section
set_option autoImplicit false
namespace Writer
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V}
abbrev M := F × F
def D : M := (1,0)
def E : M := (0,1)
def cross (v w : M) : F := v.1*w.2 + v.2*w.1
def joint (B : LinearMap.BilinForm F V) (x y : V × M) :=
  B x.1 y.1 + cross x.2 y.2
def write (B : LinearMap.BilinForm F V) (j : V) (v : M) (z : V × M) : V × M :=
  (z.1 + cross z.2 v • j, z.2 + B z.1 j • v)
def rotate (m : M) : M := (m.2, m.1+m.2)
def localOp (g : M → M) (z : V × M) := (z.1,g z.2)

theorem cross_s (v w : M) : cross v w = cross w v := by unfold cross; ring
theorem cross_z (v : M) : cross (0:M) v = 0 := by simp [cross]
theorem cross_add (v w u : M) : cross v (w+u) = cross v w + cross v u := by
  simp [cross]; ring
theorem cross_mul (v w u : M) (s : F) :
    cross (v+s • w) u = cross v u + s * cross w u := by
  simp [cross]; ring
theorem cross_diag (v : M) : cross v v = 0 := by
  rw [cross,mul_comm v.2 v.1,double]

theorem preserved (a : B.IsAlt) (j : V) (v : M) (x y : V × M) :
    joint B (write B j v x) (write B j v y) = joint B x y := by
  simp only [joint,write,map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,
    smul_eq_mul,a.self_eq_zero,symm a j y.1,cross_mul,cross_s v (y.2 + B y.1 j • v),
    cross_diag,mul_zero,add_zero]
  rw [cross_s x.2 (y.2 + B y.1 j • v),cross_mul,cross_s y.2 x.2,cross_s v x.2]
  linear_combination double (cross x.2 v * B y.1 j) + double (cross y.2 v * B x.1 j)

theorem undo (a : B.IsAlt) (j : V) (v : M) : Function.Involutive (write B j v) := by
  rintro ⟨x,m⟩
  simp only [write,cross_mul,cross_diag,map_add,map_smul,LinearMap.add_apply,
    LinearMap.smul_apply,smul_eq_mul,a.self_eq_zero,mul_zero,add_zero,add_assoc,double]

theorem triangle (a : B.IsAlt) (j : V) (v w : M) (z : V × M) :
    write B j (v+w) (write B j w (write B j v z)) =
    (z.1 + (B z.1 j * cross v w) • j,z.2) := by
  simp only [write,map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,
    smul_eq_mul,a.self_eq_zero,mul_zero,add_zero,cross_mul,cross_add,cross_diag,
    cross_s w v]
  apply Prod.ext
  · simp only [← add_assoc,add_assoc z.1,← add_smul]
    congr 2
    linear_combination double (cross z.2 v) + double (cross z.2 w) +
      double (B z.1 j * cross v w)
  · simp only [smul_add,add_assoc z.2, double,add_zero]

theorem trace (a : B.IsAlt) (j : V) (z : V × M) :
    write B j (D+E) (write B j E (write B j D z)) = (turn B j z.1,z.2) := by
  rw [triangle a,show cross D E = 1 by decide +kernel,mul_one,turn]

theorem facing (B : LinearMap.BilinForm F V) (j : V) (v : M) (z : V × M) :
    localOp rotate (write B j v (localOp (rotate ∘ rotate) z)) =
    write B j (rotate v) z := by
  have c : ∀ m u : M, cross (rotate (rotate m)) u = cross m (rotate u) := by
    decide +kernel
  have s : ∀ m u : M, ∀ b : F,
      rotate (rotate (rotate m) + b • u) = m + b • rotate u := by decide +kernel
  simp only [localOp, Function.comp_apply,write,c,s]

/-- An isometry that fixes every blank-register input acts only on the register. -/
theorem residual (nd : B.Nondegenerate) (f : V × M → V × M)
    (add : ∀ x y, f (x+y) = f x + f y)
    (iso : ∀ x y, joint B (f x) (f y) = joint B x y)
    (blank : ∀ x, f (x,0) = (x,0)) :
    ∃ r : M → M, (∀ m n, cross (r m) (r n) = cross m n) ∧ f = localOp r := by
  have z (m : M) : (f (0,m)).1 = 0 := by
    apply nd.1
    intro t
    have h := iso (0,m) (t,0)
    rw [blank] at h
    simpa [joint,cross] using h
  refine ⟨fun m => (f (0,m)).2,?_,?_⟩
  · intro m n
    simpa [joint,z] using iso (0,m) (0,n)
  · funext ⟨x,m⟩
    have h := add (x,0) (0,m)
    simpa [localOp,blank,Prod.mk_add_mk,z,Prod.ext_iff] using h

/-- Calibration uses only a register operation, for an otherwise unknown writer. -/
theorem calibrated (a : B.IsAlt) (nd : B.Nondegenerate) (j : V)
    (g : V × M →ₗ[F] V × M)
    (iso : ∀ x y, joint B (g x) (g y) = joint B x y)
    (spec : ∀ x, g (x,0) = (x,B x j • D)) :
    ∃ r : M → M, (∀ m n, cross (r m) (r n) = cross m n) ∧
      ∀ z, g z = write B j D (localOp r z) := by
  let f := fun z => write B j D (g z)
  have add (x y : V × M) : f (x+y) = f x + f y := by
    simp only [f,map_add,write,Prod.fst_add,Prod.snd_add,LinearMap.add_apply,add_smul]
    rw [cross_s _ D,cross_add,cross_s D _,cross_s D _,add_smul]
    apply Prod.ext <;> simp only [Prod.fst_add,Prod.snd_add] <;> abel
  have blank (x : V) : f (x,0) = (x,0) := by
    have w : write B j D (x,0) = (x,B x j • D) := by simp [write,cross_z]
    unfold f
    rw [spec,← w,undo a j D (x,0)]
  obtain ⟨r,hr,hf⟩ := residual nd f add (fun x y => (preserved a j D _ _).trans (iso x y)) blank
  refine ⟨r,hr,fun z => ?_⟩
  rw [← hf]
  exact (undo a j D (g z)).symm

theorem meter_inverse (r : M → M) (h : ∀ m n, cross (r m) (r n) = cross m n) :
    ∃ s : M → M, (∀ m n, cross (s m) (s n) = cross m n) ∧ ∀ m, r (s m) = m := by
  have inj : Function.Injective r := by
    intro m n eq
    have test (u : M) : cross m u = cross n u := by rw [← h,eq,h]
    exact Prod.ext (by simpa [cross,E] using test E) (by simpa [cross,D] using test D)
  choose s hs using Finite.surjective_of_injective inj
  exact ⟨s,fun m n => by rw [← h,hs,hs],hs⟩

/-- A specification only on blank inputs forces the hidden action in any
menu closed under serial composition and register-only isometries. -/
theorem forces (a : B.IsAlt) (nd : B.Nondegenerate) (j : V)
    (ok : (V × M → V × M) → Prop)
    (serial : ∀ {f g}, ok f → ok g → ok (f ∘ g))
    (meter : ∀ r, (∀ m n, cross (r m) (r n) = cross m n) → ok (localOp r))
    (g : V × M →ₗ[F] V × M) (haveG : ok g)
    (iso : ∀ x y, joint B (g x) (g y) = joint B x y)
    (spec : ∀ x, g (x,0) = (x,B x j • D)) :
    ok (fun z => (turn B j z.1,z.2)) := by
  obtain ⟨r,hr,eq⟩ := calibrated a nd j g iso spec
  obtain ⟨s,hs,can⟩ := meter_inverse r hr
  have first : ok (write B j D) := by
    have key : (⇑g ∘ localOp s) = write B j D := by
      funext ⟨x,m⟩
      rw [Function.comp_apply,eq]
      simp only [localOp,can]
    rw [← key]
    exact serial haveG (meter s hs)
  have rot := meter rotate (by decide +kernel)
  have next (v : M) (av : ok (write B j v)) : ok (write B j (rotate v)) := by
    rw [show write B j (rotate v) = localOp rotate ∘ (write B j v ∘
        (localOp rotate ∘ localOp rotate)) from funext (fun z => (facing B j v z).symm)]
    exact serial rot (serial av (serial rot rot))
  have second := next D first
  rw [show rotate D = E by decide +kernel] at second
  have third := next E second
  rw [show rotate E = D+E by decide +kernel] at third
  rw [show (fun z : V × M => (turn B j z.1,z.2)) =
    write B j (D+E) ∘ (write B j E ∘ write B j D) from funext (fun z => (trace a j z).symm)]
  exact serial third (serial second first)

/-- If the result can move within the hidden line, there are just two lifts. -/
theorem two_lifts (a : B.IsAlt) (j t : V) (positive : B t j = 1)
    (b : V → F) (f : V → V × M)
    (out : ∀ x, f x = (x + b x • j,B x j • D))
    (same : ∀ x y, joint B (f x) (f y) = B x y) :
    ∀ x, b x = b t * B x j := by
  intro x
  have h := same x t
  rw [out,out] at h
  simp only [joint,map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,
    smul_eq_mul,a.self_eq_zero,symm a j t,positive,mul_one,mul_zero,add_zero,
    cross,D,Prod.smul_fst,Prod.smul_snd] at h
  have u : b x + b t * B x j = 0 := add_left_cancel (by
    show B x t + (b x + b t * B x j) = B x t + 0
    simpa [add_assoc] using h)
  exact sum_zero.mp u

#print axioms preserved
#print axioms undo
#print axioms trace
#print axioms calibrated
#print axioms forces
#print axioms two_lifts
end Writer
