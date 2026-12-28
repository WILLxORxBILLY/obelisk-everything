import Std

/-! Dropping either part of the IID hypothesis in SixLaw.
    Exact integer weights. Divide each table by its total for probabilities.
    Rows in SixLaw order: lr, r, l, empty, lrb, lrc, lrbc.
    After translation by lr, use code L + 2R + 4B + 8C. -/
namespace Mixed
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 4000000
abbrev Site := Fin 7
abbrev Law := Site → Site → Nat

def code (i : Site) := [0,1,2,3,4,8,12].getD i.val 0
def p (i : Site) := [1,3,3,3,6,6,6].getD i.val 0
def r (i : Site) := [1,6,6,6,3,3,3].getD i.val 0
def sum7 (f : Site → Nat) := ((List.finRange 7).map f).sum
def row (w : Law) (i : Site) := sum7 (w i)
def col (w : Law) (j : Site) := sum7 (fun i => w i j)
def total (w : Law) := sum7 (row w)
def gap (w : Law) (g : Fin 16) :=
  sum7 fun i => sum7 fun j => if code i ^^^ code j = g.val then w i j else 0

def independent (a b : Site → Nat) : Law := fun i j => a i * b j
def pr := independent p r
def rp := independent r p
def mix : Law := fun i j => pr i j + rp i j

theorem inputs :
    sum7 p = 28 ∧ sum7 r = 28 ∧ p 1 ≠ r 1 ∧
    (∀ i, p i > 0 ∧ r i > 0) ∧ (∀ i j, code i ^^^ code j < 16) := by decide

theorem distinct_marginals :
    total pr = 784 ∧ total rp = 784 ∧ (∀ i j, pr i j > 0) ∧
    (∀ i, row pr i = 28 * p i ∧ col pr i = 28 * r i) ∧ row pr 1 ≠ col pr 1 := by decide

theorem independent_gaps : ∀ g : Fin 16,
    gap pr g = (if g.val = 0 then 109 else 45) ∧ gap rp g = gap pr g := by decide

theorem exchangeable :
    total mix = 1568 ∧ (∀ i j, mix i j = mix j i ∧ mix i j > 0) ∧
    (∀ i, row mix i = col mix i ∧ row mix i = 28 * (p i + r i)) := by decide

theorem mixed_gaps : ∀ g : Fin 16,
    gap mix g = 2 * gap pr g ∧ gap mix g = if g.val = 0 then 218 else 90 := by decide

-- Independence of a normalized table requires equality at every cell.
-- At (r,r) the left side is strictly smaller than the right side.
theorem dependent : mix 1 1 * total mix < row mix 1 * col mix 1 := by decide

theorem conditional_uniform : ∀ g : Fin 16, g.val ≠ 0 →
    15 * gap pr g = total pr - gap pr 0 ∧
    15 * gap mix g = total mix - gap mix 0 := by decide

#print axioms inputs
#print axioms distinct_marginals
#print axioms independent_gaps
#print axioms exchangeable
#print axioms mixed_gaps
#print axioms dependent
#print axioms conditional_uniform
end Mixed
