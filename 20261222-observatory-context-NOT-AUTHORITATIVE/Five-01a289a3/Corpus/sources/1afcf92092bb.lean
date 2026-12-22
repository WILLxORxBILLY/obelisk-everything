import Critical

/-! A single membership test for internal reproducibility.
Allowed axes include every charge that fails the test. The proof
does not assume a linear encoder, or that the axes are chosen adaptively. -/
set_option autoImplicit false
noncomputable section
namespace Outside
open Otherness.Return Module Submodule
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V} {J : Submodule F V} {S : Set V}

def inside (B : LinearMap.BilinForm F V) (J : Submodule F V) (x : V) : Prop :=
  x ∈ B.orthogonal J

def agrees (B : LinearMap.BilinForm F V) (J : Submodule F V) (S : Set V) :
    ℕ → V → V → Prop
  | 0, x, y => (inside B J x ↔ inside B J y)
  | n+1, x, y => agrees B J S n x y ∧
      ∀ q ∈ S, agrees B J S n (turn B q x) (turn B q y)

theorem inside_iff (B : LinearMap.BilinForm F V) (J : Submodule F V) {x q : V}
    (hx : inside B J x) (hq : ¬inside B J q) :
    inside B J (turn B q x) ↔ B x q = 0 := by
  rcases binary (B x q) with e|e
  · rw [miss e,e]
    exact iff_of_true hx rfl
  · rw [hit e,e]
    refine iff_of_false (fun h => hq ?_) one_ne_zero
    exact (B.orthogonal J).add_mem_iff_right hx |>.mp h

theorem one_inside (nd : B.Nondegenerate) (live : ∃ z, ¬inside B J z)
    (allowed : ∀ q, ¬inside B J q → q ∈ S) {x y : V} (hx : inside B J x)
    (e : agrees B J S 1 x y) : x = y := by
  rw [agrees] at e
  have hy := (show inside B J x ↔ inside B J y from e.1).mp hx
  have off (q : V) (hq : ¬inside B J q) : B x q = B y q := by
    have h : inside B J (turn B q x) ↔ inside B J (turn B q y) := e.2 q (allowed q hq)
    rw [inside_iff B J hx hq, inside_iff B J hy hq] at h
    rcases binary (B x q) with u|u <;> rcases binary (B y q) with v|v <;> simp_all only [one_ne_zero,iff_false,iff_true,not_true_eq_false]
  apply sub_eq_zero.mp
  apply nd.1
  intro q
  rw [map_sub,LinearMap.sub_apply,sub_eq_zero]
  by_cases hq : inside B J q
  · obtain ⟨z,hz⟩ := live
    have h : ¬inside B J (q+z) := fun h => hz (((B.orthogonal J).add_mem_iff_right hq).mp h)
    have k := off (q+z) h
    rw [map_add,map_add,off z hz] at k
    exact add_right_cancel k
  · exact off q hq

theorem returns (a : B.IsAlt) (iso : J ≤ B.orthogonal J) {x : V}
    (hx : ¬inside B J x) : ∃ q, ¬inside B J q ∧ inside B J (turn B q x) := by
  have h : ¬ ∀ j ∈ J, B j x = 0 := hx
  push Not at h
  obtain ⟨j,hj,pos⟩ := h
  have one := (binary (B j x)).resolve_left pos
  have pair : B x (x+j) = 1 := by rw [map_add,a.self_eq_zero,zero_add,symm a,one]
  refine ⟨x+j, fun h => hx (((B.orthogonal J).add_mem_iff_left (iso hj)).mp h),?_⟩
  rw [hit pair,← add_assoc,double,zero_add]
  exact iso hj

theorem two (a : B.IsAlt) (nd : B.Nondegenerate) (iso : J ≤ B.orthogonal J)
    (live : ∃ z, ¬inside B J z) (allowed : ∀ q, ¬inside B J q → q ∈ S)
    {x y : V} (e : agrees B J S 2 x y) : x = y := by
  rw [agrees] at e
  by_cases h : inside B J x
  · exact one_inside nd live allowed h e.1
  obtain ⟨q,hq,new⟩ := returns a iso h
  exact (involutive a q).injective (one_inside nd live allowed new (e.2 q (allowed q hq)))

theorem forced (a : B.IsAlt) (nd : B.Nondegenerate) (iso : J ≤ B.orthogonal J)
    (live : ∃ z, ¬inside B J z) (allowed : ∀ q, ¬inside B J q → q ∈ S)
    {M : Type} (m : V → M) (ok : ∀ x y, m x = m y → agrees B J S 2 x y) :
    Function.Injective m :=
  fun _ _ e => two a nd iso live allowed (ok _ _ e)

theorem common (a : B.IsAlt) (H : Submodule F V) :
    (H ⊓ B.orthogonal H : Submodule F V) ≤ B.orthogonal (H ⊓ B.orthogonal H) := by
  intro j hj v hv
  exact a.isRefl j v (hv.2 j hj.1)

theorem meaning [FiniteDimensional F V] (a : B.IsAlt) (nd : B.Nondegenerate)
    (H : Submodule F V) (x : V) :
    inside B (H ⊓ B.orthogonal H) x ↔
    ∃ i ∈ H, Perspective.report B H x = Perspective.report B H i :=
  (Perspective.internal_iff a nd H H x).symm

#print axioms inside_iff
#print axioms one_inside
#print axioms returns
#print axioms two
#print axioms forced
#print axioms common
#print axioms meaning
end Outside

namespace Outside
open Otherness.Return Module Submodule
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V} {J : Submodule F V} {S : Set V}
variable {x y q : V}

theorem hit_iff (hx : ¬inside B J x) (h : inside B J (x+q)) :
    inside B J (turn B q x) ↔ B x q = 1 := by
  rcases binary (B x q) with e|e
  · rw [miss e,e]
    exact iff_of_false hx zero_ne_one
  · rw [hit e,e]
    exact iff_of_true h rfl

theorem shared_coset (a : B.IsAlt) (iso : J ≤ B.orthogonal J)
    (allowed : ∀ t, ¬inside B J t → t ∈ S)
    (hx : ¬inside B J x) (e : agrees B J S 1 x y) :
    inside B J (x+y) := by
  rw [agrees] at e
  have hy : ¬inside B J y := fun h => hx ((show inside B J x ↔ inside B J y from e.1).mpr h)
  obtain ⟨p,hp,h⟩ := returns a iso hx
  have k := (show inside B J (turn B p x) ↔ inside B J (turn B p y) from
    e.2 p (allowed p hp)).mp h
  rcases binary (B x p) with zx|ox
  · rw [miss zx] at h
    exact (hx h).elim
  rcases binary (B y p) with zy|oy
  · rw [miss zy] at k
    exact (hy k).elim
  rw [hit ox] at h
  rw [hit oy] at k
  have z := (B.orthogonal J).add_mem h k
  rwa [add_add_add_comm,double,add_zero] at z

/-- Exact one-step ambiguity for an outside input. -/
theorem ambiguity [FiniteDimensional F V] (a : B.IsAlt) (nd : B.Nondegenerate)
    (iso : J ≤ B.orthogonal J) (allowed : ∀ t, ¬inside B J t → t ∈ S)
    (hx : ¬inside B J x) :
    agrees B J S 1 x y ↔ x+y ∈ J ∧ B x (x+y) = 0 := by
  constructor
  · intro e
    have d := shared_coset a iso allowed hx e
    rw [agrees] at e
    have hy : ¬inside B J y := fun h => hx ((show inside B J x ↔ inside B J y from e.1).mpr h)
    have van (p : V) (hp : inside B J (x+p)) : B p (x+y) = 0 := by
      have out : ¬inside B J p :=
        fun h => hx (((B.orthogonal J).add_mem_iff_left h).mp hp)
      have hp' : inside B J (y+p) := by
        have t := (B.orthogonal J).add_mem d hp
        rwa [add_add_add_comm,double,zero_add] at t
      have same : inside B J (turn B p x) ↔ inside B J (turn B p y) := e.2 p (allowed p out)
      rw [hit_iff hx hp,hit_iff hy hp'] at same
      rw [map_add,symm a p x,symm a p y,sum_zero]
      rcases binary (B x p) with u|u <;> rcases binary (B y p) with v|v <;> simp_all only [zero_ne_one,iff_false,iff_true,not_true_eq_false]
    have atx := van x (by rw [double]; exact (B.orthogonal J).zero_mem)
    refine ⟨?_,atx⟩
    rw [← LinearMap.BilinForm.orthogonal_orthogonal nd a.isRefl J]
    intro n hn
    have hn' := van (x+n) (by rw [← add_assoc,double,zero_add]; exact hn)
    rwa [map_add B x n,LinearMap.add_apply,atx,zero_add] at hn'
  · rintro ⟨d,k⟩
    have diff := iso d
    have other (p : V) : inside B J (x+p) ↔ inside B J (y+p) := by
      have e : inside B J ((x+y)+(x+p)) ↔ inside B J (x+p) :=
        (B.orthogonal J).add_mem_iff_right diff
      rw [add_add_add_comm,double,zero_add] at e
      exact e.symm
    have base := other 0
    rw [add_zero,add_zero] at base
    have hy := mt base.mpr hx
    rw [agrees]
    refine ⟨base,fun p _ => ?_⟩
    change inside B J (turn B p x) ↔ inside B J (turn B p y)
    by_cases hp : inside B J (x+p)
    · have z : B (x+y) (x+p) = 0 := hp (x+y) d
      rw [map_add,symm a (x+y) x,k,zero_add,map_add,LinearMap.add_apply,sum_zero] at z
      rw [hit_iff hx hp,hit_iff hy ((other p).mp hp),z]
    · have hpy := mt (other p).mpr hp
      rcases binary (B x p) with u|u <;> rcases binary (B y p) with v|v
      · rw [miss u,miss v,base]
      · rw [miss u,hit v]; exact iff_of_false hx hpy
      · rw [hit u,miss v]; exact iff_of_false hp hy
      · rw [hit u,hit v]; exact other p

#print axioms hit_iff
#print axioms shared_coset
#print axioms ambiguity
end Outside
