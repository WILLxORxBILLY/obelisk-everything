import Suffix
open WhatIsCounted Suffix Bridge Preservation
namespace Frontier

-- Keep the ordered label, ignoring only duplicates when counting.
def children (l : List Act) : List Act := l.flatMap (fun p => [left p,right p])
def openActs (h : List Act) : List Act :=
  (children h.eraseDups).filter (fun q => decide (q ∉ h))

theorem member (l : List Act) (q : Act) :
    q ∈ children l ↔ ∃ p ∈ l, Child p q := by
  simp [children,Child]

theorem exact_set (h : List Act) (q : Act) :
    q ∈ openActs h ↔ (∃ p ∈ h, Child p q) ∧ q ∉ h := by
  simp [openActs,member]

theorem twice (l : List Act) : (children l).length = 2 * l.length := by
  induction l with
  | nil => rfl
  | cons p l ih =>
    have step : children (p::l) = left p :: right p :: children l := rfl
    rw [step,List.length_cons,List.length_cons,List.length_cons,ih]; omega

theorem unique_list (h : List Act) : h.eraseDups.Nodup := by
  match h with
  | [] => exact List.nodup_nil
  | a::t =>
    rw [List.eraseDups_cons,List.nodup_cons,List.mem_eraseDups]
    refine ⟨by simp,unique_list _⟩
termination_by h.length
decreasing_by
  simp only [List.length_cons]
  exact Nat.lt_succ_of_le (List.length_filter_le _ _)

theorem disjoint (l : List Act) (u : l.Nodup) (e : ∀ p ∈ l, left p ≠ right p) :
    (children l).Nodup := by
  induction l with
  | nil => exact List.nodup_nil
  | cons p t ih =>
    obtain ⟨no,uniq⟩ := List.nodup_cons.mp u
    have away : ∀ q, Child p q → q ∉ children t := by
      intro q c m
      obtain ⟨k,h,b⟩ := (member t q).mp m
      exact no ((common_source c b).symm ▸ h)
    change (left p :: right p :: children t).Nodup
    rw [List.nodup_cons,List.mem_cons,List.nodup_cons]
    exact ⟨fun h => h.elim (e p List.mem_cons_self) (away _ (.inl rfl)),
      away _ (.inr rfl),ih uniq (fun k m => e k (List.mem_cons_of_mem _ m))⟩

variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n) {S : Nat → Prop} {h : List Act}
local notation "ok" => positive D seed

-- Whichever act came first, it could not use a constructed operand.
theorem initial {p : Act} {t} (r : Allowed S ok (p::t)) :
    p ∉ children (p::t).eraseDups := by
  have f : ready S ok [] p := ((runs_cons _ _ _).mp r).1
  intro m
  obtain ⟨x,_,c⟩ := (member _ _).mp m
  have q : p.1 = result x := by rcases c with rfl|rfl <;> rfl
  have b : present S [] (result x) := q ▸ f.1
  exact List.not_mem_nil b

include sym diag
theorem ready_unseen (r : Allowed S ok h) {q} (m : q ∈ openActs h) :
    ready S ok h q ∧ q ∉ h := by
  obtain ⟨⟨x,k,c⟩,e⟩ := (exact_set _ _).mp m
  exact ⟨(opportunity D sym diag seed r k c).1,e⟩

theorem unique_children (r : Allowed S ok h) : (children h.eraseDups).Nodup :=
  disjoint _ (unique_list h) (fun _ m =>
    separate D sym diag seed (Past.old_ready r (List.mem_eraseDups.mp m)).2.2)

theorem unique_open (r : Allowed S ok h) : (openActs h).Nodup :=
  List.Sublist.nodup List.filter_sublist (unique_children D sym diag seed r)

theorem count (r : Allowed S ok h) (nonempty : h ≠ []) :
    h.eraseDups.length + 1 ≤ (openActs h).length := by
  cases h with
  | nil => contradiction
  | cons p t =>
    have u := List.nodup_cons.mpr ⟨initial D seed r,unique_children D sym diag seed r⟩
    have sub : p :: children (p::t).eraseDups ⊆ (p::t).eraseDups ++ openActs (p::t) := by
      intro q e
      rw [List.mem_append,List.mem_eraseDups]
      rcases List.mem_cons.mp e with eq|c
      · exact Or.inl (eq ▸ List.mem_cons_self)
      · by_cases h : q ∈ p::t
        · exact Or.inl h
        · exact Or.inr (List.mem_filter.mpr ⟨c,decide_eq_true h⟩)
    have bound := u.length_le_of_subset sub
    rw [List.length_cons,twice,List.length_append] at bound
    omega

-- Even the weaker demand of one productive parent interaction per
-- distinct formation cannot be completed by a nonempty finite history.
omit sym diag in
theorem both_missing (nonempty : h ≠ []) :
    ∃ p ∈ h, left p ∈ openActs h ∧ right p ∈ openActs h := by
  have best (l : List Act) (ne : l ≠ []) :
      ∃ p ∈ l, ∀ q ∈ l, depth q.1 ≤ depth p.1 := by
    induction l with
    | nil => contradiction
    | cons p t ih =>
      by_cases z : t = []
      · subst t; exact ⟨p,by simp,by simp⟩
      obtain ⟨w,m,b⟩ := ih z
      by_cases c : depth w.1 ≤ depth p.1
      · refine ⟨p,by simp,fun q n => ?_⟩
        rcases List.mem_cons.mp n with rfl|g
        · exact Nat.le_refl _
        · exact Nat.le_trans (b q g) c
      · refine ⟨w,List.mem_cons_of_mem _ m,fun q n => ?_⟩
        rcases List.mem_cons.mp n with rfl|g
        · exact Nat.le_of_not_ge c
        · exact b q g
  obtain ⟨p,m,b⟩ := best h nonempty
  have missing (q : Act) (c : Child p q) : q ∈ openActs h := by
    apply (exact_set h q).mpr
    refine ⟨⟨p,m,c⟩,fun e => ?_⟩
    have bad := b q e
    have d : q.1 = result p := by rcases c with rfl|rfl <;> rfl
    rw [d,result,depth] at bad; omega
  exact ⟨p,m,missing _ (.inl rfl),missing _ (.inr rfl)⟩
end Frontier
#print axioms Frontier.member
#print axioms Frontier.exact_set
#print axioms Frontier.twice
#print axioms Frontier.unique_list
#print axioms Frontier.disjoint
#print axioms Frontier.initial
#print axioms Frontier.ready_unseen
#print axioms Frontier.unique_children
#print axioms Frontier.unique_open
#print axioms Frontier.count
#print axioms Frontier.both_missing
