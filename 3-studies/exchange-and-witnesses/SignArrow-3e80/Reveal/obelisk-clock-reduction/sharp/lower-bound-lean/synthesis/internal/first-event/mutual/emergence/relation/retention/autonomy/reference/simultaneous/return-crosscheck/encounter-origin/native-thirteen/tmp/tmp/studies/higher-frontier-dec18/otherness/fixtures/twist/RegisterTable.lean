import SmallRegisters

/-! Witnesses for a two-bit register. The kernel checks the two local
recurrences for every command at every return, including initialization.
The search in fifth_bit.py is outside the proof. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Auxiliary
open Joint Return Circuit
set_option maxHeartbeats 50000000
set_option maxRecDepth 12000

def carry (t : Bool) (u v : V) : Bool :=
  (((u.val.testBit 0) ^^ (u.val.testBit 1)) && v.val.testBit 0) ^^
  (t && u.val.testBit 1 && v.val.testBit 1)

theorem sign_law : ∀ t x y, sign (prod t x y) =
    (sign y ^^ sign x ^^ carry t (Two.vis x) (Two.vis y)) := by decide +kernel

theorem unique : ∀ x y, Two.vis x = Two.vis y → sign x = sign y → x = y := by decide

-- Bits 0..15 give a parity of the return, 16..31 the correction
-- to the transport sign, and 32..34 the commands reading that parity.
def masks : List Nat :=
  [0, 17179908454, 0, 0, 8589956522, 25251702374, 25769825706, 26057266602,
   0, 25769843046, 0, 17467332010, 0, 26057283942, 17179891114, 0,
   4294980556, 29812090470, 21474849740, 21764518860, 12884928102, 30064836352, 30064797286, 30071481958,
   12884915148, 30064814762, 30064784332, 21775672934, 13179040716, 30075955882, 21474862694, 30078153676,
   0, 21474875750, 0, 17469551564, 12884923818, 30064823500, 30064793002, 26070640230,
   0, 30064810342, 0, 17186580070, 8884073420, 16927188582, 21474858410, 25783186380,
   0, 21764544870, 17179882444, 0, 13179049386, 30078192844, 25769829990, 30075934122,
   8589947852, 16661767782, 25769817036, 21485999530, 0, 30071495014, 17179895398, 0,
   0, 17179908454, 17179908454, 17179908454, 8589956522, 25251702374, 33851454412, 34101146572,
   8589956522, 34101146572, 25251702374, 33851454412, 8589956522, 33851454412, 34101146572, 25251702374,
   4294980556, 29812090470, 34095257002, 33847530922, 12884928102, 30064836352, 12620411852, 12622377932,
   33853446502, 20968518604, 21216253354, 4042260480, 34097240422, 20962620364, 3776839680, 21212321194,
   4294980556, 33847530922, 29812090470, 34095257002, 34097240422, 21212321194, 20962620364, 3776839680,
   12884928102, 12622377932, 30064836352, 12620411852, 33853446502, 4042260480, 20968518604, 21216253354,
   4294980556, 34095257002, 33847530922, 29812090470, 33853446502, 21216253354, 4042260480, 20968518604,
   34097240422, 3776839680, 21212321194, 20962620364, 12884928102, 12620411852, 12622377932, 30064836352]
def lookup (t : Bool) (a b c : V) :=
  masks[64*t.toNat + 16*a.val + 4*b.val + c.val]!
def parity (k : Nat) (g : G) := k.testBit g.val
def adjust (k : Nat) (g : G) := k.testBit (16+g.val)
def gate (k : Nat) (i : Key) := k.testBit (32+i.val)

theorem certificate : ∀ t a b c, let k := lookup t a b c
    (parity k 0 = false ∧ adjust k 0 = false) ∧
    ∀ (i : Key) (g : G),
      parity k (gmul (mark i) g) = (parity k g ^^ parity k (mark i)) ∧
      adjust k (gmul (mark i) g) = (adjust k g ^^ (gate k i && parity k g) ^^
        carry t (if i = 0 then a else if i = 1 then b else c) (readV a b c (spell g))) := by
  decide +kernel
#print axioms sign_law
#print axioms unique
#print axioms certificate
end TwistStudy.Memory.Auxiliary
