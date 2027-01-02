import Std
namespace Fork
set_option autoImplicit false
-- Three pairwise adjacent simple calls, on their own guard bits,
-- with their accumulated outputs. External bits see the same hit parities.
abbrev T := Bool × Bool × Bool × Bool × Bool × Bool
def a (s : T) : T :=
  let (x,y,z,i,j,k) := s
  (x,y ^^ x,z ^^ x,i ^^ x,j,k)
def b (s : T) : T :=
  let (x,y,z,i,j,k) := s
  (x ^^ y,y,z ^^ y,i,j ^^ y,k)
def c (s : T) : T :=
  let (x,y,z,i,j,k) := s
  (x ^^ z,y ^^ z,z,i,j,k ^^ z)

theorem triangle (x y z : Bool) :
    let s : T := (x,y,z,false,false,false)
    a (c (b (a s))) = c (b (a (c s))) ∧
    a (b (c (b (a s)))) = b (c (b s)) ∧
    a (b (a s)) = b (a (b s)) := by
  cases x <;> cases y <;> cases z <;> decide

-- p fork occurrences. The innermost selected chain has x,y,z occurrences
-- of actors 3,8,0, and the p+1 left gaps supply at least p+2 calls.
theorem idle (p x y z L : Nat)
    (lo : 4 ≤ p) (left : p+2 ≤ L) (u : y+1 ≤ x ∨ y = 0)
    (v : z+1 ≤ y ∨ z = 0) (stop : z ≥ 1 ∨ p = 8) :
    16 ≤ p+L+x+y+z := by omega

theorem price (t block rest : Nat)
    (sum : t = block + rest) (i : 16 ≤ block) (d : 126 ≤ rest)
    (odd : t % 2 = 1) : 143 ≤ t := by omega
#print axioms triangle
#print axioms idle
#print axioms price
end Fork
namespace Fork
-- If the four-column slack is at most 17, any five consecutive nines
-- require the entire triangular array. A missing three makes its gap heavy.
theorem rigidFive (x y z L : Nat)
    (left : 6 ≤ L) (heavy : x < 4 → 7 ≤ L)
    (u : x ≤ 4) (v : y+1 ≤ x ∨ y = 0)
    (w : z+1 ≤ y) (pos : z ≥ 1)
    (silent : z ≤ 1 → 5+L+x+y+z ≤ 17) :
    x = 4 ∧ y = 3 ∧ z = 2 ∧ 17 < 5+L+x+y+z := by omega

theorem extension (p x y z L : Nat)
    (lo : 6 ≤ p) (left : p+1 ≤ L) (missing : x = 0 → p+2 ≤ L)
    (u : y+1 ≤ x ∨ y = 0) (v : z+1 ≤ y ∨ z = 0)
    (stop : z ≥ 1 ∨ p = 8) :
    18 ≤ p+L+x+y+z := by omega

theorem leftCap (L : Nat) (slack : 4+(4+L)+3+2+1 ≤ 17) : L ≤ 3 := by omega
#print axioms rigidFive
#print axioms extension
#print axioms leftCap
end Fork
