import FaceEquivalence

/-! Use the original two-bit bond without changing its transfer law.
Each letter is any fixed string of the existing M and S components.
The sole comparison is existential closure versus coincident feet.
A matching port cannot see the whole noncommutative D table here. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
open Auxiliary
variable {s' : Send}

abbrev Wiring := Key → Memory.Word
def expand (d : Wiring) : Path → Memory.Word
  | [] => []
  | i::w => d i ++ expand d w
def labels (d : Wiring) : Send := fun i => Memory.code (d i)
def SameSeam (P : Chart) (d : Wiring) :=
  ∀ w, EqualFeet P w ↔ Shut (expand d w)

variable {d : Wiring}

theorem compiled (d : Wiring) (w : Path) :
    Memory.code (expand d w) = away false (labels d) w := by
  induction w with
  | nil => rfl
  | cons i w h => rw [expand,Memory.concat,h,away]; rfl

theorem relation (h : SameSeam P d) (w : Path) :
    Diagonal P w ↔ yes (away false (labels d) w) = true := by
  rw [← together,h,Memory.closure,compiled]

theorem seam_cut (h : SameSeam P d) : Cut P := by
  intro u v
  rw [relation h,relation h,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2]
  exact (by decide +kernel : ∀ a b, yes (D a b) = true → yes (D b a) = true) _ _

theorem abelian (reg : m.Regular) (J : Join m x A P c e) (h : SameSeam P d) :
    ¬ Active false (labels d) := by
  intro act
  have single : Single (Joint.paired false (labels d)) := by
    rintro _ _ _ ⟨u,rfl,rfl⟩ ⟨v,l,rfl⟩
    apply distinguish
    intro a
    obtain ⟨w,rfl⟩ := onto8 act a
    have eq : home (u++w) = home (v++w) := by
      rw [(Joint.append false (labels d) _ _).1,(Joint.append false (labels d) _ _).1,l]
    have z := J.state _ _ ((Joint.same m (m.regular_iff.mpr reg) x _ _).mpr eq)
    have k : Diagonal P (u++w) ↔ Diagonal P (v++w) := by unfold Diagonal left right; rw [z]
    rw [relation h,relation h,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2] at k
    exact k
  obtain ⟨_,o,_⟩ := Joint.graph (system act) single
  exact Bool.false_ne_true (Joint.forced o).2.2

theorem seam_selection (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (l : Feet P ∨ Levels P 3) (h : SameSeam P d) :
    Excludes m ∧ Table A H ∧ Matches F twist ∧ Changes F z₀ a₀ ∧ ¬ Active false (labels d) := by
  obtain ⟨_,tab⟩ := available F hf z₀ hz a a₀ l₀ ha
  obtain ⟨g,w⟩ := (options_iff F hf z₀ hz a a₀ l₀ ha r).mp
    (by_cut r J tab p (seam_cut h) l)
  obtain ⟨_,z,k⟩ := (end_iff F hf z₀ hz a a₀ l₀).2 A ha
  exact ⟨(excludes_iff r).mpr g,z.mpr w,w,k.mp (z.mpr w),abelian g J h⟩

theorem no_full_port (h : ¬Active false (labels d)) (i j : Key)
    (a : d i = [false]) (b : d j = [true]) : False := by
  apply h
  refine ⟨[i],[j],?_⟩
  simp only [List.cons_append,List.nil_append,away,labels,a,b]
  decide

#print axioms compiled
#print axioms relation
#print axioms seam_cut
#print axioms abelian
#print axioms seam_selection
#print axioms no_full_port
end TwistStudy.Memory.React.Formation.Handoff.Meridian
