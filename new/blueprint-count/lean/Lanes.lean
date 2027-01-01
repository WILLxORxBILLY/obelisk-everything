import Branch
import Relabel
import Reverse

namespace Lanes27

theorem lastAdmission (p : Bool) (k q : Nat) (_h : q ≤ k) :
    (Branch27.eval p (Residual27.oddBit k) (Residual27.oddBit q) false true).1 =
    (Residual27.face (k+1) (q+1,p)).2 := by
  rw [Branch27.correct]
  simp only [Residual27.face, Residual27.nextOdd, Bool.and_true]
  cases p <;> cases Residual27.oddBit k <;> cases Residual27.oddBit q <;> rfl

-- Resorting a shortened actor across any number of its former equals is free in parity.
theorem adjacentCounts (q : Nat) :
    (Rename26.odd q && Rename26.odd (q+1)) = false := by
  rw [Rename26.next]; cases Rename26.odd q <;> rfl

theorem unchanged {I : Type} [DecidableEq I] (a b : I) (ne : a ≠ b)
    (w : List I) (eq : w.count b = w.count a + 1) :
    Signed26.phase (Rename26.edge a b) w = false := by
  rw [Rename26.pair a b ne, eq, adjacentCounts]

def take (s o : Bool) (n : Nat) := s ^^ (o && Residual27.oddBit n)
def sum (v : Bool → Nat) (s o : Bool) (t : Bool) : Nat → Nat
 | 0 => 0
 | n+1 => sum v s o t n + v (t ^^ take s o n)

theorem period (s o : Bool) (n : Nat) :
    take s o (n+2) = take s o n := by
  simp [take, Residual27.nextOdd]

theorem bucket (v : Bool → Nat) (s o t : Bool) (m : Nat) :
    sum v s o t m =
    ((m+1)/2) * v (t ^^ s) + (m/2) * v (t ^^ (s ^^ o)) := by
  induction m with
  | zero => simp [sum]
  | succ n ih =>
    rw [sum, ih]
    by_cases h : n%2=1
    · have u : take s o n = (s ^^ o) := by simp [take,Residual27.oddBit,h]
      have g : (n+1+1)/2 = (n+1)/2 := by omega
      have j : (n+1)/2 = n/2 + 1 := by omega
      rw [u, g, j, Nat.add_mul, Nat.add_mul, Nat.one_mul, Nat.one_mul]
      omega
    · have u : take s o n = s := by simp [take,Residual27.oddBit,h]
      have g : (n+1+1)/2 = (n+1)/2+1 := by omega
      have j : (n+1)/2 = n/2 := by omega
      rw [u,g,j,Nat.add_mul,Nat.one_mul]
      omega

theorem channels (v : Bool → Nat) (s o : Bool) (m : Nat) :
    sum v s o false m + sum v s o true m = m * (v false + v true) := by
  induction m with
  | zero => simp [sum]
  | succ n ih =>
    rw [sum,sum,Nat.succ_mul, ← ih]
    cases take s o n <;> simp <;> omega

-- Signed charge in the installed example, with a separate variable for each actor.
def tailParity (y z w : Nat) := Residual27.oddBit (y+z+w)
def value (p : Bool) (k x : Nat) (s : Bool) (v : Bool → Nat) (t : Bool) : Nat :=
  let h := Branch27.eval p (Residual27.oddBit (k-1)) (Residual27.oddBit (x-1)) s (decide (x>0))
  if h.1 then v (t ^^ h.2) else 0

def four : Nat → Nat → Nat → Nat → Nat → Bool → Nat
 | 0,a,b,c,d,t => if a+b+c+d=0 ∧ t=false then 1 else 0
 | n+1,a,b,c,d,t =>
    let k := n+1
    value true k a (tailParity b c d) (four n (a-1) b c d) t +
    value false k b (tailParity c d 0) (four n a (b-1) c d) t +
    value true k c (tailParity d 0 0) (four n a b (c-1) d) t +
    value false k d false (four n a b c (d-1)) t

set_option maxRecDepth 10000 in
set_option maxHeartbeats 5000000 in
theorem original : four 8 2 2 2 2 false = 28 ∧ four 8 2 2 2 2 true = 16 := by decide +kernel
set_option maxRecDepth 10000 in
set_option maxHeartbeats 5000000 in
theorem mixed : four 10 3 3 2 2 false = 102 ∧ four 10 3 3 2 2 true = 78 := by decide +kernel

end Lanes27
