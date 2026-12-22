import Witness
set_option autoImplicit false
namespace Occurrence
open Four
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

def bit (a t : Idx) : Nat := (D a t).toNat
def code (a : Idx) := 8 * bit a 1 + 4 * bit a 2 + 2 * bit a 12 + bit a 24
def recover : Nat → Idx × Idx
  | 0 => (4,39)   | 1 => (5,38)   | 2 => (7,36)   | 3 => (6,37)
  | 4 => (20,23)  | 5 => (53,54)  | 6 => (52,55)  | 7 => (21,22)
  | 8 => (12,47)  | 9 => (14,45)  | 10 => (15,44) | 11 => (13,46)
  | 12 => (28,31) | 13 => (29,30) | 14 => (60,63) | 15 => (61,62)
  | _ => (0,0)

theorem allCodes : ∀ k : Fin 16, let p := recover k.val
    p.1 < p.2 ∧ code p.1 = k.val ∧ code p.2 = k.val ∧
    D p.1 p.2 = (!D p.1 1) ∧ ∀ t, diff D p.1 p.2 t = F t := by decide +kernel

theorem exhaustive : ∀ a b : Idx, a < b → (∀ t, diff D a b t = F t) →
    recover (code a) = (a,b) ∧ code a = code b ∧ code a < 16 ∧
    D a b = (!D a 1) := by decide +kernel

#print axioms exhaustive
#print axioms allCodes
end Occurrence
