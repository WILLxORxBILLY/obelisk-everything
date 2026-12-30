import Std
namespace Mixture
-- Rational replay of the scalar variance argument. A term is
-- (posterior weight after a, chance of one more a within the component).
abbrev Entry := Rat × Rat
def mass (l : List Entry) := (l.map Prod.fst).sum
def mean (l : List Entry) := (l.map (fun z => z.1*z.2)).sum
def second (l : List Entry) := (l.map (fun z => z.1*z.2*z.2)).sum
def cost (c : Rat) (l : List Entry) :=
  (l.map (fun z => z.1 * (z.2-c) * (z.2-c))).sum

theorem deviation (c : Rat) (l : List Entry) :
    cost c l = second l - 2*c*mean l + c*c*mass l := by
  induction l with
  | nil => simp [cost,second,mean,mass] <;> grind
  | cons a l ih =>
    simp only [cost, second, mean, mass, List.map_cons,List.sum_cons] at *
    rw [ih]
    grind

theorem term_nonneg (p x c : Rat) (h : 0 < p) :
    0 ≤ p * (x-c) * (x-c) := by
  rw [Rat.mul_assoc]
  have s : 0 ≤ (x-c)*(x-c) := by
    by_cases e : 0 ≤ x-c
    · exact Rat.mul_nonneg e e
    · have u : 0 ≤ -(x-c) := by grind
      have g := Rat.mul_nonneg u u
      grind
  exact Rat.mul_nonneg (by grind) s

theorem nonneg (c : Rat) (l : List Entry) (h : ∀ z ∈ l, 0 < z.1) :
    0 ≤ cost c l := by
  induction l with
  | nil => simp [cost]
  | cons z l ih =>
    have e := term_nonneg z.1 z.2 c (h z (by simp))
    have g := ih (fun y hy => h _ (List.mem_cons_of_mem _ hy))
    change 0 ≤ z.1*(z.2-c)*(z.2-c) + cost c l
    grind

theorem zero (c : Rat) (l : List Entry) (h : ∀ z ∈ l, 0 < z.1) (d : cost c l = 0) :
    ∀ z ∈ l, z.2 = c := by
  induction l with
  | nil => simp
  | cons z l ih =>
    have w := h z (by simp)
    have e := term_nonneg z.1 z.2 c w
    have hl : ∀ a ∈ l, 0 < a.1 := fun y hy => h _ (List.mem_cons_of_mem _ hy)
    have g := nonneg c l hl
    change z.1*(z.2-c)*(z.2-c) + cost c l = 0 at d
    have f : z.1*(z.2-c)*(z.2-c) = 0 := by grind
    have eq : z.2 = c := by
      apply Classical.byContradiction
      intro ne
      have m : z.2-c ≠ 0 := by grind
      grind
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact eq
    · exact ih hl (by grind) x hx

theorem rigid (c : Rat) (l : List Entry) (h : ∀ z ∈ l, 0 < z.1)
    (initial : mass l = 1) (a : mean l = c) (b : second l = c*c) :
    ∀ z ∈ l, z.2 = c := by
  apply zero c l h
  rw [deviation, a,b,initial]
  grind
#print axioms rigid
end Mixture
