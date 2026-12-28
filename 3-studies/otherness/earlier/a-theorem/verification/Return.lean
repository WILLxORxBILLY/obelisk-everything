import Std

/-!
# A Theorem — the return test

A finite set is represented by a list without repetitions. The counts are
independent of the order. For m = S.length, k counts the points that return
to S in one step. The imbalance d is |m − 2·1_{a ∈ S}|. Thus score / m²
is the squared radius in the paper. All comparisons use natural numbers.

B can be infinite. We use decidable equality to compute the counts. Classical
decidable equality can be used on an arbitrary type. No property of s is assumed.
-/

namespace ReturnTest

variable {B : Type u}

def Law (s : B → B) : Prop := ∀ x y, s x = y ↔ x ≠ y

def Small (S : List B) : Prop := S.Nodup ∧ 1 ≤ S.length ∧ S.length ≤ 3

variable [DecidableEq B]

def k (s : B → B) (S : List B) : Nat := S.countP fun x => decide (s x ∈ S)

def d (a : B) (S : List B) : Nat :=
  if a ∈ S then (S.length - 2) + (2 - S.length) else S.length

def score (s : B → B) (a : B) (S : List B) : Nat := k s S ^ 2 + d a S ^ 2

variable {s : B → B} (a : B)

/-- Any two enumerations of the same set give the same counts. -/
theorem counts_perm {S T : List B} (p : S.Perm T) :
    k s S = k s T ∧ d a S = d a T := by
  constructor
  · apply p.countP_congr
    intro x _
    simp [p.mem_iff]
  · simp [d, p.mem_iff, p.length_eq]

omit [DecidableEq B] in
private theorem shapes {S : List B} (h : Small S) :
    (∃ x, S = [x]) ∨ (∃ x y, S = [x,y]) ∨ (∃ x y z, S = [x,y,z]) := by
  rcases S with _ | ⟨x, _ | ⟨y, _ | ⟨z, _ | ⟨w, rest⟩⟩⟩⟩
  · simp [Small] at h
  · exact .inl ⟨_, rfl⟩
  · exact .inr (.inl ⟨_, _, rfl⟩)
  · exact .inr (.inr ⟨_, _, _, rfl⟩)
  · simp [Small] at h

theorem bound (h : Law s) {S : List B} (hs : Small S) :
    score s a S ≤ S.length ^ 2 := by
  have two (x : B) : x = a ∨ x = s a := by
    by_cases e : x = a
    · exact .inl e
    · exact .inr ((h a x).mpr (Ne.symm e)).symm
  rcases shapes hs with ⟨x,rfl⟩ | ⟨x,y,rfl⟩ | ⟨x,y,z,rfl⟩
  · by_cases e : a = x <;> simp [score, k, d, h x x, e]
  · have ne : x ≠ y := by simpa [Small] using hs
    have ha : a = x ∨ a = y := by
      have := two x
      have := two y
      grind
    simp [score, k, d, h x x, h y y, h x y, h y x, ha, ne, Ne.symm ne]
  · have := two x
    have := two y
    have := two z
    simp [Small] at hs
    grind

/-- If no set reaches 10/9, s must be the exchange. -/
theorem law_of_gap
    (h : ∀ S, Small S → 9 * score s a S < 10 * S.length ^ 2) : Law s := by
  -- A singleton detects any fixed point.
  have moves (x : B) : s x ≠ x := by
    intro e
    have t := h [x] (by simp [Small])
    by_cases eq : a = x <;> simp [score, k, d, e, eq] at t
  -- A two-point set away from a cannot receive a return.
  have back (x : B) (e : x ≠ a) : s x = a := by
    apply Classical.byContradiction
    intro ne
    have t := h [x, s x] (by simp [Small, Ne.symm (moves x)])
    by_cases f : s (s x) = x <;>
      simp [score, k, d, Ne.symm e, Ne.symm ne, moves, f] at t
  -- Any third point completes a closed triple.
  have two (x : B) : x = a ∨ x = s a := by
    by_cases e : x = a
    · exact .inl e
    right
    apply Classical.byContradiction
    intro ne
    have t := h [a, s a, x] (by simp [Small, Ne.symm (moves a), Ne.symm e, Ne.symm ne])
    simp [score, k, d, back _ (moves a), back _ e] at t
  intro x y
  have := two x
  have := two y
  have := moves a
  have := back (s a) (moves a)
  grind

theorem gap (h : ¬Law s) :
    ∃ S, Small S ∧ 9 * score s a S ≥ 10 * S.length ^ 2 := by
  apply Classical.byContradiction
  intro hn
  apply h
  apply law_of_gap a
  intro S hs
  exact Nat.lt_of_not_ge fun g => hn ⟨S, hs, g⟩

theorem criterion :
    Law s ↔ ∀ S, Small S → score s a S ≤ S.length ^ 2 := by
  constructor
  · exact fun h _ hs => bound a h hs
  · intro h
    apply law_of_gap a
    intro S hs
    have := h S hs
    have hp : 0 < S.length ^ 2 := Nat.pow_pos hs.2.1
    omega

namespace Sharpness

inductive Point where
  | a | b | c
  deriving DecidableEq

open Point

def star : Point → Point
  | .a => .b
  | .b | .c => .a

theorem sharp :
    ¬Law star ∧
    (∀ S, Small S → S.length ≤ 2 → score star .a S ≤ S.length ^ 2) ∧
    (∀ S, Small S → 9 * score star .a S ≤ 10 * S.length ^ 2) ∧
    (∃ S, Small S ∧ 9 * score star .a S = 10 * S.length ^ 2) := by
  have check (S : List Point) (hs : Small S) :
      (S.length ≤ 2 → score star .a S ≤ S.length ^ 2) ∧
      9 * score star .a S ≤ 10 * S.length ^ 2 := by
    rcases shapes hs with ⟨x,rfl⟩ | ⟨x,y,rfl⟩ | ⟨x,y,z,rfl⟩
    · cases x <;> decide
    · revert hs
      unfold Small
      cases x <;> cases y <;> decide
    · revert hs
      unfold Small
      cases x <;> cases y <;> cases z <;> decide
  refine ⟨?_, fun S hs => (check S hs).1, fun S hs => (check S hs).2, ⟨[.a,.b,.c], ?_⟩⟩
  · intro h
    have impossible : star .a = .c := (h .a .c).mpr (by decide)
    contradiction
  · unfold Small
    decide

end Sharpness
end ReturnTest

#print axioms ReturnTest.counts_perm
#print axioms ReturnTest.criterion
#print axioms ReturnTest.gap
#print axioms ReturnTest.Sharpness.sharp
