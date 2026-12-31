import Bank
namespace Sparse
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
/- GF(64), polynomial t^6+t+1. Four stages because only the low
   four coefficients of the multiplier are used. -/
def xt (a : Nat) := (a <<< 1) ^^^ (if a.testBit 5 then 67 else 0)
def mask (a : Nat) (b : Bool) : Nat := if b then a else 0
def mul (a y : Nat) :=
  mask a (y.testBit 0) ^^^ mask (xt a) (y.testBit 1) ^^^
  mask (xt (xt a)) (y.testBit 2) ^^^ mask (xt (xt (xt a))) (y.testBit 3)
def Y (u : V) := u.val >>> 4
def enc (i : Nat) (u : V) := Y u ^^^ (mul i (Y u) <<< 4)
def bank (i : Fin 63) := enc (i.val+1)
theorem leftShift (a b n : Nat) :
    ((a ^^^ b) <<< n) = ((a <<< n) ^^^ (b <<< n)) := by
  apply Nat.eq_of_testBit_eq
  intro j
  have p : ∀ x y z : Bool, (x && (y ^^ z)) = ((x && y) ^^ (x && z)) := by decide
  simp only [Nat.testBit_xor,Nat.testBit_shiftLeft,p]
theorem low (u : V) : Y u < 16 := by
  simp only [Y,Nat.shiftRight_eq_div_pow]
  omega
theorem ynz : ∀ u : V, q u = true → Y u ≠ 0 := by decide
theorem reached : ∀ y : Fin 16, y.val ≠ 0 → ∃ u : V, q u = true ∧ Y u = y.val := by
  decide
theorem nxor (a b c d : Nat) :
    (a ^^^ b ^^^ (c ^^^ d)) = (a ^^^ c ^^^ (b ^^^ d)) := by
  simp only [Nat.xor_assoc]
  rw [←Nat.xor_assoc b, Nat.xor_comm b, Nat.xor_assoc]
theorem maskeq (a : Nat) (p t : Bool) :
    mask a (p ^^ t) = (mask a p ^^^ mask a t) := by
  cases p <;> cases t <;> simp [mask]
theorem masklin (a b : Nat) (p : Bool) :
    mask (a ^^^ b) p = (mask a p ^^^ mask b p) := by
  cases p <;> simp [mask]
theorem xtlin (a b : Nat) : xt (a ^^^ b) = (xt a ^^^ xt b) := by
  change _ ^^^ mask 67 _ = (_ ^^^ mask 67 _ ^^^ (_ ^^^ mask 67 _))
  rw [leftShift,Nat.testBit_xor,maskeq,nxor]
theorem mix (a b c d e f g h : Nat) :
    (a ^^^ b ^^^ (c ^^^ d) ^^^ (e ^^^ f) ^^^ (g ^^^ h)) =
    (a ^^^ c ^^^ e ^^^ g ^^^ (b ^^^ d ^^^ f ^^^ h)) := by
  rw [nxor a b,nxor (a ^^^ c),nxor (a ^^^ c ^^^ e)]
theorem mulL (a b y : Nat) : mul (a ^^^ b) y = (mul a y ^^^ mul b y) := by
  simp only [mul,xtlin,masklin]
  exact mix _ _ _ _ _ _ _ _
theorem mulR (a b y : Nat) : mul y (a ^^^ b) = (mul y a ^^^ mul y b) := by
  simp only [mul,Nat.testBit_xor,maskeq]
  exact mix _ _ _ _ _ _ _ _
theorem encLin (i : Nat) : Linear (enc i) := by
  intro a b
  have h : Y (add a b) = (Y a ^^^ Y b) := by
    simp only [Y,add,Nat.shiftRight_eq_div_pow,Nat.xor_div_two_pow]
  simp only [enc,h,mulR,leftShift]
  exact nxor _ _ _ _
theorem finite : ∀ i : Fin 64, ∀ y : Fin 16, mul i.val y.val < 64 ∧
    (i.val ≠ 0 → y.val ≠ 0 → mul i.val y.val ≠ 0) := by decide
theorem separate {i j y : Nat} (hi : i < 64) (hj : j < 64)
    (hy : y < 16) (nz : y ≠ 0) (eq : mul i y = mul j y) : i=j := by
  by_cases eq' : i ^^^ j = 0
  · have h := congrArg (fun v => i ^^^ v) eq'
    simpa [←Nat.xor_assoc] using h.symm
  have h := (finite ⟨i ^^^ j,Nat.xor_lt_two_pow (n:=6) hi hj⟩ ⟨y,hy⟩).2 eq' nz
  exact absurd (by rw [mulL,eq,Nat.xor_self]) h
theorem decode (i : Nat) (u : V) :
    enc i u % 16 = Y u ∧ (enc i u >>> 4) = mul i (Y u) := by
  constructor
  · change enc i u % (2^4) = _
    rw [enc,Nat.xor_mod_two_pow,Nat.mod_eq_of_lt (low u),Nat.shiftLeft_eq]
    simp
  · have h (a b : Nat) : (a ^^^ b) >>> 4 = ((a >>> 4) ^^^ (b >>> 4)) := by
      simp only [Nat.shiftRight_eq_div_pow,Nat.xor_div_two_pow]
    have t : Y u >>> 4 = 0 := by
      rw [Nat.shiftRight_eq_div_pow]
      exact Nat.div_eq_of_lt (low u)
    rw [enc,h,Nat.shiftLeft_shiftRight,t,Nat.zero_xor]
theorem exactCode {i j : Fin 63} {a b : V} (ha : q a = true) :
    bank i a = bank j b ↔ i=j ∧ Y a=Y b := by
  constructor
  · intro eq
    obtain ⟨ha1,ha2⟩ := decode (i.val+1) a
    obtain ⟨hb1,hb2⟩ := decode (j.val+1) b
    unfold bank at eq
    rw [eq,hb1] at ha1
    rw [eq,hb2,ha1] at ha2
    have r := separate (i:=i.val+1) (j:=j.val+1) (by omega) (by omega)
      (low a) (ynz a ha) ha2.symm
    exact ⟨Fin.ext (by omega),ha1.symm⟩
  · rintro ⟨rfl,h⟩
    simp only [bank,enc,h]
theorem detects (i : Fin 63) : Detect (bank i) := by
  intro a ha e
  have h := (decode (i.val+1) a).1
  unfold bank at e
  rw [e] at h
  exact ynz a ha h.symm
theorem fits (i : Fin 63) (a : V) : bank i a < 2^10 := by
  have h : mul (i.val+1) (Y a) < 64 :=
    (finite ⟨i.val+1,by omega⟩ ⟨Y a,low a⟩).1
  apply Nat.xor_lt_two_pow
  · have t := low a
    omega
  · rw [Nat.shiftLeft_eq]
    omega
theorem sharp :
    (∀ i, Linear (bank i)) ∧ (∀ i, Detect (bank i)) ∧ Separates bank ∧
    (∀ i a, bank i a < 2^10) := by
  exact ⟨fun i => encLin (i.val+1), detects,fun _ _ _ _ h _ e => ((exactCode h).mp e).1,fits⟩
theorem observed (i : Fin 63) (a z : V) :
    (bank i (turn a z) ^^^ bank i z) = if B a z then bank i a else 0 := by
  rw [←sharp.1 i,delta]
  cases B a z <;> simp [zero (sharp.1 i)]

#print axioms ynz
#print axioms reached
#print axioms finite
#print axioms exactCode
#print axioms sharp
#print axioms observed
end Sparse
