import Expansion
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Availability
open Five Activity
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {M : P n → Prop} {r z : P n}
variable {w v : List (P n)} {x y a b : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
open Tree
include sym
-- Extract a positive tree from the occurrences that really hit.
theorem compress (u : Uses M w) (h : Flip D x r w) :
    ∃ t, Good D M t ∧ (leaves t).Sublist (hits D x w) ∧
      B (val t) x = true ∧ B r (val t) = true := by
  induction w generalizing x with
  | nil => exact (h rfl).elim
  | cons a w ih =>
    have m := u a List.mem_cons_self
    have tail : Uses M w := fun b i => u b (List.mem_cons_of_mem _ i)
    rw [Flip,run] at h
    rw [hits]
    cases k : B a x with
    | false =>
      have e : T a x = x := by simp [turnProfile,k]
      rw [e] at h
      simpa only [e,Bool.false_eq_true,↓reduceIte] using ih (x:=x) tail h
    | true =>
      simp only [↓reduceIte]
      cases e : B r a with
      | true => exact ⟨leaf a,m,.cons_cons _ (List.nil_sublist _),k,e⟩
      | false =>
        have j : B r (T a x) = B r x := by
          rw [turnProfile,ite_eq_left k,Routing.addR,e,Bool.xor_false]
        obtain ⟨t,g,l,b,c⟩ := ih (x:=T a x) tail (by rw [Flip,j];exact h)
        cases f : B (val t) x with
        | true => exact ⟨t,g,.cons _ l,f,c⟩
        | false =>
          rw [turnProfile,ite_eq_left k,Routing.addR,f,Bool.false_xor] at b
          -- Use a as the left leaf. Symmetry is needed only for the join.
          refine ⟨join (leaf a) t,⟨m,g,?_⟩,.cons_cons _ l,?_,?_⟩
          · exact (pairD_symm D sym a (val t)).trans b
          · rw [val,val,Routing.add,k,f];rfl
          · rw [val,val,Routing.addR,e,c];rfl

theorem realized {t : Tree n} (g : Good D M t) (h : B (val t) x = true)
    (q : B r (val t) = true) :
    ∃ w, Uses M w ∧ w.Perm (leaves t) ∧ Positive D x w ∧ Flip D x r w := by
  obtain ⟨w,k,p⟩ := expand D sym g h
  have m := amounts k
  refine ⟨w,fun i e => inputs D g i (m.subset e),m,p,?_⟩
  rw [Flip,(sound D sym g k p).2,turnProfile,ite_eq_left h,Routing.addR,q]
  cases B r x <;> decide

-- For a flipped reading, the minimum number of primitive calls equals
-- the minimum number of leaf occurrences in a single positive construction.
theorem threshold (k : Nat) :
    (∃ w, Uses M w ∧ w.length ≤ k ∧ Flip D x r w) ↔
    (∃ t, Good D M t ∧ (leaves t).length ≤ k ∧ B (val t) x = true ∧ B r (val t) = true) := by
  constructor
  · rintro ⟨w,u,b,h⟩
    obtain ⟨t,g,l,p,q⟩ := compress D sym u h
    exact ⟨t,g,Nat.le_trans (l.trans (filter_sub D)).length_le b,p,q⟩
  · rintro ⟨t,g,l,p,q⟩
    obtain ⟨w,u,m,_,f⟩ := realized D sym g p q
    exact ⟨w,u,by rw [m.length_eq];exact l,f⟩

theorem bridge :
    (∃ w, Uses M w ∧ Flip D x r w) ↔
    (∃ z, Built D M z ∧ B z x = true ∧ B r z = true) := by
  constructor
  · rintro ⟨w,u,h⟩
    obtain ⟨t,g,_,p,q⟩ := compress D sym u h
    exact ⟨val t,⟨t,g,rfl⟩,p,q⟩
  · rintro ⟨_,⟨t,g,rfl⟩,p,q⟩
    obtain ⟨w,u,_,_,f⟩ := realized D sym g p q
    exact ⟨w,u,f⟩

-- A leaf property is compulsory in every successful composite iff a
-- corresponding hit is compulsory in every successful original word.
theorem required (C : P n → Prop) :
    (∀ w, Uses M w → Flip D x r w → ∃ a ∈ hits D x w, C a) ↔
    (∀ t, Good D M t → B (val t) x = true → B r (val t) = true →
      ∃ a ∈ leaves t, C a) := by
  constructor
  · intro hw t g p q
    obtain ⟨w,u,m,_,f⟩ := realized D sym g p q
    obtain ⟨a,i,h⟩ := hw w u f
    exact ⟨a,m.subset ((filter_sub D).subset i),h⟩
  · intro ht w u f
    obtain ⟨t,g,l,p,q⟩ := compress D sym u f
    obtain ⟨a,i,h⟩ := ht t g p q
    exact ⟨a,l.subset i,h⟩

end Availability
#print axioms Availability.compress
#print axioms Availability.realized
#print axioms Availability.threshold
#print axioms Availability.bridge
#print axioms Availability.required
