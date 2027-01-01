import Std
namespace Legal
variable {S I : Type} (step : S → I → Option S)
def Stable {Y : Type} (r : S → Y) :=
  ∀ a b i u v, r a = r b → step a i = some u → step b i = some v → r u = r v

inductive Merge (x y : S) : S → S → Prop where
  | seed : Merge x y x y
  | refl (a) : Merge x y a a
  | rev {a b} : Merge x y a b → Merge x y b a
  | link {a b c} : Merge x y a b → Merge x y b c → Merge x y a c
  | move {a b u v} (i : I) : Merge x y a b → step a i = some u →
      step b i = some v → Merge x y u v

theorem least {Y : Type} (r : S → Y) (h : Stable step r) (x y : S) (e : r x = r y) :
    ∀ a b, Merge step x y a b → r a = r b := by
  intro a b p
  induction p with
  | seed => exact e
  | refl => rfl
  | rev _ k => exact k.symm
  | link _ _ f g => exact f.trans g
  | move i _ u v k => exact h _ _ i _ _ k u v

def block (x y a : S) := fun b => Merge step x y a b
theorem exact_block (x y a b : S) :
    block step x y a = block step x y b ↔ Merge step x y a b := by
  constructor
  · intro e
    exact (congrFun e b).mpr (.refl b)
  · intro h
    funext z
    exact propext ⟨fun k => .link (.rev h) k, fun k => .link h k⟩

theorem reusable (x y : S) : Stable step (block step x y) := by
  intro a b i u v h p q
  exact (exact_block step x y u v).mpr (.move i ((exact_block step x y a b).mp h) p q)
end Legal
#print axioms Legal.least
#print axioms Legal.exact_block
#print axioms Legal.reusable
