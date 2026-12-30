import Mathlib.Basic.Real.Basic

/-! Boolean readout of the aggregate of twelve glides. Coordinates a..m
are the answers at 0..12 minus signs. Integer tests clear denominators
of the first and centred second moments on the selected fibre. -/
set_option autoImplicit false
namespace Endpoint

def bit (x : Bool) : ℤ := if x then 1 else 0
def preserves (a b c d e f g h i j k l m : Bool) : Bool :=
  let lin := (bit a-bit m)+10*(bit b-bit l)+44*(bit c-bit k)+
             110*(bit d-bit j)+165*(bit e-bit i)+132*(bit f-bit h)
  let quad := bit a+bit m+8*(bit b+bit l)+26*(bit c+bit k)+
              40*(bit d+bit j)+15*(bit e+bit i)-48*(bit f+bit h)-84*bit g
  lin == 0 && quad == 0

def form (a b c d e f g h i j k l m : Bool) : Bool :=
  (a==c && a==e && a==g && a==i && a==k && a==m &&
   b==d && b==f && b==h && b==j && b==l)

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 8000 in
theorem classification : ∀ a b c d e f g h i j k l m : Bool,
    preserves a b c d e f g h i j k l m = form a b c d e f g h i j k l m := by
  decide +kernel

#print axioms classification
end Endpoint
