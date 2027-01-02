/-! On step 230: what does "all of it, at one beat" do at one place? By twos. Lean 4.15.0, core only. Agent-written, Dec 31, 2026.
Three meanings that are other to each other: x, y and z = x + y. They are there a, b and c times. By decision 3 each thing is turned at one beat by all that are other to it, and each act reads only its two. -/
namespace Beat
/-- a meaning as a sum of x and y, by twos: (is x in it, is y in it) -/
abbrev M := Bool × Bool
def x : M := (true, false)
def y : M := (false, true)
def z : M := (true, true)
def nothing : M := (false, false)
def add (s t : M) : M := (s.1 ^^ t.1, s.2 ^^ t.2)
def times (n : Nat) (t : M) : M := if n % 2 == 1 then t else nothing
/-- what x, y and z become if a, b, c of them are there and all of it fires -/
def newX (_ b c : Nat) : M := add x (add (times b y) (times c z))
def newY (a _ c : Nat) : M := add y (add (times a x) (times c z))
def newZ (a b _ : Nat) : M := add z (add (times a x) (times b y))
/-- what all there make together, before and after -/
def before (a b c : Nat) : M := add (times a x) (add (times b y) (times c z))
def after (a b c : Nat) : M := add (times a (newX a b c)) (add (times b (newY a b c)) (times c (newZ a b c)))
def odds (a b c : Nat) : Nat := a % 2 + b % 2 + c % 2
/-- **1. Pusey's act is all of it, at one beat.** x twice, y once, z not at all: both x become z, and y stays. No third thing is read. -/
theorem the_act : newX 2 1 0 = z ∧ newY 2 1 0 = y := by decide
/-- **2. That z is not there need not be asked.** If only y is there an odd number of times, all x become z, all z become x, and y stays, however many there are. -/
theorem one_odd (a b c : Nat) (ha : a % 2 = 0) (hb : b % 2 = 1) (hc : c % 2 = 0) : newX a b c = z ∧ newY a b c = y ∧ newZ a b c = x := by
  unfold newX newY newZ times; rw [ha, hb, hc]; decide
/-- **3. None odd: nothing happens.** -/
theorem none_odd (a b c : Nat) (ha : a % 2 = 0) (hb : b % 2 = 0) (hc : c % 2 = 0) : newX a b c = x ∧ newY a b c = y ∧ newZ a b c = z := by
  unfold newX newY newZ times; rw [ha, hb, hc]; decide
/-- **4. Two odd: all of it still fires, and what all make together is lost.** -/
theorem two_odd (a b c : Nat) (h : odds a b c = 2) : after a b c ≠ before a b c := by
  have : (a % 2 = 0 ∧ b % 2 = 1 ∧ c % 2 = 1) ∨ (a % 2 = 1 ∧ b % 2 = 0 ∧ c % 2 = 1) ∨ (a % 2 = 1 ∧ b % 2 = 1 ∧ c % 2 = 0) := by unfold odds at h; omega
  unfold after before newX newY newZ times; rcases this with ⟨p, q, r⟩ | ⟨p, q, r⟩ | ⟨p, q, r⟩ <;> rw [p, q, r] <;> decide
/-- **5. Three odd: each becomes nothing,** which no single turn makes. -/
theorem three_odd (a b c : Nat) (ha : a % 2 = 1) (hb : b % 2 = 1) (hc : c % 2 = 1) : newX a b c = nothing ∧ newY a b c = nothing ∧ newZ a b c = nothing := by
  unfold newX newY newZ times; rw [ha, hb, hc]; decide
/-- x once and y once: they are other, so both fire, and both become z -/
theorem one_and_one : newX 1 1 0 = z ∧ newY 1 1 0 = z ∧ before 1 1 0 = z ∧ after 1 1 0 = nothing := by decide
end Beat
#print axioms Beat.one_odd
#print axioms Beat.none_odd
#print axioms Beat.two_odd
#print axioms Beat.three_odd
#print axioms Beat.one_and_one
