import Observer
namespace Eight
set_option maxRecDepth 7000
set_option maxHeartbeats 10000000

def roots (u : Bool) : List G :=
  if u then [14,13,11,7,16,32,64,128] else [1,2,4,8,16,32,64,128]

def path (u : Bool) : List (Nat × Nat) :=
  if u then [(8,5),(5,3),(3,6),(0,1),(5,1)] else [(8,5),(0,1),(5,1),(1,2),(2,6)]

abbrev Bank := List W
def atSlot (v : Bank) (i : Nat) : W := v[i]?.getD (0,false)
def init (u : Bool) : Bank := (roots u).map fun x => (x,false)
def child (v : Bank) := mul (atSlot v 0) (atSlot v 1)
def born (u : Bool) := let v := init u; v ++ [child v]
def shear (v : Bank) (undo : Bool) (i j : Nat) : Bank :=
  let a := atSlot v i
  v.set j (mul (atSlot v j) (if undo then inv a else a))
def prepared (u : Bool) := shear (born u) false 6 8
def walk (undo : Bool) (v : Bank) : List (Nat × Nat) → Option Bank
  | [] => some v
  | (i,j) :: tail =>
    if i < v.length && j < v.length && i != j && B (atSlot v i).1 (atSlot v j).1
    then walk undo (shear v undo i j) tail
    else none

def holding (u : Bool) : Bank :=
  (installed u).zip (if u then [false,false,false,false,false,false,false,false,true]
      else [false,false,true,false,false,false,true,false,true])

def legalBirth (u : Bool) :=
  B (atSlot (init u) 0).1 (atSlot (init u) 1).1 &&
    (atSlot (born u) 8).1 == 3 && (atSlot (born u) 6).1 == 64 &&
    !B 3 64 && (atSlot (prepared u) 8).1 == 67

theorem open8 (u : Bool) : legalBirth u = true := by
  cases u <;> decide +kernel

def issued (u : Bool) : Option Bank := walk false (prepared u) (path u)


theorem install5 (u : Bool) : issued u = some (holding u) := by
  cases u <;> decide +kernel

theorem undo5 (u : Bool) : walk true (holding u) (path u).reverse = some (prepared u) := by
  cases u <;> decide +kernel

def closing (u : Bool) := shear (prepared u) true 6 8
theorem close8 (u : Bool) :
    closing u = born u ∧ atSlot (closing u) 8 = child (closing u) ∧ (closing u).take 8 = init u := by
  cases u <;> decide +kernel

def byAxis (u : Bool) : List Nat := if u then [6,1,8,5,3] else [6,1,8,5,2]
def actor (u : Bool) (n : Nat) := atSlot (holding u) (((byAxis u)[n]?).getD 9)
def target (u : Bool) := atSlot (holding u) 7
def witness (u : Bool) := mul (target u) (actor u 0)

theorem held (u : Bool) :
    (List.range 5).map (fun i => (actor u i).1) = [36,96,67,99,100] ∧
    target u = (128,false) ∧ (witness u).1 = 164 ∧
    B (target u).1 (actor u 0).1 = true ∧ (atSlot (holding u) 4).1 = 16 := by
  cases u <;> decide +kernel

end Eight
#print axioms Eight.open8
#print axioms Eight.install5
#print axioms Eight.undo5
#print axioms Eight.close8
#print axioms Eight.held
