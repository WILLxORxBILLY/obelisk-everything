/-! # Three planes, finite part. Lean 4.15.0, core only. Agent-written (framework session), Dec 28, 2026.
A profile on r planes = r digits in base 4: 0 neither, 1 x, 2 j, 3 y (as `EllisThree.lean`). Charged = not neither on an odd number of planes.
The places of the frame = the charged items with only x digits: the charged members of a full silent set. -/
namespace ThreeFinite
def dig (u i : Nat) : Nat := u / 4 ^ i % 4
def B (r u v : Nat) : Bool := (List.range r).foldl (fun s i => xor s (dig u i != 0 && dig v i != 0 && dig u i != dig v i)) false
def q (r u : Nat) : Bool := (List.range r).foldl (fun s i => xor s (dig u i != 0)) false
def onAll (r u : Nat) : Bool := (List.range r).all fun i => dig u i != 0
def places (r : Nat) : List Nat := (List.range (4 ^ r)).filter fun u => q r u && (List.range r).all fun i => dig u i == 0 || dig u i == 1
/-- **1. An item on every plane is charged exactly when the number of planes is odd.** So a charged joint item needs an odd number of planes. -/
theorem joint_charge : ([1, 2, 3, 4, 5].all fun r => (List.range (4 ^ r)).all fun u => !onAll r u || q r u == (r % 2 == 1)) = true := by decide +kernel
/-- items other to exactly two places -/
def joins2 (r e : Nat) : Bool := ((places r).filter fun p => B r e p).length == 2
/-- **2. A charged item that joins exactly two places exists on three planes, and on no other number from 1 to 5.** -/
theorem charged_edge_only_on_three : ([1, 2, 3, 4, 5].map fun r => (List.range (4 ^ r)).any fun e => q r e && joins2 r e) = [false, false, true, false, false] := by decide +kernel
/-- **3. On 3, 4 and 5 planes, any two places have a charged item other to both:** with `ThreeForced.swap_places`, the turns of the frame carry
any place to any other, so choosing some of the places and not others singles them out. -/
theorem places_exchangeable : ([3, 4, 5].all fun r => (places r).all fun p => (places r).all fun p' =>
    p == p' || (List.range (4 ^ r)).any fun a => q r a && B r a p && B r a p') = true := by decide +kernel
/-- on two planes no charged item is other to both places, so `swap_places` has nothing to turn by -/
theorem none_on_two : ((List.range 16).all fun a => !(q 2 a && B 2 a 1 && B 2 a 4)) = true ∧ places 2 = [1, 4] := by decide
/-- **4. With an uncharged joint item on two planes, firing makes an uncharged item other to both places.** Start: j·, x·, ·j, ·x and xx.
xx with j· gives yx; with ·j, yy; with x·, jy; with ·x, jj. jj is uncharged and other to x· and ·x. -/
theorem uncharged_joint_on_two : q 2 5 = false ∧ B 2 5 2 = true ∧ Nat.xor 5 2 = 7 ∧ B 2 7 8 = true ∧ Nat.xor 7 8 = 15 ∧ B 2 15 1 = true ∧ Nat.xor 15 1 = 14 ∧
    B 2 14 4 = true ∧ Nat.xor 14 4 = 10 ∧ q 2 10 = false ∧ B 2 10 1 = true ∧ B 2 10 4 = true := by decide
end ThreeFinite
#print axioms ThreeFinite.joint_charge
#print axioms ThreeFinite.charged_edge_only_on_three
#print axioms ThreeFinite.places_exchangeable
#print axioms ThreeFinite.none_on_two
#print axioms ThreeFinite.uncharged_joint_on_two
