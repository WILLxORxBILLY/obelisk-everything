import Std
namespace MaskFork

-- A frame is its three row masks in the abstract basis (b,x,y).
abbrev Frame := Nat × Nat × Nat
def id3 : Frame := (1,2,4)

def move (F : Frame) (v d : Nat) : Frame :=
  (F.1 ^^^ (if v &&& 1 == 0 then 0 else d),
   F.2.1 ^^^ (if v &&& 2 == 0 then 0 else d),
   F.2.2 ^^^ (if v &&& 4 == 0 then 0 else d))

def full (F : Frame) : Bool :=
  let a := F.1
  let b := F.2.1
  let c := F.2.2
  a != 0 && b != 0 && c != 0 && a != b && a != c && b != c && (a ^^^ b) != c

def valid (F : Frame) : List (Nat × Nat) → Bool
  | [] => F == id3
  | (v,d)::rest =>
    let G := move F v d
    full G && valid G rest

def steps (secret : Bool) (P : Frame) : List (Nat × Nat) :=
  let u := P.1
  let v := P.2.1
  let w := P.2.2
  [(u,3),(v,6),(w,7)] ++
    (if secret then [(u,4),(v,1),(u ^^^ v ^^^ w,7)] else [(v,6),(u,3),(w,7)])

def labels : List Nat := [1,3,5,7]
def choices : List Frame := [3,7].flatMap fun u =>
  labels.flatMap fun v => labels.map fun w => (u,v,w)
def good (s : Bool) : List Frame := choices.filter fun p => valid id3 (steps s p)

set_option maxRecDepth 10000
set_option maxHeartbeats 1000000

theorem leftTable : good false =
    [(3,5,3),(3,5,5),(3,7,5),(7,1,3)] := by decide

theorem rightTable : good true =
    [(3,7,1),(7,1,3),(7,7,5)] := by decide

theorem incompatible (p : Frame) (ha : p ∈ good false) (hb : p ∈ good true) :
    p = (7,1,3) := by
  rw [leftTable] at ha
  rw [rightTable] at hb
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ha hb
  rcases ha with rfl|rfl|rfl|rfl <;> simp_all

theorem repaired : valid id3
    [(3,3),(7,6),(5,7),(4,7),(3,4),(7,1),(5,7)] = true := by decide
theorem broken : valid id3 (steps true (3,7,5)) = false := by decide

-- If the space of all physical rows plus all physical directions has
-- already reached its bound, a further independent row would overflow it.
theorem room (x y pairRank n cap : Nat) (tight : x+y = cap)
    (enough : cap ≤ n) (visible : 1 ≤ pairRank) :
    x+1+y ≤ n+pairRank := by omega

#print axioms leftTable
#print axioms rightTable
#print axioms incompatible
#print axioms repaired
#print axioms broken
#print axioms room
end MaskFork
