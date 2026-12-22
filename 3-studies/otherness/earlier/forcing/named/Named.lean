import RecoveryForcing
import ObeliskV6.Bridges.DistinctionGroup

/-!
Recover the two actual exchanges as actions on names.  The two signed
crossings are not themselves these actions.  This uses the v6 choice of
names for the charge table.  All calibrated crossing orientations work.
-/
namespace Forcing.Named
open ObeliskV6.Cocycles.Z2xZ2
open ObeliskV6.Bridges.RefinementTable
open ObeliskV6.Bridges.DistinctionGroup

def liftName (n : Name) : Signed := (false, toG n)

/-- The same reversal, restricted to one of the two response classes. -/
def exchange (k : G) (answer : Bool) (a : G) : G :=
  if chiB k a == answer then add k a else a

theorem recovered {F H : Signed → Signed} (hf : AroundX F) (hh : AroundZ H)
    (n : Name) :
    let k := (F Z).2
    let s := (F (H (F (liftName n)))).2
    s = toG (onIs n) ∧ add k s = toG (onBoth n) ∧
    exchange k true (toG n) = toG (onIs n) ∧
    exchange k false (toG n) = toG (onBoth n) := by
  rcases (classify F).mp hf with rfl | rfl <;>
    rcases (classifyZ H).mp hh with rfl | rfl <;>
    cases n <;> exact ⟨rfl, rfl, rfl, rfl⟩

/-- The rail interchange and the common answer reversal on two responses. -/
theorem by_reversal (n : Name) :
    let a := toG n
    (a.2, a.1) = toG (onIs n) ∧
    (!a.2, !a.1) = toG (onBoth n) ∧
    (!a.1, !a.2) = toG (onBoth (onIs n)) := by
  cases n <;> exact ⟨rfl, rfl, rfl⟩

/-- The second exchange can never be multiplicative on the charge group. -/
theorem obstruction (f : G → G) (hom : ∀ a b, f (add a b) = add (f a) (f b)) :
    f (toG .neither) ≠ toG (onBoth .neither) := by
  intro e
  have k := hom (toG .neither) (toG .neither)
  change f (toG .neither) = add (f (toG .neither)) (f (toG .neither)) at k
  rw [e] at k
  contradiction

/-- The unmarked table permits moving the very charge that defines the split. -/
theorem unmarked :
    ∃ p : G → G, (∀ a, p (p a) = a) ∧ p zero = zero ∧ p gXZ ≠ gXZ ∧
      ∀ a b, chiB (p a) (p b) = chiB a b := by
  refine ⟨fun a => (a.1, a.2 ^^ a.1), ?_,rfl,by decide,?_⟩
  · rintro ⟨(_|_),(_|_)⟩ <;> rfl
  · rintro ⟨(_|_),(_|_)⟩ ⟨(_|_),(_|_)⟩ <;> rfl
end Forcing.Named
#print axioms Forcing.Named.recovered
#print axioms Forcing.Named.by_reversal
#print axioms Forcing.Named.obstruction
#print axioms Forcing.Named.unmarked
