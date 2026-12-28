/-! # All that firing makes from the four places. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
The start: the four places of the tetrahedron and its six edge charges. A profile = 12 bits: x on the edges 01 02 03 12 23 31 (low), j on them (high).
The meaning of an item in the frame of the start (F7) = its row: its ten comparisons with the start items. -/
namespace World
def ends : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(2,3),(3,1)]
def place (v : Nat) : Nat := [7, 41, 26, 52].getD v 0
def edge (e : Nat) : Nat := 2 ^ (6 + e)
theorem places_ok : ([0,1,2,3].all fun v => (List.range 6).all fun e => (place v).testBit e == ((ends.getD e (9,9)).1 == v || (ends.getD e (9,9)).2 == v)) = true := by decide
/-- the row of x: with the edge charge e it is bit e of x; with the place v it is how many j of x are at v, by twos (`Kept.look_ok` checks this form) -/
def row (x : Nat) : Nat := (List.range 6).foldl (fun n e => if x.testBit (6 + e) then Nat.xor n (64 * (2 ^ (ends.getD e (9,9)).1 + 2 ^ (ends.getD e (9,9)).2)) else n) (x % 64)
def par6 (t : Nat) : Bool := (List.range 6).foldl (fun s i => xor s (t.testBit i)) false
def B (u v : Nat) : Bool := par6 (Nat.xor (Nat.land (u % 64) (v / 64)) (Nat.land (u / 64) (v % 64)))
def charged (u : Nat) : Bool := (List.range 6).foldl (fun s i => xor s (u.testBit i || u.testBit (6 + i))) false
def start : List Nat := [0,1,2,3].map place ++ (List.range 6).map edge
/-- all sums of start items: 8 sums of places (the four add to nothing) times 64 sums of edges -/
def placeSums : List Nat := [0, 7, 41, 26, 52, 46, 29, 51]
def sums : List Nat := (List.range 64).flatMap fun n => placeSums.map fun p => p + 64 * n
/-- the 252 items, by what they are: charged, and seen by somebody -/
def world : List Nat := sums.filter fun x => charged x && row x != 0
/-- **1. 252 items with 63 different rows, four items for each:** every row there is, but "neither" -/
theorem world_rows : world.length = 252 ∧ (world.map row).eraseDups.length = 63 ∧ ((world.map row).eraseDups.all fun r => (world.filter fun x => row x == r).length == 4) = true := by decide +kernel
/-- **2. Firing with a start item never leads out of the 252.** -/
theorem world_closed : (start.all world.contains && world.all fun x => start.all fun a => !B a x || world.contains (Nat.xor x a)) = true := by decide +kernel
/-- the same 252, in the order in which firing with the start items makes them -/
def order : List Nat := [7, 41, 26, 52, 64, 128, 256, 512, 1024, 2048, 71, 135, 263, 105, 553, 2089, 154, 538, 1050, 308, 1076, 2100, 110, 199, 327, 157, 391, 307, 617, 2153, 563, 2601, 2077, 666, 1178, 1562, 1070, 1332, 2356, 3124, 238, 366, 622, 2158, 221, 455, 371, 413, 669, 1181, 435, 1331, 2355, 627, 2665, 2141, 691, 1587, 2611, 2589, 2333, 3101, 1690, 1198, 1582, 1326, 3118, 3380, 244, 494, 750, 2286, 346, 878, 2414, 628, 2670, 2138, 477, 733, 1245, 448, 499, 1395, 2419, 425, 925, 1437, 692, 1693, 1193, 1459, 2483, 1321, 3379, 2330, 755, 1651, 2675, 2624, 2653, 2397, 3165, 1715, 2739, 1543, 3635, 2567, 2845, 3613, 3357, 3079, 1664, 1710, 1454, 3246, 1838, 3630, 3374, 3328, 500, 1268, 2292, 489, 474, 1006, 2542, 2798, 2266, 858, 1370, 884, 2926, 1652, 2676, 2631, 2650, 3162, 989, 1501, 1757, 1257, 1523, 2547, 1385, 3443, 937, 2473, 948, 1949, 1716, 2740, 1671, 1705, 3241, 3507, 2458, 1833, 3369, 3354, 3335, 2842, 1779, 2803, 1607, 3699, 2909, 3677, 3421, 3143, 3763, 2695, 1799, 2823, 3869, 3207, 1966, 3758, 3502, 3886, 1524, 2548, 1216, 3316, 2240, 1001, 2537, 986, 1498, 3054, 2759, 2778, 3290, 832, 1882, 1344, 1908, 2932, 2887, 1600, 3700, 3674, 3136, 2013, 1735, 1769, 3305, 3571, 1897, 3433, 3399, 896, 2985, 2432, 1972, 2996, 1927, 3764, 2688, 3753, 3200, 3482, 3463, 2970, 1792, 3881, 3866, 2816, 3827, 1863, 3933, 3271, 2951, 4014, 3572, 3049, 2010, 3015, 3802, 3956, 1991, 3817, 3527, 3945, 4020, 3994, 3520, 3008, 1984, 3776, 3904, 3968]
/-- **3. Firing makes all of them:** the first ten are the start, and each later one is an earlier one fired with a start item -/
theorem all_made : order.take 10 = start ∧ order.length = 252 ∧ (world.all order.contains) = true ∧
    ((List.range 242).all fun k => let x := order.getD (k + 10) 0; start.any fun a => B a x && (order.take (k + 10)).contains (Nat.xor x a)) = true := by decide +kernel
end World
#print axioms World.world_rows
#print axioms World.world_closed
#print axioms World.all_made
