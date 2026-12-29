import Std

/- Reduced comparison dynamics of the six-site ring.
   See Hexagon.md for the port realization and the interpretation of activity. -/
namespace Hexagon

abbrev Row := Bool × Bool × Bool
abbrev Raw := Row × Row
abbrev Vec := Bool × Bool
abbrev S := Vec × Vec
def upd (x y : Row) : Row :=
  (x.1 ^^ (y.2.1 ^^ y.2.2), x.2.1 ^^ (y.2.2 ^^ y.1), x.2.2 ^^ (y.1 ^^ y.2.1))
def parallel (s : Raw) : Raw := (upd s.1 s.2, upd s.2 s.1)
def serial (s : Raw) : Raw := (upd s.1 s.2, upd s.2 (upd s.1 s.2))
def pat (x : Row) : Vec := (x.1 ^^ x.2.1, x.1 ^^ x.2.2)
def readout (s : Raw) : S := (pat s.1, pat s.2)
def add (x y : Vec) : Vec := (x.1 ^^ y.1, x.2 ^^ y.2)
def C (s : S) : S := (add s.1 s.2, add s.1 s.2)
def R (s : S) : S := (add s.1 s.2, s.1)
def z : Vec := (false,false)
def zero : S := (z,z)

set_option maxRecDepth 6000
set_option maxHeartbeats 1000000
theorem reduction : ∀ s : Raw,
    readout (parallel s) = C (readout s) ∧ readout (serial s) = R (readout s) ∧
    (parallel s = s ↔ readout s = zero) ∧ (serial s = s ↔ readout s = zero) := by
  simp only [Prod.forall]
  decide

def Step (s t : S) : Prop := t ≠ s ∧ (t = C s ∨ t = R s)
def Live (s : S) : Prop := ∃ f : Nat → S, f 0 = s ∧ ∀ n, Step (f n) (f (n+1))
theorem rotation : ∀ s : S, s ≠ zero → R s ≠ s ∧ R s ≠ zero := by
  simp only [Prod.forall]
  decide
def run (s : S) : Nat → S
  | 0 => s
  | n+1 => R (run s n)

theorem viable (s : S) : Live s ↔ s ≠ zero := by
  constructor
  · rintro ⟨f, hf, hs⟩ rfl
    have h := hs 0
    rw [hf] at h
    exact h.1 (h.2.elim (fun e => e.trans rfl) (fun e => e.trans rfl))
  · intro h
    have g : ∀ n, run s n ≠ zero := by
      intro n
      induction n with
      | zero => exact h
      | succ n ih => exact (rotation _ ih).2
    exact ⟨run s, rfl, fun n => ⟨(rotation _ (g n)).1, Or.inr rfl⟩⟩

-- The only bit used in this experiment is whether a round changes the state.
def moves (s : S) : Bool := R s != s
def signature (s : S) := (moves s, moves (C s))
theorem witness : ∀ s : S, signature (C s) = signature (R (C (R s))) ↔ s = zero := by
  simp only [Prod.forall]
  decide

theorem test (s : S) : Live s ↔ signature (C s) ≠ signature (R (C (R s))) := by
  rw [viable, Ne, Ne, witness]

-- Each Boolean records whether one of the three pairs of columns differs.
def profile (s : S) : Bool × Bool × Bool :=
  (s.1.1 || s.2.1, s.1.2 || s.2.2, (s.1.1 ^^ s.1.2) || (s.2.1 ^^ s.2.2))
def one (s : S) : Prop := s.1 = z ∨ s.2 = z ∨ s.1 = s.2
theorem safe : ∀ s : S, one s →
    (C s ≠ zero → one (C s) ∧ profile (C s) = profile s) ∧
    (R s ≠ zero → one (R s) ∧ profile (R s) = profile s) := by
  unfold one
  simp only [Prod.forall]
  decide

theorem forever (f : Nat → S) (h : ∀ n, Step (f n) (f (n+1))) (base : one (f 0)) :
    ∀ n, one (f n) ∧ profile (f n) = profile (f 0) := by
  intro n
  induction n with
  | zero => exact ⟨base,rfl⟩
  | succ n ih =>
    have l : Live (f (n+1)) := ⟨fun i => f (n+1+i), rfl, fun i => h (n+1+i)⟩
    have nz := (viable _).mp l
    have eq : one (f (n+1)) ∧ profile (f (n+1)) = profile (f n) := by
      rcases (h n).2 with e | e
      · rw [e] at nz ⊢
        exact (safe _ ih.1).1 nz
      · rw [e] at nz ⊢
        exact (safe _ ih.1).2 nz
    exact ⟨eq.1,eq.2.trans ih.2⟩

#print axioms reduction
#print axioms test
#print axioms forever
end Hexagon
