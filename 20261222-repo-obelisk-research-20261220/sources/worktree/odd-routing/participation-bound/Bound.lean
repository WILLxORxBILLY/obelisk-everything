import Reuse
/-! The two queried guesses can always be scored on a common finite
ensemble when both can actually be retained. If the first read changes
the second, the sequential score can instead be measured directly.
No inner product or probability postulate enters this count. -/
namespace Participation
open Shared Spare Joint
structure Row where
  x : Bool
  y : Bool
  a : Bool
  b : Bool
def wins (r : Row) := hit r.a r.x + hit r.b r.y
def correctParity (r : Row) := hit (r.a ^^ r.b) (r.x ^^ r.y)
def wrongBoth (r : Row) := hit r.a (!r.x) * hit r.b (!r.y)

theorem identity (r : Row) : wins r + 2*wrongBoth r = 1 + correctParity r := by
  obtain ⟨x,y,a,b⟩ := r
  revert x y a b
  decide

def points (rs : List Row) := (rs.map wins).sum
def parityWins (rs : List Row) := (rs.map correctParity).sum
def doubleErrors (rs : List Row) := (rs.map wrongBoth).sum

theorem exactTradeoff (rs : List Row) :
    points rs + 2*doubleErrors rs = rs.length + parityWins rs := by
  unfold points doubleErrors parityWins
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    have := identity r
    omega

theorem tradeoff (rs : List Row) (leak : Nat)
    (cap : 2*parityWins rs ≤ rs.length+leak) :
    2*points rs ≤ 3*rs.length+leak := by
  have := exactTradeoff rs
  omega

theorem cleanLimit (rs : List Row) (blind : 2*parityWins rs ≤ rs.length) :
    2*points rs ≤ 3*rs.length := by have := exactTradeoff rs; omega

-- N trials, two guesses per trial. Bias is (separate - N)/N.
-- D upper bounds the loss of correct guesses from running sequentially.
theorem disturbed (rs : List Row) (separate D leak : Nat)
    (cost : separate ≤ points rs + D)
    (cap : 2*parityWins rs ≤ rs.length + leak) :
    2*separate ≤ 3*rs.length+leak+2*D := by
  have := tradeoff rs leak cap
  omega

theorem disturbanceNeeded (rs : List Row) (separate D leak : Nat)
    (cost : separate ≤ points rs + D)
    (cap : 2*parityWins rs ≤ rs.length + leak)
    (target : rs.length*rs.length ≤ 2*((separate-rs.length)*(separate-rs.length))) :
    2*(rs.length*rs.length) ≤ (rs.length+leak+2*D)*(rs.length+leak+2*D) := by
  have h := disturbed rs separate D leak cost cap
  have e : 2*(separate-rs.length) ≤ rs.length+leak+2*D := by omega
  apply Nat.le_trans _ (Nat.mul_le_mul e e)
  have z (b : Nat) : 2*b*(2*b) = 2*(2*(b*b)) := by
    rw [Nat.mul_mul_mul_comm]
    omega
  rw [z]
  omega

theorem belowQuantum (rs : List Row) (n : 0 < rs.length)
    (blind : 2*parityWins rs ≤ rs.length) :
    2*((points rs-rs.length)*(points rs-rs.length)) < rs.length*rs.length := by
  have h := cleanLimit rs blind
  have e : 2*(points rs-rs.length) ≤ rs.length := by omega
  have f := Nat.mul_le_mul e e
  rw [Nat.mul_mul_mul_comm] at f
  have := Nat.mul_pos n n
  omega

variable {B X : Type}
def outcome (u : Participation.Probe B) (z : B) := flag (answer u z)
def row (a b : Participation.Probe B) (x y : Bool) (z : B) : Row :=
  ⟨x,y,outcome a z,outcome b z⟩
def displayed (m : Device X) (a b : Participation.Probe B) (s : X) (z : B) :=
  flag (m.showV (compare m a b z s).2.2)
theorem physicalParity (m : Device X) (a b : Participation.Probe B) (s : X)
    (hs : m.showV s ≠ 0) (x y : Bool) (z : B)
    (ha : answer a z = bitPort (outcome a z)) (hb : answer b z = bitPort (outcome b z)) :
    correctParity (row a b x y z) = hit (displayed m a b s z) (x ^^ y) := by
  unfold displayed
  rw [parityGate m a b z s hs _ _ ha hb]
  rfl
end Participation
