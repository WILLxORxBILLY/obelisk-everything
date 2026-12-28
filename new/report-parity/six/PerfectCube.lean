import Perfect

namespace Perfect
open Finset
variable {d : ℕ}
abbrev Cube (d : ℕ) := Fin d → Bool

def blank (d : ℕ) : Cube d := fun _ => false
def gapX (x y : Cube d) : Cube d := fun i => x i ^^ y i
def bit (a b : Bool) : ℤ := if a && b then -1 else 1
def walsh (x y : Cube d) : ℤ := ∏ i, bit (x i) (y i)

theorem sym (x y : Cube d) : walsh x y = walsh y x := by
  apply prod_congr rfl
  intro i _
  simp [bit,Bool.and_comm]

theorem char (r x y : Cube d) : walsh r (gapX x y) = walsh r x * walsh r y := by
  unfold walsh
  rw [← prod_mul_distrib]
  apply prod_congr rfl
  intro i _
  exact (show ∀ a b c, bit a (b ^^ c) = bit a b * bit a c by decide) _ _ _

theorem cancel (r : Cube d) (hr : r ≠ blank d) : (∑ x, walsh r x) = 0 := by
  obtain ⟨j,hj⟩ := Function.ne_iff.mp hr
  have hj' : r j = true := by simpa [blank] using hj
  let e : Cube d := fun i => decide (i = j)
  have neg : walsh r e = -1 := by
    unfold walsh
    rw [prod_eq_single j]
    · simp [bit,e,hj']
    · intro i _ h
      simp [bit,e,h]
    · simp
  have invol : Function.Involutive (gapX e) := by
    intro x
    funext i
    simp [gapX]
  have eq : (∑ x, walsh r (gapX e x)) = ∑ x, walsh r x :=
    Equiv.sum_comp (Function.Involutive.toPerm _ invol) (walsh r)
  simp_rw [char,neg,neg_one_mul,sum_neg_distrib] at eq
  omega

theorem cubeTable (d : ℕ) : Table (blank d) gapX walsh where
  trivialRow x := by simp [walsh,blank,bit]
  atZero r := by simp [walsh,blank,bit]
  character := char
  row := cancel
  columns x y ne := by
    have g : gapX x y ≠ blank d := by
      intro eq
      apply ne
      funext i
      have h := congrFun eq i
      simpa [gapX,blank] using h
    apply Eq.trans _ (cancel _ g)
    apply sum_congr rfl
    intro r _
    rw [sym (gapX x y),char]

theorem cube_sizes (D : Finset (Cube d)) (hd : 0 < d)
    (h : TwoPerGap (blank d) gapX D) :
    (D.card = 2 ∧ d = 1) ∨ (D.card = 3 ∧ d = 2) ∨ (D.card = 6 ∧ d = 4) :=
  classify (cubeTable d) h (by simp [Cube]) hd

theorem zero_iff (x y : Cube d) : gapX x y = blank d ↔ x = y := by
  constructor
  · intro e
    funext i
    simpa [gapX,blank] using congrFun e i
  · rintro rfl
    funext i
    simp [gapX,blank]

-- No assumption on the zero gap is required in the Boolean cube.
theorem perfect_sizes (D : Finset (Cube d)) (hd : 0 < d)
    (h : ∀ t, t ≠ blank d →
      (∑ x ∈ D, ∑ y ∈ D, if gapX x y = t then (1 : ℤ) else 0) = 2) :
    (D.card = 2 ∧ d = 1) ∨ (D.card = 3 ∧ d = 2) ∨ (D.card = 6 ∧ d = 4) := by
  apply cube_sizes D hd
  intro t
  by_cases ht : t = blank d
  · subst t
    have e (x : Cube d) (hx : x ∈ D) :
        (∑ y ∈ D, if gapX x y = blank d then (1 : ℤ) else 0) = 1 := by
      simp [zero_iff,hx]
    rw [sum_congr rfl e]
    simp
  · rw [ite_eq_right ht]
    exact h t ht
end Perfect

#print axioms Perfect.cubeTable
#print axioms Perfect.cube_sizes
#print axioms Perfect.zero_iff
#print axioms Perfect.perfect_sizes
