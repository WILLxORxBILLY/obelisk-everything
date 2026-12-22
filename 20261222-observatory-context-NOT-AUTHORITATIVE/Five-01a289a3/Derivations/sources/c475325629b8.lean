import CrossingUniversal

/-! Site-independent composition means that after an equivariant
comparison the face depends only on the two increments. It does not
identify the physical interior and exterior points. -/
namespace Cross
open Junction
open ObeliskV6.Bridges.CosetLoops (primitive overlap axis power)
open ObeliskV6.Bridges.QuaternionFourClass (pq)

def onSteps (D : K4 → K4 → Int) : Obj := fun x y z => D (y-x) (z-y)
def Forgets (F : Obj) := ∃ D i, Hom F (onSteps D) i

theorem noStep (D : K4 → K4 → Int) : Exchanges (onSteps D) nil := by
  have sub : ∀ x y, turn x - turn y = x-y := by decide
  constructor
  · intro a b c
    simp only [nil,onSteps,sub]
    omega
  · intro x y; rfl

variable {t : Fin 2} (B : Box t) (s r : Bool)

def valid (F : Obj) :=
  let A := outside (B.side s) (B.side (!s))
  ModuleLaw (bulk t) A A (decor (B.side s) t (B.a s)) (decor (B.side (!s)) t (B.a (!s))) F

theorem typed : valid B s (route B s r) := by
  have o := orbitSites _ _ _ (B.distinct s r) (B.distinct (!s) r).symm (B.sides s)
  have f : Fixed (B.side s) (outside (B.side s) (B.side (!s))) :=
    fun x y => (o x).1.trans (o y).1.symm
  have g : Fixed (B.base r) (inside (B.side s) (B.base r) (B.side (!s))) :=
    fun x y => (o x).2.2.1.trans (o y).2.2.1.symm
  have h : Fixed (B.side (!s)) (outside (B.side s) (B.side (!s))) :=
    fun x y => (o x).2.1.trans (o y).2.1.symm
  exact balanced (closedBulk t) (fullJunction (B.distinct s r) (B.leg s r) f g)
    (fullJunction (B.distinct (!s) r).symm (back B (!s) r) g h)

theorem directFace (h : direct B s) :
    ∃ D, valid B s (onSteps D) := by
  let i := B.side s
  let k := B.side (!s)
  let A := outside i k
  let P := primitive (overlap i k t (B.a (!s)-B.a s))
  refine ⟨fun u v => P (code (power (axis i k) u)) (code (power (axis i k) v)),?_⟩
  have o := orbitSites _ _ _ (B.distinct s false) (B.distinct (!s) false).symm (B.sides s)
  have f : Fixed i A := fun x y => (o x).1.trans (o y).1.symm
  have g : Fixed k A := fun x y => (o x).2.1.trans (o y).2.1.symm
  have kk : i ≠ k := B.sides s
  intro a b c d
  have j := baseLaw (t:=t) (l:=B.a s) (r:=B.a (!s)) kk h f g a b c d
  simp only [df,start,slot,A,increment i k kk] at j
  rw [diagZero]
  simp only [Int.sub_zero,onSteps,P]
  exact j

theorem forget_iff : Forgets (route B s r) ↔ t = 0 := by
  constructor
  · rintro ⟨D,i,z⟩
    obtain ⟨p,e,_,l⟩ := transfer (noStep D) (backwards z)
    have k := residue B s r e
    have a : lag nil = 0 := rfl
    omega
  · intro z
    obtain ⟨D,h⟩ := directFace B s ((diagonals B s r).1.mpr z)
    refine ⟨D,compare ?_ (fixedHalf B s r) ?_⟩
    · intro a b c d
      have i := h a b c d
      have j := typed B s r a b c d
      unfold df
      omega
    · intro a b c
      have k : ∀ x y, halfTurn x - halfTurn y = x-y := by decide
      simp only [onSteps,k]

end Cross
#print axioms Cross.noStep
#print axioms Cross.typed
#print axioms Cross.directFace
#print axioms Cross.forget_iff
