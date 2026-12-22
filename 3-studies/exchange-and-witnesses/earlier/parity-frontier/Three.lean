import Std

/-!
The quantitative separation used in Theorem 1. 'low' rounds down the
label-independent lower bound. The passage from tables to the orbit and
word counts is in fixed.md, not assumed to follow from this arithmetic.
-/
namespace ParityFrontier.Three

def low (h : Nat) := (3^h - 9) / 4
def exceptional (h : Nat) := 3 * 2^(h-1)
def uniformBound (h : Nat) := (3^h+3)/4 + 3

theorem ratios (h : Nat) (hh : h ≥ 5) :
    6 * exceptional h < 5 * low h ∧ 9 * uniformBound h < 10 * low h := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hh
  induction d with
  | zero => decide
  | succ d ih =>
    unfold exceptional low uniformBound at *
    have e : 5 + Nat.succ d - 1 = (5+d-1)+1 := by omega
    rw [e, Nat.pow_succ, Nat.add_succ, Nat.pow_succ 3]
    omega

private theorem mixed_lt {a b c d : Nat} (h : 6*a < 5*b) (k : 9*c < 10*d) :
    a*c < b*d := by
  have u := Nat.mul_lt_mul_of_lt_of_lt h k
  rw [Nat.mul_mul_mul_comm 6 a 9 c, Nat.mul_mul_mul_comm 5 b 10 d] at u
  omega

theorem assignment_bounds (m n : Nat) (hm : m ≥ 5) (hn : n ≥ 5) :
    exceptional m * exceptional n < low m * low n ∧
    exceptional m * uniformBound n < low m * low n ∧
    uniformBound m * exceptional n < low m * low n := by
  obtain ⟨a,b⟩ := ratios m hm
  obtain ⟨c,d⟩ := ratios n hn
  refine ⟨mixed_lt a (by omega), mixed_lt a d, ?_⟩
  rw [Nat.mul_comm, Nat.mul_comm (low m)]
  exact mixed_lt c b

theorem orbit_gap (m n winner rival : Nat) (hm : m ≥ 5) (hn : n ≥ 5)
    (hw : low m * low n ≤ 6 * winner)
    (hr : 6 * rival ≤ exceptional m * exceptional n ∨
          6 * rival ≤ exceptional m * uniformBound n ∨
          6 * rival ≤ uniformBound m * exceptional n) :
    rival < winner := by
  obtain ⟨u,v,w⟩ := assignment_bounds m n hm hn
  omega

#print axioms ratios
#print axioms assignment_bounds
#print axioms orbit_gap

end ParityFrontier.Three
