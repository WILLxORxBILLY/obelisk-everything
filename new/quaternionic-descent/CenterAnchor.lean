import Std
namespace CenterAnchor
abbrev Pair := Bool × Bool
def shifted (p s : Pair) : Bool := (p.1 && s.1) ^^ (p.2 && s.2)

theorem single_blind (p : Pair) :
    ∃ s : Pair, s ≠ (false,false) ∧ shifted p s = false := by
  rcases p with ⟨a,b⟩
  cases a <;> cases b
  · exact ⟨(true,false), by decide, rfl⟩
  · exact ⟨(true,false), by decide, rfl⟩
  · exact ⟨(false,true), by decide, rfl⟩
  · exact ⟨(true,true), by decide, rfl⟩

theorem two_flags (s : Pair) :
    (shifted (true,false) s, shifted (false,true) s) = s := by
  simp [shifted]

-- The same unknown arm convention occurs at both ends.
theorem phase (initial delta convention : Bool) :
    ((initial ^^ convention) ^^ ((initial ^^ delta) ^^ convention)) = delta := by
  cases initial <;> cases delta <;> cases convention <;> rfl

theorem offset (p s : Pair) (f : Nat → Bool) (b : Bool) :
    (fun n => (f n ^^ shifted p s) ^^ (b ^^ shifted p s)) =
    (fun n => f n ^^ b) := by
  funext n
  cases shifted p s <;> cases f n <;> cases b <;> rfl

theorem snapshots (k : Nat) (enough : 238 ≤ 2*(1+k)) : 118 ≤ k := by omega

#print axioms single_blind
#print axioms two_flags
#print axioms phase
#print axioms offset
#print axioms snapshots
end CenterAnchor
