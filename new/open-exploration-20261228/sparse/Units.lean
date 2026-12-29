import Boundary
namespace Boundary
set_option autoImplicit false
variable {X : Type} [Mul X]
def L (a x : X) := ∃ p, a=p*x
def Stays (P : X → Prop) (y : X) :=
  ∀ u, P u → y*u=y → ∀ x, Ideal y x → x*u=x
def Predicts (P : X → Prop) (y : X) :=
  ∀ x, Ideal y x ↔ ∀ u, P u → y*u=y → x*u=x
def Witnesses (P : X → Prop) (y : X) :=
  ∀ a, Edge L (Ideal y) a → ∃ u, P u ∧ y*u=y ∧ a*u≠a

-- No mutual cancellation, commutativity, pairing or reversibility is needed.
theorem arbitrary (s : Laws X) (l : List X) (all : ∀ x, x ∈ l)
    (P : X → Prop) (y : X) :
    Predicts P y ↔ Stays P y ∧ Witnesses P y := by
  have re (x : X) : L x x := ⟨s.one,(s.left x).symm⟩
  have tr (a x t : X) (p : L a x) (q : L x t) : L a t := by
    obtain ⟨v,rfl⟩ := p
    obtain ⟨w,rfl⟩ := q
    exact ⟨v*w,(s.assoc _ _ _).symm⟩
  constructor
  · intro h
    refine ⟨fun u hu f x hx => (h x).mp hx u hu f,?_⟩
    intro a ha
    apply Classical.byContradiction
    intro bad
    exact ha.1 ((h a).mpr fun u hu f => Classical.byContradiction
      fun ne => bad ⟨u,hu,f,ne⟩)
  · rintro ⟨safe,cover⟩ x
    constructor
    · exact fun hx u p f => safe u p f x hx
    · intro t
      apply Classical.byContradiction
      intro bad
      obtain ⟨a,ha,⟨p,rfl⟩⟩ := boundary re tr l all x bad
      obtain ⟨u,hu,f,ne⟩ := cover _ ha
      exact ne (by rw [s.assoc,t _ hu f])

theorem leftClosed (s : Laws X) (P : X → Prop) (y : X) (h : Predicts P y) :
    Closed y := by
  intro a x d i
  obtain ⟨p,q,rfl⟩ := d
  obtain ⟨z,rfl⟩ := i
  have iq : Ideal y (y*z*q) := ⟨z*q,s.assoc _ _ _⟩
  apply (h _).mpr
  intro u hu f
  rw [s.assoc p (y*z) q, s.assoc, (h _).mp iq _ hu f]

-- The paper gives a sufficient algebraic reason for this implication.
theorem closedCriterion (s : Laws X) (l : List X) (all : ∀ x, x ∈ l)
    (P : X → Prop) (y : X) (compatible : Closed y → Stays P y) :
    Predicts P y ↔ Closed y ∧ Witnesses P y := by
  exact ⟨fun p => ⟨leftClosed s P y p, ((arbitrary s l all P y).mp p).2⟩,
    fun h => (arbitrary s l all P y).mpr ⟨compatible h.1,h.2⟩⟩

#print axioms arbitrary
#print axioms leftClosed
#print axioms closedCriterion
end Boundary
