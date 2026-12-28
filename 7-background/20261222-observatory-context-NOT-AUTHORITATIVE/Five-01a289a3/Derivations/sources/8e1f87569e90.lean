import SourcePair

/-! Coverage and prediction along the run imply a first return at sixteen. The proof assumes neither a period nor a bound on waiting times. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 18000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

variable {r : Rule} {s : Key}

theorem slide (r : Rule) (x : State) (n : Nat) :
    orbit r (tick r x) n = orbit r x (n+1) := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg (tick r) ih

theorem cut (r : Rule) (x : State) {i j : Nat} (l : i ≤ j)
    (e : orbit r x i = orbit r x j) : orbit r x (j-i) = x := by
  induction i generalizing j with
  | zero => exact e.symm
  | succ i ih =>
    cases j with
    | zero => omega
    | succ j => rw [Nat.succ_sub_succ_eq_sub]; exact ih (Nat.le_of_succ_le_succ l) (cancel r _ _ e)

theorem loop (r : Rule) (x : State) {p : Nat} (e : orbit r x p = x) (n : Nat) :
    orbit r x (p+n) = orbit r x n := by
  induction n with
  | zero => exact e
  | succ n ih => exact congrArg (tick r) ih

theorem reduce (r : Rule) (x : State) {p : Nat} (pos : 0 < p)
    (e : orbit r x p = x) (n : Nat) :
    ∃ i, i < p ∧ orbit r x n = orbit r x i := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases t : n < p
    · exact ⟨n,t,rfl⟩
    obtain ⟨i,l,h⟩ := ih (n-p) (by omega)
    exact ⟨i,l,(show orbit r x n = orbit r x (n-p) from
      (congrArg (orbit r x) (show n = p + (n-p) by omega)).trans (loop r x e _)).trans h⟩

theorem lower (c : Covers r s) {p : Nat} (pos : 0 < p)
    (e : orbit r (seed s) p = seed s) : 16 ≤ p := by
  have sub : List.finRange 16 ⊆ (List.range p).map (point r s) := by
    intro g _
    obtain ⟨n,a⟩ := c g
    obtain ⟨i,b,d⟩ := reduce r _ pos e n
    exact List.mem_map.mpr ⟨i,List.mem_range.mpr b,(congrArg Prod.fst d).symm.trans a⟩
  simpa using (List.nodup_finRange 16).length_le_of_subset sub

theorem distinct_before (c : Covers r s) (h : Local r s) :
    ∀ i j, i < j → j < 16 → point r s i ≠ point r s j := by
  intro i j a b e
  have m := lower c (p := j-i) (by omega)
    (cut r _ (by omega) (criterion.mp ((current r s).mp h) i j e))
  omega

theorem fills (c : Covers r s) (h : Local r s) (g : G) :
    ∃ i, i < 16 ∧ point r s i = g := by
  let f : Fin 16 → G := fun i => point r s i.val
  have inj (i j : Fin 16) (e : f i = f j) : i = j := by
    by_cases l : i.val < j.val
    · exact False.elim (distinct_before c h _ _ l j.isLt e)
    by_cases u : j.val < i.val
    · exact False.elim (distinct_before c h _ _ u i.isLt e.symm)
    omega
  by_cases a : g ∈ (List.finRange 16).map f
  · obtain ⟨i,_,d⟩ := List.mem_map.mp a
    exact ⟨_,i.isLt,d⟩
  have nd : ((List.finRange 16).map f).Nodup := List.pairwise_map.mpr
    (List.Pairwise.imp (fun ne e => ne (inj _ _ e)) (List.nodup_finRange 16))
  have sub : g :: (List.finRange 16).map f ⊆ List.finRange 16 :=
    fun {_} _ => List.mem_finRange _
  have bad := (List.nodup_cons.mpr ⟨a,nd⟩).length_le_of_subset sub
  simp at bad

theorem closes (c : Covers r s) (h : Local r s) : orbit r (seed s) 16 = seed s := by
  obtain ⟨i,l,d⟩ := fills c h (point r s 16)
  have t := cut r _ (Nat.le_of_lt l) (criterion.mp ((current r s).mp h) i 16 d)
  have u := lower c (by omega) t
  rwa [show 16-i = 16 by omega] at t

#print axioms slide
#print axioms cut
#print axioms loop
#print axioms reduce
#print axioms lower
#print axioms distinct_before
#print axioms fills
#print axioms closes
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
