import Std
set_option autoImplicit false
namespace Recipient

-- The first coordinate or exactly one tail coordinate is the pivot.
-- sY and LtailY denote the two linear forms on the substituted tail.
def left (s0 sY delta : Bool) := sY ^^ (s0 && delta)

theorem firstRow (s0 sY tail b : Bool)
    (hz : s0 = true → sY = false) :
    let d := b ^^ tail
    ((s0 && left s0 sY d) ^^ (tail ^^ ((!s0) && d))) = b := by
  cases s0 <;> cases sY <;> cases tail <;> cases b <;> simp_all [left]

-- Given c = R · s, the lower equation is the old one on the parametrization.
theorem nextRow (s0 sY r0 sr tail rt b rhs : Bool) :
    let d := b ^^ tail
    let c := (r0 && s0) ^^ sr
    (((r0 && left s0 sY d) ^^ (rt ^^ (sr && d))) = rhs) ↔
      (rt ^^ (r0 && sY) ^^ (c && tail)) = (rhs ^^ (c && b)) := by
  revert s0 sY r0 sr tail rt b rhs
  decide +kernel

-- Exactly one true Pfaffian in the solution cube.
def fold : List Bool → Bool × Bool
  | [] => (false,false)
  | b :: t =>
    let (a,m) := fold t
    (a ^^ (b && !a),m ^^ ((a && b) && !m))

theorem count (l : List Bool) :
    (fold l).1 = decide (0 < l.count true) ∧
    (fold l).2 = decide (1 < l.count true) := by
  induction l with
  | nil => decide
  | cons a l ih =>
    cases a
    · simpa [fold,List.count_cons] using ih
    · simp only [fold,List.count_cons,ih.1,ih.2]
      cases h : l.count true with
      | zero => decide
      | succ n =>
        cases n <;> simp

-- Full rank-four live response restricted to the H1,H2 plane.
structure Rail where
  x : Bool
  y : Bool
deriving DecidableEq
def H (u : Bool) : Rail := ⟨!u,u⟩
def step (a x : Rail) : Rail :=
  let b := (a.x && x.y) ^^ (a.y && x.x)
  ⟨x.x ^^ (b && a.x),x.y ^^ (b && a.y)⟩

theorem site (s : Bool) :
    let K : Rail := ⟨true,true⟩
    let g := step K (H s)
    let t := H true
    let w := step g t
    let u := step g w
    let echo := step u g
    (w ≠ t ↔ s = true) ∧ u = t ∧ step (H false) (step K echo) = H s := by
  cases s <;> decide

def response (ok hit secret : Bool) (old : Bool × Bool) :=
  (old.1 ^^ ok, old.2 ^^ (ok && hit && secret))

theorem undo (ok hit secret : Bool) (old : Bool × Bool) :
    response ok hit secret (response ok hit secret old) = old := by
  rcases old with ⟨v,o⟩
  cases v <;> cases o <;> cases ok <;> cases hit <;> cases secret <;> decide

theorem retained_secret (s r : Bool) :
    response true true false (s,r) ≠ response true true true (s,r) := by
  cases s <;> cases r <;> decide

theorem refusal (h b : Bool) (old : Bool × Bool) :
    response false h b old = old := by
  simp [response]

#print axioms firstRow
#print axioms nextRow
#print axioms count
#print axioms site
#print axioms undo
#print axioms retained_secret
#print axioms refusal
end Recipient
