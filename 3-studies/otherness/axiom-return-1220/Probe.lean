import Obelisk
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
namespace FromReplies
open ObeliskV6.Bridges.DistinctionGroup
open Obelisk.ExteriorField
abbrev Row := Bool × Bool
def swap (p : Row) : Row := (p.2,p.1)
def opp (p : Row) : Row := (!p.1,!p.2)
def compareInput (p : Row) : Row := (p.1 != false,p.2 != true)
def coord (p : Row) : ℤ × ℤ := (if p.1 then -1 else 1, if p.2 then -1 else 1)
theorem raw (p : Row) :
    swap (compareInput p) = opp (compareInput (swap p)) ∧
    swap (compareInput (swap (compareInput p))) = opp p ∧ opp p ≠ p := by
  obtain ⟨u,v⟩ := p; cases u <;> cases v <;> decide
theorem canonical (n : Name) :
    swap (toG n) = toG (onIs n) ∧ opp (swap (toG n)) = toG (onBoth n) ∧
    Coincide (Obelisk.Distinctions.exchIs (toPort n)) (toPort (onIs n)) ∧
    Coincide (Obelisk.Distinctions.exchBoth (toPort n)) (toPort (onBoth n)) := by
  obtain ⟨a,b,c,d⟩ := exchange_matches n
  exact ⟨b,d,a,c⟩
theorem signed (p : Row) :
    coord (swap p) = ((coord p).2,(coord p).1) ∧
    coord (compareInput p) = ((coord p).1,-(coord p).2) ∧
    coord (opp p) = (-(coord p).1,-(coord p).2) := by obtain ⟨u,v⟩ := p; cases u <;> cases v <;> decide
def parityR (p : Row) : Bool := p.1 != p.2
theorem lost : ¬ (∃ f : {y // ∃ p, parityR p = y} → Row,
    ∀ p, f ⟨parityR p,p,rfl⟩ = p) := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres parityR id).mp h
  exact (by decide : (false,false) ≠ (true,true)) (e (false,false) (true,true) rfl)
theorem repair (p : Row) : (p.1, p.1 != parityR p) = p := by obtain ⟨u,v⟩ := p; cases u <;> cases v <;> decide
def small (p : ℤ × ℤ) : Prop :=
  p.1 = 0 ∨ p.2 = 0 ∨ p.1 = p.2 ∨ p.1 = -p.2
def sq (p : ℤ × ℤ) (i j k : Bool) : ℤ × ℤ :=
  let q := if i then (p.2,p.1) else p
  (if j then -q.1 else q.1, if k then -q.2 else q.2)
theorem two (p : ℤ × ℤ) (h : small p) (i j k : Bool) :
    small (p + sq p i j k) := by
  obtain ⟨a,b⟩ := p
  simp only [small] at h
  cases i <;> cases j <;> cases k <;>
    simp [small,sq] <;> omega
theorem shear (a b : ℤ) :
    (a,b) + sq (a,b) true false false + sq (a,b) true false true =
      (a+2*b,b) := by
  simp [sq, Prod.ext_iff]; omega
theorem jump : ¬ small ((1,0) + sq (1,0) true false false +
    sq (1,0) true true false) := by unfold small sq; decide
theorem descent (a b : ℤ) (hb : 0 < b) (hab : b < a) :
    -(a:ℤ) < a-2*b ∧ a-2*b < a := by omega
theorem square (x z a b : ℚ) :
    z*(z*a+x*b)+x*(x*a-z*b)=(x^2+z^2)*a ∧
    x*(z*a+x*b)-z*(x*a-z*b)=(x^2+z^2)*b := by constructor <;> ring
theorem gap (t x z : ℚ) :
    (t+z)*(t-z)-x*x = t^2-(x^2+z^2) := by ring
theorem form_test (t x z a b : ℚ) :
    (t+z)*((t+z)*a^2+2*x*a*b+(t-z)*b^2) =
    ((t+z)*a+x*b)^2+(t^2-x^2-z^2)*b^2 := by ring
#print axioms raw
#print axioms canonical
#print axioms signed
#print axioms lost
#print axioms repair
#print axioms two
#print axioms shear
#print axioms jump
#print axioms descent
#print axioms square
#print axioms gap
#print axioms form_test
#print axioms Obelisk.recovery_iff_constant_on_fibres
/-- Any family containing the axes and diagonals closed under flips, swap
and a double shear contains every integral pair. The zero pair is allowed. -/
theorem allPairs (P : ℤ → ℤ → Prop)
    (axis : ∀ a, P a 0) (diag : ∀ a, P a a)
    (flip : ∀ a b, P a b → P (-a) b)
    (sw : ∀ a b, P a b → P b a)
    (sh : ∀ a b, P a b → P (a+2*b) b)
    (x y : ℤ) : P x y := by
  have sub : ∀ n : ℕ, ∀ a b : ℤ, 0 ≤ b → b ≤ a → a < (n:ℤ) → P a b := by
    intro n
    induction n with
    | zero => intro a b hb h ha; omega
    | succ n ih =>
      intro a b hb h ha
      by_cases z : b = 0
      · rw [z]; exact axis a
      by_cases e : a = b
      · rw [e]; exact diag b
      have smallStep : ∀ u : ℤ, 0 ≤ u → u < a → P u b := by
        intro u hu hlt
        by_cases g : b ≤ u
        · exact ih u b hb g (by omega)
        · exact sw b u (ih b u hu (by omega) (by omega))
      have prev : P (a-2*b) b := by
        by_cases k : 0 ≤ a-2*b
        · exact smallStep _ k (by omega)
        · simpa using flip _ b (smallStep (-(a-2*b)) (by omega) (by omega))
      simpa using sh _ b prev
  have pos : ∀ a b : ℤ, 0 ≤ a → 0 ≤ b → P a b := by
    intro a b ha hb
    by_cases h : b ≤ a
    · exact sub (a.toNat+1) a b hb h (by omega)
    · exact sw b a (sub (b.toNat+1) b a ha (by omega) (by omega))
  have right : ∀ a b : ℤ, 0 ≤ b → P a b := by
    intro a b hb
    by_cases h : 0 ≤ a
    · exact pos a b h hb
    · simpa using flip _ b (pos (-a) b (by omega) hb)
  by_cases h : 0 ≤ y
  · exact right x y h
  · apply sw
    simpa using flip _ x (sw x (-y) (right x (-y) (by omega)))
#print axioms allPairs
def X (p : ℤ × ℤ) := (p.2,p.1)
def Z (p : ℤ × ℤ) := (p.1,-p.2)
def repeatFirst (p : ℤ × ℤ) := (p.1,p.1)
def H (p : ℤ × ℤ) := X p + Z p
def C (p : ℤ × ℤ) := p + repeatFirst p
theorem binaryShear (a b : ℤ) :
    H (C (H (X (C (X (a,b)))))) = (4*(a+2*b),4*b) := by
  simp [H,C,X,Z,repeatFirst,Prod.ext_iff]; omega
def equalMagnitude (p : ℤ × ℤ) : Prop := p.1=p.2 ∨ p.1= -p.2
theorem unaryRival (p : ℤ × ℤ) (h : equalMagnitude p) :
    equalMagnitude (X p) ∧ equalMagnitude (Z p) ∧ equalMagnitude (repeatFirst p) := by
  simp [equalMagnitude,X,Z,repeatFirst] at *
  omega
theorem binaryBoundary (a b : ℤ) :
    (a+b)^2+(a-b)^2=2*(a^2+b^2) := by ring
#print axioms binaryShear
#print axioms unaryRival
#print axioms binaryBoundary
theorem unitShear (a b : ℤ) : C (H (X (a,b))) = (2*(a+b),2*b) := by
  simp [C,H,X,Z,repeatFirst,Prod.ext_iff]; omega
def U (p : ℤ × ℤ) := C (H (X p))
def V (p : ℤ × ℤ) := X (U (X p))
theorem dyadic (a b : ℤ) : Z (V (Z (H (Z (U (Z (a,b))))))) = (4*a,-8*b) := by
  simp [C,H,X,Z,repeatFirst,U,V,Prod.ext_iff]; omega
#print axioms unitShear
#print axioms dyadic
theorem products (a b c d : ℤ) :
    (a^2 = c^2 ∧ b^2 = d^2 ∧ (a+b)^2 = (c+d)^2) ↔
    (a^2 = c^2 ∧ b^2 = d^2 ∧ a*b = c*d) := by
  constructor
  · rintro ⟨h,k,s⟩
    exact ⟨h,k,by linarith⟩
  · rintro ⟨h,k,s⟩
    exact ⟨h,k,by linarith⟩
theorem stateCone (a b c : ℤ) :
    (a+c)^2 - ((2*b)^2+(a-c)^2) = 4*(a*c-b^2) := by ring
theorem pooled (a b c d : ℤ) :
    (a^2+c^2)*(b^2+d^2)-(a*b+c*d)^2 = (a*d-b*c)^2 := by ring
theorem exterior (a b c d u v : ℤ) :
    (a*v-b*u)*(c*v-d*u) = b*d*u^2-(a*d+b*c)*u*v+a*c*v^2 ∧
    4*(b*d)*(a*c)-(a*d+b*c)^2 = -(a*d-b*c)^2 := by constructor <;> ring
theorem sameSlot (p : Row) :
    coord (p.1,p.1) = repeatFirst (coord p) := by
  obtain ⟨u,v⟩ := p; cases u <;> cases v <;> decide
#print axioms products
#print axioms stateCone
#print axioms pooled
#print axioms exterior
#print axioms sameSlot
theorem crossCount (a b c d : ℤ) :
    (a*c+b*d)-(a*d+b*c)=(a-b)*(c-d) := by ring
theorem doubleCount (a b : ℤ) :
    (a*a+b*b)-(a*b+b*a)=(a-b)^2 := by ring
theorem withoutReplacement (a b : ℤ) :
    (a*(a-1)+b*(b-1))-(a*b+b*a)=(a-b)^2-(a+b) := by ring
#print axioms crossCount
#print axioms doubleCount
#print axioms withoutReplacement
end FromReplies
