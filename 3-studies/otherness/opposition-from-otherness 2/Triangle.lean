import Std

namespace Triangle

macro "finite_check" : tactic => `(tactic| (
  simp only [Prod.forall]
  decide))

abbrev Raw := Bool × Bool × Bool
abbrev Record := Bool × Bool

def rev (t : Raw) : Raw := (!t.1, !t.2.1, !t.2.2)
def rotate (t : Raw) : Raw := (t.2.1,t.2.2,t.1)
def read (t : Raw) : Record := (t.1 != t.2.1,t.2.1 != t.2.2)
def canon (r : Record) : Raw := (r.1,false,r.2)
def turn (r : Record) : Record := read (rotate (canon r))
def origin : Record := (false,false)
def opp (r : Record) : Record := (!r.1,!r.2)

theorem exact_record : ∀ t u, read t = read u ↔ t = u ∨ t = rev u := by finite_check
theorem onto : ∀ r, read (canon r) = r := by finite_check
theorem raw_commutes : ∀ t, rotate (rev t) = rev (rotate t) := by finite_check
theorem descends : ∀ t, read (rotate t) = turn (read t) := by finite_check
theorem only_fixed : ∀ r, turn r = r ↔ r = origin := by finite_check
theorem third_power : ∀ r, turn (turn (turn r)) = r := by finite_check
theorem broken : ∀ r, turn (opp r) ≠ opp (turn r) := by finite_check

-- Rules out every possible commuting fixed-point-free device, even
-- those not defined by coordinatewise complement.
theorem no_pairing (J : Record → Record)
    (comm : ∀ r, turn (J r) = J (turn r)) : J origin = origin := by
  apply (only_fixed _).mp
  rw [comm, (only_fixed origin).mpr rfl]

-- The only measurement the abstract record must return is its first bit.
theorem sufficient {Y : Type} (encode : Raw → Y) (readOne : Y → Bool)
    (change : Y → Y) (obs : ∀ t, readOne (encode t) = (read t).1)
    (compat : ∀ t, change (encode t) = encode (rotate t))
    (t u : Raw) (same : encode t = encode u) : read t = read u := by
  apply Prod.ext
  · rw [← obs, ← obs, same]
  · change (read (rotate t)).1 = (read (rotate u)).1
    rw [← obs, ← obs, ← compat, ← compat, same]

-- A nonconstant triple selects its equal pair, and the constant
-- one selects the identity. No group operation on records is given.
def swap (p x : Raw) : Raw :=
  if p.1 == p.2.1 && p.2.1 == p.2.2 then x
  else if p.1 == p.2.1 then (x.2.1,x.1,x.2.2)
  else if p.2.1 == p.2.2 then (x.1,x.2.2,x.2.1)
  else (x.2.2,x.2.1,x.1)

def act (p x : Record) := read (swap (canon p) (canon x))
def test (p x : Record) := act p x != x
def join (p x : Record) : Record := (p.1 != x.1,p.2 != x.2)

theorem well_defined : ∀ p x, read (swap p x) = act (read p) (read x) := by finite_check
theorem moved : ∀ p x, test p x = true ↔
    p ≠ origin ∧ x ≠ origin ∧ p ≠ x := by finite_check
theorem flip : ∀ p x, act p x = (if test p x then join x p else x) := by finite_check
theorem responses : ∀ p x y, test (join p x) y =
    (test p y != test x y) := by finite_check

-- Faithful observation after forgetting the orientation of the two names.
theorem quotient {Y : Type} (encode : Raw → Y) (readOne : Y → Bool)
    (change : Y → Y) (obs : ∀ t, readOne (encode t) = (read t).1)
    (compat : ∀ t, change (encode t) = encode (rotate t))
    (anon : ∀ t, encode (rev t) = encode t) :
    ∀ t u, encode t = encode u ↔ read t = read u := by
  intro t u
  constructor
  · exact sufficient encode readOne change obs compat t u
  · intro eq
    rcases (exact_record t u).mp eq with h|h
    · exact congrArg encode h
    · rw [h,anon]
end Triangle
