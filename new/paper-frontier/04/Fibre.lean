-- Four times J+W, x=k/2. Permanent scaled by 4^4.
def matrix (k i j : Nat) : Nat :=
  4 + if (i,j) = (1,2) ∨ (i,j) = (2,3) then 2-k
      else if (i,j) = (1,3) ∨ (i,j) = (2,2) then k else 0
def per (k : Nat) : Nat → List Nat → Nat
  | 0, _ => 1
  | n+1, cols => (cols.map fun j =>
      matrix k n j * per k n (cols.erase j)).sum
def reading (k : Nat) := per k 4 [0,1,2,3]
set_option maxRecDepth 5000
set_option maxHeartbeats 2000000
theorem midpoint_loss :
    reading 0 = 7808 ∧ reading 1 = 7744 ∧ reading 2 = 7808 := by decide
def q (n : Nat) : Nat → Nat
  | 0 => 1
  | 1 => 0
  | j+2 => 2*(j+1)*q n (j+1)+(j+1)*(n-j)*q n j
theorem positive (n : Nat) (hn : 0 < n) (j : Nat) : 0 < q n (j+2) := by
  induction j with
  | zero => simp [q, hn]
  | succ j ih =>
    rw [q]
    exact Nat.add_pos_left (Nat.mul_pos (by omega) ih) _
theorem examples : q 2 2 = 2 ∧ q 3 3 = 12 ∧ q 4 4 = 120 := by decide
#print axioms midpoint_loss
#print axioms positive
#print axioms examples
