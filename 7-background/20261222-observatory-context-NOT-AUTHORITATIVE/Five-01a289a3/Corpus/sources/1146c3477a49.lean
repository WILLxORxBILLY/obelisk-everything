import LiveRouting

/-! The two command names are arbitrary. Recover their field roles and
output routing from unmarked two-output terms, then measure the result
of repeating one command twice by the original binary product. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
open Privilege
variable {m : Return.Machine} {x y : Point} {s i j k : Label} {b d : Bool}

abbrev Devices := Bool → Term × Term
def inputs (i : Label) (c : Bool) := (symbol (pair i c).1,symbol (pair i c).2)
def applyTo (t : Term × Term) (p : Field × Field) :=
  (run p.1 p.2 0 t.1,run p.1 p.2 0 t.2)
def readPair (p : Field × Field) := mix p.1 p.2

def Tests (f : Devices) :=
  (∀ d, Rich (output (f d).1) (output (f d).2) ∧
    (Sensitive (output (f d).1) ∨ Sensitive (output (f d).2))) ∧
  ∃ i c, readPair (applyTo (f false) (inputs i c)) ≠ readPair (applyTo (f true) (inputs i c))

def Wired (f : Devices) (offset : Bool) (w : Routing) :=
  ∀ d i c, applyTo (f (d ^^ offset)) (inputs i c) = inputs (answer i c d) (flipBit w c d)

theorem decoded (i : Label) (c : Bool) : readPair (inputs i c) = symbol i := (pair_law i c).1

theorem wire_one (t : Term × Term) (h : Productive t.1 t.2) :
    ∃ d sw : Bool, ∀ i c, applyTo t (inputs i c) =
      inputs (answer i c d) (if sw then c else !c) := by
  obtain ⟨d,sw,q⟩ := (wiring _ _).mp h
  refine ⟨d,sw,fun i c => ?_⟩
  change outputs _ _ i c = _
  rw [q]
  unfold inputs
  rw [show pair (answer i c d) (if sw then c else !c) =
    (if sw then (write i c d).swap else write i c d) from routed_pair i c d (fun _ => sw)]
  cases sw <;> rfl

theorem recover_wiring (f : Devices) (h : Tests f) : ∃ o w, Wired f o w := by
  obtain ⟨a,l,p⟩ := wire_one (f false) ((minimal _ _).mpr (h.1 false))
  obtain ⟨z,r,q⟩ := wire_one (f true) ((minimal _ _).mpr (h.1 true))
  obtain ⟨i,c,ne⟩ := h.2
  rw [p,q,decoded,decoded] at ne
  have e : z = !a := by
    cases z <;> cases a <;> first | rfl | exact False.elim (ne rfl)
  subst z
  refine ⟨a,fun d => if d ^^ a then r else l,?_⟩
  intro d j b
  cases a <;> cases d <;> first | exact p j b | exact q j b

def Twice (t : Term × Term) (i : Label) (c : Bool) :=
  readPair (applyTo t (applyTo t (inputs i c))) = readPair (inputs i c)

theorem two_uses {f : Devices} {o : Bool} {w : Routing} (p : Wired f o w)
    (d : Bool) (i : Label) (c : Bool) : Twice (f (d ^^ o)) i c ↔ w d = false := by
  unfold Twice
  rw [p,p,decoded,decoded]
  exact (Iff.intro (symbol_inj _ _) (congrArg symbol)).trans (local_test _ _ _ _)

-- Construct every routing directly with just products and the two wires.
def build (w : Routing) : Devices := fun d =>
  let t : Term × Term := if d then (.first,productTerm) else (productTerm,.second)
  if w d then t.swap else t

theorem built (w : Routing) : Wired (build w) false w := by
  intro d i c
  unfold build inputs
  rw [Bool.xor_false,routed_pair]
  generalize w d = e
  revert d i c e; decide +kernel

theorem tested (w : Routing) : Tests (build w) := by
  constructor
  · intro d
    rw [← minimal,productive_class]
    unfold build
    generalize w d = e
    revert d e; decide +kernel
  · refine ⟨0,false,?_⟩
    have p := built w
    change readPair (applyTo (build w (false ^^ false)) _) ≠
      readPair (applyTo (build w (true ^^ false)) _)
    rw [p,p,decoded,decoded]; decide

#print axioms decoded
#print axioms wire_one
#print axioms recover_wiring
#print axioms two_uses
#print axioms built
#print axioms tested
end TwistStudy.Memory.React.Formation.Handoff
