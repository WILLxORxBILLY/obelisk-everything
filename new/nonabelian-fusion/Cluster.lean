import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Max

/- Local meridian detection by pure braid linking coordinates.
   Numerical labels are not needed. C is a finite nested/disjoint family
   including the full input cluster, with no singleton clusters. -/
set_option autoImplicit false
namespace Cluster
variable {α : Type} [DecidableEq α] {C : Finset (Finset α)} {S : Finset α}

def Tree (C : Finset (Finset α)) : Prop :=
  (∀ s ∈ C, 1 < s.card) ∧
  ∀ s ∈ C, ∀ t ∈ C, ∀ a ∈ s, a ∈ t → s ⊆ t ∨ t ⊆ s

def Detect (C : Finset (Finset α)) (S : Finset α) (a b : α) : Prop :=
  a ≠ b ∧ ∀ t ∈ C, (a ∈ t ∧ b ∈ t) ↔ S ⊆ t

theorem pair (tree : Tree C) (hs : S ∈ C) : ∃ a b, Detect C S a b := by
  obtain ⟨a,ha,b,hb,ne⟩ := Finset.one_lt_card.mp (tree.1 _ hs)
  let P := C.filter fun t => a ∈ t ∧ t ⊂ S
  by_cases h : P.Nonempty
  · obtain ⟨u,hu,m⟩ := Finset.exists_max_image P Finset.card h
    obtain ⟨cu,au,su⟩ := Finset.mem_filter.mp hu
    obtain ⟨c,hc,nu⟩ := (Finset.ssubset_iff_of_subset su.1).mp su
    refine ⟨a,c,fun e => nu (e ▸ au),fun t ct => ⟨?_,fun sub => ⟨sub ha,sub hc⟩⟩⟩
    rintro ⟨at',ct'⟩
    by_contra fail
    have sub := (tree.2 _ hs _ ct _ ha at').resolve_left fail
    have hm := m t (Finset.mem_filter.mpr ⟨ct,at',sub,fail⟩)
    have ut := (tree.2 _ cu _ ct _ au at').resolve_right (fun k => nu (k ct'))
    exact hm.not_gt (Finset.card_lt_card ⟨ut,fun k => nu (k ct')⟩)
  · refine ⟨a,b,ne,fun t ct => ⟨?_,fun sub => ⟨sub ha,sub hb⟩⟩⟩
    rintro ⟨at',_⟩
    by_contra fail
    have sub := (tree.2 _ hs _ ct _ ha at').resolve_left fail
    exact h ⟨t,Finset.mem_filter.mpr ⟨ct,at',sub,fail⟩⟩

theorem parent (tree : Tree C) (hs : S ∈ C) (above : ∃ t ∈ C, S ⊂ t) :
    ∃ p ∈ C, S ⊂ p ∧ ∀ t ∈ C, S ⊂ t → p ⊆ t := by
  obtain ⟨u,cu,su⟩ := above
  obtain ⟨p,hp,m⟩ := Finset.exists_min_image (C.filter fun t => S ⊂ t)
    Finset.card ⟨u,Finset.mem_filter.mpr ⟨cu,su⟩⟩
  obtain ⟨cp,sp⟩ := Finset.mem_filter.mp hp
  obtain ⟨a,ha,_⟩ := Finset.one_lt_card.mp (tree.1 _ hs)
  refine ⟨p,cp,sp,fun t ct st => ?_⟩
  by_contra fail
  have sub := (tree.2 _ cp _ ct _ (sp.1 ha) (st.1 ha)).resolve_left fail
  exact (m t (Finset.mem_filter.mpr ⟨ct,st⟩)).not_gt (Finset.card_lt_card ⟨sub,fail⟩)

variable {G : Type} [AddCommGroup G]
def link (C : Finset (Finset α)) (w : Finset α → G) (a b : α) : G :=
  ∑ t ∈ C, if a ∈ t ∧ b ∈ t then w t else 0

theorem recover (tree : Tree C) (hs : S ∈ C) (above : ∃ t ∈ C, S ⊂ t) :
    ∃ a b c d, a ≠ b ∧ c ≠ d ∧ ∀ w : Finset α → G,
      link C w a b - link C w c d = w S := by
  obtain ⟨p,hp,sp,m⟩ := parent tree hs above
  obtain ⟨a,b,ab,f⟩ := pair tree hs
  obtain ⟨c,d,cd,g⟩ := pair tree hp
  refine ⟨a,b,c,d,ab,cd,fun w => ?_⟩
  unfold link
  rw [← Finset.sum_sub_distrib]
  have e := Finset.sum_ite_eq' C S w
  rw [ite_eq_left hs] at e
  refine Eq.trans (Finset.sum_congr rfl ?_) e
  intro t ht
  simp only [f t ht,g t ht]
  by_cases eq : t = S
  · subst t
    simp [sp.2]
  rw [ite_eq_right eq]
  by_cases h : S ⊆ t
  · have e' := m t ht ⟨h,fun k => eq (Finset.Subset.antisymm k h)⟩
    rw [ite_eq_left h,ite_eq_left e',sub_self]
  · rw [ite_eq_right h,ite_eq_right (fun k => h (Finset.Subset.trans sp.1 k)),sub_zero]

theorem effective (tree : Tree C) (hs : S ∈ C) (above : ∃ t ∈ C, S ⊂ t)
    (w : Finset α → ZMod 5) (k : ZMod 5) (flat : ∀ a b, a ≠ b → link C w a b = k) :
    w S = 0 := by
  obtain ⟨a,b,c,d,ab,cd,h⟩ := recover (G := ZMod 5) tree hs above
  rw [← h w, flat a b ab, flat c d cd, sub_self]

theorem top (tree : Tree C) (hs : S ∈ C) (large : ∀ t ∈ C, t ⊆ S) :
    ∃ a b, a ≠ b ∧ ∀ w : Finset α → G, link C w a b = w S := by
  obtain ⟨a,b,ab,f⟩ := pair tree hs
  refine ⟨a,b,ab,fun w => ?_⟩
  have e := Finset.sum_ite_eq' C S w
  rw [ite_eq_left hs] at e
  refine Eq.trans (Finset.sum_congr rfl ?_) e
  intro t ht
  have eq : S ⊆ t ↔ t = S := ⟨fun k => Finset.Subset.antisymm (large t ht) k,
    fun h => h ▸ Finset.Subset.refl S⟩
  simp only [f t ht,eq]

#print axioms pair
#print axioms parent
#print axioms recover
#print axioms effective
#print axioms top
end Cluster
