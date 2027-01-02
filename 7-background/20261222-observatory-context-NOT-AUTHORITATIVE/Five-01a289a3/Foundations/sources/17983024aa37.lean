import Obelisk
namespace Nonlinear
 theorem no_sign (a b c d : Int) (h1 : a+b=0) (h2 : a+c=0) (h3 : a+d=0) (h4 : a=1 ∨ a= -1) (h5 : b+c=0) : False := by
  omega
#print axioms no_sign
#print axioms Obelisk.recovery_iff_constant_on_fibres
end Nonlinear
