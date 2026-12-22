import Coherence
namespace Sector
open scoped InnerProductSpace
set_option autoImplicit false
variable {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℂ V]
variable (U D : V →ₗᵢ[ℂ] V) (sep : ∀ x y, inner ℂ (U x) (D y)=0)
noncomputable def branch (a b : ℂ) (x : V) : V := a • U x + b • D x
variable (z : V) (fix : U z=z)
include sep fix in
theorem dark (x : V) : inner ℂ z (D x)=0 := by
  have t := sep z x
  rw [fix] at t
  exact t
include sep fix in
theorem repeated (a b : ℂ) (x : V) (n : ℕ) :
    inner ℂ z ((branch U D a b)^[n] x) = a^n * inner ℂ z x := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h (y : V) : inner ℂ z (U y) = inner ℂ z y := by
      have k := U.inner_map_map z y
      rw [fix] at k
      exact k
    rw [Function.iterate_succ_apply',branch,inner_add_right,inner_smul_right,
      inner_smul_right,dark U D sep z fix,h,ih,pow_succ]
    ring
include sep in
theorem ages (x y : V) (i j : ℕ) (h : i < j) :
    inner ℂ (U^[j] (D x)) (U^[i] (D y))=0 := by
  induction i generalizing j with
  | zero =>
    cases j with
    | zero => omega
    | succ j => rw [Function.iterate_succ_apply',Function.iterate_zero_apply,sep]
  | succ i ih =>
    cases j with
    | zero => omega
    | succ j =>
      rw [Function.iterate_succ_apply',Function.iterate_succ_apply',U.inner_map_map]
      exact ih j (by omega)

def word (v : V) : List Bool → V
  | [] => v
  | b::w => if b then D (word v w) else U (word v w)
include sep fix in
theorem mirror (y : V) (fy : D y=y) (w : List Bool) :
    inner ℂ (word U D z w) y=0 := by
  induction w with
  | nil => simpa only [word,fix,fy] using sep z y
  | cons b w ih =>
    cases b
    · change inner ℂ (U (word U D z w)) y=0
      simpa only [fy] using sep (word U D z w) y
    · change inner ℂ (D (word U D z w)) y=0
      have h := D.inner_map_map (word U D z w) y
      rw [fy] at h
      exact h.trans ih
include sep fix in
theorem noSwap (cyclic : ∀ y : V, (∀ w, inner ℂ (word U D z w) y=0) → y=0)
    (nz : z≠0) (S : V ≃ₗᵢ[ℂ] V) (swap : ∀ x, S (U x)=D (S x)) : False := by
  have k := swap z
  rw [fix] at k
  have e := cyclic (S z) (mirror U D sep z fix _ k.symm)
  exact nz (S.injective (e.trans (map_zero S).symm))

include sep in
theorem distinct (a b c d : ℂ) (x y : V)
    (f : branch U D a b x=x) (g : branch U D c d y=y)
    (ne : starRingEnd ℂ a*c+starRingEnd ℂ b*d≠1) : inner ℂ x y=0 := by
  have r : inner ℂ (D x) (U y)=0 := by rw [← inner_conj_symm,sep,map_zero]
  have e : inner ℂ (branch U D a b x) (branch U D c d y) =
      (starRingEnd ℂ a*c+starRingEnd ℂ b*d)*inner ℂ x y := by
    simp only [branch,inner_add_left,inner_add_right,inner_smul_left,inner_smul_right,
      U.inner_map_map,D.inner_map_map,sep,r]
    ring
  rw [f,g] at e
  exact (mul_eq_zero.mp (show (starRingEnd ℂ a*c+starRingEnd ℂ b*d-1)*inner ℂ x y=0 by
    rw [sub_mul,one_mul,← e,sub_self])).resolve_left (sub_ne_zero.mpr ne)
end Sector
#print axioms Sector.dark
#print axioms Sector.repeated
#print axioms Sector.ages
#print axioms Sector.mirror
#print axioms Sector.noSwap
#print axioms Sector.distinct
namespace Sector
open scoped InnerProductSpace
set_option autoImplicit false
variable {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℂ V]
variable (U D : V →ₗᵢ[ℂ] V) (sep : ∀ x y, inner ℂ (U x) (D y)=0)
variable (z : V) (fix : U z=z)
include sep fix in
theorem hidden (x y : V) : inner ℂ z (D (U x) + U (D y))=0 := by
  have g := U.inner_map_map z (D y)
  rw [fix] at g
  rw [inner_add_right,dark U D sep z fix,g,dark U D sep z fix,add_zero]
include sep fix in
theorem noIgnition (P : V →ₗ[ℂ] V)
    (self : ∀ x y, inner ℂ (P x) y=inner ℂ x (P y))
    (supported : ∀ v, ∃ x y, P v=D (U x)+U (D y)) (n : ℕ) :
    (fun v => U (v-P v)+D (P v))^[n] z=z := by
  have a : P z=0 := by
    apply (inner_self_eq_zero (𝕜 := ℂ)).mp
    rw [self]
    obtain ⟨x,y,h⟩ := supported (P z)
    rw [h,hidden U D sep z fix]
  apply Function.iterate_fixed
  simp [a,fix]
end Sector
#print axioms Sector.hidden
#print axioms Sector.noIgnition
