import WitnessLaw
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity Encounter
namespace Witness
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {S : P n → Prop} {x y a b z w : P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

theorem xor_pair (x a b : P n) :
    ((x +ₒ a) +ₒ b) = (x +ₒ (a +ₒ b)) := by
  funext i
  exact Bool.xor_assoc _ _ _

theorem delta_pair (x a z : P n) :
    ((x +ₒ a) +ₒ (a +ₒ z)) = (x +ₒ z) := by
  rw [xor_pair,Activity.cancel]

-- A hit is both a production and a turn.
theorem at_hit (h : B a x = true) :
    T a x = x +ₒ a ∧ F a x = x +ₒ a := by
  rw [turnProfile,produceProfile,ite_eq_left h,ite_eq_left h,Activity.comm a x]
  exact ⟨rfl,rfl⟩

theorem endpoints (h : B a x = true) (g : B b (T a x) = true) :
    Agree D S x (T b (T a x)) ↔ QuietOn D S (a +ₒ b) := by
  rw [(at_hit D g).1,(at_hit D h).1,xor_pair,agree_shift]

theorem all_futures (r : Rad D S z) :
    EqFuture D S S S x (x +ₒ z) := by
  exact full D (fun _ h => h.elim id (fun p => p.elim id id)) ((agree_shift D).mpr r.2)

include sym
theorem one_changes (m : S x) (h : B a x = true) :
    ¬ Agree D S x (T a x) := by
  intro k
  rw [(at_hit D h).1,agree_shift] at k
  rw [pairD_symm D sym,k x m] at h
  contradiction

include diag
theorem repeated_bit (m : S x) (i : S a) (r : Rad D S z) :
    B (a +ₒ z) (T a x) = B a x := by
  have g : B z x = false := (pairD_symm D sym z x).trans (r.2 x m)
  have k : B z a = false := (pairD_symm D sym z a).trans (r.2 a i)
  cases h : B a x <;> simp [turnProfile,h,Routing.add,Routing.addR,g,k,pairD_self D sym diag]

theorem shear (m : S x) (i : S a) (r : Rad D S z) :
    T (a +ₒ z) (T a x) = if B a x then x +ₒ z else x := by
  rw [turnProfile,repeated_bit D sym diag m i r]
  cases h : B a x <;> simp [turnProfile,h,delta_pair]

-- With both actors supplied, walk through two genuine hits.
theorem walk (s : Pool D S) (m : S x) (i : S a) (r : Rad D S z)
    (h : B a x = true) :
    S (a +ₒ z) ∧ Positive D x [a,a +ₒ z] ∧
    F (a +ₒ z) (F a x) = x +ₒ z ∧
    x +ₒ F (a +ₒ z) (F a x) = z ∧ Internal D S x (x +ₒ z) := by
  have j := (repeated_bit D sym diag m i r).trans h
  have e : F (a +ₒ z) (F a x) = x +ₒ z := by
    rw [(at_hit D h).2,← (at_hit D h).1,(at_hit D j).2,(at_hit D h).1,delta_pair]
  exact ⟨s.add _ _ i r.1,⟨h,j,True.intro⟩,e,by rw [e,Activity.cancel],
    (internal_iff D sym diag).mpr ((agree_shift D).mpr r.2)⟩

theorem reproduce (h : B a x = true) :
    B a (F a x) = true ∧ F a (F a x) = x := by
  have j := (parent D sym diag (S:=fun _ => True) trivial h).1
  refine ⟨j,?_⟩
  rw [produceProfile,ite_eq_left j,produceProfile,ite_eq_left h,Activity.cancel]

-- A single path has both endpoints as outputs, never borrowing a
-- counterfactual alternative. The two starting letters reproduce x.
theorem coexist (s : Pool D S) (m : S x) (i : S a) (r : Rad D S z)
    (h : B a x = true) :
    let u := F a x
    let v := F a u
    let w := F a v
    let q := F (a +ₒ z) w
    B a u = true ∧ B a v = true ∧ B (a +ₒ z) w = true ∧
      v +ₒ q = z ∧ Internal D S v q := by
  obtain ⟨j,e⟩ := reproduce D sym diag h
  obtain ⟨_,l,f,_,g⟩ := walk D sym diag s m i r h
  dsimp only
  rw [e,f,Activity.cancel]
  exact ⟨j,h,by rw [(at_hit D h).2,← (at_hit D h).1];exact l.2.1,rfl,g⟩

end Witness
#print axioms Witness.xor_pair
#print axioms Witness.delta_pair
#print axioms Witness.at_hit
#print axioms Witness.endpoints
#print axioms Witness.all_futures
#print axioms Witness.one_changes
#print axioms Witness.repeated_bit
#print axioms Witness.shear
#print axioms Witness.walk
#print axioms Witness.reproduce
#print axioms Witness.coexist
