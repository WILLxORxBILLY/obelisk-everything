import Conjugacy
import Depth

/-! Reading a lifted F19 crossing through one observable. -/
namespace Cross
open Future Turns Depth Conjugacy
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 50000

def lhs (c : Table) (a x y : X) := R c a (R c y x)
def rhs (c : Table) (a x y : X) := R c (R c a y) (R c a x)
def label (a x y : G) := T a (T y x)
def error (c : Table) (a x y : G) :=
  (lhs c (false,a) (false,x) (false,y)).1 ^^ (rhs c (false,a) (false,x) (false,y)).1
def visible {O : Type} (v : X → O) (g : G) := v (false,g) ≠ v (true,g)

theorem unsigned : ∀ a x y, T (T a y) (T a x) = T a (T y x) := by decide +kernel

variable {O : Type} (c : Table) (v : X → O)

theorem changes (a x y : X) :
    ((lhs c a x y).1 ^^ (rhs c a x y).1) = error c a.2 x.2 y.2 := by
  by_cases xy : Active x y
  · have act : Active (R c a x) (R c a y) := (together _ _ _).trans xy
    have p := incidence_change _ _ a.2 xy
    change B x.2 y.2 = true at xy
    change B (T a.2 x.2) (T a.2 y.2) = true at act
    simp only [lhs,rhs,error,R,offset,act,xy,p,↓reduceIte,Bool.false_xor]
    generalize c x.2 y.2 = u
    generalize c (T y.2 x.2) a.2 = t
    generalize c x.2 a.2 = r
    generalize c y.2 a.2 = s
    generalize c (T a.2 x.2) (T a.2 y.2) = w
    generalize B x.2 a.2 = b
    generalize B y.2 a.2 = d
    generalize x.1 = f
    generalize y.1 = g
    generalize a.1 = h
    revert u t r s w b d f g h
    set_option synthInstance.maxSize 4096 in
      decide +kernel
  · have quiet (u w z : X) (n : ¬Active w z) : lhs c u w z = rhs c u w z := by
      unfold lhs rhs
      rw [(fixed c z w).mpr n,(fixed c (R c u z) (R c u w)).mpr (by
        unfold Active
        rw [projection,projection,together]
        exact n)]
    unfold error
    rw [quiet a x y xy,quiet (false,a.2) (false,x.2) (false,y.2) xy,Bool.xor_self,Bool.xor_self]

theorem detected (a x y : X) :
    v (lhs c a x y) ≠ v (rhs c a x y) ↔
      visible v (label a.2 x.2 y.2) ∧ error c a.2 x.2 y.2 = true := by
  rw [← changes]
  have e : (rhs c a x y).2 = label a.2 x.2 y.2 := unsigned _ _ _
  have q : (lhs c a x y).2 = label a.2 x.2 y.2 := rfl
  generalize label a.2 x.2 y.2 = z at *
  generalize lhs c a x y = l at *
  generalize rhs c a x y = r at *
  obtain ⟨i,u⟩ := l
  obtain ⟨j,w⟩ := r
  change w = z at e
  change u = z at q
  subst w; subst u
  cases i <;> cases j <;> simp [visible,ne_comm]

def After (a : X) := ∀ x y, Same (R c) v (lhs c a x y) (rhs c a x y)
def Carries (a : X) := ∀ x y, lhs c a x y = rhs c a x y

theorem criterion (a : X) : After c v a ↔ Blind v ∨ Carries c a := by
  constructor
  · intro h
    by_cases blind : Blind v
    · exact .inl blind
    right
    intro x y
    rcases trichotomy.mp (h x y) with e|⟨_,e⟩|e
    · exact e
    · exact (blind e).elim
    · exact (blind (fun z => e z (Turns.flip z))).elim
  · rintro (blind | ok) x y
    · exact full c (.inr (.inl ⟨(unsigned _ _ _).symm,blind⟩))
    · exact full c (.inl (ok _ _))

#print axioms unsigned
#print axioms changes
#print axioms detected
#print axioms criterion
end Cross
