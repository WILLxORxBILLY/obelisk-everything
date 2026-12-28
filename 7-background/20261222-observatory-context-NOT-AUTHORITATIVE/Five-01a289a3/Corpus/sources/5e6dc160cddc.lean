import AxisWords

/-! Three central controls force an odd number of uses of each input. The result holds for arbitrary fixed factors, including ones that name a preferred direction. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j : Key} {b : Bool}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

def signal (k : Bool) (a : Experiment) (g : G) :=
  runE (project k g) (project (!k) g) a

def Detects (P : Chart) (k : Bool) (a : Experiment) :=
  ∀ w, EqualFeet P w ↔ signal k a (home w) = 0

def ControlsAt (k : Bool) (a : Experiment) :=
  signal k a 0 = 0 ∧ signal k a z = 0 ∧ signal k a tt ≠ 0

theorem needed_inputs (k : Bool) (a : Experiment) (h : ControlsAt k a) :
    runE 0 0 a = 0 ∧ response true false a = true ∧ response false true a = true := by
  have endpoints : ∀ k, project k 0 = 0 ∧ project k z = vary true 0 ∧
      project k tt = vary k 0 := by decide
  obtain ⟨l,m,n⟩ := h
  rw [signal,(endpoints _).1,(endpoints _).1] at l
  rw [signal,(endpoints _).2.1,(endpoints _).2.1,vary_word,l,response_add] at m
  rw [signal,(endpoints _).2.2,(endpoints _).2.2,vary_word,l] at n
  have aux : ∀ p q : Bool, vary (p ^^ q) 0 = 0 →
      (vary p 0 ≠ 0 ∨ vary q 0 ≠ 0) → p = true ∧ q = true := by decide
  refine ⟨l,aux _ _ m ?_⟩
  cases k
  · exact .inr n
  · exact .inl n

theorem signal_class {a : Experiment} (h : ControlsAt k a) (g : G) :
    Two.vis (signal k a g) = 0 := by
  obtain ⟨r,l,y⟩ := needed_inputs k a h
  rw [signal,compare_vis,l,y,r]
  exact (by decide +kernel : ∀ k g, Circuit.xor (Two.vis 0)
    (Circuit.xor (Two.vis (project k g)) (Two.vis (project (!k) g))) = 0) _ _

theorem shifts {a : Experiment} (h : ControlsAt k a) (g : G) :
    signal k a (gmul tt g) = Joint.flip true (signal k a g) ∧
      signal k a (gmul z g) = signal k a g := by
  obtain ⟨_,l,y⟩ := needed_inputs k a h
  have p : ∀ k g, project k (gmul tt g) = vary k (project k g) ∧
      project k (gmul z g) = vary true (project k g) := by decide +kernel
  constructor
  · rw [signal,(p _ _).1,(p _ _).1,vary_word]
    cases k
    · rw [show response false (!false) a = true from y]; rfl
    · rw [show response true (!true) a = true from l]; rfl
  · rw [signal,(p _ _).2,(p _ _).2,vary_word,response_add,l,y]; rfl

theorem centre_toggle {a : Experiment} (h : ControlsAt k a) (g : G) :
    signal k a (gmul tt g) = 0 ↔ signal k a g ≠ 0 := by
  rw [(shifts h g).1]
  exact (by decide : ∀ x, Two.vis x = 0 → (Joint.flip true x = 0 ↔ x ≠ 0)) _
    (signal_class h g)

theorem paired_letters {a : Experiment} (h : ControlsAt k a) (j : Key) :
    signal k a (home [j+1,j+2]) = 0 ↔ signal k a (home [j]) ≠ 0 := by
  have g : ∀ j : Key, home [j+1,j+2] = gmul tt (home [j]) := by decide +kernel
  rw [g,centre_toggle h]

#print axioms needed_inputs
#print axioms signal_class
#print axioms shifts
#print axioms centre_toggle
#print axioms paired_letters
end TwistStudy.Memory.React.Formation.Handoff.Meridian
