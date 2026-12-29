import TraceNet

/-! Recording whether a fixed site ever appeared in a swap respects every
crossing. This trace question need not preserve distinguishability. -/
namespace Support
open Future Net TraceNet
set_option autoImplicit false

variable {I : Type} [DecidableEq I] (i : I)

def touched (w : List (Edge I)) := w.any fun a => swap a i != i

theorem right (u w : List (Edge I)) :
    touched i (u ++ w) = (touched i u || touched i w) := List.any_append

theorem respects (u w : List (Edge I)) (h : touched i u = touched i w) :
    Same appendStep (touched i) u w := by
  intro t
  simp only [row,append_run,right,h]

theorem unoriented : Unordered appendStep (touched i) := by
  intro a x
  apply respects
  simp [appendStep,touched,Net.reverse]

theorem pair (a b : Edge I) : touched i [b,a] = touched i [a,act a b] := by
  by_cases e : swap a i = i
  · have p : swap (act a b) i = i ↔ swap b i = i := by
      have h := crossed a b i
      rw [e] at h
      rw [← h]
      exact ⟨fun q => Net.inj a (q.trans e.symm),fun q => by rw [q,e]⟩
    simp [touched,e]
    apply Bool.eq_iff_iff.mpr
    simp only [bne_iff_ne,Ne,p]
  · have yes : (swap a i != i) = true := bne_iff_ne.mpr e
    simp [touched,yes]

theorem invariant : Cross appendStep (touched i) := by
  intro a b x
  apply respects
  unfold appendStep
  rw [List.append_assoc,List.append_assoc]
  exact (right i x [b,a]).trans ((congrArg (touched i x || ·) (pair i a b)).trans
    (right i x [a,act a b]).symm)

def X : Edge (Fin 3) := ⟨1,2,by decide⟩
def Z : Edge (Fin 3) := ⟨0,2,by decide⟩

theorem doubles : (∀ j, run swap [X,X] j = run swap [Z,Z] j) ∧
    touched 1 [X,X] ≠ touched 1 [Z,Z] ∧
    Same appendStep (touched 1) [X,X,X] [Z,Z,X] := by
  exact ⟨fun j => (inv X j).trans (inv Z j).symm,by decide,respects _ _ _ rfl⟩

theorem lost : ¬ Keeps appendStep (touched 1) [X] := by
  intro keep
  have h := keep [X,X] [Z,Z] ⟨[],doubles.2.1⟩
  obtain ⟨t,ne⟩ := h
  exact ne (doubles.2.2 t)

#print axioms respects
#print axioms unoriented
#print axioms pair
#print axioms invariant
#print axioms doubles
#print axioms lost
end Support
