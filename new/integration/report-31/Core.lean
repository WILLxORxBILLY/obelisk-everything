import ForceDictionary
open ObeliskDictionary
namespace Integration31
def source : List Nat := [24,205,242,132,96,144,72,88,152,219]
def weight (a : Nat) := (source.filter fun x => ((List.range 8).filter fun j => Nat.testBit (a &&& x) j).length % 2 == 1).length
theorem tokens : allDictWords.length = 32 := dict_exact_32_unique_tokens.1
theorem two : weight 1 = 2 := by decide
theorem six : weight 8 = 6 := by decide
theorem cross : weight 3 = 2 := by decide

def first (i : Fin 10) := (source[i.val]! &&& 1) != 0
def second (i : Fin 10) := (source[i.val]! &&& 2) != 0
theorem free : evalForce first true second = .free 1 9 := by decide

def gamma (j : Nat) : SignedWord 5 :=
  ⟨fun i => i.val == j/2, fun i => 2*i.val < j, ⟨j%2, by omega⟩⟩
def atom (a : Nat) := (List.range 10).foldl (fun w j =>
  if (a &&& (1 <<< j)) != 0 then SignedWord.mul w (gamma j) else w) (SignedWord.one 5)
def sq (a : Nat) := ((atom a).mul (atom a)).signBit
theorem pair : sq 514 = true := by decide
theorem four : sq 15 = false := by decide
theorem order : (((atom 514).mul (atom 516)).mul ((atom 514).inv.mul (atom 516).inv)).signBit = true := by decide

-- If each pairwise XOR has the same square, all five multiplicities are equal mod four.
theorem residue (x y z : Nat) (a : (x+z)%4=2) (b : (y+z)%4=2) : x%4=y%4 := by omega
theorem countLaw (m hit mixing : Nat) (p : 0 < m) (dep : m = 14*hit)
    (loss : 147*mixing = 4*m) (hot : hit%4=2) :
    m ≥ 588 ∧ m % 1176 = 588 := by omega
theorem reverseLaw (n : Nat) :
    let m := 588+1176*n
    let hit := 42+84*n
    let f := 16+32*n
    m = 14*hit ∧ hit%4=2 ∧ 147*f=4*m := by
  dsimp
  omega
theorem crossing : 64*4*21^2 = 3*16^2*147 := by decide
theorem ratio : 6^2*3+4 = 16*7 := by decide
theorem oddPair (m : Nat) (hm : m%2=1) : (2*m)%4 = 2 := by omega

-- The slope test for uniform rows. For a fixed notional mass transfer
-- each old row has at most unit total in each new column.
theorem overlap (n r x : Nat) (pos : n>0) (hyp : n*x ≤ n*r) : x ≤ r :=
  Nat.le_of_mul_le_mul_left hyp pos
theorem receipt : 120^2 = 14400 := by decide
theorem frame : 120*480 = 256*225 := by decide
#print axioms pair
#print axioms order
#print axioms free
#print axioms countLaw
#print axioms reverseLaw
end Integration31

namespace Joint31

-- One complex pair in the quaternionic column: z=(a+ib,c+id).
-- Test z^* J conj(z), and both column norms before the common factor.
theorem skewGram (a b c d : Int) :
  (a*(-c)+b*d+c*a+d*(-b), a*d-b*(-c)+c*(-b)-d*a,
   (-c)*(-c)+d*d+a*a+(-b)*(-b)) =
   (0,0,a*a+b*b+c*c+d*d) := by
  apply Prod.ext
  · dsimp
    grind
  · apply Prod.ext <;> dsimp <;> grind

-- Conjugation is load bearing. z=(1,i) gives z*Jz= -2i.
theorem noConj : (1:Int)*(-1)-1*1 = -2 := by decide
theorem size : 2^7 = 128 := by decide
theorem threshold (Q : Nat) (h : 16 ≤ 2*Q) : 8 ≤ Q := by omega
theorem price (M Q : Nat) (sat : M*Q^2=16^2) (lo : 128 ≤ Q) : False := by
  have p : 128^2 ≤ Q^2 := Nat.pow_le_pow_left lo 2
  cases M with
  | zero => simp at sat
  | succ n =>
    rw [Nat.succ_mul] at sat
    omega
theorem index : 12096*2*20 = 483840 := by decide
theorem alphabet : 16+240+1120+1920+1024 = 4320 := by decide
#print axioms skewGram
#print axioms price
end Joint31
