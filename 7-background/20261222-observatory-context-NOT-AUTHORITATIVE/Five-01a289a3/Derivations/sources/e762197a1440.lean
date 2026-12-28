import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.Algebra.Field.ZMod
import ObeliskV6.Analysis.Propagation.Transvection
import Collective

/-!
# Symplectic population and edge radical

Main statements:
* Twisted.symplecticPopulation constructs a model from the given alternating form.
* Twisted.Model.orthogonalParity proves mod-two rank additivity on the completed space.
* Twisted.Model.anyFlat and populationUnique give the two products and rigidity.
* EdgeCollapse.edgePopulationRadicalCollapse and edgeKernel characterize collapse.

The four imports come from the read-only v7 and Collective caches.
No local intermediate theorem module is imported.
-/
set_option autoImplicit false

/-! ## Rank change under an anisotropic transvection -/

namespace SP
open Module LinearMap
local notation "𝔽" => ZMod 2
variable {E : Type} [AddCommGroup E] [Module 𝔽 E] [FiniteDimensional 𝔽 E]

noncomputable def displacement (g : E ≃ₗ[𝔽] E) : ℕ :=
  finrank 𝔽 (g.toLinearMap - LinearMap.id).range

theorem rank_step (a b : E →ₗ[𝔽] E) (v : E)
    (e : ∀ x, ∃ t : 𝔽, b x = a x + t • v)
    (n : v ∉ a.range) (p : v ∈ b.range) :
    finrank 𝔽 b.range = finrank 𝔽 a.range + 1 := by
  have l : a.range < b.range := by
    refine lt_of_le_not_ge ?_ (fun g => n (g p))
    rintro _ ⟨x,rfl⟩
    obtain ⟨t,w⟩ := e x
    have m : b x ∈ b.range := LinearMap.mem_range_self _ _
    rw [w] at m
    exact (b.range.add_mem_iff_left (b.range.smul_mem t p)).mp m
  have u : b.range ≤ a.range ⊔ (𝔽 ∙ v) := by
    rintro _ ⟨x,rfl⟩
    obtain ⟨t,w⟩ := e x
    exact Submodule.mem_sup.mpr ⟨a x,⟨x,rfl⟩,t • v,
      Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _),w.symm⟩
  have hh := Submodule.finrank_sup_add_finrank_inf_eq a.range (𝔽 ∙ v)
  have vn : v ≠ 0 := fun h => n (h.symm ▸ a.range.zero_mem)
  rw [finrank_span_singleton vn] at hh
  have := Submodule.finrank_lt_finrank_of_lt l
  have := Submodule.finrank_mono u
  omega

theorem displacement_flip (B : E →ₗ[𝔽] E →ₗ[𝔽] 𝔽) (Q : E → 𝔽)
    (alt : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x)
    (polar : ∀ x y, Q (x+y) = Q x + Q y + B x y)
    (nd : ∀ x, (∀ y, B x y = 0) → x = 0)
    (g h : E ≃ₗ[𝔽] E) (iso : ∀ x, Q (g x) = Q x)
    (v : E) (axis : Q v = 1) (step : ∀ x, h x = g x + B (g x) v • v) :
    displacement h % 2 ≠ displacement g % 2 := by
  let a := g.toLinearMap - LinearMap.id
  let b := h.toLinearMap - LinearMap.id
  have bin : ∀ x : 𝔽, x = 0 ∨ x = 1 := by decide +kernel
  have ndB : BilinForm.Nondegenerate B := by
    exact ⟨nd, fun x hx => nd x (fun y => (sym _ _).trans (hx y))⟩
  have ortho : a.range = BilinForm.orthogonal B a.ker := by
    apply Submodule.eq_of_le_of_finrank_le
    · rintro _ ⟨x, rfl⟩
      apply BilinForm.mem_orthogonal_iff.mpr
      intro y hy
      have f : g y = y := sub_eq_zero.mp (LinearMap.mem_ker.mp hy)
      change B y (g x - x) = 0
      have q := iso (y + x)
      rw [map_add, f, polar, polar, iso] at q
      rw [map_sub,add_left_cancel q, sub_self]
    rw [BilinForm.finrank_orthogonal ndB]
    have := a.finrank_range_add_finrank_ker
    omega
  have diff (x : E) : b x = a x + B (g x) v • v := by
    change h x - x = g x - x + _
    rw [step,add_sub_right_comm]
  change finrank 𝔽 b.range % 2 ≠ finrank 𝔽 a.range % 2
  by_cases p : v ∈ a.range
  · have n : v ∉ b.range := by
      rintro ⟨x,hx⟩
      change h x - x = v at hx
      rw [step] at hx
      rcases bin (B (g x) v) with f|f
      · rw [f,zero_smul,add_zero] at hx
        have e := sub_eq_iff_eq_add'.mp hx
        have t := iso x
        rw [e,polar,axis] at t
        rw [e,map_add,LinearMap.add_apply,alt,add_zero] at f
        rw [f,add_zero] at t
        exact one_ne_zero (add_eq_left.mp t)
      · rw [f,one_smul,add_sub_right_comm] at hx
        have z : g x - x = 0 := add_eq_right.mp hx
        have m : x ∈ a.ker := LinearMap.mem_ker.mpr z
        rw [ortho] at p
        rw [sub_eq_zero.mp z, BilinForm.mem_orthogonal_iff.mp p x m] at f
        exact zero_ne_one f
    have e (x : E) : ∃ t : 𝔽, a x = b x + t • v := by
      exact ⟨-B (g x) v, by rw [diff, neg_smul, add_neg_cancel_right]⟩
    have := rank_step b a v e n p
    omega
  · have m : v ∈ b.range := by
      by_contra n
      apply p
      rw [ortho]
      apply BilinForm.mem_orthogonal_iff.mpr
      intro x hx
      have f : g x = x := sub_eq_zero.mp (LinearMap.mem_ker.mp hx)
      rcases bin (B x v) with e|e
      · exact e
      apply False.elim
      apply n
      exact ⟨x, by rw [diff,LinearMap.mem_ker.mp hx,f,e,one_smul,zero_add]⟩
    have := rank_step a b v (fun x => ⟨_,diff x⟩) p m
    omega
end SP

/-! ## Existence of an isotropic three-space -/

namespace SP
open Module LinearMap
local notation "𝔽" => ZMod 2
variable {V : Type} [AddCommGroup V] [Module 𝔽 V] [FiniteDimensional 𝔽 V]

/-- A subspace of dimension at most two in dimension at least six has
a perpendicular vector outside it, even without nondegeneracy. -/
theorem escape (B : LinearMap.BilinForm 𝔽 V) (dim : 6 ≤ finrank 𝔽 V)
    (W : Submodule 𝔽 V) (bound : finrank 𝔽 W ≤ 2) :
    ∃ x, x ∈ B.orthogonal W ∧ x ∉ W := by
  apply Set.not_subset.mp
  intro sub
  have h := Submodule.finrank_mono (show B.orthogonal W ≤ W from sub)
  have := BilinForm.finrank_add_finrank_orthogonal' (B := B) W
  omega

theorem triple (B : LinearMap.BilinForm 𝔽 V) (_alt : B.IsAlt) (dim : 6 ≤ finrank 𝔽 V) :
    ∃ a b c : V, B a b = 0 ∧ B a c = 0 ∧ B b c = 0 ∧
      a ≠ 0 ∧ b ≠ 0 ∧ a+b ≠ 0 ∧ c ≠ 0 ∧ a+c ≠ 0 ∧ b+c ≠ 0 ∧ a+b+c ≠ 0 := by
  obtain ⟨a,_,ha⟩ := escape B dim ⊥ (by rw [finrank_bot]; decide)
  have na : a ≠ 0 := fun h => ha (by rw [h]; exact Submodule.zero_mem _)
  obtain ⟨b,hb,nb⟩ := escape B dim (𝔽 ∙ a) (by rw [finrank_span_singleton na]; decide)
  have nb' : b ≠ 0 := fun h => nb (by rw [h]; exact Submodule.zero_mem _)
  have ma := Submodule.mem_span_singleton_self (R := 𝔽) a
  let W := (𝔽 ∙ a) ⊔ (𝔽 ∙ b)
  have size : finrank 𝔽 W ≤ 2 := by
    have eqn := Submodule.finrank_sup_add_finrank_inf_eq (𝔽 ∙ a) (𝔽 ∙ b)
    rw [finrank_span_singleton na, finrank_span_singleton nb'] at eqn
    unfold W
    omega
  obtain ⟨c,hc,nc⟩ := escape B dim W size
  have wa : a ∈ W := Submodule.mem_sup_left ma
  have wb : b ∈ W := Submodule.mem_sup_right (Submodule.mem_span_singleton_self _)
  have away (x : V) (m : x ∈ W) : x+c ≠ 0 := by
    intro e
    apply nc
    rw [eq_neg_of_add_eq_zero_right e]
    exact W.neg_mem m
  have ab : a+b ≠ 0 := by
    intro e
    apply nb
    rw [eq_neg_of_add_eq_zero_right e]
    exact Submodule.neg_mem _ ma
  have bc := BilinForm.mem_orthogonal_iff.mp hc b wb
  have ac := BilinForm.mem_orthogonal_iff.mp hc a wa
  have ab0 := BilinForm.mem_orthogonal_iff.mp hb a ma
  have nc' : c ≠ 0 := fun h => nc (by rw [h]; exact W.zero_mem)
  exact ⟨a,b,c,ab0,ac,bc,na,nb',ab,nc',away _ wa,away _ wb,away _ (W.add_mem wa wb)⟩
end SP

/-! ## Generation of the symplectic group -/

/-! Every binary symplectic automorphism is generated by turns.
The induction measure counts moved points. If all displacements are silent,
one preliminary turn makes a displacement positive without losing fixed points. -/
noncomputable section
namespace SP
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V]
  (B : V →ₗ[F] V →ₗ[F] F)
  (alt : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x)
  (nd : ∀ x, (∀ y, B x y = 0) → x = 0)

def axisTurn (alt : ∀ x, B x x = 0) (v : V) : V ≃ₗ[F] V where
  toFun := turn B v
  invFun := turn B v
  left_inv := involutive (B := B) alt v
  right_inv := involutive (B := B) alt v
  map_add' x y := by
    simp only [turn,map_add,LinearMap.add_apply,add_smul]
    ac_rfl
  map_smul' a x := by
    simp only [turn,map_smul,LinearMap.smul_apply,smul_eq_mul,smul_add,mul_smul,RingHom.id_apply]

include alt in
theorem axisTurn_formula (v x : V) : axisTurn B alt v x = x + B x v • v := rfl

include alt in
theorem axisTurn_mul (v : V) (f : V ≃ₗ[F] V) :
    axisTurn B alt v * (axisTurn B alt v * f) = f := by
  ext x
  exact involutive (B := B) alt v (f x)

include alt in
theorem axisTurn_isometry (v : V) (f : V ≃ₗ[F] V)
    (iso : ∀ x y, B (f x) (f y) = B x y) :
    ∀ x y, B ((axisTurn B alt v * f) x) ((axisTurn B alt v * f) y) = B x y :=
  fun x y => (isometry (B := B) alt v (f x) (f y)).trans (iso x y)

include alt in
theorem keepFixed (x : V) (f : V ≃ₗ[F] V)
    (iso : ∀ x y, B (f x) (f y) = B x y) (u : V) (hu : f u = u) :
    (axisTurn B alt (f x+x) * f) u = u := by
  rw [mul_apply_eq_comp,axisTurn_formula,map_add,iso,hu,double,zero_smul,add_zero]

include alt sym nd in
theorem createPositive (f : V ≃ₗ[F] V) (iso : ∀ x y, B (f x) (f y) = B x y)
    (x : V) (hx : f x ≠ x) (silent : ∀ y, B (f y) y = 0) :
    ∃ y, f y + y ≠ 0 ∧ B ((axisTurn B alt (f y + y) * f) x) x = 1 := by
  have hitSome : ∃ y, B (f x+x) y = 1 := by
    by_contra h
    exact hx (sum_zero.mp (nd _ (fun y => (binary _).resolve_right (fun e => h ⟨y,e⟩))))
  obtain ⟨y,hy⟩ := hitSome
  have cross := silent (x+y)
  simp only [map_add,LinearMap.add_apply,silent,zero_add,add_zero] at cross
  have eq : B (f x) y = B (f y) x := (sum_zero.mp cross).symm
  rw [map_add,LinearMap.add_apply] at hy
  have left : B (f x) (f y + y) = 1 := by rw [map_add,iso,add_comm,hy]
  have right : B (f y + y) x = 1 := by
    rw [map_add,LinearMap.add_apply,← eq,sym y x,hy]
  refine ⟨y,?_,?_⟩
  · intro e
    rw [e,map_zero] at left
    exact zero_ne_one left
  rw [mul_apply_eq_comp,axisTurn_formula,left,one_smul,map_add,LinearMap.add_apply,
    silent,right,zero_add]

def movedSet (f : V ≃ₗ[F] V) : Set V := {x | f x ≠ x}

include alt sym nd in
theorem genSp [FiniteDimensional F V]
    (P : (V ≃ₗ[F] V) → Prop) (base : P 1)
    (step : ∀ (f t : V ≃ₗ[F] V) (v : V), v ≠ 0 →
      (∀ x, t x = x + B x v • v) → P f → P (t*f))
    (g : V ≃ₗ[F] V) (iso : ∀ x y, B (g x) (g y) = B x y) : P g := by
  classical
  let : Finite V := Module.finite_of_finite F
  have undo (f : V ≃ₗ[F] V) (v : V) (nz : v ≠ 0)
      (p : P (axisTurn B alt v * f)) : P f := by
    have q := step _ _ _ nz (axisTurn_formula B alt v) p
    rwa [axisTurn_mul] at q
  induction hn : (movedSet g).ncard using Nat.strong_induction_on generalizing g with
  | ind n ih =>
    have reduce (f : V ≃ₗ[F] V) (hf : ∀ x y, B (f x) (f y) = B x y)
        (sub : movedSet f ⊆ movedSet g) (x : V) (hx : B (f x) x = 1) : P f := by
      have neq : f x ≠ x := by
        intro e
        rw [e,alt] at hx
        exact zero_ne_one hx
      apply undo f (f x+x) (fun e => neq (sum_zero.mp e))
      have lt : movedSet (axisTurn B alt (f x+x)*f) ⊂ movedSet g := by
        apply (Set.ssubset_iff_of_subset (s := movedSet (axisTurn B alt (f x+x)*f)) (fun u hu =>
          sub (show f u ≠ u from fun e => hu (keepFixed B alt x f hf u e)))).mpr
        refine ⟨x,sub neq,fun h => h ?_⟩
        rw [mul_apply_eq_comp,axisTurn_formula,map_add,alt,hx,zero_add,one_smul,
          ← add_assoc,double,zero_add]
      exact ih _ (hn ▸ Set.ncard_lt_ncard lt) _ (axisTurn_isometry B alt _ f hf) rfl
    by_cases pos : ∃ x, B (g x) x = 1
    · obtain ⟨x,hx⟩ := pos
      exact reduce g iso (Set.Subset.refl _) x hx
    by_cases m : ∃ x, g x ≠ x
    · obtain ⟨x,hx⟩ := m
      obtain ⟨y,ny,h⟩ := createPositive B alt sym nd g iso x hx
        (fun y => (binary _).resolve_right (fun e => pos ⟨y,e⟩))
      exact undo g _ ny (reduce _ (axisTurn_isometry B alt _ g iso)
        (fun u hu e => hu (keepFixed B alt y g iso u e)) x h)
    have idg : g = 1 := by
      ext x
      exact Classical.byContradiction (fun h => m ⟨x,h⟩)
    rwa [idg]
end SP

end

/-! ## The population in a quadratic extension -/

noncomputable section
namespace Twisted
open Otherness.Return Module
abbrev Aut (X : Type) [AddCommGroup X] [Module F X] := X ≃ₗ[F] X
abbrev Form (X : Type) [AddCommGroup X] [Module F X] := LinearMap.BilinForm F X
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]

def T {B : Form V} (a : B.IsAlt) (v : V) : Aut V :=
  LinearEquiv.ofInvolutive
    (LinearMap.id + (LinearMap.toSpanSingleton F V v).comp (B.flip v)) (involutive a v)

theorem T_apply {B : Form V} (a : B.IsAlt) (v x : V) :
    T a v x = x + B x v • v := rfl

theorem T_iso {B : Form V} (a : B.IsAlt) (v x y : V) :
    B (T a v x) (T a v y) = B x y := isometry a v x y

theorem T_sq {B : Form V} (a : B.IsAlt) (v : V) : T a v * T a v = 1 :=
  LinearEquiv.ext (involutive a v)

theorem intertwine {B : Form V} (a : B.IsAlt) (g : Aut V)
    (iso : ∀ x y, B (g x) (g y) = B x y) (x : V) :
    g * T a x = T a (g x) * g := by
  apply LinearEquiv.ext
  intro y
  change g (T a x y) = T a (g x) (g y)
  rw [T_apply,T_apply,map_add,map_smul,iso]

/-- Arbitrary symplectic space V in a one-hyperbolic-plane enlargement E.
The choice of coordinates is used to prove existence, not in the generator law. -/
structure Model (V E : Type) [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E] where
  B : Form V
  Ω : Form E
  alt : B.IsAlt
  altE : Ω.IsAlt
  nd : ∀ x, (∀ y, B x y = 0) → x = 0
  j : V →ₗ[F] E
  r : E
  e : E
  jr : ∀ x, Ω (j x) r = 0
  je : ∀ x, Ω (j x) e = 0
  er : Ω e r = 1
  jj : ∀ x y, Ω (j x) (j y) = B x y
  span : ∀ z, ∃ (x : V) (s t : F), z = j x + s • r + t • e
  Q : E → F
  polar : ∀ x y, Q (x+y) = Q x + Q y + Ω x y
  qr : Q r = 1

namespace Model
variable (D : Model V E)
theorem rn : D.r ≠ 0 := by
  intro h
  have k := D.er
  rw [h,map_zero] at k
  exact zero_ne_one k
theorem ndE (z : E) (h : ∀ y, D.Ω z y = 0) : z = 0 := by
  obtain ⟨x,s,t,rfl⟩ := D.span z
  have u := h D.r
  have v := h D.e
  simp only [map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,smul_eq_mul,
    D.jr,D.je,D.er,symm D.altE D.r D.e,D.altE.self_eq_zero,mul_zero,mul_one,
    zero_add,add_zero] at u v
  subst s t
  simp only [zero_smul,add_zero] at h ⊢
  rw [D.nd x (fun y => (D.jj x y).symm.trans (h _)),map_zero]

def sec (x : V) := D.j x + (1 + D.Q (D.j x)) • D.r
def Z := T D.altE D.r
def raw (x : V) := T D.altE (D.sec x)
def L (x : V) := D.raw x * D.Z
def base (x : V) := T D.alt x
theorem qzero : D.Q 0 = 0 := by
  have h := D.polar 0 0
  simp only [map_zero,add_zero] at h
  exact add_eq_left.mp h.symm
theorem sec_zero : D.sec 0 = D.r := by simp [sec,D.qzero]
theorem sec_r (x : V) : D.Ω (D.sec x) D.r = 0 := by
  simp [sec,LinearMap.add_apply,LinearMap.smul_apply,D.jr,D.altE.self_eq_zero]
theorem sec_pair (x y : V) : D.Ω (D.sec x) (D.sec y) = D.B x y := by
  conv => rhs; rw [← D.jj x y]
  unfold sec
  simp [LinearMap.add_apply,LinearMap.smul_apply,D.jr,D.altE.self_eq_zero,symm D.altE D.r (D.j y)]
theorem qsec (x : V) : D.Q (D.sec x) = 1 := by
  unfold sec
  rcases binary (D.Q (D.j x)) with h|h <;>
    simp [h,D.polar,D.qr,D.jr,show (1:F)+1=0 by decide]
theorem sec_add (x y : V) : D.sec (x+y) = D.sec x + D.sec y + (1+D.B x y) • D.r := by
  unfold sec
  rw [map_add,D.polar,D.jj,add_add_add_comm (D.j x) _ (D.j y), add_assoc (D.j x + D.j y),
    ← add_smul,← add_smul]
  congr 2
  exact (by decide +kernel : ∀ a b c : F, 1+(a+b+c) = (1+a+(1+b))+(1+c)) _ _ _
theorem sec_turn (x y : V) : D.raw x (D.sec y) = D.sec (D.base x y) := by
  unfold raw base
  rw [T_apply,T_apply,D.sec_pair]
  rcases binary (D.B y x) with h|h
  · simp [h]
  · simp [h,D.sec_add,show (1:F)+1=0 by decide]
theorem Z_sec (x : V) : D.Z (D.sec x) = D.sec x := miss (D.sec_r x)
theorem Z_ne : D.Z ≠ 1 := by
  intro h
  have k : D.Z D.e = D.e := by rw [h]; rfl
  rw [show D.Z D.e = D.e + D.r from hit D.er] at k
  exact D.rn (add_eq_left.mp k)
theorem Z_sq : D.Z * D.Z = 1 := T_sq _ _
theorem raw_r (x : V) : D.raw x D.r = D.r :=
  miss ((symm D.altE _ _).trans (D.sec_r x))
theorem raw_comm (x : V) : D.raw x * D.Z = D.Z * D.raw x := by
  have h := intertwine D.altE (D.raw x) (T_iso _ _) D.r
  rw [D.raw_r] at h
  exact h
theorem Qturn (v : E) (hv : D.Q v = 1) (x : E) :
    D.Q (T D.altE v x) = D.Q x := by
  rw [T_apply]
  rcases binary (D.Ω x v) with h|h
  · simp [h]
  · simp [h,D.polar,hv,add_assoc,show (1:F)+1=0 by decide]
end Model
end Twisted

end

/-! ## Construction from any binary symplectic form -/

noncomputable section
namespace Twisted
open Otherness.Return Module
variable {V : Type} [AddCommGroup V] [Module F V]

/-- The triangular half of a polar matrix only witnesses existence. -/
theorem refinement_exists [FiniteDimensional F V] (B : Form V) (alt : B.IsAlt) :
    ∃ q : V → F, ∀ x y, q (x+y) = q x + q y + B x y := by
  let b := finBasis F V
  let C : Form V := b.constr F fun i =>
    b.constr F fun j => if i < j then B (b i) (b j) else 0
  have pol : C + LinearMap.flip C = B := by
    apply b.ext
    intro i
    apply b.ext
    intro j
    simp only [C, LinearMap.add_apply, LinearMap.flip_apply, Basis.constr_basis]
    rcases lt_trichotomy i j with h|h|h
    · simp [h,not_lt_of_ge h.le]
    · subst j; simp [alt.self_eq_zero]
    · simp [h,not_lt_of_ge h.le,symm alt (b j) (b i)]
  refine ⟨fun x => C x x,?_⟩
  intro x y
  rw [← pol]
  simp only [map_add,LinearMap.add_apply,LinearMap.flip_apply]
  exact (by decide +kernel : ∀ a b c d : F, a+b+(c+d) = a+d+(c+b)) _ _ _ _

def planeForm (B : Form V) : Form (V × F × F) :=
  LinearMap.mk₂ F (fun x y => B x.1 y.1 + x.2.1*y.2.2 + x.2.2*y.2.1)
    (by intros; simp only [Prod.fst_add,Prod.snd_add,map_add,LinearMap.add_apply,add_mul]; ac_rfl)
    (by intros; simp only [Prod.smul_fst,Prod.smul_snd,map_smul,LinearMap.smul_apply,smul_eq_mul,mul_add]; ac_rfl)
    (by intros; simp only [Prod.fst_add,Prod.snd_add,map_add,mul_add]; ac_rfl)
    (by intros; simp only [Prod.smul_fst,Prod.smul_snd,map_smul,smul_eq_mul,mul_add]; ac_rfl)

def planeModel (B : Form V) (a : B.IsAlt)
    (nd : ∀ x, (∀ y, B x y = 0) → x = 0) (q : V → F)
    (pol : ∀ x y, q (x+y) = q x + q y + B x y) : Model V (V × F × F) where
  B := B
  Ω := planeForm B
  alt := a
  altE := by
    intro x
    change B x.1 x.1 + x.2.1*x.2.2 + x.2.2*x.2.1 = 0
    rw [a.self_eq_zero,zero_add,mul_comm,double]
  nd := nd
  j := LinearMap.inl F V (F × F)
  r := (0,1,0)
  e := (0,0,1)
  jr := by
    intro x
    change B x 0 + 0*0 + 0*1 = 0
    simp
  je := by
    intro x
    change B x 0 + 0*1 + 0*0 = 0
    simp
  er := by
    change B 0 0 + 0*0 + 1*1 = 1
    simp
  jj := by
    intro x y
    change B x y + 0*0 + 0*0 = B x y
    simp
  span := by
    rintro ⟨x,s,t⟩
    refine ⟨x,s,t,?_⟩
    change (x,s,t) = (x,(0:F),(0:F)) + s • ((0:V),(1:F),(0:F)) + t • ((0:V),(0:F),(1:F))
    simp [Prod.mk_add_mk,Prod.smul_mk,smul_eq_mul]
  Q := fun x => q x.1 + x.2.1 + x.2.1*x.2.2
  polar := by
    intro x y
    change q (x.1+y.1) + (x.2.1+y.2.1) + (x.2.1+y.2.1)*(x.2.2+y.2.2) =
      q x.1 + x.2.1 + x.2.1*x.2.2 + (q y.1 + y.2.1 + y.2.1*y.2.2) +
      (B x.1 y.1 + x.2.1*y.2.2 + x.2.2*y.2.1)
    simp only [pol, add_mul, mul_add]
    ac_rfl
  qr := by
    change q 0 + 1 + 1*0 = 1
    have h := pol 0 0
    simp only [map_zero,add_zero] at h
    simp [add_eq_left.mp h.symm]

theorem plane_exists [FiniteDimensional F V] (B : Form V) (a : B.IsAlt)
    (nd : ∀ x, (∀ y, B x y = 0) → x = 0) :
    ∃ D : Model V (V × F × F), D.B = B := by
  obtain ⟨q,p⟩ := refinement_exists B a
  exact ⟨planeModel B a nd q p, rfl⟩

end Twisted

end

/-! ## Alignment of anisotropic vectors -/

namespace Twisted.Model
open Otherness.Return Module
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E) [FiniteDimensional F V]

theorem large_kernel (dim : 6 ≤ finrank F V) (l : V →ₗ[F] F) :
    ¬ ∀ x ∈ l.ker, ∀ y ∈ l.ker, D.B x y = 0 := by
  intro trivial
  have le : l.ker ≤ D.B.orthogonal l.ker :=
    fun y hy => LinearMap.BilinForm.mem_orthogonal_iff.mpr fun x hx => trivial x hx y hy
  have nd : D.B.Nondegenerate :=
    ⟨D.nd,fun x h => D.nd x fun y => (symm D.alt _ _).trans (h y)⟩
  have bound := Submodule.finrank_mono le
  rw [LinearMap.BilinForm.finrank_orthogonal nd] at bound
  have up := Submodule.finrank_le l.range
  rw [finrank_self] at up
  have := l.finrank_range_add_finrank_ker
  omega

theorem alignPartner (dim : 6 ≤ finrank F V) (v : E) (hv : D.Q v = 1)
    (orth : D.Ω v D.r = 0) :
    ∃ w, D.Q w = 1 ∧ D.Ω v w = 1 ∧ D.Ω w D.r = 1 := by
  let l := (D.Ω v).comp D.j
  have first : ∃ w, D.Ω v w = 1 ∧ D.Ω w D.r = 1 := by
    rcases binary (D.Ω v D.e) with h|h
    · have p : ∃ x, l x = 1 := by
        by_contra no
        have z : v = 0 := by
          apply D.ndE
          intro y
          obtain ⟨x,s,t,rfl⟩ := D.span y
          have lx : D.Ω v (D.j x) = 0 :=
            (binary (l x)).resolve_right fun k => no ⟨x,k⟩
          simp [map_add,map_smul,h,orth,lx]
        rw [z,D.qzero] at hv
        exact zero_ne_one hv
      obtain ⟨x,hx⟩ := p
      refine ⟨D.e+D.j x,?_,?_⟩
      · rw [map_add,h,zero_add]
        exact hx
      · rw [map_add,LinearMap.add_apply,D.jr,D.er,add_zero]
    · exact ⟨D.e,h,D.er⟩
  obtain ⟨w,a,b⟩ := first
  by_contra nope
  have silent (x : V) (hx : x ∈ l.ker) : D.Q (w + D.j x) = 0 := by
    apply (binary _).resolve_right
    intro q
    apply nope
    refine ⟨_,q,?_,?_⟩
    · have k : D.Ω v (D.j x) = 0 := LinearMap.mem_ker.mp hx
      rw [map_add,a,k,add_zero]
    · rw [map_add,LinearMap.add_apply,b,D.jr,add_zero]
  have qw := silent 0 l.ker.zero_mem
  rw [map_zero,add_zero] at qw
  have lin (x : V) (hx : x ∈ l.ker) : D.Q (D.j x) = D.Ω w (D.j x) := by
    have s := silent x hx
    rw [D.polar,qw,zero_add] at s
    exact sum_zero.mp s
  apply D.large_kernel dim l
  intro x hx y hy
  have h := lin (x+y) (l.ker.add_mem hx hy)
  rw [map_add,D.polar,lin _ hx,lin _ hy,D.jj,map_add] at h
  exact add_eq_left.mp h

omit [FiniteDimensional F V] in
theorem move_hit (x y : E) (qx : D.Q x = 1) (qy : D.Q y = 1) (p : D.Ω x y = 1) :
    D.Q (x+y) = 1 ∧ T D.altE (x+y) x = y := by
  constructor
  · rw [D.polar,qx,qy,p,double,zero_add]
  · rw [T_apply,map_add,D.altE.self_eq_zero,p,zero_add,one_smul,← add_assoc,double,zero_add]

theorem align (dim : 6 ≤ finrank F V) (v : E) (hv : D.Q v = 1) :
    ∃ x y : E, D.Q x = 1 ∧ D.Q y = 1 ∧ T D.altE x (T D.altE y v) = D.r := by
  rcases binary (D.Ω v D.r) with h|h
  · obtain ⟨w,q,p,k⟩ := D.alignPartner dim v hv h
    obtain ⟨h₁,h₂⟩ := D.move_hit v w hv q p
    obtain ⟨h₃,h₄⟩ := D.move_hit w D.r q D.qr k
    exact ⟨_,_,h₃,h₁,by rw [h₂,h₄]⟩
  · obtain ⟨h₁,h₂⟩ := D.move_hit v D.r hv D.qr h
    exact ⟨_,_,D.qr,h₁,by rw [h₂,T_apply,D.altE.self_eq_zero,zero_smul,add_zero]⟩

end Twisted.Model

/-! ## The seven commuting turns -/

noncomputable section
namespace Twisted.Model
open Otherness.Return
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
  (D : Model V E)

theorem flattenSeven (p q s t : F) (a b c r : E) :
    p • a + q • b + (p+q+t) • (a+b+r) + s • c + (p+s+t) • (a+c+r) +
      (q+s+t) • (b+c+r) + (p+q+s) • (a+b+c) = t • r := by
  let u := p+q+t
  let v := p+s+t
  let w := q+s+t
  let z := p+q+s
  have arith : p+u+v+z=0 ∧ q+u+w+z=0 ∧ s+v+w+z=0 ∧ u+v+w=t := by
    exact (by decide +kernel : ∀ p q s t : F,
      p+(p+q+t)+(p+s+t)+(p+q+s)=0 ∧ q+(p+q+t)+(q+s+t)+(p+q+s)=0 ∧
      s+(p+s+t)+(q+s+t)+(p+q+s)=0 ∧ (p+q+t)+(p+s+t)+(q+s+t)=t) p q s t
  obtain ⟨ha,hb,hc,hr⟩ := arith
  calc
    _ = (p • a + u • a + v • a + z • a) + (q • b + u • b + w • b + z • b) +
        (s • c + v • c + w • c + z • c) + (u • r + v • r + w • r) := by
      dsimp only [u,v,w,z]
      simp only [smul_add]
      ac_rfl
    _ = (p+u+v+z) • a + (q+u+w+z) • b + (s+v+w+z) • c + (u+v+w) • r := by
      simp only [add_smul]
    _ = _ := by rw [ha,hb,hc,hr,zero_smul,zero_smul,zero_smul,zero_add,zero_add,zero_add]

theorem sevenRaw (a b c : V) (ab : D.B a b = 0) (ac : D.B a c = 0)
    (bc : D.B b c = 0) :
    D.raw a * D.raw b * D.raw (a+b) * D.raw c * D.raw (a+c) * D.raw (b+c) *
      D.raw (a+b+c) = D.Z := by
  have ba := (symm D.alt b a).trans ab
  have ca := (symm D.alt c a).trans ac
  have cb := (symm D.alt c b).trans bc
  have abc : D.sec (a+b+c) = D.sec a + D.sec b + D.sec c := by
    rw [D.sec_add,D.sec_add,map_add,LinearMap.add_apply,ac,bc,ab,zero_add,add_zero,one_smul]
    rw [add_right_comm _ D.r,add_assoc _ D.r,double,add_zero]
  apply LinearEquiv.ext
  intro x
  simp only [mul_apply_eq_comp,raw,Z,T_apply,map_add,LinearMap.add_apply,map_smul,
    zero_smul,D.sec_pair,D.alt.self_eq_zero,
    ab,ac,bc,ba,ca,cb,add_zero]
  rw [abc,D.sec_add a b,D.sec_add a c,D.sec_add b c,ab,ac,bc,add_zero,one_smul]
  simp only [map_add]
  have aux := flattenSeven (D.Ω x (D.sec a)) (D.Ω x (D.sec b)) (D.Ω x (D.sec c))
    (D.Ω x D.r) (D.sec a) (D.sec b) (D.sec c) D.r
  exact Eq.trans (by ac_rfl) (congrArg (x + ·) aux)

theorem sevenBase (a b c : V) (ab : D.B a b = 0) (ac : D.B a c = 0)
    (bc : D.B b c = 0) :
    D.base a * D.base b * D.base (a+b) * D.base c * D.base (a+c) * D.base (b+c) *
      D.base (a+b+c) = 1 := by
  apply LinearEquiv.ext
  intro x
  have eq := D.sevenRaw a b c ab ac bc
  have h := congrArg (fun g : Aut E => g (D.sec x)) eq
  simp only [mul_apply_eq_comp,D.sec_turn,D.Z_sec] at h
  simp only [mul_apply_eq_comp]
  apply sub_eq_zero.mp
  apply D.nd
  intro y
  rw [map_sub,LinearMap.sub_apply,← D.sec_pair,h,D.sec_pair,show (1 : Aut V) x = x from rfl,sub_self]
end Twisted.Model

end

/-! ## Independence of the ordering and basis -/

/-! The seven-axis calculation on arbitrary unordered isotropic flats. -/
noncomputable section
namespace Twisted.Model
open Otherness.Return Module
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
  (D : Model V E)

def flatX : Fin 3 → F := ![1,0,0]
def flatY : Fin 3 → F := ![0,1,0]
def flatZ : Fin 3 → F := ![0,0,1]
def flatList : List (Fin 3 → F) :=
  [flatX,flatY,flatX+flatY,flatZ,flatX+flatZ,flatY+flatZ,flatX+flatY+flatZ]
theorem flatNodup : flatList.Nodup := by decide +kernel
theorem flatEnum : ∀ x : Fin 3 → F, x ∈ flatList ↔ x ≠ 0 := by decide +kernel

theorem axesCommute (x y : V) (h : D.B x y = 0) : Commute (D.raw x) (D.raw y) := by
  have fix : D.raw x (D.sec y) = D.sec y :=
    miss ((D.sec_pair y x).trans ((symm D.alt y x).trans h))
  have r := intertwine D.altE (D.raw x) (T_iso _ _) (D.sec y)
  rw [fix] at r
  exact r

theorem flatRaw [FiniteDimensional F V] (A : Submodule F V) (dimA : finrank F A = 3)
    (silent : ∀ x ∈ A, ∀ y ∈ A, D.B x y = 0)
    (l : List V) (uniq : l.Nodup) (enum : ∀ x, x ∈ l ↔ x ∈ A ∧ x ≠ 0) :
    (l.map D.raw).prod = D.Z := by
  let frame := (Module.finBasisOfFinrankEq F A dimA).equivFun.symm
  let i := A.subtype.comp frame.toLinearMap
  have hij : Function.Injective i := fun _ _ h => frame.injective (Subtype.ext h)
  have inside (x : Fin 3 → F) : i x ∈ A := (frame x).property
  have perm : l.Perm (flatList.map i) := by
    rw [List.perm_ext_iff_of_nodup uniq (flatNodup.map hij)]
    intro x
    rw [enum,List.mem_map]
    constructor
    · rintro ⟨hx,nx⟩
      obtain ⟨t,ht⟩ := frame.surjective ⟨x,hx⟩
      have he : i t = x := congrArg Subtype.val ht
      exact ⟨t,(flatEnum t).mpr (fun e => nx (he.symm.trans (by rw [e,map_zero]))),he⟩
    rintro ⟨t,ht,rfl⟩
    exact ⟨inside t,fun h => (flatEnum t).mp ht (hij (h.trans (map_zero i).symm))⟩
  have commute : (l.map D.raw).Pairwise Commute := by
    rw [List.pairwise_map]
    exact List.Pairwise.imp_of_mem (fun {x y} hx hy _ =>
      D.axesCommute x y (silent x ((enum x).mp hx).1 y ((enum y).mp hy).1)) uniq
  rw [(perm.map D.raw).prod_eq' commute]
  have hp (x y : Fin 3 → F) := silent (i x) (inside x) (i y) (inside y)
  simpa only [flatList,List.map_cons,List.map_nil,List.prod_cons,List.prod_nil,
    map_add,mul_one,mul_assoc] using
    D.sevenRaw _ _ _ (hp flatX flatY) (hp flatX flatZ) (hp flatY flatZ)
end Twisted.Model

end

/-! ## The central kernel and the even section -/

noncomputable section
namespace Twisted.Model
open Otherness.Return Module SP
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E)

def Sp : Subgroup (Aut V) where
  carrier := {g | ∀ x y, D.B (g x) (g y) = D.B x y}
  one_mem' := fun _ _ => rfl
  mul_mem' := by
    intro g h hg hh x y
    exact (hg _ _).trans (hh x y)
  inv_mem' := by
    intro g hg x y
    change D.B (g.symm x) (g.symm y) = D.B x y
    rw [← hg (g.symm x) (g.symm y),g.apply_symm_apply,g.apply_symm_apply]

def τ (x : V) : D.Sp := ⟨D.base x,T_iso D.alt x⟩

structure Covers (g : Aut V) (G : Aut E) : Prop where
  iso : ∀ x y, D.Ω (G x) (G y) = D.Ω x y
  fix : G D.r = D.r
  act : ∀ x, G (D.sec x) = D.sec (g x)

theorem unitCover : D.Covers 1 1 := ⟨fun _ _ => rfl,rfl,fun _ => rfl⟩

theorem prodCover {g h : Aut V} {G H : Aut E} (u : D.Covers g G) (v : D.Covers h H) :
    D.Covers (g*h) (G*H) :=
  ⟨fun x y => (u.iso _ _).trans (v.iso x y),by rw [mul_apply_eq_comp,v.fix,u.fix],
    fun x => by rw [mul_apply_eq_comp,v.act,u.act]; rfl⟩

theorem rawCover (x : V) : D.Covers (D.base x) (D.raw x) :=
  ⟨T_iso D.altE _,D.raw_r x,D.sec_turn x⟩

theorem ZCover : D.Covers 1 D.Z :=
  ⟨T_iso D.altE _,Otherness.Return.self D.altE _,D.Z_sec⟩

theorem LCover (x : V) : D.Covers (D.base x) (D.L x) := by
  simpa only [mul_one,L] using D.prodCover (D.rawCover x) D.ZCover

theorem central {g : Aut V} {G : Aut E} (h : D.Covers g G) : G * D.Z = D.Z * G := by
  have e := intertwine D.altE G h.iso D.r
  rw [h.fix] at e
  exact e

theorem sameJ {g : Aut V} {G H : Aut E} (a : D.Covers g G) (b : D.Covers g H)
    (x : V) : G (D.j x) = H (D.j x) := by
  have eq := (a.act x).trans (b.act x).symm
  unfold sec at eq
  rw [map_add,map_add,map_smul,map_smul,a.fix,b.fix] at eq
  exact add_right_cancel eq

theorem sameE {g : Aut V} {G H : Aut E} (a : D.Covers g G) (b : D.Covers g H)
    (e : G D.e = H D.e) : G = H := by
  apply LinearEquiv.ext
  intro z
  obtain ⟨x,s,t,rfl⟩ := D.span z
  simp only [map_add,map_smul,a.fix,b.fix,D.sameJ a b,e]

theorem atMostTwo {g : Aut V} {G H : Aut E} (a : D.Covers g G) (b : D.Covers g H) :
    H = G ∨ H = D.Z * G := by
  have u (x : V) : D.Ω (H D.e + G D.e) (D.sec x) = 0 := by
    obtain ⟨y,rfl⟩ := g.surjective x
    rw [map_add,LinearMap.add_apply,← b.act,b.iso,b.act,← a.act,a.iso,double]
  have eG : D.Ω (G D.e) D.r = 1 := by rw [← a.fix,a.iso,D.er]
  have eH : D.Ω (H D.e) D.r = 1 := by rw [← b.fix,b.iso,D.er]
  obtain ⟨x,s,t,k⟩ := D.span (H D.e + G D.e)
  have v := u 0
  rw [D.sec_zero,k] at v
  simp only [map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,smul_eq_mul,
    D.jr,D.altE.self_eq_zero,D.er,mul_zero,mul_one,zero_add] at v
  subst t
  rw [zero_smul,add_zero] at k
  have xx : x = 0 := by
    apply D.nd
    intro y
    have h := u y
    rw [k,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,
      symm D.altE D.r (D.sec y),D.sec_r,smul_zero,add_zero] at h
    simpa [sec,D.jj,D.jr] using h
  rw [xx,map_zero,zero_add] at k
  rcases binary s with hs|hs
  · rw [hs,zero_smul] at k
    exact Or.inl (D.sameE b a (sum_zero.mp k))
  · rw [hs,one_smul] at k
    have p := D.prodCover D.ZCover a
    rw [one_mul] at p
    right
    apply D.sameE b p
    rw [mul_apply_eq_comp,show D.Z (G D.e) = G D.e + D.r from hit eG,← k]
    rw [add_left_comm,double,add_zero]

variable [FiniteDimensional F E]
def Good (G : Aut E) : Prop :=
  (∀ x, D.Q (G x) = D.Q x) ∧
  ∀ H : Aut E, (∀ x, D.Q (H x) = D.Q x) →
    displacement (G*H) % 2 = displacement H % 2

theorem flip (v : E) (q : D.Q v = 1) (H : Aut E) (h : ∀ x, D.Q (H x) = D.Q x) :
    displacement (T D.altE v * H) % 2 ≠ displacement H % 2 :=
  SP.displacement_flip D.Ω D.Q D.altE (symm D.altE) D.polar D.ndE H _ h v q (fun _ => rfl)

theorem LGood (x : V) : D.Good (D.L x) := by
  constructor
  · intro z
    exact (D.Qturn _ (D.qsec x) _).trans (D.Qturn _ D.qr z)
  intro H h
  have a := D.flip _ D.qr H h
  have b := D.flip _ (D.qsec x) (D.Z * H) (fun z => (D.Qturn _ D.qr _).trans (h z))
  change displacement (D.Z * H) % 2 ≠ _ at a
  change displacement (D.raw x * (D.Z * H)) % 2 ≠ _ at b
  unfold L
  rw [mul_assoc]
  omega

omit [FiniteDimensional F E] in
theorem prodGood {G H : Aut E} (a : D.Good G) (b : D.Good H) : D.Good (G*H) := by
  refine ⟨fun x => (a.1 _).trans (b.1 x),?_⟩
  intro J j
  rw [mul_assoc,a.2 (H*J) (fun x => (b.1 (J x)).trans (j x)),b.2 J j]

omit [FiniteDimensional F E] in
theorem unitGood : D.Good 1 := ⟨fun _ => rfl,fun H _ => by rw [one_mul]⟩

theorem evenGood {G : Aut E} (a : D.Good G) : displacement G % 2 = 0 := by
  have h := a.2 1 (fun _ => rfl)
  rw [mul_one] at h
  rw [h]
  change finrank (ZMod 2) (LinearMap.range ((LinearMap.id : E →ₗ[ZMod 2] E) - LinearMap.id)) % 2 = 0
  have w : displacement (1 : Aut E) = 0 := by
    unfold displacement
    apply Submodule.finrank_eq_zero.mpr
    change LinearMap.range ((LinearMap.id : E →ₗ[F] E) - LinearMap.id) = ⊥
    rw [sub_self,LinearMap.range_zero]
  exact congrArg (fun n : ℕ => n % 2) w

theorem oneGood {g : Aut V} {G H : Aut E} (a : D.Covers g G) (b : D.Covers g H)
    (u : D.Good G) (v : D.Good H) : H = G := by
  rcases D.atMostTwo a b with h|h
  · exact h
  subst H
  exact (D.flip _ D.qr G u.1 ((D.evenGood v).trans (D.evenGood u).symm)).elim

variable [FiniteDimensional F V]
theorem hasGood (g : D.Sp) : ∃ G, D.Covers g.val G ∧ D.Good G := by
  refine SP.genSp D.B D.alt (symm D.alt) D.nd (fun f => ∃ G, D.Covers f G ∧ D.Good G)
    ⟨1,D.unitCover,D.unitGood⟩ ?_ g.val g.property
  rintro f t v _ p ⟨G,a,b⟩
  have eq : t = D.base v := LinearEquiv.ext p
  subst t
  exact ⟨_,D.prodCover (D.LCover v) a,D.prodGood (D.LGood v) b⟩

def lift (g : D.Sp) : Aut E := (D.hasGood g).choose
theorem spec (g : D.Sp) : D.Covers g.val (D.lift g) ∧ D.Good (D.lift g) :=
  (D.hasGood g).choose_spec

def sectionHom : D.Sp →* Aut E where
  toFun := D.lift
  map_one' := D.oneGood D.unitCover (D.spec 1).1 D.unitGood (D.spec 1).2
  map_mul' g h := D.oneGood (D.prodCover (D.spec g).1 (D.spec h).1)
    (D.spec (g*h)).1 (D.prodGood (D.spec g).2 (D.spec h).2) (D.spec (g*h)).2

theorem onTurns (x : V) : D.sectionHom (D.τ x) = D.L x :=
  D.oneGood (D.LCover x) (D.spec (D.τ x)).1 (D.LGood x) (D.spec (D.τ x)).2
end Twisted.Model

end

/-! ## Identification of the orthogonal stabilizer -/

noncomputable section
namespace Twisted.Model
open Otherness.Return Module
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
  (D : Model V E)

theorem sec_inj : Function.Injective D.sec := by
  intro x y h
  apply sub_eq_zero.mp
  apply D.nd
  intro v
  rw [map_sub,LinearMap.sub_apply,← D.sec_pair,h,D.sec_pair,sub_self]

theorem sec_surj (z : E) (perp : D.Ω z D.r = 0) (q : D.Q z = 1) :
    ∃ x, z = D.sec x := by
  obtain ⟨x,s,t,rfl⟩ := D.span z
  simp only [map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,smul_eq_mul,
    D.jr,D.altE.self_eq_zero,D.er,mul_zero,mul_one,zero_add] at perp
  subst t
  rw [zero_smul,add_zero] at q ⊢
  refine ⟨x,?_⟩
  unfold sec
  rcases binary s with e|e
  · rw [e,zero_smul,add_zero] at q
    rw [q,double,e]
  rw [e,one_smul,D.polar,D.qr,D.jr,add_zero] at q
  rw [add_eq_right.mp q,add_zero,e]

theorem omegaPreserved (G : Aut E) (iso : ∀ z, D.Q (G z) = D.Q z) :
    ∀ x y, D.Ω (G x) (G y) = D.Ω x y := by
  intro x y
  have h := iso (x+y)
  rw [map_add,D.polar,D.polar,iso,iso] at h
  exact add_left_cancel h

theorem stabilizer [FiniteDimensional F V] (G : Aut E) (iso : ∀ z, D.Q (G z) = D.Q z)
    (fix : G D.r = D.r) : ∃ g : D.Sp, D.Covers g.val G := by
  have h := D.omegaPreserved G iso
  have liftSec (x : V) : ∃ y, G (D.sec x) = D.sec y := by
    apply D.sec_surj
    · rw [← fix,h,D.sec_r]
    rw [iso,D.qsec]
  choose f hf using liftSec
  have inj : Function.Injective f := by
    intro x y e
    apply D.sec_inj
    apply G.injective
    rw [hf,hf,e]
  let : Finite V := Module.finite_of_finite F
  have sur : Function.Surjective f := Finite.surjective_of_injective inj
  have symp (x y : V) : D.B (f x) (f y) = D.B x y := by
    rw [← D.sec_pair,← hf,← hf,h,D.sec_pair]
  let lin : V →ₗ[F] V := {
    toFun := f
    map_add' := by
      intro x y
      apply sub_eq_zero.mp
      apply D.nd
      intro w
      obtain ⟨z,rfl⟩ := sur w
      simp only [map_sub,LinearMap.sub_apply,map_add,LinearMap.add_apply,symp,sub_self]
    map_smul' := by
      intro s x
      apply sub_eq_zero.mp
      apply D.nd
      intro w
      obtain ⟨z,rfl⟩ := sur w
      simp only [map_sub,LinearMap.sub_apply,map_smul,LinearMap.smul_apply,symp,sub_self,
        RingHom.id_apply] }
  exact ⟨⟨LinearEquiv.ofBijective lin ⟨inj,sur⟩,symp⟩,h,fix,hf⟩
end Twisted.Model

end

/-! ## Uniqueness among all symplectic lifts -/

noncomputable section
namespace Twisted.Model
open Otherness.Return Module SP
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E)

/-- This ranges over all symplectic actions covering the population.
There is no parity or quadratic-isometry assumption on the candidate. -/
def IsLift (ρ : D.Sp →* Aut E) : Prop := ∀ g : D.Sp, D.Covers g.val (ρ g)

theorem partner (x : V) (nx : x ≠ 0) : ∃ p, D.B x p = 1 := by
  by_contra k
  exact nx (D.nd x (fun y => (binary _).resolve_right (fun h => k ⟨y,h⟩)))

theorem moves (x y : V) (h : D.B x y = 1) : (D.τ (x+y)).val x = y := by
  change T D.alt (x+y) x = y
  rw [T_apply,map_add,D.alt.self_eq_zero,h,zero_add,one_smul,← add_assoc,double,zero_add]

theorem transitive (x y : V) (nx : x ≠ 0) (ny : y ≠ 0) :
    ∃ g : D.Sp, g.val x = y := by
  obtain ⟨a,ha⟩ := D.partner x nx
  obtain ⟨b,hb⟩ := D.partner y ny
  have both : ∃ p, D.B x p = 1 ∧ D.B y p = 1 := by
    rcases binary (D.B y a) with u|u
    · rcases binary (D.B x b) with v|v
      · exact ⟨a+b,by rw [map_add,ha,v,add_zero],by rw [map_add,u,hb,zero_add]⟩
      · exact ⟨b,v,hb⟩
    · exact ⟨a,ha,u⟩
  obtain ⟨p,h,k⟩ := both
  refine ⟨D.τ (p+y) * D.τ (x+p),?_⟩
  change (D.τ (p+y)).val ((D.τ (x+p)).val x) = y
  rw [D.moves _ _ h,D.moves _ _ ((symm D.alt p y).trans k)]

theorem ordinaryConjugates {ρ : D.Sp →* Aut E} (h : D.IsLift ρ)
    (x : V) (hx : ρ (D.τ x) = D.raw x) (g : D.Sp) :
    ρ (D.τ (g.val x)) = D.raw (g.val x) := by
  have c : g * D.τ x = D.τ (g.val x) * g :=
    Subtype.ext (intertwine D.alt g.val g.property x)
  have e := congrArg ρ c
  rw [map_mul,map_mul,hx] at e
  have u := intertwine D.altE (ρ g) (h g).iso (D.sec x)
  rw [(h g).act] at u
  exact mul_right_cancel (e.symm.trans u)

theorem sevenSp (a b c : V) (ab : D.B a b = 0) (ac : D.B a c = 0) (bc : D.B b c = 0) :
    D.τ a * D.τ b * D.τ (a+b) * D.τ c * D.τ (a+c) * D.τ (b+c) * D.τ (a+b+c) = 1 :=
  Subtype.ext (D.sevenBase a b c ab ac bc)

variable [FiniteDimensional F V]
theorem forced (dim : 6 ≤ finrank F V) {ρ : D.Sp →* Aut E} (h : D.IsLift ρ)
    (x : V) (nx : x ≠ 0) : ρ (D.τ x) = D.L x := by
  rcases D.atMostTwo (D.rawCover x) (h (D.τ x)) with e|e
  · have all (y : V) (ny : y ≠ 0) : ρ (D.τ y) = D.raw y := by
      obtain ⟨g,rfl⟩ := D.transitive x y nx ny
      exact D.ordinaryConjugates h x e g
    obtain ⟨a,b,c,ab,ac,bc,na,nb,nab,nc,nac,nbc,nabc⟩ := SP.triple D.B D.alt dim
    have k := congrArg ρ (D.sevenSp a b c ab ac bc)
    simp only [map_mul,map_one,all a na,all b nb,all (a+b) nab,all c nc,
      all (a+c) nac,all (b+c) nbc,all (a+b+c) nabc,D.sevenRaw a b c ab ac bc] at k
    exact (D.Z_ne k).elim
  · exact e.trans (D.raw_comm x).symm

variable [FiniteDimensional F E]
theorem liftUnique (dim : 6 ≤ finrank F V) {ρ : D.Sp →* Aut E} (h : D.IsLift ρ) :
    ρ = D.sectionHom := by
  apply MonoidHom.ext
  intro g
  let P : Aut V → Prop := fun f => ∀ u : D.Sp, u.val = f → ρ u = D.sectionHom u
  have i : P 1 := by
    intro u eu
    have t : u = 1 := Subtype.ext eu
    rw [t,map_one,map_one]
  have step (f t : Aut V) (v : V) (nv : v ≠ 0) (ht : ∀ x, t x = x + D.B x v • v)
      (ih : P f) : P (t*f) := by
    have et : t = (D.τ v).val := LinearEquiv.ext ht
    intro u eu
    let w := (D.τ v)⁻¹ * u
    have ew : w.val = f := by
      change (D.τ v).val⁻¹ * u.val = f
      rw [eu,et,inv_mul_cancel_left]
    have ww : u = D.τ v * w := (mul_inv_cancel_left _ _).symm
    rw [ww,map_mul ρ (D.τ v) w,map_mul D.sectionHom (D.τ v) w,ih w ew,D.forced dim h v nv,D.onTurns]
  exact SP.genSp D.B D.alt (symm D.alt) D.nd P i step g.val g.property g rfl

theorem uniqueTwistedLift (dim : 6 ≤ finrank F V) :
    (∃! ρ : D.Sp →* Aut E, D.IsLift ρ) ∧
    (∀ x : V, D.sectionHom (D.τ x) = T D.altE (D.sec x) * T D.altE D.r) ∧
    (∀ g : D.Sp, displacement (D.sectionHom g) % 2 = 0) :=
  ⟨⟨D.sectionHom,fun g => (D.spec g).1,fun _ h => D.liftUnique dim h⟩,
    D.onTurns,fun g => D.evenGood (D.spec g).2⟩

theorem centralExtension (g : D.Sp) (G : Aut E) :
    D.Covers g.val G ↔ G = D.sectionHom g ∨ G = D.Z * D.sectionHom g := by
  constructor
  · exact fun h => D.atMostTwo (D.spec g).1 h
  rintro (rfl|rfl)
  · exact (D.spec g).1
  · have k := D.prodCover D.ZCover (D.spec g).1
    rw [one_mul] at k
    exact k

theorem displacementCharacter (g : D.Sp) (G : Aut E) (h : D.Covers g.val G) :
    (displacement G % 2 = 0 ↔ G = D.sectionHom g) ∧
    (displacement G % 2 = 1 ↔ G = D.Z * D.sectionHom g) := by
  have a : displacement (D.sectionHom g) % 2 = 0 := D.evenGood (D.spec g).2
  have b : displacement (D.Z * D.sectionHom g) % 2 ≠ displacement (D.sectionHom g) % 2 :=
    D.flip _ D.qr _ (D.spec g).2.1
  have c : D.Z * D.sectionHom g ≠ D.sectionHom g :=
    fun k => b (congrArg (fun t => displacement t % 2) k)
  have p : displacement (D.Z * D.sectionHom g) % 2 = 1 := by omega
  rcases (D.centralExtension g G).mp h with rfl|rfl
  · simp [a,Ne.symm c]
  · simp [p,c]
end Twisted.Model

end

/-! ## Deriving the action on the radical from the named population -/

noncomputable section
namespace Twisted.Model
open Otherness.Return Module SP
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E)

def table (x y : {x : V // x ≠ 0}) : Bool := decide (D.B x.val y.val = 1)
theorem tableSym (x y : {x : V // x ≠ 0}) : D.table x y = D.table y x := by
  unfold table
  rw [symm D.alt]
theorem tableDiag (x : {x : V // x ≠ 0}) : D.table x x = false := by
  simp [table,D.alt.self_eq_zero]

theorem fullTest : Collective.Test D.table := by
  apply (Collective.iffTest D.table D.tableSym D.tableDiag).mp
  intro x y p
  have e : D.B x.val y.val = 1 := of_decide_eq_true p
  have n : x.val + y.val ≠ 0 := fun h => (edge_nonzero D.alt e).2.2 (sum_zero.mp h)
  refine ⟨⟨_,n⟩,fun z => ?_⟩
  unfold table
  change decide (D.B (x.val+y.val) z.val = 1) = _
  rw [map_add,LinearMap.add_apply]
  exact (by decide +kernel : ∀ a b : F, decide (a+b = 1) = (decide (a=1) ^^ decide (b=1))) _ _

theorem thirdFromTest (h : Collective.Test D.table)
    (x y : {x : V // x ≠ 0}) (p : D.table x y = true) :
    ∃ z, (∀ t, D.table z t = (D.table x t ^^ D.table y t)) ∧
      D.sec z.val = D.sec x.val + D.sec y.val := by
  obtain ⟨z,hz⟩ := (Collective.iffTest D.table D.tableSym D.tableDiag).mpr h x y p
  refine ⟨z,hz,?_⟩
  have e : z.val = x.val + y.val := by
    apply sub_eq_zero.mp
    apply D.nd
    intro t
    rw [map_sub,LinearMap.sub_apply,map_add,LinearMap.add_apply]
    by_cases n : t = 0
    · simp [n]
    have w := hz ⟨t,n⟩
    exact (by decide +kernel : ∀ a b c : F,
      decide (a=1) = (decide (b=1) ^^ decide (c=1)) → a-(b+c)=0) _ _ _ w
  rw [e,D.sec_add,show D.B x.val y.val = 1 from of_decide_eq_true p,
    show (1:F)+1=0 by decide,zero_smul,add_zero]

theorem radicalLine (z : E) (inside : D.Ω z D.r = 0) :
    (∀ w, D.Ω w D.r = 0 → D.Ω z w = 0) ↔ z = 0 ∨ z = D.r := by
  constructor
  · intro h
    obtain ⟨x,s,t,rfl⟩ := D.span z
    simp only [map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,smul_eq_mul,
      D.jr,D.altE.self_eq_zero,D.er,mul_zero,mul_one,zero_add] at inside
    subst t
    simp only [zero_smul,add_zero] at h ⊢
    have ex : x = 0 := by
      apply D.nd
      intro y
      have k := h (D.j y) (D.jr y)
      simpa [LinearMap.add_apply,LinearMap.smul_apply,D.jj,symm D.altE D.r (D.j y),D.jr] using k
    rw [ex,map_zero,zero_add]
    rcases binary s with v|v
    · exact Or.inl (by rw [v,zero_smul])
    · exact Or.inr (by rw [v,one_smul])
  rintro (rfl|rfl) w hw
  · simp
  · exact (symm D.altE _ _).trans hw

/-- Only positive charges are named. No separate requirement that r be fixed. -/
def OnPopulation (ρ : D.Sp →* Aut E) : Prop :=
  ∀ g : D.Sp, (∀ x y, D.Ω (ρ g x) (ρ g y) = D.Ω x y) ∧
    ∀ x : V, x ≠ 0 → ρ g (D.sec x) = D.sec (g.val x)

theorem wordCover (l : List V) :
    D.Covers (l.map D.τ).prod.val (l.map D.raw).prod := by
  induction l with
  | nil => exact D.unitCover
  | cons x xs ih => exact D.prodCover (D.rawCover x) ih

variable [FiniteDimensional F V]
theorem spanPopulation (dim : 6 ≤ finrank F V) (P : Submodule F E)
    (h : ∀ x : V, x ≠ 0 → D.sec x ∈ P) (z : E) (hz : D.Ω z D.r = 0) : z ∈ P := by
  obtain ⟨a,b,_,ab,_,_,na,nb,nab,_⟩ := SP.triple D.B D.alt dim
  have hr : D.r ∈ P := by
    have k := h (a+b) nab
    rw [D.sec_add,ab,add_zero,one_smul] at k
    simpa only [add_sub_cancel_left] using P.sub_mem k (P.add_mem (h a na) (h b nb))
  obtain ⟨x,s,t,rfl⟩ := D.span z
  simp only [map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,smul_eq_mul,
    D.jr,D.altE.self_eq_zero,D.er,mul_zero,mul_one,zero_add] at hz
  subst t
  rw [zero_smul,add_zero]
  apply P.add_mem _ (P.smul_mem s hr)
  by_cases ex : x = 0
  · rw [ex,map_zero]; exact P.zero_mem
  simpa only [sec,add_sub_cancel_right] using
    P.sub_mem (h x ex) (P.smul_mem (1 + D.Q (D.j x)) hr)

theorem populationIff (dim : 6 ≤ finrank F V) (ρ : D.Sp →* Aut E) :
    D.OnPopulation ρ ↔ D.IsLift ρ := by
  constructor
  · intro h g
    obtain ⟨a,b,_,ab,_,_,na,nb,nab,_⟩ := SP.triple D.B D.alt dim
    obtain ⟨iso,act⟩ := h g
    have k := act (a+b) nab
    have pair : D.B (g.val a) (g.val b) = 0 := (g.property a b).trans ab
    rw [D.sec_add,ab,add_zero,one_smul,map_add,map_add,map_add,act _ na,act _ nb,
      D.sec_add,pair,add_zero,one_smul] at k
    have fix := add_left_cancel k
    refine ⟨iso,fix,fun x => ?_⟩
    by_cases n : x = 0
    · rw [n,map_zero,D.sec_zero,fix]
    exact act x n
  exact fun h g => ⟨(h g).iso,fun x _ => (h g).act x⟩

variable [FiniteDimensional F E]
theorem anyFlat (A : Submodule F V) (dimA : finrank F A = 3)
    (silent : ∀ x ∈ A, ∀ y ∈ A, D.B x y = 0)
    (l : List V) (uniq : l.Nodup) (enum : ∀ x, x ∈ l ↔ x ∈ A ∧ x ≠ 0) :
    (l.map D.τ).prod = 1 ∧ (l.map D.raw).prod = D.Z ∧ D.Z ≠ 1 ∧ (l.map D.L).prod = 1 := by
  have raw := D.flatRaw A dimA silent l uniq enum
  have baseId : (l.map D.τ).prod = 1 := by
    apply Subtype.ext
    apply LinearEquiv.ext
    intro x
    apply D.sec_inj
    have k := (D.wordCover l).act x
    rw [raw,D.Z_sec] at k
    exact k.symm
  refine ⟨baseId,raw,D.Z_ne,?_⟩
  have u := congrArg D.sectionHom baseId
  rw [map_list_prod,map_one,List.map_map] at u
  have e : D.sectionHom ∘ D.τ = D.L := funext D.onTurns
  rwa [e] at u

theorem populationUnique (dim : 6 ≤ finrank F V) :
    ∃! ρ : D.Sp →* Aut E, D.OnPopulation ρ := by
  simp only [D.populationIff dim]
  exact (D.uniqueTwistedLift dim).1

end Twisted.Model

end

/-! ## Parity on the full orthogonal group and the all-rank theorem -/

noncomputable section
namespace Twisted.Model
open Otherness.Return Module SP
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E) [FiniteDimensional F V] [FiniteDimensional F E]

theorem stabilizerParity (G H : Aut E)
    (g : ∀ z, D.Q (G z) = D.Q z) (fix : G D.r = D.r)
    (h : ∀ z, D.Q (H z) = D.Q z) :
    displacement (G*H) % 2 = (displacement G + displacement H) % 2 := by
  obtain ⟨f,c⟩ := D.stabilizer G g fix
  have good : D.Good (D.sectionHom f) := (D.spec f).2
  have a := D.evenGood good
  have b := good.2 H h
  rcases (D.centralExtension f G).mp c with rfl|rfl
  · omega
  · have p : displacement (D.Z * D.sectionHom f) % 2 ≠ displacement (D.sectionHom f) % 2 :=
      D.flip _ D.qr _ good.1
    have q : displacement (D.Z * (D.sectionHom f * H)) % 2 ≠
        displacement (D.sectionHom f * H) % 2 :=
      D.flip _ D.qr _ (fun x => (good.1 (H x)).trans (h x))
    rw [mul_assoc]
    omega

omit [FiniteDimensional F V] in
theorem twoTurns (x y : E) (p : D.Q x = 1) (q : D.Q y = 1) (G : Aut E)
    (g : ∀ z, D.Q (G z) = D.Q z) :
    displacement (T D.altE x * (T D.altE y * G)) % 2 = displacement G % 2 := by
  have i := D.flip y q G g
  have j := D.flip x p (T D.altE y * G) (fun z => (D.Qturn y q (G z)).trans (g z))
  omega

/-- The Dickson parity law on the entire orthogonal group, including
isometries moving the marked radical vector. -/
theorem orthogonalParity (dim : 6 ≤ finrank F V) (G H : Aut E)
    (g : ∀ z, D.Q (G z) = D.Q z) (h : ∀ z, D.Q (H z) = D.Q z) :
    displacement (G*H) % 2 = (displacement G + displacement H) % 2 := by
  obtain ⟨x,y,p,q,f⟩ := D.align dim (G D.r) ((g _).trans D.qr)
  have m := D.stabilizerParity (T D.altE x * (T D.altE y * G)) H
    (fun z => (D.Qturn _ p _).trans ((D.Qturn _ q _).trans (g z))) f h
  rw [mul_assoc,mul_assoc,D.twoTurns x y p q (G*H) (fun z => (g _).trans (h z))] at m
  have k := D.twoTurns x y p q G g
  omega

/-- The even and odd fibres are exactly the two lifts. -/
theorem twoLifts (g : D.Sp) :
    D.sectionHom g ≠ D.Z * D.sectionHom g ∧
    (∀ G, D.Covers g.val G ↔ G = D.sectionHom g ∨ G = D.Z * D.sectionHom g) ∧
    (∀ G, D.Covers g.val G → G * D.Z = D.Z * G) := by
  refine ⟨?_,D.centralExtension g,fun _ c => D.central c⟩
  intro h
  exact D.Z_ne (mul_right_cancel (h.symm.trans (one_mul _).symm))

def Fibre (g : D.Sp) := {G : Aut E // D.Covers g.val G}

omit [FiniteDimensional F V] [FiniteDimensional F E] in
theorem coversTwo {g : Aut V} {G H : Aut E} (a : D.Covers g G) (b : D.Covers g H) :
    G = H ∨ D.Z * G = H := (D.atMostTwo a b).imp Eq.symm Eq.symm

/-- Direct use of the Obelisk criterion. The reading already fixes the
population action g. Exactly two possible lifts must be separated. -/
theorem minimumRepair (g : D.Sp) {Y : Type} (read : Aut E → Y) :
    (∃ d : {y // ∃ G : {H : Aut E // D.Covers g.val H}, read G.val = y} → Aut E,
      ∀ G : {H : Aut E // D.Covers g.val H}, d ⟨read G.val,G,rfl⟩ = G.val) ↔
    read (D.sectionHom g) ≠ read (D.Z * D.sectionHom g) := by
  rw [Obelisk.recovery_iff_constant_on_fibres
    (fun G : {H : Aut E // D.Covers g.val H} => read G.val) Subtype.val]
  constructor
  · intro k eq
    exact (D.twoLifts g).1 (k ⟨_,(D.centralExtension g _).mpr (.inl rfl)⟩
      ⟨_,(D.centralExtension g _).mpr (.inr rfl)⟩ eq)
  rintro n ⟨G,a⟩ ⟨H,b⟩
  change read G = read H → G = H
  rcases (D.centralExtension g G).mp a with rfl|rfl <;>
    rcases (D.centralExtension g H).mp b with rfl|rfl <;>
      exact fun k => by first | rfl | exact (n k).elim | exact (n k.symm).elim

theorem parityRepair (g : D.Sp) :
    ∃ d : {y // ∃ G : {H : Aut E // D.Covers g.val H}, displacement G.val % 2 = y} → Aut E,
      ∀ G : {H : Aut E // D.Covers g.val H}, d ⟨displacement G.val % 2,G,rfl⟩ = G.val := by
  apply (D.minimumRepair g (fun G => displacement G % 2)).mpr
  exact Ne.symm (D.flip _ D.qr _ (D.spec g).2.1)
end Twisted.Model

namespace Twisted
open Otherness.Return Module SP
variable {V : Type} [AddCommGroup V] [Module F V] [FiniteDimensional F V]

/-- No extension, refinement, section, or fixed extra bit is an input. -/
theorem symplecticPopulation (B : Form V) (a : B.IsAlt)
    (nd : ∀ x, (∀ y, B x y = 0) → x = 0)
    (m : ℕ) (rank : finrank F V = 2*m) (large : 3 ≤ m) :
    ∃ D : Model V (V × F × F), D.B = B ∧ Collective.Test D.table ∧
      (∃! ρ : D.Sp →* Aut (V × F × F), D.OnPopulation ρ) ∧
      (∀ x, D.sectionHom (D.τ x) = T D.altE (D.sec x) * T D.altE D.r) ∧
      (∀ g : D.Sp, displacement (D.sectionHom g) % 2 = 0) ∧
      (∀ A : Submodule F V, finrank F A = 3 →
        (∀ x ∈ A, ∀ y ∈ A, B x y = 0) →
        ∀ l : List V, l.Nodup → (∀ x, x ∈ l ↔ x ∈ A ∧ x ≠ 0) →
          (l.map D.τ).prod = 1 ∧ (l.map D.raw).prod = D.Z ∧ D.Z ≠ 1 ∧
            (l.map D.L).prod = 1) := by
  obtain ⟨D,rfl⟩ := plane_exists B a nd
  have d : 6 ≤ finrank F V := by omega
  exact ⟨D,rfl,D.fullTest,D.populationUnique d,D.onTurns,(D.uniqueTwistedLift d).2.2,
    fun A h s l n e => D.anyFlat A h s l n e⟩
end Twisted

end

/-! ## Edge inclusion and the collective test -/

/-!
# Edge radical under inclusion in the full population

For N = 2m marks, split coordinates along any fixed perfect matching. The
ordered halves together describe an even subset. We represent quotient points
by all even subsets with identical whole rows identified (see rows). This
includes a zero row, which lies in no positive triangle and has no effect on
the result. The all-marks vector is r. Edges are the weight-two subsets.

RowKilled uses the universal property of the positive-triangle presentation.
The matching sum vanishes in every assignment of the positions into an
abelian group satisfying the triangle equations. Necessity already uses a
binary assignment. Sufficiency works even for arbitrary abelian targets.
The inductive transversal calculation is a sum of positive triangles, so
it also gives an explicit certificate of membership in their span.

Collective.iffTest is used in both directions. The concrete table supplies
the test, and bridge turns that test into the existence of thirds required
by the row-based presentation. For the obstruction in the odd m case the
witness is one plus a quadratic form, written directly in paired coordinates.
-/
namespace EdgeCollapse
abbrev F := ZMod 2
abbrev V (m : ℕ) := (Fin m → F) × (Fin m → F)
variable {m : ℕ}
def dot (x y : Fin m → F) := ∑ i, x i * y i
def B (x y : V m) := dot x.1 y.1 + dot x.2 y.2
def total (a : Fin m → F) := ∑ i, a i
def EvenV (x : V m) := total x.1 + total x.2 = 0
def r (m : ℕ) : V m := (1,1)
def axis (i : Fin m) : Fin m → F := fun j => if i=j then 1 else 0
def pair (i : Fin m) : V m := (axis i,axis i)
theorem twice (x : F) : x+x=0 := by revert x; decide
theorem sq (x : F) : x*x=x := by revert x; decide
theorem dot_add (x y z : Fin m → F) : dot (x+y) z = dot x z + dot y z := by
  simp [dot,add_mul,Finset.sum_add_distrib]
theorem dot_flip (x y : Fin m → F) : dot x y = dot y x := by simp [dot,mul_comm]
theorem Badd (x y z : V m) : B (x+y) z = B x z + B y z := by
  simp only [B,Prod.fst_add,Prod.snd_add,dot_add]
  ac_rfl
theorem Bflip (x y : V m) : B x y = B y x := by rw [B,B,dot_flip x.1,dot_flip x.2]
theorem diag (x : V m) (e : EvenV x) : B x x = 0 := by
  simpa only [B,dot,sq] using (show (∑ i,x.1 i)+(∑ i,x.2 i)=0 from e)
theorem Brad (x : V m) (e : EvenV x) : B (r m) x = 0 := by
  simpa [B,dot,r,EvenV,total] using e
theorem evenAdd {x y : V m} (a : EvenV x) (b : EvenV y) : EvenV (x+y) := by
  unfold EvenV total at *
  simp only [Prod.fst_add,Prod.snd_add,Pi.add_apply,Finset.sum_add_distrib]
  rw [add_add_add_comm,a,b,add_zero]

def table (x y : {v : V m // EvenV v}) := decide (B x.val y.val = 1)

theorem symT (x y : {v : V m // EvenV v}) : table x y = table y x := by
  unfold table; rw [Bflip]
theorem diagT (x : {v : V m // EvenV v}) : table x x = false := by
  simp [table,diag x.val x.property]
theorem test (m : ℕ) : Collective.Test (@table m) := by
  apply (Collective.iffTest _ symT diagT).mp
  intro x y _
  refine ⟨⟨x.val+y.val,evenAdd x.property y.property⟩,?_⟩
  intro t
  simp only [table,Badd]
  generalize B x.val t.val = a
  generalize B y.val t.val = b
  revert a b
  decide
end EdgeCollapse
namespace EdgeCollapse
variable {m : ℕ}
def tri (s t : Fin m → F) : F := ∑ i, ∑ j, if i < j then s i * t j else 0
theorem tri_left (s t u : Fin m → F) : tri (s+t) u = tri s u + tri t u := by
  simp [tri,add_mul,← Finset.sum_add_distrib,ite_add_ite]
theorem tri_right (s t u : Fin m → F) : tri s (t+u) = tri s t + tri s u := by
  simp [tri,mul_add,← Finset.sum_add_distrib,ite_add_ite]
theorem cross (s t : Fin m → F) : tri s t + tri t s = total s * total t + dot s t := by
  have h : dot s t = ∑ i, ∑ j, if i=j then s i*t j else 0 := by simp [dot]
  rw [h,tri,tri,Finset.sum_comm (s:=Finset.univ) (t:=Finset.univ)
    (f:=fun i j : Fin m => if i < j then t i*s j else 0)]
  unfold total
  rw [Finset.sum_mul]
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rcases lt_trichotomy i j with l|l|l
  · simp [l,not_lt.mpr l.le,l.ne]
  · subst j; simp [twice]
  · simp [l,not_lt.mpr l.le,l.ne',mul_comm]

def Q (x : V m) : F := dot x.1 (x.1+x.2) + tri (x.1+x.2) (x.1+x.2)

theorem qadd (x y : V m) (ex : EvenV x) : Q (x+y)=Q x + Q y + B x y := by
  have d (s t u : Fin m → F) : dot s (t+u) = dot s t + dot s u := by
    simp [dot,mul_add,Finset.sum_add_distrib]
  let s := x.1+x.2
  let t := y.1+y.2
  have a : total s = 0 := by simpa [EvenV,total,s,Finset.sum_add_distrib] using ex
  have h : dot x.1 t + dot y.1 s + (tri s t + tri t s) = B x y := by
    rw [cross,a,zero_mul,zero_add]
    unfold s t
    rw [dot_add,d,d,d,dot_flip y.1 x.1,dot_flip y.1 x.2,B]
    generalize dot x.1 y.1 = b
    generalize dot x.1 y.2 = c
    generalize dot x.2 y.1 = e
    generalize dot x.2 y.2 = f
    revert b c e f
    decide
  simp only [Q, Prod.fst_add, Prod.snd_add]
  rw [add_add_add_comm x.1 y.1 x.2 y.2, dot_add, d _ s t, d _ s t, tri_left,tri_right _ s t,tri_right _ s t,← h]
  unfold s t
  ac_rfl

theorem plus_self (x : Fin m → F) : x+x=0 := by ext; simp [twice]
theorem simple (s : Fin m → F) : Q (s,s) = 0 := by
  simp [Q,twice,dot,tri]
theorem qr (x : V m) (e : EvenV x) : Q (x+r m) = Q x := by
  rw [qadd _ _ e,Bflip,Brad _ e]
  simp [r,simple]
end EdgeCollapse
namespace EdgeCollapse
variable {m : ℕ}

def transversal (s : Finset (Fin m)) : V m :=
  let a : Fin m → F := fun i => if i ∈ s then 1 else 0
  (a,a+1)

theorem evenT (s : Finset (Fin m)) (e : 2 ∣ m) : EvenV (transversal s) := by
  simp [EvenV, transversal,total, Finset.sum_add_distrib,twice,
    (ZMod.natCast_eq_zero_iff m 2).mpr e]

theorem pairEven (i : Fin m) : EvenV (pair i) := twice _
theorem acts (s : Finset (Fin m)) (i : Fin m) : B (transversal s) (pair i) = 1 := by
  simp [transversal,pair,B,←add_assoc,twice,dot,axis,mul_ite]

theorem insertT (s : Finset (Fin m)) (i : Fin m) (h : i ∉ s) :
    transversal (insert i s) = transversal s + pair i := by
  ext j <;> by_cases e : i=j
  all_goals first | (subst j; simp [transversal,pair,axis,h]) |
    simp [transversal,pair,axis,e,Ne.symm e]

theorem endpoint (m : ℕ) :
    transversal (Finset.univ : Finset (Fin m)) = transversal ∅ + r m := by
  ext j <;> simp [transversal,r]

-- Complement-invariant labels on the even vectors are labels on the quotient.
-- Zero may be given any label as it occurs in no positive triangle.
structure Label {m : ℕ} {A : Type} [AddCommGroup A] (f : V m → A) : Prop where
  comp : ∀ x, EvenV x → f (x+r m) = f x
  add : ∀ x y, EvenV x → EvenV y → B x y = 1 → f (x+y)=f x+f y

theorem matchingSum {A : Type} [AddCommGroup A] (f : V m → A)
    (label : Label f) (e : 2 ∣ m) (s : Finset (Fin m)) :
    f (transversal s) = f (transversal ∅) + ∑ i ∈ s, f (pair i) := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    rw [insertT s i hi,label.add _ _ (evenT s e) (pairEven i) (acts s i),ih,
      Finset.sum_insert hi,add_assoc,add_comm _ (f (pair i))]

theorem matchingZero {A : Type} [AddCommGroup A] (f : V m → A)
    (label : Label f) (e : 2 ∣ m) : (∑ i, f (pair i)) = 0 := by
  have h := matchingSum f label e Finset.univ
  rw [endpoint,label.comp _ (evenT ∅ e)] at h
  exact add_eq_left.mp h.symm

def witness (x : V m) : F := 1 + Q x

theorem valid (m : ℕ) : Label (@witness m) := by
  constructor
  · intro x e; rw [witness,witness,qr _ e]
  · intro x y ex _ b
    rw [witness,qadd _ _ ex,b,witness,witness]
    ac_rfl

def Killed (m : ℕ) : Prop :=
  ∀ {A : Type} [AddCommGroup A] (f : V m → A), Label f → (∑ i, f (pair i)) = 0

theorem edgeCollapse (m : ℕ) : Killed m ↔ 4 ∣ 2*m := by
  have d : 4 ∣ 2*m ↔ 2 ∣ m := by omega
  rw [d]
  constructor
  · intro h
    have a := h witness (valid m)
    apply (ZMod.natCast_eq_zero_iff m 2).mp
    simpa [witness,pair,simple] using a
  · intro e A _ f l
    exact matchingZero f l e

def sole (i j : Fin m) : V m := (axis i,axis j)
theorem soleEven (i j : Fin m) : EvenV (sole i j) := by
  simp [EvenV,sole,axis,total,twice]
theorem soleRead (x : V m) (i j : Fin m) : B x (sole i j) = x.1 i + x.2 j := by
  simp [B,sole,axis,dot,mul_ite]

theorem radical (hm : 0 < m) (x : V m) (h : ∀ y, EvenV y → B x y = 0) :
    x = 0 ∨ x = r m := by
  let k : Fin m := ⟨0,hm⟩
  have a (i j : Fin m) : x.1 i = x.2 j := by
    have e := h _ (soleEven i j)
    rw [soleRead] at e
    exact add_left_cancel (e.trans (twice (x.1 i)).symm) |>.symm
  have p (i : Fin m) : x.1 i = x.2 k := a i k
  have q (j : Fin m) : x.2 j = x.2 k := (a k j).symm.trans (a k k)
  rcases (by decide : ∀ a : F, a=0 ∨ a=1) (x.2 k) with l|l
  · left; ext i
    · exact (p i).trans l
    · exact (q i).trans l
  · right; ext i
    · exact (p i).trans l
    · exact (q i).trans l

abbrev EvenPoint (m : ℕ) := {v : V m // EvenV v}

theorem rows (hm : 0 < m) (x y : EvenPoint m) (h : table x = table y) :
    x.val = y.val ∨ x.val = y.val + r m := by
  have t : ∀ z, EvenV z → B (x.val+y.val) z = 0 := by
    intro z hz
    have a := congrFun h ⟨z,hz⟩
    simp only [table] at a
    rw [Badd]
    exact (by decide : ∀ a b : F, decide (a=1) = decide (b=1) → a+b=0) _ _ a
  have u : y.val+y.val=0 := Prod.ext (plus_self _) (plus_self _)
  rcases radical hm _ t with k|k
  · left; exact add_right_cancel (k.trans u.symm)
  · right
    rw [← k,add_left_comm,u,add_zero]

def Presentation {A : Type} [AddCommGroup A] (f : V m → A) :=
  (∀ x y : EvenPoint m, table x = table y → f x.val = f y.val) ∧
  ∀ x y : EvenPoint m, table x y = true → ∃ z : EvenPoint m,
    (∀ t, table z t = (table x t ^^ table y t)) ∧ f z.val = f x.val+f y.val

def addPoint (x y : EvenPoint m) : EvenPoint m :=
  ⟨x.val+y.val,evenAdd x.property y.property⟩
theorem addRow (x y t : EvenPoint m) : table (addPoint x y) t = (table x t ^^ table y t) := by
  simp only [table,addPoint,Badd]
  generalize B x.val t.val = a
  generalize B y.val t.val = b
  revert a b
  decide

theorem bridge {A : Type} [AddCommGroup A] (hm : 0<m) (c : Collective.Test (@table m))
    (f : V m → A) : Presentation f ↔ Label f := by
  constructor
  · intro h
    constructor
    · intro x e
      have er : EvenV (r m) := twice _
      apply h.1 ⟨x+r m,evenAdd e er⟩ ⟨x,e⟩
      funext t
      simp only [table,Badd,Brad _ t.property,add_zero]
    · intro x y a b p
      obtain ⟨z,hz,eqn⟩ := h.2 ⟨x,a⟩ ⟨y,b⟩ (by simpa [table] using p)
      exact (h.1 (addPoint ⟨x,a⟩ ⟨y,b⟩) z
        (funext fun t => (addRow _ _ t).trans (hz t).symm)).trans eqn
  intro label
  have descent (x y : EvenPoint m) (h : table x = table y) : f x.val = f y.val := by
    rcases rows hm x y h with e|e
    · rw [e]
    · rw [e,label.comp _ y.property]
  refine ⟨descent,?_⟩
  intro x y p
  obtain ⟨z,hz⟩ := (Collective.iffTest _ symT diagT).mpr c x y p
  exact ⟨z,hz,(descent z (addPoint x y)
    (funext fun t => (hz t).trans (addRow x y t).symm)).trans
    (label.add _ _ x.property y.property (of_decide_eq_true p))⟩

def weight (x : Fin m → F) : ℕ := ∑ i, (x i).val
def Edge (x : V m) := EvenV x ∧ weight x.1 + weight x.2 = 2
theorem wtCompl (x : Fin m → F) : weight x + weight (x+1) = m := by
  have h : ∀ a : F, a.val + (a+1).val = 1 := by decide
  simp [weight,←Finset.sum_add_distrib,h]
theorem wtAxis (i : Fin m) : weight (axis i) = 1 := by
  unfold weight axis
  rw [Finset.sum_eq_single i]
  · simp; decide
  · intro j _ ne
    simp [Ne.symm ne]
  · simp
theorem sourceEdge (i : Fin m) : Edge (pair i) := by
  exact ⟨pairEven i,by simp [pair,wtAxis]⟩

theorem edgeInjective (hm : 3 ≤ m) : Function.Injective
    (fun x : {v : V m // Edge v} => table (⟨x.val,x.property.1⟩ : EvenPoint m)) := by
  intro x y e
  rcases rows (by omega) ⟨x.val,x.property.1⟩ ⟨y.val,y.property.1⟩ e with h|h
  · exact Subtype.ext h
  · change x.val = y.val + r m at h
    have p := x.property.2
    rw [h] at p
    simp only [r,Prod.fst_add,Prod.snd_add] at p
    have a := wtCompl y.val.1
    have b := wtCompl y.val.2
    have c := y.property.2
    omega

theorem matchingSource (m : ℕ) : (∑ i : Fin m, pair i) = r m := by
  have h (s : Finset (Fin m)) : (∑ i ∈ s, pair i) = ((∑ i ∈ s, axis i), (∑ i ∈ s, axis i)) := by
    induction s using Finset.induction_on with
    | empty => simp; rfl
    | @insert i s n ih => rw [Finset.sum_insert n,Finset.sum_insert n,ih]; rfl
  rw [h]
  ext i <;> simp [axis,r,Finset.sum_apply]

def RowKilled (m : ℕ) :=
  ∀ {A : Type} [AddCommGroup A] (f : V m → A), Presentation f → (∑ i, f (pair i)) = 0

theorem collectiveCollapse (hm : 0<m) (c : Collective.Test (@table m)) :
    RowKilled m ↔ 4 ∣ 2*m := by
  rw [← edgeCollapse]
  constructor
  · intro h A _ f hf
    exact h f ((bridge hm c f).mpr hf)
  · intro h A _ f hf
    exact h f ((bridge hm c f).mp hf)

theorem edgePopulationRadicalCollapse (N : ℕ) (lo : 6 ≤ N) (evenN : 2 ∣ N) :
    let k := N/2
    Collective.Test (@table k) ∧
    Function.Injective (fun x : {v : V k // Edge v} =>
      table (⟨x.val,x.property.1⟩ : EvenPoint k)) ∧
    (∑ i : Fin k, pair i) = r k ∧ r k ≠ 0 ∧
    (∀ x, EvenV x → B (r k) x = 0) ∧
    (RowKilled k ↔ 4 ∣ N) := by
  dsimp only
  refine ⟨test _,edgeInjective (by omega),matchingSource _,?_,Brad,?_⟩
  · intro h
    have t := congrArg (fun v : V (N/2) => v.1 ⟨0,by omega⟩) h
    exact one_ne_zero (α:=F) t
  · rw [collectiveCollapse (by omega) (test _)]
    omega

end EdgeCollapse

/-! ## Linear inclusion, exact kernel and recovery -/

namespace EdgeCollapse
variable {m : ℕ}
abbrev Mark (m : ℕ) := Sum (Fin m) (Fin m)
def unit : Mark m → V m
  | .inl i => (axis i,0)
  | .inr i => (0,axis i)
def segment (i j : Mark m) := unit i + unit j
theorem segmentEven (i j : Mark m) : EvenV (segment i j) := by
  cases i <;> cases j <;>
    simp [EvenV,segment,unit,axis,total,Finset.sum_add_distrib,twice]
theorem orth (i j : Mark m) : B (unit i) (unit j) = if i=j then 1 else 0 := by
  cases i <;> cases j <;> simp [unit,B,dot,axis]
theorem rightAdd (x y z : V m) : B x (y+z) = B x y + B x z := by
  rw [Bflip,Badd,Bflip y,Bflip z]
theorem join {i j a : Mark m} (ni : a ≠ i) (nj : a ≠ j) (ij : i ≠ j) :
    B (segment a i) (segment a j) = 1 := by
  simp [segment,Badd,rightAdd,orth,nj,ij,Ne.symm ni]
theorem cancelMark (a i j : Mark m) :
    segment a i + segment a j = segment i j := by
  have k : unit a + unit a = 0 := Prod.ext (plus_self _) (plus_self _)
  rw [segment,segment,segment,add_add_add_comm,k,zero_add]

def vertex (f : V m → F) (a i : Mark m) : F := if a=i then 0 else f (segment a i)
def pack (w : Mark m → F) : V m := (fun i => w (.inl i), fun i => w (.inr i))
theorem unpack (w : Mark m → F) (i : Mark m) : B (unit i) (pack w) = w i := by
  cases i <;> simp [unit,pack,B,dot,axis,ite_mul]
def Fits (w : V m) (f : V m → F) :=
  ∀ i j : Mark m, i ≠ j → B (segment i j) w = f (segment i j)
theorem fit {f : V m → F} (l : Label f) (a : Mark m) :
    Fits (pack (vertex f a)) f := by
  intro i j ne
  rw [show B (segment i j) (pack (vertex f a)) = vertex f a i + vertex f a j by
        rw [segment,Badd,unpack,unpack]]
  by_cases hi : a=i
  · subst a; simp [vertex,ne]
  by_cases hj : a=j
  · subst a
    simp [vertex,Ne.symm ne,segment,add_comm]
  simp [vertex,hi,hj]
  rw [←l.add _ _ (segmentEven a i) (segmentEven a j) (join hi hj ne),cancelMark]

theorem sameOnEven (hm : 0 < m) {f : V m → F} {u v : V m}
    (a : Fits u f) (b : Fits v f) {x : V m} (e : EvenV x) : B x u = B x v := by
  let k : Fin m := ⟨0,hm⟩
  have p (i j : Fin m) : B (u+v) (sole i j) = 0 := by
    have t : sole i j = segment (.inl i) (.inr j) := by simp [sole,segment,unit]
    rw [Bflip,rightAdd,t,a _ _ (by simp),b _ _ (by simp),twice]
  have o (i j : Fin m) : (u+v).1 i = (u+v).2 j := by
    have s := p i j
    rw [soleRead] at s
    exact (add_left_cancel (s.trans (twice ((u+v).1 i)).symm)).symm
  have g : u+v=0 ∨ u+v=r m := by
    have q (j : Fin m) : (u+v).2 j = (u+v).2 k := (o k j).symm.trans (o k k)
    rcases (by decide : ∀ t : F, t=0 ∨ t=1) ((u+v).2 k) with l|l
    · left; exact Prod.ext (funext fun i => (o i k).trans l) (funext fun i => (q i).trans l)
    · right; exact Prod.ext (funext fun i => (o i k).trans l) (funext fun i => (q i).trans l)
  have h : B x (u+v) = 0 := by
    rw [Bflip]
    rcases g with k'|k'
    · simp [k',B,dot]
    · rw [k',Brad _ e]
  rw [rightAdd] at h
  exact (add_left_cancel (h.trans (twice (B x u)).symm)).symm

noncomputable section
def source (m : ℕ) : Submodule F (V m) where
  carrier := {x | EvenV x}
  add_mem' := fun a b => evenAdd a b
  zero_mem' := by change EvenV (0 : V m); simp [EvenV,total]
  smul_mem' := by
    intro c x h
    rcases (by decide : ∀ t : F, t=0 ∨ t=1) c with a|a
    · rw [a,zero_smul]
      change EvenV (0 : V m)
      simp [EvenV,total]
    · rw [a,one_smul]; exact h
abbrev Tests (m : ℕ) := {f : V m → F // Presentation f}
def evaluate (a : Mark m) : V m →ₗ[F] (Tests m → F) where
  toFun x f := B x (pack (vertex f.val a))
  map_add' x y := funext fun _ => Badd x y _
  map_smul' c x := by
    rcases (by decide : ∀ t : F, t=0 ∨ t=1) c with l|l
    · subst c
      ext f
      simp [B,dot]
    · subst c; simp
def push (a : Mark m) : source m →ₗ[F] (Tests m → F) :=
  (evaluate a).comp (source m).subtype

theorem push_generator (hm : 0<m) (a i j : Mark m) (ne : i ≠ j) (f : Tests m) :
    push a ⟨segment i j,segmentEven i j⟩ f = f.val (segment i j) :=
  fit ((bridge hm (test m) _).mp f.property) a i j ne

theorem push_independent (hm : 0<m) (a b : Mark m) : push a = push b := by
  apply LinearMap.ext
  intro x
  funext f
  have l := (bridge hm (test m) _).mp f.property
  exact sameOnEven hm (fit l a) (fit l b) x.property

theorem compareLabel {t : V m} (et : EvenV t) : Label (fun x => B x t) := by
  constructor
  · intro x _
    rw [Badd,Brad t et,add_zero]
  · intro x y _ _ _; exact Badd x y t

theorem readComparison (hm : 0<m) (a : Mark m) (x : source m) (t : V m) (et : EvenV t) :
    push a x ⟨fun y => B y t,(bridge hm (test m) _).mpr (compareLabel et)⟩ = B x.val t :=
  sameOnEven hm (fit (compareLabel et) a) (fun _ _ _ => rfl) x.property

def central (m : ℕ) : source m := ⟨r m,twice _⟩
theorem pushCentral (hm : 0<m) (a : Mark m) (f : Tests m) :
    push a (central m) f = ∑ i, f.val (pair i) := by
  change evaluate a (r m) f = _
  rw [←matchingSource m,map_sum,Finset.sum_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  have u : pair i = segment (.inl i) (.inr i) := by simp [pair,segment,unit]
  rw [u]
  exact push_generator hm a _ _ (by simp) f

theorem central_zero_iff (hm : 0<m) (a : Mark m) :
    push a (central m) = 0 ↔ 4 ∣ 2*m := by
  constructor
  · intro h
    let f : Tests m := ⟨witness,(bridge hm (test m) _).mpr (valid m)⟩
    have eq : (∑ i : Fin m, witness (pair i)) = 0 := (pushCentral hm a f).symm.trans (congrFun h f)
    have k : 2 ∣ m := (ZMod.natCast_eq_zero_iff m 2).mp (by simpa [witness,pair,simple] using eq)
    omega
  intro h
  funext f
  rw [pushCentral hm]
  exact (collectiveCollapse hm (test m)).mpr h _ f.property

theorem ker_push (hm : 0<m) (a : Mark m) (x : source m) :
    x ∈ (push a).ker ↔ x=0 ∨ x=central m ∧ 4 ∣ 2*m := by
  rw [LinearMap.mem_ker]
  constructor
  · intro e
    have h : ∀ t, EvenV t → B x.val t = 0 := by
      intro t et
      rw [←readComparison hm a x t et,e]; rfl
    rcases radical hm _ h with p|p
    · exact .inl (Subtype.ext p)
    have k : x=central m := Subtype.ext p
    exact .inr ⟨k,(central_zero_iff hm a).mp (k ▸ e)⟩
  rintro (rfl|⟨rfl,d⟩)
  · exact map_zero _
  · exact (central_zero_iff hm a).mpr d

theorem edgeKernel (N : ℕ) (lo : 6 ≤ N) (evenN : 2 ∣ N)
    (a : Mark (N/2)) (x : source (N/2)) :
    x ∈ (push a).ker ↔ x=0 ∨ x=central (N/2) ∧ 4 ∣ N := by
  rw [ker_push (by omega),show 2*(N/2) = N by omega]

def Rec {X Y : Type} (read : X → Y) :=
  ∃ d : {y // ∃ x, read x = y} → X, ∀ x, d ⟨read x,x,rfl⟩ = id x

theorem central_ne (hm : 0<m) : central m ≠ 0 := by
  intro e
  exact one_ne_zero (α:=F) (congrArg (fun x : source m => x.val.1 ⟨0,hm⟩) e)

theorem repairCriterion (hm : 0<m) (a : Mark m) {Y : Type} (t : source m → Y) :
    Rec (fun x => (push a x,t x)) ↔ (4 ∣ 2*m → ∀ x, t (central m+x) ≠ t x) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h d x e
    have k : central m+x=x := h _ _ (Prod.ext
      (by change push a (central m+x) = push a x
          rw [map_add,(central_zero_iff hm a).mpr d,zero_add]) e)
    exact central_ne hm (add_eq_right.mp k)
  intro h x y e
  have g : push a x = push a y := congrArg Prod.fst e
  have k : x-y ∈ (push a).ker := by rw [LinearMap.mem_ker,map_sub,g,sub_self]
  rcases (ker_push hm a _).mp k with z|⟨t',d⟩
  · exact sub_eq_zero.mp z
  have s := h d y
  rw [← t',sub_add_cancel] at s
  exact (s (congrArg Prod.snd e)).elim

theorem recoverable_iff (hm : 0<m) (a : Mark m) : Rec (push a) ↔ ¬ 4 ∣ 2*m := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h d
    exact central_ne hm (h _ 0 (((central_zero_iff hm a).mpr d).trans (map_zero _).symm))
  intro h x y e
  have k : x-y ∈ (push a).ker := by rw [LinearMap.mem_ker,map_sub,e,sub_self]
  exact sub_eq_zero.mp (((ker_push hm a _).mp k).resolve_right (fun p => h p.2))

theorem oneBitSuffices (hm : 0<m) (a : Mark m) (i : Fin m) :
    Rec (fun x => (push a x,x.val.1 i)) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have g : push a x = push a y := congrArg Prod.fst e
  have v : x.val.1 i = y.val.1 i := congrArg Prod.snd e
  have k : x-y ∈ (push a).ker := by rw [LinearMap.mem_ker,map_sub,g,sub_self]
  rcases (ker_push hm a _).mp k with z|⟨t',_⟩
  · exact sub_eq_zero.mp z
  have h : x.val.1 i - y.val.1 i = 1 := congrArg (fun p : source m => p.val.1 i) t'
  rw [v,sub_self] at h
  exact (zero_ne_one h).elim

end
end EdgeCollapse

/-! ## Kernel dependencies -/
#print axioms Collective.iffTest
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms SP.rank_step
#print axioms SP.displacement_flip
#print axioms SP.escape
#print axioms SP.triple
#print axioms SP.axisTurn_formula
#print axioms SP.axisTurn_mul
#print axioms SP.axisTurn_isometry
#print axioms SP.keepFixed
#print axioms SP.createPositive
#print axioms SP.genSp
#print axioms Twisted.T_apply
#print axioms Twisted.T_iso
#print axioms Twisted.T_sq
#print axioms Twisted.intertwine
#print axioms Twisted.Model.rn
#print axioms Twisted.Model.ndE
#print axioms Twisted.Model.qzero
#print axioms Twisted.Model.sec_zero
#print axioms Twisted.Model.sec_r
#print axioms Twisted.Model.sec_pair
#print axioms Twisted.Model.qsec
#print axioms Twisted.Model.sec_add
#print axioms Twisted.Model.sec_turn
#print axioms Twisted.Model.Z_sec
#print axioms Twisted.Model.Z_ne
#print axioms Twisted.Model.Z_sq
#print axioms Twisted.Model.raw_r
#print axioms Twisted.Model.raw_comm
#print axioms Twisted.Model.Qturn
#print axioms Twisted.refinement_exists
#print axioms Twisted.plane_exists
#print axioms Twisted.Model.large_kernel
#print axioms Twisted.Model.alignPartner
#print axioms Twisted.Model.move_hit
#print axioms Twisted.Model.align
#print axioms Twisted.Model.flattenSeven
#print axioms Twisted.Model.sevenRaw
#print axioms Twisted.Model.sevenBase
#print axioms Twisted.Model.flatNodup
#print axioms Twisted.Model.flatEnum
#print axioms Twisted.Model.axesCommute
#print axioms Twisted.Model.flatRaw
#print axioms Twisted.Model.unitCover
#print axioms Twisted.Model.prodCover
#print axioms Twisted.Model.rawCover
#print axioms Twisted.Model.ZCover
#print axioms Twisted.Model.LCover
#print axioms Twisted.Model.central
#print axioms Twisted.Model.sameJ
#print axioms Twisted.Model.sameE
#print axioms Twisted.Model.atMostTwo
#print axioms Twisted.Model.flip
#print axioms Twisted.Model.LGood
#print axioms Twisted.Model.prodGood
#print axioms Twisted.Model.unitGood
#print axioms Twisted.Model.evenGood
#print axioms Twisted.Model.oneGood
#print axioms Twisted.Model.hasGood
#print axioms Twisted.Model.spec
#print axioms Twisted.Model.onTurns
#print axioms Twisted.Model.sec_inj
#print axioms Twisted.Model.sec_surj
#print axioms Twisted.Model.omegaPreserved
#print axioms Twisted.Model.stabilizer
#print axioms Twisted.Model.partner
#print axioms Twisted.Model.moves
#print axioms Twisted.Model.transitive
#print axioms Twisted.Model.ordinaryConjugates
#print axioms Twisted.Model.sevenSp
#print axioms Twisted.Model.forced
#print axioms Twisted.Model.liftUnique
#print axioms Twisted.Model.uniqueTwistedLift
#print axioms Twisted.Model.centralExtension
#print axioms Twisted.Model.displacementCharacter
#print axioms Twisted.Model.tableSym
#print axioms Twisted.Model.tableDiag
#print axioms Twisted.Model.fullTest
#print axioms Twisted.Model.thirdFromTest
#print axioms Twisted.Model.radicalLine
#print axioms Twisted.Model.wordCover
#print axioms Twisted.Model.spanPopulation
#print axioms Twisted.Model.populationIff
#print axioms Twisted.Model.anyFlat
#print axioms Twisted.Model.populationUnique
#print axioms Twisted.Model.stabilizerParity
#print axioms Twisted.Model.twoTurns
#print axioms Twisted.Model.orthogonalParity
#print axioms Twisted.Model.twoLifts
#print axioms Twisted.Model.coversTwo
#print axioms Twisted.Model.minimumRepair
#print axioms Twisted.Model.parityRepair
#print axioms Twisted.symplecticPopulation
#print axioms EdgeCollapse.twice
#print axioms EdgeCollapse.sq
#print axioms EdgeCollapse.dot_add
#print axioms EdgeCollapse.dot_flip
#print axioms EdgeCollapse.Badd
#print axioms EdgeCollapse.Bflip
#print axioms EdgeCollapse.diag
#print axioms EdgeCollapse.Brad
#print axioms EdgeCollapse.evenAdd
#print axioms EdgeCollapse.symT
#print axioms EdgeCollapse.diagT
#print axioms EdgeCollapse.test
#print axioms EdgeCollapse.tri_left
#print axioms EdgeCollapse.tri_right
#print axioms EdgeCollapse.cross
#print axioms EdgeCollapse.qadd
#print axioms EdgeCollapse.plus_self
#print axioms EdgeCollapse.simple
#print axioms EdgeCollapse.qr
#print axioms EdgeCollapse.evenT
#print axioms EdgeCollapse.pairEven
#print axioms EdgeCollapse.acts
#print axioms EdgeCollapse.insertT
#print axioms EdgeCollapse.endpoint
#print axioms EdgeCollapse.matchingSum
#print axioms EdgeCollapse.matchingZero
#print axioms EdgeCollapse.valid
#print axioms EdgeCollapse.edgeCollapse
#print axioms EdgeCollapse.soleEven
#print axioms EdgeCollapse.soleRead
#print axioms EdgeCollapse.radical
#print axioms EdgeCollapse.rows
#print axioms EdgeCollapse.addRow
#print axioms EdgeCollapse.bridge
#print axioms EdgeCollapse.wtCompl
#print axioms EdgeCollapse.wtAxis
#print axioms EdgeCollapse.sourceEdge
#print axioms EdgeCollapse.edgeInjective
#print axioms EdgeCollapse.matchingSource
#print axioms EdgeCollapse.collectiveCollapse
#print axioms EdgeCollapse.edgePopulationRadicalCollapse
#print axioms EdgeCollapse.segmentEven
#print axioms EdgeCollapse.orth
#print axioms EdgeCollapse.rightAdd
#print axioms EdgeCollapse.join
#print axioms EdgeCollapse.cancelMark
#print axioms EdgeCollapse.unpack
#print axioms EdgeCollapse.fit
#print axioms EdgeCollapse.sameOnEven
#print axioms EdgeCollapse.push_generator
#print axioms EdgeCollapse.push_independent
#print axioms EdgeCollapse.compareLabel
#print axioms EdgeCollapse.readComparison
#print axioms EdgeCollapse.pushCentral
#print axioms EdgeCollapse.central_zero_iff
#print axioms EdgeCollapse.ker_push
#print axioms EdgeCollapse.edgeKernel
#print axioms EdgeCollapse.central_ne
#print axioms EdgeCollapse.repairCriterion
#print axioms EdgeCollapse.recoverable_iff
#print axioms EdgeCollapse.oneBitSuffices
