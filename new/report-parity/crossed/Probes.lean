import Return

/-! One fixed starting edge, one outside site, and no survival premise. -/
namespace Probes
open Future Net TraceNet Endpoint ReturnTest
set_option autoImplicit false

variable {I O : Type} [DecidableEq I] (obs : List (Edge I) → O)
  (e : Edge I) (k : I) (ik : e.i ≠ k) (jk : e.j ≠ k)
  (r : Unordered appendStep obs) (h : Cross appendStep obs)

def Out (e : Edge I) (i : I) := e.i ≠ i ∧ e.j ≠ i

def Tests (ik : e.i ≠ k) :=
  Fix obs e ∧ (∀ l, Out e l → ∀ kl : k ≠ l, Fix obs ⟨k,l,kl⟩) ∧ Back obs ⟨e.i,k,ik⟩

variable (t : Tests obs e k ik)

omit [DecidableEq I] in
include r in
theorem reverse_fix (a : Edge I) (p : Fix obs a) : Fix obs (rev a) := by
  unfold Fix
  rw [names obs r]
  exact p

omit [DecidableEq I] in
include r in
theorem reverse_back (a : Edge I) (p : Back obs a) : Back obs (rev a) := by
  unfold Back
  rw [names obs r,names obs r]
  exact p

include r h t in
theorem far (i j : I) (hi : Out e i) (hj : Out e j) (ij : i ≠ j) :
    Fix obs ⟨i,j,ij⟩ := by
  by_cases ki : k = i
  · subst i
    exact t.2.1 j hj ij
  by_cases kj : k = j
  · subst j
    exact reverse_fix obs r _ (t.2.1 i hi ij.symm)
  have p := transport obs h _ _ (t.2.1 i hi ki) (t.2.1 j hj kj)
  simpa [act,swap,Ne.symm kj,ij.symm] using p

include h t in
theorem hit_left (l : I) (hl : Out e l) : Back obs ⟨e.i,l,hl.1⟩ := by
  by_cases kl : k = l
  · subst l
    exact t.2.2
  have q := carry_back obs h _ _ (t.2.1 l hl kl) t.2.2
  simpa [act,swap,ik,hl.1] using q

include h t in
theorem hit_right (l : I) (hl : Out e l) : Back obs ⟨e.j,l,hl.2⟩ := by
  have p := hit_left obs e k ik h t l hl
  have q := carry_back obs h _ _ t.1 p
  simpa [act,swap,hl.1.symm,hl.2.symm] using q

include r h t in
theorem all_silent (a : Edge I) (m : Match e [a] []) : Fix obs a := by
  obtain ⟨i,j,ij⟩ := a
  have ne := e.ne
  rcases m with ⟨p,q⟩|⟨p,q⟩
  · apply far obs e k ik r h t
    all_goals
      change swap ⟨i,j,ij⟩ e.i = e.i at p
      change swap ⟨i,j,ij⟩ e.j = e.j at q
      unfold Out swap at *
      grind
  · change swap ⟨i,j,ij⟩ e.i = e.j at p
    have cases : ⟨i,j,ij⟩ = (⟨e.i,e.j,e.ne⟩ : Edge I) ∨ ⟨i,j,ij⟩ = rev e := by
      simp only [swap,rev,Edge.mk.injEq] at *
      grind
    rcases cases with u | u
    · rw [u]; exact t.1
    · rw [u]; exact reverse_fix obs r e t.1

include r h t in
theorem apart (i j : I) (ij : i ≠ j) (hj : Out e j) : Back obs ⟨i,j,ij⟩ := by
  by_cases u : e.i = i
  · subst i; exact hit_left obs e k ik h t j hj
  by_cases v : e.j = i
  · subst i; exact hit_right obs e k ik h t j hj
  exact ReturnTest.twice obs _ (far obs e k ik r h t i j ⟨u,v⟩ hj ij)

include r h t in
theorem all_back (a : Edge I) : Back obs a := by
  obtain ⟨i,j,ij⟩ := a
  by_cases p : Out e j
  · exact apart obs e k ik r h t i j ij p
  by_cases q : Out e i
  · exact reverse_back obs r _ (apart obs e k ik r h t j i ij.symm q)
  have cases : ⟨i,j,ij⟩ = (⟨e.i,e.j,e.ne⟩ : Edge I) ∨ ⟨i,j,ij⟩ = rev e := by
    simp only [Out,rev,Edge.mk.injEq] at *
    grind
  rcases cases with u | u
  · rw [u]; exact ReturnTest.twice obs _ t.1
  · rw [u]; exact reverse_back obs r _ (ReturnTest.twice obs _ t.1)

include jk r in
theorem exact_test :
    (Cross appendStep obs ∧ Tests obs e k ik) ↔
       ∀ u w, Match e u w → obs u = obs w := by
  rw [← ReturnTest.criterion obs e r]
  constructor
  · rintro ⟨c,p⟩
    exact ⟨c,all_silent obs e k ik r c p,all_back obs e k ik r c p⟩
  · rintro ⟨c,f,b⟩
    refine ⟨c,f e (own e),?_,b _⟩
    intro l hl kl
    apply f
    left
    exact ⟨show swap ⟨k,l,kl⟩ e.i = e.i by simp [swap,ik,hl.1],
      show swap ⟨k,l,kl⟩ e.j = e.j by simp [swap,jk,hl.2]⟩

#print axioms far
#print axioms hit_left
#print axioms hit_right
#print axioms all_silent
#print axioms all_back
#print axioms exact_test
end Probes
