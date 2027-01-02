import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 8000000
namespace Capacity

-- Each cell gives the ordinary and secondary maxima.
def row : Nat → List (Nat × Nat)
  | 0 => [(0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (1, 1)]
  | 1 => [(1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (1, 1), (2, 2)]
  | 2 => [(2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (2, 2), (3, 3), (3, 3), (3, 3), (3, 3), (3, 3), (3, 3), (3, 3), (3, 3)]
  | 3 => [(4, 4), (4, 4), (4, 4), (4, 4), (4, 4), (4, 4), (4, 4), (4, 4), (4, 4), (4, 4), (4, 4), (4, 4), (5, 4), (5, 5), (5, 5), (5, 5), (5, 5), (5, 5), (5, 5), (5, 5), (6, 6), (6, 6), (6, 6), (6, 6), (7, 7)]
  | 4 => [(8, 8), (8, 8), (8, 8), (8, 8), (8, 8), (8, 8), (9, 8), (9, 9), (9, 9), (9, 9), (9, 9), (9, 9), (10, 9), (11, 10), (11, 11), (11, 11), (11, 11), (11, 11), (12, 11), (12, 12), (14, 13)]
  | 5 => [(16, 16), (16, 16), (16, 16), (16, 16), (16, 16), (16, 16), (18, 16), (19, 18), (19, 19), (19, 19), (19, 19), (19, 19), (21, 19), (23, 21), (24, 23), (24, 24), (24, 24), (24, 24)]
  | 6 => [(32, 32), (32, 32), (32, 32), (32, 32), (32, 32), (32, 32), (37, 32), (39, 37), (40, 40), (40, 40), (40, 40), (40, 40), (43, 40), (47, 43), (50, 47)]
  | 7 => [(64, 64), (64, 64), (64, 64), (64, 64), (64, 64), (64, 64), (74, 64), (79, 74), (82, 82), (82, 82), (82, 82)]
  | 8 => [(128, 128), (128, 128), (128, 128), (128, 128), (128, 128), (128, 128), (149, 128), (159, 149)]
  | 9 => [(256, 256), (256, 256), (256, 256), (256, 256), (256, 256)]
  | 10 => [(512, 512)]
  | _ => []

def atCell (n b : Nat) := ((row n)[b]?).getD (0,0)
def fits (n b : Nat) := 10*n + 3*b ≤ 102
def step (n b : Nat) : Bool :=
  let old := fun (m c : Nat) => if b < c then 0 else (atCell m (b-c)).1
  let h := 2^n/2
  let fresh := max (old (n+2) 14 / 3) (old (n+3) 10 / 7)
  let base := max h (max fresh (old n 1))
  let g := (atCell (n-1) b).2
  let j := min (2^n) (if n == 0 then base else max base (g + min h (max g (old (n+1) 8 / 3))))
  let w := if n == 0 then j else min (2^n)
    (max j (max (2 * old (n-1) 0) (g + min h (old (n+1) 6 / 3))))
  atCell n b == (w,j)

theorem closed (n b m c : Nat) (ok : fits n b) (fund : c ≤ b)
    (move : 10*m ≤ 10*n + 3*c) : fits m (b-c) := by
  unfold fits at *
  omega

theorem check0 : (List.range 35).all (step 0) = true := by decide +kernel
#print axioms check0
theorem check1 : (List.range 31).all (step 1) = true := by decide +kernel
#print axioms check1
theorem check2 : (List.range 28).all (step 2) = true := by decide +kernel
#print axioms check2
theorem check3 : (List.range 25).all (step 3) = true := by decide +kernel
#print axioms check3
theorem check4 : (List.range 21).all (step 4) = true := by decide +kernel
#print axioms check4
theorem check5 : (List.range 18).all (step 5) = true := by decide +kernel
#print axioms check5
theorem check6 : (List.range 15).all (step 6) = true := by decide +kernel
#print axioms check6
theorem check7 : (List.range 11).all (step 7) = true := by decide +kernel
#print axioms check7
theorem check8 : (List.range 8).all (step 8) = true := by decide +kernel
#print axioms check8
theorem check9 : (List.range 5).all (step 9) = true := by decide +kernel
#print axioms check9
theorem check10 : (List.range 1).all (step 10) = true := by decide +kernel
#print axioms check10

theorem boundary : atCell 0 33 = (0,0) ∧ atCell 0 34 = (1,1) ∧
    atCell 2 19 = (2,2) ∧ atCell 3 23 = (6,6) := by decide +kernel
#print axioms closed
#print axioms boundary
end Capacity
