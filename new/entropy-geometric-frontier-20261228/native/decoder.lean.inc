-- Same .obl propositions with linear certificates of factorization.
theorem from_table (r q : List Nat) (f : Nat → Nat)
    (h0 : f 0 = 0) (hq : q = r.map f) {n : Nat} :
    ObeliskUnified.Covers (fun i : Fin n => r.getD i.val 0)
      (fun i : Fin n => q.getD i.val 0) := by
  have eval (j : Nat) : q.getD j 0 = f (r.getD j 0) := by
    rw [hq, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_map]
    cases r[j]? with
    | none => exact h0.symm
    | some _ => rfl
  intro i j e
  exact (eval i.val).trans ((congrArg f e).trans (eval j.val).symm)
#print axioms from_table
