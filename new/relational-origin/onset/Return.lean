import Std

namespace Origin
-- Three colors encode the three nonzero vectors of a binary plane. A state
-- has roles (u,v) of colors (a,c) and (x,y) of color b. Choose a singleton
-- actor and a duplicate recipient. The recipient takes the other singleton's
-- color. State entries are role indices, not a source of extra input.
structure Frame where
  u : Nat
  v : Nat
  x : Nat
  y : Nat
  a : Nat
  c : Nat
  b : Nat

def root : Frame := ⟨0,2,1,3,1,3,2⟩
def key (s : Frame) := (2^s.x + 2^s.y : Nat)
def restored (s : Frame) :=
  (s.b == 2) && (((s.u == 0) && (s.a == 1) && (s.c == 3)) ||
    ((s.u == 2) && (s.a == 3) && (s.c == 1)))
def hit (s : Frame) (swapA swapT : Bool) : Nat × Frame :=
  let (i,k,a,c) := if swapA then (s.v,s.u,s.c,s.a) else (s.u,s.v,s.a,s.c)
  let (j,l) := if swapT then (s.y,s.x) else (s.x,s.y)
  (10*i+j, ⟨i,l,j,k,a,s.b,c⟩)
def next (s : Frame) := [hit s false false, hit s false true,
                         hit s true false, hit s true true]

-- Explore simple table circuits. On return to root test the transported
-- colors, independently of signs and ambient radical components.
def circuits : Nat → Frame → List Nat → List Nat → List (List Nat × Bool)
| 0, _, _, _ => []
| fuel+1, s, seen, rev =>
    (next s).flatMap fun (ij,t) =>
      if key t == 10 then [((ij::rev).reverse, restored t)]
      else if seen.contains (key t) then []
      else circuits fuel t (key t::seen) (ij::rev)

def paths := circuits 6 root [] []
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
theorem octahedron : paths.length = 104 ∧
    (paths.filterMap (fun p => if p.2 then some p.1 else none)) =
      [[1,1],[1,31,21],[3,3],[3,13,23],[21,21],[21,31,1],[23,23],[23,13,3]] := by
  decide +kernel

-- Reversing a product or inserting inverse commands is a signed choice.
-- Product accumulation in the actual four-slot lift uses axes A,B,T and
-- an independent central sign. Signed normal form is A^a B^b T^t (-1)^s.
structure W where
  a : Bool
  b : Bool
  t : Bool
  s : Bool
  deriving DecidableEq
def mul (p q : W) : W :=
  ⟨p.a ^^ q.a, p.b ^^ q.b, p.t ^^ q.t,
   p.s ^^ q.s ^^ (p.a && q.a) ^^ (p.b && q.b) ^^ (p.t && q.t) ^^
     ((p.b ^^ p.t) && q.a)⟩
def A : W := ⟨true,false,false,false⟩
def B : W := ⟨false,true,false,false⟩
def T : W := ⟨false,false,true,false⟩
def C := mul A B
def seed := [A,B,C,T]
def write (z : List W) (ij : Nat) :=
  let d := ij % 10
  z.set d (mul (z[d]?.getD A) (z[ij / 10]?.getD A))
def exact (p : List Nat) := decide (p.foldl write seed = seed)
theorem selector : (paths.filterMap fun p =>
    if p.2 && exact p.1 then some p.1 else none) = [[23,13,3]] := by
  decide +kernel

theorem twoSheets : ∀ ij ∈ [1,3,21,23], exact [ij,ij,ij,ij] = true ∧
    exact [ij,ij] = false := by decide +kernel

-- For arbitrary requests a positive birth forgets its birthplace.
theorem made (a b : Bool) : (false ^^ (a && b)) = true ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> decide

-- A trace with the same strict past can always end here, in a prefix-closed
-- semantics. No hypothesis on which moves are enabled.
theorem stop {α : Type} (ok : List α → Prop)
    (pref : ∀ x y, ok (x ++ y) → ok x) (h : List α) (e : α)
    (tail : List α) (possible : ok (h ++ e :: tail)) :
    ∃ suffix : List α, ok (h ++ suffix) ∧ ¬ ∃ a l, suffix = a :: l :=
  ⟨[], by simpa using pref h (e :: tail) possible, by simp⟩

#print axioms octahedron
#print axioms selector
#print axioms twoSheets
#print axioms made
#print axioms stop
end Origin

namespace Origin
-- If a dependency uses the destination then it toggles the source coefficient.
-- Holding its weight leaves the destination outside that dependency.
theorem arity (i j : Bool) :
    ((i ^^ j).toNat = i.toNat) ↔ j = false := by cases i <;> cases j <;> decide

-- With an arity-preserving hit only the outsider changes. State cold
-- records the sole actor missing that outsider. A hit swaps the cold one
-- with the other hot actor. Store the target just for the proof of a bound.
def axes := [A,B,C]
def viable : Nat → Nat → W → List (Nat × W) → List (List Nat)
| 0, _, _, _ => [[]]
| n+1, cold, x, seen => [0,1,2].flatMap fun i =>
    if i == cold then [] else
    let k := 3-i-cold
    let y := mul x (axes[i]?.getD A)
    if seen.any (fun p => p.1 == k && p.2.s != y.s || p.1 == k &&
        (p.2.a != y.a || p.2.b != y.b || p.2.t != y.t)) then []
    else (viable n k y ((cold,x)::seen)).map (fun tail => i::tail)
def good (n : Nat) := viable n 1 T []
theorem depth : good 1 = [[0],[2]] ∧ good 2 = [[0,1],[2,1]] ∧
    good 3 = [[2,1,0]] := by decide +kernel
#print axioms arity
#print axioms depth
end Origin
