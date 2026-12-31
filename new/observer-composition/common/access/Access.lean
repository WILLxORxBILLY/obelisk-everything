import Std
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace Access
abbrev V := BitVec 8
def dot (x y : V) : Bool :=
  let a := x &&& y
  a[0] ^^ a[1] ^^ a[2] ^^ a[3] ^^ a[4] ^^ a[5] ^^ a[6] ^^ a[7]
def J (x : V) : V :=
  (if x[0] then 22#8 else 0#8) ^^^ (if x[1] then 41#8 else 0#8) ^^^
  (if x[2] then 73#8 else 0#8) ^^^ (if x[3] then 134#8 else 0#8) ^^^
  (if x[4] then 97#8 else 0#8) ^^^ (if x[5] then 146#8 else 0#8) ^^^
  (if x[6] then 148#8 else 0#8) ^^^ (if x[7] then 104#8 else 0#8)
def swap (u : Bool) (x : V) : V :=
  if u && dot x 15 then x ^^^ 15 else x
def gate (u : Bool) (x y : V) : V :=
  swap u (swap u (J x) &&& swap u (J y))
def turn (a x : V) := if dot (J a) x then x ^^^ a else x
def blocked (v : V) : Bool :=
  !(dot v 27 || dot v 77 || dot v 142)
def T (v : V) : Bool := !(dot v 23 || dot v 195)
def A (v : V) : Bool := !(dot v 12 || dot v 23 || dot v 64 || dot v 131)
set_option maxRecDepth 60000
def c0 (i : Fin 5) : V := [7,39,118,109,228][i.val]'(by simp)
def c1 (x : BitVec 4) : V :=
  (if x[0] then 3#8 else 0#8) ^^^ (if x[1] then 35#8 else 0#8) ^^^
  (if x[2] then 63#8 else 0#8) ^^^ (if x[3] then 173#8 else 0#8)
theorem four : ∀ x, turn 212 (turn 178 (turn 142 (turn 23 x))) = J x := by decide
theorem obstruction : ∀ i j, blocked (gate true (c0 i) (c0 j)) = true := by decide
theorem gap : blocked 7 ∧ blocked 39 ∧ ¬blocked 23 := by decide
theorem tight : ∀ u x y, T (gate u (c1 x) (c1 y)) → A (gate u (c1 x) (c1 y)) := by decide
theorem recipe : ∀ u, gate u 3 35 = 45 ∧ gate u 3 45 = 11 ∧ J 3 = 63 ∧ J 35 = 173 ∧ J 45 = 75 := by decide
theorem parityObstruction : ∀ a b c d : Bool, (a ^^ b ^^ c ^^ d) = false →
    a = d ∨ b = d ∨ c = d := by decide
#print axioms four
#print axioms obstruction
#print axioms gap
#print axioms tight
#print axioms recipe
#print axioms parityObstruction
end Access
