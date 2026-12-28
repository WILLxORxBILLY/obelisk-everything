import Mixture
import Visibility

namespace Duality
open Halfway
open Resolve (sum)
open Junction (Arrow Obj)

def crossBlock (a b : I) : PairVec := fun x i => box a b x i - box b a x i

def rows : List PairVec := [box 0 0,box 1 1,box 2 2,box 3 3]
def noiseList := rows ++ [box 0 2,box 2 0,box 1 3,box 3 1]
def edgeList := rows ++ rows ++ [crossBlock 0 2,crossBlock 1 3]

set_option maxHeartbeats 3000000 in
theorem positiveNoise : Kraus contract := by
  refine ⟨noiseList,?_⟩
  funext v x y
  rcases cases4 x with u|u|u|u <;> rcases cases4 y with w|w|w|w <;>
    subst x <;> subst y <;>
    simp [eval,noiseList,rows,sum,gram,box,contract,Junction.halfTurn] <;> grind

set_option maxHeartbeats 3000000 in
theorem positiveEdge : Kraus (both contract shadow) := by
  refine ⟨edgeList,?_⟩
  funext v x y
  rcases cases4 x with u|u|u|u <;> rcases cases4 y with w|w|w|w <;>
    subst x <;> subst y <;>
    simp [eval,edgeList,rows,sum,gram,box,crossBlock,both,contract,crossed,signed,swap,
      parity,Fin.ofNat,Junction.halfTurn] <;> grind

def fake (r : Rat) := both (times r shadow) (times ((1-r)/2) contract)
theorem fakeK (r : Rat) (h : 0 ≤ r) (k : r ≤ 1/3) : Kraus (fake r) := by
  have d : fake r = both (times r (both contract shadow)) (times ((1-3*r)/2) contract) := by
    funext v x y
    unfold fake both times
    grind
  rw [d]
  exact addK (scaleK positiveEdge h) (scaleK positiveNoise (by grind))

theorem noisyK (r : Rat) (h : 0 ≤ r) (k : r ≤ 1) : Kraus (noisy r) :=
  addK (scaleK realizes h) (scaleK positiveNoise (by grind : 0 ≤ (1-r)/2))

theorem sameOnSym (r : Rat) (v : PairVec) (e : Sym v) : fake r v = noisy r v := by
  funext x y
  simp only [fake,both,times,noisy,symmetric v e]

theorem generatedFake (p : Arrow) (X : Prop) (r : Rat) :
    Can p True X (fake r) :=
  .add (.scale r (imitation trivial)) (.scale _ (.bend trivial))

theorem sampleFake (r : Rat) : samples r (fake r) := by
  have h (i : I) : Sym (box i i) := by intro x y; unfold box; grind
  exact ⟨sameOnSym r _ (h 0),sameOnSym r _ (h 2),sameOnSym r _
    (by intro x y; unfold outer; grind)⟩

def Fits (p : Arrow) (X : Prop) (r : Rat) :=
  ∃ g, Can p True X g ∧ Kraus g ∧ samples r g

def Reproduces (p : Arrow) (X : Prop) (r : Rat) :=
  ∃ g, Can p True X g ∧ Kraus g ∧ ∀ v, Sym v → g v = noisy r v

theorem threshold {F : Obj} {p : Arrow} {X : Prop} (e : Cross.Hom F F p)
    {r : Rat} (h : 0 ≤ r) (k : r ≤ 1) :
    (Fits p X r ↔ odd p ∨ X ∨ r ≤ 1/3) ∧
    (Reproduces p X r ↔ odd p ∨ X ∨ r ≤ 1/3) := by
  have u : Fits p X r → odd p ∨ X ∨ r ≤ 1/3 := by
    rintro ⟨g,m,⟨L,rfl⟩,a⟩
    by_cases d : 1/3 < r
    · rcases high e d m a (squareTest L) with o|x
      · exact .inl o
      · exact .inr (.inl x)
    exact .inr (.inr (by grind))
  have v : (odd p ∨ X ∨ r ≤ 1/3) → Reproduces p X r := by
    intro b
    by_cases d : r ≤ 1/3
    · exact ⟨fake r,generatedFake p X r,fakeK r h d,sameOnSym r⟩
    have full : Full p True X := (exactClosure e).mpr (by grind)
    exact ⟨noisy r,.add (.scale r (fullGives e full)) (.scale _ (.bend trivial)),
      noisyK r h k,fun _ _ => rfl⟩
  have w : Reproduces p X r → Fits p X r := by
    rintro ⟨g,m,q,s⟩
    have a (i : I) : Sym (box i i) := by intro x y; unfold box; grind
    exact ⟨g,m,q,s _ (a 0),s _ (a 2),s _ (by intro x y; unfold outer; grind)⟩
  exact ⟨⟨u,fun a => w (v a)⟩,⟨fun a => u (w a),v⟩⟩

end Duality
#print axioms Duality.positiveNoise
#print axioms Duality.positiveEdge
#print axioms Duality.fakeK
#print axioms Duality.noisyK
#print axioms Duality.sameOnSym
#print axioms Duality.generatedFake
#print axioms Duality.sampleFake
#print axioms Duality.threshold
