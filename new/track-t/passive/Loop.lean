import Std
namespace TrackT.Period

-- A projected subgroup gives an additive log counter. At an identical state
-- any identical suffix has the same terminal contribution.
theorem splice {State : Type} (suffix : State → Nat) (before after : State)
    (a b gain : Nat) (same : before = after) (loop : b = a + gain) :
    b + suffix after = a + suffix before + gain := by
  rw [same, loop]
  omega

def loss (n : Nat) := if n = 7 then 0 else (n+1)/8

def certified (a b : Nat → Nat) (n : Nat) :=
  a n + 1 + loss n = b n + 2*n

-- Arithmetic induction. The two input hypotheses are the finite proof
-- obligations and the loop increments derived in PERIOD.md.
theorem allOdd (a b : Nat → Nat)
    (base : ∀ n, 3 ≤ n → n ≤ 111 → n%2=1 → certified a b n)
    (loop : ∀ n, 81 ≤ n → n%2=1 →
        a (n+32) = a n + 152 ∧ b (n+32) = b n + 92)
    (n : Nat) (hn : 3 ≤ n) (odd : n%2=1) : certified a b n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases small : n ≤ 111
    · exact base n hn small odd
    have prev := ih (n-32) (by omega) (by omega) (by omega)
    obtain ⟨ha,hb⟩ := loop (n-32) (by omega) (by omega)
    rw [Nat.sub_add_cancel (by omega : 32 ≤ n)] at ha hb
    unfold certified loss at prev ⊢
    split at prev <;> split <;> omega

-- Convert an upper bound on the left nullity into a right-nullity bound.
theorem terminal (N rank defects d n : Nat)
    (rows : rank + defects + 1 = N)
    (first : defects ≤ d + loss n) :
    N - rank ≤ 1 + d + loss n := by omega

#print axioms splice
#print axioms allOdd
#print axioms terminal
end TrackT.Period
