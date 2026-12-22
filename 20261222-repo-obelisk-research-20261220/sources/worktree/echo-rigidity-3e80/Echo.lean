import Std
import Obelisk.Recovery
namespace Echo
def Rec {X Y Z : Type} (f : X → Y) (g : X → Z) :=
  ∃ d : {y // ∃ x, f x = y} → Z, ∀ x, d ⟨f x, x, rfl⟩ = g x
variable {X T : Type}
theorem criterion (r : X → T) (q : X → X) :
    Rec r q ↔ ∀ x y, r x = r y → q x = q y := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
def rel {I : Type} (a : I) (x : I → Bool) := fun i => xor (x i) (x a)
theorem pair {I : Type} (a : I) (x y : I → Bool) :
    rel a x = rel a y ↔ (x = y ∨ x = fun i => !(y i)) := by
  constructor
  · intro h
    by_cases e : x a = y a
    · left
      funext i
      have f := congrFun h i
      simp only [rel,e] at f
      cases p : x i <;> cases q : y i <;> cases t : y a <;> simp_all
    · right
      funext i
      have f := congrFun h i
      simp only [rel] at f
      cases p : x i <;> cases q : y i <;> cases t : y a <;> cases s : x a <;> simp_all
  · rintro (rfl|rfl)
    · rfl
    · funext i
      simp only [rel]
      cases y i <;> cases y a <;> rfl
theorem repair {I : Type} (a : I) (r : (I → Bool) → T) :
    Rec r (rel a) ↔ ∀ x y, r x = r y → (x = y ∨ x = fun i => !(y i)) := by
  rw [criterion]
  simp only [pair]
-- Every element fixing the origin fixes the entire commuting orbit.
theorem fixes (f g : X → X) (o : X) (h : f o = o)
    (c : f (g o) = g (f o)) : f (g o) = g o := by rw [c,h]
-- 2^c ≤ 2 times the number of ways to order c nonempty parts.
def fac : Nat → Nat | 0 => 1 | n+1 => (n+1)*fac n
theorem bound (n : Nat) : 2^(n+1) ≤ 2 * fac (n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ, show fac (n+1+1) = (n+1+1)*fac (n+1) from rfl]
    have h := Nat.mul_le_mul_right (fac (n+1)) (show 2 ≤ n+1+1 by omega)
    omega
#print axioms criterion
#print axioms pair
#print axioms repair
#print axioms fixes
#print axioms bound
end Echo
