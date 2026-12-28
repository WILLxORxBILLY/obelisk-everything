import FoldAccess

/-! Two lifted histories are endpoints of the same registered line.
We evaluate it only when both histories reach the same geometric site.
The values there are zero or a half-turn, including in arbitrary gauge. -/
namespace Halfway
open Junction Cross
abbrev I := Fin 4
def parity (x : I) := Fin.ofNat 2 x.val
def linked (x y : I) := parity x = parity y
def odd (p : Arrow) := measure p = 8
def readable (p : Arrow) (x y : I) := linked x y ∧ p x y % 16 = 8

theorem alternatives (x y : I) : linked x y ↔ y = x ∨ y = halfTurn x := by
  revert x y
  unfold linked parity
  decide

theorem changes (x : I) : halfTurn x ≠ x ∧ halfTurn (halfTurn x) = x := by
  revert x
  decide

variable {F H : Obj} {p q : Arrow}
theorem equalSites (e : Hom F F p) (x y : I) (h : linked x y) :
    p x y % 16 = if x = y then 0 else measure p := by
  rcases (alternatives _ _).mp h with rfl | rfl
  · have z := e.1 y y y
    simp only [ite_true]
    omega
  · have a := central e x
    have b := (changes x).1
    unfold Cross.Zero at a
    unfold Cross.measure
    simp only [Ne.symm b,ite_false] <;> omega

theorem detects (e : Hom F F p) (x y : I) :
    readable p x y ↔ odd p ∧ y = halfTurn x := by
  unfold readable odd
  constructor
  · rintro ⟨l,u⟩
    rw [equalSites e x y l] at u
    rcases (alternatives _ _).mp l with rfl | rfl
    · simp at u
    exact ⟨by split at u <;> omega,rfl⟩
  · rintro ⟨v,rfl⟩
    have l := (alternatives x _).mpr (.inr rfl)
    refine ⟨l,?_⟩
    rw [equalSites e _ _ l,v]
    have b := (changes x).1
    simp only [Ne.symm b,ite_false] <;> omega

theorem comparison (a : Hom F H p) (b : Hom F H q) :
    Hom F F (plus p (neg q)) ∧ (odd (plus p (neg q)) ↔ ¬ Same p q) := by
  have e := chain a (backwards b)
  refine ⟨e,?_⟩
  rw [cell_iff a b]
  have u := binary e
  unfold odd; unfold Cross.measure at u ⊢
  simp only [plus,neg] at *
  omega

theorem gaugeFree (a : Hom F F p) (b : Hom F F q) :
    (∀ x y, linked x y → p x y % 16 = q x y % 16) ↔ Same p q := by
  rw [cell_iff a b]
  exact ⟨fun h => h 0 2 (by unfold linked parity; decide),fun h x y l => by
    rw [equalSites a x y l,equalSites b x y l,h]⟩

variable {t : Fin 2} (B : Box t) (s r : Bool)

theorem actual (x y : I) : siteAt B s r x = siteAt B s r y ↔ linked x y := by
  rw [siteFormula,siteFormula]
  rfl

theorem repeated (e : Exchanges (route B s r) p) :
    Hom (route B s r) (route B s r) (closedLine p p) ∧
    (odd (closedLine p p) ↔ t = 1) ∧
    ∀ x y, readable (closedLine p p) x y ↔ t = 1 ∧ y = halfTurn x := by
  have a := close (F:=route B s r) (H:=route B s r) (fixedHalf B s r) (p:=p) (q:=p) e e
  have b : measure (closedLine p p) = 8 * (t.val : Int) := (square B s r).2 p e
  have c : odd (closedLine p p) ↔ t = 1 := by unfold odd; omega
  exact ⟨a,c,fun x y => by rw [detects a,c]⟩

theorem reversed (e : Exchanges (route B s r) p) :
    Exchanges (route B s r) (backLine p) ∧ ¬ odd (closedLine p (backLine p)) ∧
    (odd (plus p (neg (backLine p))) ↔ t = 1) := by
  obtain ⟨u,v,w⟩ := inverseTest B s r e
  have a := close (F:=route B s r) (H:=route B s r) (fixedHalf B s r) (p:=p)
    (q:=backLine p) e u
  have k := (erase a).mp v
  refine ⟨u,by unfold odd; omega,?_⟩
  rw [(comparison (F:=route B s r) (H:=rotF (route B s r)) (p:=p) (q:=backLine p) e u).2,w]
  omega

theorem rival (e : Exchanges (route B s r) p) :
    Exchanges (route B s r) (plus p sign) ∧ odd (plus p (neg (plus p sign))) := by
  have h : Hom (route B s r) (rotF (route B s r)) p := e
  obtain ⟨u,v,_⟩ := twoClasses h
  exact ⟨u,(comparison h u).2.mpr v⟩
end Halfway
#print axioms Halfway.alternatives
#print axioms Halfway.changes
#print axioms Halfway.equalSites
#print axioms Halfway.detects
#print axioms Halfway.comparison
#print axioms Halfway.gaugeFree
#print axioms Halfway.actual
#print axioms Halfway.repeated
#print axioms Halfway.reversed
#print axioms Halfway.rival
