import WitnessData
namespace LoopPair
open Device Four
set_option autoImplicit false
set_option maxRecDepth 24000
set_option maxHeartbeats 8000000
set_option synthInstance.maxSize 1500
set_option synthInstance.maxHeartbeats 4000000

abbrev S := X × X
def menu5 := [A,B,C,linked,e]
def q (s : S) := pick s.1 (outsideBit s.2)
def act (s : S) : S := (turn (q s) s.1,turn (q s.swap) s.2)
def publicBits (s : S) := (outsideBit s.1,outsideBit s.2)
def secret (s : S) := (past s.1,past s.2)
def row (i : Fin 10) (a b : Bool) : S := (left i a,right i b)
def start (a b : Bool) : S := (if a then plus A d else A, if b then plus B d else B)

theorem permitted : ∀ x : X, ∀ r : Bool, pick x r ∈ menu5 := by decide +kernel
theorem symmetric (s : S) : act s.swap = (act s).swap := rfl
theorem base : ∀ a b : Bool, start a b = row 0 a b := by decide +kernel
theorem transition : ∀ i : Fin 10, ∀ a b : Bool,
    act (row i a b) = row (i+1) a b := by decide +kernel
theorem observations : ∀ i : Fin 10, ∀ a b : Bool,
    secret (row i a b) = (a,b) ∧
    publicBits (row i a b) = publicBits (row i false false) ∧
    pair (row i a b).1 (q (row i a b)) = true ∧
    pair (row i a b).2 (q (row i a b).swap) = true := by decide +kernel

def phase : Nat → Fin 10
  | 0 => 0
  | n+1 => phase n + 1

theorem step_n (n : Nat) (a b : Bool) :
    act^[n] (start a b) = row (phase n) a b := by
  induction n with
  | zero => exact base a b
  | succ n ih => rw [Function.iterate_succ_apply',ih,transition,phase]

theorem closed (a b : Bool) : act^[10] (start a b) = start a b := by
  rw [step_n, base]
  rfl

theorem forever (n : Nat) (a b : Bool) :
    secret (act^[n] (start a b)) = (a,b) ∧
    publicBits (act^[n] (start a b)) = publicBits (act^[n] (start false false)) := by
  rw [step_n,step_n]
  exact ⟨(observations _ _ _).1,(observations _ _ _).2.1⟩

theorem uses : ∀ a b : Bool, ∀ k ∈ menu5,
    (∃ i : Fin 10, q (row i a b) = k) ∧
    (∃ i : Fin 10, q (row i a b).swap = k) := by decide +kernel

/-- Each trajectory visits a local state twice with two different successors. -/
def needs (f : Fin 10 → S) (i j : Fin 10) : Prop :=
    (f i).1 = (f j).1 ∧ outsideBit (f i).2 ≠ outsideBit (f j).2 ∧
    (act (f i)).1 ≠ (act (f j)).1
theorem both : ∀ a b : Bool,
    needs (fun i => row i a b) (if a then 6 else 7) (if a then 8 else 9) ∧
    needs (fun i => (row i a b).swap) (if b then 4 else 0) (if b then 6 else 8) := by
  unfold needs
  decide +kernel

theorem no_local {f : Fin 10 → S} {i j : Fin 10} (h : needs f i j) :
    ¬ ∃ F : X → X, ∀ t, F (f t).1 = (act (f t)).1 := by
  rintro ⟨F,hf⟩
  exact h.2.2 (by rw [← hf,← hf,h.1])

theorem no_decoder :
    ¬ ∃ F : (Nat → Bool × Bool) → Bool × Bool,
      ∀ a b, F (fun n => publicBits (act^[n] (start a b))) = (a,b) := by
  rintro ⟨F,hf⟩
  have he := congrArg F (funext (fun n => (forever n true false).2))
  rw [hf,hf] at he
  contradiction

#print axioms permitted
#print axioms symmetric
#print axioms transition
#print axioms observations
#print axioms closed
#print axioms forever
#print axioms uses
#print axioms both
#print axioms no_local
#print axioms no_decoder
end LoopPair
