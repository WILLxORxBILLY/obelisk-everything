import Std
import Std.Tactic.BVDecide
set_option maxHeartbeats 5000000
namespace Forced
theorem collision0 (x b0 b1 : Bool) :
    (((x != x) || b0) &&
      ((x != x) || (b0 != b1)) &&
      (b1 || (x != x))) = false := by bv_decide
#print axioms collision0
theorem collision1 (x b0 b1 b2 b3 b4 b5 b6 b7 b8 b9 b10 b11 b12 b13 b14 b15 b16 : Bool) :
    ((b3 || b0) &&
      (b12 || (x != x)) &&
      (b7 || (x != x)) &&
      (b1 || ((b0 != b7) != b9)) &&
      (b4 || (b9 != b11)) &&
      ((x != x) || (b3 != b5)) &&
      (b2 || (b5 != b14)) &&
      ((((b5 != b11) != b12) != b14) || ((b1 != b9) != b10)) &&
      (b8 || b6) &&
      (b15 || (x != x)) &&
      ((((((b8 != b9) != b10) != b11) != b12) != b13) || (x != x)) &&
      ((b13 != b16) || (x != x)) &&
      ((b11 != b14) || ((((b4 != b7) != b9) != b14) != b15)) &&
      (((((b5 != b11) != b12) != b14) != b16) || ((((b1 != b9) != b10) != b12) != b13)) &&
      (((b7 != b8) != b9) || (((((((b1 != b2) != b9) != b10) != b11) != b12) != b13) != b14)) &&
      ((((b7 != b9) != b14) != b15) || ((b6 != b12) != b13)) &&
      ((x != x) || ((b0 != b2) != b14)) &&
      (((b11 != b12) != b16) || ((b6 != b9) != b10)) &&
      (b16 || (((((((b1 != b3) != b9) != b10) != b11) != b12) != b13) != b14)) &&
      ((b14 != b15) || (b2 != b3)) &&
      (((((((b4 != b6) != b11) != b12) != b13) != b14) != b15) || (x != x)) &&
      (((b4 != b14) != b15) || (b9 != b10)) &&
      (((((b1 != b10) != b11) != b12) != b13) || (b0 != b8))) = false := by bv_decide
#print axioms collision1
theorem collision2 (b0 b1 b2 b3 b4 b6 b7 b8 b9 b10 b11 b12 b13 b14 b15 b16 b17 b18 b19 b20 b21 b22 b23 b24 b25 : Bool) :
    (((((b9 != b11) != b15) != b19) == false) &&
      ((((b1 != b2) != b7) != b8) == false) &&
      ((((b3 != b4) != b6) != b8) == false) &&
      ((((b0 != b1) != b9) != b11) == true) &&
      ((((b9 != b10) != b13) != b14) == false) &&
      ((((b1 != b2) != b12) != b14) == false) &&
      ((((b0 != b3) != b9) != b15) == true) &&
      ((((b9 != b10) != b17) != b18) == false) &&
      ((((b3 != b4) != b16) != b18) == false) &&
      ((((b19 != b20) != b21) != b22) == false) &&
      ((((b3 != b6) != b16) != b22) == false) &&
      ((((b19 != b20) != b23) != b24) == false) &&
      ((((b1 != b7) != b12) != b24) == false) &&
      ((((b19 != b21) != b23) != b25) == false) &&
      ((((b9 != b13) != b17) != b25) == true)) = false := by bv_decide
#print axioms collision2
end Forced
