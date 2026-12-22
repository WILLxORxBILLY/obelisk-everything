import Registered

/-! A loss-tolerant test using four real preparations. Two trials of
each basis state, one of each superposition. Count transitions inside
the 0,2 block. Unnormalised inputs and projectors supply factors of 2. -/
namespace Duality
open Halfway
open Junction (Arrow Obj)

def mass (v : PairVec) := v 0 0 + v 2 2
def off (v : PairVec) := v 0 2 + v 2 0
def basisWin (g : Map2) := g (box 0 0) 0 0 + g (box 2 2) 2 2
def misses (g : Map2) := g (box 0 0) 2 2 + g (box 2 2) 0 0
def phaseWin (g : Map2) :=
  (mass (g (outer plusV)) - off (g (outer plusV)) +
    (mass (g (outer minusV)) + off (g (outer minusV)))) / 4
def wins (g : Map2) := 2 * basisWin g + phaseWin g
def seen (g : Map2) := 2 * (mass (g (box 0 0)) + mass (g (box 2 2))) +
  (mass (g (outer plusV)) + mass (g (outer minusV))) / 2
def beats (g : Map2) := 2 * seen g < 3 * wins g

variable {g : Map2} {p : Arrow} {F : Obj} {C X : Prop}
theorem minusBlock (i j : I) :
    outer minusV i j + box 0 2 i j + box 2 0 i j = box 0 0 i j + box 2 2 i j := by
  rcases cases4 i with u|u|u|u <;> rcases cases4 j with v|v|v|v <;>
    subst i <;> subst j <;> simp [outer,minusV,box] <;> grind

theorem super (a : Adds g) (x y : I) :
    g (outer plusV) x y + g (outer minusV) x y =
      2 * (g (box 0 0) x y + g (box 2 2) x y) ∧
    g (outer plusV) x y - g (outer minusV) x y =
      2 * (g (box 0 2) x y + g (box 2 0) x y) := by
  have lift {u v : PairVec} (z : ∀ i j, u i j = v i j) : g u x y = g v x y :=
    congrArg (fun w => g w x y) (funext fun i => funext (z i))
  have b := lift minusBlock
  have c := lift (fun i j => (blocks i j).2.2)
  simp only [a _ _] at b c
  grind

theorem pattern (a : Adds g) (x y : I) :
    g pm x y + g mp x y = 2 * (g (box 0 0) x y - g (box 2 2) x y) ∧
    g pm x y - g mp x y = 2 * (g (box 2 0) x y - g (box 0 2) x y) := by
  have lift {u v : PairVec} (z : ∀ i j, u i j = v i j) : g u x y = g v x y :=
    congrArg (fun w => g w x y) (funext fun i => funext (z i))
  have b := lift (fun i j => (blocks i j).1)
  have c := lift (fun i j => (blocks i j).2.1)
  simp only [a _ _] at b c
  grind

theorem total (a : Adds g) : seen g = 3 * (basisWin g + misses g) := by
  have u := (super a 0 0).1
  have v := (super a 2 2).1
  unfold seen mass basisWin misses
  grind

theorem tradeoff (a : Adds g) (m : MixedPreserving g) :
    phaseWin g + witness g = 2 * misses g := by
  have u := (super a 0 0).1
  have v := (super a 2 2).1
  have w := (super a 0 2).2
  have z := (super a 2 0).2
  have i := (pattern a 0 0).1
  have j := (pattern a 2 2).1
  have k := (pattern a 0 2).2
  have l := (pattern a 2 0).2
  have p : g pm 0 2 = -1 * g pm 0 0 := m.1.2 0 0
  have q : g mp 0 2 = 1 * g mp 0 0 := m.2.2 0 0
  have r : g pm 2 0 = 1 * g pm 0 0 := m.1.1 0 0
  have s : g mp 2 0 = -1 * g mp 0 0 := m.2.1 0 0
  have t : g pm 2 2 = -1 * g pm 2 0 := m.1.2 2 0
  have y : g mp 2 2 = 1 * g mp 2 0 := m.2.2 2 0
  unfold phaseWin mass off witness misses
  grind

theorem lossLaw (a : Adds g) (m : MixedPreserving g) :
    2 * seen g - 3 * wins g = 3 * witness g := by
  rw [total a]
  have v := tradeoff a m
  unfold wins
  grind

theorem ceiling (a : Adds g) (m : MixedPreserving g) (k : Kraus g) :
    3 * wins g ≤ 2 * seen g := by
  obtain ⟨L,rfl⟩ := k
  have u := squareTest L
  have v := lossLaw a m
  grind

theorem ideal : seen signed = 6 ∧ wins signed = 6 := by
  simp [seen,wins,basisWin,phaseWin,mass,off,signed,box,outer,plusV,minusV,parity,Fin.ofNat]
    <;> grind

theorem score (r : Rat) : seen (fake r) = 6 ∧ wins (fake r) = 3+3*r := by
  simp [seen,wins,basisWin,phaseWin,mass,off,fake,both,times,crossed,swap,contract,
    signed,box,outer,plusV,minusV,parity,Fin.ofNat,Junction.halfTurn] <;> grind

theorem optimal (e : Cross.Hom F F p) :
    (∃ g, Can p True X g ∧ Kraus g ∧ beats g) ↔ odd p ∨ X := by
  constructor
  · rintro ⟨g,b,k,h⟩
    apply Classical.byContradiction
    intro d
    have c := ceiling (adds b)
      (planar b e (fun o => d (.inl o)) (fun x => d (.inr x))) k
    unfold beats at h
    grind
  · intro a
    have f : Full p True X := (exactClosure e).mpr (by grind)
    refine ⟨signed,fullGives e f,realizes,?_⟩
    unfold beats
    rw [ideal.1,ideal.2]
    grind

end Duality
#print axioms Duality.minusBlock
#print axioms Duality.super
#print axioms Duality.pattern
#print axioms Duality.total
#print axioms Duality.tradeoff
#print axioms Duality.lossLaw
#print axioms Duality.ceiling
#print axioms Duality.ideal
#print axioms Duality.score
#print axioms Duality.optimal
