import Std
set_option maxHeartbeats 5000000
set_option maxRecDepth 12000
namespace Boundary

abbrev V := BitVec 8
def odd (x : V) := x[0] ^^ x[1] ^^ x[2] ^^ x[3] ^^ x[4] ^^ x[5] ^^ x[6] ^^ x[7]
def hit (x a : V) := odd (x &&& a)
def basis : List V := [1,2,4,8,16,32,64,128]
def rows : List V := [24,72,88,96,132,144,152,205,219,242]
def col (a : V) := (rows.map (fun x => hit x a)).reverse.foldl
  (fun (n : Nat) b => 2*n + b.toNat) 0
def delta (a : V) := rows.foldl (fun y x => if hit x a then y ^^^ x else y) 0
def turn (x a : V) := if hit x a then x ^^^ delta a else x
def run (x : V) (w : List V) := w.foldl turn x
def states (x : V) : List V → List V
  | [] => [x]
  | a :: w => x :: states (turn x a) w
def hot (x : V) : List V → Bool
  | [] => true
  | a :: w => hit x a && hot (turn x a) w
def alt : List V := [46,218,41,14,250,212,221]
theorem historical : (alt ++ [32]).map col = [95,476,591,599,980,907,972,520] ∧
    (alt ++ [32]).Nodup ∧ (alt ++ [32]).all (fun a => (rows.filter (fun t => hit t a)).length % 4 == 2) := by
  decide +kernel
theorem route : hot 96 alt ∧ states 96 alt = [96,20,38,36,194,98,182,242] ∧
    (states 96 alt).Nodup ∧ turn 96 32 = 242 ∧ hot 242 alt = false := by decide +kernel
theorem transfer : basis.map (fun x => run x alt) = basis.map (fun x => turn x 32) := by
  decide +kernel
theorem elementary : states 96 [64,32,64] = [96,244,102,242] ∧ hot 96 [64,32,64] ∧
    basis.map (fun x => run x [64,32,64]) = basis.map (fun x => turn x 32) := by decide +kernel

-- Exact numerator of an ordered Majorana product. Appending a later
-- rotor multiplies on the left. The sign counts inversions between supports.
def cross (a b : Nat) := (List.range 10).foldl
  (fun z i => z ^^ (b.testBit i && ((List.range (9-i)).foldl
       (fun y j => y ^^ a.testBit (i+1+j)) false))) false
abbrev Poly := List (Nat × Int)
def add (p : Poly) (k : Nat) (v : Int) : Poly :=
  match p with
  | [] => [(k,v)]
  | (j,t)::r => if j = k then (if t+v = 0 then r else (j,t+v)::r)
                else (j,t)::add r k v
def advance (p : Poly) (a : Nat) :=
  p.foldl (fun m x => add m (a ^^^ x.1) (if cross a x.1 then -x.2 else x.2)) p
def numerator (w : List Nat) := w.foldl advance [(0,1)]
theorem signed : numerator [95,476,591,599,980,907,972] = [(0,8),(520,8)] := by
  decide +kernel

theorem collision {X Y : Type} (obs : X → Y) (one : X → Bool) (x y : X)
    (same : obs x = obs y) (diff : one x ≠ one y) :
    ¬ ∃ f : Y → Bool, ∀ z, f (obs z) = one z := by
  rintro ⟨f,h⟩
  exact diff ((h x).symm.trans ((congrArg f same).trans (h y)))

-- Any fixed probe ambiguity defeating every common word defeats a selector.
theorem fixedLower {X R W : Type} (obs : X → R) (good : X → W → Prop)
    (x y : X) (same : obs x = obs y) (disjoint : ∀ w, good x w → ¬ good y w) :
    ¬ ∃ f : R → W, ∀ z, good z (f (obs z)) := by
  rintro ⟨f,h⟩
  have hy := h y
  rw [← same] at hy
  exact disjoint _ (h x) hy

#print axioms historical
#print axioms route
#print axioms transfer
#print axioms elementary
#print axioms signed
#print axioms collision
#print axioms fixedLower
def left : List V := [113,49,177,211,162,83,192,113]
def right : List V := [19,76,83,46,61,95,49,19]
theorem eight : hot 219 left ∧ (states 219 left).Nodup ∧
    states 219 left = [219,170,79,194,96,179,121,133,244] ∧
    (states 244 right).Nodup ∧ hot 244 right ∧ run 244 right = 219 ∧
    states 219 [113,19] = [219,170,244] ∧ states 219 [19,113] = [219,133,244] := by decide +kernel
def joined (w : List V) (h : V) :=
  (w.take 7 ++ [h]).Nodup ∧ (w.drop 1 ++ [h]).Nodup ∧
  numerator ((w.take 7).map col) = [(0,8),(col h,8)] ∧
  numerator ((w.drop 1).map col) = [(0,8),(col h,8)]
theorem windows : joined left 19 ∧ joined right 113 := by
  unfold joined
  decide +kernel
#print axioms eight
#print axioms windows
end Boundary
