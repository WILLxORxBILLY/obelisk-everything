import Replies

/-!
A neutral empty input and well-defined transposition replace all
four insertion rules. Input association enters only through the responses.
-/
namespace Obelisk.Grouping.Replies

variable {X D : Type*} [MulOneClass X] {K : X → X → D} {z : D}

def SwapStable (K : X → X → D) :=
  ∀ a b c d, K a b = K c d → K b a = K d c

theorem tests_of_empty (self : ∀ a, K a a = z) (empty : ∀ a, K 1 a = z)
    (swap : SwapStable K) (grouping : ∀ a b c p, K ((a*b)*c) p = K (a*(b*c)) p)
    (det : Determines K) : Tests K z := by
  have front (a b : X) : K (a*b) a = K b a := by
    simpa only [one_mul] using det a b a 1 b a ((self a).trans (empty a).symm) rfl
  have back (a b : X) : K (b*a) a = K b a := by
    simpa only [mul_one] using det b a a b 1 a rfl ((self a).trans (empty a).symm)
  exact ⟨self,front,back,fun a b => swap _ _ _ _ (front a b),
    fun a b => swap _ _ _ _ (back a b),grouping⟩

theorem boundary_iff (cover : Packed K) :
    ((∀ a, K a a = z) ∧ (∀ a, K 1 a = z) ∧ SwapStable K ∧
      (∀ a b c p, K ((a*b)*c) p = K (a*(b*c)) p) ∧ Determines K) ↔
      (Tests K z ∧ Determines K) := by
  constructor
  · rintro ⟨self,empty,swap,grouping,det⟩
    exact ⟨tests_of_empty self empty swap grouping det,det⟩
  · rintro ⟨tests,det⟩
    have empty (a : X) : K 1 a = z := by
      simpa only [mul_one,tests.diagonal] using (tests.front a 1).symm
    obtain ⟨f,join,_⟩ := (unique cover).mp det
    let _ := derivedMonoid cover tests join
    have split := splits cover tests join
    refine ⟨tests.diagonal,empty,?_,tests.grouping,det⟩
    intro a b c d eq
    apply (split.unit a b).mul_left_cancel
    rw [split.reverse,eq,split.reverse]

theorem unital_criterion (cover : Packed K) (self : ∀ a, K a a = z)
    (empty : ∀ a, K 1 a = z) (swap : SwapStable K)
    (grouping : ∀ a b c p, K ((a*b)*c) p = K (a*(b*c)) p) :
    Determines K ↔ ∃! f, Joins K f ∧ Other K f ∧
      ∃ g : CommGroup D, g.mul = f ∧ g.one = z := by
  constructor
  · intro det
    exact (criterion cover (tests_of_empty self empty swap grouping det)).mp det
  · rintro ⟨f,⟨join,_⟩,_⟩ a b p c d q ac bd
    rw [join,join c d q,ac,bd]

end Obelisk.Grouping.Replies
#print axioms Obelisk.Grouping.Replies.tests_of_empty
#print axioms Obelisk.Grouping.Replies.boundary_iff
#print axioms Obelisk.Grouping.Replies.unital_criterion
