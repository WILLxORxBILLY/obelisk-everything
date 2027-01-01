import Undo

namespace Live
open Nine Paired Undo
set_option autoImplicit false
set_option maxHeartbeats 16000000
set_option maxRecDepth 8192

/-- Input newest event first. A genuine refusal is part of the prefix. -/
def hits (w : List Nat) := w.reverse.filter (fun i => i != 4)
def odd (w : List Nat) := (List.range 4).filter (fun a => (hits w).count a % 2 == 1)
def charge (w : List Nat) := predicted (hits w)
def target (u : Bool) (w : List Nat) := (hits w).foldl (fun z i => mul z (chosen u i)) original
def ordered (u : Bool) (w : List Nat) :=
  (odd w).foldl (fun z i => mul z (chosen u i)) (scalar false)
def shown (u : Bool) (w : List Nat) :=
  mul (mul (mul (rev (witness u)) (target u w)) (rev (ordered u w))) (chosen u 0)

theorem true_read (u : Bool) :
    allNodes.all (fun w => shown u w == scalar (charge w) &&
      (target u w).1 == grades w) = true := by
  cases u <;> decide

def seen (w : List Nat) := (grades w, charge w)
def width (L : List (List Nat)) :=
  let v := L.map seen
  (v.eraseDups.map fun x => v.count x).foldl max 0

theorem with_charge :
    width allNodes = 43 ∧ (List.range 10).map (fun i => width (layer orders i)) =
      [1,1,2,3,4,4,8,6,14,28] := by decide

theorem refusal :
    (layer orders 4).all (fun w => seen w == seen (4::w) &&
      allNodes.contains (4::w) && w != (4::w)) = true := by decide

end Live
#print axioms Live.true_read
#print axioms Live.with_charge
#print axioms Live.refusal
