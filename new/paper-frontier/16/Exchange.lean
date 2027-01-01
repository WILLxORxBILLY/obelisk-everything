import Std
namespace Exchange
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
abbrev Map := List Nat
def applyTo (A : Map) (i : Nat) := A[i]?.getD 99
def comp (A B : Map) : Map := B.map (applyTo A)
infixr:65 " ** " => comp
def unit : Map := List.range 16
def neg : Map := [1,0,3,2,5,4,7,6,9,8,11,10,13,12,15,14]
def x0 : Map := [2, 3, 0, 1, 6, 7, 4, 5, 10, 11, 8, 9, 14, 15, 12, 13]
def x1 : Map := [4, 5, 7, 6, 0, 1, 3, 2, 12, 13, 15, 14, 8, 9, 11, 10]
def x2 : Map := [8, 9, 11, 10, 13, 12, 14, 15, 0, 1, 3, 2, 5, 4, 6, 7]
def x3 : Map := [15, 14, 12, 13, 11, 10, 8, 9, 6, 7, 5, 4, 2, 3, 1, 0]
def p0 : Map := [9, 8, 13, 12, 11, 10, 14, 15, 1, 0, 5, 4, 3, 2, 6, 7]
def p1 : Map := [15, 14, 13, 12, 7, 6, 5, 4, 10, 11, 8, 9, 3, 2, 1, 0]
def p2 : Map := [2, 3, 0, 1, 7, 6, 5, 4, 12, 13, 14, 15, 8, 9, 10, 11]
theorem x0Id :
    x0 ** x0 = unit ∧
    x0 ** neg = neg ** x0 := by decide
#print axioms x0Id
theorem x1Id :
    x1 ** x1 = unit ∧
    x1 ** neg = neg ** x1 := by decide
#print axioms x1Id
theorem x2Id :
    x2 ** x2 = unit ∧
    x2 ** neg = neg ** x2 := by decide
#print axioms x2Id
theorem x3Id :
    x3 ** x3 = unit ∧
    x3 ** neg = neg ** x3 := by decide
#print axioms x3Id
theorem p0Id :
    p0 ** p0 = unit ∧
    p0 ** neg = neg ** p0 := by decide
#print axioms p0Id
theorem p1Id :
    p1 ** p1 = unit ∧
    p1 ** neg = neg ** p1 := by decide
#print axioms p1Id
theorem p2Id :
    p2 ** p2 = unit ∧
    p2 ** neg = neg ** p2 := by decide
#print axioms p2Id
theorem anti10 :
    x1 ** x0 = neg ** x0 ** x1 := by decide
#print axioms anti10
theorem anti20 :
    x2 ** x0 = neg ** x0 ** x2 := by decide
#print axioms anti20
theorem anti21 :
    x2 ** x1 = neg ** x1 ** x2 := by decide
#print axioms anti21
theorem anti30 :
    x3 ** x0 = neg ** x0 ** x3 := by decide
#print axioms anti30
theorem anti31 :
    x3 ** x1 = neg ** x1 ** x3 := by decide
#print axioms anti31
theorem anti32 :
    x3 ** x2 = neg ** x2 ** x3 := by decide
#print axioms anti32
theorem relabel00 :
    p0 ** x0 = x1 ** p0 := by decide
#print axioms relabel00
theorem relabel01 :
    p0 ** x1 = x0 ** p0 := by decide
#print axioms relabel01
theorem relabel02 :
    p0 ** x2 = x2 ** p0 := by decide
#print axioms relabel02
theorem relabel03 :
    p0 ** x3 = x3 ** p0 := by decide
#print axioms relabel03
theorem relabel10 :
    p1 ** x0 = x0 ** p1 := by decide
#print axioms relabel10
theorem relabel11 :
    p1 ** x1 = x2 ** p1 := by decide
#print axioms relabel11
theorem relabel12 :
    p1 ** x2 = x1 ** p1 := by decide
#print axioms relabel12
theorem relabel13 :
    p1 ** x3 = x3 ** p1 := by decide
#print axioms relabel13
theorem relabel20 :
    p2 ** x0 = x0 ** p2 := by decide
#print axioms relabel20
theorem relabel21 :
    p2 ** x1 = x1 ** p2 := by decide
#print axioms relabel21
theorem relabel22 :
    p2 ** x2 = x3 ** p2 := by decide
#print axioms relabel22
theorem relabel23 :
    p2 ** x3 = x2 ** p2 := by decide
#print axioms relabel23
theorem braid0 :
    p0 ** p1 ** p0 = p1 ** p0 ** p1 := by decide
#print axioms braid0
theorem braid1 :
    p1 ** p2 ** p1 = p2 ** p1 ** p2 := by decide
#print axioms braid1
theorem far :
    p0 ** p2 = p2 ** p0 := by decide
#print axioms far
abbrev B := BitVec 1
theorem collision216 (a b c : B) (h : a ≠ b) (u : a = c) (v : b = c) : False :=
  h (u.trans v.symm)
theorem update (u s x y z : B) :
    let v := u ^^^ x
    let t := s ^^^ z ^^^ (y &&& u)
    (v ^^^ x = u) ∧ (t ^^^ z ^^^ (y &&& (v ^^^ x)) = s) := by
  bv_decide
theorem difference (x y a b s t : B) :
    (s ^^^ (y &&& t) ^^^ (b &&& (t ^^^ x))) ^^^
    (s ^^^ (b &&& t) ^^^ (y &&& (t ^^^ a))) =
    ((x &&& b) ^^^ (a &&& y)) := by
  bv_decide
#print axioms collision216
#print axioms update
#print axioms difference
end Exchange
