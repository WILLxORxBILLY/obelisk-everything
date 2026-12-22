import Terms
import Persistence

/-! Silent erasure on a matching of arbitrary size. The update consults
only the current name, the question and their comparison. A partner
function is used to prove the results, never to update the state. -/
namespace ChangeQuestion.Matching
open Return Triangle Factor Cut Persistence
set_option autoImplicit false
variable {S : Type}

def machine (D : S → S → Bool) : Machine S S where
  answer := D
  step q p := if D q p then p else q

def selector := Terms.Term.branch .question .current .current .question

theorem local_rule (D : S → S → Bool) : machine D = Terms.model D selector := rfl

structure Pairing (D : S → S → Bool) (P : S → S) : Prop where
  symmetric : ∀ i j, D i j = D j i
  diagonal : ∀ i, D i i = false
  partner : ∀ i j, D i j = true ↔ j = P i

def TwoPairs (P : S → S) := ∃ a b, b ≠ a ∧ b ≠ P a

variable {D : S → S → Bool} {P : S → S} (h : Pairing D P)
include h

theorem twice (p : S) : P (P p) = p := by
  have hit : D (P p) p = true := by rw [h.symmetric]; exact (h.partner _ _).mpr rfl
  exact ((h.partner _ _).mp hit).symm

theorem distinct (p : S) : p ≠ P p := by
  intro e
  exact Bool.noConfusion ((h.diagonal p).symm.trans ((h.partner p p).mpr e))

theorem repeatable (q p : S) :
    (machine D).answer q ((machine D).step q p) = (machine D).answer q p := by
  simp only [machine]
  cases a : D q p
  · simp [h.diagonal]
  · exact a

theorem off (q p : S) (n : q ≠ P p) :
    (machine D).answer q p = false ∧ (machine D).step q p = q := by
  have d : D q p = false := by
    rw [h.symmetric]
    exact Bool.eq_false_iff.mpr (fun e => n ((h.partner _ _).mp e))
  simp [machine,d]

theorem on (q p : S) (n : q = P p) :
    (machine D).answer q p = true ∧ (machine D).step q p = p := by
  have d : D q p = true := by rw [h.symmetric]; exact (h.partner _ _).mpr n
  simp [machine,d]

theorem one_step (q p : S) : (machine D).step q p = q ∨ (machine D).step q p = P q := by
  by_cases yes : D q p = true
  · right
    change (if D q p then p else q) = P q
    rw [ite_eq_left yes]
    exact (h.partner _ _).mp yes
  left
  simp [machine,yes]

theorem cannot_jump (p q : S) : (machine D).step q p ≠ P p := by
  by_cases e : q = P p
  · rw [(on h q p e).2]
    exact distinct h p
  rw [(off h q p e).2]
  exact e

theorem not_constant (q : S) :
    (machine D).step q q ≠ (machine D).step q (P q) := by
  rw [(off h q q (distinct h q)).2,(on h q (P q) (twice h q).symm).2]
  exact distinct h q

theorem erase_edge (p t : S) (edge : D p t = true)
    (q : S) (neq : q ≠ p) (outside : q ≠ t) :
    (machine D).answer q p = false ∧ (machine D).answer q t = false ∧
    (machine D).step q p = q ∧ (machine D).step q t = q := by
  have a := off h q p (by rw [← (h.partner _ _).mp edge]; exact outside)
  have b := off h q t (by rw [(h.partner _ _).mp edge,twice h]; exact neq)
  exact ⟨a.1,b.1,a.2,b.2⟩

theorem reset (q r : S) (neq : q ≠ r) (other : q ≠ P r) (p : S) :
    go (machine D) p [q,r] = r := by
  rw [go,go,go]
  rcases one_step h q p with a|a
  · rw [a]
    exact (off h r q (by
      intro e
      exact other (by rw [e,twice h]))).2
  rw [a]
  exact (off h r (P q) (by rw [twice h];exact Ne.symm neq)).2

variable (two : TwoPairs P)
include two

theorem outsider (p : S) : ∃ q, q ≠ p ∧ q ≠ P p := by
  obtain ⟨a,b,ne,off⟩ := two
  by_cases eq : a = p
  · subst p;exact ⟨b,ne,off⟩
  by_cases hit : a = P p
  · subst a
    rw [twice h] at off
    exact ⟨b,off,ne⟩
  exact ⟨a,eq,hit⟩

theorem diagnostic (p : S) : ∃ r, ∀ t,
    diff (machine D) t (P p) r = true ↔ t = p := by
  obtain ⟨r,ne,far⟩ := outsider h two p
  refine ⟨r,fun t => ?_⟩
  rw [diff]
  by_cases e : t = p
  · subst t
    rw [(on h (P p) p rfl).1,(on h (P p) p rfl).2,(off h r p far).1]
    simp
  have d : P p ≠ P t := by
    intro bad
    exact e (by rw [← twice h p,bad,twice h])
  rw [(off h _ _ d).1,(off h _ _ d).2,(off h r (P p) (by rw [twice h];exact ne)).1]
  simp [e]

theorem faithful (p t : S) : Record.Same (machine D) p t ↔ p = t := by
  constructor
  · intro same
    obtain ⟨r,probe⟩ := diagnostic h two p
    have eq : diff (machine D) p (P p) r = diff (machine D) t (P p) r :=
      same [P p,r] [] (P p) r [] rfl
    exact ((probe t).mp (eq.symm.trans ((probe p).mpr rfl))).symm
  rintro rfl
  exact Record.same_refl _ _

theorem synchronizes (r : S) : ∃ q, ∀ p, go (machine D) p [q,r] = r := by
  obtain ⟨q,d,far⟩ := outsider h two r
  exact ⟨q,reset h q r d far⟩

theorem returns (p : S) :
    ∃ v : List S, v.length = 2 ∧ ∀ w, go (machine D) p (w ++ v) = p := by
  obtain ⟨q,eq⟩ := synchronizes h two p
  exact ⟨[q,p],rfl,fun w => by rw [Return.append,eq]⟩

theorem silent (p t : S) :
    ∃ q, (machine D).answer q p = false ∧ (machine D).answer q t = false ∧
      (machine D).step q p = q ∧ (machine D).step q t = q := by
  by_cases edge : D p t = true
  · obtain ⟨q,ne,far⟩ := outsider h two p
    exact ⟨q,erase_edge h p t edge q ne (by rw [(h.partner _ _).mp edge]; exact far)⟩
  have e : p ≠ P t := fun a => edge ((h.symmetric _ _).trans ((h.partner _ _).mpr a))
  have a := off h p p (distinct h p)
  have b := off h p t e
  exact ⟨p,a.1,b.1,a.2,b.2⟩

/-- The two starts can be separately identified, then merged with
exactly the same emitted answer. The futures agree thereafter. -/
theorem erased (p t : S) (ne : p ≠ t) :
    ¬ Record.Same (machine D) p t ∧
      ∃ q, (machine D).answer q p = (machine D).answer q t ∧
        ∀ w, go (machine D) p (q::w) = go (machine D) t (q::w) := by
  obtain ⟨q,a,b,c,d⟩ := silent h two p t
  exact ⟨fun e => ne ((faithful h two _ _).mp e),
    q,a.trans b.symm,fun w => by rw [go,go,c,d]⟩

/-- The triangle law is unnecessary for the obstruction. An observable
distinction that vanishes on the diagonal cannot persist unless empty. -/
theorem empty (s : S) (B : Test S) (diag : ∀ u, B u u = false) (keep : Persists B)
    (obs : Observable (machine D) s B) (u v : List S) : B u v = false := by
  obtain ⟨q,_,_,c,d⟩ := silent h two (go (machine D) s u) (go (machine D) s v)
  have same : Record.Same (machine D) (go (machine D) s (u ++ [q]))
      (go (machine D) s (v ++ [q])) := by
    rw [faithful h two,Return.append,Return.append,go,go,go,go,c,d]
  have e := obs _ _ _ _ same (Record.same_refl _ (go (machine D) s (v ++ [q])))
  rw [diag] at e
  exact Bool.eq_false_iff.mpr fun x => Bool.noConfusion ((keep u v [q] x).symm.trans e)

theorem no_cut (s : S) (B : Test S) (law : Law (machine D) s B) (u v : List S) :
    B u v = false := by
  have diag (w : List S) : B w w = false := by
    have a := law.1 w w w
    rw [Bool.xor_self] at a
    exact a.symm
  exact empty h two s B diag ((rigid B law.1).mpr law.2.1) law.2.2 u v

omit h two
abbrev Four := Bool × Bool
def partner (p : Four) : Four := (p.1,!p.2)
def relation (p t : Four) : Bool := (p.1 == t.1) && (p.2 != t.2)
def A : Four := (false,false)
def B : Four := (false,true)
def C : Four := (true,false)
def F : Four := (true,true)

theorem four : Pairing relation partner ∧ TwoPairs partner := by
  refine ⟨⟨?_,?_,?_⟩,A,C,by decide,by decide⟩
  all_goals simp only [Four,Prod.forall]; decide +kernel

theorem example_run :
    let M := machine relation
    relation A B = true ∧
    diff M A B C = true ∧ diff M B B C = false ∧
    M.answer C A = false ∧ M.answer C B = false ∧
    M.step C A = C ∧ M.step C B = C ∧
    (∀ p, go M p [C,A] = A) ∧ (∀ p, go M p [C,B] = B) := by
  dsimp only
  exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,reset four.1 C A (by decide) (by decide),
    reset four.1 C B (by decide) (by decide)⟩

end ChangeQuestion.Matching
#print axioms ChangeQuestion.Matching.local_rule
#print axioms ChangeQuestion.Matching.twice
#print axioms ChangeQuestion.Matching.distinct
#print axioms ChangeQuestion.Matching.repeatable
#print axioms ChangeQuestion.Matching.cannot_jump
#print axioms ChangeQuestion.Matching.not_constant
#print axioms ChangeQuestion.Matching.erase_edge
#print axioms ChangeQuestion.Matching.reset
#print axioms ChangeQuestion.Matching.outsider
#print axioms ChangeQuestion.Matching.diagnostic
#print axioms ChangeQuestion.Matching.faithful
#print axioms ChangeQuestion.Matching.synchronizes
#print axioms ChangeQuestion.Matching.returns
#print axioms ChangeQuestion.Matching.silent
#print axioms ChangeQuestion.Matching.erased
#print axioms ChangeQuestion.Matching.empty
#print axioms ChangeQuestion.Matching.no_cut
#print axioms ChangeQuestion.Matching.four
#print axioms ChangeQuestion.Matching.example_run
