import Rigidity
namespace Sparse
open Module
noncomputable section
set_option autoImplicit false
variable {V : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]

-- n return blocks, at most k deviations. T is the common final selected step.
structure Excursions (V : Type) [AddCommGroup V] [Module ℂ V] where
  S : ℕ → ℕ → Submodule ℂ V
  P : V →ₗ[ℂ] V
  T : V ≃ₗ[ℂ] V
  plain : V ≃ₗ[ℂ] V
  detour : V ≃ₗ[ℂ] V
  seed : ℕ
  N : ℕ
  K : ℕ
  start : ∀ k, seed ≤ finrank ℂ (S 0 k)
  a : ∀ n k x, n < N → k ≤ K → x ∈ S n k → T (plain x) ∈ S (n+1) k
  b : ∀ n k x, n < N → k < K → x ∈ S n k → T (detour x) ∈ S (n+1) (k+1)
  left : ∀ n k x, n < N → k ≤ K → x ∈ S n k → P (plain x)=plain x
  right : ∀ n k x, n < N → k < K → x ∈ S n k → P (detour x)=0

def ball : ℕ → ℕ → ℕ
  | 0, _ => 1
  | _+1, 0 => 1
  | n+1, k+1 => ball n (k+1)+ball n k

theorem noneBall (n : ℕ) : ball n 0=1 := by cases n <;> rfl
variable (g : Excursions V)
theorem sparse (n k : ℕ) (hn : n ≤ g.N) (hk : k ≤ g.K) :
    g.seed * ball n k ≤ finrank ℂ (g.S n k) := by
  induction n generalizing k with
  | zero => simpa [ball] using g.start k
  | succ n ih =>
    let A := g.plain.trans g.T
    let B := g.detour.trans g.T
    have l : n < g.N := hn
    have a (j : ℕ) (hj : j ≤ g.K) : (g.S n j).map A.toLinearMap ≤ g.S (n+1) j := by
      rintro _ ⟨x,h,rfl⟩
      exact g.a n j x l hj h
    cases k with
    | zero =>
      have e := Submodule.finrank_mono (a 0 hk)
      rw [A.finrank_map_eq] at e
      simpa only [noneBall] using (ih 0 (by omega) hk).trans e
    | succ k =>
      have b : (g.S n k).map B.toLinearMap ≤ g.S (n+1) (k+1) := by
        rintro _ ⟨x,h,rfl⟩
        exact g.b n k x l hk h
      have sep : Disjoint ((g.S n (k+1)).map A.toLinearMap)
          ((g.S n k).map B.toLinearMap) := by
        apply Submodule.disjoint_def.mpr
        rintro _ ⟨x,h,rfl⟩ ⟨y,p,e⟩
        have z : g.detour y=g.plain x := g.T.injective e
        have t := g.right n k y l hk p
        rw [z,g.left n (k+1) x l hk h] at t
        change g.T (g.plain x)=0
        rw [t,map_zero]
      have m := Submodule.finrank_mono (sup_le (a (k+1) hk) b)
      have e := Submodule.finrank_sup_add_finrank_inf_eq
        ((g.S n (k+1)).map A.toLinearMap) ((g.S n k).map B.toLinearMap)
      rw [sep.eq_bot,finrank_bot,add_zero,A.finrank_map_eq,B.finrank_map_eq] at e
      rw [ball,Nat.mul_add]
      exact (Nat.add_le_add (ih (k+1) (by omega) hk) (ih k (by omega) (by omega))).trans (e ▸ m)

theorem bound : g.seed * ball g.N g.K ≤ finrank ℂ V :=
  (sparse g _ _ le_rfl le_rfl).trans (Submodule.finrank_le _)
theorem single (n : ℕ) : ball n 1=n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [ball,ih,noneBall]
end
end Sparse
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Sparse.sparse
#print axioms Sparse.bound
#print axioms Sparse.single
#print axioms Sparse.noneBall

namespace OrbitCost
open scoped InnerProductSpace
open Module
set_option autoImplicit false
variable {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]

theorem period {H p : ℕ} (x : ℕ → V) (s : ℕ → Bool)
    (unit : ∀ i j t, inner ℂ (x (i+t)) (x (j+t)) = inner ℂ (x i) (x j))
    (nz : ∀ i, x i ≠ 0)
    (sharp : ∀ i j, i ≤ H → j ≤ H → s i ≠ s j → inner ℂ (x i) (x j)=0)
    (least : ∀ d : ℕ, 0<d → d<p → ∃ t, t+d ≤ H ∧ s t ≠ s (t+d)) :
    p ≤ finrank ℂ V := by
  have ort (i j : ℕ) (h : i<j) (l : j<p) : inner ℂ (x i) (x j)=0 := by
    obtain ⟨t,u,v⟩ := least (j-i) (by omega) (by omega)
    have a := sharp t _ (by omega) u v
    have q := unit t (t+(j-i)) i
    rw [show t+i=i+t by omega,show t+(j-i)+i=j+t by omega,unit] at q
    exact q.trans a
  have lin : LinearIndependent ℂ (fun i : Fin p => x i.val) := by
    apply linearIndependent_of_ne_zero_of_inner_eq_zero (𝕜 := ℂ) (v := fun i : Fin p => x i.val) (fun i => nz i.val)
    intro i j h
    rcases lt_or_gt_of_ne h with l|l
    · exact ort i j l j.isLt
    · rw [← inner_conj_symm,ort j i l i.isLt,map_zero]
  simpa using lin.fintype_card_le_finrank

theorem collision {X : Type} (r : Bool → X) :
    EncounterOrigin.Reads r id ↔ r false ≠ r true := by
  rw [EncounterOrigin.Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => Bool.false_ne_true (h false true e)
  · intro h i j e
    cases i <;> cases j
    · rfl
    · exact (h e).elim
    · exact (h e.symm).elim
    · rfl
end OrbitCost
#print axioms OrbitCost.period
#print axioms OrbitCost.collision
