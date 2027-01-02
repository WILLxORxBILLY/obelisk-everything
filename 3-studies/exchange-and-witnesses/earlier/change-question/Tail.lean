import Return

/-!
Finite explanations and prefix closure allow the order of the word
and candidate quantifiers to be exchanged after some extension of any
given history. The extension may depend on the history. No return,
bound on hidden states or closure of the candidate pool is needed.
-/
set_option autoImplicit false
namespace ChangeQuestion.Tail
open Return

variable {Q C H : Type}

def PrefixClosed (ok : List Q → C → Prop) : Prop :=
  ∀ u v c, ok (u ++ v) c → ok u c

/-- Consider each candidate once. If a continuation can exclude it,
append that continuation. Prefix closure prevents its reinstatement. -/
theorem stabilize (pool : List C) (ok : List Q → C → Prop) (cutoff : PrefixClosed ok) :
    ∀ u, ∃ t, ∀ c ∈ pool, ok (u ++ t) c → ∀ v, ok ((u ++ t) ++ v) c := by
  induction pool with
  | nil => exact fun _ => ⟨[],by simp⟩
  | cons c cs ih =>
    intro u
    by_cases forever : ∀ w, ok (u ++ w) c
    · obtain ⟨t,stable⟩ := ih u
      refine ⟨t,?_⟩
      intro d hd pass v
      rcases List.mem_cons.mp hd with rfl | tail
      · simpa only [List.append_assoc] using forever (t ++ v)
      exact stable d tail pass v
    obtain ⟨w,bad⟩ := Classical.not_forall.mp forever
    obtain ⟨t,stable⟩ := ih (u ++ w)
    refine ⟨w ++ t,?_⟩
    rw [← List.append_assoc]
    intro d hd pass
    rcases List.mem_cons.mp hd with rfl | tail
    · exact False.elim (bad (cutoff _ _ _ pass))
    exact stable d tail pass

/-- All fitting candidates survive every future test, and at least
one candidate fits. All quantifiers refer to the original pool. -/
theorem permanent (pool : List C) (ok : List Q → C → Prop) (cutoff : PrefixClosed ok)
    (fits : ∀ w, ∃ c ∈ pool, ok w c) (u : List Q) :
    ∃ t, (∃ c ∈ pool, ∀ v, ok ((u ++ t) ++ v) c) ∧
      ∀ c ∈ pool, ∀ v, ok ((u ++ t) ++ v) c ↔ ok (u ++ t) c := by
  obtain ⟨t,stable⟩ := stabilize pool ok cutoff u
  obtain ⟨c,hc,pass⟩ := fits (u ++ t)
  exact ⟨t,⟨c,hc,stable c hc pass⟩, fun d hd v =>
    ⟨cutoff _ _ _, fun h => stable d hd h v⟩⟩

theorem tail_iff (pool : List C) (ok : List Q → C → Prop) (cutoff : PrefixClosed ok) :
    (∀ w, ∃ c ∈ pool, ok w c) ↔
    ∀ u, ∃ t, ∃ c ∈ pool, ∀ v, ok ((u ++ t) ++ v) c := by
  constructor
  · intro fits u
    obtain ⟨t,live,_⟩ := permanent pool ok cutoff fits u
    exact ⟨t,live⟩
  · intro tails w
    obtain ⟨t,c,hc,pass⟩ := tails w
    exact ⟨c,hc,cutoff w t c (cutoff (w ++ t) [] c (pass []))⟩

variable (A : Machine Q H) (B : Machine Q C) (s : H) (pool : List C)

/-- The same starting candidate fits the whole history and every
continuation. The two evolved states also agree on every future word. -/
theorem agreement (fits : ∀ w, ∃ c ∈ pool, Agrees A B s c w) (u : List Q) :
    ∃ t, (∃ c ∈ pool, ∀ v, Agrees A B s c ((u ++ t) ++ v)) ∧
      ∀ c ∈ pool, Agrees A B s c (u ++ t) → ∀ v,
        Agrees A B s c ((u ++ t) ++ v) ∧
        Agrees A B (go A s (u ++ t)) (go B c (u ++ t)) v := by
  obtain ⟨t,live,stable⟩ := permanent pool (fun w c => Agrees A B s c w)
    (fun p q _ h => (cut p q h).1) fits u
  refine ⟨t,live,?_⟩
  intro c hc pass v
  have all := (stable c hc v).mpr pass
  exact ⟨all,(cut _ _ all).2⟩

private def polarity (c : C) (u : List Q) (q : Q) :=
  xor (A.answer q (go A s u)) (B.answer q (go B c u))

private theorem adjacent {c : C} {u : List Q} {r q : Q}
    (good : Agrees A B s c ((u ++ [r]) ++ [q])) :
    polarity A B s c (u ++ [r]) q = polarity A B s c u r := by
  have h := good u r q [] (by simp)
  have bits (i j k l : Bool) (e : xor i j = xor k l) : xor j l = xor i k := by
    revert i j k l
    decide +kernel
  simp only [polarity, Return.append, go]
  exact bits _ _ _ _ h

/-- One final question at the common prefix ties all branches to the
same answer convention. The constant may depend on the two starts. -/
theorem common_polarity {c : C} {u : List Q} {r : Q}
    (good : ∀ w, Agrees A B s c ((u ++ [r]) ++ w)) :
    ∃ k : Bool, ∀ v q,
      A.answer q (go A s ((u ++ [r]) ++ v)) =
      xor (B.answer q (go B c ((u ++ [r]) ++ v))) k := by
  have propagate (v : List Q) (q : Q) :
      polarity A B s c ((u ++ [r]) ++ v) q = polarity A B s c u r := by
    induction v generalizing u r with
    | nil => simpa using adjacent A B s (good [q])
    | cons p v ih =>
      have next (w : List Q) : Agrees A B s c (((u ++ [r]) ++ [p]) ++ w) := by
        simpa only [List.append_assoc, List.cons_append, List.nil_append] using good (p :: w)
      have eq := (ih next).trans (adjacent A B s (good [p]))
      simpa only [List.append_assoc, List.cons_append, List.nil_append] using eq
  refine ⟨polarity A B s c u r, ?_⟩
  intro v q
  rw [← propagate v q]
  have recover (i j : Bool) : i = xor j (xor i j) := by cases i <;> cases j <;> rfl
  exact recover _ _

theorem answer_tail (fits : ∀ w, ∃ c ∈ pool, Agrees A B s c w) (u : List Q) (r : Q) :
    ∃ t, ∃ c ∈ pool, ∃ k : Bool, ∀ v q,
      A.answer q (go A s ((u ++ t) ++ v)) =
      xor (B.answer q (go B c ((u ++ t) ++ v))) k := by
  obtain ⟨t,⟨c,hc,good⟩,_⟩ := agreement A B s pool fits u
  refine ⟨t ++ [r],c,hc,?_⟩
  rw [← List.append_assoc]
  apply common_polarity
  intro w
  simpa only [List.append_assoc, List.cons_append, List.nil_append] using good (r :: w)

end ChangeQuestion.Tail

#print axioms ChangeQuestion.Tail.stabilize
#print axioms ChangeQuestion.Tail.permanent
#print axioms ChangeQuestion.Tail.tail_iff
#print axioms ChangeQuestion.Tail.agreement
#print axioms ChangeQuestion.Tail.common_polarity
#print axioms ChangeQuestion.Tail.answer_tail
