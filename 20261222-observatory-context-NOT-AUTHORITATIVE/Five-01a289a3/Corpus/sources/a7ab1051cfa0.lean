/-!
Standalone finite certificate. A block is encoded by (size minus one, parity).
The function total sums the score over independent parity blocks.
-/
namespace RecordFuture.Histogram

def score : Nat → Nat
  | 0 => 0
  | 1 => 1
  | 2 => 4
  | 3 => 11
  | 4 => 24
  | 5 => 45
  | 6 => 60
  | 7 => 55
  | _ => 112

abbrev Block := Nat × Bool

def foldBlock (f : Nat → Nat) : Nat → Bool → Nat → Nat
  | 0, b, w => f (w + b.toNat)
  | k+1, b, w => foldBlock f k b w + foldBlock f k (!b) (w+1)

def total (f : Nat → Nat) : List Block → Nat
  | [] => f 0
  | (k,b)::xs => total (foldBlock f k b) xs

def pairs : List Block → Nat
  | [] => 0
  | (k,_)::xs => k*(k+1)/2 + pairs xs

def mass : List Block → Nat
  | [] => 1
  | (k,_)::xs => 2^k * mass xs

inductive Fits : Nat → Nat → List Block → Prop
  | nil (m) : Fits 0 m []
  | cons {n m k b xs} (small : k < m) (tail : Fits n (k+1) xs) :
      Fits (n+k+1) m ((k,b)::xs)

def verify : Nat → Nat → Nat → List Block → Bool
  | 0, n, _, acc => decide (n = 0 ∧ pairs acc * mass acc ≤ total score acc)
  | fuel+1, n, m, acc =>
    if n = 0 then decide (pairs acc * mass acc ≤ total score acc)
    else (List.range (min n m)).all fun k =>
      [false,true].all fun b => verify fuel (n-k-1) (k+1) (acc ++ [(k,b)])

theorem sound {n m xs} (h : Fits n m xs) (acc : List Block) (fuel : Nat)
    (enough : n ≤ fuel) (ok : verify fuel n m acc = true) :
    pairs (acc ++ xs) * mass (acc ++ xs) ≤ total score (acc ++ xs) := by
  induction h generalizing acc fuel with
  | nil => cases fuel <;> simp [verify] at ok ⊢ <;> exact ok
  | @cons n m k b xs small tail ih =>
    cases fuel with
    | zero => omega
    | succ fuel =>
      simp only [verify, Nat.succ_ne_zero, ↓reduceIte, List.all_eq_true] at ok
      have a := ok k (List.mem_range.mpr (by omega)) b (by cases b <;> simp)
      rw [show n+k+1-k-1 = n by omega] at a
      simpa using ih (acc ++ [(k,b)]) fuel (by omega) a

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
theorem eight (xs : List Block) (h : Fits 8 8 xs) :
    pairs xs * mass xs ≤ total score xs := by
  exact sound h [] 8 (by decide) (by decide +kernel)

#print axioms eight
end RecordFuture.Histogram

namespace RecordFuture.Histogram

/-- Mixture weights may be scaled per assignment to avoid division.
The first component counts covered pairs, the second sums the scores. -/
structure Term where
  blocks : List Block
  valid : Fits 8 8 blocks
  weight : Nat

def covered (t : Term) := t.weight * (pairs t.blocks * mass t.blocks)
def priced (t : Term) := t.weight * total score t.blocks

theorem mixture (ts : List Term) :
    (ts.map covered).sum ≤ (ts.map priced).sum := by
  induction ts with
  | nil => exact Nat.le_refl _
  | cons t ts ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (Nat.mul_le_mul_left _ (eight t.blocks t.valid)) ih

/-- Total score for the 5^n equally weighted strings with four correct
symbols and one incorrect symbol at each position. -/
def noise : Nat → Nat → Nat
  | 0, w => score w
  | n+1, w => 4 * noise n w + noise n (w+1)

theorem fifth (ts : List Term) (den : Nat)
    (law : (ts.map priced).sum * 5^8 = den * noise 8 0) :
    (ts.map covered).sum * 78125 ≤ den * (28 * 13148) := by
  have h := Nat.mul_le_mul_right (5^8) (mixture ts)
  rw [law, show noise 8 0 = 1840720 by decide +kernel] at h
  apply Nat.le_of_mul_le_mul_right _ (show 0 < 5 by decide)
  rw [Nat.mul_assoc, Nat.mul_assoc]
  exact h

#print axioms mixture
#print axioms fifth
end RecordFuture.Histogram
