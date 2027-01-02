import FiveEditBoundary
open Finset
namespace QB
open scoped Classical

theorem isotropicPool (n : ℕ) :
    ∃ V : Type, ∃ _ : Fintype V, ∃ M : Model V n, ∃ S : Finset V,
    S.card = 2^n ∧ (∀ x ∈ S, M.h x = 1) ∧
    (∀ x ∈ S, ∀ y ∈ S, M.A.b x y = 1) := by
  induction n with
  | zero =>
    obtain ⟨V,ft,⟨M⟩⟩ := models 0
    exact ⟨V,ft,M,{M.A.z},by simp,by simp [M.hzero],by simp [M.A.alt]⟩
  | succ n ih =>
    obtain ⟨V,ft,M,S,c,h,b⟩ := ih
    let D : Finset (Bool × Bool) := {(true,false),(false,false)}
    refine ⟨(Bool × Bool) × V,inferInstance,larger M,D ×ˢ S,?_,?_,?_⟩
    · rw [card_product,c,show D.card=2 by decide +revert,pow_succ,Nat.mul_comm]
    · rintro ⟨p,x⟩ hx
      obtain ⟨hp,k⟩ := mem_product.mp hx
      simp only [D,mem_insert,mem_singleton] at hp
      rcases hp with rfl|rfl <;> simp [larger,planeQ,sign,h x k]
    · rintro ⟨p,x⟩ hx ⟨q,y⟩ hy
      obtain ⟨hp,k⟩ := mem_product.mp hx
      obtain ⟨hq,l⟩ := mem_product.mp hy
      simp only [D,mem_insert,mem_singleton] at hp hq
      rcases hp with rfl|rfl <;> rcases hq with rfl|rfl <;>
        simp [larger,grow,planeB,sign,b x k y l]

theorem pool (n : ℕ) (k : ℕ) (hk : 1 ≤ k) (cap : k ≤ 2^n) :
    ∃ V : Type, ∃ _ : Fintype V, ∃ M : Model V (n+1), ∃ P R : Finset V,
    P.card = k ∧ R.card + 1 = k ∧ (∀ x ∈ P, M.h x = -1) ∧
    (∀ y ∈ R, y ≠ M.A.z ∧ M.h y = 1) ∧
    (∀ x ∈ P, ∀ y ∈ P, M.A.b x y = 1) ∧
    (∀ x ∈ P, ∀ y ∈ R, M.A.b x y = -1) ∧
    (∀ x ∈ R, ∀ y ∈ R, M.A.b x y = 1) := by
  obtain ⟨V,ft,M,S,c,h,b⟩ := isotropicPool n
  obtain ⟨P,p,pc⟩ := exists_subset_card_eq (show k ≤ S.card by omega)
  obtain ⟨R,r,rc⟩ := exists_subset_card_eq (show k-1 ≤ S.card by omega)
  refine ⟨(Bool × Bool) × V,inferInstance,larger M,
    {(true,true)} ×ˢ P,{(true,false)} ×ˢ R,?_,?_,?_,?_,?_,?_,?_⟩
  · simp [pc]
  · simp [rc,hk]
  · rintro ⟨a,x⟩ hx
    obtain ⟨u,v⟩ := mem_product.mp hx
    obtain rfl := mem_singleton.mp u
    simp [larger,planeQ,sign,h x (p v)]
  · rintro ⟨a,x⟩ hx
    obtain ⟨u,v⟩ := mem_product.mp hx
    obtain rfl := mem_singleton.mp u
    simp [larger,grow,planeQ,sign,h x (r v)]
  all_goals
    rintro ⟨a,x⟩ hx ⟨d,y⟩ hy
    obtain ⟨u,v⟩ := mem_product.mp hx
    obtain ⟨w,t⟩ := mem_product.mp hy
    obtain rfl := mem_singleton.mp u
    obtain rfl := mem_singleton.mp w
    have e := b x (by first | exact p v | exact r v) y (by first | exact p t | exact r t)
    simp [larger,grow,planeB,sign,e]
end QB
#print axioms QB.isotropicPool
#print axioms QB.pool
#print axioms Obelisk.recovery_iff_constant_on_fibres
