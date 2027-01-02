/-! # Unrolled by twos: what the bare register gives in place of an endless net. Lean 4.15.0, core only.
Agent-written (framework session), Dec 28, 2026. Unroll a small net keeping, for each edge outside a tree, only whether a
route used it an odd number of times (`RouteByTwos.by_twos`). A place is (small place, bits). Edge i of the small net joins
(a, h) and (c, h xor vol i). -/
namespace TwoCover
/-- edges of the small net: (a, c, vol) -/
abbrev Small := List (Nat × Nat × Nat)
/-- two places joined by three edges: the small net of the honeycomb -/
def theta : Small := [(0,1,0), (0,1,1), (0,1,2)]
/-- the tetrahedron; edges 3, 4, 5 are outside the tree 0, 1, 2 -/
def tetra : Small := [(0,1,0), (0,2,0), (0,3,0), (1,2,1), (2,3,2), (3,1,4)]
/-- a place is a * H + h -/
def nbrs (N : Small) (H x : Nat) : List Nat := N.flatMap fun (a, c, vol) =>
  (if x / H == a then [c * H + Nat.xor (x % H) vol] else []) ++ (if x / H == c then [a * H + Nat.xor (x % H) vol] else [])
/-- closed walks of k steps from x that never step straight back -/
def walks (N : Small) (H : Nat) (x : Nat) : Nat → List (List Nat)
  | 0 => [[x]]
  | k+1 => (walks N H x k).flatMap fun w => match w with
      | [] => []
      | [u] => (nbrs N H u).map fun v => [v, u]
      | u :: p :: r => ((nbrs N H u).filter fun v => v != p).map fun v => v :: u :: p :: r
def closed (N : Small) (H x k : Nat) : Nat := ((walks N H x k).filter fun w => w.head? == some x &&
  (match w.reverse with | _ :: s :: _ => w.getD 1 0 != s | _ => true)).length
def share (N : Small) (H x y : Nat) : Nat := ((nbrs N H x).filter fun v => (nbrs N H y).contains v).length
/-- reach from 0 by n steps -/
def reach (N : Small) (H : Nat) : Nat → List Nat
  | 0 => [0]
  | n+1 => let r := reach N H n; (r ++ r.flatMap (nbrs N H)).eraseDups
/-! ## 1. The honeycomb's small net, unrolled by twos, is the cube -/
def iso : List Nat := [0, 3, 5, 6, 1, 2, 4, 7]
def bitsOne (n : Nat) : Bool := n == 1 || n == 2 || n == 4
theorem theta_is_cube : iso.eraseDups.length = 8 ∧
    ((List.range 8).all fun x => (nbrs theta 4 x).length == 3 && (nbrs theta 4 x).eraseDups.length == 3 && (nbrs theta 4 x).all fun y => bitsOne (Nat.xor (iso.getD x 0) (iso.getD y 0))) = true := by
  decide
/-- each two places of it share 0 or 2 neighbours, so passing whole lists closes there (`Switch.closes_iff`, `neighbours`) -/
theorem theta_shares : ((List.range 8).all fun x => (List.range 8).all fun y => x == y || share theta 4 x y == 0 || share theta 4 x y == 2) = true := by decide
/-! ## 2. The tetrahedron, unrolled by twos: 32 places, three edges at each, all joined -/
theorem tetra_net : ((List.range 32).all fun x => (nbrs tetra 8 x).length == 3 && (nbrs tetra 8 x).eraseDups.length == 3 &&
    (nbrs tetra 8 x).all fun y => (nbrs tetra 8 y).contains x) = true ∧ (reach tetra 8 6).length = 32 := by decide +kernel
/-- **no loop shorter than six edges, and three loops of six edges at each place** (each walked two ways) -/
theorem tetra_loops : ((List.range 32).all fun x => closed tetra 8 x 3 == 0 && closed tetra 8 x 4 == 0 && closed tetra 8 x 5 == 0 &&
    closed tetra 8 x 6 == 6) = true := by decide +kernel
/-- **each two places share at most one neighbour, and some share one: passing whole lists does not close here** -/
theorem tetra_shares : ((List.range 32).all fun x => (List.range 32).all fun y => x == y || share tetra 8 x y ≤ 1) = true ∧
    share tetra 8 0 (nbrs tetra 8 (nbrs tetra 8 0).head!).getLast! = 1 := by decide +kernel
/-- a half of a six-edge loop has three edges: an odd number, so it is charged (step 23) -/
theorem half_charged : 6 / 2 % 2 = 1 := by decide
end TwoCover
#print axioms TwoCover.theta_is_cube
#print axioms TwoCover.theta_shares
#print axioms TwoCover.tetra_net
#print axioms TwoCover.tetra_loops
#print axioms TwoCover.tetra_shares
