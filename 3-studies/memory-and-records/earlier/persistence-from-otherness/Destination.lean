import Terms
import Persistence

/-! Common destinations versus common instructions.
A move may stay put. All the states moved by one question land together.
The first part uses no otherness axioms and no return assumption. -/
namespace ChangeQuestion.Destination
open Return Record Terms Persistence Factor Cut
set_option autoImplicit false
variable {Q S : Type} {M : Machine Q S}

def Single (M : Machine Q S) :=
  ∀ i p t, M.step i p ≠ p → M.step i t ≠ t → M.step i p = M.step i t

/-- Prune idle letters on the first route. The other point either meets it
or stays at its own origin for this whole shortened trip. -/
theorem prune (h : Single M) (p t : S) (u : List Q) :
    ∃ w, w.length ≤ u.length ∧ go M p w = go M p u ∧
      (go M t w = t ∨ go M t w = go M p w) := by
  induction u generalizing p t with
  | nil => exact ⟨[],Nat.le_refl _,rfl,.inl rfl⟩
  | cons i u ih =>
    by_cases e : M.step i p = p
    · obtain ⟨w,l,a,b⟩ := ih p t
      exact ⟨w,by simp; omega,by rw [go,e,a],b⟩
    obtain ⟨w,l,a,b⟩ := ih (M.step i p) (M.step i t)
    refine ⟨i::w,by simpa using l,a,?_⟩
    rw [go,go]
    by_cases f : M.step i t = t
    · exact b.imp_left (fun e => e.trans f)
    · exact .inr (by rw [h i p t e f])

theorem meet (h : Single M) (p t : S) (u v : List Q) (e : go M p u = go M t v) :
    ∃ w, w.length ≤ u.length + v.length ∧ go M p w = go M t w := by
  obtain ⟨a,la,pa,ta⟩ := prune h p t u
  rcases ta with stay | done
  · obtain ⟨b,lb,tb,pb⟩ := prune h t (go M p a) v
    refine ⟨a ++ b,by rw [List.length_append]; omega,?_⟩
    rw [Return.append,Return.append,stay]
    exact pb.elim (fun eq => eq.trans (pa.trans (e.trans tb.symm))) id
  · exact ⟨a,by omega,done.symm⟩

variable (D : S → S → Bool) (diag : ∀ x, D x x = false)
  (symm : ∀ x y, D x y = D y x)
include diag symm

theorem single (t : Term) : Single (model D t) := by
  intro i p r a b
  simp only [model,collapse D diag symm] at *
  split <;> split <;> simp_all

/-- No return is supplied. A reverse path is constructed by asking earlier
names. Its length equals the length of the original history. -/
theorem coalesce (t : Term) (s : S) (u v : List S) :
    ∃ w, w.length ≤ u.length + v.length ∧
      go (model D t) s (u ++ w) = go (model D t) s (v ++ w) := by
  obtain ⟨a,la,pa⟩ := bounded D diag symm t s u
  obtain ⟨b,lb,tb⟩ := bounded D diag symm t s v
  rw [Return.append] at pa tb
  obtain ⟨w,l,e⟩ := meet (single D diag symm t) _ _ a b (pa.trans tb.symm)
  exact ⟨w,by rw [la,lb] at l; exact l,by rw [Return.append,Return.append,e]⟩

/-- Any finite group can be brought back together. No uniform bound on
the number of states or histories. -/
theorem gather (t : Term) (s : S) (us : List (List S)) :
    ∃ w, ∀ u ∈ us, go (model D t) s (u ++ w) = s := by
  induction us with
  | nil => exact ⟨[],by simp⟩
  | cons a us ih =>
    obtain ⟨w,hw⟩ := ih
    obtain ⟨b,_,e⟩ := coalesce D diag symm t s (a ++ w) []
    rw [List.nil_append] at e
    obtain ⟨c,f⟩ := returns D diag symm t s b
    refine ⟨w ++ (b ++ c),fun u hu => ?_⟩
    rw [← List.append_assoc]
    rcases List.mem_cons.mp hu with eq | mem
    · rw [eq,← List.append_assoc,Return.append _ _ ((a ++ w) ++ b),e,← Return.append,f]
    · rw [Return.append,hw u mem,f]

/-- Even a nonbinary directed comparison dies if it is observable,
irreflexive and survives common continuations. -/
theorem trivial (t : Term) (s : S) (C : Test S) (visible : Observable (model D t) s C)
    (ir : ∀ u, C u u = false) (keep : Persists C) (u v : List S) : C u v = false := by
  obtain ⟨w,_,e⟩ := coalesce D diag symm t s u v
  have same : Same (model D t) (go (model D t) s (u ++ w)) (go (model D t) s (v ++ w)) :=
    e ▸ same_refl _ _
  have a := visible _ _ _ _ same (same_refl _ (go (model D t) s (v ++ w)))
  rw [ir] at a
  cases h : C u v with
  | false => rfl
  | true => exact (keep _ _ w h).symm.trans a

end ChangeQuestion.Destination
#print axioms ChangeQuestion.Destination.prune
#print axioms ChangeQuestion.Destination.meet
#print axioms ChangeQuestion.Destination.single
#print axioms ChangeQuestion.Destination.coalesce
#print axioms ChangeQuestion.Destination.gather
#print axioms ChangeQuestion.Destination.trivial
