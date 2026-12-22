import ColumnWords

/-!
Local optimality for a single ordered pair of signed records. Cost counts
the two forward lists over the four primitive gates. The reverse lists
in the commutator would double every cost. No global claim is made about
simplifying across adjacent emissions.
-/
namespace Obelisk.Transfer.Cost
open Obelisk.Grouping Obelisk.Grouping.Orbit
open Obelisk.Transfer.Shears Obelisk.Transfer.ColumnWords

def cost (P : Plan) := P.1.length + P.2.length

def result (P : Plan) := K (run P.1) (run P.2)

def target (i j : Atom) := CountFromContrast.count (Bags.record i) (Bags.record j)

theorem valid (i j : Atom) : result (entry i j) = central (target i j) := by
  simpa [result, target, programs, execute, compile, row, join, Words.bag] using
    quadratic [i] [j]

theorem budget (i j : Atom) :
    (target i j = 0 ∧ cost (entry i j) = 0) ∨
    (target i j = 1 ∧ cost (entry i j) = 2) ∨
    (target i j = 2 ∧ cost (entry i j) = 3) := by
  obtain ⟨m,k⟩ := i
  obtain ⟨n,l⟩ := j
  cases m <;> cases n <;> cases k <;> cases l <;> decide

/-- A single step on each side can translate by at most one. -/
theorem singletons (g h : Gate) :
    (result ([g], [h])).c = 0 ∨ (result ([g], [h])).c = 1 ∨
    (result ([g], [h])).c = -1 := by
  cases g <;> cases h <;> decide

private theorem both (P : Plan) (nz : (result P).c ≠ 0) :
    ∃ g h xs ys, P = (g :: xs, h :: ys) := by
  obtain ⟨_ | ⟨g,xs⟩, _ | ⟨h,ys⟩⟩ := P
  · exact (nz rfl).elim
  · exfalso
    apply nz
    simp [result, run, K]
    rfl
  · exfalso
    apply nz
    simp [result, run, K]
    rfl
  · exact ⟨g,h,xs,ys,rfl⟩

theorem optimal (i j : Atom) (P : Plan) (h : result P = central (target i j)) :
    cost (entry i j) ≤ cost P := by
  have out : (result P).c = target i j := congrArg Form.c h
  by_cases silent : target i j = 0
  · have cases' := budget i j
    omega
  obtain ⟨g,k,xs,ys,rfl⟩ := both P (by omega)
  have cases' := budget i j
  have size : cost (g :: xs, k :: ys) = xs.length + ys.length + 2 := by simp [cost]; omega
  by_cases short : xs.length + ys.length = 0
  · have hx : xs = [] := List.length_eq_zero_iff.mp (by omega)
    have hy : ys = [] := List.length_eq_zero_iff.mp (by omega)
    subst xs ys
    have bound := singletons g k
    omega
  · omega

end Obelisk.Transfer.Cost
#print axioms Obelisk.Transfer.Cost.valid
#print axioms Obelisk.Transfer.Cost.budget
#print axioms Obelisk.Transfer.Cost.optimal
