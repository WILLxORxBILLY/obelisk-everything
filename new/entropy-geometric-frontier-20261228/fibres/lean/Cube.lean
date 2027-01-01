import Closure

namespace F43
open Finset
open scoped Classical
noncomputable section

def toggle {k : ℕ} (i : Fin k) (x : Fin k → Bool) (j : Fin k) :=
  if j = i then !(x j) else x j

def parity {k : ℕ} (x : Fin k → Bool) : ℚ := ∏ i, if x i then -1 else 1

theorem parity_toggle {k : ℕ} (i : Fin k) (x : Fin k → Bool) :
    parity (toggle i x) = - parity x := by
  have eq (j : Fin k) : (if toggle i x j then (-1:ℚ) else 1) =
      (if x j then -1 else 1) * (if j = i then -1 else 1) := by
    by_cases h : j = i
    · subst j
      cases hv : x i <;> simp [toggle,hv]
    · simp [toggle,h]
  unfold parity
  simp_rw [eq]
  rw [prod_mul_distrib]
  simp

theorem parity_silent (k : ℕ) :
    Silent (univ : Finset (Fin (k+1) → Bool)) parity k := by
  intro l hl
  obtain ⟨i,hi⟩ : ∃ i : Fin (k+1), i ∉ (l.map Prod.fst).toFinset := by
    by_contra! hn
    have full : (l.map Prod.fst).toFinset = univ := eq_univ_of_forall hn
    have hc := List.toFinset_card_le (l.map Prod.fst)
    rw [full,card_univ,Fintype.card_fin,List.length_map] at hc
    omega
  apply sum_involution (fun a _ => toggle i a)
  · intro a _
    rw [parity_toggle,add_neg_cancel]
  · intro a _ _ h
    have bad := congrFun h i
    cases hv : a i <;> simp [toggle,hv] at bad
  · intro a ha
    refine mem_filter.mpr ⟨mem_univ _,?_⟩
    intro p hp
    have n : p.1 ≠ i := fun e => hi (List.mem_toFinset.mpr (List.mem_map.mpr ⟨p,hp,e⟩))
    simpa only [toggle, ite_eq_right n] using ((mem_filter.mp ha).2 p hp)
  · intro a _
    funext j
    by_cases e : j = i <;> simp [toggle,e]

theorem cube_optimal (k : ℕ) :
    let s : Finset (Fin (k+1) → Bool) := univ
    s.card = 2^(k+1) ∧ space ℚ s k ≠ ⊤ ∧ space ℚ s (k+1) = ⊤ := by
  intro s
  have size : s.card = 2^(k+1) := by simp [s]
  refine ⟨size,?_,all_directions _ _ _ ?_⟩
  · intro top
    have h := (exact_rank ℚ s k).mp top parity (parity_silent k)
      (fun _ => false) (mem_univ _)
    simp [parity] at h
  · rw [size,pow_succ 2 (k+1)]
    have p : 0 < 2^(k+1) := by positivity
    omega
end
end F43

#print axioms F43.parity_toggle
#print axioms F43.parity_silent
#print axioms F43.cube_optimal
