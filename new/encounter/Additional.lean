import Recognize
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity
namespace Encounter
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {S K : P n → Prop} {x y a z : P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)

def Grown (S : P n → Prop) (y t : P n) := S t ∨ S (t +ₒ y)

variable {t u : P n}
theorem new_mem (s : Pool D S) : Grown S y y := by
  right
  exact s.null _ (fun v => by rw [Routing.addR,Bool.xor_self])

theorem new_rad (s : Pool D S) :
    Rad D (Grown S y) t ↔ Grown S y t ∧ QuietOn D S t ∧ B y t = false := by
  constructor
  · rintro ⟨m,q⟩
    exact ⟨m,fun v g => q v (.inl g),q _ (new_mem D s)⟩
  · rintro ⟨m,q,p⟩
    refine ⟨m,?_⟩
    rintro a (v|v)
    · exact q a v
    · have g := q _ v
      rwa [Routing.add,p,Bool.xor_false] at g

theorem old_silent (s : Pool D S) (o : ¬ S y) (g : S a) (k : QuietOn D S (a +ₒ y))
    (p : B y (a +ₒ y) = false) : Rad D (Grown S y) (a +ₒ y) ∧ ¬ S (a +ₒ y) := by
  refine ⟨(new_rad D s).mpr ⟨.inr ?_,k,p⟩,fun m => o ((back D s g).mp m)⟩
  rwa [Oriented.undo]

-- If the encounter was detectable, exactly the old radical vectors
-- silent to the new partner remain in the radical.
include sym
theorem detected (s : Pool D S) (h : ¬ Fits D S y) :
    Rad D (Grown S y) t ↔ Rad D S t ∧ B y t = false := by
  obtain ⟨r,⟨i,q⟩,p⟩ := (recognized D sym s).mp h
  rw [new_rad D s]
  constructor
  · rintro ⟨m,e,f⟩
    rcases m with m|m
    · exact ⟨⟨m,e⟩,f⟩
    · have u := q _ m
      rw [pairD_symm D sym _ r,Routing.addR,e r i,p] at u
      contradiction
  · rintro ⟨⟨m,e⟩,f⟩
    exact ⟨.inl m,e,f⟩

-- On the positive-partner domain, when an inside hit exists, all fixed
-- comparison marks K (containing S) decide membership precisely when
-- every displacement invisible to K belongs to S.
def Decides (S K : P n → Prop) (x : P n) :=
  ∀ a y, B x a = true → B x y = true → Agree D K a y → (S a ↔ S y)

omit sym in
theorem repair (s : Pool D S) (k : K x) (m : S a) (p : B x a = true) :
    Decides D S K x ↔ ∀ z, QuietOn D K z → S z := by
  constructor
  · intro e z g
    have b : B x (a +ₒ z) = true := by rw [Routing.addR,g _ k,Bool.xor_false,p]
    exact (back D s m).mp ((e a _ p b ((agree_shift D).mpr g)).mp m)
  · intro e r u _ _ eq
    have h := e _ ((difference D).mp eq)
    constructor
    · intro mr
      exact (back D s mr).mp h
    · intro mu
      rw [Activity.comm] at h
      exact (back D s mu).mp h

-- Unknown target variant. Every outside offer takes both values on
-- the same pool record, even with a fixed nonzero previous reading.
theorem both (s : Pool D S) (o : ¬ S y) (x : P n) :
    ∃ z, Agree D S x z ∧ B y x ≠ B y z := by
  obtain ⟨v,q,p⟩ := (separate D sym s).mp o
  refine ⟨x +ₒ v,(agree_shift D).mpr q,?_⟩
  rw [Routing.addR,p]
  cases B y x <;> decide

omit sym in
theorem alternatives (s : Pool D S) (o : ¬ S y) (m : S a) (p : B a x = true) :
    ¬ S (a +ₒ y) ∧ (B y x ^^ B (a +ₒ y) x) = true := by
  refine ⟨fun v => o ((back D s m).mp v),?_⟩
  rw [Routing.add,p]
  cases B y x <;> rfl

include diag
-- The new hidden difference belongs to the enlarged radical.
-- All of its positive partners must be external to the enlarged span.
theorem created (s : Pool D S) (o : ¬ S y) (h : Fits D S y) :
    ∃ a, S a ∧ Internal D S a y ∧ ¬ S (a +ₒ y) ∧
      Active D (a +ₒ y) ∧ Rad D (Grown S y) (a +ₒ y) ∧
      OutsideOnly D (Grown S y) (a +ₒ y) := by
  obtain ⟨a,m,e⟩ := h
  obtain ⟨v,b,k,p,i⟩ := residual D sym diag s o m e
  have l := (old_silent D s o m k p).1
  exact ⟨a,m,i,v,b,l,(forced_iff D).mpr l.2⟩

end Encounter
#print axioms Encounter.new_mem
#print axioms Encounter.new_rad
#print axioms Encounter.old_silent
#print axioms Encounter.detected
#print axioms Encounter.repair
#print axioms Encounter.both
#print axioms Encounter.alternatives
#print axioms Encounter.created
