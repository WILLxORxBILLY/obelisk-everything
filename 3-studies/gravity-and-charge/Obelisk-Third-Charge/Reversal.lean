import Cone
namespace Reversal
open Otherness.Return Separation
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
variable {W : Submodule F V} {x y z : V}

def live (B : LinearMap.BilinForm F V) (W : Submodule F V) (x : V) :=
  ∃ q ∈ W, B x q = 1

theorem outside (hz : z ∈ B.orthogonal W) {n : ℕ}
    (path : after B (· ∈ W) x n y) : B y z = B x z := by
  induction n generalizing y with
  | zero => rw [after] at path; rw [path]
  | succ n ih =>
    rw [after] at path
    rcases path with h|⟨q,v,hq,h,rfl⟩
    · exact ih h
    simp only [turn,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,
      hz q hq,smul_zero,add_zero,ih h]

theorem frozen (alt : B.IsAlt) {n : ℕ} (path : after B (· ∈ W) x n y)
    (off : ¬live B W x ∨ ¬live B W y) : y = x := by
  have fix (a : V) (h : ¬live B W a) (q : V) (hq : q ∈ W) : turn B q a = a :=
    miss ((binary _).resolve_right (fun e => h ⟨q,hq,e⟩))
  induction n generalizing y with
  | zero => exact path
  | succ n ih =>
    rw [after] at path
    rcases path with h|⟨q,v,hq,h,rfl⟩
    · exact ih h off
    rcases off with hx|hy
    · rw [ih h (.inl hx),fix x hx q hq]
    have eq := fix _ hy q hq
    rw [involutive alt] at eq
    rw [← eq] at hy ⊢
    exact ih h (.inr hy)

theorem two (alt : B.IsAlt) (hx : live B W x) (hy : live B W y)
    (d : x+y ∈ W) : after B (· ∈ W) x 2 y := by
  rw [after]
  rcases binary (B x y) with h|h
  · obtain ⟨a,wa,xa⟩ := hx
    obtain ⟨b,wb,yb⟩ := hy
    have common : ∃ q ∈ W, B x q = 1 ∧ B y q = 1 := by
      rcases binary (B y a) with ya|ya
      · rcases binary (B x b) with xb|xb
        · exact ⟨a+b,W.add_mem wa wb,by rw [map_add,xa,xb,add_zero],
            by rw [map_add,ya,yb,zero_add]⟩
        exact ⟨b,wb,xb,yb⟩
      exact ⟨a,wa,xa,ya⟩
    obtain ⟨q,wq,xq,yq⟩ := common
    have m : (x+q)+y ∈ W := by rw [add_right_comm]; exact W.add_mem d wq
    have e : B (x+q) y = 1 := by
      rw [map_add,LinearMap.add_apply,h,zero_add,Otherness.Return.symm alt q y,yq]
    refine .inr ⟨_,x+q,m,?_,(swapEdge alt e).symm⟩
    rw [after]
    exact .inr ⟨q,x,wq,rfl,(hit xq).symm⟩
  left
  rw [after]
  exact .inr ⟨_,x,d,rfl,(swapEdge alt h).symm⟩

theorem criterion [FiniteDimensional F V] (alt : B.IsAlt) (nd : B.Nondegenerate) :
    (∃ n, after B (· ∈ W) x n y) ↔
    x = y ∨ (live B W x ∧ live B W y ∧ ∀ z ∈ B.orthogonal W, B x z = B y z) := by
  constructor
  · rintro ⟨n,h⟩
    by_cases eq : x = y
    · exact .inl eq
    exact .inr ⟨by by_contra k; exact eq (frozen alt h (.inl k)).symm,
      by by_contra k; exact eq (frozen alt h (.inr k)).symm,
      fun _ hz => (outside hz h).symm⟩
  rintro (rfl|⟨hx,hy,agree⟩)
  · exact ⟨0,rfl⟩
  apply Exists.intro 2
  apply two alt hx hy
  have m : x+y ∈ B.orthogonal (B.orthogonal W) := by
    intro z hz
    rw [Otherness.Return.symm alt z (x+y),map_add,LinearMap.add_apply,agree z hz,double]
  rwa [LinearMap.BilinForm.orthogonal_orthogonal nd alt.isRefl] at m

theorem permanent {Z : Type} (read : V → Z) (safe : ∀ q ∈ W, ∀ a, read (turn B q a) = read a)
    {n : ℕ} (path : after B (· ∈ W) x n y) : read y = read x := by
  induction n generalizing y with
  | zero => rw [after] at path; rw [path]
  | succ n ih =>
    rw [after] at path
    rcases path with h|⟨q,v,hq,h,rfl⟩
    · exact ih h
    rw [safe q hq,ih h]

#print axioms permanent
#print axioms outside
#print axioms frozen
#print axioms two
#print axioms criterion
end
end Reversal
