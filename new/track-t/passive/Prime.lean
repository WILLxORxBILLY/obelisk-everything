import Std
namespace TrackT.Prime

def full (a b : Nat → Nat) (n : Nat) := a n + 1 = b n + 2*n

-- Arithmetic part of the finite-state certificate. The two image counters,
-- their base values and recurrence are external proof obligations.
theorem allSizes (a b : Nat → Nat)
    (base : ∀ n, 3 ≤ n → n ≤ 111 → n%4≠0 → full a b n)
    (loop : ∀ n, 81 ≤ n → n%4≠0 →
        a (n+32) + b n = b (n+32) + a n + 64)
    (n : Nat) (hn : 3 ≤ n) (ok : n%4≠0) : full a b n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases small : n ≤ 111
    · exact base n hn small ok
    have prev := ih (n-32) (by omega) (by omega) (by omega)
    have inc := loop (n-32) (by omega) (by omega)
    rw [Nat.sub_add_cancel (by omega : 32 ≤ n)] at inc
    unfold full at prev ⊢
    omega

-- The selected high rows + surviving slow directions force the last line.
theorem lastLine (n r : Nat) (hn : 2 ≤ n)
    (selected : n*(n-1) + 2*n - 1 ≤ r)
    (cap : r ≤ n+(n+1)*(n-1)) : r+1 = n*(n+1) := by
  have h : n*(n-1) + n = n*n := by rw [← Nat.mul_succ, show (n-1).succ = n by omega]
  rw [Nat.add_mul, Nat.one_mul] at cap
  rw [Nat.mul_add, Nat.mul_one]
  omega

theorem earlier (n k r : Nat) (hk : k ≤ n+1)
    (cap : r ≤ n+k*(n-1))
    (later : n+(n+1)*(n-1) ≤ r+(n+1-k)*(n-1)) :
    r = n+k*(n-1) := by
  have h : (n+1-k)*(n-1)+k*(n-1)=(n+1)*(n-1) := by
    rw [← Nat.add_mul, Nat.sub_add_cancel hk]
  omega

#print axioms allSizes
#print axioms lastLine
#print axioms earlier
end TrackT.Prime
