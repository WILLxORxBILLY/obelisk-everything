import Std
namespace Checks
set_option autoImplicit false
-- Telescoping the estimate in Context after multiplication by six.
-- deltas are the two log losses, slope the log z displacement and
-- gain the corresponding increase in C.
theorem attenuation (z k I d e slope gain : Rat)
    (hz : 1 ≤ z) (hk : k ≤ 1) (hi : 0 ≤ I)
    (h1 : d ≤ (z-1)*I) (h2 : (1-k)*I ≤ 2*e)
    (ha : slope ≤ 2*d) (hc : 6*(1+z)*gain ≤ (1-k)*slope) :
    gain ≤ e := by
  have h0 : 0 ≤ 1-k := by grind
  have a := Rat.mul_nonneg h0 hi
  have b := Rat.mul_le_mul_of_nonneg_left (show slope ≤ 2*((z-1)*I) by grind) h0
  have c := Rat.mul_le_mul_of_nonneg_left h2 (show 0 ≤ z-1 by grind)
  by_cases ht : gain ≤ e
  · exact ht
  have := Rat.mul_nonneg (show 0 ≤ z by grind) (show 0 ≤ e by grind)
  have m := Rat.mul_nonneg (show 0 ≤ z by grind) (show 0 ≤ gain-e by grind)
  grind

theorem spectral (n j : Int) :
    j*(j-1)*(n-j)*(n+1-j)-2*(n-2)*(n-1) =
    (j-2)*(n-1-j)*(j*(n+1-j)+n-2) := by grind

theorem square (q a b : Int) :
    q^2-(q+a)^2-(q+b)^2+(q+a+b)^2=2*a*b := by grind

theorem scalar : (7:Nat)*1000 < 90*100 ∧
    2*7^3*100^6 < 33^6*86^2*93 ∧
    2*9^3*100^6 > 34^6*82^2*91 ∧
    (441:Nat)*2*30*10 < 27*10000 ∧
    (441:Nat)*2*29*11 > 27*10000 := by decide

def record (a b mode : Bool) := if mode then false else xor a b
theorem cycle : ∀ a b mode : Bool,
    (record a b mode,record a (!b) mode) =
    if mode then (false,false) else (xor a b, !(xor a b)) := by decide
#print axioms attenuation
#print axioms spectral
#print axioms square
#print axioms scalar
#print axioms cycle
end Checks

namespace Checks
theorem crowded :
    (19:Nat)*10^6 < 4359^2 ∧
    (4:Nat)*513*4359^512 < 3*4418^512 ∧
    (3:Nat)*4418*1999^2 < 4*4410*2000^2 := by decide +kernel

theorem opposite (x y u v : Nat) (hx : y ≤ x) (hu : v ≤ u) :
    x*v+y*u ≤ x*u+y*v := by
  obtain ⟨s,rfl⟩ := Nat.exists_eq_add_of_le hx
  obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hu
  have : 0 ≤ s*t := Nat.zero_le _
  grind

theorem twoReveals (x y a b : Rat) (hx : 0 < x) (hy : 0 < y)
    (h : x*y*(1-a) = x*y*(1-b)) : a = b := by
  have p := Rat.mul_pos hx hy
  grind
#print axioms crowded
#print axioms opposite
#print axioms twoReveals
end Checks

namespace Checks
def Lnum : Nat := 4410*2000^2
def Lden : Nat := 4418*1999^2
theorem repairs :
    (82:Nat)*1000^3*Lden < Lnum*4418^3 ∧
    (19:Nat)*1000^2*Lden < Lnum*4418^2 ∧
    (100:Nat)*18*1000^2*Lden < 93*Lnum*4418^2 ∧
    (93*4418+7*4359)*Lden < 100*4418*Lnum := by
  unfold Lnum Lden
  decide +kernel
#print axioms repairs
end Checks
