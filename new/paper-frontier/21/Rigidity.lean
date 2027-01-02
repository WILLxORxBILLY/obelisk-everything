import Std

/- Exact local bridge. In a tree gauge the three chords of a tetrahedron
   are the three incident based returns. A scalar-part comparison of
   opposite pairs only uses the norm-one group law and cyclic trace. -/
namespace Rigidity

theorem complementary {G S : Type} (mul : G → G → G) (inv : G → G) (one : G)
    (score : G → S)
    (assoc : ∀ x y z, mul (mul x y) z = mul x (mul y z))
    (back : ∀ x, mul (inv x) x = one)
    (unit : ∀ x, mul x one = x)
    (cyclic : ∀ x y, score (mul x y) = score (mul y x))
    (a b c : G) :
    score (mul c (mul (mul a b) (inv c))) = score (mul a b) := by
  rw [cyclic, assoc, back, unit]

-- dot products measured up to sign. The three squared minor tests use
-- only Euclidean dimension three, included here as explicit hypotheses.
theorem commonNormal {L : Type} (perp : L → L → Prop)
    (unique : ∀ a b x y, a ≠ b → perp a x → perp b x → perp a y → perp b y → x = y)
    (a b x y : L) (h : perp a x) (k : perp b x) (u : perp a y) (v : perp b y) :
    a = b ∨ x = y := by
  by_cases H : a = b
  · exact .inl H
  · exact .inr (unique a b x y H h k u v)

-- Closure under all linear combinations, including vanishing coefficients.
theorem plane {L R : Type} (dot : L → L → R) (zero : R)
    (mul add : R → R → R)
    (ann : ∀ k, mul k zero = zero) (twice : add zero zero = zero)
    (x y z n : L)
    (span : x ≠ y → ∃ u v, dot z n = add (mul u (dot x n)) (mul v (dot y n)))
    (hx : dot x n = zero) (hy : dot y n = zero) :
    x = y ∨ dot z n = zero := by
  by_cases h : x = y
  · exact .inl h
  · obtain ⟨u,v,he⟩ := span h
    right
    rw [he, hx, hy, ann, ann, twice]

def s (x : Bool) : Int := if x then -1 else 1
def b (x : Bool) : Int := if x then 1 else 0
def pair (d e l same : Bool) : Int :=
  b l * (1 + s e * (if same then s d else -1))
-- After factoring the common prefix sign out of each pair. Flipping
-- that sign leaves half the even sum unchanged modulo two.
theorem signed (d e l same p : Bool) :
    s p * pair d e l same % 4 =
    2 * b (l && (e ^^ (same && !d))) := by
  cases d <;> cases e <;> cases l <;> cases same <;> cases p <;> decide

theorem diagonal (n : Nat) :
    (∃ x : Nat, n * x % 4 = 2) ↔ n % 4 ≠ 0 := by
  constructor
  · rintro ⟨x,h⟩ h0
    rw [Nat.mul_mod, h0] at h
    simp at h
  · intro h
    by_cases p : n % 4 = 2
    · exact ⟨1, by simpa using p⟩
    · exact ⟨2, by omega⟩

theorem notQuarter : ¬ ∃ x : Nat, 4 * x % 4 = 2 := by rw [diagonal]; decide
theorem count (n : Nat) (h : 4 ∣ n) (pos : n > 0) (no : n ≠ 4) : 8 ≤ n := by omega
#print axioms complementary
#print axioms commonNormal
#print axioms plane
#print axioms signed
#print axioms diagonal
#print axioms notQuarter
#print axioms count
end Rigidity
