import Repair
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.EquivFin
namespace Directions
namespace Positive
set_option maxHeartbeats 3000000

abbrev V8 := Fin 8
abbrev C7 := Fin 7

theorem blocker (col : V8 → V8 → C7) (extra : Fin 4 → C7)
    (sym : ∀ i j, col i j = col j i)
    (proper : ∀ i j k, i ≠ j → i ≠ k → col i j = col i k → j = k)
    (allDiff : Function.Injective extra)
    (positive : ∀ a i j, cross i a ≠ cross j a → col i j ≠ extra a) : False := by
  apply impossible_four col extra sym allDiff
  intro a
  have find (i : V8) : ∃ j, i ≠ j ∧ col i j = extra a := by
    let row := fun j => if i = j then none else some (col i j)
    have inj : Function.Injective row := by
      intro j k h
      by_cases b : i = j
      · subst j
        by_cases c : i = k
        · exact c
        · simp [row,c] at h
      by_cases c : i = k
      · subst k; simp [row,b] at h
      exact proper i j k b c (by simpa [row,b,c] using h)
    have onto := ((Fintype.bijective_iff_injective_and_card row).mpr
      ⟨inj,by simp [V8,C7]⟩).2
    obtain ⟨j,e⟩ := onto (some (extra a))
    by_cases d : i = j
    · simp [row,d] at e
    · exact ⟨j,d,by simpa [row,d] using e⟩
  choose p hp using find
  refine ⟨p,?_,fun i => (hp i).1,fun i => (hp i).2,?_⟩
  · intro i j e
    have ci := (hp i).2
    have hi := (hp i).1
    rw [e] at ci hi
    exact proper (p j) i j hi.symm (hp j).1.symm (by rw [sym (p j) i,sym (p j) j,ci,(hp j).2])
  · intro i
    exact Classical.byContradiction fun d => positive a i (p i) (Ne.symm d) (hp i).2

abbrev Six := Bool × Fin 3
def pairGraph (x y : Six) := x.1 = y.1 ∧ x.2 ≠ y.2
def weights (x : Six) (i : Bool) : Int := if x.1 = i then 1 else 0
def centered (x : Six) (i : Six) : Int :=
  if x.1 = i.1 then (if x.2 = i.2 then 2 else -1) else 0

def twoTriangles : Certificate Six Bool Six where
  adj := pairGraph
  sym := fun h => ⟨h.1.symm,h.2.symm⟩
  loop := fun _ h => h.2 rfl
  g := weights
  p := centered
  diag := 6
  edge := -3
  far := 0
  gap := by decide
  norm := by decide +kernel
  hit := by unfold pairGraph; decide +kernel
  miss := by unfold pairGraph; decide +kernel
  weight := by unfold pairGraph; decide +kernel
  sparse := by unfold pairGraph; decide +kernel
  tight := by decide +kernel


theorem diff_part (x y : Six) : silent twoTriangles x y ↔ x.1 ≠ y.1 := by
  change (x ≠ y ∧ ¬(x.1 = y.1 ∧ x.2 ≠ y.2)) ↔ x.1 ≠ y.1
  constructor
  · rintro ⟨u,v⟩ e
    exact v ⟨e,fun a => u (Prod.ext e a)⟩
  · exact fun h => ⟨fun e => h (congrArg Prod.fst e),fun t => h t.1⟩

theorem two_paths : localPaths twoTriangles ∧ globalPaths twoTriangles := by
  constructor
  · intro y x z u v
    have a := (diff_part y x).mp u
    have b := (diff_part y z).mp v
    have c : x.1 = z.1 :=
      (by decide : ∀ i j k : Bool, i ≠ j → i ≠ k → j = k) _ _ _ a b
    by_cases h : x.2 = z.2
    · exact .inl (Prod.ext c h)
    · exact .inr (.inl ⟨c,h⟩)
  · intro x y
    by_cases h : x.1 = y.1
    · right;right
      exact ⟨(!x.1,0),(diff_part _ _).mpr (by simp),(diff_part _ _).mpr (by simp [h])⟩
    · exact .inr (.inl ((diff_part _ _).mpr h))

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms blocker
#print axioms diff_part
#print axioms two_paths
end Positive
end Directions
