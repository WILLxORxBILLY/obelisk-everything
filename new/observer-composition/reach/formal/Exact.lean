import Std
set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
namespace Exact53
abbrev I := Fin 8
abbrev Chart := List Nat
def edge (m : Chart) (i j : I) := (m[i.val]!).testBit j.val
def deg (m : Chart) (i : I) := ((List.finRange 8).filter (edge m i)).length
def prior (m : Chart) (i : I) := ((List.finRange 8).foldl
    (fun r j => if edge m i j then min r (deg m j) else r) 8) % 2
def next (m : Chart) (i j a b : I) : Bool :=
  if a = j then if b = j then false else edge m a b ^^ edge m i b
  else if b = j then edge m a b ^^ edge m a i else edge m a b
def ok (m n : Chart) (i j : I) (perm : List I) : Bool :=
  let p := fun a : I => perm[a.val]!
  edge m i j && (List.finRange 8).all (fun a => p (p a) == a &&
    (List.finRange 8).all (fun b => next m i j a b == edge n a b &&
      edge n a b == edge n (p a) (p b)))
def fails (m n : Chart) (i j : I) (perm : List I) (a : I) : Bool :=
  ok m n i j perm && prior m a != prior m perm[a.val]!
def lost (m : Chart) (i j : I) (perm : List I) : Bool :=
  let inPair := fun x : I => x == 0 || x == 1
  let p := fun x : I => perm[x.val]!
  edge m i j && (!(inPair (p 0)) || !(inPair (p 1))) &&
    (List.finRange 8).all (fun a => p (p a) == a &&
       (List.finRange 8).all (fun b => next m i j a b == next m i j (p a) (p b)))
theorem class1cut7 : fails [16, 8, 96, 194, 161, 212, 44, 56] [16, 8, 224, 194, 33, 212, 172, 108] 5 7 [0, 1, 2, 3, 4, 5, 7, 6] 6 = true := by decide +kernel
#print axioms class1cut7
theorem class2cut8 : fails [16, 72, 224, 194, 33, 20, 14, 12] [16, 8, 224, 194, 33, 20, 140, 76] 3 6 [0, 1, 2, 3, 4, 5, 7, 6] 6 = true := by decide +kernel
#print axioms class2cut8
theorem class3cut7 : fails [16, 72, 224, 194, 33, 212, 46, 44] [16, 8, 224, 194, 33, 212, 172, 108] 3 6 [0, 1, 2, 3, 4, 5, 7, 6] 6 = true := by decide +kernel
#print axioms class3cut7
theorem class4cut2 : fails [230, 61, 187, 118, 110, 159, 153, 101] [230, 125, 251, 118, 110, 223, 63, 37] 0 6 [0, 6, 2, 3, 4, 5, 1, 7] 1 = true := by decide +kernel
#print axioms class4cut2
theorem class4cut7 : fails [32, 64, 152, 180, 172, 153, 130, 124] [32, 64, 184, 180, 140, 13, 130, 92] 3 5 [0, 1, 3, 2, 4, 5, 6, 7] 2 = true := by decide +kernel
#print axioms class4cut7
theorem class5cut2 : fails [230, 61, 187, 118, 110, 159, 153, 101] [230, 125, 251, 118, 110, 223, 63, 37] 0 6 [0, 6, 2, 3, 4, 5, 1, 7] 1 = true := by decide +kernel
#print axioms class5cut2
theorem class6cut2 : fails [230, 61, 187, 118, 110, 159, 153, 101] [230, 125, 251, 118, 110, 223, 63, 37] 0 6 [0, 6, 2, 3, 4, 5, 1, 7] 1 = true := by decide +kernel
#print axioms class6cut2
theorem class6cut8 : fails [32, 64, 24, 180, 44, 25, 130, 72] [32, 64, 56, 148, 44, 21, 130, 72] 4 5 [0, 1, 4, 3, 2, 5, 6, 7] 2 = true := by decide +kernel
#print axioms class6cut8
theorem class7cut6 : fails [192, 4, 162, 112, 104, 92, 185, 69] [64, 4, 162, 240, 232, 220, 185, 124] 6 7 [0, 1, 2, 3, 4, 7, 6, 5] 5 = true := by decide +kernel
#print axioms class7cut6
theorem class8cut6 : fails [64, 132, 162, 240, 232, 92, 185, 94] [64, 4, 162, 240, 232, 220, 185, 124] 2 7 [0, 1, 2, 3, 4, 7, 6, 5] 5 = true := by decide +kernel
#print axioms class8cut6
theorem class9cut7 : fails [64, 132, 162, 240, 168, 28, 9, 30] [64, 4, 162, 240, 168, 156, 9, 60] 2 7 [0, 1, 2, 3, 4, 7, 6, 5] 5 = true := by decide +kernel
#print axioms class9cut7
theorem class10cut8 : fails [64, 132, 162, 80, 168, 20, 9, 22] [64, 4, 162, 80, 168, 148, 9, 52] 2 7 [0, 1, 2, 3, 4, 7, 6, 5] 5 = true := by decide +kernel
#print axioms class10cut8
theorem class11cut7 : fails [16, 192, 120, 100, 101, 92, 62, 2] [16, 192, 120, 116, 13, 76, 46, 2] 2 4 [0, 1, 3, 2, 4, 5, 6, 7] 2 = true := by decide +kernel
#print axioms class11cut7
theorem class13cut8 : fails [16, 192, 120, 36, 37, 28, 6, 2] [16, 192, 104, 52, 41, 28, 6, 2] 5 4 [0, 1, 2, 5, 4, 3, 6, 7] 3 = true := by decide +kernel
#print axioms class13cut8
theorem old02 : lost [22, 61, 75, 134, 99, 146, 148, 104] 0 2 [0, 2, 1, 3, 4, 6, 5, 7] = true := by decide +kernel
#print axioms old02
theorem old04 : lost [22, 61, 75, 134, 99, 146, 148, 104] 0 4 [0, 4, 2, 6, 1, 5, 3, 7] = true := by decide +kernel
#print axioms old04
theorem old13 : lost [22, 61, 75, 134, 99, 146, 148, 104] 1 3 [5, 3, 7, 1, 4, 0, 6, 2] = true := by decide +kernel
#print axioms old13
theorem old15 : lost [22, 61, 75, 134, 99, 146, 148, 104] 1 5 [3, 5, 2, 0, 7, 1, 6, 4] = true := by decide +kernel
#print axioms old15
theorem old20 : lost [22, 61, 75, 134, 99, 146, 148, 104] 2 0 [2, 4, 0, 6, 1, 5, 3, 7] = true := by decide +kernel
#print axioms old20
theorem old23 : lost [22, 61, 75, 134, 99, 146, 148, 104] 2 3 [2, 3, 0, 1, 6, 7, 4, 5] = true := by decide +kernel
#print axioms old23
theorem old26 : lost [22, 61, 75, 134, 99, 146, 148, 104] 2 6 [2, 6, 0, 4, 3, 7, 1, 5] = true := by decide +kernel
#print axioms old26
theorem old31 : lost [22, 61, 75, 134, 99, 146, 148, 104] 3 1 [3, 1, 2, 0, 7, 5, 6, 4] = true := by decide +kernel
#print axioms old31
theorem old32 : lost [22, 61, 75, 134, 99, 146, 148, 104] 3 2 [0, 4, 2, 6, 1, 5, 3, 7] = true := by decide +kernel
#print axioms old32
theorem old37 : lost [22, 61, 75, 134, 99, 146, 148, 104] 3 7 [5, 1, 7, 3, 4, 0, 6, 2] = true := by decide +kernel
#print axioms old37
theorem old40 : lost [22, 61, 75, 134, 99, 146, 148, 104] 4 0 [4, 2, 1, 3, 0, 6, 5, 7] = true := by decide +kernel
#print axioms old40
theorem old45 : lost [22, 61, 75, 134, 99, 146, 148, 104] 4 5 [4, 5, 6, 7, 0, 1, 2, 3] = true := by decide +kernel
#print axioms old45
theorem old46 : lost [22, 61, 75, 134, 99, 146, 148, 104] 4 6 [4, 6, 5, 7, 0, 2, 1, 3] = true := by decide +kernel
#print axioms old46
theorem old51 : lost [22, 61, 75, 134, 99, 146, 148, 104] 5 1 [5, 1, 7, 3, 4, 0, 6, 2] = true := by decide +kernel
#print axioms old51
theorem old54 : lost [22, 61, 75, 134, 99, 146, 148, 104] 5 4 [0, 2, 1, 3, 4, 6, 5, 7] = true := by decide +kernel
#print axioms old54
theorem old57 : lost [22, 61, 75, 134, 99, 146, 148, 104] 5 7 [3, 1, 2, 0, 7, 5, 6, 4] = true := by decide +kernel
#print axioms old57
theorem old62 : lost [22, 61, 75, 134, 99, 146, 148, 104] 6 2 [0, 4, 2, 6, 1, 5, 3, 7] = true := by decide +kernel
#print axioms old62
theorem old64 : lost [22, 61, 75, 134, 99, 146, 148, 104] 6 4 [0, 2, 1, 3, 4, 6, 5, 7] = true := by decide +kernel
#print axioms old64
theorem old67 : lost [22, 61, 75, 134, 99, 146, 148, 104] 6 7 [3, 2, 1, 0, 7, 6, 5, 4] = true := by decide +kernel
#print axioms old67
theorem old73 : lost [22, 61, 75, 134, 99, 146, 148, 104] 7 3 [7, 3, 5, 1, 6, 2, 4, 0] = true := by decide +kernel
#print axioms old73
theorem old75 : lost [22, 61, 75, 134, 99, 146, 148, 104] 7 5 [7, 5, 6, 4, 3, 1, 2, 0] = true := by decide +kernel
#print axioms old75
theorem old76 : lost [22, 61, 75, 134, 99, 146, 148, 104] 7 6 [7, 6, 3, 2, 5, 4, 1, 0] = true := by decide +kernel
#print axioms old76
end Exact53
