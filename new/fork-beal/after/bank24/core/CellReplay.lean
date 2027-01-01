import Std
namespace CellReplay
def sign (a b c d : Nat) : Nat :=
  let g := (65535 ^^^ b) &&& (a ^^^ d)
  let h := (a ^^^ d ^^^ g) &&& (65535 ^^^ a ^^^ c ^^^ d)
  a ^^^ b ^^^ c ^^^ d ^^^ h
def q : Nat := 10518
theorem emitted : sign 43690 52428 61680 65280 = q := by decide
#print axioms emitted
def pull (n : List Nat) (s : Nat) : Nat :=
  n.foldr (fun j t => 2*t + ((s >>> j) &&& 1)) 0
def t0 := pull [0, 1, 3, 2, 4, 5, 7, 6, 9, 8, 10, 11, 13, 12, 14, 15]
def t1 := pull [0, 3, 2, 1, 6, 5, 4, 7, 8, 11, 10, 9, 14, 13, 12, 15]
def t2 := pull [0, 1, 6, 7, 4, 5, 2, 3, 8, 9, 14, 15, 12, 13, 10, 11]
def t3 := pull [0, 9, 2, 11, 4, 13, 6, 15, 8, 1, 10, 3, 12, 5, 14, 7]
def b0 : Nat := q
theorem hit0 : b0 = 10518 := by decide
#print axioms hit0
def b1 : Nat := (t0 q)
theorem hit1 : b1 = 6682 := by decide
#print axioms hit1
def b2 : Nat := (t1 q)
theorem hit2 : b2 = 9036 := by decide
#print axioms hit2
def b3 : Nat := (t2 q)
theorem hit3 : b3 = 41298 := by decide
#print axioms hit3
def b4 : Nat := (t3 q)
theorem hit4 : b4 = 828 := by decide
#print axioms hit4
def b5 : Nat := (t1 (t0 q))
theorem hit5 : b5 = 19018 := by decide
#print axioms hit5
def b6 : Nat := (t2 (t0 q))
theorem hit6 : b6 = 37522 := by decide
#print axioms hit6
def b7 : Nat := (t0 (t1 q))
theorem hit7 : b7 = 5004 := by decide
#print axioms hit7
def b8 : Nat := (t2 (t1 q))
theorem hit8 : b8 = 9156 := by decide
#print axioms hit8
def b9 : Nat := (t1 (t2 q))
theorem hit9 : b9 = 41304 := by decide
#print axioms hit9
def b10 : Nat := (t2 (t1 (t0 q)))
theorem hit10 : b10 = 34438 := by decide
#print axioms hit10
def b11 : Nat := (t1 (t2 (t0 q)))
theorem hit11 : b11 = 51400 := by decide
#print axioms hit11
def b12 : Nat := (t3 (t0 (t1 q)))
theorem hit12 : b12 = 39174 := by decide
#print axioms hit12
def b13 : Nat := (t0 (t1 (t2 q)))
theorem hit13 : b13 = 37524 := by decide
#print axioms hit13
theorem cover1 : (b0 ^^^ b1 ^^^ b4 ^^^ b5 ^^^ b6 ^^^ b7 ^^^ b11 ^^^ b12) = (43690) := by decide
#print axioms cover1
theorem cover2 : (b5 ^^^ b10) = (52428) := by decide
#print axioms cover2
theorem cover3 : (b1 ^^^ b6) = (43690 &&& 52428) := by decide
#print axioms cover3
theorem cover4 : (b0 ^^^ b1 ^^^ b4 ^^^ b5 ^^^ b7 ^^^ b12) = (61680) := by decide
#print axioms cover4
theorem cover5 : (b0 ^^^ b4 ^^^ b7 ^^^ b12) = (43690 &&& 61680) := by decide
#print axioms cover5
theorem cover6 : (b5 ^^^ b7 ^^^ b12) = (52428 &&& 61680) := by decide
#print axioms cover6
theorem cover7 : (b1 ^^^ b5 ^^^ b6 ^^^ b7 ^^^ b11 ^^^ b12) = (43690 &&& 52428 &&& 61680) := by decide
#print axioms cover7
theorem cover8 : (b5 ^^^ b9 ^^^ b10 ^^^ b13) = (65280) := by decide
#print axioms cover8
theorem cover9 : (b0 ^^^ b1 ^^^ b3 ^^^ b9 ^^^ b12) = (43690 &&& 65280) := by decide
#print axioms cover9
theorem cover10 : (b0 ^^^ b1 ^^^ b3 ^^^ b5 ^^^ b6 ^^^ b10) = (52428 &&& 65280) := by decide
#print axioms cover10
theorem cover11 : (b1 ^^^ b2 ^^^ b6 ^^^ b8) = (43690 &&& 52428 &&& 65280) := by decide
#print axioms cover11
theorem cover12 : (b2 ^^^ b5 ^^^ b12) = (61680 &&& 65280) := by decide
#print axioms cover12
theorem cover13 : (b0 ^^^ b5 ^^^ b6 ^^^ b11 ^^^ b12) = (43690 &&& 61680 &&& 65280) := by decide
#print axioms cover13
theorem cover14 : (b0 ^^^ b1 ^^^ b5 ^^^ b7 ^^^ b9 ^^^ b12 ^^^ b13) = (52428 &&& 61680 &&& 65280) := by decide
#print axioms cover14
end CellReplay
