import Visibility
import Self
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility
namespace OwnState
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {A G H S : P n → Prop} {x y a z : P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)

-- An arbitrary finite comparison expression made from a single unknown
-- profile and supplied marks. The second slot duplicates the first.
-- The stored turn of zero is the identity.
def Internal (S : P n → Prop) (x y : P n) :=
  SelfView.SameView D Z S x x y y

def QuietOn (S : P n → Prop) (z : P n) := ∀ a, S a → B a z = false

def Identifies (A G H S : P n → Prop) (x : P n) :=
  ∀ y, Internal D S x y → EqFuture D A G H x y

-- The complete private record sufficient for implementing the machine
-- must already determine its F22 class, without a separate class readout.
theorem carrier {α : Type} (R : P n → α)
    (view : ∀ u v, R u = R v → Agree D H u v)
    (update : ∀ u v, R u = R v → ∀ i : Label A G, R (step D u i) = R (step D v i))
    (e : R x = R y) : EqFuture D A G H x y := by
  intro w r hr
  induction w generalizing x y with
  | nil => exact view x y e r hr
  | cons i w ih => exact ih (update _ _ e i)

theorem agree_shift : Agree D S x (x +ₒ z) ↔ QuietOn D S z := by
  constructor
  · intro h a m
    have e := h a m
    rw [Routing.addR] at e
    revert e
    cases B a x <;> cases B a z <;> decide
  · intro h a m
    rw [Routing.addR,h a m,Bool.xor_false]

theorem difference : Agree D S x y ↔ QuietOn D S (x +ₒ y) := by
  rw [← agree_shift (x:=x),Activity.cancel]

theorem full (all : ∀ a, H a ∨ A a ∨ G a → S a) (e : Agree D S x y) :
    EqFuture D A G H x y := by
  apply enough
  intro a h
  cases h with
  | root h =>
    exact e a (all _ (h.imp_right Or.inr))
  | next _ m _ => exact e a (all _ (Or.inr m))

include sym diag
theorem internal_iff : Internal D S x y ↔ Agree D S x y := by
  rw [Internal,SelfView.exact D sym diag]
  constructor
  · intro h
    exact h.2.1.2
  · intro e
    have z : B Z x = B Z y := by
      rw [pairD_symm D sym Z x,pairD_symm D sym Z y,zero_read,zero_read]
    exact ⟨by rw [pairD_self D sym diag,pairD_self D sym diag],⟨z,e⟩,⟨z,e⟩⟩

theorem alone (x y : P n) : Internal D (fun _ => False) x y :=
  (internal_iff D sym diag).mpr (fun _ h => h.elim)

theorem all_marks (all : ∀ a, H a ∨ A a ∨ G a → S a) : Identifies D A G H S x :=
  fun _ h => full D all ((internal_iff D sym diag).mp h)

-- F15 at a fixed live input, in annihilator form. No carrier restriction.
theorem identification (v : Live D A G H x) :
    Identifies D A G H S x ↔
      ∀ z, QuietOn D S z → QuietOn D (Mark D A G H) z := by
  constructor
  · intro q z m
    have e := q _ ((internal_iff D sym diag).mpr ((agree_shift D).mpr m))
    exact (agree_shift D).mp (necessary D sym diag e (toward D v))
  · intro q y h
    exact enough D ((difference D).mpr (q _ ((difference D).mp ((internal_iff D sym diag).mp h))))

-- The dark case requires only the lit comparisons.
theorem dark (v : ¬ Live D A G H x) :
    Identifies D A G H S x ↔
      ∀ z, QuietOn D S z → QuietOn D (Lit D A G H) z := by
  have p (a) (m : Lit D A G H a) : B a x = false :=
    Bool.eq_false_iff.mpr (fun e => v ⟨a,m,e⟩)
  constructor
  · intro q z m a l
    have e := q _ ((internal_iff D sym diag).mpr ((agree_shift D).mpr m))
    apply Bool.eq_false_iff.mpr
    intro k
    have w : Live D A G H (x +ₒ z) := ⟨a,l,by rw [Routing.addR,p a l,k,Bool.false_xor]⟩
    exact v ((live_iff D).mp (present D (fun w r h => (e w r h).symm) (toward D w)))
  · intro q y h
    have e : Agree D (Lit D A G H) x y :=
      (difference D).mpr (q _ ((difference D).mp ((internal_iff D sym diag).mp h)))
    apply invisible D v
    rintro ⟨a,l,k⟩
    rw [← e a l,p a l] at k
    contradiction

end OwnState
#print axioms OwnState.carrier
#print axioms OwnState.agree_shift
#print axioms OwnState.difference
#print axioms OwnState.full
#print axioms OwnState.internal_iff
#print axioms OwnState.alone
#print axioms OwnState.all_marks
#print axioms OwnState.identification
#print axioms OwnState.dark
