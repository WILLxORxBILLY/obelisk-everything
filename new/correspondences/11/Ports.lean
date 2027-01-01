import Std
namespace Ports
structure Cross where
  a : Bool
  b : Bool
  c : Bool
  d : Bool
deriving DecidableEq, Repr
def zero (m : Cross) := !(m.a || m.b || m.c || m.d)
def det (m : Cross) := (m.a && m.d) ^^ (m.b && m.c)
def port (m : Cross) := !(zero m) && !(det m)
def actor (m : Cross) := (m.a ^^ m.b, m.c ^^ m.d, m.a ^^ m.c, m.b ^^ m.d)
def flip (m : Cross) : Cross := ⟨!m.a,!m.b,!m.c,!m.d⟩

theorem fibre (m n : Cross) :
    actor m = actor n ↔ m = n ∨ m = flip n := by
  rcases m with ⟨a,b,c,d⟩
  rcases n with ⟨e,f,g,h⟩
  cases a <;> cases b <;> cases c <;> cases d <;>
    cases e <;> cases f <;> cases g <;> cases h <;> decide

theorem anchor (m n : Cross) (e : actor m = actor n) (a : m.a = n.a) : m = n := by
  rcases (fibre m n).mp e with h|h
  · exact h
  · subst m
    simp [flip] at a

-- Directed swap sign tests. A scalar sign on all four nonzero terms.
def same (m : Cross) (s : Bool) := (m.a == s && m.b == s && m.c == s && m.d == s)
theorem constantSign (m : Cross) :
    (same m false || same m true) = true ↔ m.a = m.b ∧ m.a = m.c ∧ m.a = m.d := by
  rcases m with ⟨a,b,c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

-- After the homogeneous reductions in Cross.md.
def count (m : Cross) := m.a.toNat + m.b.toNat + m.c.toNat + m.d.toNat
def obstruction (m : Cross) :=
  count m == 4 || count m == 1 ||
  (count m == 2 && ((m.a && m.b) || (m.c && m.d) || (m.a && m.c) || (m.b && m.d)))
theorem onePort (m : Cross) : obstruction m = port m := by
  rcases m with ⟨a,b,c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem derivative (x y : Bool) : (x && y && (x ^^ y)) = false := by
  cases x <;> cases y <;> rfl

theorem decode (u v : Bool) : ((u ^^ v) ^^ v, v) = (u,v) := by
  cases u <;> cases v <;> rfl

-- Synchronization of the four selected positions in the missing direction.
theorem invisible (a b c d : Bool) (h : (a ^^ b) = (c ^^ d)) :
    (a ^^ b ^^ c ^^ d) = false := by
  rw [h]
  cases c <;> cases d <;> rfl

theorem characterSplit (n d r : Nat) (a : n = 512) (b : d = 265) (c : r = 2) :
    n-d = 247 ∧ d-r = 263 ∧ (n-d)+(d-r) = 510 := by omega

-- Pointwise additive-grade law for adjacent reversal of four factors.
theorem reversal (a b c d : Bool) :
    ((a ^^ b) ^^ (a ^^ c) ^^ (a ^^ d) ^^ (b ^^ c) ^^ (b ^^ d) ^^ (c ^^ d))
    = (a ^^ b ^^ c ^^ d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem noDecoder {X Y : Type} (read : X → Y) (goal : X → Bool)
    (x y : X) (h : read x = read y) (bad : goal x ≠ goal y) :
    ¬ ∃ f : Y → Bool, ∀ z, f (read z) = goal z := by
  rintro ⟨f,hf⟩
  apply bad
  rw [← hf x, ← hf y, h]

#print axioms fibre
#print axioms anchor
#print axioms constantSign
#print axioms onePort
#print axioms derivative
#print axioms decode
#print axioms invisible
#print axioms characterSplit
#print axioms reversal
#print axioms noDecoder
end Ports
