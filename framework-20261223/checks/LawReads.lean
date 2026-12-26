/-
LawReads.lean -- may a law of performing look at what else is there? The grammar answers: no.
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
Definitions used: D1 (everything is built from queries), D3 and D5 (the closed grammar: input, other, change),
F2 (self-silence, symmetry), F3 (an input is a comparison with an anchor).
-/
namespace LawReads

/-- The grammar. K = the anchors the expression names. A leaf reads one comparison. Nothing binds, nothing counts. -/
inductive Q (K : Type) | input (a b : K) | other (p q : Q K) | change (p q : Q K)
def eval {K I : Type} (D : I → I → Bool) (at_ : K → I) : Q K → Bool
  | .input a b => D (at_ a) (at_ b)
  | .other p q => xor (eval D at_ p) (eval D at_ q)
  | .change p q => eval D at_ p && eval D at_ q

/-- **1. Company is unseen.** Put the items into any larger company that keeps their comparisons with each other.
No expression changes its answer, whatever anchors it names. -/
theorem company_unseen {K I J : Type} (D : I → I → Bool) (E : J → J → Bool) (into : I → J)
    (keep : ∀ i j, E (into i) (into j) = D i j) (at_ : K → I) : ∀ q : Q K, eval E (fun k => into (at_ k)) q = eval D at_ q
  | .input a b => keep _ _
  | .other p q => by simp only [eval, company_unseen D E into keep at_ p, company_unseen D E into keep at_ q]
  | .change p q => by simp only [eval, company_unseen D E into keep at_ p, company_unseen D E into keep at_ q]

/-- is, isn't -/
def two (i j : Fin 2) : Bool := i != j
/-- is, isn't, both, both: the same two, after one round -/
def four (i j : Fin 4) : Bool := (if i.val < 2 then i.val else 2) != (if j.val < 2 then j.val else 2)
def into : Fin 2 → Fin 4 := fun i => ⟨i.val, by omega⟩
/-- **2. So "only while fewer than four are present" cannot be written.** Any expression that says yes for the
two alone still says yes in the company of four. -/
theorem cannot_count {K : Type} (at_ : K → Fin 2) (q : Q K) (h : eval two at_ q = true) : eval four (fun k => into (at_ k)) q = true := by
  rw [company_unseen two four into (by decide) at_ q, h]

/-- **3. With no anchor beyond the pair, only two laws exist:** never, and "when they are other". -/
theorem only_two_laws (q : Q Bool) :
    (∀ (I : Type) (D : I → I → Bool), (∀ i, D i i = false) → (∀ i j, D i j = D j i) → ∀ at_ : Bool → I, eval D at_ q = false) ∨
    (∀ (I : Type) (D : I → I → Bool), (∀ i, D i i = false) → (∀ i j, D i j = D j i) → ∀ at_ : Bool → I, eval D at_ q = D (at_ false) (at_ true)) := by
  induction q with
  | input a b =>
      cases a <;> cases b
      · left; intro I D s y f; exact s _
      · right; intro I D s y f; rfl
      · right; intro I D s y f; exact y _ _
      · left; intro I D s y f; exact s _
  | other p q ihp ihq =>
      rcases ihp with p0 | p1 <;> rcases ihq with q0 | q1
      · left; intro I D s y f; simp only [eval, p0 I D s y f, q0 I D s y f]; rfl
      · right; intro I D s y f; simp only [eval, p0 I D s y f, q1 I D s y f, Bool.false_xor]
      · right; intro I D s y f; simp only [eval, p1 I D s y f, q0 I D s y f, Bool.xor_false]
      · left; intro I D s y f; simp only [eval, p1 I D s y f, q1 I D s y f, Bool.xor_self]
  | change p q ihp ihq =>
      rcases ihp with p0 | p1 <;> rcases ihq with q0 | q1
      · left; intro I D s y f; simp only [eval, p0 I D s y f, Bool.false_and]
      · left; intro I D s y f; simp only [eval, p0 I D s y f, Bool.false_and]
      · left; intro I D s y f; simp only [eval, q0 I D s y f, Bool.and_false]
      · right; intro I D s y f; simp only [eval, p1 I D s y f, q1 I D s y f, Bool.and_self]
/-- **4. One step, then all.** If the law ever performs anything, anywhere, it performs exactly the positive
comparisons, in every company of every size. -/
theorem every_positive (q : Q Bool) {J : Type} (E : J → J → Bool) (se : ∀ i, E i i = false) (ye : ∀ i j, E i j = E j i)
    (g : Bool → J) (step : eval E g q = true) (I : Type) (D : I → I → Bool) (s : ∀ i, D i i = false) (y : ∀ i j, D i j = D j i)
    (at_ : Bool → I) : eval D at_ q = D (at_ false) (at_ true) := by
  rcases only_two_laws q with z | o
  · rw [z J E se ye g] at step; cases step
  · exact o I D s y at_

#print axioms company_unseen
#print axioms cannot_count
#print axioms only_two_laws
#print axioms every_positive
end LawReads
