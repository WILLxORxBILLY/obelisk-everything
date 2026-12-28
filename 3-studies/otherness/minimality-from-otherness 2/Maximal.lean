import Incompatible
import Ladder

/-! No proper coarsening of any ladder kernel can preserve even
the measured separation of the root from every first state. -/
namespace ChangeQuestion.Maximal
open Return Record Incompatible Ladder
set_option autoImplicit false

def actions (n : Nat) := kernel (machine n) (r 0)

theorem exact_kernel {n : Nat} (hn : 3 ≤ n) {R : Rel} (h : Necessary R)
    (keep : Extends R (actions n)) : R = actions n := by
  let states := fun p t => ∃ u v, go (machine n) (r 0) u = p ∧ go (machine n) (r 0) v = t ∧ R u v
  have a : Admissible n states := by
    constructor
    · rintro _ _ ⟨u,v,p,t,e⟩
      exact ⟨v,u,t,p,h.eqv.symm e⟩
    · rintro _ _ ⟨u,v,p,t,e⟩ i
      refine ⟨u ++ [i],v ++ [i],?_,?_,h.right _ _ _ e⟩
      · rw [Return.append,p]; rfl
      · rw [Return.append,t]; rfl
    · rintro i ⟨u,v,p,t,e⟩
      exact h.first i (h.eqv.trans (keep [] u p.symm)
        (h.eqv.trans e (keep v [i] t)))
  funext u v
  apply propext
  refine ⟨fun e => ?_,keep u v⟩
  exact irreducible hn a ((reached hn _).mp ⟨u,rfl⟩) ((reached hn _).mp ⟨v,rfl⟩)
    ⟨u,v,rfl,rfl,e⟩

theorem measured {n : Nat} (hn : 3 ≤ n) :
    future (machine n) (r 0) = actions n :=
  exact_kernel hn (future_ok (data hn)) (follows _ _)

theorem distinct_counts {m n : Nat} (mn : m < n) : actions m ≠ actions n := by
  intro e
  have f : actions m (List.replicate m X) (List.replicate (m+1) X) := by
    unfold actions kernel
    rw [advance (Nat.zero_le m),advance (Nat.zero_le m)]
    congr 1
    omega
  rw [e] at f
  unfold actions kernel at f
  rw [advance (Nat.zero_le n),advance (Nat.zero_le n)] at f
  have g := Sum.inl.inj f
  omega

theorem antichain {m n : Nat} (hm : 3 ≤ m) (mn : m < n) :
    ¬ ∃ R, Necessary R ∧ Extends R (actions m) ∧ Extends R (actions n) := by
  rintro ⟨_,h,a,b⟩
  exact distinct_counts mn ((exact_kernel hm h a).symm.trans
    (exact_kernel (Nat.le_trans hm (Nat.le_of_lt mn)) h b))

end ChangeQuestion.Maximal
#print axioms ChangeQuestion.Maximal.exact_kernel
#print axioms ChangeQuestion.Maximal.measured
#print axioms ChangeQuestion.Maximal.distinct_counts
#print axioms ChangeQuestion.Maximal.antichain
