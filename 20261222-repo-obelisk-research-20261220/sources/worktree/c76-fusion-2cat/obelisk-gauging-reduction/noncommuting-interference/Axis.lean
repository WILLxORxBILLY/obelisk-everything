namespace Active
def prodQ (g a : G) : G :=
  let x := g.val % 2
  let y := g.val / 2 % 2
  let u := a.val % 2
  let v := a.val / 2 % 2
  ⟨((x ^^^ u) + 2 * (y ^^^ v) + 4 * (g.val / 4 ^^^ a.val / 4 ^^^ x*u ^^^ y*v ^^^ y*u)) % 8,by omega⟩
def inverse (a : G) : G := if a.val % 4 = 0 then a else ⟨(a.val+4)%8,by omega⟩
theorem inverseFrame : ∀ b g a : G,
    prodQ (prodQ b (inverse g)) (prodQ g a) = prodQ b a ∧
    prodQ (prodQ b (inverse g)) a =
      prodQ (prodQ (prodQ b (inverse g)) (inverse b)) (prodQ b a) ∧
    (prodQ (prodQ b (inverse g)) (inverse b)).val % 4 = g.val % 4 := by decide +kernel
theorem conjugate : ∀ b g a : G,
    prodQ b (prodQ g a) = prodQ (prodQ (prodQ b g) (inverse b)) (prodQ b a) ∧
    (prodQ (prodQ b g) (inverse b)).val % 4 = g.val % 4 := by decide +kernel
def axisCoord (g a : G) :=
  let v := 2 * (a.val / 4) + (if g.val % 4 = 1 then a.val % 2 else a.val / 2 % 2)
  (if g.val < 4 then v else 3*v) % 4
theorem increment : ∀ g a : G, g.val % 2 = 1 →
    axisCoord g (prodQ g a) = (axisCoord g a + 1) % 4 := by decide +kernel
-- An untouched offset colour sees no update from a pulse supported on
-- the other colour. In its cyclic coordinate each oriented visit adds one.
inductive Walk (g : G) : ℤ → ℤ → ℤ → Prop
 | silent (s : ℤ) : Walk g s s 0
 | hit (s t k : ℤ) (step : (t-s-k)%4 = 0) : Walk g s t k
 | seq {r s t a b : ℤ} : Walk g r s a → Walk g s t b → Walk g r t (a+b)
theorem walkSum {g : G} {s t k : ℤ} (w : Walk g s t k) : (t-s-k)%4 = 0 := by
  induction w with
  | silent => omega
  | hit _ _ _ h => exact h
  | seq _ _ a b => omega
-- The sign is unchanged by exchanging either the interval or the offset colour.
theorem signFlip (d : ℤ) (h : d % 2 = 0) : (-d/2)%2 = (d/2)%2 := by omega
theorem sparseColour (a b : ℕ) (ea : a%2 = 0) (eb : b%2 = 0) (thin : a+b < 4) :
    a = 0 ∨ b = 0 := by omega
-- One pulse of width ≤ 2 after the global frame change. The other pulse
-- has signed imbalance d. The untouched colour measures d or -d.
theorem twoBlind {g : G} (d p : ℤ)
    (phase : p%2 = if g.val%2 = 1 then d/2%2 else 0)
    (closure : g.val%2 = 1 → Walk g 0 0 d ∨ Walk g 0 0 (-d)) :
    p%2 = 0 := by
  split at phase
  · rename_i hg
    rcases closure hg with h|h <;> have hw := walkSum h <;> omega
  · exact phase
-- Arbitrary-depth version for an axis with generator i or k.
-- d is the signed imbalance, n the cyclic exponent, x its parity.
theorem cyclicSum {ι : Type} [Fintype ι] (n d x : ι → ℤ)
    (parity : ∀ i, (n i - x i)%2 = 0) (even : ∀ i, d i % 2 = 0)
    (closed : (∑ i, n i * d i)%4 = 0) :
    (∑ i, x i * (d i / 2))%2 = 0 := by
  have eq (i : ι) : n i * d i =
      2 * (x i * (d i / 2)) + 4 * (((n i - x i)/2) * (d i/2)) := by
    have a : n i = x i + 2 * ((n i - x i)/2) := by have := parity i; omega
    have b : d i = 2 * (d i/2) := by have := even i; omega
    conv => lhs; rw [a,b]
    ring
  simp_rw [eq] at closed
  rw [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum] at closed
  omega
end Active
