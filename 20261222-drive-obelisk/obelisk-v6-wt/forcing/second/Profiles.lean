import Mathlib.Logic.Equiv.Fintype
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-!
# The three ways two distinctions can meet

A distinction is presented by two different ports. Each presentation may be
reversed independently. Renaming the ambient ports need not fix any name.
The ambient type may be infinite. Only the supports used in the proof are finite.
-/

namespace Obelisk.Second

inductive Kind | I | O | D deriving DecidableEq, Repr

variable {P : Type*}

/-- Equality of unordered pairs expressed on their presentations. -/
def SamePair (a b c d : P) : Prop :=
  (a = c ∧ b = d) ∨ (a = d ∧ b = c)

/-- The two pairs have no endpoint in common. -/
def Apart (a b c d : P) : Prop :=
  a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d

section
variable [DecidableEq P]

/-- Identical, overlapping or disjoint. The orbit theorem assumes a ≠ b and c ≠ d. -/
def profile (a b c d : P) : Kind :=
  if (a = c ∧ b = d) ∨ (a = d ∧ b = c) then .I
  else if a = c ∨ a = d ∨ b = c ∨ b = d then .O else .D

theorem profile_reverse_left (a b c d : P) :
    profile b a c d = profile a b c d := by
  unfold profile
  grind

theorem profile_reverse_right (a b c d : P) :
    profile a b d c = profile a b c d := by
  unfold profile
  grind

theorem profile_swap (a b c d : P) :
    profile c d a b = profile a b c d := by
  unfold profile
  grind

theorem profile_rename (σ : Equiv.Perm P) (a b c d : P) :
    profile (σ a) (σ b) (σ c) (σ d) = profile a b c d := by
  simp only [profile, σ.injective.eq_iff]

/-- One disjoint pair of distinctions suffices to witness every profile,
even with the first distinction held fixed. -/
theorem profile_realized {a b c d : P} (ab : a ≠ b) (cd : c ≠ d)
    (gap : Apart a b c d) (k : Kind) :
    ∃ x y, x ≠ y ∧ profile a b x y = k := by
  cases k with
  | I => exact ⟨a, b, ab, by simp [profile]⟩
  | O => exact ⟨a, c, gap.1, by unfold profile; grind [Apart]⟩
  | D => exact ⟨c, d, cd, by unfold profile; grind [Apart]⟩
end

/-- Orient a pair of presentations to put shared endpoints first. -/
private def Normal (k : Kind) (a b c d : P) : Prop :=
  a ≠ b ∧ match k with
    | .I => c = a ∧ d = b
    | .O => c = a ∧ a ≠ d ∧ b ≠ d
    | .D => c ≠ d ∧ Apart a b c d

private theorem orient [DecidableEq P] {a b c d : P} (ab : a ≠ b) (cd : c ≠ d) :
    ∃ u v w z, SamePair a b u v ∧ SamePair c d w z ∧
      Normal (profile a b c d) u v w z := by
  by_cases ac : a = c
  · exact ⟨a,b,c,d, by grind [SamePair, Normal, profile]⟩
  by_cases ad : a = d
  · exact ⟨a,b,d,c, by grind [SamePair, Normal, profile]⟩
  by_cases bc : b = c
  · exact ⟨b,a,c,d, by grind [SamePair, Normal, profile]⟩
  by_cases bd : b = d
  · exact ⟨b,a,d,c, by grind [SamePair, Normal, profile]⟩
  exact ⟨a,b,c,d, by grind [SamePair, Normal, profile, Apart]⟩

private theorem extend {k : Kind} {a b c d u v w z : P}
    (s : Normal k a b c d) (t : Normal k u v w z) :
    ∃ σ : Equiv.Perm P, σ a = u ∧ σ b = v ∧ σ c = w ∧ σ d = z := by
  cases k <;> simp only [Normal, Apart] at s t
  · obtain ⟨σ,h⟩ := Equiv.Perm.exists_extending_pair ![a,b] ![u,v]
      (by intro i j; fin_cases i <;> fin_cases j <;> simp <;> grind)
      (by intro i j; fin_cases i <;> fin_cases j <;> simp <;> grind)
    exact ⟨σ,h 0,h 1, by rw [s.2.1,t.2.1]; exact h 0, by rw [s.2.2,t.2.2]; exact h 1⟩
  · obtain ⟨σ,h⟩ := Equiv.Perm.exists_extending_pair ![a,b,d] ![u,v,z]
      (by intro i j; fin_cases i <;> fin_cases j <;> simp <;> grind)
      (by intro i j; fin_cases i <;> fin_cases j <;> simp <;> grind)
    exact ⟨σ,h 0,h 1,by rw [s.2.1,t.2.1]; exact h 0,h 2⟩
  · obtain ⟨σ,h⟩ := Equiv.Perm.exists_extending_pair ![a,b,c,d] ![u,v,w,z]
      (by intro i j; fin_cases i <;> fin_cases j <;> simp <;> grind)
      (by intro i j; fin_cases i <;> fin_cases j <;> simp <;> grind)
    exact ⟨σ,h 0,h 1,h 2,h 3⟩

private theorem restore {σ : Equiv.Perm P} {a b c d u v w z : P}
    (h : SamePair a b u v) (j : SamePair c d w z)
    (p : σ u = w) (q : σ v = z) :
    SamePair (σ a) (σ b) c d := by
  grind [SamePair]

/-- The profile is a complete invariant. Its two arguments are unordered
distinctions. A single permutation must transport the entire observation. -/
theorem profile_eq_iff_orbit [DecidableEq P] {a b c d e f g h : P}
    (ab : a ≠ b) (cd : c ≠ d) (ef : e ≠ f) (gh : g ≠ h) :
    profile a b c d = profile e f g h ↔
      ∃ σ : Equiv.Perm P, SamePair (σ a) (σ b) e f ∧ SamePair (σ c) (σ d) g h := by
  constructor
  · intro eq
    obtain ⟨u,v,w,z,s,t,n⟩ := orient ab cd
    obtain ⟨u',v',w',z',s',t',n'⟩ := orient ef gh
    rw [eq] at n
    obtain ⟨σ,hu,hv,hw,hz⟩ := extend n n'
    exact ⟨σ,restore s s' hu hv,restore t t' hw hz⟩
  · rintro ⟨σ,left,right⟩
    rw [← profile_rename σ a b c d]
    rcases left with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
      rcases right with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
        first | rfl | apply profile_reverse_left | apply profile_reverse_right |
          rw [profile_reverse_left (σ a), profile_reverse_right (σ a)]

end Obelisk.Second

#print axioms Obelisk.Second.profile_realized
#print axioms Obelisk.Second.profile_eq_iff_orbit
