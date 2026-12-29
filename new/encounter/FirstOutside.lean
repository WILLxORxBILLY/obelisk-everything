import SelfRecord
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity
namespace Encounter
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {S K : P n → Prop} {x y a z : P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)

-- Preimage in port coordinates of a subspace of comparison rows.
structure Pool (S : P n → Prop) : Prop where
  null : ∀ a, (∀ r, B r a = false) → S a
  add : ∀ a b, S a → S b → S (a +ₒ b)

def Rad (S : P n → Prop) (x : P n) := S x ∧ QuietOn D S x
def OutsideOnly (S : P n → Prop) (x : P n) :=
  ∀ a, B a x = true → ¬ S a

theorem zero_mem (s : Pool D S) : S Z := s.null _ (zero_read D)

theorem back (s : Pool D S) (m : S x) : S (x +ₒ y) ↔ S y := by
  refine ⟨fun h => ?_, s.add _ _ m⟩
  have e := s.add _ _ m h
  rwa [Activity.cancel] at e

theorem closed (s : Pool D S) (u : S a) (v : S x) :
    S (turnProfile D a x) ∧ S (produceProfile D a x) := by
  cases h : B a x with
  | false => simpa [turnProfile,produceProfile,h] using And.intro v (zero_mem D s)
  | true => simpa [turnProfile,produceProfile,h] using And.intro (s.add _ _ v u) (s.add _ _ u v)

theorem forced_iff : OutsideOnly D S x ↔ QuietOn D S x := by
  constructor
  · intro e a m
    exact Bool.eq_false_iff.mpr (fun h => e a h m)
  · intro e a h m
    rw [e a m] at h
    contradiction

theorem for_member (m : S x) : OutsideOnly D S x ↔ Rad D S x := by
  rw [forced_iff,Rad,and_iff_right m]

include sym
theorem possible (s : Pool D S) (p : ∃ z, ¬ S z) (live : Active D x) :
    ∃ a, B a x = true ∧ ¬ S a := by
  obtain ⟨a,h⟩ := live
  rw [pairD_symm D sym] at h
  by_cases m : S a
  · obtain ⟨z,g⟩ := p
    cases e : B z x with
    | true => exact ⟨z,e,g⟩
    | false => exact ⟨a +ₒ z,by rw [Routing.add,h,e];rfl,fun t => g ((back D s m).mp t)⟩
  · exact ⟨a,h,m⟩

include diag
theorem parent (s : S a) (h : B a x = true) :
    B a (produceProfile D a x) = true ∧ ¬ OutsideOnly D S (produceProfile D a x) := by
  have e : B a (produceProfile D a x) = true := by
    rw [produceProfile,ite_eq_left h,Routing.addR,pairD_self D sym diag,h];rfl
  exact ⟨e,fun k => k a e s⟩

theorem arbitrarily_long (s : S a) (h : B a x = true) (k : Nat) :
    ∃ w, w.length = k ∧ Positive D x w ∧ ∀ u ∈ w, S u := by
  induction k generalizing x with
  | zero => exact ⟨[],rfl,True.intro,by simp⟩
  | succ k ih =>
    have g : B a (turnProfile D a x) = true := by
      rw [turnProfile,ite_eq_left h,Routing.addR,pairD_self D sym diag,h]; rfl
    obtain ⟨w,l,r,q⟩ := ih g
    exact ⟨a::w,by simp [l],⟨h,r⟩,by simp only [List.forall_mem_cons];exact ⟨s,q⟩⟩

theorem long_iff :
    (∀ k : Nat, ∃ w, w.length = k ∧ Positive D x w ∧ ∀ u ∈ w, S u) ↔
    ∃ a, S a ∧ B a x = true := by
  constructor
  · intro t
    obtain ⟨w,l,r,q⟩ := t 1
    cases w with
    | nil => contradiction
    | cons a w => exact ⟨a,q _ List.mem_cons_self,r.1⟩
  · rintro ⟨a,m,h⟩
    exact arbitrarily_long D sym diag m h

theorem exchange (r : Rad D S x) (m : B a x = true) :
    ¬ S a ∧ ¬ S (a +ₒ x) ∧ B (a +ₒ x) x = true ∧ B a (a +ₒ x) = true ∧
    Internal D S a (a +ₒ x) := by
  have k : B (a +ₒ x) x = true := by rw [Routing.add,m,pairD_self D sym diag]; rfl
  have f := (forced_iff D).mpr r.2
  refine ⟨f a m,f _ k,k,?_,(internal_iff D sym diag).mpr ((agree_shift D).mpr r.2)⟩
  rw [Routing.addR,pairD_self D sym diag,m]; rfl

end Encounter
#print axioms Encounter.zero_mem
#print axioms Encounter.back
#print axioms Encounter.closed
#print axioms Encounter.forced_iff
#print axioms Encounter.for_member
#print axioms Encounter.possible
#print axioms Encounter.parent
#print axioms Encounter.arbitrarily_long
#print axioms Encounter.long_iff
#print axioms Encounter.exchange
