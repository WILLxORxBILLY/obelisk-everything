import Std

/- Lean 4.36.0, no Mathlib. Finite certifications and algebraic reduction. -/
namespace Common
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

def par (x : Nat) : Bool :=
  (((x ^^^ (x >>> 1) ^^^ (x >>> 2) ^^^ (x >>> 3) ^^^ (x >>> 4) ^^^ (x >>> 5)) &&& 1) == 1)
def part (a x : Nat) := (a &&& x) ^^^ (if par (a &&& x) then a else 0)
def piece (a x y : Nat) : Nat := if par (x &&& a) && par (y &&& a) then a else 0
def prod (r : List Nat) (x y : Nat) := r.foldl (fun z a => z ^^^ piece a x y) 0
def err (r : List Nat) (x y : Nat) := prod r x (prod r x y) ^^^ prod r x y
def basis := [1,2,4,8,16,32]
def G := [[38,37,35,8,16,7],[42,41,4,35,16,11],[50,49,4,8,35,19]]
def bad := [7,11,19,35,37,38,41,42,49,50]
def alt := [4,8,16,28,31,61,62,35]
def iso (r : List Nat) := basis.all fun x => prod r x x == x && prod r x 63 == x
def delta (x y : Nat) : Nat :=
  let h := part 35 x
  let k := part 28 x
  (if par (h &&& y) then k else 0) ^^^ (if par (k &&& y) then h else 0)
theorem diagonal : (bad::alt::G).all iso = true := by decide +kernel
theorem same : basis.all (fun x => basis.all (fun y =>
    prod bad x y == prod alt x y)) = true := by decide +kernel
theorem polar : (List.range 64).all (fun x => basis.all (fun y =>
    err bad x y == delta x y)) = true := by decide +kernel
theorem sweep : (G.all (fun r => (List.range 64).all fun x =>
    basis.all fun y => err r x y == 0)) = true := by decide +kernel
theorem beforeAfter : prod bad 5 8 = 34 ∧ prod bad 5 34 = 0 ∧
    (basis.all (fun x => basis.all fun y => err bad x y == 0)) = true := by decide +kernel

-- Values of the coefficient selector in bit positions 2,3,4.
def label (r : List Nat) := (prod r 1 2 >>> 2) &&& 7
theorem select : (G ++ [bad]).map label = [1,2,4,7] := by decide +kernel

-- Symplectic two-dimensional residual, three possible nonzero lines.
abbrev W := Bool × Bool
def pair (p q : W) := xor (p.1 && q.2) (p.2 && q.1)
def plus (p q : W) : W := (xor p.1 q.1,xor p.2 q.2)
def O : W := (false,false)
theorem color : ∀ p q : W,
    pair p q = true ↔ p ≠ O ∧ q ≠ O ∧ p ≠ q := by
  rintro ⟨a,b⟩ ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide
theorem line : ∀ p q : W, p ≠ O → pair p q = false → q = O ∨ q = p := by
  rintro ⟨a,b⟩ ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

-- The defect image of each index is on one line. Two different lines
-- fail the pair test whenever each is witnessed at an exclusive argument.
theorem separated {I : Type} (f g : I → W) (x y : I)
    (hx : f x ≠ O) (hy : g y ≠ O) (ne : f x ≠ g y)
    (gx : g x = O) (fy : f y = O) :
    pair (plus (f x) (g x)) (plus (f y) (g y)) = true := by
  rw [gx,fy]
  have add : ∀ a : W, plus a O = a ∧ plus O a = a := by
    rintro ⟨a,b⟩
    cases a <;> cases b <;> decide
  rw [(add _).1,(add _).2]
  exact (color _ _).mpr ⟨hx,hy,ne⟩

-- Cost equality for any list of local incidence menus. The left hand
-- side is the vertex part of the subdivision edge weight.
def cost : List (Nat × Nat) → Nat
  | [] => 0
  | (d,c)::l => d*c + cost l
def tax : List (Nat × Nat) → Nat
  | [] => 0
  | (d,c)::l => (if d = 3 then c else 0) + tax l
def base : List (Nat × Nat) → Nat
  | [] => 0
  | (_,c)::l => c + base l
theorem joinCost (l : List (Nat × Nat)) (ok : ∀ z ∈ l, z.1 = 1 ∨ z.1 = 3) :
    cost l = base l + 2*tax l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have t := ih (fun z h => ok z (List.mem_cons_of_mem _ h))
    obtain ⟨d,c⟩ := a
    have hc : d = 1 ∨ d = 3 := ok (d,c) (by simp)
    rcases hc with rfl | rfl <;> simp [cost,tax,base,t] <;> omega

-- Each odd petal must pay an odd mismatch count unless its bridge is
-- selected at the hub. Summing over the three disjoint edge sets.
theorem flower (a b c x y z : Nat) (hub : a+b+c=1 ∨ a+b+c=3)
    (ax : (a+x)%2=1) (by' : (b+y)%2=1) (cz : (c+z)%2=1) :
    2 ≤ x+y+z + (if a+b+c=3 then 2 else 0) := by split <;> omega

#print axioms diagonal
#print axioms same
#print axioms polar
#print axioms sweep
#print axioms beforeAfter
#print axioms select
#print axioms separated
#print axioms line
#print axioms joinCost
#print axioms flower
end Common

namespace Binding
set_option autoImplicit false
open Common
-- b,d are first and return hit bits, h is the cross hit.
-- u,v,w read the first, middle and return actors at one arbitrary readout.
def echo (b d h u v w : Bool) :=
  xor (xor (b && u) (b && v)) (xor (xor d (b && h)) (b && d) && w)
def bypass (b d h u w : Bool) :=
  xor (b && u) (xor d (b && h) && w)

theorem missed : ∀ b d h u v w : Bool,
    xor (xor (echo b d h u v w) (bypass b d h u w)) (xor (b && v) (d && w)) =
      ((!b) && d && w) := by decide

def probes := [53,57,62,30] -- B applied to 7,11,35,50
def image : List Nat → Nat → Nat
  | [],_ => 0
  | v::vs,m => (if m%2=1 then v else 0) ^^^ image vs (m/2)
def independent (vs : List Nat) :=
  (List.range (2^vs.length)).all fun m => m == 0 || image vs m != 0
def panel (vs : List Nat) :=
  (vs.all fun i => vs.all fun j =>
    i == j || probes.any fun t => par (i &&& t) != par (j &&& t)) &&
  probes.all fun t => independent (vs.filter fun v => par (t &&& v))
theorem certificate : (bad::G).all panel = true ∧ 2^3 < bad.length := by decide +kernel

-- If no route goes from miss to hit, the count forces no converse change either.
theorem balanced (hh mh hm : Nat) (same : hh + mh = hh + hm) (s : mh=0) :
    hm=0 := by omega
#print axioms missed
#print axioms certificate
#print axioms balanced
end Binding

namespace Receipt
-- Clearing a common denominator D for r, ab and q*e (R,A,Q respectively).
-- (r-ab)^2 - e(d-e) = r² - 2ab*r + q*e*(1-r).
theorem quadratic (R A Q D : Int) :
    (R-A)^2 - (A^2 - Q*(D-R)) = R^2 - (2*A+Q)*R + Q*D := by grind
-- For m=3, e=1/5 put r=(9 + sqrt 41)/20.
theorem root (R D : Int) (h : (20*R-9*D)^2=41*D^2) :
    10*R^2-9*D*R+D^2=0 := by grind
#print axioms quadratic
#print axioms root
end Receipt
