/-! # The finished world forgets its net. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
A profile = digits in base 4: 0 neither, 1 x, 2 j, 3 y, one digit for each charge plane. Charged = not neither on an odd number of planes, as in `Three.lean`. -/
namespace Forget
def dig (u i : Nat) : Nat := u / 4 ^ i % 4
def B (r u v : Nat) : Bool := (List.range r).foldl (fun s i => xor s (dig u i != 0 && dig v i != 0 && dig u i != dig v i)) false
def q (r u : Nat) : Bool := (List.range r).foldl (fun s i => xor s (dig u i != 0)) false
/-- the charged items on four planes -/
def charged : List Nat := (List.range 256).filter (q 4)
theorem there_are_120 : charged.length = 120 := by decide +kernel
/-- three nets of eight items, as lists of links -/
def line : List (Nat × Nat) := [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(2,7)]
def sheet : List (Nat × Nat) := [(0,1),(2,3),(4,5),(6,7),(0,2),(2,4),(4,6),(1,3),(3,5),(5,7)]
def cube : List (Nat × Nat) := [(0,1),(2,3),(4,5),(6,7),(0,2),(1,3),(4,6),(5,7),(0,4),(1,5),(2,6),(3,7)]
/-- and a plain row, without a branch -/
def row : List (Nat × Nat) := [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,7)]
/-- the start s has the links of the net, and no others -/
def is (r : Nat) (s : List Nat) (net : List (Nat × Nat)) : Bool := (List.range s.length).all fun i => (List.range s.length).all fun k => B r (s.getD i 0) (s.getD k 0) == (net.contains (i, k) || net.contains (k, i))
/-- w is all that firing makes from s: s comes first, each later item is an earlier one fired with an item of s, and firing with an item of s never leads out of w -/
def makes (r : Nat) (s w : List Nat) : Bool := w.take s.length == s && ((List.range (w.length - s.length)).all fun k => let x := w.getD (k + s.length) 0; s.any fun a => B r a x && (w.take (k + s.length)).contains (Nat.xor x a)) && w.all fun x => s.all fun a => !B r a x || w.contains (Nat.xor x a)
def sLine : List Nat := [1, 2, 21, 8, 4, 104, 128, 32]
def wLine : List Nat := [1, 2, 21, 8, 4, 104, 128, 32, 3, 23, 29, 53, 12, 108, 232, 22, 31, 55, 25, 61, 100, 236, 30, 54, 27, 63, 113, 57, 228, 26, 62, 115, 59, 42, 241, 81, 114, 58, 43, 243, 83, 46, 209, 242, 82, 47, 41, 211, 70, 38, 210, 71, 45, 39, 198, 78, 199, 69, 79, 37, 206, 74, 197, 207, 77, 75, 48, 202, 205, 203, 88, 73, 16, 162, 216, 201, 163, 92, 120, 220, 248, 161, 84, 124, 212, 180, 252, 116, 188, 244, 148, 97, 184, 156, 225, 99, 152, 137, 227, 98, 141, 139, 226, 143, 133, 138, 142, 135, 134, 146, 147, 178, 145, 179, 177, 164, 172, 168, 192, 64]
def sSheet : List Nat := [1, 2, 22, 41, 8, 4, 84, 168]
def wSheet : List Nat := [1, 2, 22, 41, 8, 4, 84, 168, 3, 23, 43, 63, 30, 45, 12, 92, 172, 252, 21, 42, 62, 31, 61, 47, 55, 59, 26, 74, 37, 133, 88, 164, 244, 248, 29, 46, 54, 58, 27, 75, 53, 57, 39, 135, 99, 147, 78, 178, 226, 113, 141, 209, 25, 73, 38, 134, 32, 98, 146, 79, 179, 227, 97, 16, 145, 115, 143, 211, 203, 199, 70, 137, 48, 77, 177, 225, 114, 142, 210, 116, 202, 198, 71, 201, 184, 197, 139, 207, 100, 152, 69, 138, 124, 220, 206, 81, 205, 188, 236, 162, 108, 156, 83, 163, 120, 212, 216, 228, 180, 232, 104, 148, 82, 161, 128, 241, 242, 64, 192, 243]
def sCube : List Nat := [1, 2, 22, 41, 46, 53, 92, 184]
def wCube : List Nat := [1, 2, 22, 41, 46, 53, 92, 184, 3, 23, 47, 43, 55, 63, 74, 145, 27, 114, 141, 228, 21, 42, 45, 54, 62, 57, 75, 26, 115, 61, 30, 147, 25, 143, 99, 135, 100, 242, 164, 205, 71, 163, 202, 209, 59, 32, 73, 4, 31, 146, 113, 142, 16, 98, 134, 12, 243, 70, 162, 203, 8, 97, 133, 48, 207, 69, 161, 211, 77, 178, 81, 220, 199, 138, 248, 227, 58, 124, 152, 241, 88, 188, 29, 206, 201, 210, 37, 168, 116, 179, 180, 198, 104, 139, 226, 38, 84, 79, 172, 108, 225, 83, 148, 197, 120, 156, 128, 64, 82, 177, 216, 78, 137, 252, 39, 244, 232, 236, 212, 192]
def sRow : List Nat := [1, 2, 21, 8, 4, 104, 128, 64]
def wRow : List Nat := [1, 2, 21, 8, 4, 104, 128, 64, 3, 23, 29, 12, 108, 232, 192, 22, 31, 25, 100, 236, 168, 30, 27, 113, 228, 172, 26, 115, 241, 164, 114, 243, 177, 242, 179, 178]
/-- **1. A line with one branch, a sheet and a cube end in the same world:** each makes all 120 charged items on four planes, and nothing else -/
theorem from_a_line : is 4 sLine line = true ∧ makes 4 sLine wLine = true ∧ wLine.length = 120 ∧ charged.all wLine.contains = true := by decide +kernel
theorem from_a_sheet : is 4 sSheet sheet = true ∧ makes 4 sSheet wSheet = true ∧ wSheet.length = 120 ∧ charged.all wSheet.contains = true := by decide +kernel
theorem from_a_cube : is 4 sCube cube = true ∧ makes 4 sCube wCube = true ∧ wCube.length = 120 ∧ charged.all wCube.contains = true := by decide +kernel
/-- **2. The plain row is the exception:** it makes 36 of the 120, the stretches between two of nine points -/
theorem from_a_plain_row : is 4 sRow row = true ∧ makes 4 sRow wRow = true ∧ wRow.length = 36 ∧ wRow.all charged.contains = true := by decide +kernel
/-- **3. A cell comes from a line with a branch:** five items in a row and a sixth at the middle one make all 36 charged items on three planes -/
def s6 : List Nat := [1, 2, 21, 8, 4, 32]
def w6 : List Nat := [1, 2, 21, 8, 4, 32, 3, 23, 29, 53, 12, 22, 31, 55, 25, 61, 30, 54, 27, 63, 57, 26, 62, 59, 42, 58, 43, 46, 47, 41, 38, 45, 39, 37, 48, 16]
theorem a_cell_from_six : is 3 s6 [(0,1),(1,2),(2,3),(3,4),(2,5)] = true ∧ makes 3 s6 w6 = true ∧ w6.length = 36 ∧ ((List.range 64).filter (q 3)).all w6.contains = true := by decide +kernel
end Forget
#print axioms Forget.there_are_120
#print axioms Forget.from_a_line
#print axioms Forget.from_a_sheet
#print axioms Forget.from_a_cube
#print axioms Forget.from_a_plain_row
#print axioms Forget.a_cell_from_six
