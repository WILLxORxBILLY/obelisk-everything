import Std

/-! Integer certificates for COHERENT. General discrimination, symmetry
and the Hilbert space proof are in the accompanying text. -/
namespace Coherent

theorem ranks (p n : Nat) (dim : p+n=16) (tr : 15*p=9*n) :
    p=6 ∧ n=10 := by omega

theorem spectrum (a b c : Nat) (dim : a+b+c=120)
    (tr : 9*a=3*b+15*c)
    (tr2 : 81*a+9*b+225*c=7560) : a=45 ∧ b=60 ∧ c=15 := by omega

theorem weightedTrace (h z : Int) :
    (120-119*h-9*z) + 44*(h-9*z) + 60*(h+3*z) + 15*(h+15*z) = 120 := by omega

-- Squared deviations from unit Gram spectrum near h = 1-e.
theorem deviation (e z : Int) :
    7*((119*e-9*z)^2 + 44*(-e-9*z)^2 + 60*(-e+3*z)^2 + 15*(-e+15*z)^2) =
    98880*e^2 + 1080*(7*z-e)^2 := by
  grind

-- Mass = total denominator, occ = occupied branch mass.
theorem hiddenSign (mass occ goodHit goodMiss pass : Nat)
    (hit : goodHit ≤ occ) (miss : 120*goodMiss+occ ≤ mass)
    (stat : 2*pass = mass+goodHit+goodMiss) :
    240*pass ≤ 121*mass+119*occ := by omega

-- Original input misses are dominated by 16² times twirled misses.
theorem unscreened (mass occ pass missing : Nat)
    (cap : 240*pass ≤ 121*mass+119*occ)
    (pinch : missing+256*occ ≤ 256*mass) :
    119*missing + 61440*pass ≤ 61440*mass := by omega

theorem joint (f c s h p N : Nat) (mass : f+c+s=h) (ht : h ≤ N)
    (score : 34560*p ≤ 34560*f + 288*c + 256*s + 135*(N-h)) :
    256*p ≤ 255*h + N ∧ 120*p ≤ 119*f+N := by omega

#print axioms joint
#print axioms ranks
#print axioms spectrum
#print axioms weightedTrace
#print axioms deviation
#print axioms hiddenSign
#print axioms unscreened
end Coherent
