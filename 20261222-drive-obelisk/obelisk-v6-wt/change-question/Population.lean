import Std

/-!
The two fixed starting populations have the same exact histogram of
ordered answers for every finite word. Reusing the same start for two
different words distinguishes them with only one bit from each run.
-/
set_option autoImplicit false
namespace ChangeQuestion.Population

inductive Question | X | Z | Y deriving DecidableEq
open Question
abbrev Core := Bool × Bool
inductive State | ordinary (p : Core) | entry (p : Core) deriving DecidableEq
open State

def core : List Core := [(false,false), (false,true), (true,false), (true,true)]
def ordinaryStarts := core.map ordinary
def entryStarts := core.map entry

/-- Each population has one start per profile and does not depend on the word. -/
theorem populations :
    ordinaryStarts.Nodup ∧ entryStarts.Nodup ∧
    ordinaryStarts.length = 4 ∧ entryStarts.length = 4 ∧
    ∀ p : Core, ordinary p ∈ ordinaryStarts ∧ entry p ∈ entryStarts := by
  refine ⟨by decide, by decide, rfl, rfl, ?_⟩
  rintro ⟨x,z⟩
  cases x <;> cases z <;> decide

/-- X, Z, Y read the three columns of 000, 011, 101, 110. -/
def readBit : Question → Core → Bool
  | X, p => p.1
  | Z, p => p.2
  | Y, p => xor p.1 p.2

def answer (q : Question) : State → Bool
  | ordinary p | entry p => readBit q p

def move : Question → Core → Core
  | X, p => (p.1, !p.2)
  | Z, p => (!p.1, p.2)
  | Y, p => (!p.1, !p.2)

/-- Each ordinary update flips exactly the two unasked answers. -/
theorem translation (q r : Question) (p : Core) :
    readBit r (move q p) = xor (readBit r p) (decide (q ≠ r)) := by
  obtain ⟨x,z⟩ := p
  cases q <;> cases r <;> cases x <;> cases z <;> rfl

/-- All first steps enter the ordinary layer. Only the X update from
the entry layer differs from the ordinary rule at the same profile. -/
def step (q : Question) : State → State
  | ordinary p => ordinary (move q p)
  | entry p => ordinary (if q = X then p else move q p)

def run : List Question → State → List Bool
  | [], _ => []
  | q::w, s => answer q s :: run w (step q s)

theorem repeatable (q : Question) (s : State) : answer q (step q s) = answer q s := by
  cases s <;> cases q <;> simp [answer, step, translation]

theorem ordinary_echo (q : Question) (p : Core) (w : List Question) :
    step q (step q (ordinary p)) = ordinary p ∧
    run (q::q::w) (ordinary p) = readBit q p :: readBit q p :: run w (ordinary p) := by
  have inv : move q (move q p) = p := by cases q <;> simp [move]
  simp [run, step, answer, inv, translation]

/-- The first question alone chooses the correspondence, for every continuation. -/
def reindex : List Question → Core → Core
  | X :: _, p => move X p
  | _, p => p

theorem all_tails (w : List Question) (p : Core) :
    run w (entry p) = run w (ordinary (reindex w p)) := by
  cases w with
  | nil => rfl
  | cons q w =>
    cases q with
    | X => simp [run, step, answer, reindex, move, readBit]
    | Z | Y => rfl

theorem permutation (w : List Question) : List.Perm (core.map (reindex w)) core := by
  cases w with
  | nil => exact List.Perm.refl core
  | cons q w =>
    cases q with
    | Z | Y => exact List.Perm.refl core
    | X =>
      exact List.Perm.swap' (false,false) (false,true)
        (List.Perm.swap (true,false) (true,true) [])

theorem transcripts (w : List Question) :
    List.Perm (entryStarts.map (run w)) (ordinaryStarts.map (run w)) := by
  have reindexed := (permutation w).map (fun p => run w (ordinary p))
  simp only [entryStarts, ordinaryStarts, List.map_map, Function.comp_def, all_tails]
  simpa only [List.map_map, Function.comp_def] using reindexed

/-- These are exact counts out of four, including repeated transcripts. -/
theorem histogram (w : List Question) (bits : List Bool) :
    (entryStarts.map (run w)).count bits = (ordinaryStarts.map (run w)).count bits :=
  (transcripts w).count_eq bits

def disagreement : List Bool → Bool
  | a::b::_ => xor a b
  | _ => false

theorem ordinary_order (p : Core) :
    disagreement (run [X,Z] (ordinary p)) = disagreement (run [Z,X] (ordinary p)) := by
  obtain ⟨x,z⟩ := p
  cases x <;> cases z <;> rfl

theorem entry_order (p : Core) :
    disagreement (run [X,Z] (entry p)) ≠ disagreement (run [Z,X] (entry p)) := by
  obtain ⟨x,z⟩ := p
  cases x <;> cases z <;> decide

/-- No pairing of a single entry start with any ordinary start can
reproduce even the two within-run disagreements on XZ and ZX. -/
theorem no_common_start (p : Core) :
    ¬ ∃ t, disagreement (run [X,Z] (entry p)) = disagreement (run [X,Z] (ordinary t)) ∧
      disagreement (run [Z,X] (entry p)) = disagreement (run [Z,X] (ordinary t)) := by
  rintro ⟨t,h,k⟩
  exact entry_order p (h.trans ((ordinary_order t).trans k.symm))

theorem broken_echo (p : Core) :
    run [Z] (entry p) = [p.2] ∧ run [X,X,Z] (entry p) = [p.1, p.1, !p.2] ∧
    step X (step X (entry p)) ≠ entry p := by
  exact ⟨rfl,rfl,by intro h; contradiction⟩

end ChangeQuestion.Population

#print axioms ChangeQuestion.Population.populations
#print axioms ChangeQuestion.Population.translation
#print axioms ChangeQuestion.Population.repeatable
#print axioms ChangeQuestion.Population.ordinary_echo
#print axioms ChangeQuestion.Population.all_tails
#print axioms ChangeQuestion.Population.permutation
#print axioms ChangeQuestion.Population.transcripts
#print axioms ChangeQuestion.Population.histogram
#print axioms ChangeQuestion.Population.ordinary_order
#print axioms ChangeQuestion.Population.entry_order
#print axioms ChangeQuestion.Population.no_common_start
#print axioms ChangeQuestion.Population.broken_echo
