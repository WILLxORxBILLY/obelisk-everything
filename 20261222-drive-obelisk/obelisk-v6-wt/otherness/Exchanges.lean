import ObeliskV6.Bridges.DistinctionGroup

/-!
# Two kinds of exchange on the four names

Use exactly the imported labelling: is = 10, isNot = 01, both = 11, neither = 00.
The partition asks whether the two coordinates agree. A flip of a single
coordinate carries each whole fiber to the other. Each named exchange instead
interchanges the two points in just one fiber. Their generated groups agree
only on the identity and reversal of both coordinates.

For the count of symmetries the partition is unlabelled: the defining condition
only compares whether two arguments belong to the same fiber. The labels give
coordinates for the proof, without requiring a symmetry to preserve either
fiber individually. These are permutations of names, with no lifted signs.
-/

namespace Otherness.Exchanges
open ObeliskV6.Bridges.DistinctionGroup (Name toG onIs onBoth)

def same (x : Name) : Bool := (toG x).1 == (toG x).2

def readName : Bool × Bool → Name
  | (true, false) => .is
  | (false, true) => .isNot
  | (true, true) => .both
  | (false, false) => .neither

def flip (l r : Bool) (x : Name) : Name :=
  readName (xor l (toG x).1, xor r (toG x).2)

def named (a b : Bool) (x : Name) : Name :=
  let y := if a then onIs x else x
  if b then onBoth y else y

theorem fibers (x : Name) :
    (same x = true ↔ x = .both ∨ x = .neither) ∧
    (same x = false ↔ x = .is ∨ x = .isNot) := by
  cases x <;> decide

theorem exchanges (x : Name) :
    same (onIs x) = same x ∧ same (onBoth x) = same x ∧
    same (flip true false x) = (!same x) ∧
    same (flip false true x) = (!same x) ∧
    onIs (onBoth x) = onBoth (onIs x) ∧
    onBoth (onIs x) = flip true true x := by
  cases x <;> decide

theorem composition (a b c d : Bool) (x : Name) :
    named a b (named c d x) = named (xor a c) (xor b d) x ∧
    flip a b (flip c d x) = flip (xor a c) (xor b d) x := by
  cases x <;> decide +revert

theorem identity (x : Name) :
    flip false false x = x ∧ named false false x = x ∧
    named true false x = onIs x ∧ named false true x = onBoth x := by
  cases x <;> decide

/-- Equality of actions is stated pointwise throughout. The intersection
    consists exactly of doing nothing and reversing both. -/
theorem intersection (l r a b : Bool) :
    (∀ x, flip l r x = named a b x) ↔ l = r ∧ l = a ∧ l = b := by
  constructor
  · intro h
    have aux : flip l r .is = named a b .is →
        flip l r .neither = named a b .neither → l = r ∧ l = a ∧ l = b := by
      clear h
      decide +revert
    exact aux (h .is) (h .neither)
  · rintro ⟨rfl, rfl, rfl⟩
    intro x
    cases x <;> decide +revert

theorem distinct (a b c d : Bool) :
    ((∀ x, flip a b x = flip c d x) → a = c ∧ b = d) ∧
    ((∀ x, named a b x = named c d x) → a = c ∧ b = d) := by
  have aux : (flip a b .is = flip c d .is → a = c ∧ b = d) ∧
      (named a b .is = named c d .is →
       named a b .neither = named c d .neither → a = c ∧ b = d) := by
    decide +revert
  exact ⟨fun h => aux.1 (h .is),
    fun h => aux.2 (h .is) (h .neither)⟩

def Symmetry (f : Name → Name) : Prop :=
  Function.Injective f ∧ ∀ x y, same (f x) = same (f y) ↔ same x = same y

def code (f : Name → Name) : Bool × Bool × Bool :=
  (same (f .is), (toG (f .is)).2, (toG (f .neither)).2)

def decode (u : Bool × Bool × Bool) (x : Name) : Name :=
  flip u.1 false (named u.2.1 u.2.2 x)

theorem code_decode (s a b : Bool) : code (decode (s,a,b)) = (s,a,b) := by
  decide +revert

theorem decode_symmetry (s a b : Bool) : Symmetry (decode (s,a,b)) := by
  constructor
  · intro x y
    cases x <;> cases y <;> decide +revert
  · intro x y
    cases x <;> cases y <;> decide +revert

theorem decode_onto (s a b : Bool) : Function.Surjective (decode (s,a,b)) := by
  intro x
  refine ⟨named a b (flip s false x), ?_⟩
  cases x <;> decide +revert

private theorem other (x y : Name) (he : same x = same y) (hn : x ≠ y) :
    y = flip true true x := by
  cases x <;> cases y <;> revert he hn <;> decide

private theorem representatives (x y : Name) (h : same x ≠ same y) :
    let u := (same x, (toG x).2, (toG y).2)
    decode u .is = x ∧ decode u .neither = y := by
  cases x <;> cases y <;> revert h <;> decide

private theorem reversal (u : Bool × Bool × Bool) (x : Name) :
    decode u (flip true true x) = flip true true (decode u x) := by
  obtain ⟨s,a,b⟩ := u
  cases x <;> decide +revert

/-- Together with code_decode and decode_symmetry this gives precisely 2³
    unlabelled partition symmetries. Each is onto by decode_onto. -/
theorem decode_code (f : Name → Name) (h : Symmetry f) (x : Name) :
    decode (code f) x = f x := by
  have reps : decode (code f) .is = f .is ∧ decode (code f) .neither = f .neither :=
    representatives _ _ (fun e => (by decide : same .is ≠ same .neither)
      ((h.2 .is .neither).mp e))
  cases x with
  | is => exact reps.1
  | neither => exact reps.2
  | isNot =>
    change decode (code f) (flip true true .is) = f .isNot
    rw [reversal, reps.1]
    exact (other _ _ ((h.2 .is .isNot).mpr rfl)
      (fun e => (by decide : Name.is ≠ Name.isNot) (h.1 e))).symm
  | both =>
    change decode (code f) (flip true true .neither) = f .both
    rw [reversal, reps.2]
    exact (other _ _ ((h.2 .neither .both).mpr rfl)
      (fun e => (by decide : Name.neither ≠ Name.both) (h.1 e))).symm

/-- Exactly the four symmetries with first bit false preserve each fiber. -/
theorem fixed_fibers (s a b : Bool) :
    (∀ x, same (decode (s,a,b) x) = same x) ↔ s = false := by
  constructor
  · intro h
    have aux : same (decode (s,a,b) .is) = same .is → s = false := by
      clear h
      decide +revert
    exact aux (h .is)
  · rintro rfl x
    cases x <;> decide +revert

/-- No other injective actions preserve both fibers. -/
theorem exactly_named (f : Name → Name) :
    (Function.Injective f ∧ ∀ x, same (f x) = same x) ↔
    ∃ a b, ∀ x, f x = named a b x := by
  constructor
  · rintro ⟨hi, hp⟩
    have hs : Symmetry f := ⟨hi, fun x y => by rw [hp x, hp y]⟩
    have h0 : same (f .is) = false := hp .is
    refine ⟨(toG (f .is)).2, (toG (f .neither)).2, ?_⟩
    intro x
    have e := decode_code f hs x
    unfold code decode at e
    rw [h0] at e
    exact e.symm.trans (identity _).1
  · rintro ⟨a,b,h⟩
    constructor
    · intro x y
      rw [h x, h y]
      cases x <;> cases y <;> clear h f <;> decide +revert
    · intro x
      rw [h x]
      cases x <;> clear h f <;> decide +revert

#print axioms fibers
#print axioms exchanges
#print axioms composition
#print axioms identity
#print axioms intersection
#print axioms distinct
#print axioms code_decode
#print axioms decode_symmetry
#print axioms decode_onto
#print axioms decode_code
#print axioms fixed_fibers
#print axioms exactly_named

end Otherness.Exchanges
