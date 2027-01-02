import Contacts
import Bridge
import Relay
set_option maxHeartbeats 8000000
set_option maxRecDepth 8192
namespace OrderLaw
abbrev Triple := Bool × Bool × Bool
def L : Triple → Triple | (a,b,c) => (a,c,b ^^ (a && c))
def R : Triple → Triple | (a,b,c) => (c ^^ (a && b),b,a)
def d : Triple → Bool | (a,b,_) => a ^^ b
def xy (u : Triple) := R (R (L (L u)))
def yx (u : Triple) := L (L (R (R u)))
def active : Triple → Bool | (a,b,c) => (a && b) || (a && c) || (b && c)
theorem order_test (a b c : Bool) :
    (d (xy (a,b,c)) ^^ d (yx (a,b,c))) = active (a,b,c) ∧
    (active (a,b,c) = true → d (yx (a,b,c)) = (a ^^ c)) := by
  cases a <;> cases b <;> cases c <;> decide
end OrderLaw

namespace Connect
open Cert_Contacts ObeliskDictionary
def response (t : List (Fin 2 → Bool)) :=
  let l := headProfile (braidWord modelD t [0])
  let h := headProfile (braidWord modelD t [1,0])
  (pairD modelD (headProfile t) l ^^ pairD modelD l h).toNat
theorem active_read : case_active.map response = cview_0_list := by decide +kernel
theorem silent_read : case_silent.map response = cview_6_list := by decide +kernel
theorem active_compiled :
    compileNerodeClasses 8 (case_active.map response) tr_fns_cm_0 = ccls_0_list := by decide +kernel
theorem silent_compiled :
    compileNerodeClasses 3 (case_silent.map response) tr_fns_cm_6 = ccls_6_list := by decide +kernel
theorem separation : response alg_xy = 0 ∧ response alg_yx = 1 ∧
    response alg_central = response alg_v0 := by decide +kernel
end Connect

namespace Recovery
open Contact
def changeD (mask : Nat) (s : G) : G :=
  Contact.vertices.map fun (i : Contact.V) => if i == 3 then s[3]! ^^^ mask
    else if mask.testBit i.val then s[i.val]! ^^^ 8 else s[i.val]!
def mask := (Cert_Bridge.read_mask.zipIdx).foldl (fun n p => n + p.1 * 2^p.2) 0
theorem braid_mask : mask = 896 := by decide +kernel
theorem replay : changeD 896 g0 = g3 ∧ uniqueMove (changeD 896 g0) 7 = true :=
  ⟨by decide +kernel, by rw [show changeD 896 g0 = g3 by decide +kernel]; exact step3.1⟩
theorem next : uniqueMove (changeD mask g0) 7 = true := by rw [braid_mask]; exact replay.2
end Recovery
#print axioms Recovery.next
#print axioms OrderLaw.order_test
#print axioms Connect.active_compiled
#print axioms Recovery.replay
