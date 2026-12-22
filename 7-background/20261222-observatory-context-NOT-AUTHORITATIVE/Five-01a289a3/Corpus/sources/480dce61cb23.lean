import FaceAssignments

/-! Sharp maximum test lengths, up to equality of port classes.
On a graph even one-way recovery fixes the polarity of the test. -/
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
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
variable {k : Bool} {i : Fin 4}

theorem polarity (g : Shape P i) (d : Wiring) : ReadsPort P d ↔ SameSeam P d := by
  constructor
  · intro r
    have a := (together _ _).mpr (graph_idle g)
    have b : Shut (expand d []) := ⟨(false,false),rfl⟩
    have n : ¬ EqualFeet P (spell tt) := by
      rw [together,g,reach]; exact (by unfold Graph; decide : ∀ i, ¬Graph i tt) i
    have k : ¬ Shut (expand d (spell tt)) :=
      fun h => n (Eq.mp (criterion.mp r _ _ (propext (iff_of_true b h))) a)
    intro w
    refine ⟨fun p => Classical.byContradiction (fun t => n ?_),fun h => ?_⟩
    · exact Eq.mp (criterion.mp r _ _ (propext (iff_of_false t k))) p
    · exact Eq.mp (criterion.mp r _ _ (propext (iff_of_true b h))) a
  · intro h
    exact criterion.mpr fun u v l =>
      (propext (h u)).trans (l.trans (propext (h v)).symm)

theorem attainable (i : Fin 4) (f : E) (h : f = 2 ∨ f = 4 ∨ f = 6) (g : Shape P i) :
    ∃ d, labels d = assign i f ∧ ReadsPort P d := by
  let d : Wiring := fun j => word (assign i f j)
  have e : labels d = assign i f := funext (fun j => words _)
  exact ⟨d,e,(polarity g d).mpr ((classified g d).1.mpr ⟨_,h,e⟩)⟩

theorem distinct_choices (i : Fin 4) (a b : E) (e : assign i a = assign i b) : a = b := by
  obtain ⟨j,h⟩ := test_key i
  simpa only [assign,h,Bool.false_eq_true,ite_false] using congrFun e j

def mimic (i : Fin 4) : Wiring := fun j =>
  word (if i = 0 then 1 else if accepts i (mark j) then 5 else 4)

theorem too_short (i : Fin 4) : portMatches i (mimic i) (limit i - 1) := by
  intro w h
  have b : w.length ≤ 3 := Nat.le_trans h (by unfold limit; split <;> decide)
  match w with
  | [] => revert i; decide
  | [a] => revert i a; decide +kernel
  | [a,b] => revert h; revert i a b; decide +kernel
  | [a,b,c] => revert h; revert i a b c; decide +kernel
  | _::_::_::_::_ => simp at b

theorem length_sharp (g : Shape P i) :
    (∀ d, ReadsPort P d ↔ portMatches i d (limit i)) ∧
    portMatches i (mimic i) (limit i - 1) ∧ ¬ReadsPort P (mimic i) := by
  refine ⟨fun d => (polarity g d).trans (classified g d).2,too_short i,fun r => ?_⟩
  obtain ⟨a,h,e⟩ := (classified g (mimic i)).1.mp ((polarity g _).mp r)
  exact (by decide +kernel : ∀ i a, (a = 2 ∨ a = 4 ∨ a = 6) →
    labels (mimic i) 0 = assign i a 0 → labels (mimic i) 1 = assign i a 1 → False)
    i a h (congrFun e 0) (congrFun e 1)

#print axioms polarity
#print axioms attainable
#print axioms distinct_choices
#print axioms too_short
#print axioms length_sharp
end TwistStudy.Memory.React.Formation.Handoff.Meridian
