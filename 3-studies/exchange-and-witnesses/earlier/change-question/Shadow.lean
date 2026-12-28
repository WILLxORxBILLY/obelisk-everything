import Std

/-! A fifth start has a representative for each first question, valid
for every continuation. No single representative works for both orders
of two questions, even if each run reports just one disagreement bit.
Only sets of possible outputs are compared. -/
namespace ChangeQuestion.Shadow
set_option autoImplicit false

inductive Question | X | Z | Y deriving DecidableEq
open Question

/-- First two bits. The third is their XOR. -/
abbrev Core := Bool × Bool
abbrev State := Option Core
def e : State := none
def zero : Core := (false,false)
def core : List Core := [zero,(false,true),(true,false),(true,true)]

theorem four : core.Nodup ∧ core.length = 4 ∧ ∀ p : Core, p ∈ core := by
  refine ⟨by decide,rfl,?_⟩
  rintro ⟨x,z⟩
  cases x <;> cases z <;> decide

def readBit : Question → Core → Bool
  | X, p => p.1
  | Z, p => p.2
  | Y, p => xor p.1 p.2

def shift : Question → Core
  | X => (false,true)
  | Z => (true,false)
  | Y => (true,true)

def move (q : Question) (p : Core) : Core :=
  (xor p.1 (shift q).1, xor p.2 (shift q).2)

/-- Add 011, 101, 110 on the three answer coordinates respectively. -/
theorem translation (q r : Question) (p : Core) :
    readBit r (move q p) = xor (readBit r p) (decide (q ≠ r)) := by
  obtain ⟨x,z⟩ := p
  cases q <;> cases r <;> cases x <;> cases z <;> rfl

def answer (q : Question) (s : State) := readBit q (s.getD zero)

/-- The extra start jumps to 000 after X. For Z and Y it follows 000. -/
def step (q : Question) : State → State
  | some p => some (move q p)
  | none => if q = X then some zero else some (move q zero)

def run₄ : List Question → Core → List Bool
  | [], _ => []
  | q::w, p => readBit q p :: run₄ w (move q p)

def run₅ : List Question → State → List Bool
  | [], _ => []
  | q::w, s => answer q s :: run₅ w (step q s)

theorem repeatable (q : Question) (s : State) :
    answer q (step q s) = answer q s ∧ run₅ [q,q] s = [answer q s,answer q s] := by
  have keep : answer q (step q s) = answer q s := by
    cases s with
    | none => cases q <;> rfl
    | some p => change readBit q (move q p) = readBit q p
                simp [translation]
  exact ⟨keep,by simp only [run₅,keep]⟩

theorem ordinary (w : List Question) (p : Core) : run₅ w (some p) = run₄ w p := by
  induction w generalizing p with
  | nil => rfl
  | cons q w ih => exact congrArg (List.cons (readBit q p)) (ih (move q p))

def representative : Question → Core
  | X => (false,true)
  | Z | Y => zero

/-- The choice is made before any part of the tail is supplied. -/
theorem all_tails (q : Question) :
    ∀ w : List Question, run₅ (q::w) e = run₄ (q::w) (representative q) := by
  intro w
  have head : answer q e = readBit q (representative q) := by cases q <;> rfl
  have next : step q e = some (move q (representative q)) := by cases q <;> rfl
  rw [run₅,run₄,head,next,ordinary]

theorem each_word (w : List Question) (s : State) : ∃ p, run₅ w s = run₄ w p := by
  cases s with
  | some p => exact ⟨p,ordinary w p⟩
  | none =>
    cases w with
    | nil => exact ⟨zero,rfl⟩
    | cons q w => exact ⟨representative q,all_tails q w⟩

theorem support (w : List Question) (bits : List Bool) :
    (∃ s, run₅ w s = bits) ↔ ∃ p, run₄ w p = bits := by
  constructor
  · rintro ⟨s,h⟩
    obtain ⟨p,k⟩ := each_word w s
    exact ⟨p,k.symm.trans h⟩
  · rintro ⟨p,h⟩
    exact ⟨some p,(ordinary w p).trans h⟩

theorem all_pairs (q r : Question) (ne : q ≠ r) (a b : Bool) :
    (∃ p, run₄ [q,r] p = [a,b]) ∧ (∃ s, run₅ [q,r] s = [a,b]) := by
  have mem : [a,b] ∈ core.map (run₄ [q,r]) := by
    cases q <;> cases r <;> first | contradiction | (cases a <;> cases b <;> decide)
  obtain ⟨p,_,hp⟩ := List.mem_map.mp mem
  exact ⟨⟨p,hp⟩,(support ..).mpr ⟨p,hp⟩⟩

theorem echo (q : Question) (p : Core) (w : List Question) :
    move q (move q p) = p ∧
    run₄ (q::q::w) p = readBit q p :: readBit q p :: run₄ w p := by
  have inv : move q (move q p) = p := by
    obtain ⟨x,z⟩ := p
    cases q <;> cases x <;> cases z <;> rfl
  exact ⟨inv,by simp [run₄,inv,translation]⟩

theorem broken_echo :
    run₅ [Z] e = [false] ∧ run₅ [X,X,Z] e = [false,false,true] ∧
    step X (step X e) ≠ e := by decide

/-- In the enlarged system, different starts merge after one X. -/
theorem merge : e ≠ some (representative X) ∧
    step X e = step X (some (representative X)) := by decide

def disagreement : List Bool → Bool
  | a::b::_ => xor a b
  | _ => false

/-- Even the two within-run comparisons distinguish the extra start
from every fixed ordinary start if separate runs can reuse that start. -/
theorem order_test :
    (∀ p, disagreement (run₄ [X,Z] p) = disagreement (run₄ [Z,X] p)) ∧
    disagreement (run₅ [X,Z] e) ≠ disagreement (run₅ [Z,X] e) := by
  refine ⟨?_,by decide⟩
  rintro ⟨x,z⟩
  cases x <;> cases z <;> rfl

theorem no_fixed_comparisons :
    ¬ ∃ p, ∀ w, disagreement (run₅ w e) = disagreement (run₄ w p) := by
  rintro ⟨p,h⟩
  exact order_test.2 ((h [X,Z]).trans ((order_test.1 p).trans (h [Z,X]).symm))

theorem no_fixed : ¬ ∃ p, ∀ w, run₅ w e = run₄ w p := by
  rintro ⟨p,h⟩
  exact no_fixed_comparisons ⟨p,fun w => congrArg disagreement (h w)⟩

end ChangeQuestion.Shadow
#print axioms ChangeQuestion.Shadow.four
#print axioms ChangeQuestion.Shadow.translation
#print axioms ChangeQuestion.Shadow.repeatable
#print axioms ChangeQuestion.Shadow.ordinary
#print axioms ChangeQuestion.Shadow.all_tails
#print axioms ChangeQuestion.Shadow.each_word
#print axioms ChangeQuestion.Shadow.support
#print axioms ChangeQuestion.Shadow.all_pairs
#print axioms ChangeQuestion.Shadow.echo
#print axioms ChangeQuestion.Shadow.broken_echo
#print axioms ChangeQuestion.Shadow.merge
#print axioms ChangeQuestion.Shadow.order_test
#print axioms ChangeQuestion.Shadow.no_fixed_comparisons
#print axioms ChangeQuestion.Shadow.no_fixed
