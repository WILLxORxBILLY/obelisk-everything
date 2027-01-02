import Std
namespace Paid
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

def q (x : V) : Bool :=
  (x.getLsbD 0 ^^ (x.getLsbD 1 && !x.getLsbD 0)) ^^
  (x.getLsbD 2 && !x.getLsbD 0) ^^
  (x.getLsbD 3 && !(x.getLsbD 1 ^^ x.getLsbD 2)) ^^
  (x.getLsbD 4 && !x.getLsbD 0) ^^
  (x.getLsbD 5 && !(x.getLsbD 1 ^^ x.getLsbD 4)) ^^
  (x.getLsbD 6 && !(x.getLsbD 2 ^^ x.getLsbD 4)) ^^
  (x.getLsbD 7 && !(x.getLsbD 3 ^^ x.getLsbD 5 ^^ x.getLsbD 6))

theorem polar (x a : V) :
 q (x ^^^ a) = (q x ^^ q a ^^ hot a x) := by
 unfold q hot row
 bv_decide

def rank (x : V) : Nat :=
 if x == 6 then 0 else (if hot 6 x then 1 else 2) + (if q x then 1 else 0)
theorem lower (x a : V) (h : a = 6 ∨ q a = true) :
 rank x ≤ rank (turn a x) + 1 := by
 by_cases act : hot a x = true
 · have p := polar x a
   have f : hot 6 (x ^^^ a) = (hot 6 x ^^ hot 6 a) := by unfold hot row; bv_decide
   have g : x ^^^ a = 6 → hot 6 x = true := by
    unfold hot row at *
    bv_decide
   unfold turn rank
   simp only [act, if_true, f, p, beq_iff_eq]
   split
   · exact Nat.zero_le _
   rcases h with e|e
   · subst a
     have away : x ^^^ (6 : V) ≠ 6 := by
       unfold hot row at act
       bv_decide
     have z : hot 6 6 = false := by decide
     rw [act,z,show q 6 = false from by decide, if_neg away]
     cases q x <;> simp <;> omega
   · by_cases endp : x ^^^ a = 6
     · have zero : q (x ^^^ a) = false := by rw [endp]; decide
       have base := g endp
       simp [e,act] at p
       have z := p.symm.trans zero
       rw [if_pos endp,base,z]
       simp
     · rw [if_neg endp,e]
       cases hot 6 x <;> cases hot 6 a <;> cases q x <;> simp <;> omega
 · simp [turn,act]

def run (x : V) : List V → V
 | [] => x
 | a::as => run (turn a x) as
theorem shortest (x : V) (as : List V) (ok : ∀ a ∈ as, a = 6 ∨ q a = true)
 (ends : run x as = 6) : rank x ≤ as.length := by
 induction as generalizing x with
 | nil => simp [run] at ends; subst x; decide
 | cons a as ih =>
   have b := lower x a (ok a (by simp))
   have c := ih (turn a x) (fun y h => ok y (by simp [h])) ends
   simp; omega

theorem metered (x : V) (j k : Bool) :
 let m := turn (A (q x)) (R j)
 hot 2 (turn m (T k)) = (hot 2 (T false) ^^ k ^^ (q x && j)) := by
 dsimp only
 rw [(loop (q x) j k).2.1]
 cases q x <;> cases j <;> cases k <;> decide

theorem noAck : turn (A false) (R false) = R false := by decide
theorem collapse : turn 6 0 = 0 := by decide
#print axioms polar
#print axioms shortest
#print axioms metered
end Paid
