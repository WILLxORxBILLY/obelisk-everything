import Std
namespace Operational
-- An executable winning table must use the same action on a shared key.
theorem commonKey {H K A : Type} (key : H → K) (goal : H → A)
    (policy : K → A) (ok : ∀ h, policy (key h) = goal h)
    {i j : H} (e : key i = key j) : goal i = goal j := by
  rw [← ok i, ← ok j, e]

theorem obstruction {H K A : Type} (key : H → K) (goal : H → A)
    {i j : H} (e : key i = key j) (f : goal i ≠ goal j) :
    ¬ ∃ p : K → A, ∀ h, p (key h) = goal h := by
  rintro ⟨p,h⟩
  exact f (commonKey key goal p h e)

theorem glue {X Y P : Type} (L : X → P → Prop) (R : Y → P → Prop)
    (x : X) (y : Y) (h : ∃ p, L x p ∧ R y p) :
    (∃ p, L x p) ∧ (∃ q, R y q) := by
  obtain ⟨p,l,r⟩ := h
  exact ⟨⟨p,l⟩,⟨p,r⟩⟩

theorem earlyHide : ¬ ∃ p : Bool, p = true ∧ p = false := by decide
theorem xorGame : ∀ a b c d : Bool,
    ¬ ((a != c) = false ∧ (a != d) = false ∧
       (b != c) = false ∧ (b != d) = true) := by decide
theorem triple : ¬ ∃ a : Fin 3, ∀ i : Fin 3, a ≠ i := by decide
theorem properPairs : ∀ i j : Fin 3, ∃ a : Fin 3, a ≠ i ∧ a ≠ j := by decide
theorem fairMixture (n x y z : Nat) (h : x+y+z = n) :
    3*x ≥ n ∨ 3*y ≥ n ∨ 3*z ≥ n := by omega
theorem nextF (a b : Nat) : (a + (a+b)) - a = a+b := by omega
theorem nextJ (a b : Nat) : ((a+b) + b) - b = a+b := by omega
theorem fraction (a b : Nat) :
    Nat.gcd a (a+b) = Nat.gcd a b := by simp
theorem interval (x y a b u : Nat) :
    min x u - (a+b) ≤ (min x u - (a+y)) + (min y u - b) := by omega
theorem reset (x y z m : Nat) (left : x ≤ m) (right : y ≤ m)
    (sum : z ≤ x+y) : z ≤ 2*m := by omega
theorem phase5 (j : Fin 5) : (j.val + 5) % 5 = j.val := by omega
theorem release (l p r s : Nat) (hp : 0<p) (hr : r<l) :
    0 < s+l*p-r := by
  have h : l ≤ l*p := Nat.le_mul_of_pos_right l hp
  omega
theorem twoCounters (x y : Nat) (h : x+y=4) :
    x ≥ 2 ∨ y ≥ 2 := by omega
theorem toggle : ∀ a b : Bool, ((a != b) != b) = a := by decide
theorem oddCycle : ∀ a b c d e : Bool,
    ¬ (a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ e ∧ e ≠ a) := by decide
end Operational
#print axioms Operational.commonKey
#print axioms Operational.obstruction
#print axioms Operational.glue
#print axioms Operational.earlyHide
#print axioms Operational.xorGame
#print axioms Operational.triple
#print axioms Operational.properPairs
#print axioms Operational.fairMixture
#print axioms Operational.nextF
#print axioms Operational.nextJ
#print axioms Operational.fraction
#print axioms Operational.interval
#print axioms Operational.reset
#print axioms Operational.phase5
#print axioms Operational.release
#print axioms Operational.twoCounters
#print axioms Operational.toggle
#print axioms Operational.oddCycle

namespace Operational
theorem threeMessages : ∀ a b c : Bool, a = b ∨ b = c ∨ a = c := by decide
theorem quantumThree (p q : Nat) (h : q ≤ p+4*p) : q ≤ 5*p := by omega
theorem clockFour (p q : Nat) (h : q ≤ p+2*p) : q ≤ 3*p := by omega
theorem cyclicFour : ¬ ∃ l : Nat, 2*1 = 3*l := by omega
theorem seven : ∀ j : Fin 7, j.val ≠ 0 →
    ∃ x y : Fin 7, (x.val=0 ∨ x.val=1 ∨ x.val=3) ∧
      (y.val=0 ∨ y.val=1 ∨ y.val=3) ∧ (x.val+7-y.val)%7=j.val := by decide
end Operational
#print axioms Operational.threeMessages
#print axioms Operational.quantumThree
#print axioms Operational.clockFour
#print axioms Operational.cyclicFour
#print axioms Operational.seven
