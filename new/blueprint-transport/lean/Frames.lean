import Reuse
namespace Blueprint19
set_option autoImplicit false
set_option maxHeartbeats 10000000

def E6 : List (W 10) := [1,2,4,8,16,32]
def U6 : List (W 10) := [14,13,11,7,16,32]
def E8 : List (W 8) := [1,2,4,8,16,32,64,128]
def U8 : List (W 8) := [14,13,11,7,16,32,64,128]

def meet {r} (B : Pairing r) (vs : List (W r)) (x y : W r) :=
  total vs (fun v => gate (B v x && B v y) v)

theorem calibrated6 (x : W 6) :
    cal B10 E6 (graph x) = embed x ∧ cal B10 U6 (graph x) = embed x := by
  simp only [cal,total,E6,U6,List.foldr_cons,List.foldr_nil]
  unfold gate B10 B6 B4 dot6 dot4 mul6 mul4 low high graph embed
  bv_decide
theorem calibrated8 (x : W 8) :
    cal B8 E8 (D8 x) = x ∧ cal B8 U8 (D8 x) = x := by
  simp only [cal,total,E8,U8,List.foldr_cons,List.foldr_nil]
  unfold gate B8 dot8 D8 mul8
  bv_decide

theorem reuse6 (x y : W 6) :
    let p := meet B10 E6 (graph x) (graph y)
    let q := meet B10 U6 (graph x) (graph y)
    high p = 0 ∧ high q = 0 ∧
    meet B10 E6 (graph x) (graph (low p)) = p ∧
    meet B10 U6 (graph x) (graph (low q)) = q := by
  simp only [meet,total,E6,U6,List.foldr_cons,List.foldr_nil]
  unfold gate B10 B6 B4 dot6 dot4 mul6 mul4 low high graph
  bv_decide
theorem reuse8 (x y : W 8) :
    let p := meet B8 E8 (D8 x) (D8 y)
    let q := meet B8 U8 (D8 x) (D8 y)
    meet B8 E8 (D8 x) (D8 p) = p ∧ meet B8 U8 (D8 x) (D8 q) = q := by
  simp only [meet,total,E8,U8,List.foldr_cons,List.foldr_nil]
  unfold gate B8 dot8 D8 mul8
  bv_decide

#print axioms calibrated6
#print axioms calibrated8
#print axioms reuse6
#print axioms reuse8
end Blueprint19
