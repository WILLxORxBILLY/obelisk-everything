import ObeliskV6.Analysis.Record.Born
import Obelisk.Recovery
namespace Law
open Pooled FromOtherness
noncomputable section

def flag (p : ℝ) (l : 0 ≤ p) (u : p ≤ 1) : Ball :=
  ⟨0,0,2*p-1, |2*p-1|, abs_nonneg _, abs_le.mpr ⟨by linarith,by linarith⟩,by rw [sq_abs]; ring⟩
def yes := flag 1 (by norm_num) le_rfl
def no := flag 0 le_rfl (by norm_num)
theorem validZ : valid (1/2) 0 0 (1/2) := by
  intro a b d h
  constructor <;> nlinarith [sq_nonneg a,sq_nonneg b,sq_nonneg (d-1),sq_nonneg (d+1)]
theorem sharpFlag (p : ℝ) (l : 0 ≤ p) (u : p ≤ 1) :
    (p : ℂ) = (rho (flag p l u) * rho yes).trace ∧
    p = 2 - 3 * comparePair fair (flag p l u) yes := by
  have h := born _ _ _ _ validZ yes no (by norm_num [yes,flag]) (by norm_num [no,flag]) (flag p l u)
  have eq : (1/2:ℝ) + 0*(flag p l u).x + 0*(flag p l u).y + 1/2*(flag p l u).z = p := by
    simp [flag]; ring
  rw [eq] at h
  exact h

-- A channel coordinate has an even part u and two odd pieces, one
-- from each A-sector. Average the two orientations only at the end.
structure Row where
  u : ℂ
  v : ℂ
  w : ℂ
def sq (z : ℂ) : ℝ := z.re ^ 2 + z.im ^ 2
def innerR (a b : ℂ) : ℝ := a.re*b.re + a.im*b.im
def prob (t : Bool) (x : Row) : ℝ :=
  let a := x.v + (if t then -x.w else x.w)
  (sq (x.u+a) + sq (x.u-a))/2
def total (t : Bool) (xs : List Row) := (xs.map (prob t)).sum
def cross (xs : List Row) := (xs.map fun x => innerR x.v x.w).sum
theorem gap (xs : List Row) : total false xs - total true xs = 4 * cross xs := by
  induction xs with
  | nil => simp [total,cross]
  | cons x xs ih =>
    have g : prob false x - prob true x = 4 * innerR x.v x.w := by
      simp [prob,sq,innerR]
      ring
    simp only [total,cross,List.map_cons,List.sum_cons] at *
    linarith
theorem criterion (xs : List Row) :
    (∃ d : {y // ∃ t, total t xs = y} → Bool,
      ∀ t, d ⟨total t xs,t,rfl⟩ = t) ↔ cross xs ≠ 0 := by
  let p := fun t => total t xs
  change (∃ d : {y // ∃ t, p t = y} → Bool, ∀ t, d ⟨p t,t,rfl⟩ = id t) ↔ _
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have g := gap xs
  constructor
  · intro h z
    exact Bool.false_ne_true (h false true (by unfold p; linarith))
  · intro h a b e
    change total a xs = total b xs at e
    cases a <;> cases b
    · rfl
    · exact False.elim (h (by linarith))
    · exact False.elim (h (by linarith))
    · rfl
theorem aligned (xs : List Row) (h : ∀ x ∈ xs, x.v = 0 ∨ x.w = 0) :
    total false xs = total true xs := by
  have z : cross xs = 0 := by
    induction xs with
    | nil => rfl
    | cons x xs ih =>
      have r := ih (fun y hy => h y (by simp [hy]))
      change innerR x.v x.w + cross xs = 0
      rcases h x (by simp) with a|a <;> simp [a,r,innerR]
  linarith [gap xs]

-- Verify normalization and connect the success flag to the cached
-- trace rule. The ball is a readout of the probabilities.
def bell : Row := ⟨1/4,1/4,1/4⟩
theorem bell_values :
    total false [bell] = 5/16 ∧ total true [bell] = 1/16 ∧ cross [bell] = 1/16 := by
  norm_num [bell,prob,sq,total,cross,innerR,Complex.div_re,Complex.div_im]
theorem click (t : Bool) :
    ∃ (l : 0 ≤ total t [bell]) (u : total t [bell] ≤ 1),
    (total t [bell] : ℂ) = (rho (flag _ l u) * rho yes).trace := by
  have a : 0 ≤ total t [bell] ∧ total t [bell] ≤ 1 := by
    cases t
    · rw [bell_values.1]; norm_num
    · rw [bell_values.2.1]; norm_num
  exact ⟨a.1,a.2,(sharpFlag _ a.1 a.2).1⟩

-- Output of the twirled Choi experiment lives in the three mutually
-- orthogonal coordinates N, J, K. J and K each have weight 1/4.
-- The sign of K changes. Average over the ambient lift removes
-- coherence between N and either exchange coordinate.
structure Effect where
  n : ℝ
  j : ℝ
  k : ℝ
  jk : ℝ
  valid : ∀ a b c : ℝ, 0 ≤ n*a^2 + j*b^2 + k*c^2 + 2*jk*b*c ∧
    n*a^2 + j*b^2 + k*c^2 + 2*jk*b*c ≤ a^2 + b^2 + c^2
def chance (e : Effect) (t : Bool) :=
  e.n/2 + (e.j + e.k + 2*e.jk*(if t then -1 else 1))/4
theorem effect_gap (e : Effect) : chance e false - chance e true = e.jk := by
  simp [chance]; ring
theorem bound (e : Effect) : |chance e false - chance e true| ≤ 1/2 := by
  rw [effect_gap,abs_le]
  have a := e.valid 0 1 1
  have b := e.valid 0 1 (-1)
  constructor <;> linarith
def optimal : Effect where
  n := 0
  j := 1/2
  k := 1/2
  jk := 1/2
  valid a b c := by constructor <;> nlinarith [sq_nonneg (b+c),sq_nonneg (b-c),sq_nonneg a]
theorem attain : chance optimal false = 1/2 ∧ chance optimal true = 0 := by
  norm_num [chance,optimal]
def success (e : Effect) := (chance e false + (1-chance e true))/2
theorem best : success optimal = 3/4 ∧ ∀ e, success e ≤ 3/4 := by
  constructor
  · unfold success; rw [attain.1,attain.2]; norm_num
  · intro e
    unfold success
    linarith [(abs_le.mp (bound e)).2]

-- Restriction of an arbitrary complex effect to the three real
-- occupied directions. The two other real off-diagonal entries
-- can be arbitrary subject to the effect bounds.
def quadratic (n j k nj nk jk a b c : ℝ) :=
  n*a^2 + j*b^2 + k*c^2 + 2*nj*a*b + 2*nk*a*c + 2*jk*b*c
structure Full where
  n : ℝ
  j : ℝ
  k : ℝ
  nj : ℝ
  nk : ℝ
  jk : ℝ
  valid : ∀ a b c : ℝ, 0 ≤ quadratic n j k nj nk jk a b c ∧
    quadratic n j k nj nk jk a b c ≤ a^2 + b^2 + c^2
def compress (e : Full) : Effect where
  n := e.n
  j := e.j
  k := e.k
  jk := e.jk
  valid a b c := by
    have u := e.valid a b c
    have v := e.valid a (-b) (-c)
    unfold quadratic at u v
    constructor <;> linarith
def orient (e : Full) (a b c : ℝ) :=
  (quadratic e.n e.j e.k e.nj e.nk e.jk a b c +
   quadratic e.n e.j e.k e.nj e.nk e.jk a (-b) (-c))/2
theorem twirl (e : Full) (t : Bool) :
    orient e (Real.sqrt 2/2) (1/2) (if t then -1/2 else 1/2) = chance (compress e) t := by
  have h := Real.sq_sqrt (show (0:ℝ) ≤ 2 by norm_num)
  cases t <;> simp [orient,quadratic,chance,compress] <;> nlinarith [congrArg (fun z => e.n*z) h]
def extend (e : Effect) : Full where
  n := e.n
  j := e.j
  k := e.k
  nj := 0
  nk := 0
  jk := e.jk
  valid a b c := by simpa [quadratic] using e.valid a b c
theorem full_best : (∀ e : Full, success (compress e) ≤ 3/4) ∧
    success (compress (extend optimal)) = 3/4 :=
  ⟨fun e => best.2 (compress e),best.1⟩

-- One exact readout bit is enough. No finite sequence of the same
-- independent binary trials can guarantee a correct conclusion.
def misses (p : ℝ) (n : ℕ) := (1-p)^n
theorem overlap (n : ℕ) :
    0 < misses (total false [bell]) n ∧ 0 < misses (total true [bell]) n := by
  unfold misses
  rw [bell_values.1,bell_values.2.1]
  constructor <;> apply pow_pos <;> norm_num
-- A flat matched line with arbitrary relative phases. The neutral
-- inverse pair contributes twice the real part of one unit phase.
def centered (t : Bool) (r : ℝ) :=
  let x := if t then (0:ℝ) else 2
  (((r+x)/5)^2 + ((r-x)/5)^2)/2
theorem contrast (t : Bool) (r : ℝ) :
    centered t r = (r^2 + if t then 0 else 4)/25 := by
  cases t <;> simp [centered] <;> ring
theorem intervals (r : ℝ) (h : |r| ≤ 1) :
    0 ≤ centered true r ∧ centered true r ≤ 1/25 ∧
    4/25 ≤ centered false r ∧ centered false r ≤ 1/5 := by
  have q := abs_le.mp h
  rw [contrast,contrast]
  simp only [Bool.false_eq_true, ↓reduceIte]
  refine ⟨?_,?_,?_,?_⟩ <;> nlinarith [sq_nonneg r]
abbrev Worlds := Bool × {r : ℝ // |r| ≤ 1}
def readLine (x : Worlds) := centered x.1 x.2.val
theorem line_repair :
    ∃ d : {p // ∃ x, readLine x = p} → Bool, ∀ x, d ⟨readLine x,x,rfl⟩ = x.1 := by
  refine ⟨fun p => decide (p.val < 1/10),?_⟩
  rintro ⟨t,r,h⟩
  change decide (centered t r < 1/10) = t
  obtain ⟨_,a,b,_⟩ := intervals r h
  cases t
  · exact decide_eq_false (by linarith)
  · exact decide_eq_true (by linarith)
def uncentered (t : Bool) (r : ℝ) :=
  let x := if t then (0:ℝ) else 2
  (((1+r+x)/4)^2 + ((1+r-x)/4)^2)/2
theorem need_adjustment : uncentered false (-1) = uncentered true 1 := by
  norm_num [uncentered]
theorem phase_bound (a b : ℂ) (ha : sq a = 1) (hb : sq b = 1) :
    |innerR a b| ≤ 1 := by
  unfold sq at ha hb
  unfold innerR
  rw [abs_le]
  constructor
  · nlinarith [sq_nonneg (a.re+b.re),sq_nonneg (a.im+b.im)]
  · nlinarith [sq_nonneg (a.re-b.re),sq_nonneg (a.im-b.im)]
theorem flag_split (x y : ℝ) :
    ((4*x-y)/5)^2 + (2*(x+y)/5)^2 = (4*x^2+y^2)/5 := by ring
theorem linear_combination (x y : ℂ) :
    sq ((4*x-y)/5) + sq (2*(x+y)/5) = (4*sq x + sq y)/5 := by
  simp [sq]
  ring
end
end Law
#print axioms FromOtherness.born
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Law.validZ
#print axioms Law.sharpFlag
#print axioms Law.gap
#print axioms Law.criterion
#print axioms Law.aligned
#print axioms Law.bell_values
#print axioms Law.click
#print axioms Law.effect_gap
#print axioms Law.bound
#print axioms Law.attain
#print axioms Law.best
#print axioms Law.twirl
#print axioms Law.full_best
#print axioms Law.overlap
#print axioms Law.contrast
#print axioms Law.intervals
#print axioms Law.line_repair
#print axioms Law.need_adjustment
#print axioms Law.phase_bound
#print axioms Law.flag_split
#print axioms Law.linear_combination
