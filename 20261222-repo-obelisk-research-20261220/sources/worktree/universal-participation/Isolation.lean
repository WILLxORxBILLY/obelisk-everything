import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.Tauto
import Mathlib.Tactic.Push

namespace Charge
variable {R : Type} (B : R → R → Bool)

def identifies (P : Set R) (x : R) :=
  ∀ y, (∀ t ∈ P, B x t = B y t) → ∀ t, B x t = B y t

def uniform := ∀ P x, identifies B P x → ∀ y, identifies B P y

def affine := ∀ x y z, ∃ w, ∀ t, B w t = (B x t ^^ B y t ^^ B z t)

def represents (x y w : R) := ∀ t, B w t = (B x t ^^ B y t)
def closed := ∀ x y, ∃ w, represents B x y w
def silent (x : R) := ∀ t, B x t = false
def opposite (x y : R) := ∀ t, B x t ≠ B y t

theorem sufficient (h : affine B) : uniform B := by
  intro P x hx y z e
  obtain ⟨w,f⟩ := h y z x
  have p : ∀ t ∈ P, B x t = B w t := by
    intro t ht
    rw [f,e t ht]
    simp
  intro t
  have k := hx w p t
  rw [f] at k
  revert k
  cases B y t <;> cases B z t <;> cases B x t <;> decide

theorem full_affine (h : closed B) : affine B := by
  intro x y z
  obtain ⟨u,hu⟩ := h x y
  obtain ⟨w,hw⟩ := h u z
  exact ⟨w,fun t => by rw [hw t,hu t]⟩

theorem one_suffices (h : affine B) {x y w : R} (e : represents B x y w) :
    closed B := by
  obtain ⟨o,ho⟩ := h x y w
  have zero : silent B o := by
    intro t
    rw [ho,e t]
    simp
  intro a b
  obtain ⟨u,hu⟩ := h a b o
  exact ⟨u,fun t => by rw [hu,zero t]; simp⟩

variable [Fintype R]
def delta (x y : R) : Finset R := Finset.univ.filter (fun t => B x t ≠ B y t)
@[simp] theorem mem {x y t : R} : t ∈ delta B x y ↔ B x t ≠ B y t := by
  simp [delta]

/-- A difference can be transported to any base row without leaving
the set of actual rows. This induction never assumes a binary sum. -/
theorem transport (h : uniform B) : affine B := by
  classical
  suffices ∀ s : Finset R, ∀ x y z, delta B x y = s →
      ∃ w, ∀ t, B w t = (B x t ^^ B y t ^^ B z t) from
    fun x y z => this _ x y z rfl
  intro s
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    intro x y z e
    subst s
    by_cases eq : ∀ t, B x t = B y t
    · exact ⟨z,fun t => by rw [eq t]; simp⟩
    let P := {t | B x t = B y t}
    have fail : ¬ identifies B P z :=
      fun hz => eq (h P z hz x y (fun _ ht => ht))
    unfold identifies at fail
    push Not at fail
    obtain ⟨w,hw,t,ht⟩ := fail
    have sub : delta B z w ⊆ delta B x y := by
      intro i hi
      exact (mem B).mpr (fun p => (mem B).mp hi (hw i p))
    by_cases rev : delta B x y ⊆ delta B z w
    · refine ⟨w,fun i => ?_⟩
      have a := (mem B (x:=x) (y:=y) (t:=i)).mpr
      have both : B x i ≠ B y i ↔ B z i ≠ B w i :=
        ⟨fun p => (mem B).mp (rev (a p)), fun p => (mem B).mp (sub ((mem B).mpr p))⟩
      revert both
      cases B x i <;> cases B y i <;> cases B z i <;> cases B w i <;> decide
    obtain ⟨u,hu⟩ := ih _ ⟨sub,rev⟩ z w x rfl
    have smaller : delta B u y ⊂ delta B x y := by
      constructor
      · intro i hi
        rw [mem] at hi ⊢
        intro p
        rw [hu,hw i p,p] at hi
        simp at hi
      · intro back
        have b := (mem B).mp (back (sub ((mem B).mpr ht)))
        rw [hu] at b
        have ne := (mem B).mp (sub ((mem B).mpr ht))
        revert b ne ht
        cases B x t <;> cases B y t <;> cases B z t <;> cases B w t <;> decide
    obtain ⟨r,hr⟩ := ih _ smaller u y w rfl
    refine ⟨r,fun i => ?_⟩
    rw [hr,hu]
    cases B x i <;> cases B y i <;> cases B z i <;> cases B w i <;> decide

end Charge
#print axioms Charge.transport
#print axioms Charge.sufficient
#print axioms Charge.one_suffices
