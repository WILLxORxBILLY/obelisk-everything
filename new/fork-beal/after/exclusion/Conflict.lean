import SignCost

namespace Exclusion
open Finset
set_option autoImplicit false
variable {I T K : Type} [DecidableEq I]

def rest (S : T → Finset I) (t : T) (B : Finset I) := S t \ B

def Clashes (S : T → Finset I) (c : T → K) (live : T → Finset I → Prop) :=
  ∀ B x y, live x B → live y B → c x ≠ c y →
    ∃ i, i ∈ rest S x B ∧ i ∈ rest S y B

theorem stabilize (S : T → Finset I) (c : T → K) (live : T → Finset I → Prop)
    (down : ∀ t B D, B ⊆ D → live t D → live t B)
    (cl : Clashes S c live) (w : ℕ) (B : Finset I)
    (bound : ∀ t, live t B → (rest S t B).card ≤ w) :
    ∃ D : Finset I, B ⊆ D ∧ D.card ≤ B.card + w*w ∧
      ∀ x y, live x D → live y D → c x = c y := by
  classical
  induction w generalizing B with
  | zero =>
    refine ⟨B,Subset.rfl,by simp,?_⟩
    intro x y hx hy
    by_contra ne
    obtain ⟨i,h,_⟩ := cl B x y hx hy ne
    exact (Nat.not_lt_zero _) (lt_of_lt_of_le (card_pos.mpr ⟨i,h⟩) (bound x hx))
  | succ w ih =>
    by_cases done : ∀ x y, live x B → live y B → c x = c y
    · exact ⟨B,Subset.rfl,by omega,done⟩
    push Not at done
    obtain ⟨x,y,hx,hy,ne⟩ := done
    let U := rest S x B ∪ rest S y B
    let E := B ∪ U
    have be : B ⊆ E := subset_union_left
    have small : E.card ≤ B.card + (2*w+1) := by
      have h := card_union_add_card_inter (rest S x B) (rest S y B)
      obtain ⟨i,a,b⟩ := cl B x y hx hy ne
      have p : 0 < (rest S x B ∩ rest S y B).card :=
        card_pos.mpr ⟨i,mem_inter.mpr ⟨a,b⟩⟩
      have r := card_union_le B U
      have bx := bound x hx
      have by' := bound y hy
      unfold E
      unfold U at *
      omega
    have drop (z) (hz : live z E) : (rest S z E).card ≤ w := by
      have a := down z B E be hz
      have h : ∃ i, i ∈ rest S z B ∧ i ∈ U := by
        by_cases e : c z = c x
        · obtain ⟨i,l,r⟩ := cl B z y a hy (by rwa [e])
          exact ⟨i,l,mem_union_right _ r⟩
        obtain ⟨i,l,r⟩ := cl B z x a hx e
        exact ⟨i,l,mem_union_left _ r⟩
      obtain ⟨i,l,r⟩ := h
      have lt : rest S z E ⊂ rest S z B := by
        constructor
        · intro j hj
          exact mem_sdiff.mpr ⟨(mem_sdiff.mp hj).1,fun u => (mem_sdiff.mp hj).2 (be u)⟩
        · intro sub
          exact (mem_sdiff.mp (sub l)).2 (mem_union_right _ r)
      have p := card_lt_card lt
      have q := bound z a
      omega
    obtain ⟨D,de,n,u⟩ := ih E drop
    refine ⟨D,be.trans de,?_,u⟩
    rw [Nat.succ_mul, Nat.mul_succ]
    omega

theorem traces (P N : T → Finset I) (c : T → K)
    (h : ∀ x y, c x ≠ c y → (∃ i, i ∈ P x ∧ i ∈ N y) ∨
      (∃ i, i ∈ P y ∧ i ∈ N x)) (w : ℕ)
    (sz : ∀ t, (P t ∪ N t).card ≤ w) (B : Finset I) :
    ∃ D : Finset I, B ⊆ D ∧ D.card ≤ B.card + w*w ∧
      ∀ x y, Disjoint (P x) D → Disjoint (P y) D → c x = c y := by
  apply stabilize (fun t => P t ∪ N t) c (fun t b => Disjoint (P t) b)
  · exact fun _ _ _ sub d => d.mono_right sub
  · intro b x y hx hy ne
    rcases h x y ne with ⟨i,a,e⟩ | ⟨i,a,e⟩
    · have u := disjoint_left.mp hx a
      exact ⟨i,mem_sdiff.mpr ⟨mem_union_left _ a,u⟩,mem_sdiff.mpr ⟨mem_union_right _ e,u⟩⟩
    · have u := disjoint_left.mp hy a
      exact ⟨i,mem_sdiff.mpr ⟨mem_union_right _ e,u⟩,mem_sdiff.mpr ⟨mem_union_left _ a,u⟩⟩
  · exact fun t _ => (card_le_card sdiff_subset).trans (sz t)

theorem spare {j m : ℕ} (lt : j < m) (f : Fin j → Fin m) :
    ∃ k, ∀ a, f a ≠ k := by
  by_contra! h
  have h' := Fintype.card_le_of_surjective f (show Function.Surjective f from h)
  simp only [Fintype.card_fin] at h'
  omega

#print axioms stabilize
#print axioms traces
#print axioms spare
end Exclusion
