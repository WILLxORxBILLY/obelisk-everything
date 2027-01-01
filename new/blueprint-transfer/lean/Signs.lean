import Std

namespace Eight
abbrev G := BitVec 8
abbrev W := G × Bool

def par (x : G) := x[0] ^^ x[1] ^^ x[2] ^^ x[3] ^^ x[4] ^^ x[5] ^^ x[6] ^^ x[7]

def B (x y : G) :=
  (x[0] && par (22 &&& y)) ^^ (x[1] && par (41 &&& y)) ^^
  (x[2] && par (73 &&& y)) ^^ (x[3] && par (134 &&& y)) ^^
  (x[4] && par (97 &&& y)) ^^ (x[5] && par (146 &&& y)) ^^
  (x[6] && par (148 &&& y)) ^^ (x[7] && par (104 &&& y))

-- Real X-before-Z section of Blueprint 22. The masks pair with (6,33),
-- (9,18), (105,106), (151,255), respectively. Left Z crosses right X.
def fee (x y : G) :=
  (par (96 &&& x) && par (132 &&& y)) ^^
  (par (144 &&& x) && par (72 &&& y)) ^^
  (par (150 &&& x) && par (169 &&& y)) ^^
  (par (127 &&& x) && par (255 &&& y))

def mul (x y : W) : W := (x.1 ^^^ y.1, x.2 ^^ y.2 ^^ fee x.1 y.1)
def inv (x : W) : W := (x.1,x.2 ^^ fee x.1 x.1)
def twist (x : W) (s : Bool) : W := (x.1,x.2 ^^ s)

theorem shuffle (a b c d : Bool) : ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem lin (x y z : G) : par (x &&& (y ^^^ z)) = (par (x &&& y) ^^ par (x &&& z)) := by
  simp only [par, BitVec.getElem_xor, BitVec.getElem_and, Bool.and_xor_distrib_left]
  have step (a b c d e : Bool) (h : a = (b ^^ c)) :
      (a ^^ (d ^^ e)) = (b ^^ d ^^ (c ^^ e)) := by rw [h, shuffle]
  repeat apply step
  rfl

theorem feeL (x y z : G) : fee (x ^^^ y) z = (fee x z ^^ fee y z) := by
  simp only [fee, lin, Bool.and_xor_distrib_right]
  have step (a b c d e : Bool) (h : a = (b ^^ c)) :
      (a ^^ (d ^^ e)) = (b ^^ d ^^ (c ^^ e)) := by rw [h, shuffle]
  repeat apply step
  rfl

theorem feeR (x y z : G) : fee z (x ^^^ y) = (fee z x ^^ fee z y) := by
  simp only [fee, lin, Bool.and_xor_distrib_left]
  have step (a b c d e : Bool) (h : a = (b ^^ c)) :
      (a ^^ (d ^^ e)) = (b ^^ d ^^ (c ^^ e)) := by rw [h, shuffle]
  repeat apply step
  rfl

theorem assoc (x y z : W) : mul (mul x y) z = mul x (mul y z) := by
  simp only [mul, feeL, feeR, BitVec.xor_assoc]
  simp only [Bool.xor_assoc, Bool.xor_comm, Bool.xor_left_comm]

theorem inverseRight (x y : W) : mul (mul x y) (inv y) = x := by
  simp only [mul, inv, feeL, BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero]
  apply Prod.ext
  · rfl
  change (x.2 ^^ y.2 ^^ fee x.1 y.1 ^^ (y.2 ^^ fee y.1 y.1) ^^ (fee x.1 y.1 ^^ fee y.1 y.1)) = x.2
  cases x.2 <;> cases y.2 <;> cases fee x.1 y.1 <;> cases fee y.1 y.1 <;> decide

def terminal (child out actor : W) : W := mul (inv child) (mul out actor)

theorem defect (x a : W) (s t u : Bool) :
    terminal (twist (mul x a) u) (twist x s) (twist a t) = (0, s ^^ t ^^ u) := by
  simp only [terminal, inv, mul, twist, BitVec.xor_self]
  generalize fee x.1 a.1 = f
  generalize fee (x.1 ^^^ a.1) (x.1 ^^^ a.1) = g
  simp only [Bool.xor_comm, Bool.xor_left_comm, Bool.xor_self, Bool.xor_false]
  rfl

theorem exactRead (x a : W) (s : Bool) :
    terminal (mul x a) (twist x s) a = (0,s) := by
  simpa [twist] using defect x a s false false

theorem fix (x a : W) (s : Bool) :
    twist (twist x s) (terminal (mul x a) (twist x s) a).2 = x := by
  rw [exactRead]
  cases s <;> simp [twist]

theorem twoTime (x a : W) (s : Bool) :
    (x.2 ^^ (twist x s).2) = (terminal (mul x a) (twist x s) a).2 := by
  rw [exactRead]
  simp [twist]

-- Rebuilding the witness from the final parents loses all sensitivity.
theorem recomputed (out a : W) : terminal (mul out a) out a = (0,false) := by
  simpa [twist] using exactRead out a false

theorem noAbsolute (x : W) :
    ¬ ∃ decideFromNow : W → Bool, ∀ start s, start.1 = x.1 →
      decideFromNow (twist start s) = s := by
  rintro ⟨f,h⟩
  have a := h (x.1,false) true rfl
  have b := h (x.1,true) false rfl
  have eq : true = false := a.symm.trans b
  contradiction

end Eight

#print axioms Eight.assoc
#print axioms Eight.inverseRight
#print axioms Eight.defect
#print axioms Eight.exactRead
#print axioms Eight.fix
#print axioms Eight.twoTime
#print axioms Eight.recomputed
#print axioms Eight.noAbsolute
