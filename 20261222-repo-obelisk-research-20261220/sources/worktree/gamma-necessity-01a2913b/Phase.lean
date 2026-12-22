import Std
set_option autoImplicit false
namespace Phase
-- Toggling d links, precisely one already present. sigma is a correction
-- lifted from the GF(2) coefficients. d is odd so 3-d is even.
theorem tick (k l d sigma tau : Int) (count : l = k + d - 2)
    (correction : (tau - sigma - (3-d)) % 4 = 0) :
    (l + tau) % 4 = (k + sigma + 1) % 4 := by omega
theorem sign (d : Int) (odd : d % 2 = 1) :
    (-(3-d)) % 4 = (3-d) % 4 := by omega
theorem complement (n m a b : Nat) (na : n < 4) (ma : m < 4)
    (aa : a < 2) (ba : b < 2) (shared : n % 2 = m % 2)
    (stored : (n+a)%4 = (m+b)%4) : n=m ∧ a=b := by omega
theorem cost (u v e k : Nat) (imbalance : u = v + 15)
    (crossings : e = 2*k) (singleton : 3 ≤ 2*v+e) : 19 ≤ u+v+e := by omega
#print axioms tick
#print axioms sign
#print axioms complement
#print axioms cost
end Phase
