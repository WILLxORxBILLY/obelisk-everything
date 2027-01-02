import Std

namespace Isotropic

/-- Per-column two-generator weights of x, y and x+y. -/
def weight (f : Bool × Bool → Bool) : List (Bool × Bool) → Nat
  | [] => 0
  | b :: bs => (f b).toNat + weight f bs

def mix (p : Bool × Bool) := p.1 ^^ p.2

theorem threeWeights (bs : List (Bool × Bool)) :
    weight Prod.fst bs + weight Prod.snd bs + weight mix bs ≤ 2 * bs.length := by
  induction bs with
  | nil => decide
  | cons p bs ih =>
    rcases p with ⟨a,b⟩
    cases a <;> cases b <;>
      simp only [List.length_cons, weight, mix, Bool.false_xor, Bool.xor_false,
                 Bool.xor_self, Bool.toNat_false, Bool.toNat_true] <;> omega

/-- Use this when all three preimages have zero polar term. -/
theorem twoAxes (bs : List (Bool × Bool)) (k l : Nat)
    (h₁ : k ≤ weight Prod.fst bs) (h₂ : l ≤ weight Prod.snd bs)
    (h₃ : k ≤ weight mix bs) : 2*k+l ≤ 2*bs.length := by
  have h := threeWeights bs
  omega

theorem noSeven (bs : List (Bool × Bool)) (size : bs.length = 7)
    (h₁ : 5 ≤ weight Prod.fst bs) (h₂ : 5 ≤ weight Prod.snd bs)
    (h₃ : 5 ≤ weight mix bs) : False := by
  have h := twoAxes bs 5 5 h₁ h₂ h₃
  omega

def gate (x y a b : Bool) : Bool := (x ^^ a) && (y ^^ b)

/-- The normalized mixed answer mask 4+32+64 on three free equations.
    a and b are arbitrary reused values, even dependent on the earlier wires. -/
theorem mixedZero (s t u v w x a b : Bool) (h : s = false)
    (hu : u = w) (hv : v = x) :
    ((s && t) ^^ gate u v a b ^^ gate w x a b) = false := by
  simp [h, hu, hv]

/-- Adding the earlier bit c to only the last right mask breaks the identity. -/
theorem reversed : ∃ s t u v w x a b c : Bool,
    s = false ∧ u = w ∧ v = x ∧
    ((s && t) ^^ gate u v a b ^^ gate w x a (b ^^ c)) = true := by
  exact ⟨false, false, true, false, true, false, false, false, true, by decide⟩

#print axioms threeWeights
#print axioms twoAxes
#print axioms noSeven
#print axioms mixedZero
#print axioms reversed

end Isotropic
