import Origin

/-!
A cubic Boolean product read from exactly one flip with a varying direction.
The pulses used in its inputs are obtainable by fixed-direction flips.
The cost convention and the degree lower bound are in live.md.
-/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W)

def pulse (a : W) (p : Bool) : W := if p then a else B.join a a

theorem pulse_read (a : W) (p : Bool) (h : W) :
    B.test (B.pulse a p) h = (p && B.test a h) := by
  cases p <;> simp [pulse, B.law]

theorem fixed_pulse (x a : W) :
    B.join x (B.flipAt a x) = B.pulse a (B.test x a) := by
  apply B.sep
  intro h
  rw [B.law, B.pulse_read]
  cases hxa : B.test x a <;> simp [flipAt, hxa, B.law]

def change (v y h : W) := xor (B.test (B.flipAt v y) h) (B.test y h)

theorem change_iff (v y h : W) :
    B.change v y h = (B.test y v && B.test v h) := by
  cases hyv : B.test y v <;> simp [change, flipAt, hyv, B.law]
  cases B.test y h <;> cases B.test v h <;> rfl

/-- a,b and c,e are two orthogonal pairs. Only four entries are needed. -/
theorem cubic (a b c e : W)
    (ba : B.test b a = true) (bc : B.test b c = false)
    (ae : B.test a e = false) (ce : B.test c e = true)
    (p q r : Bool) :
    B.change (B.join (B.pulse a p) (B.pulse c r)) (B.pulse b q) e =
      (p && q && r) := by
  rw [B.change_iff, B.law, B.pulse_read, B.pulse_read, B.pulse_read,
      B.second, B.sym b (B.pulse a p), B.sym b (B.pulse c r),
      B.pulse_read, B.pulse_read, B.sym a b, B.sym c b, ba, bc, ae, ce]
  cases p <;> cases q <;> cases r <;> rfl

def swapPair (x : Bool × Bool × Bool × Bool) : Bool × Bool × Bool × Bool :=
  (xor x.1 (x.2.1 && x.2.2.1 && x.2.2.2), x.2)

theorem pair_exact : ∀ x, swapPair x ≠ x ↔ x.2 = (true,true,true) := by
  rintro ⟨a,b,c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide +kernel

theorem pair_involution : ∀ x, swapPair (swapPair x) = x := by
  rintro ⟨a,b,c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide +kernel

#print axioms fixed_pulse
#print axioms change_iff
#print axioms cubic
#print axioms pair_exact
#print axioms pair_involution
end Response.Algebra
