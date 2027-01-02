import Std
namespace TagMargin

-- t = j/L, credit b/C in score, e/C in pair pass.
def den (L j : Nat) := L^2+j^2
def num (L j : Nat) := 7*den L j+2*j*L
def v (L C e j : Nat) := (C + 2*e)*64*(den L j)^2+C*(num L j)^2
def w (L C j : Nat) := C*128*(den L j)^2
def left (L C b m j : Nat) := 2*m*num L j*(L^2-j^2)*(C*L^2+b*den L j)
def right (L C e n j : Nat) := n*j*L*v L C e j

def peak (b j : Nat) : Bool :=
  let L := 10^16
  let C := 10^14
  decide (left L C b 26 j > right L C 0 47 j ∧
    left L C b 26 (j+1) < right L C 0 47 (j+1) ∧
    15*(j+1)^2 < L^2 ∧ C*L^2+b*den L j < C*den L j)

theorem isolated :
    peak 53375158964 681015130783741 = true ∧
    peak 53375158965 681015130783747 = true := by decide +kernel

def rangeScore (b j : Nat) : Nat := 10^14*(10^16)^2+b*den (10^16) j
def riskNum (b j k : Nat) := 20*(rangeScore b j)^47*(v (10^16) (10^14) 0 k)^26
def riskDen (j k : Nat) := (10^14*den (10^16) j)^47*(w (10^16) (10^14) k)^26

theorem margin :
    riskNum 53375158964 681015130783741 681015130783742 <
      riskDen 681015130783741 681015130783742 ∧
    20*(15*10^14+16*53375158964)^47 < (16*10^14)^47 ∧
    riskNum 53375158965 681015130783747 681015130783747 >
      riskDen 681015130783747 681015130783747 := by decide +kernel

-- At t_b the score is one and the derivative has already changed sign.
def noisy (b j n m : Nat) : Bool :=
  let C := 1000
  let L := 10^8
  let a := 15*C+16*b
  let l := v L C 1 j
  let k := w L C j
  let u := v L C 1 (j+1)
  let r := w L C (j+1)
  decide (15*(j+1)^2 < L^2 ∧
    C*L^2+b*den L j > C*den L j ∧
    C*L^2+b*den L (j+1) < C*den L (j+1) ∧
    left L C b m j < right L C 1 n j ∧
    20*a^n < (16*C)^n ∧ 20*a^(n-1) > (16*C)^(n-1) ∧
    20*u^m < r^m ∧ 20*l^(m-1) > k^(m-1))

theorem budgets :
    noisy 6 7769309 52 29 = true ∧
    noisy 11 10546253 57 31 = true ∧
    noisy 21 14645975 71 35 = true ∧
    noisy 31 17886236 94 38 = true ∧
    noisy 41 20676766 138 41 = true ∧
    noisy 51 23182057 259 44 = true ∧
    noisy 61 25487786 1996 47 = true := by decide +kernel

theorem spare : 16^26 < 20*15^26 := by decide +kernel

#print axioms isolated
#print axioms margin
#print axioms budgets
#print axioms spare
end TagMargin
