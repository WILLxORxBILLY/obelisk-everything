import Std
set_option autoImplicit false
namespace Return30

-- In the algebra of I,C,J with C^2=32I-4C+32J and CJ=64J.
structure Elem where
  unit : Int
  edge : Int
  all : Int
deriving DecidableEq, Repr

def mul (p q : Elem) : Elem :=
  ⟨p.unit*q.unit+32*p.edge*q.edge,
   p.unit*q.edge+p.edge*q.unit-4*p.edge*q.edge,
   p.unit*q.all+p.all*q.unit+32*p.edge*q.edge+
   64*(p.edge*q.all+p.all*q.edge)+135*p.all*q.all⟩

def frame : Elem := ⟨36,-9,4⟩
def inverse : Elem := ⟨516,-3,-1⟩
def overlap : Elem := ⟨1584,9,16⟩

theorem projection : mul frame frame = ⟨108*36,-108*9,108*4⟩ := by decide
theorem square : (36+4:Int)^2=1584+16 ∧ (-9+4:Int)^2=9+16 ∧ (4:Int)^2=16 := by decide
theorem inversion : mul overlap inverse = ⟨4320*189,0,0⟩ := by decide
theorem eigenpair : 1584+9*(4:Int)=1620 ∧ (1584:Int)-9*8=1512 := by decide

-- Floor after dropping all positive diagonal terms, denominator 189*225*250.
theorem psd_floor (z m : Int)
    (h : (z=189 ∧ m=1) ∨ (z=17451 ∧ m=119) ∨ (z=17325 ∧ m=120)) :
    0 < 4*z-540*m := by omega
theorem gain (p avg d : Int) (h : d=3*avg+40*(p-avg)) :
    40*(3*avg)+3*(d-3*avg)=120*p := by omega
theorem terminal : (3+53+619=675 ∧ 3+653+19=675) := by decide
theorem padding_fails : (3*111+80*((104:Int)-111))<0 := by decide

-- Algebraic cancellation of signed decoder weights.
theorem reprepare (n : Nat) (m : Int) (p v a : Nat → Int)
    (joint : ∀ i, i < n → p i = m * v i) :
    ((List.range n).map (fun i => p i * a i)).sum =
    m * ((List.range n).map (fun i => v i * a i)).sum := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h := ih (fun i hi => joint i (by omega))
    simp only [List.range_succ, List.map_append, List.map_cons, List.map_nil,
      List.sum_append,List.sum_cons,List.sum_nil, h,joint n (by omega)]
    grind

theorem loss (r s t : Nat) (h : r ≤ (144-135)+(144-s)+t)
    (v : s=131 ∧ (t=34 ∨ t=97)) : (t=34 ∧ 144-r≥88) ∨ (t=97 ∧ 144-r≥25) := by omega

theorem saturation (r k : Nat) (lower : 40 ≤ r) (x : r ≤ 9+k)
    (upper : k ≤ 144-113) : r=40 ∧ k=31 := by omega

-- The only nontrivial double-occupancy candidates of the two main phases.
def spectra : List (Nat × Nat) :=
 (List.range 13).filterMap fun k =>
   if k ≤ 6 ∧ k*k+(12-k)*(12-k) ≥ 88 ∧ 2*k*(12-k) ≥ 25 then some (12-k,k) else none
theorem roots : spectra = [(10,2),(9,3)] := by decide +kernel

theorem cube (a b c : Bool) : (a ^^ b) ^^ (a ^^ c) = (b ^^ c) := by
  cases a <;> cases b <;> cases c <;> decide

def opts : List Int := [-1,0,1]
def passes (w : List (Int × Int)) (cap : Int := 50) : List (Int × Int × Int) :=
  let g := fun (x : Int) (v : Int) => if x == 0 then 2*v else v
  let row := fun (x : Int) (i : Nat) =>
    let (n,t) := w[i]?.getD (0,0)
    (g x n,g x t,x*n)
  opts.flatMap fun a => opts.flatMap fun b => opts.filterMap fun c =>
    let (d,t,u) := row a 0
    let (e,r,v) := row b 1
    let (f,s,w') := row c 2
    let n := d+e+f
    let y := t+r+s
    if n < cap ∧ u+v+w'=y ∧ 120*y%n=0 ∧ (w.length=3 ∨ c=0) then some (a,b,c) else none

theorem pairBlock : passes [(1,1),(7,5),(20,10)]=[(1,0,1)] := by decide +kernel
theorem wedge : passes [(7,5),(21,9)]=[(-1,1,0)] := by decide +kernel
theorem halves : passes [(1,1),(20,10),(14,4)]=[] ∧ passes [(7,5),(28,10)]=[] := by decide +kernel
theorem odd (a b c : Int) (_x : a=1 ∨ a= -1) (y : b=1 ∨ b= -1) (z : c=1 ∨ c= -1) :
    7*a+20*b+21*c ≠ 24 := by omega
theorem delay (d : Nat) (h : d < 50) : 6 + (d*d-135) + 1 ≤ 2273 := by
  have hs := Nat.mul_le_mul (show d ≤ 49 by omega) (show d ≤ 49 by omega)
  omega
end Return30
open Return30
#print axioms projection
#print axioms square
#print axioms inversion
#print axioms eigenpair
#print axioms psd_floor
#print axioms gain
#print axioms terminal
#print axioms padding_fails
#print axioms reprepare
#print axioms loss
#print axioms saturation
#print axioms roots
#print axioms cube
#print axioms pairBlock
#print axioms wedge
#print axioms halves
#print axioms odd
#print axioms delay

namespace Return30
theorem cutoffTwice (d : Nat) (h : d < 70) : 2*(d*d+134) ≤ 9790 := by
  have hs := Nat.mul_le_mul (show d ≤ 69 by omega) (show d ≤ 69 by omega)
  omega
theorem pairsTooFew (n r : Nat) (a : n ≤ 34) (b : 4*r ≤ 3*n) : r < 28 := by omega
theorem flipTest (n p : Int) (a : n < 70) (b : p = 4 ∨ p = 8) :
    n - 2*(12+20) < p+7 := by omega
theorem wide :
    passes [(1,1),(7,5),(20,10)] 70 = [(1,0,1)] ∧
    passes [(7,5),(21,9)] 70 = [(-1,1,0)] ∧
    passes [(1,1),(20,10),(14,4)] 70 = [(0,1,0)] ∧
    passes [(7,5),(28,10)] 70 = [] := by decide +kernel
theorem qubits : 2^5 < 50 ∧ 50 ≤ 2^6 ∧ 2^6 < 70 ∧ 100 ≤ 2^7 := by decide
end Return30
#print axioms cutoffTwice
#print axioms pairsTooFew
#print axioms flipTest
#print axioms wide
#print axioms qubits
