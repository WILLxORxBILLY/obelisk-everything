import Std
set_option autoImplicit false
namespace Reuse
class Bank (V : Type) extends Zero V, Add V where
  B : V → V → Bool
  silent : ∀ x, B x x = false
  recp : ∀ x y, B x y = B y x
  lin : ∀ x y z, B (x+y) z = (B x z ^^ B y z)
  zeroB : ∀ x, B 0 x = false
  unit : ∀ x : V, x + 0 = x
  cancel : ∀ x y : V, (x+y)+y=x
  comm : ∀ x y : V, x+y=y+x

open Bank
variable {V : Type} [Bank V]
def turn (x y : V) : V := (if B x y then x else 0) + y
def P (x y : V) : V := turn x y + y
theorem coord (x y : V) : P x y = if B x y then x else 0 := cancel _ _
theorem zeroRight (x : V) : B x 0 = false := by rw [recp,zeroB]
theorem right (x y z : V) : B x (y+z) = (B x y ^^ B x z) := by
  rw [recp,lin,recp y,recp z]
theorem invol (x y : V) : turn x (turn x y) = y := by
  have e : B x (turn x y) = B x y := by
    unfold turn
    rw [right]
    cases B x y <;> simp [silent,zeroRight]
  change (if B x (turn x y) then x else 0) + turn x y = y
  rw [e,comm]
  unfold turn
  rw [comm (if B x y then x else 0) y,cancel]

-- A fixed circuit with a varying output. It is legal on every alternating bank.
def signal (a b x : V) := P b (P x a)
theorem encode (a b x : V) :
    signal a b x = if B a x && B b x then b else 0 := by
  unfold signal
  rw [coord,coord,recp x a]
  cases B a x <;> simp [zeroRight]
theorem here (a b x : V) :
    B (signal a b x) x = (B a x && B b x) := by
  rw [encode]
  cases ha : B a x <;> cases hb : B b x <;> simp [zeroB,hb]

theorem noFixed (a b : V) (hit : B a b = true) :
    ¬ ∃ c, ∀ x, B c x = (B a x && B b x) := by
  rintro ⟨c,h⟩
  have k := h (a+b)
  rw [right,h,h,right,right,silent,silent,hit,recp b a,hit] at k
  contradiction

-- The ternary mask. No fixed reference, new port or grade-valued if in the program.
def mask (x y z : V) :=
  let u := P x y
  let v := P (y+z) u
  P (z+v) u + v

theorem routing (x y z : V) : mask x y z = if B x y then z else 0 := by
  unfold mask
  dsimp only
  rw [coord x y]
  cases h : B x y
  · simp [coord,zeroRight,unit]
  · have hy : B y x = true := (recp y x).trans h
    simp only [ite_true,coord,lin,hy]
    cases hz : B z x <;> simp [lin,hz,hy,zeroB,unit,cancel]

-- Nontrivial one-register update where the target is silent to both axes.
def act (a b t x : V) :=
  P t (P (P x a) b) + x
theorem controlled (a b t x : V) :
    act a b t x = if B a x && B b x then turn t x else x := by
  unfold act
  have z : (0:V) + x = x := by rw [comm,unit]
  simp only [coord,recp x a,turn]
  cases ha : B a x <;> cases hb : B b x <;> cases ht : B t x <;>
    simp [zeroB,zeroRight,ht,hb,recp x b,z]
theorem unchanged (a t x : V) (s : B a t = false) : B a (turn t x) = B a x := by
  unfold turn
  rw [right]
  cases B t x <;> simp [zeroRight,s]
theorem reversible (a b t x : V) (ha : B a t = false) (hb : B b t = false) :
    act a b t (act a b t x) = x := by
  rw [controlled,controlled]
  cases h : (B a x && B b x) <;> simp [unchanged a t x ha, unchanged b t x hb,h,invol]

#print axioms coord
#print axioms encode
#print axioms here
#print axioms noFixed
#print axioms routing
#print axioms controlled
#print axioms reversible
end Reuse
