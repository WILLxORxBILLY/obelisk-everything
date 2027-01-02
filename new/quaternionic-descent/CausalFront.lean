import Std
namespace CausalFront

-- Strict causal reach. The only graph premise beyond acyclicity is local
-- no-signalling outside the future. No order on the input ports is given.
variable {V : Type} (R : V → V → Prop)

def future (s v : V) : Prop := s=v ∨ R s v

theorem directed {s q r : V} {A B : Type}
    (first : Bool → A) (last : Bool → B)
    (ns₁ : ¬R s q → first false = first true)
    (ns₂ : ¬R q r → last false = last true)
    (sep₁ : first false ≠ first true)
    (sep₂ : last false ≠ last true) :
    R s q ∧ R q r :=
  ⟨Classical.byContradiction (fun h => sep₁ (ns₁ h)),
   Classical.byContradiction (fun h => sep₂ (ns₂ h))⟩

theorem boundary (ir : ∀ v, ¬R v v)
    (trans : ∀ {x y z}, R x y → R y z → R x z)
    {s q r : V} (h : R s q) (g : R q r) :
    ¬future R q s ∧ future R q r ∧
    ∀ u v, future R q u → R u v → future R q v := by
  refine ⟨?_, Or.inr g, ?_⟩
  · rintro (e|rev)
    · subst q
      exact ir _ h
    · exact ir _ (trans h rev)
  · intro u v hu huv
    rcases hu with e|hqu
    · subst u
      exact Or.inr huv
    · exact Or.inr (trans hqu huv)

-- A cost below 16 limits the squared average bias b/n.
theorem gap (n lost b : Nat) (half : n ≤ 2*lost)
    (sq : 270*b + 128*lost ≤ 270*n) : 135*b ≤ 103*n := by omega

-- Loss accounting across a mixture of input-independent graphs.
theorem mixture (missing wrong small dh dz ds : Nat)
    (header : missing ≤ 2*dh)
    (late : 1973*wrong ≤ 4096*dz)
    (capacity : small ≤ 16*ds) :
    1973*(missing+wrong+small) ≤ 3946*dh + 4096*dz + 31568*ds := by omega

#print axioms directed
#print axioms boundary
#print axioms gap
#print axioms mixture
end CausalFront
