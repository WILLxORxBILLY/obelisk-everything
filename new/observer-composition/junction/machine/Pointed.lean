import Std
/- A terminal question about the trajectory exposes the current point.
   One hit adds one digit. The preceding point is the XOR displacement. -/
namespace Pointed

def pushDigit (q : Nat) (d : Nat) := 32*q+d
theorem peel {q d : Nat} (hd : d < 32) :
    pushDigit q d / 32 = q ∧ pushDigit q d % 32 = d := by
  unfold pushDigit
  omega
theorem cancel (y a : Nat) : (y ^^^ a) ^^^ a = y := by
  rw [Nat.xor_assoc, Nat.xor_self, Nat.xor_zero]

def paths : Nat → Nat
| 0 => 1
| n+1 => 32 * paths n + 1

theorem paths_exact (n : Nat) : 31 * paths n + 1 = 32^(n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [paths, Nat.pow_succ, ← ih]
    omega

theorem threshold :
    62 * paths 10 + 2 = 2^56 ∧ 2^56 < 63 * paths 10 ∧
    63 * paths 10 ≤ 2^57 ∧ 63 * paths 10 = 73219813296604191 := by decide

theorem depth : ∀ n : Fin 11, ∀ q : Nat, 2^(5*n.val) ≤ q → q < 2^(5*n.val+1) →
    (q < 2^50 ↔ n.val < 10) := by
  intro n q lo hi
  constructor
  · intro h
    by_cases hc : n.val < 10
    · exact hc
    have e : n.val = 10 := by omega
    rw [e] at lo
    omega
  · intro h
    apply Nat.lt_of_lt_of_le hi
    apply Nat.pow_le_pow_right (by decide)
    omega

/- Classification of the constant-order schedule by push, pop and hold.
   The supplied legal exchange has exact inverse rules on their images. -/
variable {X : Type}
def flag (p r : X → Bool) (x : X) := (p x, p x ^^ r x)
def wrap (f g : X → X) (x : X) (m h : Bool) :=
  let y := if m then f x else x
  let b := m ^^ h
  ((if b then g y else y), b, h)
theorem clean (p r : X → Bool) (f g : X → X)
    (ex : ∀ x, p x = true → r x = false)
    (up : ∀ x, p x = true → r (f x) = true ∧ p (f x) = false)
    (down : ∀ x, r x = true → p (g x) = true ∧ r (g x) = false)
    (x : X) :
    wrap f g x (p x) (p x ^^ r x) =
    let y := if p x then f x else if r x then g x else x
    (y,flag p r y) := by
  cases a : p x
  · cases b : r x
    · simp [wrap, flag, a,b]
    · simp [wrap, flag,(down x b).1,(down x b).2]
  · simp [wrap,flag,ex x a,(up x a).1,(up x a).2]
#print axioms peel
#print axioms cancel
#print axioms paths_exact
#print axioms threshold
#print axioms depth
#print axioms clean
end Pointed
