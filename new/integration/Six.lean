import Std
namespace Six
abbrev M := BitVec 8
abbrev W := List Nat
def rows : List M := [112, 176, 64, 128, 195, 195, 53, 58]

def act (x : M) : W → W × M
  | [] => ([],0)
  | i :: w =>
    if x.getLsbD i then
      let z := act (x ^^^ rows[i]!) w
      (i :: z.1, z.2 ^^^ (1 <<< i))
    else act x w

def twin (S : List M) (u v : W) (f : M) : Bool :=
  (S.all fun x => (act x u).1 == (act x v).1) &&
    ((act f u).2 != (act f v).2)
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

theorem fails271 : twin [195,58,137,138,204,140] [5,4,6,2,7,5,3,7,4,5,4,0,0,5,4,6,1,6,5,4] [6,2,7,5,4,5,3,7,4,0,5,4,0,6,5,4,1,6] 1 = true := by decide
#print axioms fails271
theorem fails272 : twin [115,3,138,10,69,5] [4,5,7,3,1,4,5,6,2,0,4,5,6,7] [7,3,4,5,1,6,2,4,5,0,6,7,4,5] 1 = true := by decide
#print axioms fails272
theorem fails273 : twin [115,3,10,138,12,58] [4,5,7,1,3,4,5,6,2,0,4,5,6,7] [7,4,5,1,3,6,2,4,5,0,6,7,4,5] 1 = true := by decide
#print axioms fails273
theorem fails274 : twin [53,69,70,204,5,12] [4,5,1,6,1,2,4,5,7,0,7,3,4,5,6,7] [1,6,4,5,1,2,7,4,5,0,7,3,6,7,4,5] 1 = true := by decide
#print axioms fails274
theorem fails276 : twin [53,3,5,69,138,10] [4,5,6,7,3,0,1,2,4,5,6,7] [6,7,3,4,5,0,1,2,6,7,4,5] 1 = true := by decide
#print axioms fails276
theorem fails278 : twin [53,195,115,69,5,9] [4,5,7,3,1,4,5,1,6,0,2,7,4,5,6,7] [7,3,4,5,1,1,6,4,5,0,2,7,6,7,4,5] 1 = true := by decide
#print axioms fails278
theorem fails279 : twin [112,69,137,10,76,58] [4,5,0,7,3,6,7,4,5,1,2,6] [0,7,4,5,3,6,7,1,2,6,4,5] 1 = true := by decide
#print axioms fails279
theorem fails280 : twin [195,176,70,69,5,137] [4,5,1,6,2,0,7,3,4,5,6,7] [1,6,2,4,5,0,7,3,6,7,4,5] 1 = true := by decide
#print axioms fails280
theorem fails282 : twin [195,53,3,6,10,12] [4,5,6,7] [6,7,4,5] 16 = true := by decide
#print axioms fails282
theorem fails284 : twin [53,69,70,195,5,138] [4,5,1,6,0,2,7,4,5,3,6,7] [1,6,4,5,0,2,7,3,6,7,4,5] 1 = true := by decide
#print axioms fails284
theorem fails285 : twin [112,69,137,6,10,12] [4,5,0,7,6,7,4,5] [0,7,4,5,6,7] 1 = true := by decide
#print axioms fails285
theorem fails286 : twin [112,195,3,138,204,64] [4,5,0,1,6,2,7,4,5,3,6,7] [0,1,4,5,6,2,7,3,6,7,4,5] 1 = true := by decide
#print axioms fails286
theorem fails287 : twin [112,3,176,64,204,140] [4,5,0,1] [0,1,4,5] 1 = true := by decide
#print axioms fails287
theorem fails288 : twin [112,195,70,6,76,12] [4,5,0,7] [0,7,4,5] 1 = true := by decide
#print axioms fails288
theorem fails0 : twin [112,69,138,58,10,12] [4,5,0,7,1,3,6,4,5,2,6,7] [0,7,4,5,1,3,6,2,6,7,4,5] 1 = true := by decide
#print axioms fails0
theorem fails1 : twin [195,176,5,9,64,140] [4,5,1,6,2,6,7,3,4,5,0,7] [1,6,2,4,5,6,7,3,0,7,4,5] 1 = true := by decide
#print axioms fails1
theorem fails2 : twin [195,58,5,6,64,12] [5,4,6,2,7,1,6,5,4,1,2,7,5,4,5,6,0,3,4,5,0,7,3,6,7,4,5] [6,2,7,5,4,1,6,1,2,5,4,7,5,6,4,5,0,3,0,7,4,5,3,6,7] 1 = true := by decide
#print axioms fails2
theorem fails10 : twin [3,5,9,195,53,58] [4,5,6,7] [6,7,4,5] 16 = true := by decide
#print axioms fails10
theorem fails20 : twin [112,3,176,64,204,12] [4,5,0,1] [0,1,4,5] 1 = true := by decide
#print axioms fails20
end Six
