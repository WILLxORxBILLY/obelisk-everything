import Peak
namespace Persistence.Process
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
variable (P : Process B)

theorem noBarrier (alt : B.IsAlt) (nd : B.Nondegenerate)
    (H : Set V) {x : V} (hx : x ≠ 0) (xin : x ∈ H) (N : ℕ)
    {g : ℝ} (gp : 0 < g)
    (gap : ∀ n ≥ N, ∀ q, ¬ keeps B H q → P.mass n (turn B q ⁻¹' H) + g ≤ P.mass n H)
    (y : V) (hy : y ≠ 0) : y ∈ H := by
  by_contra out
  obtain ⟨q,qn,bq⟩ := crossing alt nd hx hy xin out
  apply drain (h := fun n => P.mass (N+n) H) (r := fun n => P.mass (N+n) (bad B H))
    (fun n => P.nonneg _ _) _ _ gp
  · intro n
    exact P.cost H (N+n) g (gap _ (Nat.le_add_right _ _))
  · intro n
    exact lt_of_lt_of_le (P.pos (N+n) q qn) (P.witness (N+n) (S := bad B H) bq)
  · intro n
    exact P.survives alt H (N+n)

theorem gapSets (alt : B.IsAlt) (hp : 0 < P.peak) {tol : ℝ} (tp : 0 < tol) :
    ∃ (N k : ℕ) (A g e : ℝ), 0 < k ∧ 0 < g ∧ 0 < e ∧ 2*e < P.peak/2 ∧
    2*e < tol ∧ 2*e < P.peak/2*g ∧
    ∀ n ≥ N, (∃ s : Finset V, s.card = k ∧ A-e < P.mass n s) ∧
      P.cap n k (A+e) ∧
      (∀ s : Finset V, s.card = k → A-e < P.mass n s →
        (∀ x ∈ s, P.peak-2*e < P.w n x ∧ P.w n x < P.peak+tol) ∧
        (∀ t : Finset V, t.card = k → t ≠ s → P.mass n t + 2*g ≤ A)) ∧ e < g := by
  classical
  obtain ⟨k,kp,ok,i,b,capb,hb⟩ := P.level hp
  let A := (k:ℝ)*P.peak
  let g := (A+P.peak-b)/4
  have gp : 0 < g := by unfold g A; linarith
  obtain ⟨e,ep,es⟩ := exists_between (show (0:ℝ) < min g
      (min (P.peak/4) (min (tol/2) (P.peak/4*g))) from
      lt_min gp (lt_min (by linarith) (lt_min (by linarith) (mul_pos (by linarith) gp))))
  simp only [lt_min_iff] at es
  have kr : 1 ≤ (k:ℝ) := by exact_mod_cast kp
  have kp' : 0 < (k:ℝ) := by linarith
  let u := P.peak + e/k
  have ku : k*u = A+e := by unfold u A; rw [mul_add,mul_div_cancel₀ _ kp'.ne']
  have bu : P.peak < u := lt_add_of_pos_right _ (div_pos ep kp')
  have ut : u < P.peak+tol := by
    have le := div_le_self ep.le kr
    unfold u
    linarith
  obtain ⟨j,cj⟩ := P.peakFacts.2.1 u bu
  refine ⟨max i j,k,A,g,e,kp,gp,ep,by linarith,by linarith,by linarith,?_⟩
  intro n hn
  have small (x : V) : P.w n x ≤ u := by
    have h := P.later alt cj n ((le_max_right _ _).trans hn) {x} (by simp)
    rw [P.finiteMass,Finset.sum_singleton] at h
    exact h
  have upper (s : Finset V) : P.mass n s ≤ s.card * u := by
    rw [P.finiteMass,← nsmul_eq_mul]
    exact Finset.sum_le_card_nsmul _ _ _ (fun x _ => small x)
  refine ⟨?_,?_,?_,es.1⟩
  · by_contra! h
    have low : A ≤ A-e := ok n (A-e) h
    linarith
  · intro s h
    rw [← ku,← h]
    exact upper s
  intro s cs hs
  have big (x : V) (mem : x ∈ s) : P.peak-2*e < P.w n x := by
    have l := upper (s.erase x)
    have eq : ((s.erase x).card : ℝ) + 1 = k := by
      exact_mod_cast (Finset.card_erase_add_one mem).trans cs
    rw [P.finiteMass] at l hs
    rw [← Finset.add_sum_erase s (P.w n) mem] at hs
    rw [show ((s.erase x).card : ℝ) = k-1 by linarith,sub_mul,ku,one_mul] at l
    linarith
  refine ⟨fun x mem => ⟨big x mem,(small x).trans_lt ut⟩,?_⟩
  intro t ct ne
  obtain ⟨x,xs,xt⟩ := Finset.not_subset.mp (show ¬s ⊆ t from
    fun sub => ne (Finset.eq_of_subset_of_card_le sub (by omega)).symm)
  have l := P.later alt capb n ((le_max_left _ _).trans hn) (insert x t)
    (by rw [Finset.card_insert_of_notMem xt,ct])
  rw [P.finiteMass,Finset.sum_insert xt,← P.finiteMass] at l
  have h := big x xs
  have eq : 4*g = A+P.peak-b := by unfold g; linarith
  linarith

#print axioms noBarrier
#print axioms gapSets
end
end Persistence.Process
