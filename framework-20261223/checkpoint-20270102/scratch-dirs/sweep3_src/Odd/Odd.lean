import Std
namespace Odd
set_option maxRecDepth 4096
set_option maxHeartbeats 12000000
def b (s i : Nat) := s.testBit i
def one (s : Nat) := s != 0 && (s &&& (s - 1)) == 0
def enabled (s i : Nat) := b s i && one (s &&& [0,0,65,0,10,95,0][i]!)
def put (s i : Nat) := s ^^^ [100,56,113,50,46,95,37][i]!
def flip (s : Nat) :=
 let p := b s 0 ^^ b s 6
 let q := b s 1 ^^ b s 3
 b s 5 ^^ b s 0 ^^ (p && (b s 0 ^^ ((!q) && b s 1)))
def moves := (List.range 128).flatMap fun s =>
 ((List.range 7).filter (enabled s)).map fun i => (s,put s i)
def sample : List (Nat × Nat) :=
 [(5,116),(13,124),(19,61),(21,100),(22,56),(24,54),(33,126),(34,125),(48,111)]
def count (f : Nat → Bool) : List (Nat × Nat) → Bool
 | [] => false
 | (a,b)::xs => (f a ^^ f b) ^^ count f xs
def tally (f : Nat → Bool) := count f sample
theorem legal : moves.length = 70 ∧ sample.all (fun p => moves.contains p) = true := by decide +kernel
theorem grading : moves.all (fun st => flip st.1 != flip st.2) = true := by decide +kernel
theorem noQuad : (List.range 7).all (fun i => (List.range 7).all fun j =>
    !(tally (fun s => b s i && b s j))) = true ∧ tally flip = true := by decide +kernel
theorem add (f g : Nat → Bool) : tally (fun s => f s ^^ g s) = (tally f ^^ tally g) := by
  suffices ∀ xs, count (fun s => f s ^^ g s) xs = (count f xs ^^ count g xs) from this sample
  intro xs
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rcases a with ⟨u,v⟩
    simp only [count,ih]
    cases f u <;> cases f v <;> cases g u <;> cases g v <;> cases count f xs <;> cases count g xs <;> rfl
theorem oddReturn : (113 ^^^ 46 ^^^ 95 : Nat) = 0 := by decide
#print axioms legal
#print axioms grading
#print axioms noQuad
#print axioms add
end Odd
