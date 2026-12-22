import TwoReadings
/-! Pair-order detection follows from a single shared order bit.
If the history is asymmetric, some letter is already a product of
the other two. A noncommuting image then detects all three orders. -/
namespace TwistStudy.Memory.Privilege
open Return Joint Auxiliary
set_option maxHeartbeats 30000000
set_option synthInstance.maxSize 4096
variable {m : Machine} {x : X} {t : Bool} {s : Send} {c : Kit}

theorem noncommuting (a : Active t s) : ∃ i j, prod t (s i) (s j) ≠ prod t (s j) (s i) := by
  apply Classical.byContradiction; intro no
  have comm (i j) : prod t (s i) (s j) = prod t (s j) (s i) :=
    Classical.byContradiction fun e => no ⟨i,j,e⟩
  have all (r : E) (h : ∀ i, prod t r (s i) = prod t (s i) r) (w) :
      prod t r (away t s w) = prod t (away t s w) r := by
    induction w with
    | nil => rw [away,(unitE _ _).1,(unitE _ _).2.1]
    | cons i w ih => rw [away,← assoc,h,assoc,ih,← assoc]
  obtain ⟨u,v,h⟩ := a
  rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2] at h
  exact h (all _ (fun i => (all _ (comm i) u).symm) v)

def aliasAt (c : Kit) (i j k : Key) :=
  Equivalent c [i] [j,k] ∨ Equivalent c [i] [k,j]
theorem alias_of_failure {i j k : Key} (desc : Sufficient m x c) (n : ¬Pass m x i j k) :
    aliasAt c i j k := by
  rw [Pass,decode,Origin] at n
  by_cases h : step m i x = step m j (step m k x)
  · exact Or.inl (desc _ _ h)
  · exact Or.inr (desc _ _ (Classical.byContradiction (fun e => n ⟨h,e⟩)))

theorem alias_orders (p : Models c t s) (a : Sensitive c)
    (h : aliasAt c 0 1 2 ∨ aliasAt c 1 0 2 ∨ aliasAt c 2 0 1) :
    allOrders c := by
  have n := noncommuting ((sensitive p).mp a)
  simp only [aliasAt,allOrders,splitOrder,p _ _] at h ⊢
  revert n h
  rw [tab s]
  generalize s 0 = i
  generalize s 1 = j
  generalize s 2 = k
  cases t <;> revert i j k <;> decide +kernel

theorem orders (r : Reuse m x) (p : Models c t s) (b : CommonBit m x c) :
    allOrders c := by
  obtain ⟨a,desc⟩ := (shares_iff r p).mp b
  by_cases ok : m.Test
  · exact ((readout p).1.mp ((sufficient_iff p a ok x).mp desc)).1
  · apply alias_orders p a
    rcases (classification r).2.2.mpr ok with ⟨_,l,_⟩|⟨l,_,_⟩|⟨l,_,_⟩
    · exact Or.inr (Or.inl (alias_of_failure desc l))
    · exact Or.inl (alias_of_failure desc l)
    · exact Or.inl (alias_of_failure desc l)

theorem branch (p : Models c t s) (a : allOrders c) : SameLaw c ↔ t = true := by
  rw [(readout p).1,and_iff_right a]
  simp only [allOrders,twoLive,persists,splitOrder,p _ _] at a ⊢
  revert a
  rw [tab s]
  generalize s 0 = i
  generalize s 1 = j
  generalize s 2 = k
  cases t <;> revert i j k <;> decide +kernel

#print axioms noncommuting
#print axioms alias_orders
#print axioms orders
#print axioms branch
end TwistStudy.Memory.Privilege
