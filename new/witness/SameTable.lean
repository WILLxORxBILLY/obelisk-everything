import WitnessLaw
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility
namespace LocalTable
variable {n m : Nat} (D : Fin n → Fin n → Bool) (E : Fin m → Fin m → Bool)
variable {I : Type} (p : I → P n) (q : I → P m)

-- Relate values of the same finite recipes in two dictionaries, with
-- arbitrary numbers of marks and arbitrary retention of earlier terms.
inductive Related : P n → P m → Prop
  | seed (i : I) : Related (p i) (q i)
  | neutral : Related (fun _ => false) (fun _ => false)
  | add {a b x y} : Related a b → Related x y →
      Related (otherProfile a x) (otherProfile b y)

def Gram := ∀ i j, pairD D (p i) (p j) = pairD E (q i) (q j)
variable {a x : P n} {b y : P m}

theorem column (g : Gram D E p q) (i : I) (h : Related p q x y) :
    pairD D (p i) x = pairD E (q i) y := by
  induction h with
  | seed j => exact g i j
  | neutral => rw [zero_read,zero_read]
  | add _ _ l r => rw [Routing.addR,Routing.addR,l,r]

theorem invariant (g : Gram D E p q) (h : Related p q a b) (k : Related p q x y) :
    pairD D a x = pairD E b y := by
  induction h with
  | seed i => exact column D E p q g i k
  | neutral =>
    have z {l : Nat} (G : Fin l → Fin l → Bool) (w : P l) :
        pairD G (fun _ => false) w = false := by
      have t := Routing.add G (fun _ => false) (fun _ => false) w
      change pairD G (fun _ => false) w =
        (pairD G (fun _ => false) w ^^ pairD G (fun _ => false) w) at t
      simpa using t
    rw [z,z]
  | add _ _ l r => rw [Routing.add,Routing.add,l,r]

theorem exact_table :
    (∀ a b x y, Related p q a b → Related p q x y → pairD D a x = pairD E b y) ↔
    Gram D E p q := by
  constructor
  · intro k i j
    exact k _ _ _ _ (.seed i) (.seed j)
  · intro g _ _ _ _ h k
    exact invariant D E p q g h k

theorem after_contact (g : Gram D E p q) (h : Related p q a b) (k : Related p q x y) :
    Related p q (turnProfile D a x) (turnProfile E b y) ∧
    Related p q (produceProfile D a x) (produceProfile E b y) := by
  simp only [turnProfile,produceProfile,invariant D E p q g h k]
  split
  · exact ⟨.add k h,.add h k⟩
  · exact ⟨k,.neutral⟩

-- A branch based on any observed comparison preserves the relation.
theorem branch (g : Gram D E p q) (h : Related p q a b) (k : Related p q x y)
    {u w : P n} {v t : P m} (s : Related p q u v) (r : Related p q w t) :
    Related p q (if pairD D a x then u else w) (if pairD E b y then v else t) := by
  rw [invariant D E p q g h k]
  split <;> assumption

end LocalTable
#print axioms LocalTable.column
#print axioms LocalTable.invariant
#print axioms LocalTable.exact_table
#print axioms LocalTable.after_contact
#print axioms LocalTable.branch
