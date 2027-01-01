import Tape
namespace C42
open Finset
open scoped Classical
noncomputable section
set_option maxHeartbeats 1200000
abbrev Phase := Fin (2^9)
def one (_ : Phase) : ℝ := 1

theorem inventory (a : ℕ) :
    mass (residue 9) one a = (census a true : ℝ) + census a false ∧
    mass (residue 9) (signed one bit) a = (census a true : ℝ) - census a false := by
  have h (b : Bool) : (census a b : ℝ) =
      ∑ i : Phase, if residue 9 i = a ∧ bit i = b then (1:ℝ) else 0 := by
    rw [sum_boole];rfl
  rw [h,h,mass,mass,fibre,sum_filter,sum_filter,← sum_add_distrib,← sum_sub_distrib]
  constructor <;> apply sum_congr rfl <;> intro i _ <;>
    by_cases hr : residue 9 i = a <;> cases hb : bit i <;> simp [hr,hb,one,signed]

theorem parity_is_stable : Stable (next 9) (residue 9) := by
  intro x y e _
  simp only [next,Option.map_some,Option.some.injEq,residue,go]
  rw [Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 2^9),Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 2^9)]
  unfold residue at e
  omega

theorem parity_names : names (residue 9) = {0,1} := by
  ext a
  simp only [names,mem_image,mem_univ,true_and,mem_insert,mem_singleton]
  constructor
  · rintro ⟨i,rfl⟩; unfold residue; omega
  · rintro (rfl|rfl)
    · exact ⟨⟨0,by decide⟩,rfl⟩
    · exact ⟨⟨1,by decide⟩,rfl⟩

def score {O : Type*} (r : Phase → O) := measure r one (signed one bit) U / 512

theorem parity_exact : score (residue 9) = 4071/4096 := by
  obtain ⟨a,b,c,d⟩ := totals
  have u := inventory 0
  have v := inventory 1
  rw [a,b] at u
  rw [c,d] at v
  unfold score measure
  rw [parity_names,sum_pair (by decide : (0:ℕ) ≠ 1),u.1,u.2,v.1,v.2]
  norm_num [U]

theorem ceiling {S : Type*} (s : Phase → S) (hs : Stable (next 9) s)
    (live : ∃ i j, s i ≠ s j) :
    score s ≤ 4071/4096 ∧ (score s = 4071/4096 ↔
      mean s one (signed one bit) = mean (residue 9) one (signed one bit)) := by
  have h := even_odd 9 s hs live
  have pos : ∀ i, 0 < one i := fun _ => zero_lt_one
  rw [← parity_exact]
  constructor
  · apply div_le_div_of_nonneg_right _ (by norm_num : (0:ℝ) ≤ 512)
    apply sub_nonneg.mp
    rw [refine_loss _ _ h _ _ pos]
    exact sum_nonneg fun i _ => mul_nonneg (pos i).le (sq_nonneg _)
  · rw [score,score,div_left_inj₀ (by norm_num : (512:ℝ) ≠ 0),eq_comm,
      no_loss _ _ h _ _ pos]

def fold (u : ℝ) := (6/7)^2 + 4/147*u
def shell (u : ℝ) := 3*(fold u)^2 - 64*(4/147*u)

theorem crossing (u : ℝ) (hu : u ≤ 1) :
    shell u = 0 ↔ u = 1 := by
  have fact : shell u = (1-u)*(3*(36/49)^2 - 3*(4/147)^2*u) := by unfold shell fold;ring
  rw [fact,mul_eq_zero]
  constructor
  · rintro (h|h) <;> linarith
  · intro e; left; linarith

theorem distinct : fold 1 = 16/21 ∧ shell 1 = 0 ∧
    fold (1/2) ≠ 1/2 ∧ shell (1/2) ≠ 0 ∧
    fold (4071/4096) < 16/21 ∧ 0 < shell (4071/4096) := by
  norm_num [fold,shell]

end
end C42

namespace C42
open scoped Classical
noncomputable section
variable {X O : Type*}

def fairTest (r : X → O) (q : X → Bool) (x y : X) :=
  if r x = r y then C 2 (signVal (q x) + signVal (q y)) / 2 else 0

theorem one_bit (r : X → O) (q : X → Bool) (x y : X) :
    fairTest r q x y = if r x = r y ∧ q x ≠ q y then 1 else 0 := by
  have h := (bound_C (by norm_num : (0:ℝ) < 2) 0).2.mpr rfl
  have hz : C 2 (-2) = 0 := by norm_num [C]
  have ho : C 2 2 = 0 := by norm_num [C]
  by_cases e : r x = r y
  · cases bx : q x <;> cases by' : q y <;>
      norm_num [fairTest,e,bx,by',signVal,h,hz,ho]
  · simp [fairTest,e]

theorem fair_iff (r : X → O) (q : X → Bool) :
    Covers r q ↔ ∀ x y, fairTest r q x y = 0 := by
  constructor
  · intro h x y
    rw [one_bit,ite_eq_right (fun bad => bad.2 (h x y bad.1))]
  · intro h x y e
    by_contra bad
    have z := h x y
    rw [one_bit,ite_eq_left ⟨e,bad⟩] at z
    exact one_ne_zero z

theorem cannot_peak (s : Phase → O) (hs : Stable (next 9) s)
    (live : ∃ i j, s i ≠ s j) :
    measure s one (signed one bit) C ≠ 512 ∧ shell (score s) ≠ 0 := by
  have h := (ceiling s hs live).1
  constructor
  · intro he
    have z := peaks s one (fun _ => zero_lt_one) bit
    have n : ∑ i, one i = 512 := by simp [one,Fintype.card_fin]
    rw [n] at z
    unfold score at h
    rw [z.2.mpr (z.1.mp he)] at h
    norm_num at h
  · rw [Ne,crossing _ (by linarith : score s ≤ 1)]
    linarith
end
end C42

#print axioms C42.inventory
#print axioms C42.parity_is_stable
#print axioms C42.parity_names
#print axioms C42.parity_exact
#print axioms C42.ceiling
#print axioms C42.crossing
#print axioms C42.distinct
#print axioms C42.one_bit
#print axioms C42.fair_iff
#print axioms C42.cannot_peak
