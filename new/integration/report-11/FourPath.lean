import Std

namespace FourPath
def masks : List Nat := [0,0,34,5,17,66,5,1,1,133,2,8,2,261]
def edges : List (List Nat × List Nat) :=
 [([0,1],[7,8]),([0,1],[10,12]),([3,6],[7,8]),([0,1],[11]),([4],[7,8]),
  ([2],[10,12]),([5],[10,12]),([3,6],[9]),([3,6],[13])]
theorem allEdges :
    (edges.zipIdx.all fun ((l,r),i) =>
       l.all fun x => r.all fun y => (masks[x]! ^^^ masks[y]!) == 2^i) = true := by decide

def word (f : α → Bool) (l : List α) (b : Bool) :=
    l.foldl (fun c j => c != f j) b
theorem parity (f g h : α → Bool) (inc : ∀ a, (f a != g a) = h a)
    (l : List α) (s t : Bool) :
    (word f l s != word g l t) = word h l (s != t) := by
  induction l generalizing s t with
  | nil => rfl
  | cons a l ih =>
    change (word f l (s != f a) != word g l (t != g a)) = word h l ((s != t) != h a)
    rw [ih, ← inc]
    congr 1
    cases s <;> cases t <;> cases f a <;> cases g a <;> decide

-- The finite sign convention handles roots, null directions and vanishing coefficients.
inductive Sign | neg | zero | pos deriving DecidableEq
def code : Sign → Int
 | .neg => -1
 | .zero => 0
 | .pos => 1
def cross (s t : Sign) := (code s * code s * (code t * code t) - code s * code t)
theorem signGaps : ∀ s t, cross s t =
    if (s=Sign.neg ∧ t=Sign.pos) ∨ (s=Sign.pos ∧ t=Sign.neg) then 2 else 0 := by
  intro s t
  cases s <;> cases t <;> decide
theorem positiveWeight : ∀ x : Sign, (0 < 1 + code x) ↔ x ≠ Sign.neg := by
  intro x
  cases x <;> decide
theorem intervalWeight : ∀ x y, (0 < (1+code x)*(1+code y)) ↔
    (x ≠ Sign.neg ∧ y ≠ Sign.neg) := by
  intro x y
  cases x <;> cases y <;> decide

def headSign : List Sign → Int
 | [] => 0
 | x::xs => code x+(1-code x*code x)*headSign xs
theorem skipZero (xs : List Sign) : headSign (.zero :: xs) = headSign xs := by
  simp [headSign,code]
theorem fixedFirst (s : Sign) (xs : List Sign) (hn : s ≠ Sign.zero) :
    headSign (s::xs) = code s := by
  cases s <;> simp_all [headSign,code]

def count (C : Nat → Nat) : Nat → Nat
 | 0 => 0
 | n+1 => count C n + C (n+1)
theorem priceCount (C : Nat → Nat) (D : Nat)
    (spec : ∀ i, 0 < i → C i = if D ≤ i then 1 else 0) (h : 0 < D) (k : Nat) :
    count C k = k+1-D := by
  induction k with
  | zero => simp [count]; omega
  | succ k ih =>
    rw [count,ih,spec (k+1) (by omega)]
    split <;> omega
theorem dimension (C : Nat → Nat) (D n : Nat) (pos : 0 < D) (ub : D ≤ 2*n)
    (spec : ∀ i, 0 < i → C i = if D ≤ i then 1 else 0) :
    2*n-count C (2*n-1) = D := by
  rw [priceCount C D spec pos]
  omega

theorem basisDegree (m i j k t : Nat)
    (h : i ≤ 4*m) (g : j ≤ 4*m) (w : k ≤ 4*m) (x : t ≤ 4) :
    i+j+k+t ≤ 12*m+8 := by omega
theorem dropDegree (i h : Nat) (h1 : 5 ≤ i) (h2 : h ≤ 3) : i-5+h+2 ≤ i := by omega
theorem exactlyFour (e c k a : Nat) (h : e = 2*k+c+a) (bound : e ≤ 9)
    (pos : 1 ≤ c) (saving : k ≥ 4) : k=4 ∧ c=1 ∧ a=0 := by omega
theorem transpositionPower : 55%11=0 ∧ 55%5=0 ∧ 55%2=1 := by decide
theorem noBiggerSaving (s : Nat) (hs : 1 ≤ s) (h : 5*s < 2*(2*s+1)) :
    s=1 := by omega
end FourPath
#print axioms FourPath.allEdges
#print axioms FourPath.parity
#print axioms FourPath.signGaps
#print axioms FourPath.positiveWeight
#print axioms FourPath.intervalWeight
#print axioms FourPath.skipZero
#print axioms FourPath.fixedFirst
#print axioms FourPath.priceCount
#print axioms FourPath.dimension
#print axioms FourPath.basisDegree
#print axioms FourPath.dropDegree
#print axioms FourPath.exactlyFour
#print axioms FourPath.transpositionPower
#print axioms FourPath.noBiggerSaving

namespace FourPath
theorem bankSizes (k h c L U W : Nat) (hk : h ≤ k)
    (trees : L + 2*c = 2*h) (hubs : U ≤ L) (banks : W ≤ k) :
    U + W + 2*c ≤ 3*k := by omega
theorem limitWeight (s m b w : Int) (hb : 0 ≤ b) (proj : m ≤ s+b)
    (total : s+2*b-2-m ≤ w) :
    -2 ≤ w ∧ (w = -2 → b = 0 ∧ m = s) ∧
       (w = -1 → b = 0 ∨ (b = 1 ∧ m = s+1)) := by omega
theorem residue (j k c extras weight : Int) (hj : c + extras ≤ j)
    (hw : weight = 2*extras-k) (lo : -2*c ≤ weight) : k ≤ 2*j := by omega
theorem saturatedStep (n base k j : Nat) (h : n = base + j) :
    2*base + k ≤ 2*n ↔ k ≤ 2*j := by omega
end FourPath
#print axioms FourPath.bankSizes
#print axioms FourPath.limitWeight
#print axioms FourPath.residue
#print axioms FourPath.saturatedStep
