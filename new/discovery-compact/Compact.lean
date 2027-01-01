import Std
namespace Compact

def share (u v p q : Bool) := (u ^^ q) && (v ^^ p)

theorem corrected (u v p q : Bool) (disjoint : (u && v) = false) :
    (share u v p q ^^ (p && q)) = ((u && p) ^^ (v && q)) := by
  cases u <;> cases v <;> cases p <;> cases q <;> simp_all [share]

-- The same product can repair *both* overlaps if both corrections are available.
theorem general (u v p q : Bool) :
    (share u v p q ^^ (p && q) ^^ (u && v)) = ((u && p) ^^ (v && q)) := by
  cases u <;> cases v <;> cases p <;> cases q <;> decide

-- One gate contributes at most two state/request terms after taking the mixed difference.
def gate (a b c d : Bool) := (a ^^ c) && (b ^^ d)
theorem mixed (a b c d e f g h : Bool) :
    (gate a b c d ^^ gate a b g h ^^ gate e f c d ^^ gate e f g h) =
       (((a ^^ e) && (d ^^ h)) ^^ ((b ^^ f) && (c ^^ g))) := by
  cases a <;> cases b <;> cases c <;> cases d <;>
    cases e <;> cases f <;> cases g <;> cases h <;> decide

-- Test two vectors of a common subspace. Combine them if each is
-- unavailable at only one endpoint. No basis or order is assumed.
variable {V : Type} (add : V → V → V) (A B C : V → Prop)
theorem extend (a b : V) (ha : C a) (hb : C b)
    (hc : ∀ x y, C x → C y → C (add x y))
    (la : ∀ x y, A (add x y) → A y → A x)
    (lb : ∀ x y, B (add x y) → B x → B y)
    (na : ¬ A a) (nb : ¬ B b) :
    ∃ z, C z ∧ ¬ A z ∧ ¬ B z := by
  by_cases h : B a
  · by_cases k : A b
    · exact ⟨add a b, hc a b ha hb, fun e => na (la a b e k), fun e => nb (lb a b e h)⟩
    · exact ⟨b, hb, k, nb⟩
  · exact ⟨a, ha, na, h⟩
end Compact
#print axioms Compact.corrected
#print axioms Compact.general
#print axioms Compact.mixed
#print axioms Compact.extend
