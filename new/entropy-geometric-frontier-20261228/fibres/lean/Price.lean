import Moments
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions

/-! Missing scalar population directions. Rank is over a declared field K. -/
namespace F43
open Finset Module
open scoped Classical
noncomputable section
variable {I O K : Type*} [Field K]
abbrev Tests (I O : Type*) (j : ℕ) := {l : List (I × (O → Prop)) // l.length ≤ j}

def probe (s : Finset (I → O)) (j : ℕ) (t : Tests I O j) (f : s) : K :=
  if event t.val f.val then 1 else 0

def space (K : Type*) [Field K] (s : Finset (I → O)) (j : ℕ) : Submodule K (s → K) :=
  Submodule.span K (Set.range (probe s j))

def coeff (s : Finset (I → O)) (φ : Dual K (s → K)) (f : I → O) : K :=
  if h : f ∈ s then φ (Pi.basisFun K s ⟨f,h⟩) else 0

theorem coeff_mem (s : Finset (I → O)) (φ : Dual K (s → K)) (a : s) :
    coeff s φ a.val = φ (Pi.basisFun K s a) := by
  simp [coeff,a.property]

theorem expansion (s : Finset (I → O)) (φ : Dual K (s → K)) (v : s → K) :
    φ v = ∑ a : s, v a * coeff s φ a.val := by
  have h := congrArg φ ((Pi.basisFun K s).sum_repr v)
  rw [← h,map_sum]
  simp only [Pi.basisFun_repr,map_smul,smul_eq_mul,coeff_mem]

theorem probe_total (s : Finset (I → O)) (φ : Dual K (s → K)) (j : ℕ) (t : Tests I O j) :
    φ (probe s j t) = ∑ a ∈ s with event t.val a, coeff s φ a := by
  rw [expansion, sum_filter, ← sum_attach s, ← univ_eq_attach s]
  apply sum_congr rfl
  intro a _
  simp [probe,ite_mul]

theorem silence_dual (s : Finset (I → O)) (φ : Dual K (s → K)) (j : ℕ) :
    φ ∈ (space K s j).dualAnnihilator ↔ Silent s (coeff s φ) j := by
  rw [Submodule.mem_dualAnnihilator]
  constructor
  · intro h l hl
    let t : Tests I O j := ⟨l,hl⟩
    rw [← show φ (probe s j t) = _ from probe_total s φ j t]
    exact h _ (Submodule.subset_span (Set.mem_range_self t))
  · intro h v hv
    have le : space K s j ≤ LinearMap.ker φ := by
      apply Submodule.span_le.mpr
      rintro _ ⟨t,rfl⟩
      exact (probe_total s φ j t).trans (h t.val t.property)
    exact le hv

theorem all_directions (K : Type*) [Field K] (s : Finset (I → O)) (j : ℕ)
    (bound : s.card < 2^(j+1)) : space K s j = ⊤ := by
  rw [← Submodule.dualAnnihilator_eq_bot_iff,Submodule.eq_bot_iff]
  intro φ h
  have z := (log_test s (coeff s φ) j bound).mp ((silence_dual _ _ _).mp h)
  apply LinearMap.ext
  intro v
  rw [expansion]
  exact sum_eq_zero fun a _ => mul_eq_zero_of_right _ (z a.val a.property)

variable {V J : Type*} [AddCommGroup V] [Module K V] [Module.Finite K V]

theorem extract (K : Type*) [Field K] [Module K V] [Module.Finite K V] (bank : J → V)
    (h : Submodule.span K (Set.range bank) = ⊤) :
    ∃ (index : Fin (finrank K V) → J), Function.Injective index ∧
      Submodule.span K (Set.range (bank ∘ index)) = ⊤ := by
  obtain ⟨A,a,inj,hs,li⟩ := exists_linearIndependent' K bank
  let := li.finite
  let := Fintype.ofFinite A
  have ht := hs.trans h
  have size := finrank_span_eq_card li
  rw [ht,finrank_top] at size
  let e := Fintype.equivFinOfCardEq size.symm
  refine ⟨a ∘ e.symm,inj.comp e.symm.injective,?_⟩
  have he : Set.range (bank ∘ (a ∘ e.symm)) = Set.range (bank ∘ a) := by
    ext x
    constructor
    · rintro ⟨i,rfl⟩
      exact ⟨e.symm i,rfl⟩
    · rintro ⟨i,rfl⟩
      exact ⟨e i,by simp⟩
  exact he ▸ ht

omit [Module.Finite K V] in
theorem quotient_span (W : Submodule K V) (b : J → V) :
    W ⊔ Submodule.span K (Set.range b) = ⊤ ↔
      Submodule.span K (Set.range (W.mkQ ∘ b)) = ⊤ := by
  rw [Set.range_comp, ← LinearMap.map_span]
  constructor
  · intro h
    have hm : Submodule.map W.mkQ W = ⊥ := by
      rw [Submodule.eq_bot_iff]
      rintro _ ⟨x,hx,rfl⟩
      exact (LinearMap.mem_ker.mp (W.ker_mkQ.ge hx))
    have hi := congrArg (Submodule.map W.mkQ) h
    rw [Submodule.map_sup,hm,bot_sup_eq,Submodule.map_top,
      LinearMap.range_eq_top.mpr W.mkQ_surjective] at hi
    exact hi
  · intro h
    rw [← Submodule.comap_map_mkQ,h,Submodule.comap_top]

theorem necessary (W : Submodule K V) {n : ℕ} (b : Fin n → V)
    (h : W ⊔ Submodule.span K (Set.range b) = ⊤) :
    finrank K V ≤ finrank K W + n := by
  obtain ⟨i,inj,_⟩ := extract K (W.mkQ ∘ b) ((quotient_span W b).mp h)
  have le := Fintype.card_le_of_injective i inj
  simp only [Fintype.card_fin] at le
  rw [← W.finrank_quotient_add_finrank,add_comm (finrank K (V ⧸ W))]
  exact Nat.add_le_add_left le _

theorem attain (W : Submodule K V) (b : J → V) (h : Submodule.span K (Set.range b) = ⊤) :
    ∃ index : Fin (finrank K V - finrank K W) → J, Function.Injective index ∧
      W ⊔ Submodule.span K (Set.range (b ∘ index)) = ⊤ := by
  have q := (quotient_span W b).mp (by rw [h,sup_top_eq])
  have he : finrank K V - finrank K W = finrank K (V ⧸ W) := by
    rw [← W.finrank_quotient_add_finrank,Nat.add_sub_cancel]
  rw [he]
  obtain ⟨i,inj,sp⟩ := extract K _ q
  exact ⟨i,inj,(quotient_span _ _).mpr sp⟩

theorem sharp_price (s : Finset (I → O)) (W : Submodule K (s → K)) :
    ∃ index : Fin (s.card - finrank K W) → Tests I O (Nat.log 2 s.card),
      Function.Injective index ∧
      W ⊔ Submodule.span K (Set.range (probe s _ ∘ index)) = ⊤ := by
  have h := attain W (probe s (Nat.log 2 s.card))
    (all_directions K s _ (Nat.lt_pow_succ_log_self (by decide) _))
  rw [Module.finrank_pi K (ι := s),Fintype.card_coe] at h
  exact h

end
end F43

#print axioms F43.coeff_mem
#print axioms F43.expansion
#print axioms F43.probe_total
#print axioms F43.silence_dual
#print axioms F43.all_directions
#print axioms F43.extract
#print axioms F43.quotient_span
#print axioms F43.necessary
#print axioms F43.attain
#print axioms F43.sharp_price
