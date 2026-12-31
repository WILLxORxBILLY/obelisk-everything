import PairFold
import Std

namespace Integration16
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000

def rows (a b c d e f g h i j : Int) :=
  [a, a+e, e+h, b, 2*b+f, 5*a+c+3*e, 8*a+3*c+9*e+g+3*h,
   3*a+3*c+9*e+3*g+9*h+3*j, 9*b+d+4*f, 20*b+4*d+16*f+4*i]

def unpack (v : List Int) : List Int :=
  let x := fun k : Nat => v[k]?.getD 0
  [x 0, x 3, -2*x 0-3*x 1+x 5, - x 3-4*x 4+x 8, - x 0+x 1, -2*x 3+x 4,
   4*x 0+3*x 1-3*x 2-3*x 5+x 6, x 0-x 1+x 2,
   4*x 3-x 8+x 9/4, -3*x 0+2*x 5-x 6+x 7/3]

theorem inverse (a b c d e f g h i j : Int) :
    unpack (rows a b c d e f g h i j) = [a,b,c,d,e,f,g,h,i,j] := by
  simp [unpack,rows]
  all_goals omega

theorem selected (b d f : Int) :
    (9*b+d+4*f) - b - 4*(2*b+f) = d := by omega

theorem cornerGap (b d f : Int) (z : 9*b+d+4*f = b+4*(2*b+f)) : d = 0 := by omega
theorem halves (r u v x : Int) (a : u ≤ x+r) (b : x ≤ v+r) (h : 2*r < u-v) :
    False := by omega

theorem common_suffix {X Y : Type} (p q : X) (next : X → X) (verdict : X → Y)
   (d : verdict (next p) ≠ verdict (next q)) : p ≠ q := by
  intro e
  exact d (congrArg (fun x => verdict (next x)) e)

theorem pull {X : Type} (step : X → X) (inj : Function.Injective step) (a b : X)
    (h : a ≠ b) : step a ≠ step b := fun e => h (inj e)

def prefixTotal (d : Nat → Nat) : Nat → Nat
| 0 => d 0
| t+1 => prefixTotal d t + d (t+1)

theorem rejection (d b : Nat → Nat) (grow : ∀ t, b (t+1) ≥ b t + d t)
    (t : Nat) : b t + d t ≥ prefixTotal d t := by
  induction t with
  | zero => simp [prefixTotal]
  | succ t ih =>
    have := grow t
    rw [prefixTotal]
    omega

def live (i : Nat) : Nat :=
  [1,1,2,4,8,8,16,32,32,64,128,256,256,512,1024][i]?.getD 0
theorem cube : prefixTotal live 14 = 2344 := by decide +kernel
theorem binary : 2^14 < 25532 ∧ 25532 ≤ 2^15 := by decide
theorem tagged : 127654 + 6 = 5*25532 := by decide
theorem sector (r : Nat) (h : 64*173 < 64*r) : 1044 ≤ 6*r := by omega
theorem upper : 6*(64+64+54) = 1092 ∧ 819478055*11 > 9000000000 := by decide
theorem angular (a b : Int) : (a*a-b*b)^2+(2*a*b)^2=(a*a+b*b)^2 := by grind
theorem lateSame :
    rows 0 1 0 (-1) 0 1 0 0 1 0 = [0,0,0,1,3,0,0,0,12,36] := by decide

#print axioms inverse
#print axioms rejection
#print axioms Obelisk.PairFold.fold_intertwines
end Integration16
