import Tower
/-! Compare each paired word with the exponent array actually used
in the acquisition experiments. A row may rotate but may not reverse.
The input array, class indices and triple indices come from the saved records. -/
namespace Cover.Tower
set_option maxRecDepth 40000
set_option maxHeartbeats 10000000

def old : List Nat := [1, 2, 4, 8, 16, 32, 64, 128, 29, 58, 116, 232, 205, 135, 19, 38, 76, 152, 45, 90, 180, 117, 234, 201, 143, 3, 6, 12, 24, 48, 96, 192, 157, 39, 78, 156, 37, 74, 148, 53, 106, 212, 181, 119, 238, 193, 159, 35, 70, 140, 5, 10, 20, 40, 80, 160, 93, 186, 105, 210, 185, 111, 222, 161, 95, 190, 97, 194, 153, 47, 94, 188, 101, 202, 137, 15, 30, 60, 120, 240, 253, 231, 211, 187, 107, 214, 177, 127, 254, 225, 223, 163, 91, 182, 113, 226, 217, 175, 67, 134, 17, 34, 68, 136, 13, 26, 52, 104, 208, 189, 103, 206, 129, 31, 62, 124, 248, 237, 199, 147, 59, 118, 236, 197, 151, 51, 102, 204, 133, 23, 46, 92, 184, 109, 218, 169, 79, 158, 33, 66, 132, 21, 42, 84, 168, 77, 154, 41, 82, 164, 85, 170, 73, 146, 57, 114, 228, 213, 183, 115, 230, 209, 191, 99, 198, 145, 63, 126, 252, 229, 215, 179, 123, 246, 241, 255, 227, 219, 171, 75, 150, 49, 98, 196, 149, 55, 110, 220, 165, 87, 174, 65, 130, 25, 50, 100, 200, 141, 7, 14, 28, 56, 112, 224, 221, 167, 83, 166, 81, 162, 89, 178, 121, 242, 249, 239, 195, 155, 43, 86, 172, 69, 138, 9, 18, 36, 72, 144, 61, 122, 244, 245, 247, 243, 251, 235, 203, 139, 11, 22, 44, 88, 176, 125, 250, 233, 207, 131, 27, 54, 108, 216, 173, 71, 142]

def encode (x : Nat) :=
  (if x.testBit 0 then 1 else 0) ^^^
  (if x.testBit 1 then 166 else 0) ^^^
  (if x.testBit 2 then 214 else 0) ^^^
  (if x.testBit 3 then 74 else 0) ^^^
  (if x.testBit 4 then 152 else 0) ^^^
  (if x.testBit 5 then 66 else 0) ^^^
  (if x.testBit 6 then 68 else 0) ^^^
  (if x.testBit 7 then 18 else 0)

def indices : List (List Nat) := [[0, 17, 68, 34, 51], [82, 14, 48, 65, 31], [6, 40, 57, 23, 74], [9, 26, 43, 60, 77], [2, 53, 19, 36, 70], [10, 78, 27, 61, 44], [21, 38, 4, 55, 72], [81, 13, 30, 47, 64], [59, 42, 8, 76, 25], [35, 52, 69, 1, 18], [32, 49, 66, 15, 83], [39, 5, 73, 22, 56], [75, 24, 7, 58, 41], [29, 12, 80, 63, 46], [50, 84, 33, 16, 67], [11, 62, 79, 28, 45], [37, 54, 71, 3, 20]]

def compare (r : Row) (j : Nat) :=
  let a := encode r.1
  let b := encode r.2
  let c := encode (r.1 ^^^ r.2)
  let u := old[j]?.getD 0
  let v := old[j+85]?.getD 0
  let w := old[j+170]?.getD 0
  (a == u && b == v && c == w) || (a == v && b == w && c == u) ||
    (a == w && b == u && c == v)

def matched (l : Table) (js : List Nat) :=
  l.length == js.length && (l.zip js).all (fun (r,j) => compare r j) &&
    js.all (fun j => j % 17 == js.headD 0 % 17)

theorem transport :
    old.length = 255 ∧ old.Perm (List.range' 1 255) ∧
    indices.flatten.Perm (List.range 85) ∧ groups.length = indices.length ∧
    ((groups.zip indices).all fun (l,js) => matched l js) = true := by
  have ho : bucket 8 old = List.range' 1 255 := by decide +kernel
  have hi : bucket 7 indices.flatten = List.range 85 := by decide +kernel
  exact ⟨rfl, ho ▸ (bucket_perm old 8).symm,
    hi ▸ (bucket_perm indices.flatten 7).symm,rfl,by decide +kernel⟩
end Cover.Tower
#print axioms Cover.Tower.transport
