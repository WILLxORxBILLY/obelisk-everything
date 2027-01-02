import Std
namespace TagPower

-- Binomial upper tail for at most one failure, denominator d^n.
def yes (n a d : Nat) := (min a d)^(n-1)*(d*n-(n-1)*min a d)

def old (j : Nat) := 256^2+j^2
def s (j : Nat) := 1000*256^2+21*old j
def p (j : Nat) := 1002*64*(old j)^2 + 1000*(7*old j+512*j)^2
def q (j : Nat) := 128000*(old j)^2
def check (i : Nat) : Bool :=
  decide (20*yes 113 (s i) (1000*old i)*yes 56 (p (i+1)) (q (i+1)) <
     (1000*old i)^113*(q (i+1))^56)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 2500000 in
theorem sweeps : (List.range 256).all check = true := by decide +kernel

theorem last : 20*yes 113 1917 2000 < 2000^113 ∧
    20*yes 112 1917 2000 > 2000^112 := by decide +kernel

-- t=0.146 and t=0.16 as rational points inside the angular branch.
def lower (j n m : Nat) : Bool :=
  let d := 1000^2 + j^2
  let a := 1000*1000^2 + 21*d
  let b := 1000*d
  let x := 1002*64*d^2 + 1000*(7*d+2000*j)^2
  let y := 128000*d^2
  decide (20*yes n a b*yes m x y > b^n*y^m)

theorem short : lower 146 114 54 = true ∧ lower 160 114 55 = true ∧
    1000*1000^2 + 21*(1000^2 + 146^2) ≥ 1000*(1000^2+146^2) := by decide +kernel

#print axioms sweeps
#print axioms last
#print axioms short
end TagPower
