import Std

/-! The low-to-high bits are A, B, E, F. A=12, E=F=13.
    For each B, both words read the same on A and E. Their relative
    word on arbitrary local columns adds the indicated wedge. -/
namespace Four
set_option autoImplicit false
abbrev M := BitVec 4
abbrev W := List Nat

def execute (rows : List M) (f : M) : W → W × M
  | [] => ([],0)
  | a :: w =>
    if f.getLsbD a then
      let t := execute rows (f ^^^ rows[a]!) w
      (a :: t.1, t.2 ^^^ (1 <<< a))
    else execute rows f w

def dot (x y : M) : Bool :=
  (List.range 4).foldl (fun z i => z ^^ (x.getLsbD i && y.getLsbD i)) false

def wedge (r f : M) : M :=
  (if dot 12 f then r else 0) ^^^ (if dot r f then 12 else 0)

def check (rows : List M) (r : M) (u v : W) : Bool :=
  ((execute rows rows[0]! u).1 == (execute rows rows[0]! v).1) &&
  ((execute rows rows[2]! u).1 == (execute rows rows[2]! v).1) &&
  (List.range 16).all fun n =>
    let f := BitVec.ofNat 4 n
    (execute rows f (u ++ v.reverse)).2 == wedge r f

set_option maxRecDepth 8192
set_option maxHeartbeats 2000000

theorem middle : check [12,12,3,3] 3 [0,1,2,3] [2,3,0,1] = true := by decide
theorem star : check [14,13,3,3] 7 [0,2,1,3,2] [2,3,0,2,1] = true := by decide
theorem leaf : check [14,1,1,1] 6 [0,1,2,3,0] [1,2,3,0,1,2,3] = true := by decide
#print axioms middle
#print axioms star
#print axioms leaf
end Four
