import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
namespace FrameTest
def sym (x y : Nat) : Bool :=
  let v := ((x &&& (y >>> 2)) ^^^ (y &&& (x >>> 2))) &&& 3
  v == 1 || v == 2
theorem eitherSide {P Q : Prop} (h : ¬P → Q) (a : ¬P) (b : ¬Q) : False :=
  b (h a)
theorem clash (a b : Bool) (x : a = b) (y : a = !b) : False := by
  have h : b = (!b) := x.symm.trans y
  cases b <;> contradiction
#print axioms eitherSide
#print axioms clash
theorem five : (sym 1 4 && sym 1 7 && sym 1 13 && sym 1 15 && sym 4 7 && sym 4 13 && sym 4 15 && sym 7 13 && sym 7 15 && sym 13 15) = true := by decide
#print axioms five
theorem faces0 : ([2, 2, 2, 2, 4, 4, 2, 2, 2, 2, 4, 6, 2, 2, 2, 2, 2, 4, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 6, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces0
theorem faces36 : ([2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 4, 2, 2, 2, 2, 4, 2, 2, 4, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces36
theorem faces72 : ([2, 2, 2, 2, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces72
theorem faces108 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces108
theorem faces144 : ([2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces144
theorem faces180 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 4, 2, 4, 2, 2, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces180
theorem faces216 : ([2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces216
theorem faces252 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces252
theorem faces288 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces288
theorem faces324 : ([2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces324
theorem faces360 : ([2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces360
theorem faces396 : ([2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces396
theorem faces432 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces432
theorem faces468 : ([2, 2, 4, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 4, 2, 4, 2, 2, 4, 2, 2, 2, 2, 4, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces468
theorem faces504 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 4, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces504
theorem faces540 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces540
theorem faces576 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces576
theorem faces612 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces612
theorem faces648 : ([2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces648
theorem faces684 : ([4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces684
theorem faces720 : ([2, 4, 2, 2, 2, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces720
theorem faces756 : ([2, 2, 2, 2, 4, 4, 4, 2, 2, 4, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces756
theorem faces792 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces792
theorem faces828 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces828
theorem faces864 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 4, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces864
theorem faces900 : ([2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces900
theorem faces936 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces936
theorem faces972 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 4, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces972
theorem faces1008 : ([2, 4, 4, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces1008
theorem faces1044 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces1044
theorem faces1080 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces1080
theorem faces1116 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 6, 4, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces1116
theorem faces1152 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces1152
theorem faces1188 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces1188
theorem faces1224 : ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces1224
theorem faces1260 : ([2, 2, 2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List Nat).all (fun x => x % 2 == 0) = true := by decide
#print axioms faces1260
theorem part0 : ([0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 1] : List Nat).sum = 7 := by decide
#print axioms part0
theorem part20 : ([0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1] : List Nat).sum = 5 := by decide
#print axioms part20
theorem part40 : ([0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0] : List Nat).sum = 6 := by decide
#print axioms part40
theorem part60 : ([0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0] : List Nat).sum = 8 := by decide
#print axioms part60
theorem part80 : ([1, 1, 1, 0, 1, 1, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 1] : List Nat).sum = 12 := by decide
#print axioms part80
theorem part100 : ([0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0] : List Nat).sum = 4 := by decide
#print axioms part100
theorem part120 : ([1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0] : List Nat).sum = 7 := by decide
#print axioms part120
theorem part140 : ([1, 0, 1, 0, 0, 1, 0, 1, 1, 1, 1, 1, 1, 0, 0, 1, 0, 0, 1, 1] : List Nat).sum = 12 := by decide
#print axioms part140
theorem part160 : ([1, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 1, 1] : List Nat).sum = 12 := by decide
#print axioms part160
theorem part180 : ([0, 1, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0] : List Nat).sum = 6 := by decide
#print axioms part180
theorem part200 : ([0, 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 1, 1] : List Nat).sum = 12 := by decide
#print axioms part200
theorem part220 : ([1, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 1, 1, 0, 1, 0, 1, 1, 1] : List Nat).sum = 11 := by decide
#print axioms part220
theorem part240 : ([0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 1, 1, 1, 0, 1, 1, 0, 1, 0] : List Nat).sum = 10 := by decide
#print axioms part240
theorem part260 : ([1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0] : List Nat).sum = 4 := by decide
#print axioms part260
theorem part280 : ([1, 1, 1, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0] : List Nat).sum = 9 := by decide
#print axioms part280
theorem part300 : ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 1] : List Nat).sum = 3 := by decide
#print axioms part300
theorem part320 : ([0, 1, 0, 1, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 1, 1, 1] : List Nat).sum = 10 := by decide
#print axioms part320
theorem part340 : ([0, 0, 1, 1, 0, 1, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 0] : List Nat).sum = 8 := by decide
#print axioms part340
theorem part360 : ([0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 1, 1, 1, 1, 0, 1, 0, 1, 1] : List Nat).sum = 9 := by decide
#print axioms part360
theorem part380 : ([0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1, 1, 0, 1] : List Nat).sum = 8 := by decide
#print axioms part380
theorem part400 : ([0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1] : List Nat).sum = 10 := by decide
#print axioms part400
theorem part420 : ([1, 1, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 0] : List Nat).sum = 12 := by decide
#print axioms part420
theorem part440 : ([1, 1, 0, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 1] : List Nat).sum = 8 := by decide
#print axioms part440
theorem corner : ([7, 5, 6, 8, 12, 4, 7, 12, 12, 6, 12, 11, 10, 4, 9, 3, 10, 8, 9, 8, 10, 12, 8] : List Nat).sum % 2 = 1 := by decide
#print axioms corner
theorem pairedRanks : 2 * (3 + (62^2 - 30^2)) + 2 * 62 * 2 = (6142 : Nat) := by decide
#print axioms pairedRanks
theorem surfaceRank : 600 - 99 - 14 = (487 : Nat) := by decide
#print axioms surfaceRank
theorem signatureRank : 7 * 7 + 2 - 12 = (39 : Nat) := by decide
#print axioms signatureRank
end FrameTest
