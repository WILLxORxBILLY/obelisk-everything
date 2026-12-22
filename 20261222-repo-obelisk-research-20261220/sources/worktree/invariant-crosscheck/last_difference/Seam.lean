import Tracks
namespace LastDifference
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P} {p a b : P}

-- Write a ring of N sites as x 0 ... x (N-1), with x N = x 0.
-- The only site whose answer is unrestricted is 0.
theorem singleException (h : Axiom H) (m : Room P) (x : ℕ → P) (N : ℕ) (size : 2 ≤ N)
    (closes : x N = x 0)
    (same : ∀ i, i+2 ≤ N → s H (x i) (x (i+2)) (x (i+1)) = p) :
    (∀ i, 0 < i → i < N → x i = p) ∧ s H (x (N-1)) (x 1) (x 0) = x 0 := by
  have first : x 1 = p := by
    by_contra bad
    have active (i : ℕ) (l : i < N) : p ≠ x (i+1) := by
      induction i with
      | zero => exact Ne.symm bad
      | succ i ih =>
        exact (localStep h m (ih (by omega)) (same i (by omega))).2.1
    obtain ⟨pa,_,ab,_⟩ := localStep h m (Ne.symm bad) (same 0 size)
    have noRepeat := (freeRay h pa (Ne.symm bad) ab).1
    have align (k : ℕ) (le : k ≤ N) : x k = ray H p (x 0) (x 1) k := by
      induction k using Nat.twoStepInduction with
      | zero => rfl
      | one => rfl
      | more i ih hi =>
        have e := (localStep h m (active i (by omega)) (same i le)).2.2.2.2.2
        rw [ray,← ih (by omega),← hi (by omega)]
        exact e.symm
    have rep : ray H p (x 0) (x 1) N = ray H p (x 0) (x 1) 0 := (align N le_rfl).symm.trans closes
    have := noRepeat rep
    omega
  have allp (i : ℕ) (lt : i+1 < N) : x (i+1) = p := by
    induction i with
    | zero => exact first
    | succ i ih =>
      by_contra ne
      exact (localStep h m (Ne.symm ne) (same (i+1) (by omega))).1 (ih (by omega)).symm
  have full (i : ℕ) (pos : 0 < i) (lt : i < N) : x i = p := by
    cases i with
    | zero => omega
    | succ j => exact allp j lt
  refine ⟨full,?_⟩
  rw [full (N-1) (by omega) (by omega),first,diag,id_eq]

-- Close a finite segment of any active uniform infinite line.
-- Exactly the first and last sites break uniformity, and all N sites change.
theorem sharp (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b)
    (N : ℕ) (size : 3 ≤ N) :
    ∃ x : ℕ → P, Function.Injective x ∧ (∀ j, p ≠ x j) ∧
      (∀ i, i+2 < N → s H (x i) (x (i+2)) (x (i+1)) = p) ∧
      s H (x (N-1)) (x 1) (x 0) ≠ p ∧ s H (x (N-2)) (x 0) (x (N-1)) ≠ p ∧
      s H (x (N-1)) (x 1) (x 0) ≠ x 0 ∧ s H (x (N-2)) (x 0) (x (N-1)) ≠ x (N-1) := by
  obtain ⟨r,u,e,_⟩ := through h pa pb ab
  have m := of_triple pa pb ab
  have n := away h m u (z := 0) (by rwa [e])
  have inj := distinct h m u n
  let x (i : ℕ) := r i
  have xi : Function.Injective x := fun _ _ k => Int.ofNat_inj.mp (inj k)
  have eq (i : ℕ) : s H (x i) (x (i+2)) (x (i+1)) = p := by
    have hit := u (i+1)
    unfold reply at hit
    rw [add_sub_cancel_right] at hit
    exact hit
  refine ⟨x,xi,fun i => n i,fun i _ => eq i,?_,?_,?_,?_⟩
  · intro bad
    have k := (localStep h m (n 0) (u 0)).2.2.2.2.2
    have l := (localStep h m (n 0) bad).2.2.2.2.2
    have uniq : Function.Injective (s H p (r 0)) :=
      Function.Involutive.injective (((axiom_iff H).mp h).twice p (r 0))
    have got : r (-1) = r ↑(N-1) := uniq (k.trans l.symm)
    have := inj got
    omega
  · intro bad
    have k := (localStep h m (n ↑(N-1)) bad).2.2.2.2.2
    have good := eq (N-2)
    rw [show N-2+2=N by omega,show N-2+1=N-1 by omega] at good
    have l := (localStep h m (n ↑(N-1)) good).2.2.2.2.2
    have := xi (k.symm.trans l)
    omega
  · exact (h.fourth _ _ _ (xi.ne (show N-1 ≠ 1 by omega))
      (xi.ne (by omega)) (xi.ne (by omega))).2.2.1
  · exact (h.fourth _ _ _ (xi.ne (show N-2 ≠ 0 by omega))
      (xi.ne (by omega)) (xi.ne (by omega))).2.2.1

#print axioms singleException
#print axioms sharp
end
end LastDifference
