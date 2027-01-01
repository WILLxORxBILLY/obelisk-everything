import Price
namespace F43
open Finset Module
open scoped Classical
noncomputable section

variable {I O K : Type*} [Field K]

theorem included (s : Finset (I → O)) (j : ℕ)
    (l : List (I × (O → Prop))) (hl : l.length ≤ j) :
    (fun a : s => if event l a.val then 1 else 0) ∈ space K s j :=
  Submodule.subset_span (Set.mem_range_self (f := probe s j) ⟨l,hl⟩)

theorem nest (K : Type*) [Field K] (s : Finset (I → O)) {i j : ℕ}
    (h : i ≤ j) : space K s i ≤ space K s j := by
  apply Submodule.span_le.mpr
  rintro _ ⟨t,rfl⟩
  exact included s j t.val (t.property.trans h)

def select (s : Finset (I → O)) (p : I × (O → Prop)) : (s → K) →ₗ[K] (s → K) where
  toFun v a := if p.2 (a.val p.1) then v a else 0
  map_add' x y := by funext a; simp; split <;> simp
  map_smul' x y := by funext a; simp

theorem step (s : Finset (I → O)) (j : ℕ) (p : I × (O → Prop)) :
    space K s j ≤ (space K s (j+1)).comap (select s p) := by
  apply Submodule.span_le.mpr
  rintro _ ⟨t,rfl⟩
  rw [SetLike.mem_coe,Submodule.mem_comap]
  convert included (K := K) s (j+1) (p::t.val) (Nat.succ_le_succ t.property) using 1
  funext a
  by_cases h : p.2 (a.val p.1) <;> simp [select,probe,event,h]

theorem plateau (s : Finset (I → O)) (j : ℕ)
    (h : finrank K (space K s (j+1)) = finrank K (space K s j)) :
    space K s j = ⊤ := by
  have hs := Submodule.eq_of_le_of_finrank_le (nest K s (Nat.le_succ j)) h.le
  suffices full : space K s (Nat.log 2 s.card) ≤ space K s j by
    rw [all_directions K s _ (Nat.lt_pow_succ_log_self (by decide) _)] at full
    exact top_unique full
  apply Submodule.span_le.mpr
  rintro _ ⟨⟨l,_⟩,rfl⟩
  suffices any : ∀ w, (fun a : s => if event w a.val then 1 else 0) ∈ space K s j from any l
  intro w
  induction w with
  | nil => exact included s j [] (Nat.zero_le _)
  | cons p w ih =>
    have lift := step s j p ih
    rw [Submodule.mem_comap,← hs] at lift
    convert lift using 1
    funext a
    by_cases he : p.2 (a.val p.1) <;> simp [select,event,he]

/-- The row discrepancy is represented by the ordinary linear total. -/
def tally (s : Finset (I → O)) (w : (I → O) → K) : Dual K (s → K) where
  toFun v := ∑ a : s, v a * w a.val
  map_add' x y := by simp [add_mul,sum_add_distrib]
  map_smul' x y := by simp [mul_sum, mul_assoc]

theorem entries (s : Finset (I → O)) (w : (I → O) → K) (f : s) :
    coeff s (tally s w) f.val = w f.val := by
  rw [coeff_mem]
  simp [tally, Pi.basisFun_apply, Pi.single_apply,ite_mul]

theorem exact_rank (K : Type*) [Field K] (s : Finset (I → O)) (j : ℕ) :
    space K s j = ⊤ ↔
      ∀ w : (I → O) → K, Silent s w j → ∀ a ∈ s, w a = 0 := by
  rw [← Submodule.dualAnnihilator_eq_bot_iff,Submodule.eq_bot_iff]
  constructor
  · intro h w z a ha
    have t : tally s w = 0 := by
      apply h
      rw [silence_dual]
      intro l hl
      rw [← z l hl]
      exact sum_congr rfl fun f hf => entries s w ⟨f,(mem_filter.mp hf).1⟩
    have v := entries s w ⟨a,ha⟩
    rw [coeff_mem,t] at v
    exact v.symm
  · intro p v hv
    have z := p _ ((silence_dual s v j).mp hv)
    apply LinearMap.ext
    intro x
    rw [expansion]
    exact sum_eq_zero fun a _ => mul_eq_zero_of_right _ (z a.val a.property)

end
end F43

#print axioms F43.included
#print axioms F43.nest
#print axioms F43.step
#print axioms F43.plateau
#print axioms F43.entries
#print axioms F43.exact_rank
