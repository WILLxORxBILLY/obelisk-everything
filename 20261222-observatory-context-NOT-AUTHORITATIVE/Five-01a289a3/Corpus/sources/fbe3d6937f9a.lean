import DualitySharp
namespace Duality
open Halfway
open Junction (Arrow Obj)
variable {g : Map2} {p : Arrow} {F : Obj} {C X : Prop}

def noisy (r : Rat) (v : PairVec) : PairVec := fun x y =>
  r * signed v x y + ((1-r)/2) * contract v x y

def samples (r : Rat) (g : Map2) :=
  g (box 0 0) = noisy r (box 0 0) ∧ g (box 2 2) = noisy r (box 2 2) ∧
  g (outer plusV) = noisy r (outer plusV)

theorem sampleIdentity (r : Rat) (a : samples r g) (b : Adds g) (x y : I) :
    (g pm x y + g mp x y + (g (box 2 2) x y + g (box 2 2) x y) =
       g (box 0 0) x y + g (box 0 0) x y) ∧
    (g pm x y + g (box 2 2) x y + g (box 0 2) x y = g (box 0 0) x y + g (box 2 0) x y) ∧
    (noisy r (outer plusV) x y = g (box 0 0) x y + g (box 0 2) x y +
      (g (box 2 0) x y + g (box 2 2) x y)) := by
  have lift {u v : PairVec} (z : ∀ i j, u i j = v i j) : g u x y = g v x y :=
    congrArg (fun w => g w x y) (funext fun i => funext (z i))
  have u := lift (fun i j => (blocks i j).1)
  have v := lift (fun i j => (blocks i j).2.1)
  have w := lift (fun i j => (blocks i j).2.2)
  simp only [b _ _,a.2.2] at u v w
  exact ⟨u,v,w⟩

theorem noiseLaw (r : Rat) (a : samples r g) (b : Adds g) (c : MixedPreserving g) :
    witness g = 1 - 3*r := by
  have u := (sampleIdentity r a b 0 0).1
  have v := (sampleIdentity r a b 0 2).1
  have w := (sampleIdentity r a b 0 2).2
  have z := (sampleIdentity r a b 2 0).2
  have h : g pm 0 2 = -1 * g pm 0 0 := c.1.2 0 0
  have l : g mp 0 2 = 1 * g mp 0 0 := c.2.2 0 0
  have k : g pm 2 0 = 1 * g pm 0 0 := c.1.1 0 0
  unfold witness
  simp [a.1,a.2.1,noisy,signed,contract,outer,plusV,box,parity,Junction.halfTurn,Fin.ofNat] at u v w z ⊢
  grind

theorem high (e : Cross.Hom F F p) {r : Rat} (d : 1/3 < r) (m : Can p C X g)
    (a : samples r g) (b : 0 ≤ witness g) : odd p ∨ X := by
  by_cases o : odd p
  · exact .inl o
  right
  apply Classical.byContradiction
  intro f
  rw [noiseLaw r a (adds m) (planar m e o f)] at b
  grind

theorem needBend (e : Cross.Hom F F p) {r : Rat} (d : 0 < r) (m : Can p C X g)
    (a : samples r g) : odd p ∨ C := by
  by_cases o : odd p
  · exact .inl o
  right
  apply Classical.byContradiction
  intro f
  have q : weights 1 1 (outer plusV) := by
    constructor <;> intros <;> simp only [outer,plusZ] <;> grind
  have h := (keeps q m e o (fun u => (f u).elim) (fun _ => rfl)).1 0 0
  rw [a.2.2] at h
  simp [noisy,signed,contract,outer,plusV,parity,Junction.halfTurn,Fin.ofNat] at h
  grind

end Duality
#print axioms Duality.sampleIdentity
#print axioms Duality.noiseLaw
#print axioms Duality.high
#print axioms Duality.needBend
