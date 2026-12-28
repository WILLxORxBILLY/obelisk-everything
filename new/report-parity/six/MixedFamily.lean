import Mixed

/-! Parametric full-support examples with independent, unequal marginals.
    Integer weights are unnormalized. Each marginal is divided by
    z+3(a+b), and the joint table by its square. -/
namespace MixedFamily
open Mixed
set_option autoImplicit false
set_option maxHeartbeats 6000000

def weights (z a b : Nat) (i : Site) := if i.val = 0 then z else if i.val < 4 then a else b
def table (z a b : Nat) := independent (weights z a b) (weights z b a)
def axis (g : Fin 16) : Bool := [1,2,3,4,8,12].contains g.val

theorem seven (f : Site → Nat) : sum7 f =
  f 0 + (f 1 + (f 2 + (f 3 + (f 4 + (f 5 + (f 6 + 0)))))) := by rfl

theorem normalization (z a b : Nat) :
    sum7 (weights z a b) = z+3*(a+b) ∧ total (table z a b) = (z+3*(a+b))^2 := by
  simp +decide only [total,row,seven,table,independent,weights,ite_true,ite_false]
  constructor <;> grind

theorem cells (z a b : Nat) (g : Fin 16) :
    gap (table z a b) g = if g.val = 0 then z^2+6*a*b else
      if axis g then z*(a+b)+2*a*b else a^2+b^2 := by
  have exhaust : ∀ k : Fin 16, k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 ∨ k=5 ∨ k=6 ∨ k=7 ∨
      k=8 ∨ k=9 ∨ k=10 ∨ k=11 ∨ k=12 ∨ k=13 ∨ k=14 ∨ k=15 := by decide
  rcases exhaust g with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp +decide only [gap,seven,table,independent,ite_true,ite_false,weights,Nat.zero_add,Nat.add_zero] <;>
    grind

theorem flat_iff (z a b : Nat) :
    (∀ g : Fin 16, g.val ≠ 0 → gap (table z a b) g = a^2+b^2) ↔
      z*(a+b)+2*a*b = a^2+b^2 := by
  constructor
  · intro h
    have e := h 1 (by decide)
    rwa [cells,ite_eq_right (by decide), ite_eq_left (by decide)] at e
  · intro h g hg
    rw [cells,ite_eq_right hg,h,ite_self]

-- x=d=1 yields (z,a,b)=(1,3,6). Larger choices give infinitely many ratios.
theorem family (x d : Nat) (hx : 0 < x) (hd : 0 < d) :
    let z := d^2
    let a := x*(2*x+d)
    let b := (x+d)*(2*x+d)
    0 < z ∧ 0 < a ∧ a < b ∧
      ∀ g : Fin 16, g.val ≠ 0 → gap (table z a b) g = a^2+b^2 := by
  dsimp only
  have ht : 0 < 2*x+d := by omega
  refine ⟨Nat.pow_pos hd, Nat.mul_pos hx ht, Nat.mul_lt_mul_of_pos_right (by omega) ht, ?_⟩
  rw [flat_iff]
  grind

#print axioms normalization
#print axioms cells
#print axioms flat_iff
#print axioms family
end MixedFamily
