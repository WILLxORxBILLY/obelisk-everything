import JointBit
open Physical Physical.Twist ChangeQuestion Return Joint
namespace Prepare
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 4000000

def pick (b : Bool) : Q := if b then 2 else 1
def other (p : P) : Q := if p = Z then 2 else 1
def letter (p : P) : Q := p.getD 0
def ready (s : T) := s.1 = none ∧ B X s.2 = false
def lead (s : T) (a : Bool) := machine.step (pick a) s
def meet (s : T) := machine.step (other s.1) s
def make (s : T) (a b : Bool) := lead (meet (lead s a)) b
def targets (a b : Bool) : T := (if a then Y else Z,if b then X else none)
def flip (s : T) := decide (s.2 = X)

theorem formula : ∀ s : T, s.1 = none → B X s.2 = false → ∀ a b,
    make s a b = targets (!b) (xor (flip s) (a == b)) := by
  simp only [Prod.forall,Option.forall]; decide +kernel

theorem legal_iff : ∀ t : T, (B X t.1 = true ∧ B X t.2 = false) ↔
    ∃ a b, targets a b = t := by
  simp only [Prod.forall,Option.forall]; decide +kernel

theorem draws : ∀ c i j : Bool, ∃ a b : Bool,
    ((!b) = i ∧ xor c (a == b) = j) ∧
    ∀ d e : Bool, ((!e) = i ∧ xor c (d == e) = j) → d = a ∧ e = b := by decide +kernel

theorem distinct : ∀ i j a b, targets i j = targets a b → i = a ∧ j = b := by decide +kernel

def uniform (f : Bool → Bool → T) :=
  (∀ i j, legal (f i j)) ∧ ∀ t, legal t → ∃ a b, f a b = t ∧
    ∀ d e, f d e = t → d = a ∧ e = b

theorem generation (s : T) (h : ready s) : uniform (make s) := by
  have k := formula s h.1 h.2
  constructor
  · intro a b; exact (legal_iff _).mpr ⟨_,_,(k a b).symm⟩
  · intro t ht
    obtain ⟨i,j,rfl⟩ := (legal_iff _).mp ht
    obtain ⟨a,b,⟨x,y⟩,u⟩ := draws (flip s) i j
    exact ⟨a,b,by rw [k,x,y],fun d e he => u d e (distinct _ _ _ _ ((k d e).symm.trans he))⟩

theorem no_shortcut (n : Nat) (short : n < 3) :
    ∃ t, legal t ∧ ∀ u : Word, u.length = n → Reuse.atStart u ≠ t := by
  have one : ∀ i, Reuse.atStart [i] ≠ (Z,X) := by decide +kernel
  have two : ∀ i j, Reuse.atStart [i,j] ≠ (Z,none) := by decide +kernel
  rcases (show n = 0 ∨ n = 1 ∨ n = 2 by omega) with rfl|rfl|rfl
  · refine ⟨(Z,X),by decide,fun u h => ?_⟩
    rw [List.length_eq_zero_iff.mp h]; decide
  · refine ⟨(Z,X),by decide,fun u h => ?_⟩
    rcases u with _|⟨i,_|w⟩ <;> first | exact one i | simp at h
  · refine ⟨(Z,none),by decide,fun u h => ?_⟩
    rcases u with _|⟨i,_|⟨j,_|w⟩⟩ <;> first | exact two i j | simp at h <;> omega

/-- The three steering steps use only current-state feedback. -/
def steer₁ (s : T) (b : Bool) : Q :=
  if B X s.1 || (decide (s.1 = X) ^^ B X s.2) then 0 else pick b
def steer₂ (s : T) (b : Bool) : Q :=
  if !B X s.2 then 0 else if s.1 = X then pick b else other s.1
def clear (s : T) (b c : Bool) :=
  let t := machine.step (steer₁ s b) s
  let u := machine.step (steer₂ t c) t
  machine.step (letter u.1) u

theorem all_starts : ∀ s : T, ∀ b c, (clear s b c).1 = none ∧ B X (clear s b c).2 = false := by
  simp only [Prod.forall,Option.forall]; decide +kernel

theorem six (s : T) (b c : Bool) : uniform (make (clear s b c)) :=
  generation _ (all_starts s b c)

theorem effect (s : T) (b c a d : Bool) :
    read (f (make (clear s b c) a d)) = false ∧ read (g (make (clear s b c) a d)) = true :=
  Joint.split _ ((six s b c).1 a d)

end Prepare
#print axioms Prepare.formula
#print axioms Prepare.draws
#print axioms Prepare.generation
#print axioms Prepare.no_shortcut
#print axioms Prepare.all_starts
#print axioms Prepare.six
#print axioms Prepare.effect
