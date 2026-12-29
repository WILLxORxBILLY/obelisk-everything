import Answers
import Projection
open WhatIsCounted Bridge Projection ObeliskDictionary ObeliskBridge Preservation
namespace Suffix
def result (p : Act) := Item.made p.1 p.2
def left (p : Act) : Act := (result p,p.1)
def right (p : Act) : Act := (result p,p.2)
def Child (p q : Act) := q = left p ∨ q = right p

variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n) {S : Nat → Prop} {h : List Act}
local notation "M" => meaning D seed
local notation "ok" => positive D seed

-- A first formation cannot have either child even at its own step.
theorem fresh {p : Act} (r : Allowed S ok (h ++ [p])) (first : p ∉ h)
    {q : Act} (c : Child p q) : q ∉ h ++ [p] := by
  have earlier : Allowed S ok h := ((runs_append h [] [p]).mp r).1
  have no : ¬ present S h (result p) := first
  have e : q.1 = result p := by rcases c with rfl|rfl <;> rfl
  intro m
  rcases List.mem_append.mp m with old|new
  · exact no (e ▸ (Past.old_ready earlier old).1)
  · have f := (Past.next_iff earlier p).mp r
    have g : q = p := List.mem_singleton.mp new
    rw [g] at e
    exact no (e ▸ f.1)

theorem common_source {p k q} (c : Child p q) (b : Child k q) : p = k := by
  have x : q.1 = result p := by rcases c with rfl|rfl <;> rfl
  have y : q.1 = result k := by rcases b with rfl|rfl <;> rfl
  have h := x.symm.trans y
  exact Prod.ext (Item.made.inj h).1 (Item.made.inj h).2

include sym diag
theorem separate {p} (e : ok p) : left p ≠ right p := by
  intro eq
  have same : p.1 = p.2 := congrArg Prod.snd eq
  unfold positive at e
  rw [same,pairD_self D sym diag] at e
  contradiction

theorem opportunity (r : Allowed S ok h) {p : Act} (past : p ∈ h)
    {q : Act} (c : Child p q) :
    ready S ok h q ∧ holds D seed S h (M (result q)) := by
  have old := Past.old_ready r past
  have e : pairD D (M p.1) (M p.2) = true := old.2.2
  have formed : present S h (result p) := past
  have val : M (result p) = otherProfile (M p.1) (M p.2) := by
    change produceProfile D _ _ = _
    rw [produceProfile,ite_eq_left e]
  obtain ⟨a,b⟩ := Answers.endpoints D sym diag (M p.1) (M p.2)
  obtain ⟨l,f,_⟩ := Answers.returns D sym diag e
  rcases c with rfl|rfl
  · refine ⟨⟨formed,old.1,?_⟩,p.2,old.2.1,?_⟩
    · change pairD D (M (result p)) (M p.1) = true
      rw [val,a,e]
    · change M p.2 = produceProfile D (M (result p)) (M p.1)
      rw [val,l]
  · refine ⟨⟨formed,old.2.1,?_⟩,p.1,old.1,?_⟩
    · change pairD D (M (result p)) (M p.2) = true
      rw [val,b,e]
    · change M p.1 = produceProfile D (M (result p)) (M p.2)
      rw [val,f]

-- Both orders, arbitrary repetitions, or no suffix. This also works
-- for mixtures of parent checks on different earlier formations.
theorem any_word (r : Allowed S ok h) (t : List Act)
    (each : ∀ q ∈ t, ∃ p ∈ h, Child p q) :
    Allowed S ok (h ++ t) ∧ holds D seed S h = holds D seed S (h ++ t) := by
  induction t generalizing h with
  | nil => simp [r]
  | cons q t ih =>
    obtain ⟨p,m,c⟩ := each q List.mem_cons_self
    obtain ⟨g,v⟩ := opportunity D sym diag seed r m c
    have legal := (Past.next_iff r q).mpr g
    have same : holds D seed S h = holds D seed S (h ++ [q]) := by
      funext x; apply propext
      rw [added]
      refine ⟨Or.inl,?_⟩
      rintro (w|w)
      · exact w
      · change M (result q) = x at w
        exact w ▸ v
    have rest : ∀ z ∈ t, ∃ b ∈ h ++ [q], Child b z := by
      intro z k
      obtain ⟨b,pb,cz⟩ := each z (List.mem_cons_of_mem _ k)
      exact ⟨b,List.mem_append.mpr (.inl pb),cz⟩
    obtain ⟨a,b⟩ := ih legal rest
    exact ⟨by simpa using a,by simpa using same.trans b⟩

theorem exact (r : Allowed S ok h) {p : Act} (past : p ∈ h)
    (unused : ∀ q, Child p q → q ∉ h)
    (t s : List Act) (lt : ∀ q ∈ t, Child p q) (ls : ∀ q ∈ s, Child p q) :
    Allowed S ok (h ++ t) ∧ Allowed S ok (h ++ s) ∧
    domain D seed S (h ++ t) = domain D seed S (h ++ s) ∧
    (Past.SameFuture S ok (h ++ t) (h ++ s) ↔ ∀ q, q ∈ t ↔ q ∈ s) := by
  obtain ⟨a,x⟩ := any_word D sym diag seed r t (fun q m => ⟨p,past,lt q m⟩)
  obtain ⟨b,y⟩ := any_word D sym diag seed r s (fun q m => ⟨p,past,ls q m⟩)
  refine ⟨a,b,all_words _ _ _ (x.symm.trans y),?_⟩
  rw [future D sym diag seed a b]
  simp only [List.mem_append]
  constructor
  · intro e q
    exact ⟨fun v => ((e q).mp (.inr v)).resolve_left (unused q (lt q v)),
           fun v => ((e q).mpr (.inr v)).resolve_left (unused q (ls q v))⟩
  · exact fun e q => or_congr Iff.rfl (e q)
end Suffix
#print axioms Suffix.fresh
#print axioms Suffix.common_source
#print axioms Suffix.separate
#print axioms Suffix.opportunity
#print axioms Suffix.any_word
#print axioms Suffix.exact
