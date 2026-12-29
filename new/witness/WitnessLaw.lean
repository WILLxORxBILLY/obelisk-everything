import GrowthLaw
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

-- A test of the proposed universal condition under examination.
def Complete (S : P n → Prop) :=
  ∀ v, S v → Active D v → ∃ u, S u ∧ B u v = true

theorem neutral : QuietOn D S z ↔ Agree D S Z z := by
  simp only [QuietOn,Agree,zero_read,eq_comm]

theorem distinguish (h : B a z = true) (s : Rad D S z) : ¬ S a :=
  (forced_iff D).mpr s.2 _ h

theorem complete_iff :
    Complete D S ↔ ∀ v, Rad D S v → ¬ Active D v := by
  constructor
  · intro k v r l
    obtain ⟨u,m,h⟩ := k v r.1 l
    exact distinguish D h r m
  · intro k v m l
    apply Classical.byContradiction
    intro f
    exact k v ⟨m,fun u y => Bool.eq_false_iff.mpr (fun h => f ⟨u,y,h⟩)⟩ l

include sym
theorem outside_iff (g : Rad D S z) :
    Active D z ↔ ∃ a, ¬ S a ∧ B a z = true := by
  constructor
  · rintro ⟨u,h⟩
    rw [pairD_symm D sym] at h
    exact ⟨u, distinguish D h g,h⟩
  · rintro ⟨u,_,h⟩
    exact ⟨u,(pairD_symm D sym z u).trans h⟩

theorem global (l : Active D z) : ¬ QuietOn D (fun _ => True) z := by
  obtain ⟨u,p⟩ := l
  intro k
  rw [pairD_symm D sym,k u trivial] at p
  contradiction

include diag
-- Image if all of S is callable.
theorem direct (s : Pool D S) (m : S z) :
    (∃ u v, S u ∧ S v ∧ B u v = true ∧ F u v = z) ↔ ¬ Rad D S z := by
  constructor
  · rintro ⟨u,v,i,_,h,rfl⟩ r
    exact (parent D sym diag i h).2 ((forced_iff D).mpr r.2)
  · intro r
    have l : ∃ u, S u ∧ B u z = true := by
      apply Classical.byContradiction
      intro f
      exact r ⟨m,fun u i => Bool.eq_false_iff.mpr (fun h => f ⟨u,i,h⟩)⟩
    obtain ⟨u,i,h⟩ := l
    exact ⟨u,T z u,i,(closed D s m i).1, (produces_iff D sym diag z u _).mpr
      ⟨(pairD_symm D sym z u).trans h,rfl⟩⟩

theorem final_join (r : Rad D S (a +ₒ b)) (m : S a) :
    B a b = false ∧ F a b = Z := by
  have e := r.2 a m
  rw [Routing.addR,pairD_self D sym diag,Bool.false_xor] at e
  exact ⟨e,by simp [produceProfile,e]⟩

theorem external_parents (r : Rad D S z) (h : B a b = true) (e : F a b = z) :
    ¬ S a ∧ ¬ S b ∧ b = a +ₒ z ∧ B a z = true ∧ B b z = true := by
  obtain ⟨v,g⟩ := (produces_iff D sym diag z a b).mp ⟨h,e⟩
  rw [turnProfile,ite_eq_left v] at g
  have p := (pairD_symm D sym a z).trans v
  have q : B b z = true := by rw [g,Routing.add,p,pairD_self D sym diag];rfl
  exact ⟨distinguish D p r,distinguish D q r,g,p,q⟩

theorem external_pair (r : Rad D S z) (h : B a z = true) :
    ¬ S a ∧ ¬ S (a +ₒ z) ∧ B a (a +ₒ z) = true ∧
    F a (a +ₒ z) = z ∧ Internal D S a (a +ₒ z) := by
  obtain ⟨p,q,_,k,t⟩ := exchange D sym diag r h
  exact ⟨p,q,k,by rw [produceProfile,ite_eq_left k,Activity.cancel],t⟩

theorem cannot_grow (s : Pool D S) (c : Complete D S) (o : ¬ S y) :
    ¬ Complete D (Grown S y) := by
  have h : Fits D S y := by
    apply Classical.byContradiction
    intro g
    obtain ⟨u,r,p⟩ := (recognized D sym s).mp g
    exact (complete_iff D).mp c u r ⟨y,p⟩
  obtain ⟨u,_,_,_,v,r,_⟩ := created D sym diag s o h
  exact fun k => (complete_iff D).mp k _ r v

end Witness
#print axioms Witness.neutral
#print axioms Witness.distinguish
#print axioms Witness.complete_iff
#print axioms Witness.outside_iff
#print axioms Witness.global
#print axioms Witness.direct
#print axioms Witness.final_join
#print axioms Witness.external_parents
#print axioms Witness.external_pair
#print axioms Witness.cannot_grow
