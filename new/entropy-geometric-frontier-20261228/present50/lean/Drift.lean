import Mathlib.Tactic

namespace FiftyMark
noncomputable section

-- Coordinates are natural log radii. Exposure counts log loss, not elapsed time.
-- Errors a,b in the two parents' cumulative losses augment the contact error d.
theorem aggregate (a b d E S : ℝ) (ha : |a| ≤ S) (hb : |b| ≤ S) (hd : |d| ≤ E) :
    |d-a-b| ≤ E+2*S := by
  rw [abs_le] at *
  constructor <;> linarith

-- The intact-storage experiment can be simulated in a summable tail.
theorem absorb (a b d E : ℝ) (ha : |a| ≤ E/4) (hb : |b| ≤ E/4) (hd : |d| ≤ E/2) :
    |d+a+b| ≤ E ∧ (d+a+b)-a-b=d := by
  rw [abs_le] at ha hb hd
  exact ⟨abs_le.mpr ⟨by linarith, by linarith⟩, by ring⟩

-- The first visit must overflow. C bounds exposure per attempt and F the aggregate error.
theorem firstOverflow (x y k A C F l d : ℝ) (hx : -A ≤ x) (hy : -A ≤ y)
    (hk : 2*A+F+6*C < k) (hl : l ≤ 3*C) (hd : |d| ≤ F) :
    0 < k+x+y-2*l+d := by
  rw [abs_le] at hd
  linarith

-- On a hypothetical sequence of retries, exposures at visits become arbitrarily large.
-- The natural number n is an index among visits to this pair.
theorem firstFit (w F : ℝ) (l d : ℕ → ℝ) (hd : ∀ i, |d i| ≤ F)
    (start : 0 < w-2*l 0+d 0) (progress : ∀ u : ℝ, ∃ i, u ≤ l i) :
    ∃ n, 0 < w-2*l n+d n ∧ w-2*l (n+1)+d (n+1) ≤ 0 := by
  classical
  have h : ∃ i, w-2*l i+d i ≤ 0 := by
    obtain ⟨i,hi⟩ := progress ((w+F)/2)
    exact ⟨i, by linarith [(abs_le.mp (hd i)).2]⟩
  have ok := Nat.find_spec h
  cases he : Nat.find h with
  | zero => rw [he] at ok; linarith
  | succ n =>
    rw [he] at ok
    have hn : n < Nat.find h := by omega
    exact ⟨n,lt_of_not_ge (Nat.find_min h hn),ok⟩

-- G is the exposure between successive probes of this pair, bounded above.
theorem bracket (w F G p l b d : ℝ) (prev : 0 < w-2*p+b)
    (hit : w-2*l+d ≤ 0) (gap : l-p ≤ G) (hb : |b| ≤ F) (hd : |d| ≤ F) :
    (w-F)/2 ≤ l ∧ l < (w+F)/2+G := by
  rw [abs_le] at hb hd
  constructor <;> linarith

-- Once hit, a child waits to common exposure L, incurring deviation z.
theorem center (w F G l L d S z : ℝ)
    (lo : (w-F)/2 ≤ l) (hi : l < (w+F)/2+G) (hd : |d| ≤ F)
    (hz : |z| ≤ S) (hg : 0 ≤ G) :
    |(w-2*l+d-(L-l+z))-(w/2-L)| ≤ 3*F/2+G+S := by
  rw [abs_le] at hd hz ⊢
  constructor <;> linarith

abbrev Tri := Fin 3 → ℝ

-- Output i is made from the two other parents. Reindex after each round.
def raw (k : ℝ) (x : Tri) (i : Fin 3) : ℝ := k+x 0+x 1+x 2-x i
def bank (A : ℝ) (x : Tri) : Prop := ∀ i, -A ≤ x i ∧ x i ≤ 0

theorem span (k A : ℝ) (x : Tri) (hx : bank A x) (i j : Fin 3) :
    raw k x j - raw k x i ≤ A ∧ raw k x j ≤ k := by
  unfold raw
  constructor
  · linarith [(hx i).2,(hx j).1]
  · fin_cases j <;> simp <;> linarith [(hx 0).2,(hx 1).2,(hx 2).2]

-- A pass is the actual first-success transcript for a triple.
-- p,l are common exposures at prior refusal and current hit, b,d the aggregate errors.
-- A zero lower bound on each physical wait is essential for the upper wall.
structure Pass (k F C S L : ℝ) (x y : Tri) where
  p : Tri
  l : Tri
  b : Tri
  d : Tri
  z : Tri
  prev : ∀ i, 0 < raw k x i-2*p i+b i
  hit : ∀ i, raw k x i-2*l i+d i ≤ 0
  gap : ∀ i, l i-p i ≤ 3*C
  bp : ∀ i, |b i| ≤ F
  bd : ∀ i, |d i| ≤ F
  last : ∃ j, l j = L
  waitLoss : ∀ i, 0 ≤ L-l i+z i
  bz : ∀ i, |z i| ≤ S
  out : ∀ i, y i = raw k x i-2*l i+d i-(L-l i+z i)

theorem triangleStep (k F C S A L : ℝ) (x y : Tri) (hx : bank A x)
    (p : Pass k F C S L x y) (budget : 4*F+12*C+2*S ≤ A) :
    bank A y ∧ L < (k+F)/2+3*C := by
  have bound (i : Fin 3) := bracket (raw k x i) F (3*C) (p.p i) (p.l i)
    (p.b i) (p.d i) (p.prev i) (p.hit i) (p.gap i) (p.bp i) (p.bd i)
  obtain ⟨j,hj⟩ := p.last
  have lastBound : L < (raw k x j+F)/2+3*C := by rw [← hj]; exact (bound j).2
  constructor
  · intro i
    rw [p.out i]
    constructor
    · linarith [(bound i).2,(abs_le.mp (p.bd i)).1,(abs_le.mp (p.bz i)).2,
                (span k A x hx i j).1]
    · linarith [p.hit i,p.waitLoss i]
  · linarith [(span k A x hx j j).2]

theorem triangleAll (F C S A : ℝ) (k L : ℕ → ℝ) (x : ℕ → Tri)
    (start : bank A (x 0)) (budget : 4*F+12*C+2*S ≤ A)
    (step : ∀ n, Pass (k n) F C S (L n) (x n) (x (n+1))) (n : ℕ) :
    bank A (x n) := by
  induction n with
  | zero => exact start
  | succ i ih => exact (triangleStep _ _ _ _ _ _ _ _ ih (step i) budget).1

theorem oldFloor (k F C S A L x l : ℝ) (hx : -A ≤ x)
    (hL : L < (k+F)/2+3*C) (use : l ≤ L+S)
    (budget : A+(k+F)/2+3*C+S ≤ 2) : -2 < x-l := by linarith

theorem exampleBudget (k : ℝ) (hk : 7/10 ≤ k ∧ k ≤ 14/10) :
    let A : ℝ := 1/5
    let C : ℝ := 1/1000
    let S : ℝ := 1/100
    let F : ℝ := 6/1000+2*S
    2*A+F+6*C < k ∧ 4*F+12*C+2*S ≤ A ∧ A+(k+F)/2+3*C+S ≤ 2 := by
  dsimp
  constructor
  · linarith
  constructor <;> linarith

end
end FiftyMark
#print axioms FiftyMark.aggregate
#print axioms FiftyMark.absorb
#print axioms FiftyMark.firstOverflow
#print axioms FiftyMark.firstFit
#print axioms FiftyMark.bracket
#print axioms FiftyMark.center
#print axioms FiftyMark.span
#print axioms FiftyMark.triangleStep
#print axioms FiftyMark.triangleAll
#print axioms FiftyMark.oldFloor
#print axioms FiftyMark.exampleBudget
