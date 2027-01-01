import Rollback
import Fibres

namespace Transfer
open Eight
set_option maxRecDepth 30000
set_option maxHeartbeats 35000000

def cuts : List Route :=
  (routes.flatMap fun w => (List.range 10).map fun k => (issue w).take k).eraseDups

def gradeEnd (u : Route) := u.foldl nextGrade 128
def coincident : List Route := cuts.filter fun u => gradeEnd u == 128

def seen (bank : Bool) (w : Route) := (service bank (target bank) w).1

-- Only a *late* flip after the completed service is permitted here.
-- An adversary may choose no flip, including on a positive completion.
def chosen (bank : Bool) (w : Route) :=
  let x := seen bank w
  twist x (w.length == 9 && x.2)

def facts (b : Bool) :=
  let signs := cuts.map (seen b)
  [signs.count (128,false), signs.count (128,true),
    (signs.eraseDups.map signs.count).foldl max 0,
    (coincident.filter (fun w => w.length != 9)).length]

theorem size :
    cuts.length = 231 ∧ coincident.length = 59 ∧ coincident.Nodup := by decide +kernel

theorem allSame (b : Bool) :
    (coincident.all (fun w => chosen b w == ((128,false) : W))) = true := by
  cases b <;> decide +kernel

theorem cleanPeak (b : Bool) : facts b = [43,16,43,15] := by
  cases b <;> decide +kernel

theorem priceSigned (b : Bool) {m : Nat} (enc : Route → Fin m)
    (recover : W → Fin m → Route)
    (ok : ∀ x ∈ coincident, recover (chosen b x) (enc x) = x) : 59 ≤ m := by
  have enough : ∀ w ∈ coincident, recover (128,false) (enc w) = w := by
    intro w hw
    have pair : chosen b w = (128,false) := by
      simpa using (List.all_eq_true.mp (allSame b)) w hw
    rw [← pair,ok w hw]
  have lo := price coincident size.2.2 enc (recover (128,false)) enough
  rwa [size.2.1] at lo

theorem noFive (b : Bool) (enc : Route → Fin 32) (recover : W → Fin 32 → Route) :
    ¬ ∀ w ∈ coincident, recover (chosen b w) (enc w) = w := by
  intro ok
  have h := priceSigned b enc recover ok
  omega

end Transfer
#print axioms Transfer.size
#print axioms Transfer.allSame
#print axioms Transfer.cleanPeak
#print axioms Transfer.priceSigned
#print axioms Transfer.noFive
