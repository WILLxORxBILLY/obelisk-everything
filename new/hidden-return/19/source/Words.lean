import Charts

namespace Blueprint19
set_option autoImplicit false
set_option maxHeartbeats 16000000

def cubeA : List (W 8) := [23,142,178,212]
def cubeB : List (W 8) := [43,77,113,232]
def packet : List (W 10) := [512,832,192,73,125,948,3,515,26,164,1,236,97]
def seven : List (W 10) := [759,319,884,832,704,97,82]
def best7 : List (W 10) := [1020,756,97,836,790,268,880]
def five : List (W 10) := [140,538,553,708,884]

theorem cubeA_ok (x : W 8) : run B8 cubeA x = D8 x := by
  simp only [run,cubeA,List.foldl_cons,List.foldl_nil]
  unfold turn B8 dot8 D8 mul8
  bv_decide
theorem cubeB_ok (x : W 8) : run B8 cubeB x = D8 x := by
  simp only [run,cubeB,List.foldl_cons,List.foldl_nil]
  unfold turn B8 dot8 D8 mul8
  bv_decide
theorem five_ok (x : W 6) : run B10 five (embed x) = graph x := by
  simp only [run,five,List.foldl_cons,List.foldl_nil]
  unfold graph turn B10 B4 B6 dot6 dot4 mul6 mul4 high low embed
  bv_decide
theorem seven_ok (x : W 10) : run B10 seven x = full x := by
  simp only [run,seven,List.foldl_cons,List.foldl_nil]
  unfold full turn B10 B4 B6 dot6 dot4 mul6 mul4 high low
  bv_decide
theorem best7_ok (x : W 10) : run B10 best7 x = full x := by
  simp only [run,best7,List.foldl_cons,List.foldl_nil]
  unfold full turn B10 B4 B6 dot6 dot4 mul6 mul4 high low
  bv_decide
theorem packet_ok (x : W 10) : run B10 packet x = full x := by
  simp only [run,packet,List.foldl_cons,List.foldl_nil]
  unfold full turn B10 B4 B6 dot6 dot4 mul6 mul4 high low
  bv_decide

theorem restore (x : W 6) :
    run B10 packet.reverse (graph x) = embed x ∧
    run B10 seven.reverse (graph x) = embed x ∧
    run B10 five.reverse (graph x) = embed x := by
  constructor
  · rw [← (graphParts x).1,← packet_ok,form10.undo]
  constructor
  · rw [← (graphParts x).1,← seven_ok,form10.undo]
  rw [← five_ok,form10.undo]

theorem cubeUndo (x : W 8) :
    run B8 cubeA.reverse (D8 x) = x ∧ run B8 cubeB.reverse (D8 x) = x := by
  constructor
  · rw [← cubeA_ok,form8.undo]
  rw [← cubeB_ok,form8.undo]

theorem fullUndo (x : W 10) :
    run B10 packet.reverse (full x) = x ∧ run B10 seven.reverse (full x) = x := by
  constructor
  · rw [← packet_ok,form10.undo]
  rw [← seven_ok,form10.undo]

theorem optimizedUndo (x : W 10) : run B10 best7.reverse (full x) = x := by
  rw [← best7_ok,form10.undo]

theorem silent8 :
    cubeA.Pairwise (fun a b => B8 a b = false) ∧
    cubeB.Pairwise (fun a b => B8 a b = false) := by
  decide +kernel

theorem silent5 : five.Pairwise (fun a b => B10 a b = false) := by
  decide +kernel

theorem offGraph : run B10 five 64 ≠ full 64 := by decide +kernel
theorem packedClean : run B10 five.reverse (embed (D6 1)) ≠ embed 1 := by decide +kernel

#print axioms best7_ok
#print axioms optimizedUndo
#print axioms silent8
#print axioms silent5
#print axioms offGraph
#print axioms packedClean
#print axioms cubeA_ok
#print axioms cubeB_ok
#print axioms five_ok
#print axioms seven_ok
#print axioms packet_ok
#print axioms restore
#print axioms cubeUndo
#print axioms fullUndo
end Blueprint19
