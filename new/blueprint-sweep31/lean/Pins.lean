import Std
namespace Pins
abbrev V := Nat × Nat × Nat × Nat
def next (s : V) (k : Nat) : V :=
  let (a,b,c,d) := s
  match k with
  | 0 => (a,0,c,0)
  | 1 => (0,b,0,d)
  | 2 => (a,b,0,0)
  | 3 => (0,0,c,d)
  | _ => (a ^^^ b ^^^ d, b ^^^ a ^^^ c, c ^^^ d ^^^ b, d ^^^ c ^^^ a)
theorem p0 : List.foldl next (1, 0, 2, 0) [] = (1, 0, 2, 0) := by decide +kernel
#print axioms p0
theorem p1 : List.foldl next (1, 0, 2, 0) [4, 3, 4, 2, 4, 1] = (0, 1, 0, 3) := by decide +kernel
#print axioms p1
theorem p2 : List.foldl next (1, 0, 2, 0) [4, 2, 4, 1] = (0, 2, 0, 1) := by decide +kernel
#print axioms p2
theorem p3 : List.foldl next (1, 0, 2, 0) [4, 2, 4, 0] = (2, 0, 3, 0) := by decide +kernel
#print axioms p3
theorem p4 : List.foldl next (1, 0, 2, 0) [4, 3, 4, 0] = (3, 0, 1, 0) := by decide +kernel
#print axioms p4
theorem p5 : List.foldl next (1, 0, 2, 0) [4, 2, 4, 3, 4, 1] = (0, 3, 0, 2) := by decide +kernel
#print axioms p5
theorem p6 : List.foldl next (1, 0, 2, 0) [4, 3, 4, 0, 4, 3] = (0, 0, 1, 2) := by decide +kernel
#print axioms p6
theorem p7 : List.foldl next (1, 0, 2, 0) [4, 2] = (1, 3, 0, 0) := by decide +kernel
#print axioms p7
theorem p8 : List.foldl next (1, 0, 2, 0) [4, 2, 4, 0, 4, 2] = (2, 1, 0, 0) := by decide +kernel
#print axioms p8
theorem p9 : List.foldl next (1, 0, 2, 0) [4, 3] = (0, 0, 2, 3) := by decide +kernel
#print axioms p9
theorem p10 : List.foldl next (1, 0, 2, 0) [4, 2, 4, 3] = (0, 0, 3, 1) := by decide +kernel
#print axioms p10
theorem p11 : List.foldl next (1, 0, 2, 0) [4, 3, 4, 2] = (3, 2, 0, 0) := by decide +kernel
#print axioms p11
theorem p12 : List.foldl next (0, 1, 0, 2) [] = (0, 1, 0, 2) := by decide +kernel
#print axioms p12
theorem p13 : List.foldl next (0, 1, 0, 2) [4, 3, 4, 2, 4, 0] = (1, 0, 3, 0) := by decide +kernel
#print axioms p13
theorem p14 : List.foldl next (0, 1, 0, 2) [4, 2, 4, 0] = (2, 0, 1, 0) := by decide +kernel
#print axioms p14
theorem p15 : List.foldl next (0, 1, 0, 2) [4, 2, 4, 1] = (0, 2, 0, 3) := by decide +kernel
#print axioms p15
theorem p16 : List.foldl next (0, 1, 0, 2) [4, 3, 4, 1] = (0, 3, 0, 1) := by decide +kernel
#print axioms p16
theorem p17 : List.foldl next (0, 1, 0, 2) [4, 2, 4, 3, 4, 0] = (3, 0, 2, 0) := by decide +kernel
#print axioms p17
theorem p18 : List.foldl next (0, 1, 0, 2) [4, 2, 4, 1, 4, 2] = (1, 2, 0, 0) := by decide +kernel
#print axioms p18
theorem p19 : List.foldl next (0, 1, 0, 2) [4, 2, 4, 3] = (0, 0, 1, 3) := by decide +kernel
#print axioms p19
theorem p20 : List.foldl next (0, 1, 0, 2) [4, 3, 4, 1, 4, 3] = (0, 0, 2, 1) := by decide +kernel
#print axioms p20
theorem p21 : List.foldl next (0, 1, 0, 2) [4, 3, 4, 2] = (2, 3, 0, 0) := by decide +kernel
#print axioms p21
theorem p22 : List.foldl next (0, 1, 0, 2) [4, 2] = (3, 1, 0, 0) := by decide +kernel
#print axioms p22
theorem p23 : List.foldl next (0, 1, 0, 2) [4, 3] = (0, 0, 3, 2) := by decide +kernel
#print axioms p23
theorem p24 : List.foldl next (1, 2, 0, 0) [4, 1, 4, 2, 4, 1] = (0, 1, 0, 2) := by decide +kernel
#print axioms p24
theorem p25 : List.foldl next (1, 2, 0, 0) [4, 3, 4, 0] = (1, 0, 3, 0) := by decide +kernel
#print axioms p25
theorem p26 : List.foldl next (1, 2, 0, 0) [4, 0, 4, 2, 4, 0] = (2, 0, 1, 0) := by decide +kernel
#print axioms p26
theorem p27 : List.foldl next (1, 2, 0, 0) [4, 3, 4, 1] = (0, 2, 0, 3) := by decide +kernel
#print axioms p27
theorem p28 : List.foldl next (1, 2, 0, 0) [4, 1] = (0, 3, 0, 1) := by decide +kernel
#print axioms p28
theorem p29 : List.foldl next (1, 2, 0, 0) [4, 0] = (3, 0, 2, 0) := by decide +kernel
#print axioms p29
theorem p30 : List.foldl next (1, 2, 0, 0) [] = (1, 2, 0, 0) := by decide +kernel
#print axioms p30
theorem p31 : List.foldl next (1, 2, 0, 0) [4, 0, 4, 2, 4, 3] = (0, 0, 1, 3) := by decide +kernel
#print axioms p31
theorem p32 : List.foldl next (1, 2, 0, 0) [4, 3] = (0, 0, 2, 1) := by decide +kernel
#print axioms p32
theorem p33 : List.foldl next (1, 2, 0, 0) [4, 1, 4, 2] = (2, 3, 0, 0) := by decide +kernel
#print axioms p33
theorem p34 : List.foldl next (1, 2, 0, 0) [4, 0, 4, 2] = (3, 1, 0, 0) := by decide +kernel
#print axioms p34
theorem p35 : List.foldl next (1, 2, 0, 0) [4, 1, 4, 2, 4, 3] = (0, 0, 3, 2) := by decide +kernel
#print axioms p35
theorem p36 : List.foldl next (0, 0, 1, 2) [4, 0, 4, 3, 4, 0] = (1, 0, 2, 0) := by decide +kernel
#print axioms p36
theorem p37 : List.foldl next (0, 0, 1, 2) [4, 1] = (0, 1, 0, 3) := by decide +kernel
#print axioms p37
theorem p38 : List.foldl next (0, 0, 1, 2) [4, 1, 4, 3, 4, 1] = (0, 2, 0, 1) := by decide +kernel
#print axioms p38
theorem p39 : List.foldl next (0, 0, 1, 2) [4, 0] = (2, 0, 3, 0) := by decide +kernel
#print axioms p39
theorem p40 : List.foldl next (0, 0, 1, 2) [4, 2, 4, 0] = (3, 0, 1, 0) := by decide +kernel
#print axioms p40
theorem p41 : List.foldl next (0, 0, 1, 2) [4, 2, 4, 1] = (0, 3, 0, 2) := by decide +kernel
#print axioms p41
theorem p42 : List.foldl next (0, 0, 1, 2) [] = (0, 0, 1, 2) := by decide +kernel
#print axioms p42
theorem p43 : List.foldl next (0, 0, 1, 2) [4, 0, 4, 3, 4, 2] = (1, 3, 0, 0) := by decide +kernel
#print axioms p43
theorem p44 : List.foldl next (0, 0, 1, 2) [4, 2] = (2, 1, 0, 0) := by decide +kernel
#print axioms p44
theorem p45 : List.foldl next (0, 0, 1, 2) [4, 1, 4, 3] = (0, 0, 2, 3) := by decide +kernel
#print axioms p45
theorem p46 : List.foldl next (0, 0, 1, 2) [4, 0, 4, 3] = (0, 0, 3, 1) := by decide +kernel
#print axioms p46
theorem p47 : List.foldl next (0, 0, 1, 2) [4, 1, 4, 3, 4, 2] = (3, 2, 0, 0) := by decide +kernel
#print axioms p47
end Pins
