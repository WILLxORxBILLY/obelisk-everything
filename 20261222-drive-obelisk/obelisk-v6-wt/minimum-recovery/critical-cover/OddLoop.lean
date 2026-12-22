import Std

/-! A cyclic family of jointly assigned values. Indices are positions, not times.
    Each window is indexed by its first position, including across the seam. -/
set_option autoImplicit false
namespace OddLoop

variable {A : Type} {n : Nat} [NeZero n]

def entry (x : Fin n → A) (i : Nat) : A :=
  x ⟨i % n, Nat.mod_lt i (Nat.pos_of_ne_zero (NeZero.ne n))⟩

def Proper (x : Fin n → A) : Prop :=
  ∀ i, entry x i ≠ entry x (i + 1)

def Rainbow (x : Fin n → A) (i : Fin n) : Prop :=
  entry x i.val ≠ entry x (i.val + 1) ∧
  entry x (i.val + 1) ≠ entry x (i.val + 2) ∧
  entry x i.val ≠ entry x (i.val + 2)

private theorem wrapped (x : Fin n → A) (i t : Nat) :
    entry x (i % n + t) = entry x (i + t) := by
  unfold entry
  apply congrArg x
  apply Fin.ext
  exact Nat.mod_add_mod i n t

/-- Each value present starts some all-distinct window. Otherwise that value
would persist every two positions, hence also at the adjacent position. -/
theorem starts (x : Fin n → A) (odd : n % 2 = 1) (h : Proper x) (i : Nat) :
    ∃ j : Fin n, entry x j.val = entry x i ∧ Rainbow x j := by
  apply Classical.byContradiction
  intro none
  have step (k : Nat) (same : entry x k = entry x i) :
      entry x (k + 2) = entry x i := by
    apply Classical.byContradiction
    intro bad
    let j : Fin n := ⟨k % n, Nat.mod_lt k (Nat.pos_of_ne_zero (NeZero.ne n))⟩
    have base : entry x j.val = entry x i := (wrapped x k 0).trans same
    apply none
    refine ⟨j, base, h j.val, h (j.val + 1), ?_⟩
    intro eq
    apply bad
    exact (wrapped x k 2).symm.trans (eq.symm.trans base)
  have repeatStep (m : Nat) : entry x (i + 2 * m) = entry x i := by
    induction m with
    | zero => rfl
    | succ m ih =>
      rw [show i + 2 * (m+1) = i + 2 * m + 2 by omega]
      exact step _ ih
  have back := repeatStep (n / 2 + 1)
  rw [show i + 2 * (n / 2 + 1) = i + 1 + n by omega] at back
  have wrap : entry x (i + 1 + n) = entry x (i + 1) := by
    unfold entry
    apply congrArg x
    apply Fin.ext
    exact Nat.add_mod_right _ _
  exact h i (back.symm.trans wrap)

/-- At least three different starting positions (hence three centers) give
all-distinct triples. No cardinality assumption on the value type is needed. -/
theorem three (x : Fin n → A) (odd : n % 2 = 1) (h : Proper x) :
    ∃ a b c : Fin n, a ≠ b ∧ b ≠ c ∧ a ≠ c ∧
      Rainbow x a ∧ Rainbow x b ∧ Rainbow x c := by
  obtain ⟨a, _, ha⟩ := starts x odd h 0
  obtain ⟨b, hb, rb⟩ := starts x odd h (a.val + 1)
  obtain ⟨c, hc, rc⟩ := starts x odd h (a.val + 2)
  refine ⟨a, b, c, ?_, ?_, ?_, ha, rb, rc⟩
  · intro e
    subst b
    exact ha.1 hb
  · intro e
    subst c
    exact ha.2.1 (hb.symm.trans hc)
  · intro e
    subst c
    exact ha.2.2 hc

/-- A B A B C witnesses sharpness. Windows ABA and BAB repeat their
first value, while ABC, BCA and CAB are all-distinct. -/
def five (i : Fin 5) : Nat := if i.val = 4 then 2 else i.val % 2

theorem sharpFive : Proper five ∧
    ∀ j : Fin 5, Rainbow five j ↔ j.val ≥ 2 := by
  constructor
  · intro i
    have check : ∀ j : Fin 5, entry five j.val ≠ entry five (j.val + 1) := by decide
    let j : Fin 5 := ⟨i % 5, Nat.mod_lt i (by decide)⟩
    intro eq
    exact check j ((wrapped five i 0).trans (eq.trans (wrapped five i 1).symm))
  · unfold Rainbow
    decide

end OddLoop

#print axioms OddLoop.starts
#print axioms OddLoop.three
#print axioms OddLoop.sharpFive
