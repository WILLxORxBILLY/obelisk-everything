import Circuits

/-! Test a linear operation on half of the unnormalised real pair
|0,0> + |2,2>, against |0,2> + |2,0>. The scalar below is exactly
the corresponding quadratic form. Negative values exclude positivity
even for this one spectator. -/
namespace Duality
open Halfway
open Erasure.Access (Vec)
open Junction (Arrow Obj halfTurn)
def Adds (g : Map2) := ∀ u v x y,
  g (fun i j => u i j + v i j) x y = g u x y + g v x y
variable {F : Obj} {p : Arrow} {C X : Prop} {g : Map2}
theorem oldAdds (m : Build p g) : Adds g := by
  induction m with
  | move d e => exact fun _ _ _ _ => rfl
  | mask f => intro u v x y; unfold screen; grind
  | compare => intro u v x y; unfold fringe; split <;> (try split) <;> grind
  | add _ _ ih jh => intro u v x y; simp only [ih u v,jh u v]; grind
  | scale _ _ ih => intro u v x y; simp only [ih u v]; grind
  | chain _ _ ih jh =>
    intro u v x y
    simp only [show _ = _ from funext fun i => funext (ih u v i)]
    exact jh _ _ _ _

theorem adds (m : Can p C X g) : Adds g := by
  induction m with
  | old f => exact oldAdds f
  | bend _ => intro u v x y; unfold contract; split <;> grind
  | cross _ => exact fun _ _ _ _ => rfl
  | add _ _ ih jh => intro u v x y; simp only [ih u v,jh u v]; grind
  | scale _ _ ih => intro u v x y; simp only [ih u v]; grind
  | chain _ _ ih jh =>
    intro u v x y
    simp only [show _ = _ from funext fun i => funext (ih u v i)]
    exact jh _ _ _ _

def box (i j : I) : PairVec := fun x y => if x = i ∧ y = j then 1 else 0
def plusV (i : I) : Rat := if parity i = 0 then 1 else 0
def minusV (i : I) : Rat := if i=0 then 1 else if i=2 then -1 else 0
def pm : PairVec := fun x y => plusV x * minusV y
def mp : PairVec := fun x y => minusV x * plusV y
def agrees (g : Map2) := ∀ v : Vec, g (outer v) = signed (outer v)
def witness (g : Map2) := g (box 2 2) 0 0 + g (box 2 0) 0 2 +
                         g (box 0 2) 2 0 + g (box 0 0) 2 2

theorem plusZ (i : I) : plusV (halfTurn i) = plusV i := by simp [plusV,duplicate]
theorem minusZ (i : I) : minusV (halfTurn i) = -minusV i := by
  rcases cases4 i with e|e|e|e <;> subst i <;> simp [minusV,halfTurn] <;> grind

theorem types : weights 1 (-1) pm ∧ weights (-1) 1 mp := by
  constructor <;> constructor <;> intro x y <;>
    simp only [pm,mp,plusZ,minusZ] <;> grind

def MixedPreserving (g : Map2) := weights 1 (-1) (g pm) ∧ weights (-1) 1 (g mp)

theorem planar (m : Can p C X g) (e : Cross.Hom F F p) (n : ¬ odd p)
    (z : ¬ X) : MixedPreserving g :=
  ⟨keeps types.1 m e n (by intros; grind) (fun u => (z u).elim),
    keeps types.2 m e n (by intros; grind) (fun u => (z u).elim)⟩

theorem blocks (i j : I) :
    (pm i j + mp i j + (box 2 2 i j + box 2 2 i j) = box 0 0 i j + box 0 0 i j) ∧
    (pm i j + box 2 2 i j + box 0 2 i j = box 0 0 i j + box 2 0 i j) ∧
    (outer plusV i j = box 0 0 i j + box 0 2 i j + (box 2 0 i j + box 2 2 i j)) := by
  rcases cases4 i with u|u|u|u <;> rcases cases4 j with v|v|v|v <;>
    subst i <;> subst j <;>
    simp [pm,mp,plusV,minusV,outer,box,parity,Fin.ofNat] <;> grind

theorem fixedBox (a : agrees g) (i : I) : g (box i i) = box i i := by
  have q : box i i = outer (atom i) := by
    funext x y
    by_cases a : x = i <;> by_cases b : y = i <;> simp [atom,box,outer,a,b] <;> grind
  have u : signed (box i i) = box i i := by
    funext x y
    by_cases k : x = i ∧ y = i
    · simp [signed,k.1,k.2]
    · simp [signed,box,k] <;> grind
  exact (congrArg g q).trans ((a _).trans ((congrArg signed q.symm).trans u))

theorem constraints (a : agrees g) (b : Adds g) (x y : I) :
    (g pm x y + g mp x y + (box 2 2 x y + box 2 2 x y) = box 0 0 x y + box 0 0 x y) ∧
    (g pm x y + box 2 2 x y + g (box 0 2) x y = box 0 0 x y + g (box 2 0) x y) ∧
    (signed (outer plusV) x y = box 0 0 x y + g (box 0 2) x y +
      (g (box 2 0) x y + box 2 2 x y)) := by
  have lift {u v : PairVec} (z : ∀ i j, u i j = v i j) : g u x y = g v x y :=
    congrArg (fun w => g w x y) (funext fun i => funext (z i))
  have r := lift (fun i j => (blocks i j).1)
  have s := lift (fun i j => (blocks i j).2.1)
  have t := lift (fun i j => (blocks i j).2.2)
  simp only [b _ _,fixedBox a,a plusV] at r s t
  exact ⟨r,s,t⟩

theorem fails (a : agrees g) (b : Adds g) (c : MixedPreserving g) :
    witness g = -2 := by
  have u := (constraints a b 0 0).1
  have v := (constraints a b 0 2).1
  have w := (constraints a b 0 2).2
  have z := (constraints a b 2 0).2
  have h : g pm 0 2 = -1 * g pm 0 0 := c.1.2 0 0
  have l : g mp 0 2 = 1 * g mp 0 0 := c.2.2 0 0
  have k : g pm 2 0 = 1 * g pm 0 0 := c.1.1 0 0
  unfold witness
  rw [fixedBox a,fixedBox a]
  simp [signed,outer,plusV,box,parity,Fin.ofNat] at u v w z ⊢
  grind
end Duality
#print axioms Duality.oldAdds
#print axioms Duality.adds
#print axioms Duality.plusZ
#print axioms Duality.minusZ
#print axioms Duality.types
#print axioms Duality.planar
#print axioms Duality.blocks
#print axioms Duality.fixedBox
#print axioms Duality.constraints
#print axioms Duality.fails
