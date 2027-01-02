import Std
namespace Instance
set_option maxRecDepth 100000
set_option maxHeartbeats 24000000
def parity (x : Nat) : Nat :=
  let y := x ^^^ (x >>> 8)
  let z := y ^^^ (y >>> 4)
  let t := z ^^^ (z >>> 2)
  (t ^^^ (t >>> 1)) % 2
def unit := (List.range 11).map fun i => 1 <<< i

def G : List Nat := [288, 576, 1152, 768, 512, 1025, 2, 1028, 9, 26, 164]
def plan : List (Nat × Nat × Nat) := [(2, 64, 66), (1, 32, 33), (2, 512, 514), (8, 256, 264), (514, 264, 778), (33, 778, 811), (128, 1024, 1152), (33, 1152, 1185), (16, 512, 528), (264, 528, 792), (1185, 792, 1977), (811, 1977, 1170), (8, 512, 520), (2, 520, 522), (522, 792, 274), (1, 256, 257), (257, 520, 777), (66, 528, 594), (777, 594, 347), (274, 347, 73), (1170, 73, 1243), (811, 347, 624), (33, 264, 297), (297, 594, 891), (274, 891, 617), (624, 617, 25), (32, 1024, 1056), (1, 1056, 1057), (1057, 778, 1835), (4, 1024, 1028), (33, 1028, 1061), (1061, 792, 1853), (1835, 1853, 22), (22, 73, 95), (1185, 778, 1963), (891, 1963, 1232), (22, 1232, 1222)]
def dispatch : List Nat := [4, 66, 1243, 1152, 25, 95, 1222]
def guard (x : Nat) : Nat := (G.map fun y => parity (x &&& y)).foldr (fun b t => b+2*t) 0
def valid (w : List Nat) : List (Nat × Nat × Nat) → Bool
  | [] => dispatch.all fun x => w.contains x
  | (x,y,z)::l => (w.contains x && w.contains y && (x ^^^ y == z) &&
       parity ((guard x) &&& y) == 1 && valid (z::w) l)
def act (y x a : Nat) : Nat :=
  if parity ((guard x ^^^ y) &&& a) == 1 then x ^^^ a else x
def exactOnBasis (w : List Nat) : Bool :=
  unit.all fun y => w.foldl (act y) 0 == (parity (1181 &&& y) * 1181)
theorem preparation : plan.length = 37 ∧ valid unit plan = true := by decide +kernel
theorem target : exactOnBasis dispatch = true := by decide +kernel
theorem fragile : (dispatch.all fun x => !(exactOnBasis (dispatch.erase x))) = true := by
  decide +kernel
#print axioms preparation
#print axioms target
#print axioms fragile
end Instance
