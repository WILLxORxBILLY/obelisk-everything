import Access
import ObeliskV6.Bridges.RefinementTable

/-! The native pairing. p and q are drawn independently of the chosen
settings in the sense that the same table of possible probe pairs is tested
at every setting. They may be arbitrarily correlated with one another. -/
set_option autoImplicit false
namespace SharedProbe.Charge
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable Recursive
instance (P : G → Prop) [DecidablePred P] : Decidable (∀ x, P x) :=
  decidable_of_iff (∀ a b : Bool, P (a,b)) ⟨fun h ⟨a,b⟩ => h a b,fun h a b => h (a,b)⟩
instance (P : G → Prop) [DecidablePred P] : Decidable (∃ x, P x) :=
  decidable_of_iff (∃ a b : Bool, P (a,b))
    ⟨fun ⟨a,b,h⟩ => ⟨(a,b),h⟩,fun ⟨⟨a,b⟩,h⟩ => ⟨a,b,h⟩⟩

abbrev read (p q x y : G) := cross chiB p q x y
def reversed (p q x y : G) := xor (read p q x y) (read p q y x)

theorem difference (p q x y : G) :
    reversed p q x y = chiB (add x y) (add p q) := by
  revert p q x y
  decide +kernel

/-- Two swaps of distinct nonzero questions recover both bits of the
probe difference. Neither comparison uses a repeated question. -/
theorem two_swaps (p q : G) :
    (reversed p q gX gXZ, reversed p q gZ gXZ) = ((add p q).2,(add p q).1) := by
  revert p q
  decide

theorem symmetry_iff (p q : G) : Sym (read p q) ↔ p = q := by
  unfold Sym
  revert p q
  decide +kernel

theorem active_only (p q : G) :
    read p q gX gXZ = read p q gXZ gX ∧ read p q gZ gXZ = read p q gXZ gZ ↔ p = q := by
  revert p q
  decide

theorem no_single_reversal (x y : G) :
    ∃ p q, p ≠ q ∧ read p q x y = read p q y x := by
  revert x y
  decide +kernel

def hit (p q x : G) := (read p q x x).toNat
def tests (p q : G) := hit p q gX + hit p q gZ + hit p q gXZ

theorem count (p q : G) : tests p q = 2 * (decide (p ≠ q)).toNat := by
  revert p q
  decide

/-- Arbitrary multiset of possible probe pairs, with arbitrary repetitions. -/
theorem population (rows : List (G × G)) :
    (rows.map (fun z => tests z.1 z.2)).sum =
      2 * (rows.filter (fun z => decide (z.1 ≠ z.2))).length := by
  induction rows with
  | nil => rfl
  | cons p tail ih =>
    rw [List.map_cons,List.sum_cons,ih,count]
    by_cases e : p.1 = p.2
    · simp [List.filter,e]
    · simp [List.filter,e,Nat.mul_add,Nat.add_comm]

/-- The full two-answer histogram at the chosen settings. One trial for
each p, the second probe is q=p+shift. Zero shift always matches.
Any nonzero shift never matches. -/
def outputs (shift x y : G) (r s : Bool) :=
  (allG.filter fun p => decide ((chiB x p,chiB y (add p shift)) = (r,s))).length

theorem distinct_questions_blind (shift x y : G) (ne : x ≠ y) (r s : Bool) :
    outputs shift x y r s = outputs zero x y r s := by
  revert shift x y
  cases r <;> cases s <;> decide +kernel

theorem never_shared (shift : G) (ne : shift ≠ zero) (p : G) : p ≠ add p shift := by
  revert shift
  revert p
  decide

/-- A common question detects the entire discrepancy on a suitable axis. -/
theorem detects_shift (shift : G) (ne : shift ≠ zero) :
    ∃ x, x ≠ zero ∧ ∀ p, read p (add p shift) x x = true := by
  revert shift
  decide

end SharedProbe.Charge
#print axioms SharedProbe.Charge.difference
#print axioms SharedProbe.Charge.two_swaps
#print axioms SharedProbe.Charge.symmetry_iff
#print axioms SharedProbe.Charge.active_only
#print axioms SharedProbe.Charge.no_single_reversal
#print axioms SharedProbe.Charge.count
#print axioms SharedProbe.Charge.population
#print axioms SharedProbe.Charge.distinct_questions_blind
#print axioms SharedProbe.Charge.never_shared
#print axioms SharedProbe.Charge.detects_shift
