import SymplecticPopulation
import Mathlib.GroupTheory.Perm.Sign
import Obelisk.Readings.BinarySign

/-!
# Sharpness and signed-word reduction

The reference SymplecticPopulation module and its dependencies are read-only.
The rank-four action proof uses the six-mark model. The signed calculation
uses the native X-before-Z conventions from Obelisk.BinarySign.
-/

/-! ## Isotropic bound and the three edge presentations -/
set_option autoImplicit false
noncomputable section
namespace Reduction.Low
open Module LinearMap Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] [FiniteDimensional F V]

theorem halfBound (B : LinearMap.BilinForm F V) (alt : B.IsAlt)
    (nd : ∀ x, (∀ y, B x y = 0) → x = 0)
    (A : Submodule F V) (silent : ∀ x ∈ A, ∀ y ∈ A, B x y = 0) :
    2 * finrank F A ≤ finrank F V := by
  have n : B.Nondegenerate := ⟨nd,fun x h => nd x (fun y => (symm alt x y).trans (h y))⟩
  have h := Submodule.finrank_mono (show A ≤ B.orthogonal A from fun y hy =>
    LinearMap.BilinForm.mem_orthogonal_iff.mpr (fun x hx => silent x hx y hy))
  rw [LinearMap.BilinForm.finrank_orthogonal n] at h
  omega

theorem lowNoFlat (B : LinearMap.BilinForm F V) (alt : B.IsAlt)
    (nd : ∀ x, (∀ y, B x y = 0) → x = 0)
    (A : Submodule F V) (silent : ∀ x ∈ A, ∀ y ∈ A, B x y = 0)
    (d : finrank F V = 2 ∨ finrank F V = 4) :
    finrank F A ≤ 2 ∧ finrank F A ≠ 3 := by
  have := halfBound B alt nd A silent
  omega

/- N=k+1 marks, anchored at the last mark. Edges incident to it are
basis vectors, other edges are sums of two basis vectors. The profile
against the star already determines the profile against every edge. -/
abbrev U (k : ℕ) := Fin k → F
variable {k : ℕ}
def star (i : Fin k) : U k := fun j => if j=i then 1 else 0
def edge (x : U k) : Prop :=
  (∃ i, x = star i) ∨ ∃ i j, i ≠ j ∧ x = star i + star j
def profile (k : ℕ) : U k →ₗ[F] U k where
  toFun x i := (∑ j, x j) + x i
  map_add' x y := by
    funext i
    simp only [Pi.add_apply,Finset.sum_add_distrib]
    ac_rfl
  map_smul' c x := by
    funext i
    simp [Finset.mul_sum,mul_add]
def pair (x y : U k) := ∑ j, profile k x j * y j
theorem readStar (x : U k) (i : Fin k) : pair x (star i) = profile k x i := by
  simp [pair,star,mul_ite]
theorem starPositive (i j : Fin k) (h : i ≠ j) : pair (star i) (star j) = 1 := by
  rw [readStar]
  simp [profile,star,h.symm]

/-- Universal property for triangle labels with values in any binary vector space. -/
theorem universal {W : Type} [AddCommGroup W] [Module F W] (f : U k → W)
    (h : ∀ x y, edge x → edge y → pair x y = 1 → f (x+y) = f x + f y) :
    ∃! g : U k →ₗ[F] W, ∀ x, edge x → g x = f x := by
  let b := Pi.basisFun F (Fin k)
  have eq (i : Fin k) : b i = star i := by
    ext j
    simp [b,Pi.basisFun_apply,Pi.single_apply,star]
  let g : U k →ₗ[F] W := b.constr F fun i => f (star i)
  have e (i : Fin k) : g (star i) = f (star i) := by
    conv => lhs; rw [← eq i]
    simp [g]
  refine ⟨g,?_,?_⟩
  · rintro _ (⟨i,rfl⟩|⟨i,j,ij,rfl⟩)
    · exact e i
    rw [map_add,e,e,h _ _ (.inl ⟨_,rfl⟩) (.inl ⟨_,rfl⟩) (starPositive i j ij)]
  intro t ht
  apply b.ext
  intro i
  rw [eq,e,ht _ (.inl ⟨i,rfl⟩)]

theorem readAll (x : U k) :
    x ∈ (profile k).ker ↔ ∀ y, edge y → pair x y = 0 := by
  constructor
  · intro h y _
    simp [pair,LinearMap.mem_ker.mp h]
  intro h
  apply LinearMap.mem_ker.mpr
  funext i
  exact (readStar x i).symm.trans (h _ (.inl ⟨i,rfl⟩))

theorem radical (x : U k) :
    x ∈ (profile k).ker ↔ x = 0 ∨ x = 1 ∧ (k : F) = 1 := by
  constructor
  · intro h
    have p (i : Fin k) : x i = ∑ j, x j := by
      exact (sum_zero.mp (show (∑ j, x j)+x i = 0 from congrFun (LinearMap.mem_ker.mp h) i)).symm
    rcases binary (∑ j,x j) with u|u
    · exact Or.inl (funext fun i => (p i).trans u)
    have hx : x = 1 := funext fun i => (p i).trans u
    exact Or.inr ⟨hx,by simpa [hx] using u⟩
  rintro (rfl|⟨rfl,u⟩)
  · exact (profile k).ker.zero_mem
  apply LinearMap.mem_ker.mpr
  funext i
  simp [profile,u,double]

theorem evenAxes (h : (k : F) = 0) :
    finrank F (profile k).ker = 0 ∧ finrank F (profile k).range = k := by
  have e : (profile k).ker = ⊥ := by
    ext x
    rw [radical]; simp [h]
  have n := (profile k).finrank_range_add_finrank_ker
  rw [e,finrank_bot,add_zero,finrank_pi,Fintype.card_fin] at n
  exact ⟨Submodule.finrank_eq_zero.mpr e,n⟩

theorem oddAxes (h : (k : F) = 1) (u : 0 < k) :
    finrank F (profile k).ker = 1 ∧ finrank F (profile k).range = k-1 := by
  have e : (profile k).ker = F ∙ (1 : U k) := by
    ext x
    rw [radical,Submodule.mem_span_singleton]
    constructor
    · rintro (rfl|⟨rfl,_⟩)
      · exact ⟨0,zero_smul _ _⟩
      exact ⟨1,one_smul _ _⟩
    rintro ⟨c,rfl⟩
    rcases binary c with t|t
    · exact Or.inl (by rw [t,zero_smul])
    exact Or.inr ⟨by rw [t,one_smul],h⟩
  have ne : (1 : U k) ≠ 0 := fun he => one_ne_zero (α:=F) (congrFun he ⟨0,u⟩)
  have line : finrank F (profile k).ker = 1 := by rw [e,finrank_span_singleton ne]
  have n := (profile k).finrank_range_add_finrank_ker
  rw [line,finrank_pi,Fintype.card_fin] at n
  exact ⟨line,by omega⟩

theorem lowRadicals :
    (finrank F (profile 2).ker = 0 ∧ finrank F (profile 2).range = 2) ∧
    (finrank F (profile 4).ker = 0 ∧ finrank F (profile 4).range = 4) ∧
    (finrank F (profile 5).ker = 1 ∧ finrank F (profile 5).range = 4) :=
  ⟨evenAxes (by decide),evenAxes (by decide),oddAxes (by decide) (by decide)⟩
end Reduction.Low
end

/-! ## Sharp bound and the binary plane -/
set_option autoImplicit false
namespace Reduction.Low
open Module Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] [FiniteDimensional F V]

theorem grow (B : LinearMap.BilinForm F V) (alt : B.IsAlt)
    (nd : ∀ x, (∀ y, B x y = 0) → x = 0)
    (A : Submodule F V) (silent : ∀ x ∈ A, ∀ y ∈ A, B x y = 0)
    (small : 2 * finrank F A < finrank F V) :
    ∃ P : Submodule F V, finrank F A < finrank F P ∧
      ∀ x ∈ P, ∀ y ∈ P, B x y = 0 := by
  have n : B.Nondegenerate := ⟨nd,fun x h => nd x (fun y => (symm alt x y).trans (h y))⟩
  have escape : ¬ B.orthogonal A ≤ A := by
    intro t
    have q := Submodule.finrank_mono t
    rw [LinearMap.BilinForm.finrank_orthogonal n] at q
    omega
  obtain ⟨u,hu,nu⟩ := Set.not_subset.mp escape
  let P := A ⊔ (F ∙ u)
  have l : A < P := lt_of_le_not_ge le_sup_left (fun g =>
    nu (g (Submodule.mem_sup_right (Submodule.mem_span_singleton_self u))))
  refine ⟨P,Submodule.finrank_lt_finrank_of_lt l,?_⟩
  intro x hx y hy
  obtain ⟨a,ha,v,hv,rfl⟩ := Submodule.mem_sup.mp hx
  obtain ⟨b,hb,w,hw,rfl⟩ := Submodule.mem_sup.mp hy
  obtain ⟨s,rfl⟩ := Submodule.mem_span_singleton.mp hv
  obtain ⟨t,rfl⟩ := Submodule.mem_span_singleton.mp hw
  have eq := LinearMap.BilinForm.mem_orthogonal_iff.mp hu
  simp only [map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,silent a ha b hb,
    eq a ha,symm alt u b,eq b hb,alt.self_eq_zero,smul_zero,add_zero]

theorem maximum (B : LinearMap.BilinForm F V) (alt : B.IsAlt)
    (nd : ∀ x, (∀ y, B x y = 0) → x = 0) :
    ∃ A : Submodule F V, finrank F A = finrank F V / 2 ∧
      ∀ x ∈ A, ∀ y ∈ A, B x y = 0 := by
  suffices h : ∀ n : ℕ, ∀ P : Submodule F V,
      (∀ x ∈ P, ∀ y ∈ P, B x y = 0) → finrank F V - finrank F P = n →
      ∃ A : Submodule F V, finrank F A = finrank F V / 2 ∧
        ∀ x ∈ A, ∀ y ∈ A, B x y = 0 from
    h _ ⊥ (by simp) rfl
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro P s e
    by_cases p : 2 * finrank F P < finrank F V
    · obtain ⟨Q,q,t⟩ := grow B alt nd P s p
      exact ih _ (show finrank F V - finrank F Q < n by omega) Q t rfl
    have := halfBound B alt nd P s
    exact ⟨P,by omega,s⟩
end Reduction.Low

namespace Reduction.Low
open Module Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] [FiniteDimensional F V]

theorem positiveTwo (B : LinearMap.BilinForm F V) (alt : B.IsAlt)
    (nd : ∀ x, (∀ y, B x y = 0) → x = 0) (d : finrank F V = 2)
    (x y : V) (nx : x ≠ 0) (ny : y ≠ 0) (ne : x ≠ y) : B x y = 1 := by
  apply (binary _).resolve_left
  intro h
  have n : B.Nondegenerate := ⟨nd,fun u k => nd u (fun v => (symm alt u v).trans (k v))⟩
  have e : (F ∙ x) = B.orthogonal (F ∙ x) := by
    apply Submodule.eq_of_le_of_finrank_le
    · intro a ha
      apply LinearMap.BilinForm.mem_orthogonal_iff.mpr
      intro b hb
      obtain ⟨u,rfl⟩ := Submodule.mem_span_singleton.mp ha
      obtain ⟨v,rfl⟩ := Submodule.mem_span_singleton.mp hb
      simp [LinearMap.smul_apply,alt.self_eq_zero]
    rw [LinearMap.BilinForm.finrank_orthogonal n,finrank_span_singleton nx,d]
  have hy : y ∈ F ∙ x := by
    rw [e]
    apply LinearMap.BilinForm.mem_orthogonal_iff.mpr
    intro z hz
    obtain ⟨s,rfl⟩ := Submodule.mem_span_singleton.mp hz
    simp [LinearMap.smul_apply,h]
  obtain ⟨s,rfl⟩ := Submodule.mem_span_singleton.mp hy
  rcases binary s with p|p
  · exact ny (by rw [p,zero_smul])
  exact ne (by rw [p,one_smul])

theorem triangleTwo (B : LinearMap.BilinForm F V) (alt : B.IsAlt)
    (nd : ∀ x, (∀ y, B x y = 0) → x = 0) (d : finrank F V = 2) :
    Nat.card {x : V // x ≠ 0} = 3 ∧ ∀ x y : {x : V // x ≠ 0},
      B x.val y.val = 1 ↔ x ≠ y := by
  classical
  let : Finite V := Module.finite_of_finite F
  let : Fintype V := Fintype.ofFinite V
  constructor
  · have c : Fintype.card V = Fintype.card F ^ finrank F V := by
      rw [Fintype.card_congr (Module.finBasis F V).equivFun.toEquiv, Fintype.card_fun,Fintype.card_fin]
    rw [d,show Fintype.card F = 2 by exact ZMod.card 2] at c
    rw [Nat.card_eq_fintype_card,Fintype.card_subtype_compl (fun x : V => x=0),c]
    simp
  intro x y
  constructor
  · rintro p rfl
    rw [alt.self_eq_zero] at p
    exact zero_ne_one p
  intro p
  exact positiveTwo B alt nd d x.val y.val x.property y.property (fun g => p (Subtype.ext g))
end Reduction.Low

/-! ## Two coherent sections in dimension four -/
set_option autoImplicit false
noncomputable section
namespace RankFour
open Otherness.Return Twisted
abbrev X := F × F × F × F
abbrev N := Fin 6
def mark : N → X := ![(0,0,0,0),(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1),(1,1,1,1)]
def edge (i j : N) := mark i + mark j
def form : Form X := LinearMap.mk₂ F (fun x y =>
  x.1*(y.2.1+y.2.2.1+y.2.2.2) + x.2.1*(y.1+y.2.2.1+y.2.2.2) +
  x.2.2.1*(y.1+y.2.1+y.2.2.2) + x.2.2.2*(y.1+y.2.1+y.2.2.1))
  (by intros; simp only [Prod.fst_add, Prod.snd_add,add_mul]; ac_rfl)
  (by intros; simp only [Prod.smul_fst,Prod.smul_snd,smul_eq_mul,mul_add,mul_assoc])
  (by intros; simp only [Prod.fst_add,Prod.snd_add,mul_add]; ac_rfl)
  (by intros; simp only [Prod.smul_fst,Prod.smul_snd,smul_eq_mul,mul_add]; simp only [mul_left_comm])
set_option maxRecDepth 20000
set_option maxHeartbeats 4000000
theorem dim : Module.finrank F X = 4 := by
  simp only [X,Module.finrank_prod,Module.finrank_self]
theorem alt : form.IsAlt := by
  exact (by decide +kernel : ∀ x : X, form x x = 0)
theorem nd : ∀ x, (∀ y, form x y = 0) → x = 0 := by decide +kernel
theorem allEdges : ∀ x : X, x ≠ 0 → ∃ i j, i ≠ j ∧ x = edge i j := by decide +kernel

theorem actMark : ∀ i j k : N, turn form (edge i j) (mark k) =
    edge (Equiv.swap i j k) (Equiv.swap i j 0) := by decide +kernel

theorem endpoint : ∀ i j k l : N, edge i j = edge k l → i ≠ j → i = k ∨ i = l := by
  decide +kernel

theorem modelExists : ∃ D : Model X (X × F × F), D.B = form := plane_exists form alt nd
end RankFour
end

set_option autoImplicit false
noncomputable section
namespace RankFour
open Otherness.Return Twisted
abbrev E := X × F × F
def D : Model X E := modelExists.choose
theorem formD : D.B = form := modelExists.choose_spec
def Tracks (g : Aut X) (p : Equiv.Perm N) := ∀ i j, g (edge i j) = edge (p i) (p j)
theorem tracksMul {g h : Aut X} {p q : Equiv.Perm N}
    (u : Tracks g p) (v : Tracks h q) : Tracks (g*h) (p*q) := by
  intro i j
  rw [mul_apply_eq_comp,v,u]; rfl

theorem tracksSwap (i j : N) : Tracks (D.base (edge i j)) (Equiv.swap i j) := by
  intro k l
  have w (s : N) : D.base (edge i j) (mark s) = edge (Equiv.swap i j s) (Equiv.swap i j 0) := by
    change turn D.B (edge i j) (mark s) = _
    rw [formD,actMark]
  change D.base _ (mark k + mark l) = _
  rw [map_add,w,w]
  unfold edge
  rw [add_add_add_comm,double,add_zero]

theorem enough : ∀ i : N, ∃ j k, i ≠ j ∧ i ≠ k ∧ j ≠ k := by decide +kernel

theorem tracksUnique {g : Aut X} {p q : Equiv.Perm N} (u : Tracks g p) (v : Tracks g q) :
    p = q := by
  apply Equiv.ext
  intro i
  obtain ⟨j,k,a,b,c⟩ := enough i
  have step (s : N) (n : i ≠ s) := endpoint (p i) (p s) (q i) (q s)
    ((u i s).symm.trans (v i s)) (p.injective.ne n)
  rcases step j a with h|h
  · exact h
  rcases step k b with t|t
  · exact t
  exact (c (q.injective (h.symm.trans t))).elim

theorem tracksExist (g : D.Sp) : ∃ p, Tracks g.val p := by
  refine SP.genSp D.B D.alt (symm D.alt) D.nd (fun f => ∃ p, Tracks f p)
    ⟨1,fun _ _ => rfl⟩ ?_ g.val g.property
  rintro f t v n m ⟨p,w⟩
  have e : t = D.base v := LinearEquiv.ext m
  subst t
  obtain ⟨i,j,_,rfl⟩ := allEdges v n
  exact ⟨_,tracksMul (tracksSwap i j) w⟩
def perm : D.Sp →* Equiv.Perm N where
  toFun g := (tracksExist g).choose
  map_one' := tracksUnique (tracksExist 1).choose_spec (show Tracks 1 1 from fun _ _ => rfl)
  map_mul' g h := tracksUnique (tracksExist (g*h)).choose_spec
    (tracksMul (tracksExist g).choose_spec (tracksExist h).choose_spec)
def sgn : D.Sp →* ℤˣ := Equiv.Perm.sign.comp perm
theorem turnSign (x : X) (n : x ≠ 0) : sgn (D.τ x) = -1 := by
  obtain ⟨i,j,t,rfl⟩ := allEdges x n
  have e : perm (D.τ (edge i j)) = Equiv.swap i j :=
    tracksUnique (tracksExist _).choose_spec (tracksSwap i j)
  change Equiv.Perm.sign (perm _) = _
  rw [e,Equiv.Perm.sign_swap t]

def twist (g : D.Sp) : Aut E := if sgn g = 1 then 1 else D.Z
theorem twistMul (g h : D.Sp) : twist (g*h) = twist g * twist h := by
  unfold twist
  rcases Int.units_eq_one_or (sgn g) with a|a <;>
    rcases Int.units_eq_one_or (sgn h) with b|b <;>
    simp [map_mul,a,b,D.Z_sq,show (-1:ℤˣ) ≠ 1 by decide]

theorem twistComm (g h : D.Sp) : D.sectionHom g * twist h = twist h * D.sectionHom g := by
  unfold twist
  split
  · rw [one_mul,mul_one]
  · exact D.central (D.spec g).1

def ordinary : D.Sp →* Aut E where
  toFun g := twist g * D.sectionHom g
  map_one' := by simp [twist]
  map_mul' g h := by
    rw [twistMul,map_mul,mul_assoc,mul_assoc,← mul_assoc (D.sectionHom g),twistComm,mul_assoc]

theorem ordinaryLift : D.IsLift ordinary := by
  intro g
  apply (D.centralExtension g _).mpr
  change twist g * D.sectionHom g = _ ∨ twist g * D.sectionHom g = _
  unfold twist
  split
  · left; rw [one_mul]
  · right; rfl

theorem ordinaryRule (x : X) (n : x ≠ 0) : ordinary (D.τ x) = D.raw x := by
  change twist _ * D.sectionHom (D.τ x) = _
  rw [D.onTurns,twist,turnSign x n,ite_eq_right (by decide : (-1:ℤˣ) ≠ 1)]
  unfold Model.L
  rw [D.raw_comm,← mul_assoc,D.Z_sq,one_mul]
end RankFour
end

set_option autoImplicit false
noncomputable section
namespace RankFour
open Otherness.Return Twisted
abbrev Action := D.Sp →* Aut E
theorem pop (ρ : Action) : D.OnPopulation ρ ↔ D.IsLift ρ := by
  constructor
  · intro h g
    have o : ∃ a b : X, form a b = 0 ∧ a ≠ 0 ∧ b ≠ 0 ∧ a+b ≠ 0 :=
      ⟨(1,0,0,0),(0,1,1,0),by decide⟩
    obtain ⟨a,b,ab,na,nb,nab⟩ := o
    rw [← formD] at ab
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

theorem generated (ρ σ : Action) (e : ∀ x : X, x ≠ 0 → ρ (D.τ x) = σ (D.τ x)) :
    ρ = σ := by
  apply MonoidHom.ext
  intro g
  let P : Aut X → Prop := fun f => ∀ u : D.Sp, u.val = f → ρ u = σ u
  have i : P 1 := by
    intro u eu
    have t : u = 1 := Subtype.ext eu
    rw [t,map_one,map_one]
  have step (f t : Aut X) (v : X) (nv : v ≠ 0) (ht : ∀ x, t x = x + D.B x v • v)
      (ih : P f) : P (t*f) := by
    have et : t = (D.τ v).val := LinearEquiv.ext ht
    intro u eu
    let w := (D.τ v)⁻¹ * u
    have ew : w.val = f := by
      change (D.τ v).val⁻¹ * u.val = f
      rw [eu,et,inv_mul_cancel_left]
    have ww : u = D.τ v * w := (mul_inv_cancel_left _ _).symm
    rw [ww,map_mul ρ (D.τ v) w,map_mul σ (D.τ v) w,ih w ew,e _ nv]
  exact SP.genSp D.B D.alt (symm D.alt) D.nd P i step g.val g.property g rfl

theorem exactlyTwo (ρ : Action) : D.OnPopulation ρ ↔ ρ = ordinary ∨ ρ = D.sectionHom := by
  rw [pop]
  constructor
  · intro h
    by_cases k : ∃ x : X, x ≠ 0 ∧ ρ (D.τ x) = D.raw x
    · obtain ⟨x,nx,p⟩ := k
      left
      apply generated
      intro y ny
      obtain ⟨g,rfl⟩ := D.transitive x y nx ny
      exact (D.ordinaryConjugates h x p g).trans (ordinaryRule _ ny).symm
    right
    apply generated
    intro x nx
    rcases D.atMostTwo (D.rawCover x) (h (D.τ x)) with u|u
    · exact (k ⟨x,nx,u⟩).elim
    rw [D.onTurns,Model.L,D.raw_comm,u]
  rintro (rfl|rfl)
  · exact ordinaryLift
  · exact fun g => (D.spec g).1

def axis : X := (1,0,0,0)
def probe (ρ : Action) := D.Ω (ρ (D.τ axis) D.e) D.e
theorem probeDiff : probe D.sectionHom = probe ordinary + 1 := by
  unfold probe
  rw [ordinaryRule axis (by decide),D.onTurns,Model.L,mul_apply_eq_comp,
    show D.Z D.e = D.e + D.r from hit D.er,map_add,D.raw_r,map_add,LinearMap.add_apply,
    symm D.altE D.r D.e,D.er]

theorem separate : probe ordinary ≠ probe D.sectionHom := by
  rw [probeDiff]
  exact fun h => one_ne_zero (add_eq_left.mp h.symm)
theorem distinct : ordinary ≠ D.sectionHom := fun h => separate (congrArg probe h)

abbrev Candidates := {ρ : Action // D.OnPopulation ρ}
def record (ρ : Candidates) := fun (g : D.Sp) (x : X) => ρ.val g (D.sec x)
def o : Candidates := ⟨ordinary,(exactlyTwo _).mpr (.inl rfl)⟩
def t : Candidates := ⟨D.sectionHom,(exactlyTwo _).mpr (.inr rfl)⟩
theorem blind : record o = record t := by
  funext g x
  exact (ordinaryLift g).act x |>.trans ((D.spec g).1.act x).symm
def Rec {Y : Type} (f : Candidates → Y) :=
  ∃ d : {y // ∃ x, f x = y} → Action, ∀ x, d ⟨f x,x,rfl⟩ = x.val

theorem collision : ¬ Rec record := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => distinct (h o t blind)
theorem repair {Y : Type} (p : Action → Y) :
    Rec (fun x => (record x,p x.val)) ↔ p ordinary ≠ p D.sectionHom := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact distinct (h o t (Prod.ext blind e))
  intro h x y e
  have f : p x.val = p y.val := congrArg Prod.snd e
  rcases (exactlyTwo _).mp x.property with a|a <;>
    rcases (exactlyTwo _).mp y.property with b|b <;>
    rw [a,b] at f ⊢ <;> first | exact (h f).elim | exact (h f.symm).elim
theorem oneBit : Rec (fun x => (record x,probe x.val)) := (repair probe).mpr separate
end RankFour
end

/-! ## The signed turn and the central commutator -/
set_option autoImplicit false
namespace Signed
open Obelisk.BinarySign
variable {n : ℕ}
def bump (p : Fin 4) (a : Word n) : Word n := ⟨a.x,a.z,a.p+p⟩
def skew (a b : Word n) : Bool := dot a.z b.x ^^ dot b.z a.x
def Iw (n : ℕ) : Word n := ⟨fun _ => false,fun _ => false,0⟩
def label (a : Word n) := (a.x,a.z)
def axis (a : Word n) : Prop := a.mul a = Iw n
def cliff (a w : Word n) : Word n := if skew w a then bump 1 (w.mul a) else w

theorem extW {u v : Word n} (x : u.x = v.x) (z : u.z = v.z) (p : u.p = v.p) : u = v := by
  cases u; cases v; congr

theorem skew_mul (a b c : Word n) : skew (a.mul b) c = (skew a c ^^ skew b c) := by
  unfold skew Word.mul
  simp only [dot_left,dot_right]
  exact xor_shuffle _ _ _ _

theorem skew_swap (a b : Word n) : skew a b = skew b a := Bool.xor_comm _ _
theorem skew_self (a : Word n) : skew a a = false := by simp [skew]
theorem bump_mul (p q : Fin 4) (a b : Word n) :
    (bump p a).mul (bump q b) = bump (p+q) (a.mul b) := by
  refine extW ?_ ?_ ?_
  · rfl
  · rfl
  simp only [bump,Word.mul]
  ac_rfl
theorem bump_bump (p q : Fin 4) (a : Word n) :
    bump p (bump q a) = bump (q+p) a := by
  refine extW ?_ ?_ ?_
  · rfl
  · rfl
  exact add_assoc _ _ _
theorem bump_zero (a : Word n) : bump 0 a = a := by
  refine extW ?_ ?_ ?_
  · rfl
  · rfl
  exact add_zero _
theorem bump_left (p : Fin 4) (a b : Word n) :
    (bump p a).mul b = bump p (a.mul b) := by simpa only [bump_zero,add_zero] using bump_mul p 0 a b
theorem bump_right (p : Fin 4) (a b : Word n) :
    a.mul (bump p b) = bump p (a.mul b) := by simpa only [bump_zero,zero_add] using bump_mul 0 p a b
theorem zero_dot (x : Mask n) : dot (fun _ => false) x = false := by
  induction n with
  | zero => rfl
  | succ n ih => simp [dot,crossing_eq_and,ih]
theorem unitL (a : Word n) : (Iw n).mul a = a := by
  apply extW
  · funext i; simp [Word.mul,Iw,Obelisk.BinarySign.xor]
  · funext i; simp [Word.mul,Iw,Obelisk.BinarySign.xor]
  · simp [Word.mul,Iw,zero_dot,phase]
theorem unitR (a : Word n) : a.mul (Iw n) = a := by
  apply extW
  · funext i; simp [Word.mul,Iw,Obelisk.BinarySign.xor]
  · funext i; simp [Word.mul,Iw,Obelisk.BinarySign.xor]
  · simp [Word.mul,Iw,dot_symm a.z,zero_dot,phase]

theorem commuteSign (a b : Word n) : a.mul b = bump (phase (skew a b)) (b.mul a) := by
  apply extW
  · funext i; exact Bool.xor_comm _ _
  · funext i; exact Bool.xor_comm _ _
  · exact (by decide +kernel : ∀ p q : Fin 4, ∀ u v : Bool,
      p+q+phase u = q+p+phase v+phase (u ^^ v)) a.p b.p (dot a.z b.x) (dot b.z a.x)

theorem central_minus (w : Word n) :
    (bump 2 (Iw n)).mul w = w.mul (bump 2 (Iw n)) ∧
    ((bump 2 (Iw n)).mul w).mul (bump 2 (Iw n)) = w := by
  rw [bump_left,bump_right,unitL,unitR,bump_right,bump_left,unitR,bump_bump,
    show (2:Fin 4)+2=0 by decide,bump_zero]
  exact ⟨rfl,rfl⟩

theorem conjugate (r w : Word n) (hr : axis r) :
    (r.mul w).mul r = bump (phase (skew r w)) w := by
  rw [commuteSign r w,bump_left,grouping,show r.mul r = Iw n from hr,unitR]
theorem cliff_square (r w : Word n) (hr : axis r) :
    cliff r (cliff r w) = bump (phase (skew w r)) w := by
  by_cases h : skew w r = true
  · have k : skew (bump 1 (w.mul r)) r = true := by
      change skew (w.mul r) r = true
      rw [skew_mul,skew_self,h]; rfl
    simp only [cliff,h,k,ite_true,bump_left,bump_bump,grouping,show r.mul r = Iw n from hr,unitR]
    rfl
  · simp [cliff,h,phase,bump_zero]

theorem cliff_mul (r a b : Word n) (hr : axis r) :
    cliff r (a.mul b) = (cliff r a).mul (cliff r b) := by
  have swap := commuteSign r b
  rw [skew_swap r b] at swap
  have rs : r.mul r = Iw n := hr
  unfold cliff
  rw [skew_mul]
  cases ha : skew a r <;> cases hb : skew b r <;> simp only [hb] at swap <;>
    simp only [Bool.false_xor,Bool.true_xor,Bool.not_false,Bool.not_true,
      Bool.false_eq_true,ite_false,ite_true]
  · rw [bump_right,grouping]
  · rw [bump_left,grouping a r b,swap,show phase false = 0 by rfl,bump_zero,grouping]
  · rw [bump_mul,← grouping (a.mul r) b r,grouping a r b,swap,
      bump_right,bump_left,bump_bump,grouping a,grouping b,rs,unitR]
    exact (bump_zero _).symm

theorem cliff_pair (r w t : Word n) :
    skew (cliff r w) t = (skew w t ^^ (skew w r && skew r t)) := by
  cases h : skew w r
  · simp [cliff,h]
  · simp only [cliff,h,ite_true]
    change skew (w.mul r) t = _
    simp [skew_mul]

theorem cliff_label (r w : Word n) :
    label (cliff r w) = if skew w r then
      (Obelisk.BinarySign.xor w.x r.x,Obelisk.BinarySign.xor w.z r.z) else label w := by
  unfold cliff
  split <;> rfl

theorem central_commutator (a b : Word n) (ha : axis a) (hb : axis b) :
    ((a.mul b).mul a).mul b = bump (phase (skew a b)) (Iw n) := by
  rw [conjugate _ _ ha,bump_left,show b.mul b = Iw n from hb]

theorem exact_probe (a r w t : Word n) (orth : skew r a = false) :
    skew (cliff a (cliff r w)) t =
      (skew (cliff a w) t ^^ (skew w r && skew r t)) := by
  rw [cliff_pair,cliff_pair,cliff_pair,orth,cliff_pair]
  cases skew w t <;> cases skew w r <;> cases skew r t <;>
    cases skew w a <;> cases skew a t <;> decide

theorem silent (a r w : Word n) (h : skew w r = false) :
    cliff a (cliff r w) = cliff a w := by rw [show cliff r w = w by simp [cliff,h]]

theorem separates (a r e : Word n) (orth : skew r a = false) (paired : skew e r = true) :
    skew (cliff a (cliff r e)) e ≠ skew (cliff a e) e := by
  rw [exact_probe _ _ _ _ orth,skew_swap r e,paired]
  cases skew (cliff a e) e <;> decide

theorem cliff_four (r w : Word n) (hr : axis r) :
    cliff r (cliff r (cliff r (cliff r w))) = w := by
  rw [cliff_square _ _ hr,cliff_square _ _ hr]
  change bump (phase (skew w r)) (bump (phase (skew w r)) w) = w
  rw [bump_bump,show phase (skew w r) + phase (skew w r) = 0 by
    cases skew w r <;> decide,bump_zero]

theorem cliff_auto (r : Word n) (hr : axis r) :
    Function.Bijective (cliff r) ∧ ∀ a b, cliff r (a.mul b) = (cliff r a).mul (cliff r b) := by
  refine ⟨⟨?_,fun w => ⟨_,cliff_four r w hr⟩⟩,fun a b => cliff_mul r a b hr⟩
  intro a b h
  exact (cliff_four r a hr).symm.trans ((congrArg (fun x => cliff r (cliff r (cliff r x))) h).trans
    (cliff_four r b hr))

theorem phase_ne (w : Word n) : bump 2 w ≠ w := by
  intro h
  have k : w.p+2 = w.p := congrArg SignedWord.p h
  exact (by decide : (2:Fin 4) ≠ 0) (add_eq_left.mp k)

theorem notScalar (r e : Word n) (paired : skew e r = true) :
    cliff r e ≠ ((bump 2 (Iw n)).mul e).mul (bump 2 (Iw n)) := by
  rw [(central_minus e).2]
  intro h
  have k := cliff_pair r e e
  rw [h,skew_self,skew_swap r e,paired] at k
  contradiction

theorem phaseBridge (r e : Word n) (hr : axis r) (he : axis e) (p : skew e r = true) :
    ((e.mul r).mul e).mul r = bump 2 (Iw n) ∧
    cliff r (cliff r e) = bump 2 e ∧ cliff r e ≠ e := by
  rw [central_commutator _ _ he hr,cliff_square _ _ hr,p]
  exact ⟨rfl,rfl,by simpa only [(central_minus e).2] using notScalar r e p⟩

theorem differs_iff (a r w t : Word n) (orth : skew r a = false) :
    skew (cliff a (cliff r w)) t ≠ skew (cliff a w) t ↔
      skew w r = true ∧ skew r t = true := by
  rw [exact_probe _ _ _ _ orth]
  cases skew (cliff a w) t <;> cases skew w r <;> cases skew r t <;> decide

def chooseLift (a r w : Word n) (b : Bool) : Word n :=
  if b then cliff a (cliff r w) else cliff a w

def Rec {Y : Type} (read : Bool → Y) :=
  ∃ d : {y // ∃ b, read b = y} → Bool, ∀ b, d ⟨read b,b,rfl⟩ = id b

theorem probeCriterion (a r w t : Word n) (orth : skew r a = false) :
    Rec (fun b => skew (chooseLift a r w b) t) ↔ skew w r = true ∧ skew r t = true := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres,← differs_iff a r w t orth]
  constructor
  · intro h p
    exact (by decide : true ≠ false) (h true false p)
  intro h x y k
  cases x <;> cases y <;> first | rfl | exact (h k).elim | exact (h k.symm).elim

theorem silentCollision (a r : Word n) :
    ¬ Rec (fun b => fun w : {w : Word n // skew w r = false} => chooseLift a r w.val b) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => (by decide : true ≠ false) (h true false (funext fun w => silent a r w.val w.property))

theorem oneBit (a r e : Word n) (orth : skew r a = false) (p : skew e r = true) :
    Rec (fun b => skew (chooseLift a r e b) e) :=
  (probeCriterion _ _ _ _ orth).mpr ⟨p,(skew_swap r e).trans p⟩
end Signed

namespace Signed
open Obelisk.BinarySign
variable {n : ℕ}

theorem cliff_order (r e : Word n) (hr : axis r) (p : skew e r = true) :
    cliff r (cliff r e) ≠ e ∧ cliff r (cliff r (cliff r (cliff r e))) = e := by
  rw [cliff_four r e hr,cliff_square _ _ hr,p]
  exact ⟨phase_ne _,rfl⟩

theorem cliff_scalars (r : Word n) (p : Fin 4) : cliff r (bump p (Iw n)) = bump p (Iw n) := by
  have h : skew (bump p (Iw n)) r = false := by
    change (dot (fun _ => false) r.x ^^ dot r.z (fun _ => false)) = false
    rw [dot_symm r.z,zero_dot,zero_dot]; rfl
  simp [cliff,h]

def xword (x : Mask 4) : Word 4 := ⟨x,fun _ => false,0⟩
def zword (z : Mask 4) : Word 4 := ⟨fun _ => false,z,0⟩
def radical : Word 4 := xword ![false,false,false,true]
def axes : List (Word 4) := [
  xword ![true,false,false,true], xword ![false,true,false,true],
  xword ![true,true,false,true], xword ![false,false,true,true],
  xword ![true,false,true,true], xword ![false,true,true,true],
  xword ![true,true,true,true]]
def gate7 (p : Fin 4) (a w : Word 4) : Word 4 :=
  cliff a (if skew w radical then bump p (w.mul radical) else w)
def signedSeven (p : Fin 4) (w : Word 4) := axes.foldr (gate7 p) w

def data (w : Word 4) := (w.x,w.z,w.p)
theorem dataInj : Function.Injective data := by
  intro a b h
  have e := Prod.mk.inj h
  exact extW e.1 (Prod.mk.inj e.2).1 (Prod.mk.inj e.2).2
set_option maxHeartbeats 6000000 in
set_option maxRecDepth 10000 in
theorem ztest : ∀ z : Mask 4,
    data (signedSeven 1 (zword z)) = data (bump (phase (z 3)) (zword z)) ∧
    data (signedSeven 3 (zword z)) = data (zword z) := by decide +kernel
end Signed

namespace Signed
open Obelisk.BinarySign
variable {n : ℕ}
theorem negAxis (r w : Word n) : cliff (bump 2 r) w =
    if skew w r then bump 3 (w.mul r) else w := by
  unfold cliff
  rw [show skew w (bump 2 r) = skew w r from rfl,bump_right,bump_bump]
  rfl
theorem same_binary (r w : Word n) :
    label (cliff (bump 2 r) w) = label (cliff r w) := by
  rw [negAxis,cliff]
  split <;> rfl

theorem xquiet (x y : Mask 4) (p : Fin 4) :
    skew (bump p (xword x)) (xword y) = false := by
  change (dot (fun _ => false) y ^^ dot (fun _ => false) x) = false
  rw [zero_dot,zero_dot]; rfl
theorem quietMul (a u v : Word n) (p : Fin 4) (quiet : skew u a = false) :
    (if skew (u.mul v) a then bump p ((u.mul v).mul a) else u.mul v) =
      u.mul (if skew v a then bump p (v.mul a) else v) := by
  rw [skew_mul,quiet,Bool.false_xor,grouping]
  split
  · exact (bump_right _ _ _).symm
  · rfl

theorem throughSeven (x : Mask 4) (p k : Fin 4) (w : Word 4) :
    signedSeven k ((bump p (xword x)).mul w) =
    (bump p (xword x)).mul (signedSeven k w) := by
  have inside : ∀ a ∈ axes, ∃ y, a = xword y := by
    simp only [axes,List.mem_cons,List.not_mem_nil,or_false]
    intro a h
    rcases h with h|h|h|h|h|h|h <;> subst a <;> exact ⟨_,rfl⟩
  unfold signedSeven
  generalize axes = l at *
  induction l with
  | nil => rfl
  | cons a l ih =>
    obtain ⟨y,rfl⟩ := inside a (List.mem_cons_self ..)
    rw [List.foldr_cons,List.foldr_cons,ih (fun b hb => inside b (List.mem_cons_of_mem _ hb))]
    unfold gate7
    rw [quietMul radical _ _ _ (xquiet _ _ _)]
    exact quietMul _ _ _ 1 (xquiet _ _ _)

theorem decompose (w : Word 4) : (bump w.p (xword w.x)).mul (zword w.z) = w := by
  apply extW
  · funext i; simp [Word.mul,bump,xword,zword,Obelisk.BinarySign.xor]
  · funext i; simp [Word.mul,bump,xword,zword,Obelisk.BinarySign.xor]
  · simp [Word.mul,bump,xword,zword,zero_dot,phase]

/-- All phases and all 256 labels of the concrete rank-six completion.
The sign of the supplied radical axis changes the signed answer. -/
theorem signedSevenLaw (w : Word 4) :
    signedSeven 1 w = bump (phase (w.z 3)) w ∧ signedSeven 3 w = w := by
  have t (k : Fin 4) : signedSeven k w =
      (bump w.p (xword w.x)).mul (signedSeven k (zword w.z)) :=
    (congrArg (signedSeven k) (decompose w).symm).trans (throughSeven _ _ _ _)
  rw [t 1,t 3,dataInj (ztest w.z).1,dataInj (ztest w.z).2,bump_right,decompose]
  exact ⟨rfl,rfl⟩

def mode (b : Bool) := if b then (1:Fin 4) else 3
def partner4 := zword ![false,false,false,true]
theorem signedSevenCollision : ¬ Rec (fun b => fun w : Word 4 => label (signedSeven (mode b) w)) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  apply (by decide : true ≠ false)
  apply h true false
  funext w
  change label (signedSeven 1 w) = label (signedSeven 3 w)
  rw [(signedSevenLaw w).1,(signedSevenLaw w).2]; rfl
def readPhase (w : Word 4) : Bool := decide (w.p = 2)
def signRead (b : Bool) := readPhase (signedSeven (mode b) partner4)
theorem signRead_eq (b : Bool) : signRead b = b := by
  cases b
  · exact congrArg readPhase (signedSevenLaw partner4).2
  · exact congrArg readPhase (signedSevenLaw partner4).1
theorem signedSevenRepair : Rec signRead := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro b c e
  rwa [signRead_eq,signRead_eq] at e
end Signed

namespace Signed
open Obelisk.BinarySign
variable {n : ℕ}

/-- Even a perfect binary involution can fail the signed involution law.
These hypotheses are invariant under changing the signs of either axis. -/
theorem involutionDefect (a r w : Word n) (ha : axis a) (orth : skew r a = false)
    (silentIn : skew w r = false) (hit : skew w a = true) :
    cliff a (cliff r (cliff a (cliff r w))) = bump 2 w ∧ bump 2 w ≠ w := by
  have s : skew (cliff a w) r = false := by
    rw [cliff_pair,skew_swap a r,orth,silentIn,hit]; rfl
  rw [silent _ _ _ silentIn,silent _ _ _ s,cliff_square _ _ ha,hit]
  exact ⟨rfl,phase_ne _⟩

theorem negativeAxis (a : Word n) (ha : axis a) : axis (bump 2 a) := by
  unfold axis at *
  rw [bump_mul,ha,show (2:Fin 4)+2 = 0 by decide,bump_zero]

theorem signChoiceDefect (a r w : Word n) (ha : axis a) (orth : skew r a = false)
    (silentIn : skew w r = false) (hit : skew w a = true) (p q : Bool) :
    let A := if p then bump 2 a else a
    let R := if q then bump 2 r else r
    cliff A (cliff R (cliff A (cliff R w))) ≠ w := by
  have h : ∀ u v : Word n, axis u → skew v u = false → skew w v = false →
      skew w u = true → cliff u (cliff v (cliff u (cliff v w))) ≠ w := by
    intro u v h1 h2 h3 h4
    rw [(involutionDefect u v w h1 h2 h3 h4).1]
    exact phase_ne _
  cases p <;> cases q
  · exact h a r ha orth silentIn hit
  · exact h a (bump 2 r) ha orth silentIn hit
  · exact h (bump 2 a) r (negativeAxis a ha) orth silentIn hit
  · exact h (bump 2 a) (bump 2 r) (negativeAxis a ha) orth silentIn hit
end Signed

namespace RankFour
open Otherness.Return Twisted SP
noncomputable section
/-- An even-displacement requirement on a single generator already singles
out the twisted action. This is a condition on the completed operators. -/
theorem evenSelection (ρ : Action) (h : D.OnPopulation ρ) :
    displacement (ρ (D.τ axis)) % 2 = 0 ↔ ρ = D.sectionHom := by
  rw [((D.displacementCharacter (D.τ axis) _ ((pop ρ).mp h _)).1)]
  constructor
  · intro e
    rcases (exactlyTwo ρ).mp h with eq|eq
    · subst ρ
      exact (separate (congrArg (fun g : Aut (X × F × F) => D.Ω (g D.e) D.e) e)).elim
    exact eq
  intro e
  rw [e]
end
end RankFour

namespace Reduction.Edge
open EdgeCollapse
variable {m : ℕ}
def coordinate (i : Fin m) (x : V m) : F := x.1 i
def difference (i j : Fin m) (x : V m) : F := x.1 i + x.1 j
def nonlinear (i j k : Fin m) (x : V m) : F := difference i j x * difference i k x

theorem withoutDescent (i : Fin m) :
    (∀ x y : V m, coordinate i (x+y) = coordinate i x + coordinate i y) ∧
    (∑ t, coordinate i (pair t)) = 1 ∧ coordinate i (r m) ≠ coordinate i 0 := by
  refine ⟨fun _ _ => rfl,?_,?_⟩
  · simp [coordinate,pair,axis]
  · exact one_ne_zero

theorem differenceInvariant (i j : Fin m) (x : V m) : difference i j (x+r m) = difference i j x := by
  change (x.1 i + 1) + (x.1 j + 1) = x.1 i + x.1 j
  rw [add_add_add_comm,twice,add_zero]

theorem withoutAdditivity (i j k : Fin m) (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k) :
    (∀ x : V m, nonlinear i j k (x+r m) = nonlinear i j k x) ∧
    (∑ t, nonlinear i j k (pair t)) = 1 := by
  constructor
  · intro x
    unfold nonlinear
    rw [differenceInvariant,differenceInvariant]
  have h (t : Fin m) : nonlinear i j k (pair t) = if t = i then 1 else 0 := by
    by_cases u : t = i
    · subst t
      simp [nonlinear,difference,pair,axis,ij,ik]
    by_cases v : t = j
    · subst t
      simp [nonlinear,difference,pair,axis,u,jk]
    simp [nonlinear,difference,pair,axis,u,v]
  simp [h]

theorem stripEdge (hm : 3 ≤ m) :
    (RowKilled m ↔ 4 ∣ 2*m) ∧
    (∃ f : V m → F, (∀ x y, f (x+y) = f x + f y) ∧ (∑ t, f (pair t)) ≠ 0) ∧
    (∃ f : V m → F, (∀ x, f (x+r m) = f x) ∧ (∑ t, f (pair t)) ≠ 0) := by
  let i : Fin m := ⟨0,by omega⟩
  let j : Fin m := ⟨1,by omega⟩
  let k : Fin m := ⟨2,by omega⟩
  obtain ⟨a,b,_⟩ := withoutDescent i
  obtain ⟨c,d⟩ := withoutAdditivity i j k (by simp [i,j]) (by simp [i,k]) (by simp [j,k])
  exact ⟨collectiveCollapse (by omega) (test m),
    ⟨_,a,b ▸ one_ne_zero⟩,⟨_,c,d ▸ one_ne_zero⟩⟩
end Reduction.Edge

/-! ## Axiom audit -/
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.grouping
#print axioms Twisted.Model.uniqueTwistedLift
#print axioms Reduction.Low.halfBound
#print axioms Reduction.Low.lowNoFlat
#print axioms Reduction.Low.readStar
#print axioms Reduction.Low.starPositive
#print axioms Reduction.Low.universal
#print axioms Reduction.Low.readAll
#print axioms Reduction.Low.radical
#print axioms Reduction.Low.evenAxes
#print axioms Reduction.Low.oddAxes
#print axioms Reduction.Low.lowRadicals
#print axioms Reduction.Low.grow
#print axioms Reduction.Low.maximum
#print axioms Reduction.Low.positiveTwo
#print axioms Reduction.Low.triangleTwo
#print axioms RankFour.dim
#print axioms RankFour.alt
#print axioms RankFour.nd
#print axioms RankFour.allEdges
#print axioms RankFour.actMark
#print axioms RankFour.endpoint
#print axioms RankFour.modelExists
#print axioms RankFour.formD
#print axioms RankFour.tracksMul
#print axioms RankFour.tracksSwap
#print axioms RankFour.enough
#print axioms RankFour.tracksUnique
#print axioms RankFour.tracksExist
#print axioms RankFour.turnSign
#print axioms RankFour.twistMul
#print axioms RankFour.twistComm
#print axioms RankFour.ordinaryLift
#print axioms RankFour.ordinaryRule
#print axioms RankFour.pop
#print axioms RankFour.generated
#print axioms RankFour.exactlyTwo
#print axioms RankFour.probeDiff
#print axioms RankFour.separate
#print axioms RankFour.distinct
#print axioms RankFour.blind
#print axioms RankFour.collision
#print axioms RankFour.repair
#print axioms RankFour.oneBit
#print axioms Signed.extW
#print axioms Signed.skew_mul
#print axioms Signed.skew_swap
#print axioms Signed.skew_self
#print axioms Signed.bump_mul
#print axioms Signed.bump_bump
#print axioms Signed.bump_zero
#print axioms Signed.bump_left
#print axioms Signed.bump_right
#print axioms Signed.zero_dot
#print axioms Signed.unitL
#print axioms Signed.unitR
#print axioms Signed.commuteSign
#print axioms Signed.central_minus
#print axioms Signed.conjugate
#print axioms Signed.cliff_square
#print axioms Signed.cliff_mul
#print axioms Signed.cliff_pair
#print axioms Signed.cliff_label
#print axioms Signed.central_commutator
#print axioms Signed.exact_probe
#print axioms Signed.silent
#print axioms Signed.separates
#print axioms Signed.cliff_four
#print axioms Signed.cliff_auto
#print axioms Signed.phase_ne
#print axioms Signed.notScalar
#print axioms Signed.phaseBridge
#print axioms Signed.differs_iff
#print axioms Signed.probeCriterion
#print axioms Signed.silentCollision
#print axioms Signed.oneBit
#print axioms Signed.cliff_order
#print axioms Signed.cliff_scalars
#print axioms Signed.dataInj
#print axioms Signed.ztest
#print axioms Signed.negAxis
#print axioms Signed.same_binary
#print axioms Signed.xquiet
#print axioms Signed.quietMul
#print axioms Signed.throughSeven
#print axioms Signed.decompose
#print axioms Signed.signedSevenLaw
#print axioms Signed.signedSevenCollision
#print axioms Signed.signRead_eq
#print axioms Signed.signedSevenRepair
#print axioms Signed.involutionDefect
#print axioms Signed.negativeAxis
#print axioms Signed.signChoiceDefect
#print axioms RankFour.evenSelection
#print axioms Reduction.Edge.withoutDescent
#print axioms Reduction.Edge.differenceInvariant
#print axioms Reduction.Edge.withoutAdditivity
#print axioms Reduction.Edge.stripEdge
