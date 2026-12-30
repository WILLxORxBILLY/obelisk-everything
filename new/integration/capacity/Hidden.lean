import Std

namespace Hidden

abbrev Pair := Bool × Bool

def output (z : Pair) (i b : Bool) : Pair :=
  if b then z else if i then (!z.1, z.2) else (z.1, !z.2)

def low (y : Pair) := 2 * y.1.toNat + (y.1 ^^ y.2).toNat

def upper (i b : Bool) (k : Nat) :=
  if b then 2 * (k/2) + i.toNat else k/2

def branch (s : Bool) (k : Nat) := decide (k % 2 = 1) ^^ s

def slot (z : Pair) (s i : Bool) (k : Nat) :=
  let b := branch s k
  4 * upper i b k + low (output z i b)

theorem low_bound (y : Pair) : low y < 4 := by
  rcases y with ⟨a,b⟩
  cases a <;> cases b <;> decide

theorem low_inj : ∀ y w : Pair, low y = low w → y = w := by
  intro ⟨a,b⟩ ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem keep : ∀ (z : Pair) (i b : Bool),
    (if i then (output z i b).2 else (output z i b).1) =
    (if i then z.2 else z.1) := by
  intro ⟨x,y⟩
  cases x <;> cases y <;> decide

theorem identify : ∀ (z : Pair) (i b j c : Bool),
    output z i b = output z j c → b = c ∧ (b = false → i = j) := by
  intro ⟨x,y⟩
  cases x <;> cases y <;> decide

theorem parity : ∀ (z : Pair) (i b : Bool),
    decide (low (output z i b) % 2 = 1) = (z.1 ^^ z.2 ^^ true ^^ b) := by
  intro ⟨x,y⟩
  cases x <;> cases y <;> decide

theorem read (z : Pair) (s i : Bool) (k : Nat) :
    slot z s i k % 4 = low (output z i (branch s k)) := by
  have h := low_bound (output z i (branch s k))
  unfold slot
  dsimp only
  omega

theorem same_letter (z : Pair) (s i j : Bool) (k l : Nat)
    (h : slot z s i k = slot z s j l) : i = j ∧ k = l := by
  have h₁ := read z s i k
  rw [h, read] at h₁
  have out := low_inj _ _ h₁.symm
  obtain ⟨hb, ho⟩ := identify _ _ _ _ _ out
  have hu : upper i (branch s k) k = upper j (branch s l) l := by
    unfold slot at h
    dsimp only at h
    rw [out] at h
    omega
  have hp : k % 2 = l % 2 := by
    unfold branch at hb
    cases s <;> simp at hb <;> omega
  rw [← hb] at hu
  cases he : branch s k with
  | false =>
    rw [he] at hu
    simp [upper] at hu
    exact ⟨ho he, by omega⟩
  | true =>
    rw [he] at hu
    cases i <;> cases j <;> simp [upper] at hu ⊢ <;> omega

theorem cost (z : Pair) (s i : Bool) (k : Nat) :
    slot z s i k + 3 ≤ 2 ^ (1+(branch s k).toNat) * (k+3) := by
  have hh := low_bound (output z i (branch s k))
  unfold slot
  dsimp only
  cases he : branch s k <;> rw [he] at hh <;>
    cases i <;> simp only [upper, Bool.toNat_true, Bool.toNat_false, ite_true,
      Bool.false_eq_true, ite_false, Nat.add_zero] <;> omega

theorem step (z : Pair) (s i next : Bool) (k : Nat) :
    branch next (slot z s i k) =
    (z.1 ^^ z.2 ^^ true ^^ branch s k ^^ next) := by
  have h := read z s i k
  have m : slot z s i k % 2 = low (output z i (branch s k)) % 2 := by omega
  unfold branch at *
  rw [m, parity]

theorem schedule : ∀ a u v : Bool, ((a ^^ u) ^^ (v ^^ u)) = (a ^^ v) := by decide

-- A single slot represents both origins on two different legal letters.
theorem collision :
    slot (false,true) false false 0 = slot (true,false) false true 0 := by decide

#print axioms read
#print axioms keep
#print axioms same_letter
#print axioms cost
#print axioms step
#print axioms schedule
#print axioms collision
end Hidden

-- Exact exponential comparison for the noncommuting example.
theorem strict_binary_gap : (10:Nat)^10 < 2^5 * 9^9 := by decide
#print axioms strict_binary_gap
