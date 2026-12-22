import Mathlib.Algebra.Group.Commute.Basic
import Obelisk
import Obelisk.Readings.BinarySign

namespace Gap
section
variable {G : Type} [Group G]

theorem shuffle (p q a b : G) (h : Commute a q) :
    (p*a)*(q*b)=(p*q)*(a*b) := by
  rw [← mul_assoc, mul_assoc p a, h.eq, ← mul_assoc, mul_assoc (p*q)]

theorem spectators (r s t w : G) (rr : r*r=1) (ss : s*s=1) (tt : t*t=1) (ww : w*w=1)
    (rs : Commute r s) (sw : Commute s w) :
    ((r*s)*(r*t))*((t*w)*(s*w))=1 := by
  rw [shuffle r r s t rs.symm, shuffle t s w w sw.symm, rr,ww,one_mul,mul_one,
      ← mul_assoc, mul_assoc s t, tt, mul_one, ss]

theorem pentagram (p q a b c g n : G)
    (aq : Commute a q) (cq : Commute c q)
    (abpq : Commute (a*b) (p*q)) (cancel : (a*b)*(c*g)=1)
    (odd : ((p*a)*(q*b))*((p*c)*(q*g))=n) :
    (p*q)*(p*q)=n := by
  rw [shuffle p q a b aq, shuffle p q c g cq, shuffle (p*q) (p*q) (a*b) (c*g) abpq,
    cancel,mul_one] at odd
  exact odd

end
#print axioms pentagram
#print axioms spectators
#print axioms shuffle
abbrev Input := Bool × Bool × Bool × Bool × Bool × Bool
def readout (i : Input) := i.2
def phase (i : Input) := i.1
def probe (i : Input) := xor i.1 i.2.1
theorem collision : ¬ ∃ f : {y // ∃ x, readout x=y} → Bool,
    ∀ x, f ⟨readout x,x,rfl⟩ = phase x := by
  intro h
  have t := (Obelisk.recovery_iff_constant_on_fibres readout phase).mp h
    (false,false,false,false,false,false) (true,false,false,false,false,false) rfl
  exact Bool.false_ne_true t
theorem oneBit : ∃ f : {y // ∃ x, (readout x,probe x)=y} → Bool,
    ∀ x, f ⟨(readout x,probe x),x,rfl⟩ = phase x := by
  apply (Obelisk.recovery_iff_constant_on_fibres (fun x => (readout x,probe x)) phase).mpr
  rintro ⟨a,r⟩ ⟨b,s⟩ eq
  have z : r=s := congrArg Prod.fst eq
  subst s
  have k : xor a r.1 = xor b r.1 := congrArg Prod.snd eq
  exact (by decide +kernel : ∀ x y t : Bool, xor x t = xor y t → x=y) a b _ k
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms collision
#print axioms oneBit
open Obelisk.BinarySign
theorem compiled (a b : Word 6) (v : Mask 6) (p : Fin 4) (h : a.mul b = b.mul a) :
    a.act (b.act v p).1 (b.act v p).2 = b.act (a.act v p).1 (a.act v p).2 := by
  rw [← compiled_action, ← compiled_action, h]
#print axioms compiled

-- Signed basis index. The lowest six bits give qubits 1 to 6, bit six gives sign.
def bit (j i : Nat) := (i >>> j) &&& 1
def phaseFlip (i b : Nat) := i ^^^ (64*b)
-- Every signed column is affine over bits. Sign is bit six.
def act (g i : Nat) := match g with
  | 1 => i ^^^ 1
  | 2 => i
  | 3 => i ^^^ 2
  | 4 => i
  | 5 => i ^^^ 4
  | 6 => i
  | 7 => i ^^^ 7 ^^^ (64 * bit 3 i) ^^^ (64 * bit 4 i) ^^^ (64 * bit 5 i)
  | 8 => i ^^^ (64 * bit 3 i) ^^^ (64 * bit 4 i) ^^^ (64 * bit 5 i)
  | 9 => i ^^^ (64 * bit 3 i)
  | 10 => i ^^^ (64 * bit 2 i) ^^^ (64 * bit 3 i)
  | 11 => i ^^^ (64 * bit 3 i)
  | 12 => i ^^^ (64 * bit 1 i) ^^^ (64 * bit 3 i)
  | 13 => i ^^^ 1 ^^^ (64 * bit 1 i) ^^^ (64 * bit 2 i) ^^^ (64 * bit 4 i) ^^^ (64 * bit 5 i)
  | 14 => i ^^^ (64 * bit 4 i)
  | 15 => i ^^^ (64 * bit 5 i)
  | 16 => i ^^^ (32 * bit 0 i) ^^^ (32 * bit 3 i)
  | 17 => i ^^^ (16 * bit 0 i) ^^^ (16 * bit 3 i)
  | 18 => i ^^^ (112 * bit 0 i) ^^^ (48 * bit 3 i)
  | 19 => i ^^^ 2 ^^^ (64 * bit 0 i) ^^^ (64 * bit 2 i)
  | 20 => i
  | 21 => i
  | 22 => i ^^^ 4 ^^^ (64 * bit 0 i) ^^^ (64 * bit 1 i)
  | 23 => i ^^^ (15 * bit 0 i) ^^^ (15 * bit 3 i)
  | 24 => i ^^^ 4 ^^^ (47 * bit 0 i) ^^^ (64 * bit 1 i) ^^^ (111 * bit 3 i) ^^^ (64 * bit 4 i)
  | 25 => i ^^^ 2 ^^^ (31 * bit 0 i) ^^^ (64 * bit 2 i) ^^^ (95 * bit 3 i) ^^^ (64 * bit 5 i)
  | _ => i
def check (r : List Nat) (sign : Nat) : Bool :=
  (List.range 64).all fun i =>
    r.all (fun g =>
      decide (act g i < 128) && act g (act g i) == i &&
      act g (i ^^^ 64) == (act g i ^^^ 64) &&
      r.all (fun h => act g (act h i) == act h (act g i))) &&
    r.foldr act i == phaseFlip i sign
set_option maxHeartbeats 10000000
def countBits (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => n%2 + countBits (n/2) k
def prod (a b : Nat × Nat) : Nat × Nat :=
  ((a.1 + b.1 + 2 * countBits ((a.2 >>> 1) &&& b.2 &&& 5461) 14) % 4, a.2 ^^^ b.2)
def pauliCheck (row : List (Nat × Nat)) (b : Nat) : Bool :=
  (row.all fun a => prod a a == (0,0) && row.all fun c => prod a c == prod c a) &&
    row.foldl prod (0,0) == (2*b,0)

def cols : List Nat := [0, 3, 37, 69, 165, 41, 169, 17, 145, 6, 70, 10, 42, 18, 50, 82, 44, 76, 140, 148, 212, 88, 152, 96, 160, 192]
def rows : List (List Nat) := [[1, 2, 3, 4, 5, 6, 7, 8], [1, 9, 10, 11, 12, 13, 14, 15], [2, 3, 4, 9, 10, 16, 17, 18, 19, 20], [5, 6, 11, 12, 16, 17, 18, 21, 22], [7, 8, 13, 14, 15, 19, 20, 21, 22], [2, 4, 5, 6, 12, 14, 16, 23, 24], [3, 10, 15, 17, 20, 21, 23, 25], [4, 6, 8, 18, 19, 20, 22, 24, 25]]
def columnCheck : Bool :=
  (List.range 25).all fun i => (List.range 8).all fun j =>
    (rows[j]!.contains (i+1)) == ((cols[i+1]! &&& (1 <<< j)) != 0)
theorem incidence : columnCheck = true := by decide +kernel
#print axioms incidence
-- A form in the unknown exchanges is a Nat bitset, with bit zero as the constant.
def entry (i j : Nat) : Nat :=
  if cols[i]! &&& cols[j]! != 0 then 0 else 1 <<< (min i j * 26 + max i j)
def exchange (a b : List Nat) : Nat :=
  a.foldl (fun t i => b.foldl (fun u j => u ^^^ entry i j) t) 0
def relation (k : Nat) : Nat :=
  if k == 200 then 1 ^^^ exchange [1] [16,17,18]
  else exchange [k/8+1] rows[k%8]!
def words : List (List Nat) := [[2], [2, 3], [4], [5], [5, 6], [1, 4, 5, 7], [1, 4, 5, 6], [22], [12], [21], [10], [2, 3, 10, 20], [2, 16, 23], [2, 3, 4, 9, 10, 20]]
def verify (i j b : Nat) (cert : List Nat) : Bool :=
  (cert.all fun k => decide (k ≤ 200)) &&
  (cert.foldl (fun t k => t ^^^ relation k) 0 == (exchange words[i]! words[j]! ^^^ b))
theorem parity0_1 : verify 0 1 0 [] = true := by decide +kernel
#print axioms parity0_1
theorem parity0_2 : verify 0 2 0 [] = true := by decide +kernel
#print axioms parity0_2
theorem parity0_3 : verify 0 3 0 [] = true := by decide +kernel
#print axioms parity0_3
theorem parity0_4 : verify 0 4 0 [] = true := by decide +kernel
#print axioms parity0_4
theorem parity0_5 : verify 0 5 0 [] = true := by decide +kernel
#print axioms parity0_5
theorem parity0_6 : verify 0 6 0 [] = true := by decide +kernel
#print axioms parity0_6
theorem parity0_7 : verify 0 7 1 [14, 15, 25, 27, 30, 33, 50, 64, 67, 69, 70, 71, 72, 75, 77, 79, 98, 101, 102, 103, 104, 106, 117, 119, 120, 126, 127, 128, 133, 135, 136, 141, 142, 165, 167, 200] = true := by decide +kernel
#print axioms parity0_7
theorem parity0_8 : verify 0 8 0 [] = true := by decide +kernel
#print axioms parity0_8
theorem parity0_9 : verify 0 9 0 [165, 167] = true := by decide +kernel
#print axioms parity0_9
theorem parity0_10 : verify 0 10 0 [] = true := by decide +kernel
#print axioms parity0_10
theorem parity0_11 : verify 0 11 0 [] = true := by decide +kernel
#print axioms parity0_11
theorem parity0_12 : verify 0 12 0 [] = true := by decide +kernel
#print axioms parity0_12
theorem parity0_13 : verify 0 13 0 [] = true := by decide +kernel
#print axioms parity0_13
theorem parity1_2 : verify 1 2 0 [] = true := by decide +kernel
#print axioms parity1_2
theorem parity1_3 : verify 1 3 0 [] = true := by decide +kernel
#print axioms parity1_3
theorem parity1_4 : verify 1 4 0 [] = true := by decide +kernel
#print axioms parity1_4
theorem parity1_5 : verify 1 5 0 [] = true := by decide +kernel
#print axioms parity1_5
theorem parity1_6 : verify 1 6 0 [] = true := by decide +kernel
#print axioms parity1_6
theorem parity1_8 : verify 1 8 1 [11, 14, 15, 19, 21, 23, 27, 30, 42, 49, 50, 57, 67, 69, 70, 71, 75, 77, 79, 80, 88, 106, 114, 120, 126, 127, 128, 133, 135, 136, 141, 142, 200] = true := by decide +kernel
#print axioms parity1_8
theorem parity1_9 : verify 1 9 0 [165, 167] = true := by decide +kernel
#print axioms parity1_9
theorem parity1_10 : verify 1 10 0 [] = true := by decide +kernel
#print axioms parity1_10
theorem parity1_11 : verify 1 11 0 [] = true := by decide +kernel
#print axioms parity1_11
theorem parity1_12 : verify 1 12 0 [] = true := by decide +kernel
#print axioms parity1_12
theorem parity1_13 : verify 1 13 0 [] = true := by decide +kernel
#print axioms parity1_13
theorem parity2_3 : verify 2 3 0 [] = true := by decide +kernel
#print axioms parity2_3
theorem parity2_4 : verify 2 4 0 [] = true := by decide +kernel
#print axioms parity2_4
theorem parity2_5 : verify 2 5 0 [] = true := by decide +kernel
#print axioms parity2_5
theorem parity2_6 : verify 2 6 0 [] = true := by decide +kernel
#print axioms parity2_6
theorem parity2_9 : verify 2 9 1 [25, 27, 33, 42, 50, 58, 64, 72, 98, 101, 102, 103, 114, 117, 119, 120, 128, 136, 200] = true := by decide +kernel
#print axioms parity2_9
theorem parity2_10 : verify 2 10 0 [] = true := by decide +kernel
#print axioms parity2_10
theorem parity2_11 : verify 2 11 0 [] = true := by decide +kernel
#print axioms parity2_11
theorem parity2_12 : verify 2 12 0 [] = true := by decide +kernel
#print axioms parity2_12
theorem parity2_13 : verify 2 13 0 [] = true := by decide +kernel
#print axioms parity2_13
theorem parity3_4 : verify 3 4 0 [] = true := by decide +kernel
#print axioms parity3_4
theorem parity3_5 : verify 3 5 0 [] = true := by decide +kernel
#print axioms parity3_5
theorem parity3_6 : verify 3 6 0 [] = true := by decide +kernel
#print axioms parity3_6
theorem parity3_10 : verify 3 10 1 [9, 11, 14, 15, 17, 19, 21, 23, 41, 42, 46, 53, 54, 55, 61, 62, 72, 88, 96, 98, 101, 102, 103, 120, 128, 136, 200] = true := by decide +kernel
#print axioms parity3_10
theorem parity3_11 : verify 3 11 0 [25, 27, 30, 33, 34, 38, 39, 98, 101, 102, 103] = true := by decide +kernel
#print axioms parity3_11
theorem parity3_12 : verify 3 12 0 [] = true := by decide +kernel
#print axioms parity3_12
theorem parity3_13 : verify 3 13 0 [9, 11, 14, 15, 17, 19, 21, 23, 25, 27, 30, 33, 34, 38, 39, 41, 46, 50, 53, 54, 55, 58, 61, 62, 64, 88, 96] = true := by decide +kernel
#print axioms parity3_13
theorem parity4_5 : verify 4 5 0 [] = true := by decide +kernel
#print axioms parity4_5
theorem parity4_6 : verify 4 6 0 [] = true := by decide +kernel
#print axioms parity4_6
theorem parity4_11 : verify 4 11 1 [9, 17, 25, 33, 34, 38, 39, 41, 46, 49, 50, 57, 67, 69, 70, 71, 75, 77, 79, 80, 88, 96, 106, 114, 120, 126, 127, 128, 133, 135, 136, 141, 142, 200] = true := by decide +kernel
#print axioms parity4_11
theorem parity4_12 : verify 4 12 0 [] = true := by decide +kernel
#print axioms parity4_12
theorem parity4_13 : verify 4 13 0 [9, 11, 14, 15, 17, 19, 21, 23, 25, 27, 30, 33, 34, 38, 39, 41, 42, 46, 50, 53, 54, 55, 58, 61, 62, 64, 88, 96] = true := by decide +kernel
#print axioms parity4_13
theorem parity5_6 : verify 5 6 0 [] = true := by decide +kernel
#print axioms parity5_6
theorem parity5_12 : verify 5 12 1 [9, 17, 27, 30, 41, 42, 46, 49, 50, 57, 58, 62, 75, 77, 79, 80, 88, 96, 98, 101, 102, 103, 106, 114, 126, 127, 128, 133, 135, 136, 141, 142, 176, 200] = true := by decide +kernel
#print axioms parity5_12
theorem parity5_13 : verify 5 13 0 [2, 3, 5, 6, 7, 9, 11, 14, 15, 17, 19, 21, 23, 25, 27, 30, 33, 34, 38, 39, 41, 42, 46, 53, 54, 55, 61, 62, 64, 67, 69, 70, 71, 75, 77, 79, 88, 96, 120, 128, 136] = true := by decide +kernel
#print axioms parity5_13
theorem parity6_13 : verify 6 13 1 [2, 3, 5, 6, 7, 9, 11, 14, 15, 17, 19, 21, 23, 25, 27, 30, 33, 34, 38, 39, 41, 42, 46, 50, 53, 54, 55, 58, 61, 62, 64, 88, 96, 200] = true := by decide +kernel
#print axioms parity6_13
theorem row0 : check rows[0]! 0 = true := by decide +kernel
#print axioms row0
theorem pauliRow0 : pauliCheck [(2, 1), (0, 4), (2, 16), (0, 68), (0, 256), (0, 1280), (0, 4421), (0, 5396)] 0 = true := by decide +kernel
#print axioms pauliRow0
theorem row1 : check rows[1]! 0 = true := by decide +kernel
#print axioms row1
theorem pauliRow1 : pauliCheck [(2, 1), (2, 2112), (0, 512), (0, 8), (0, 32), (0, 6241), (0, 0), (0, 4616)] 0 = true := by decide +kernel
#print axioms pauliRow1
theorem row2 : check rows[2]! 0 = true := by decide +kernel
#print axioms row2
theorem pauliRow2 : pauliCheck [(0, 4), (2, 16), (0, 68), (2, 2112), (0, 512), (0, 0), (0, 0), (0, 2), (0, 0), (0, 2578)] 0 = true := by decide +kernel
#print axioms pauliRow2
theorem row3 : check rows[3]! 0 = true := by decide +kernel
#print axioms row3
theorem pauliRow3 : pauliCheck [(0, 256), (0, 1280), (0, 8), (0, 32), (0, 0), (0, 0), (0, 2), (0, 130), (0, 1192)] 0 = true := by decide +kernel
#print axioms pauliRow3
theorem row4 : check rows[4]! 1 = true := by decide +kernel
#print axioms row4
theorem pauliRow4 : pauliCheck [(0, 4421), (0, 5396), (0, 6241), (0, 0), (0, 4616), (0, 0), (0, 2578), (0, 130), (0, 1192)] 1 = true := by decide +kernel
#print axioms pauliRow4
theorem row5 : check rows[5]! 0 = true := by decide +kernel
#print axioms row5
theorem pauliRow5 : pauliCheck [(0, 4), (0, 68), (0, 256), (0, 1280), (0, 32), (0, 0), (0, 0), (0, 8196), (0, 9316)] 0 = true := by decide +kernel
#print axioms pauliRow5
theorem row6 : check rows[6]! 0 = true := by decide +kernel
#print axioms row6
theorem pauliRow6 : pauliCheck [(2, 16), (0, 512), (0, 4616), (0, 0), (0, 2578), (0, 130), (0, 8196), (0, 14988)] 0 = true := by decide +kernel
#print axioms pauliRow6
theorem row7 : check rows[7]! 0 = true := by decide +kernel
#print axioms row7
theorem pauliRow7 : pauliCheck [(0, 68), (0, 1280), (0, 5396), (0, 2), (0, 0), (0, 2578), (0, 1192), (0, 9316), (0, 14988)] 0 = true := by decide +kernel
#print axioms pauliRow7
-- Commutator propagation. All letters in the commutator are involutions.
section
variable {G : Type} [Group G]
theorem otherFactors (x y t e : G) (yy : y*y=1) (tt : t*t=1)
    (h : (y*t)*x = e*(x*(y*t))) (he : Commute y e) :
    t*x*t = e*(y*x*y) := by
  have f := congrArg (fun a => y*a*t) h
  rw [← mul_assoc y (y*t), ← mul_assoc y y, yy, one_mul, ← mul_assoc y e,
      he.eq, mul_assoc e y, mul_assoc e, ← mul_assoc y x, ← mul_assoc (y*x),
      mul_assoc (y*x*y), tt, mul_one] at f
  exact f
theorem reverse (x y : G) (xx : x*x=1) (yy : y*y=1) :
    x*((x*y)*(x*y))*x = ((x*y)*(x*y))⁻¹ := by
  have hx : x⁻¹=x := inv_eq_of_mul_eq_one_right xx
  have hy : y⁻¹=y := inv_eq_of_mul_eq_one_right yy
  rw [mul_inv_rev, mul_inv_rev, hx, hy, ← mul_assoc x (x*y), ← mul_assoc x x,
    xx, one_mul, ← mul_assoc y x, mul_assoc (y*x)]
theorem characterConflict (k : G) (h : k=k⁻¹) : k*k=1 :=
  (congrArg (fun a => k*a) h).trans (mul_inv_cancel k)
theorem oppositeSector (p q z n : G) (a : p*q=n*(q*p)) (b : Commute p z) :
    p*(q*z)=n*((q*z)*p) := by
  rw [← mul_assoc p, a, mul_assoc n, mul_assoc q p, b.eq, ← mul_assoc q z]
end
#print axioms otherFactors
#print axioms reverse
#print axioms characterConflict
#print axioms oppositeSector
theorem sectorBudget (d m : Nat)
    (cases : 64 ≤ d ∨ (32 ≤ m ∧ m+m ≤ d) ∨ (14 ≤ 4+2)) :
    64 ≤ d := by omega
#print axioms sectorBudget
-- Binary column elimination for the four retained tables.
def eliminate : List Nat → Nat → Nat
  | _, 0 => 0
  | r, n+1 =>
      let k := 1 <<< n
      match r.find? (fun a => (a &&& k) != 0) with
      | none => eliminate r n
      | some b => 1 + eliminate (r.map fun a => if a &&& k != 0 then a ^^^ b else a) n
def K0 : List Nat := [0, 0, 10487808, 0, 17039872, 0, 0, 0, 0, 10485776, 0, 17039364, 0, 0, 0, 0, 0, 0, 2064, 0, 0, 516, 0, 516, 2064]
theorem rank0 : eliminate K0 25 = 4 := by decide +kernel
#print axioms rank0
def K1 : List Nat := [0, 18891776, 10487808, 1065984, 17318400, 17152, 0, 4198144, 26214560, 176, 29360266, 524420, 0, 0, 58, 0, 0, 0, 0, 2064, 8388872, 4194310, 2098304, 1049860, 1298]
theorem rank1 : eliminate K1 25 = 12 := by decide +kernel
#print axioms rank1
def K2 : List Nat := [0, 0, 10487808, 0, 17039872, 0, 0, 4292608, 29360128, 10485776, 29360128, 17039364, 0, 16973824, 8552448, 16793728, 8396928, 4218880, 2064, 0, 0, 516, 132480, 83716, 44304]
theorem rank2 : eliminate K2 25 = 10 := by decide +kernel
#print axioms rank2
theorem radical : (K2[8]! ^^^ K2[15]! ^^^ K2[16]! ^^^ K2[17]!) = 0 := by decide +kernel
#print axioms radical
def K3 : List Nat := [0, 18891776, 10487808, 1065984, 17318400, 17152, 0, 102144, 5243040, 176, 138, 524420, 0, 16973824, 8552506, 16793728, 8396928, 4218880, 0, 2064, 8388872, 4194310, 2228480, 1130500, 40978]
theorem rank3 : eliminate K3 25 = 16 := by decide +kernel
#print axioms rank3
-- K0 and K2 are the only surviving tables at the minimum.
theorem diagnostic :
    ((K0[14]! >>> 15) &&& 1) = 0 ∧ ((K2[14]! >>> 15) &&& 1) = 1 ∧
    (K0[8]! ^^^ K0[15]! ^^^ K0[16]! ^^^ K0[17]!) = 0 := by decide +kernel
#print axioms diagnostic

theorem multiplicities (a b c d : Nat)
    (budget : 4*a+32*b+64*c+256*d = 64)
    (mixed : (a > 0 ∧ b > 0) ∨ (c > 0 ∧ a+b > 0) ∨ d > 0) :
    a = 8 ∧ b = 1 ∧ c = 0 ∧ d = 0 := by omega
#print axioms multiplicities

theorem signReversal {G : Type} [Group G] (p h j n s : G)
    (hp : p*h=n*(h*p)) (hsp : Commute p s) (hsn : Commute s n)
    (hj : j=s*h) : p*j=n*(j*p) := by
  rw [hj, ← mul_assoc, hsp.eq, mul_assoc, hp, ← mul_assoc, hsn.eq,
    mul_assoc, mul_assoc]
#print axioms signReversal

def pairBits (m : List Nat) : Nat × Nat :=
  ((m[1]! >>> 10) &&& 1, (m[14]! >>> 15) &&& 1)
theorem distinguish :
    pairBits K0 = (0,0) ∧ pairBits K1 = (1,0) ∧
    pairBits K2 = (0,1) ∧ pairBits K3 = (1,1) := by decide +kernel
#print axioms distinguish
theorem markedCentre {G : Type} [Group G] (p a b : G)
    (ha : Commute p a) (hb : Commute p b) : Commute p ((a*b)*(a*b)) :=
  (ha.mul_right hb).mul_right (ha.mul_right hb)
#print axioms markedCentre
theorem markedBudget (a b c d : Nat) (pos : a+b+c+d > 0)
    (noLow : a = 0 ∧ b = 0) (noSingle : c ≠ 1 ∨ d > 0) :
    128 ≤ 4*a+32*b+64*c+256*d := by omega
#print axioms markedBudget
end Gap
