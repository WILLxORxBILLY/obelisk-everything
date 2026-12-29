import Return
namespace FiveSpace
open OnlyThoseTwo OnlyThoseTwo.Thing Fair Together
set_option autoImplicit false

abbrev V := Fin 5 → Bool
def code (m : Nat) : V := fun i => m.testBit i.val
def add (x y : V) : V := fun i => x i ^^ y i
def times (x y : V) : V := fun i => x i && y i

def parity (x : V) : List (Fin 5) → Bool
  | [] => false
  | i :: l => x i ^^ parity x l

def weight (x : V) := parity x [0,1,2,3,4]
def B (x y : V) := weight (times x y) ^^ (weight x && weight y)

theorem shuffle (x y z w : Bool) : ((x ^^ y) ^^ (z ^^ w)) = ((x ^^ z) ^^ (y ^^ w)) := by
  cases x <;> cases y <;> cases z <;> cases w <;> rfl

theorem linear (x y : V) : weight (add x y) = (weight x ^^ weight y) := by
  have go (l) : parity (add x y) l = (parity x l ^^ parity y l) := by
    induction l with
    | nil => rfl
    | cons i l h =>
      rw [parity,parity,parity,h]
      exact shuffle _ _ _ _
  exact go _

theorem distribute (x y z : Bool) : (x && (y ^^ z)) = ((x && y) ^^ (x && z)) := by
  cases x <;> rfl

def frame : Frame V where
  add := add
  B := B
  comm x y := by funext i;exact Bool.xor_comm _ _
  assoc x y z := by funext i;exact Bool.xor_assoc _ _ _
  back x y := by funext i;simp [add]
  self x := by
    have e : times x x = x := by funext i;simp [times]
    simp [B,e]
  symm x y := by
    have e : times x y = times y x := by funext i;exact Bool.and_comm _ _
    rw [B,B,e,Bool.and_comm]
  B_add x y z := by
    have e : times x (add y z) = add (times x y) (times x z) := by
      funext i;exact distribute _ _ _
    rw [B,B,B,e,linear,linear,distribute,shuffle]

theorem sum (x y : Nat) : frame.add (code x) (code y) = code (x ^^^ y) := by
  funext i
  exact (Nat.testBit_xor ..).symm

abbrev Z := Nat × Nat
def fuse (p q : Z) : Z := (p.1 ^^^ q.1, p.2 ^^^ q.2)
def good (p q : Z) := B (code p.1) (code q.1) && B (code p.2) (code q.2)
def meanPair (ρ : Nat → V → V) (p : Nat → Rec V) (z : Z) :=
  Joint frame ρ p (code z.1) (code z.2)

def check : List Z → List (Z × Z) → List Z → Bool
  | haveNow, [], goal => goal.all fun t => haveNow.contains t
  | haveNow, (a,b)::l, goal =>
    haveNow.contains a && haveNow.contains b && good a b &&
      check (fuse a b :: haveNow) l goal

theorem checked {ρ : Nat → V → V} {p : Nat → Rec V} (c : ClosedBoth frame ρ p)
    (start : List Z) (instructions : List (Z × Z)) (goal : List Z)
    (bank : ∀ z ∈ start, meanPair ρ p z) (ok : check start instructions goal = true) :
    ∀ z ∈ goal, meanPair ρ p z := by
  induction instructions generalizing start with
  | nil =>
    intro z hz
    rw [check,List.all_eq_true] at ok
    exact bank z (by simpa using ok z hz)
  | cons pair l ih =>
    obtain ⟨a,b⟩ := pair
    rw [check] at ok
    simp only [Bool.and_eq_true,List.contains_iff_mem,good] at ok
    obtain ⟨⟨⟨m,n⟩,x,y⟩,next⟩ := ok
    have t := combine c (bank a m) (bank b n) x y
    rw [sum,sum] at t
    apply ih _ _ next
    intro z hz
    rcases List.mem_cons.mp hz with eq|h
    · subst z;exact t
    · exact bank _ h

#print axioms shuffle
#print axioms linear
#print axioms distribute
#print axioms sum
#print axioms checked
end FiveSpace
