import Joint

/- Already supplied bins, projected to the vector of jointly testable responses.
   No assumption that an arbitrary interface can enact every projection. -/
namespace Blueprint.JointProbes
open Blueprint.Dec21

variable {K V : Type} [DecidableEq V]

def joint (p : K → V) (t : Table K) (v : V) : Total :=
  readout t (fun j => decide (p j = v))

theorem projected_bin (p : K → V) (t : Table K) (v : V) :
    bin (project t p) v = joint p t v :=
  score_project t p (select (fun x => decide (x = v)))

theorem observable (p : K → V) (t u : Table K) :
    (∀ v, joint p t v = joint p u v) ↔ Same (project t p) (project u p) := by
  rw [same_iff_bins]
  simp only [projected_bin]

theorem future (p : K → V) (t u : Table K)
    (h : ∀ v, joint p t v = joint p u v) (plan : List (Step V)) :
    Same (run (project t p) plan) (run (project u p) plan) :=
  substitute ((observable p t u).mp h) plan

variable [DecidableEq K]

/-- Recoverability over all tables. The reverse direction uses just unit records. -/
theorem separates (p : K → V) :
    (∀ t u : Table K, (∀ v, joint p t v = joint p u v) → Same t u) ↔
    (∀ x y, p x = p y → x = y) := by
  constructor
  · intro h x y e
    have h' := h [(x,Total.unit)] [(y,Total.unit)] (by
      intro v
      simp [joint, readout, score, select, e])
    by_cases xy : x = y
    · exact xy
    · have bad := h' (select fun j => decide (j = y))
      simp [score, select, xy, Total.zero, Total.unit, Total.mul, Total.add] at bad
  · intro inj t u h
    apply (same_iff_bins t u).mpr
    intro x
    have test : (fun j => decide (p j = p x)) = (fun j => decide (j = x)) := by
      funext j
      have e : p j = p x ↔ j = x := ⟨inj j x, congrArg p⟩
      simp only [e]
    have eq := h (p x)
    unfold joint at eq
    rw [test] at eq
    exact eq

/- A reachable four-length witness for the gap between separate and joint probes.
   A five-site word accommodates all three origins without truncation. -/
abbrev Key := Node 4 5
def mask (origin : Fin 3) (j : Fin 4) : BitVec 5 :=
  prefixMask 5 ⟨origin.val, by omega⟩ ⟨origin.val + j.val, by omega⟩
def parity (j : Fin 4) := mask 0 j ^^^ mask 1 j ^^^ mask 2 j
def initial : Table Key := record [⟨(0,0), [], 1⟩]
def fresh : Step Key := emit fun _ =>
  ([0,1,2,3] : List (Fin 4)).map fun j => ⟨j, parity j, j.val, 1⟩
def again (w : Fin 4 → BitVec 5) : Step Key :=
  emit fun j => [⟨j, w j, j.val, 1⟩]
def test (b : Bool) : Key → Bool := agrees [(2,b)]
def pinned (odd : Bool) : Table Key :=
  run initial [fresh, requireAt (test odd), again parity]
def a := again fun j => mask 0 j ^^^ mask 2 j
def b := again (mask 1)
def conditioned (odd : Bool) :=
  run (pinned odd) [a, requireAt (test true), a, b]

theorem checkpoints (odd : Bool) :
    readout (pinned odd) (fun k => k.2 == 0) = ⟨2,2⟩ ∧
    readout (pinned odd) (fun _ => true) = ⟨2,2⟩ := by
  cases odd <;> decide +kernel

theorem separate (odd bit : Bool) :
    readout (advance (pinned odd) a) (test bit) = ⟨1,1⟩ ∧
    readout (advance (pinned odd) b) (test bit) = ⟨1,1⟩ := by
  cases odd <;> cases bit <;> decide +kernel

theorem opposite (odd : Bool) :
    readout (conditioned odd) (test (!odd)) = ⟨1,1⟩ ∧
    readout (conditioned odd) (test odd) = ⟨0,0⟩ ∧
    force (conditioned odd) (fun _ => true) (test true) = .forced (!odd) := by
  cases odd <;> decide +kernel

#print axioms projected_bin
#print axioms observable
#print axioms future
#print axioms separates
#print axioms checkpoints
#print axioms separate
#print axioms opposite
end Blueprint.JointProbes
