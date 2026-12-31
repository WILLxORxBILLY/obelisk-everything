import Std
namespace Routing

-- A positive return to a requested coordinate has a predecessor. Only
-- strict forward alternatives are allowed. No enumeration is required.
variable {I D : Type}
theorem fixed (active : I → Prop) (rank : I → Nat) (send : I → I)
    (cover : ∀ i, active i → ∃ j, active j ∧ send j = i)
    (forward : ∀ j, active j → active (send j) → j ≠ send j → rank j < rank (send j))
    (i : I) (hi : active i) : send i = i := by
  suffices ∀ k : Nat, ∀ t, rank t < k → active t → send t = t from
    this (rank i + 1) i (Nat.lt_succ_self _) hi
  intro k
  induction k with
  | zero => intro t ht; exact False.elim (Nat.not_lt_zero (rank t) ht)
  | succ k ih =>
    intro t ht ha
    obtain ⟨j,hj,e⟩ := cover t ha
    by_cases same : j = send j
    · have eq : j = t := same.trans e
      exact (congrArg send eq).symm.trans e
    · have hlt := forward j hj (e.symm ▸ ha) same
      rw [e] at hlt
      have bound : rank j < k := Nat.lt_of_lt_of_le hlt (Nat.le_of_lt_succ ht)
      exact False.elim (same (ih j bound hj).symm)

-- Instance selection may even designate absent or unrelated roles.
-- Delivery coverage excludes those choices on the active subset.
theorem genuine (active : I → Prop) (rank : I → Nat) (dest : D → I)
    (original chosen : I → D) (positive : I → D → Prop)
    (cover : ∀ i, active i → ∃ j, active j ∧ positive j (chosen j) ∧ dest (chosen j) = i)
    (acyclic : ∀ j d, active j → positive j d → active (dest d) →
      j ≠ dest d → rank j < rank (dest d))
    (noCopy : ∀ j d, active j → positive j d → dest d = j → d = original j)
    (i : I) (hi : active i) :
    positive i (chosen i) ∧ chosen i = original i := by
  let next : I → I := fun j => dest (chosen j)
  -- A missing positive edge can be replaced by a formal self edge
  -- while proving surjectivity. The actual predecessor then certifies it.
  classical
  let send : I → I := fun j => if positive j (chosen j) then next j else j
  have all : ∀ t, active t → send t = t := by
    apply fixed active rank send
    · intro t ht
      obtain ⟨j,hj,p,e⟩ := cover t ht
      exact ⟨j,hj,by simpa [send,next,p] using e⟩
    · intro j hj hs ne
      by_cases p : positive j (chosen j)
      · simp only [send,p,if_true,next] at hs ne ⊢
        exact acyclic j _ hj p hs ne
      · exact False.elim (ne (by simp [send,p]))
  obtain ⟨j,hj,p,e⟩ := cover i hi
  have back : dest (chosen j) = j := by simpa [send,next,p] using all j hj
  have eq : j = i := back.symm.trans e
  subst j
  exact ⟨p,noCopy _ _ hi p e⟩

-- A clean recipient has no prior term. The last bit is literally the
-- first increment paired with the actual return. Omissions zero it.
def receiver (old offer first contact last : Bool) :=
  last && (old ^^ ((first && offer) && contact))
theorem blank (offer first contact last : Bool) :
    receiver false offer first contact last = true ↔
      offer = true ∧ first = true ∧ contact = true ∧ last = true := by
  cases offer <;> cases first <;> cases contact <;> cases last <;> decide
theorem stale :
    receiver true true true false true = receiver false true true true true := rfl
#print axioms fixed
#print axioms genuine
#print axioms blank
#print axioms stale
end Routing
