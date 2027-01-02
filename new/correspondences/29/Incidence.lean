import Std
namespace Incidence
open Lean.Grind
-- Each hypothesis is one transported basis, in incidence.py order.
theorem collapse {R : Type} [CommRing R]
    (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 t : R)
    (b1 : x2 + x4 + x18 = t)
    (b2 : x0 + x6 + x22 = t)
    (b5 : x3 + x9 + x18 = t)
    (b7 : x1 + x11 + x26 = t)
    (b8 : x0 + x14 + x20 = t)
    (b9 : x1 + x14 + x25 = t)
    (b10 : x3 + x19 + x20 = t)
    (b11 : x2 + x19 + x25 = t)
    (b14 : x7 + x8 + x22 = t)
    (b15 : x5 + x10 + x26 = t)
    (b16 : x4 + x13 + x16 = t)
    (b17 : x5 + x13 + x24 = t)
    (b18 : x7 + x16 + x23 = t)
    (b19 : x6 + x23 + x24 = t)
    (b20 : x9 + x15 + x17 = t)
    (b21 : x8 + x15 + x21 = t)
    (b22 : x10 + x17 + x27 = t)
    (b23 : x11 + x21 + x27 = t)
    -- u uses b2, b5, b7, b8, b11, b17, b18, b21, b22
    -- v uses b1, b9, b10, b14, b15, b16, b19, b20, b23
    : 2 * (x0 - x4) = 0 := by
  grind
#print axioms collapse
end Incidence
