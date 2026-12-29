import Factor
import GrowthAvoid
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Fixation
open WhatIsCounted Bridge
namespace Participation
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n)
variable {S : Nat → Prop} {h t : List Act} {i j k u v : Item} {q : Act} {x y : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "M" => meaning D seed
local notation "pos" => positive D seed
local notation "O" => out D seed
open AvoidGrowth
variable {a b z w : P n}
-- A fourth row with an actual positive partner in the current inventory.
def Outside (S : Nat → Prop) (h : List Act) (a b z : P n) :=
  ∃ r s, present S h r ∧ present S h s ∧ B (M r) (M s) = true ∧
    ¬ Row D (M r) a ∧ ¬ Row D (M r) b ∧ ¬ Row D (M r) z

theorem cancelRow (r : Row D (a +ₒ w) (a +ₒ b)) : Row D w b := by
  intro t
  have s := r t
  rw [Routing.addR,Routing.addR] at s
  exact Bool.xor_right_inj.mp s

include sym diag
theorem extra (e : Opportunity D seed (a +ₒ b) S h) :
    Outside D seed S h a b (a +ₒ b) := by
  obtain ⟨⟨i,j⟩,r,s,d⟩ := e
  have k : B (M i) (M j) = true := r.2.2
  have f : O (i,j) = M i +ₒ M j := by
    change F (M i) (M j) = _
    rw [produceProfile,ite_eq_left k]
  rw [f] at d
  by_cases u : Row D (M i) a
  · refine ⟨j,i,r.2.1,r.1,(pairD_symm D sym _ _).trans k,?_,fun w => d (sumRow D u w),s.2⟩
    intro w
    rw [side D sym u,w,pairD_self D sym diag] at k;contradiction
  by_cases l : Row D (M i) b
  · refine ⟨j,i,r.2.1,r.1,(pairD_symm D sym _ _).trans k,?_,?_,s.2⟩
    · intro w; apply d; rw [Activity.comm a b];exact sumRow D l w
    · intro w;rw [side D sym l,w,pairD_self D sym diag] at k;contradiction
  exact ⟨i,j,r.1,r.2.1,k,u,l,s.1⟩

theorem withParent (g : B (M u) (M v) = true) (a : present S h u)
    (r : present S h i) (w : ¬ Row D (M i) (M v))
    (z : ¬ Row D (M i) (M u +ₒ M v)) (k : B (M u) (M i) = true) :
    Opportunity D seed (M u +ₒ M v) S h := by
  have h1 : B (M u) (M u +ₒ M v) = true := by rw [Routing.addR,pairD_self D sym diag,g];rfl
  refine ⟨(u,i),⟨a,r,k⟩,⟨apart D sym diag h1,z⟩,?_⟩
  change ¬ Row D (F (M u) (M i)) _
  rw [produceProfile,ite_eq_left k]
  exact fun m => w (cancelRow D m)

theorem triangle (g : B (M u) (M v) = true) (a : present S h u) (b : present S h v) :
    Opportunity D seed (M u +ₒ M v) S h ↔
      Outside D seed S h (M u) (M v) (M u +ₒ M v) := by
  refine ⟨extra D sym diag seed,?_⟩
  rintro ⟨i,j,r,s,e,na,nb,nz⟩
  have via : B (M i) (M u +ₒ M v) = true → Opportunity D seed (M u +ₒ M v) S h := by
    intro p
    have f := (pairD_symm D sym _ _).trans p
    rcases split D sym (a:=M u) (b:=M v) (fun _ => rfl) f with l|l
    · exact withParent D sym diag seed g a r nb nz l.1
    · rw [Activity.comm (M u) (M v)] at nz ⊢
      exact withParent D sym diag seed ((pairD_symm D sym _ _).trans g) b r na nz l.1
  by_cases z : Row D (M j) (M u +ₒ M v)
  · exact via (by rw [← z,e])
  by_cases w : Row D (O (i,j)) (M u +ₒ M v)
  · exact via (inputs D sym diag seed (q:=(i,j)) e w).1
  exact ⟨(i,j),⟨r,s,e⟩,⟨nz,z⟩,w⟩

theorem growth (g : B (M u) (M v) = true) (a : present S h u) (b : present S h v)
    (ok : Allowed S pos h) :
    Unbounded D seed (M u +ₒ M v) S h ↔
      Outside D seed S h (M u) (M v) (M u +ₒ M v) := by
  rw [AvoidGrowth.depth_iff D sym diag seed _ ok,triangle D sym diag seed g a b]

end Participation
#print axioms Participation.cancelRow
#print axioms Participation.extra
#print axioms Participation.withParent
#print axioms Participation.triangle
#print axioms Participation.growth
