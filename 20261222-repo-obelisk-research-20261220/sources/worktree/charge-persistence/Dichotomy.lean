import Limit

namespace Persistence.Process
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
variable (P : Process B)

theorem positivePeak (alt : B.IsAlt) (nd : B.Nondegenerate) (hp : 0 < P.peak)
    {tol : ℝ} (tp : 0 < tol) :
    Finite V ∧ ∃ N, ∀ n ≥ N, ∀ x, x ≠ 0 → |P.w n x - P.peak| < tol := by
  classical
  obtain ⟨N,k,A,g,e,kp,gp,ep,es,et,eg,tail⟩ := P.gapSets alt hp tp
  obtain ⟨s,cs,hs⟩ := (tail N le_rfl).1
  have stay (n : ℕ) (hn : N ≤ n) : A-e < P.mass n s := by
    induction n, hn using Nat.le_induction with
    | base => exact hs
    | succ n hn ih =>
      obtain ⟨t,ct,ht⟩ := (tail (n+1) (by omega)).1
      have eq : s = t := by
        by_contra ne
        obtain ⟨x,xs,xt⟩ := Finset.not_subset.mp (show ¬s ⊆ t from
          fun sub => ne (Finset.eq_of_subset_of_card_le sub (by omega)))
        obtain ⟨_,capn,sep,_⟩ := tail n hn
        obtain ⟨big,gap⟩ := sep s cs ih
        have h := P.penalty n (S := (t : Set V)) (b := A+e) (g := g) x
        have bnd (q : V) : P.mass n (turn B q ⁻¹' (t : Set V)) ≤ A+e := by
          obtain ⟨u,cu,eu⟩ := pull alt q t
          rw [← eu]
          exact capn u (cu.trans ct)
        have drop : P.mass n (turn B x ⁻¹' (t : Set V)) + g ≤ A+e := by
          obtain ⟨u,cu,eu⟩ := pull alt x t
          have diff : u ≠ s := by
            rintro rfl
            have mem : x ∈ (u : Set V) := xs
            rw [eu,Set.mem_preimage,Otherness.Return.self alt] at mem
            exact xt mem
          rw [← eu]
          linarith [gap u (cu.trans ct) diff]
        have px : P.peak/2 < P.w n x := by linarith [(big x xs).1]
        linarith [h bnd drop,mul_lt_mul_of_pos_right px gp]
      rw [eq]
      exact ht
  obtain ⟨x,xs⟩ := Finset.card_pos.mp (cs.symm ▸ kp : 0 < s.card)
  have xn : x ≠ 0 := by
    intro h
    have high := ((tail N le_rfl).2.2.1 s cs hs).1 x xs
    rw [h,P.silent] at high
    linarith
  have allActive : ∀ y, y ≠ 0 → y ∈ (s : Set V) := by
    apply P.noBarrier alt nd s xn xs N gp
    intro n hn q nq
    obtain ⟨u,cu,eu⟩ := pull alt q s
    have diff : u ≠ s := by
      intro eq
      apply nq
      rw [eq] at eu
      intro z
      exact Set.ext_iff.mp eu.symm z
    rw [← eu]
    obtain ⟨_,_,sep,le⟩ := tail n hn
    linarith [(sep s cs (stay n hn)).2 u (cu.trans cs) diff,stay n hn]
  constructor
  · have inside (y : V) : y ∈ insert (0:V) s := by
      by_cases h : y = 0
      · simp [h]
      exact Finset.mem_insert_of_mem (allActive y h)
    exact Finite.of_injective (fun y => (⟨y,inside y⟩ : ↥(insert (0:V) s)))
      (fun _ _ a => congrArg Subtype.val a)
  refine ⟨N,?_⟩
  intro n hn y hy
  obtain ⟨l,u⟩ := ((tail n hn).2.2.1 s cs (stay n hn)).1 y (allActive y hy)
  rw [abs_lt]
  constructor <;> linarith

theorem escape [Infinite V] (alt : B.IsAlt) (nd : B.Nondegenerate)
    {tol : ℝ} (tp : 0 < tol) : ∃ N, ∀ n ≥ N, ∀ x, P.w n x < tol := by
  have z : P.peak ≤ 0 := by
    by_contra! h
    have : Finite V := (P.positivePeak alt nd h tp).1
    exact not_finite V
  obtain ⟨N,h⟩ := P.peakFacts.2.1 (tol/2) (by linarith)
  refine ⟨N,?_⟩
  intro n hn x
  have le := P.later alt h n hn {x} (by simp)
  rw [P.finiteMass,Finset.sum_singleton] at le
  linarith

#print axioms positivePeak
#print axioms escape
end
end Persistence.Process
