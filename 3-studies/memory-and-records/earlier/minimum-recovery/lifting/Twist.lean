import Four

set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

namespace CommonProbe
open Four

abbrev Profile := BitVec 10

/-- Coordinates are the actual readings at ten original probes. -/
def pack (i : Idx) : Nat :=
  (D i 1).toNat + 2 * (D i 2).toNat + 4 * (D i 4).toNat +
    8 * (D i 5).toNat + 16 * (D i 6).toNat + 32 * (D i 8).toNat +
    64 * (D i 9).toNat + 128 * (D i 12).toNat +
    256 * (D i 16).toNat + 512 * (D i 20).toNat

def row (i : Idx) : Profile := BitVec.ofNat 10 (pack i)
def firstTriple : Profile := 992
def secondTriple : Profile := 512

def exchange (x : Profile) : Profile :=
  if x = firstTriple then secondTriple
  else if x = secondTriple then firstTriple else x

theorem exchange_twice (x : Profile) : exchange (exchange x) = x := by
  have ne : firstTriple ≠ secondTriple := by decide
  by_cases a : x = firstTriple
  · subst x
    simp [exchange, Ne.symm ne]
  · by_cases b : x = secondTriple
    · subst x
      simp [exchange, Ne.symm ne]
    · simp [exchange, a, b]

def alternative (x y : Profile) : Profile :=
  exchange (exchange x ^^^ exchange y)

theorem alternative_assoc (x y z : Profile) :
    alternative (alternative x y) z = alternative x (alternative y z) := by
  simp only [alternative, exchange_twice, BitVec.xor_assoc]

theorem alternative_comm (x y : Profile) : alternative x y = alternative y x := by
  rw [alternative, alternative, BitVec.xor_comm]

theorem exchange_zero : exchange 0#10 = 0#10 := by decide

theorem alternative_unit (x : Profile) : alternative x 0 = x := by
  change exchange (exchange x ^^^ exchange 0#10) = x
  rw [exchange_zero,BitVec.xor_zero,exchange_twice]

theorem alternative_self (x : Profile) : alternative x x = 0 := by
  unfold alternative
  rw [BitVec.xor_self]
  exact exchange_zero

theorem zero_name : row 0 = 0#10 := by decide

theorem untouched_two : ∀ a b : Idx,
    (row a ^^^ row b) ≠ firstTriple ∧ (row a ^^^ row b) ≠ secondTriple := by
  decide +kernel

theorem untouched_one (a : Idx) : exchange (row a) = row a := by
  have h := untouched_two a 0
  rw [zero_name,BitVec.xor_zero] at h
  simp [exchange,h.1,h.2]

theorem same_two (a b : Idx) : alternative (row a) (row b) = row a ^^^ row b := by
  have h := untouched_two a b
  rw [alternative,untouched_one,untouched_one]
  simp [exchange,h.1,h.2]

def probe8 (x : Profile) : Bool := x.getLsbD 5

theorem probe_is_original : ∀ i : Idx, probe8 (row i) = D i 8 := by
  decide +kernel

theorem triple_codes :
    row 1 ^^^ row 4 ^^^ row 5 = firstTriple ∧
    row 1 ^^^ row 4 ^^^ row 6 = secondTriple := by decide +kernel

theorem fails_lift :
    let x := row 1 ^^^ row 4
    let y := row 5
    probe8 (alternative x y) = false ∧ xor (probe8 x) (probe8 y) = true := by
  decide +kernel

#print axioms alternative_assoc
#print axioms alternative_comm
#print axioms alternative_unit
#print axioms alternative_self
#print axioms untouched_two
#print axioms same_two
#print axioms probe_is_original
#print axioms fails_lift
end CommonProbe
