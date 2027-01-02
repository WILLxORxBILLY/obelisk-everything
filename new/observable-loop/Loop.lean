import Std
namespace Loop
set_option maxHeartbeats 48000000
set_option maxRecDepth 10000
abbrev V := BitVec 8
def row (x : V) : V :=
  (if x.getLsbD 0 then 22 else 0) ^^^ (if x.getLsbD 1 then 41 else 0) ^^^
  (if x.getLsbD 2 then 73 else 0) ^^^ (if x.getLsbD 3 then 134 else 0) ^^^
  (if x.getLsbD 4 then 97 else 0) ^^^ (if x.getLsbD 5 then 146 else 0) ^^^
  (if x.getLsbD 6 then 148 else 0) ^^^ (if x.getLsbD 7 then 104 else 0)
def hot (a x : V) : Bool :=
  let y := row a &&& x
  (y.getLsbD 0 ^^ y.getLsbD 1 ^^ y.getLsbD 2 ^^ y.getLsbD 3) ^^
  (y.getLsbD 4 ^^ y.getLsbD 5 ^^ y.getLsbD 6 ^^ y.getLsbD 7)
def turn (a x : V) := if hot a x then x ^^^ a else x
def A (i : Bool) : V := if i then 243 else 7
def R (j : Bool) : V := if j then 41 else 197
def T (k : Bool) : V := if k then 209 else 11
theorem loop (i j k : Bool) :
  let m := turn (A i) (R j)
  hot m (T k) = (i && j) ∧
  turn m (T k) = T (k ^^ (i && j)) ∧ turn (A i) m = R j := by
 decide +revert
theorem failed (u : V) (h : u = 63) :
  turn (turn u 217) 197 ≠ 197 := by subst u; decide
theorem crash :
 (turn (A true) (R true),T false) =
 (turn (A true) (R true),turn (turn (A true) (R true)) (T true)) := by decide
def acc (k : Bool) : List (Bool × Bool) → V
 | [] => T k
 | (i,j)::xs => turn (turn (A i) (R j)) (acc k xs)
def answer (k : Bool) : List (Bool × Bool) → Bool
 | [] => k
 | (i,j)::xs => answer k xs ^^ (i && j)
theorem allLengths (k : Bool) (xs : List (Bool × Bool)) :
 acc k xs = T (answer k xs) := by
 induction xs with
 | nil => rfl
 | cons x xs ih =>
   obtain ⟨i,j⟩ := x
   rw [acc,answer,ih]
   exact (loop i j (answer k xs)).2.1
#print axioms loop
#print axioms failed
#print axioms crash
#print axioms allLengths
end Loop
