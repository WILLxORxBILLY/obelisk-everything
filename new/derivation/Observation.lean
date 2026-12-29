import UniformRecipe
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity Encounter
open Witness Enact
namespace Deriv
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {x y a b z w : P n} {U V : P n → P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

-- Given the sum and one target that sees it, recover the ordered-by-hit
-- pair, allowing output equality up to comparison rows.
include sym in
theorem decode (k : B x y = false) (h : B (x +ₒ y) w = true)
    (g : Same D U (Witness.two D x y)) :
    Row D (delta U w) (if B x w then x else y) ∧
    Row D ((x +ₒ y) +ₒ delta U w) (if B x w then y else x) := by
  have f : Row D (delta U w) (if B x w then x else y) := by
    intro i
    rw [delta,Routing.addR,g w i,Witness.two,(choose_hit D sym k h).1]
    cases e : B x w
    · have q : B y w = true := by rw [only_one D h,e];rfl
      simp only [Bool.false_eq_true,↓reduceIte,(at_hit D q).2,← Routing.addR,Activity.cancel]
    · simp only [↓reduceIte,(at_hit D e).2,← Routing.addR,Activity.cancel]
  refine ⟨f,?_⟩
  intro i
  rw [Routing.addR,f,← Routing.addR]
  cases e : B x w
  · simp only [Bool.false_eq_true,↓reduceIte,Oriented.undo]
  · simp only [↓reduceIte];rw [Activity.comm x y,Oriented.undo]

-- Two rows of parent readings. The expression below is the binary determinant.
def minor (x y v w : P n) :=
  (B x v && B y w) ^^ (B y v && B x w)

include sym in
theorem difference (k : B x y = false) (v w : P n) :
    (B v (T (x +ₒ y) w) ^^ B v (Witness.two D x y w)) = minor D x y v w := by
  rw [Witness.two,shift,shift,shift,joint D ((pairD_symm D sym y x).trans k),
    Routing.add,Routing.addR,pairD_symm D sym v x,pairD_symm D sym v y]
  unfold minor
  cases B v w <;> cases B x v <;> cases B y v <;> cases B x w <;> cases B y w <;> rfl

inductive Role (I : Type)
  | left | right | before (i : I) | after (i : I)
variable {I : Type} (p : I → P n)

def panel (x y : P n) (U : P n → P n) : Role I → P n
  | .left => x
  | .right => y
  | .before i => p i
  | .after i => U (p i)

open LocalTable
include sym diag
theorem panel_iff (k : B x y = false) :
    Gram D D (panel p x y (T (x +ₒ y))) (panel p x y (Witness.two D x y)) ↔
      ∀ i j, minor D x y (p i) (p j) = false := by
  constructor
  · intro g i j
    have e := g (.before i) (.after j)
    simp only [panel] at e
    rw [← difference D sym k,e,Bool.xor_self]
  intro h
  have bit (v w : P n) (z : minor D x y v w = false) :
      B v (T (x +ₒ y) w) = B v (Witness.two D x y w) := by
    have e := (difference D sym k v w).trans z
    revert e
    cases B v (T (x +ₒ y) w) <;> cases B v (Witness.two D x y w) <;> decide
  have l (i) := bit x (p i) (by simp [minor,pairD_self D sym diag,pairD_symm D sym y x,k])
  have r (i) := bit y (p i) (by simp [minor,pairD_self D sym diag,k])
  have s (i j) := bit (p i) (p j) (h i j)
  intro i j
  cases i <;> cases j <;> simp only [panel] <;> first
    | rfl
    | apply l
    | apply r
    | apply s
    | rw [Turns.invariant D sym diag,Witness.keeps D sym diag]
    | rw [pairD_symm D sym (T _ _) _,pairD_symm D sym (Witness.two D _ _ _) _]
      first | apply l | apply r | apply s

theorem local_invisible (k : B x y = false) (w : P n) :
    Gram D D (panel (fun _ : Unit => w) x y (T (x +ₒ y)))
      (panel (fun _ : Unit => w) x y (Witness.two D x y)) := by
  apply (panel_iff D sym diag _ k).mpr
  intro _ _
  simp [minor,Bool.and_comm]

end Deriv
#print axioms Deriv.decode
#print axioms Deriv.difference
#print axioms Deriv.panel_iff
#print axioms Deriv.local_invisible
