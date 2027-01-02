import ReversalTest
import Exchanges
import Cycles

/-! Exact formulas for marked relabelings. The bag components are in order
00,01,10,11. turn uses the repository's Z four-cycle by pullback.
This is a mathematical relabeling, without an implementation assumption. -/
namespace OrbitScores
noncomputable section
open Counts
open ObeliskV6.Bridges.DistinctionGroup (Name toG)

def bins (a b c d : ℝ) : Bag
  | (false,false) => a
  | (false,true) => b
  | (true,false) => c
  | (true,true) => d

def turn (p : Bag) : Bag := p ∘ Cycles.cycle Forcing.Z

theorem order (a b c d : ℝ) : turn (bins a b c d) = bins b c d a := by
  funext i
  rcases i with ⟨(_|_),(_|_)⟩ <;> rfl

def total (p : Bag) := p (false,false)+p (false,true)+p (true,false)+p (true,true)
def score (p u : Bag) : ℝ := 1 + 2*q (p-u)/(3*total p*total u)
def rate (p : Bag) := q p / (total p)^2

theorem quadratic (a b c d : ℝ) :
    q (bins a b c d) = (a+b+c+d)^2-(a^2+b^2+c^2+d^2) := by
  simp [q,Fintype.sum_prod_type,bins]
  ring

theorem cyclic_recovery (a b c d : ℝ) (ht : a+b+c+d ≠ 0) :
    let p := bins a b c d
    rate p = 3*(1+2*score p (turn p)+score p (turn (turn p)))/16 := by
  dsimp only
  rw [order, order]
  have h₁ : total (bins b c d a) = a+b+c+d := by simp [total,bins]; ring
  have h₂ : total (bins c d a b) = a+b+c+d := by simp [total,bins]; ring
  unfold score rate
  rw [h₁,h₂]
  change q _ / (a+b+c+d)^2 = _
  simp [q,Fintype.sum_prod_type,bins,total]
  field_simp
  ring

theorem one_fails :
    let p := bins 4 2 4 2
    let u := bins 5 3 1 3
    total p = total u ∧ score p (turn p) = score u (turn u) ∧ rate p ≠ rate u := by
  dsimp only
  rw [order,order]
  norm_num [total,bins,score,rate,q,Fintype.sum_prod_type]

def byName (l r : Bool) (p : Bag) (x : Name) :=
  p (toG (Otherness.Exchanges.named l r x))

theorem fixed (a b : ℝ) (l r : Bool) (x : Name) :
    byName l r (bins a b b a) x = bins a b b a (toG x) := by
  cases l <;> cases r <;> cases x <;> rfl

theorem fixed_rates :
    total (bins 5 1 1 5) = total (bins 3 3 3 3) ∧
    rate (bins 5 1 1 5) = 23/36 ∧ rate (bins 3 3 3 3) = 3/4 := by
  norm_num [total,bins,rate,q,Fintype.sum_prod_type]

theorem local_mixing (p u : Bag) (h : ℝ) (ht : total p = total u) :
    score p ((1-h) • p + h • u) = 1 + h^2 * (score p u - 1) := by
  have eq : total ((1-h) • p + h • u) = (1-h)*total p + h*total u := by
    simp [total]; ring
  have eq' : q (p - ((1-h) • p + h • u)) = h^2*q (p-u) := by
    simp [q,Fintype.sum_prod_type]; ring
  rw [show (1-h)*total p + h*total u = total u by rw [ht]; ring] at eq
  unfold score
  rw [eq,eq']
  ring

end
end OrbitScores
#print axioms OrbitScores.order
#print axioms OrbitScores.quadratic
#print axioms OrbitScores.cyclic_recovery
#print axioms OrbitScores.one_fails
#print axioms OrbitScores.fixed
#print axioms OrbitScores.fixed_rates
#print axioms OrbitScores.local_mixing
