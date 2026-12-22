import Obelisk.Readings.MixedWrites
import Obelisk.Recovery

/-! The four existing ports are grouped (x,r) and (d,y). Wires are
addressable. No helper port, sign oracle or externally named active
colour enters the distinguishing experiment. -/
namespace Erasure
open Obelisk.Readings.MixedWrites.Persistent
open Op
set_option maxHeartbeats 9000000
set_option maxRecDepth 12000

abbrev Pair := V × V
def load (a b : Pair) (h : State) : S :=
  ((a.1,h.1),(a.2,h.2.1),(b.1,h.2.2.1),(b.2,h.2.2.2))
def plain (a b : Pair) := load a b (0,0,0,0)
def view (s : S) : State := (s.1.1,s.2.1.1,s.2.2.1.1,s.2.2.2.1)
def mask (s : State) : Bool × Bool × Bool × Bool :=
  (s.1 == 0,s.2.1 == 0,s.2.2.1 == 0,s.2.2.2 == 0)
def seen (s : S) := mask (view s)
def wordRun (s : S) : List Op → S
  | [] => s
  | a::w => wordRun (step s a) w

theorem append (s : S) (u v : List Op) :
    wordRun s (u ++ v) = wordRun (wordRun s u) v := by
  induction u generalizing s with
  | nil => rfl
  | cons a w ih => exact ih (step s a)

theorem fourth (s : S) (o : Op) :
    step (step (step (step s o) o) o) o = s := by
  have k : ∀ a b t : V, push (push (push (push (a,b) t) t) t) t = (a,b) := by decide +kernel
  obtain ⟨⟨x,i⟩,⟨r,j⟩,⟨d,l⟩,⟨y,m⟩⟩ := s
  cases o <;> simp only [step,k]

def undo : List Op → List Op
  | [] => []
  | a::w => undo w ++ [a,a,a]

theorem restore (s : S) (w : List Op) : wordRun (wordRun s w) (undo w) = s := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih =>
    change wordRun (wordRun (step s a) w) (undo w ++ [a,a,a]) = s
    rw [append,ih]
    exact fourth s a

theorem recoverState (w : List Op) (s u : S)
    (h : wordRun s w = wordRun u w) : s = u :=
  (restore s w).symm.trans ((congrArg (fun v => wordRun v (undo w)) h).trans (restore u w))

def bias (h : V) (x : H) : H := (x.1,xor h x.2)
def offset (h : State) (s : S) : S :=
  (bias h.1 s.1,bias h.2.1 s.2.1,bias h.2.2.1 s.2.2.1,bias h.2.2.2 s.2.2.2)

theorem commute (h : State) (s : S) (o : Op) :
    step (offset h s) o = offset h (step s o) := by
  have k : ∀ i j k : V, xor (xor i j) k = xor i (xor j k) := by decide
  cases o <;> simp only [step,offset,bias,push,k]

theorem shifts (h : State) (s : S) (w : List Op) :
    wordRun (offset h s) w = offset h (wordRun s w) := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih =>
    simp only [wordRun,commute,ih]

theorem biasPlain (a b : Pair) (h : State) : load a b h = offset h (plain a b) := by
  have z : ∀ i, xor i 0 = i := by decide
  simp only [load,offset,plain,bias,z]

def orient (a b : V) (i : Bool) : Pair := if i then (b,a) else (a,b)
def board (a b : V) (i j : Bool) (h : State) := load (orient a b i) (orient a b j) h
def occupied := (false,false,false,false)
def active (a b : V) := a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b
def contact := [xrd,dxy]
def pulse := [xrd,xrd,xrd,dxy,dry,dxy,dry,xrd]
def mark (h : State) (b : Bool) : State :=
  (h.1,h.2.1,xor h.2.2.1 (if b then 2 else 0),h.2.2.2)

theorem first (a b : V) (i j : Bool) (h : State) (k : active a b) (o : Op) :
    seen (board a b i j h) = occupied ∧ seen (step (board a b i j h) o) = occupied := by
  have base : ∀ a b : V, ∀ i j : Bool, a ≠ 0 → b ≠ 0 → a ≠ b →
      seen (board a b i j (0,0,0,0)) = occupied ∧
      seen (step (board a b i j (0,0,0,0)) o) = occupied := by
    cases o <;> decide +kernel
  unfold board
  rw [biasPlain,commute]
  exact base a b i j k.1 k.2.1 k.2.2

theorem second (a b : V) (i j : Bool) (h : State) (k : active a b) :
    seen (wordRun (board a b i j h) contact) = (false,false,i ^^ j,false) := by
  have base : ∀ a b : V, ∀ i j : Bool, a ≠ 0 → b ≠ 0 → a ≠ b →
      seen (wordRun (board a b i j (0,0,0,0)) contact) = (false,false,i ^^ j,false) :=
    by decide +kernel
  unfold board
  rw [biasPlain,shifts]
  exact base a b i j k.1 k.2.1 k.2.2

theorem tagged (a b : V) (i j : Bool) (h : State) (k : active a b) :
    wordRun (board a b i j h) pulse = board a b i j (mark h (i ^^ j)) := by
  have base : ∀ a b : V, ∀ i j : Bool, a ≠ 0 → b ≠ 0 → a ≠ b →
    wordRun (board a b i j (0,0,0,0)) pulse = board a b i j (mark (0,0,0,0) (i ^^ j)) :=
      by decide +kernel
  have z : ∀ i, xor i 0 = i := by decide
  have c := base a b i j k.1 k.2.1 k.2.2
  unfold board at *
  rw [biasPlain,shifts]
  unfold plain
  rw [c]
  cases i <;> cases j <;> simp [load,mark,bias,offset,z] <;> rfl

theorem twice (a b : V) (i j : Bool) (h : State) (k : active a b) :
    wordRun (board a b i j h) (pulse ++ pulse) = board a b i j h := by
  have eq : ∀ t u : V, xor (xor t u) u = t := by decide
  rw [append,tagged _ _ _ _ _ k,tagged _ _ _ _ _ k]
  simp only [mark,eq]

end Erasure
#print axioms Erasure.append
#print axioms Erasure.fourth
#print axioms Erasure.restore
#print axioms Erasure.recoverState
#print axioms Erasure.commute
#print axioms Erasure.shifts
#print axioms Erasure.biasPlain
#print axioms Erasure.first
#print axioms Erasure.second
#print axioms Erasure.tagged
#print axioms Erasure.twice
