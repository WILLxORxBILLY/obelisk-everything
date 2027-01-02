import Guarded

/- The finite Boolean transfer from the four character reads to the guarded
   receiver. The coherent sector relation and validity of a delivery are inputs. -/
namespace Composition

structure Bits where
  hit : Bool
  live : Bool
  deriving DecidableEq

def embed (a b c d : Bool) : Bits :=
  ⟨a && b, c && d⟩

def phase (s : Bits) : Bool := s.hit && s.live

def paid (s : Bits) : Bool := s.hit ^^ s.live

def turn (s : Bits) : Bits := ⟨s.hit, s.live ^^ s.hit⟩

theorem initial (a b c d : Bool) : phase (embed a b c d) = (a && b && c && d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem guardedPhase (s : Bits) : Guarded.output s.hit (paid s) = phase s := by
  obtain ⟨h, k⟩ := s
  cases h <;> cases k <;> decide

theorem turnHit (s : Bits) : (turn s).hit = s.hit := rfl

theorem turnLive (s : Bits) : (turn s).live = (s.live ^^ s.hit) := rfl

def iterate {α : Type} (f : α → α) : Nat → α → α
  | 0, x => x
  | n + 1, x => f (iterate f n x)

theorem invariantHit (s : Bits) (n : Nat) : (iterate turn n s).hit = s.hit := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih

inductive Class
  | cold
  | hotZero
  | hotOne
  deriving DecidableEq

def classify : Bits → Class
  | ⟨false, _⟩ => .cold
  | ⟨true, false⟩ => .hotZero
  | ⟨true, true⟩ => .hotOne

def classTurn : Class → Class
  | .cold => .cold
  | .hotZero => .hotOne
  | .hotOne => .hotZero

def classPhase : Class → Bool
  | .hotOne => true
  | _ => false

theorem classCommutes (s : Bits) : classify (turn s) = classTurn (classify s) := by
  obtain ⟨h, k⟩ := s
  cases h <;> cases k <;> decide

theorem classReads (s : Bits) : classPhase (classify s) = phase s := by
  obtain ⟨h, k⟩ := s
  cases h <;> cases k <;> decide

theorem classIterate (s : Bits) (n : Nat) :
    classify (iterate turn n s) = iterate classTurn n (classify s) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iterate, classCommutes, ih]

theorem simulate (a b c d : Bool) (n : Nat) :
    let s := iterate turn n (embed a b c d)
    Guarded.output s.hit (paid s) =
      classPhase (iterate classTurn n (classify (embed a b c d))) := by
  dsimp only
  rw [guardedPhase, ← classIterate, classReads]

def traceTwo (s : Bits) : Bool × Bool := (phase s, phase (turn s))

theorem classIffTrace (s t : Bits) : classify s = classify t ↔ traceTwo s = traceTwo t := by
  obtain ⟨h, k⟩ := s
  obtain ⟨j, l⟩ := t
  cases h <;> cases k <;> cases j <;> cases l <;> decide

-- Any receipt with a deterministic decoder for the two-read trace has
-- three distinct attainable values, even when the original input is four bits.
theorem threeNecessary {α : Type} (encode : Bits → α) (read : α → Bool × Bool)
    (correct : ∀ s, read (encode s) = traceTwo s) :
    let c := encode (embed false false false false)
    let z := encode (embed true true false false)
    let o := encode (embed true true true true)
    c ≠ z ∧ c ≠ o ∧ z ≠ o := by
  dsimp only
  constructor
  · intro eq
    have result := congrArg read eq
    rw [correct, correct] at result
    cases result
  constructor
  · intro eq
    have result := congrArg read eq
    rw [correct, correct] at result
    cases result
  · intro eq
    have result := congrArg read eq
    rw [correct, correct] at result
    cases result

/-- Down-closure in the two-element chain. The inputs are failures of
    the two pair tests, with failure of the first at the top. -/
def failureIdeal (s : Bits) : Bool × Bool := ((!s.live || !s.hit), !s.hit)

theorem idealIffClass (s t : Bits) :
    failureIdeal s = failureIdeal t ↔ classify s = classify t := by
  obtain ⟨h, k⟩ := s
  obtain ⟨j, l⟩ := t
  cases h <;> cases k <;> cases j <;> cases l <;> decide

theorem idealIffTrace (s t : Bits) :
    failureIdeal s = failureIdeal t ↔ traceTwo s = traceTwo t :=
  (idealIffClass s t).trans (classIffTrace s t)

theorem idealAtTurn (s : Bits) (n : Nat) :
    failureIdeal (iterate turn n s) =
      (!(classPhase (iterate classTurn n (classify s))), !s.hit) := by
  rw [← classIterate, classReads, ← invariantHit s n]
  generalize iterate turn n s = x
  obtain ⟨h, k⟩ := x
  cases h <;> cases k <;> decide

#print axioms idealIffClass
#print axioms idealIffTrace
#print axioms idealAtTurn

def sector (phaseValue xMinus : Bool) : Bool := phaseValue ^^ xMinus

theorem decode (phaseValue xMinus s : Bool)
    (observed : s = sector phaseValue xMinus) : (s ^^ xMinus) = phaseValue := by
  rw [observed]
  cases phaseValue <;> cases xMinus <;> decide

theorem sectorTwin :
    sector (phase (embed false true true true)) false =
      sector (phase (embed true true true true)) true ∧
    phase (embed false true true true) ≠ phase (embed true true true true) := by
  decide

def offer (owner slot before after : Nat) (s : Bits) : Guarded.Offer :=
  ⟨owner, slot, before, s.hit, if s.hit then some (paid s) else none, after,
    Guarded.output s.hit (paid s)⟩

theorem delivered (a b c d prepared observed : Bool) (n owner slot before after : Nat)
    (r : Guarded.Current) (actual : Guarded.Offer)
    (accepted : Guarded.valid r actual)
    (expected : Guarded.valid r (offer owner slot before after (iterate turn n (embed a b c d))))
    (observedSector : observed = sector (phase (iterate turn n (embed a b c d))) prepared) :
    let answer := classPhase (iterate classTurn n (classify (embed a b c d)))
    actual.value = answer ∧ (observed ^^ prepared) = answer ∧
      ¬ Guarded.valid (Guarded.consume r) actual := by
  have eq := Guarded.unique r actual _ accepted expected
  refine ⟨?_, ?_, Guarded.singleUse r actual⟩
  · rw [eq]
    exact simulate a b c d n
  · rw [decode _ _ _ observedSector, ← classIterate, classReads]

/-- Reduce an integral shear after composing the rational frame loops. -/
def reduce (u v : Nat) : Bits := ⟨decide (u % 2 = 1), decide (v % 2 = 1)⟩

theorem lowerShear (u v : Nat) : reduce u (u + v) = turn (reduce u v) := by
  have parity (x : Nat) : x % 2 = 0 ∨ x % 2 = 1 := by omega
  unfold reduce turn
  rw [Nat.add_mod]
  rcases parity u with h|h <;> rcases parity v with g|g <;> rw [h,g] <;> decide

theorem shearIterate (u v n : Nat) :
    reduce u (n*u + v) = iterate turn n (reduce u v) := by
  induction n with
  | zero => rw [Nat.zero_mul, Nat.zero_add]; rfl
  | succ n ih =>
    rw [Nat.succ_mul, Nat.add_comm (n*u) u, Nat.add_assoc, lowerShear, ih]
    rfl

#print axioms lowerShear
#print axioms shearIterate

#print axioms initial
#print axioms guardedPhase
#print axioms turnHit
#print axioms turnLive
#print axioms invariantHit
#print axioms classCommutes
#print axioms classReads
#print axioms simulate
#print axioms classIffTrace
#print axioms threeNecessary
#print axioms decode
#print axioms sectorTwin
#print axioms delivered
end Composition
