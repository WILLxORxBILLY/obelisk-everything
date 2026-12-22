import Transvection
namespace Growth
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

def run (B : LinearMap.BilinForm F V) : List V → V → V
  | [], x => x
  | a :: w, x => turn B a (run B w x)

def space (w : List V) := Submodule.span F {a | a ∈ w}

def fresh : List V → Prop
  | [] => True
  | a :: w => a ∉ space w ∧ fresh w

theorem displacement (B : LinearMap.BilinForm F V) (w : List V) (x : V) :
    run B w x + x ∈ space w := by
  induction w with
  | nil => rw [run,double]; exact Submodule.zero_mem _
  | cons a w ih =>
    have sub : space w ≤ space (a :: w) :=
      Submodule.span_mono (by intro y hy; exact List.mem_cons_of_mem _ hy)
    have ha : a ∈ space (a :: w) := Submodule.subset_span (List.mem_cons_self ..)
    rw [run,turn,add_right_comm]
    exact Submodule.add_mem _ (sub ih) (Submodule.smul_mem _ _ ha)

theorem noCancellation {w : List V} (h : fresh w) (x : V) :
    run B w x = x ↔ ∀ a ∈ w, B x a = 0 := by
  induction w with
  | nil => simp [run]
  | cons a w ih =>
    rw [fresh] at h
    rw [run,List.forall_mem_cons]
    constructor
    · intro e
      rcases binary (B (run B w x) a) with hz|ho
      · rw [miss hz] at e
        rw [e] at hz
        exact ⟨hz,(ih h.2).mp e⟩
      rw [hit ho] at e
      have m := displacement B w x
      have k : run B w x + x = a := by
        calc
          _ = run B w x + (run B w x + a) := congrArg (run B w x + ·) e.symm
          _ = a := by rw [← add_assoc,double,zero_add]
      rw [k] at m
      exact (h.1 m).elim
    · rintro ⟨ha,hw⟩
      rw [(ih h.2).mpr hw,miss ha]

theorem fixes {w : List V} {x : V} (h : ∀ a ∈ w, B x a = 0) : run B w x = x := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    rw [List.forall_mem_cons] at h
    rw [run,ih h.2,miss h.1]

theorem necessary [FiniteDimensional F V] (alt : B.IsAlt) (nd : B.Nondegenerate)
    {w undo : List V} (h : fresh w) (restores : ∀ x, run B undo (run B w x) = x) :
    space w ≤ space undo := by
  have inj (s : List V) : Function.Injective (run B s) := by
    induction s with
    | nil => exact Function.injective_id
    | cons a s ih => exact (involutive alt a).injective.comp ih
  apply Submodule.span_le.mpr
  intro a ha
  have mm : a ∈ B.orthogonal (B.orthogonal (space undo)) := by
    intro z hz
    have ff : run B undo z = z := by
      apply fixes
      intro q hq
      rw [Otherness.Return.symm alt z q]
      exact hz q (Submodule.subset_span hq)
    have same := inj undo ((restores z).trans ff.symm)
    exact (noCancellation h z).mp same a ha
  rwa [LinearMap.BilinForm.orthogonal_orthogonal nd alt.isRefl] at mm

def trail (U : V → V) (q : V) : ℕ → List V
  | 0 => []
  | n+1 => (U^[n] q) :: trail U q n

theorem reverseOrder (B : LinearMap.BilinForm F V) (U : V → V) (q x : V) (n : ℕ) :
    run B (trail U q (n+1)) x = turn B (U^[n] q) (run B (trail U q n) x) := rfl

#print axioms displacement
#print axioms noCancellation
#print axioms necessary
end
end Growth
