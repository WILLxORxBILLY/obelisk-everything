import Extract
namespace Blueprint19
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 10000

def axis6 : List (W 6) := [1,2,4,8,16,32]
def axis8 : List (W 8) := [1,2,4,8,16,32,64,128]
def axis10 : List (W 10) := [1,2,4,8,16,32,64,128,256,512]

def onColumn {r} (B : Pairing r) (w : List (W r)) (x out : W r) : Bool :=
  run B w x == out && run B w.reverse out == x

theorem basis8 : axis8.all (fun x =>
    onColumn B8 cubeA x (D8 x) && onColumn B8 cubeB x (D8 x)) := by decide +kernel
theorem basis6 : axis6.all (fun x =>
    onColumn B10 five (embed x) (graph x) && project (graph x) == embed (D6 x)) := by decide +kernel
theorem basis10 : axis10.all (fun x =>
    onColumn B10 packet x (full x) && onColumn B10 seven x (full x) &&
    onColumn B10 best7 x (full x)) := by decide +kernel
#print axioms basis8
#print axioms basis6
#print axioms basis10
end Blueprint19
