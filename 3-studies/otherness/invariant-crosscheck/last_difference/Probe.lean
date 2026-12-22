import Obelisk
import Shared
import Persistence
import Directed
import Seam
import Samples

namespace LastDifference
open Obelisk.One
noncomputable section

def left (i : ℤ) := i-1
def right (i : ℤ) := i+1

theorem lineGraph : Mutual left right ∧ DoubleRay left right := by
  constructor
  · intro i j k
    rcases k with h|h
    · right; unfold left at h; unfold right; omega
    · left; unfold right at h; unfold left; omega
  exact ⟨id,Function.injective_id,fun _ => .inl ⟨rfl,rfl⟩⟩

open PortPairs.Line in
theorem actual :
    (∃ x : ℤ → Pt, Function.Injective x ∧ (∀ i, run table left right x i = none) ∧
      ∃ T : Pt → Pt, (∀ i, edge table none x i = T) ∧ (∀ n : ℕ, 0 < n → T^[n] ≠ id)) ∧
    ¬ Encounter.Rec (run table left right) Other := by
  have pa : (none : Pt) ≠ some 0 := by decide
  have pb : (none : Pt) ≠ some 1 := by decide
  have ab : (some 0 : Pt) ≠ some 1 := by decide
  have h := rational_model
  have m := of_triple pa pb ab
  refine ⟨?_,fun recov => (exactOther h lineGraph.1 pa pb ab).mp recov lineGraph.2⟩
  obtain ⟨r,u,x,_⟩ := through h pa pb ab
  have n := away h m u (z := 0) (by rwa [x])
  exact ⟨r,distinct h m u n,u,edge table none r 0,fun i => agreement h m u n i 0,
    (translation h m u n 0).2.2⟩

-- Without mutuality a directed network can erase on an infinite graph
-- containing no two-sided component of mutually used inputs.
def downL (v : ℕ × ℤ) := (v.1+1,v.2-1)
def downR (v : ℕ × ℤ) := (v.1+1,v.2+1)

theorem directedBoundary {P : Type} {H : Op P} (h : Axiom H)
    {p a b : P} (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b) :
    ¬ DoubleRay downL downR ∧
    ∃ x, Other x ∧ ∀ i, run H downL downR x i = p := by
  constructor
  · rintro ⟨e,_,t⟩
    have k (z : ℤ) : (e (z-1)).1 = (e z).1+1 ∧ (e (z+1)).1 = (e z).1+1 := by
      rcases t z with ⟨f,g⟩|⟨f,g⟩ <;> rw [← f,← g] <;> exact ⟨rfl,rfl⟩
    have r := (k 0).2
    have l := (k 1).1
    norm_num at r l
    omega
  obtain ⟨r,u,e,f⟩ := through h pa pb ab
  refine ⟨fun v => r v.2,⟨(0,0),(0,1),?_⟩,fun v => u v.2⟩
  change r 0 ≠ r 1
  rwa [e,f]

#print axioms lineGraph
#print axioms actual
#print axioms directedBoundary
#print axioms Obelisk.One.Axiom.fourth
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PortPairs.Line.rational_model
end
end LastDifference
