import Choice
namespace Continuing
open Compatibility
open Moving (active axis compose proposed allowed offer hole twice)
open ObeliskV6.Bridges.QuaternionFourClass (G gmul)

-- Field P has a carrier and two vacant destinations plus an unchanged
-- helper. Field Q has two contributors and an empty accumulator.
structure Board where
  p : G
  q : G
  s : G
  helper : G
  a : G
  b : G
  tmp : G
  deriving DecidableEq, Repr

def start : Board := ⟨13,0,0,3,10,9,0⟩
def write (r : Bool) (useA : Bool) (d : Board) : Board :=
  let v := if useA then d.a else d.b
  {d with tmp := proposed r d.tmp v d.helper}
def canWrite (r : Bool) (useA : Bool) (d : Board) :=
  allowed r d.tmp (if useA then d.a else d.b) d.helper
def prepare (r : Bool) (d : Board) := write r true (write r false d)
def clean (r : Bool) (d : Board) := write r false (write r true d)

-- Each pair of sites is visited by the prior autonomous contact twice.
def leg1 (r : Bool) (d : Board) : Board :=
  let t := twice r ⟨d.p,d.q,d.a⟩
  {d with p := t.x, q := t.y}
def leg2 (r : Bool) (d : Board) : Board :=
  let t := twice r ⟨d.q,d.s,d.b⟩
  {d with q := t.x, s := t.y}
def leg3 (r : Bool) (d : Board) : Board :=
  let t := twice r ⟨d.s,d.p,d.tmp⟩
  {d with s := t.x, p := t.y}
def ring (r : Bool) (d : Board) := leg3 r (leg2 r (leg1 r d))
def circuit (r : Bool) (d : Board) := clean r (ring r (prepare r d))
def future (r : Bool) (d : Board) := allowed r d.p d.helper d.a

theorem legal (r : Bool) :
    let d := prepare r start
    let e := leg1 r d
    let f := leg2 r e
    let g := leg3 r f
    canWrite r false start ∧ canWrite r true (write r false start) ∧
    d.tmp = 7 ∧ d.q = 0 ∧ active d.p d.a ∧
    e.s = 0 ∧ active e.q e.b ∧ f.p = 0 ∧ active f.s f.tmp ∧
    canWrite r true g ∧ canWrite r false (write r true g) := by
  cases r <;> decide +kernel

theorem loop (r : Bool) :
    circuit r start = {start with p := run (compose r) start.p test} ∧
    (circuit r start = start ↔ r = true) ∧
    (future r (circuit r start) = future r start ↔ r = true) := by
  cases r <;> decide +kernel

-- A full action on a resident register can be taken in either
-- convention. The two deposited commands change sign together.
def putBy (k : Bool) (x v : G) := compose k x v
def bundleBy (k r : Bool) (a b p : G) :=
  putBy k (putBy k 0 (compose r b p)) (compose r a p)
def resetBy (k r : Bool) (a b p : G) :=
  putBy k (putBy k (bundleBy k r a b p) (compose r a p)) (compose r b p)
theorem link (k r : Bool) :
    let t := bundleBy k r 10 9 3
    resetBy k r 10 9 3 = 0 ∧
    run (compose k) 13 [10,9,t] = 13 ∧
    (run (compose r) 13 [10,9,t] = 13 ↔ r = k) := by
  cases k <;> cases r <;> decide +kernel

-- Characterize by one observable future. The transfer convention is
-- already known to be uniform, but the test's outcome does not name it.
def unchanged (r : Bool) := future r (circuit r start) = future r start
theorem selects (r : Bool) :
    unchanged r ↔ Returns (compose r) := by
  rw [unchanged,(loop r).2.2]
  constructor
  · rintro rfl u w _ e
    exact (nativeReturns u w).mp e
  · intro h
    have v := h 13 test grounded.1 (grounded.2.1 13)
    cases r
    · rw [grounded.2.2.2.1] at v;contradiction
    · rfl
