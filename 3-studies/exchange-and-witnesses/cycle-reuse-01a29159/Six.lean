set_option maxHeartbeats 1600000
namespace Six
-- On 0000, the four units, the six pairs, and 1111, specify the
-- values of an invariant operand by its constant, linear and common cross bits.
def pair (a i j q : Bool) := a ^^ i ^^ j ^^ q
def full (a i j k l : Bool) := a ^^ i ^^ j ^^ k ^^ l
def coeff (a i j q b r s t : Bool) :=
  (a && b) ^^ ((a ^^ i) && (b ^^ r)) ^^ ((a ^^ j) && (b ^^ s)) ^^
    (pair a i j q && pair b r s t)
theorem keep (a i j k l q b r s u v t : Bool)
    (h12 : coeff a i j false b r s false = false)
    (h34 : coeff a k l false b u v false = false)
    (h1 : coeff a i k q b r u t = coeff a i l q b r v t)
    (h2 : coeff a j k q b s u t = coeff a j l q b s v t) :
    (full a i j k l && full b r s u v) =
    ((a && b) ^^ ((a ^^ i) && (b ^^ r)) ^^ ((a ^^ j) && (b ^^ s)) ^^
      ((a ^^ k) && (b ^^ u)) ^^ ((a ^^ l) && (b ^^ v))) := by
  revert a i j k l q b r s u v t
  decide +kernel
#print axioms keep
end Six
