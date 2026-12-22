import CrossingCells

/-! Compare the two actual routes between the same fields. The comparison
can preserve sites or exchange them. Identifying a site flip with field
reversal is an explicit lift of the geometric operation. -/
namespace Cross
open Junction
variable {t : Fin 2} (B : Box t) (s r u : Bool)

/-- The product site is calculated from the actual middle graph. -/
def siteAt (x : K4) : Fin 2 :=
  let i := B.side s
  let j := B.base r
  let k := B.side (!s)
  MixedSites.site j (step (outside i k x) (inside i j k x))

theorem siteFormula (x : K4) : siteAt B s r x = Fin.ofNat 2 x.val :=
  (orbitSites _ _ _ (B.distinct s r) (B.distinct (!s) r).symm (B.sides s) x).2.2.2.1

def view (w : Contact.Window) (label : Fin 2 → Bool) (x : K4) : Point :=
  field w (label (siteAt B s r x))

theorem geometric (w : Contact.Window) (label : Fin 2 → Bool) (d : label 0 ≠ label 1)
    (x : K4) :
    view B s u w label (turn x) = reverse (view B s r w label x) ∧
    view B s u w label (halfTurn x) = view B s r w label x := by
  have stepBit : ∀ x : K4, label (Fin.ofNat 2 (turn x).val) =
      !(label (Fin.ofNat 2 x.val)) := by
    have ok : ∀ x : K4, (Fin.ofNat 2 (turn x).val = 0 ∧ Fin.ofNat 2 x.val = 1) ∨
        (Fin.ofNat 2 (turn x).val = 1 ∧ Fin.ofNat 2 x.val = 0) := by decide
    intro a
    rcases ok a with h|h <;> rw [h.1,h.2] <;>
      cases e : label 0 <;> cases f : label 1 <;> simp_all
  have backBit : ∀ x : K4, Fin.ofNat 2 (halfTurn x).val = Fin.ofNat 2 x.val := by decide
  simp only [view,siteFormula,stepBit,backBit,(paths w _).1,and_self]

theorem routeIso : ∃ p, Hom (route B s r) (route B s u) p := by
  apply compare _ (fixedHalf B s r) (fixedHalf B s u)
  intro a b c d
  have h (k : Bool) := exactOverlap (B.distinct s k) (B.distinct (!s) k).symm
    (B.sides s) (B.leg s k) (back B (!s) k) a b c d
  have x := h r
  have y := h u
  unfold route
  omega

def Flip (F H : Obj) (p : Arrow) := Hom F (rotF H) p
def backLine (p : Arrow) := neg (rotL p)
def closedLine (p q : Arrow) := plus p (rotL q)
def reuse (i p q : Arrow) := Same p (plus i (plus q (rotL i)))

theorem canFlip : ∃ p, Flip (route B s r) (route B s u) p := by
  obtain ⟨i,h⟩ := routeIso B s r u
  obtain ⟨e,k⟩ := (square B s u).1
  exact ⟨_,chain h (show Hom _ (rotF _) e from k)⟩

variable {F H : Obj} {p q : Arrow}
theorem close (z : invariant F halfTurn) (x : Flip F H p) (y : Flip H F q) :
    Hom F F (closedLine p q) := by
  have a := rotate y
  rw [twice z] at a
  exact chain x a

theorem canUndo (z : invariant H halfTurn) (x : Flip F H p) :
    Flip H F (backLine p) ∧ Same (closedLine p (backLine p)) nil ∧
      Same (closedLine (backLine p) p) nil := by
  have a := rotate x
  rw [twice z] at a
  refine ⟨backwards a,⟨fun _ => 0,fun _ => rfl,?_⟩,⟨fun _ => 0,fun _ => rfl,?_⟩⟩
  · intro v w
    have k := x.2 v w
    have d : ∀ x, turn (turn x) = halfTurn x := by decide
    simp only [Zero,closedLine,backLine,rotL,restrictLine,plus,neg,nil,d]
    omega
  · intro v w
    simp only [Zero,closedLine,backLine,plus,neg,nil]
    omega

/-- A site's forward and reverse rules agree after transporting through
the same identification i on both legs. The criterion does not depend
on the choice of i, even when the routes are different. -/
theorem sameRule {i : Arrow}
    (h : Hom (route B s r) (route B s u) i)
    (x : Flip (route B s r) (route B s u) p)
    (y : Flip (route B s u) (route B s r) q) :
    reuse i p q ↔ measure (closedLine p q) = 8 * (t.val : Int) := by
  have e := chain h y
  have sq := (square B s r).2 (plus i q) e
  have z' : Hom (route B s r) (rotF (route B s u)) (plus i (plus q (rotL i))) :=
    chain h (chain y (rotate h))
  rw [reuse,cell_iff x z']
  have a : rotL i 0 2 = i 1 3 := rfl
  have b : rotL q 0 2 = q 1 3 := rfl
  simp only [measure,closedLine,readSquare,plus,a,b] at sq ⊢
  omega

theorem undoRule {i : Arrow} (h : Hom (route B s r) (route B s u) i)
    (x : Flip (route B s r) (route B s u) p) :
    reuse i p (backLine p) ↔ t = 0 := by
  have a := canUndo (fixedHalf B s u) x
  have k := (erase (close (fixedHalf B s r) x a.1)).mp a.2.1
  rw [sameRule B s r u h x a.1,k]
  omega

end Cross
#print axioms Cross.siteFormula
#print axioms Cross.geometric
#print axioms Cross.routeIso
#print axioms Cross.canFlip
#print axioms Cross.close
#print axioms Cross.canUndo
#print axioms Cross.sameRule
#print axioms Cross.undoRule
