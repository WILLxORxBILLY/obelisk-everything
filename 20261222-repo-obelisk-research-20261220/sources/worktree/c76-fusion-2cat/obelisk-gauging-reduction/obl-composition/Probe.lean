import Obelisk.Recovery
import Obelisk.Readings.MixedWrites
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Algebra.Field.ZMod
import Generation
import Obelisk
import Mathlib.Tactic
import ForceDictionary
import StandardComplexity
import Std
-- /Users/will/Developer/obelisk-v8/lean/V8Core.lean

set_option autoImplicit false
set_option maxHeartbeats 1200000
namespace V8
variable {S A C U : Type}

def Reads (r : S → C) (p : S → U) :=
  ∃ d : {c // ∃ x, r x = c} → U, ∀ x, d ⟨r x,x,rfl⟩ = p x

theorem fibre (r : S → C) (p : S → U) :
    Reads r p ↔ ∀ x y, r x = r y → p x = p y :=
  Obelisk.recovery_iff_constant_on_fibres r p

def Stable (f : S → A → S) (r : S → C) :=
  ∀ x y, r x = r y → ∀ a, r (f x a) = r (f y a)
def Live (r : S → C) := ∃ x y, r x ≠ r y

theorem along {f : S → A → S} {r : S → C} (h : Stable f r)
    (w : List A) (x y : S) (e : r x = r y) :
    r (w.foldl f x) = r (w.foldl f y) := by
  induction w generalizing x y with
  | nil => exact e
  | cons a w ih => exact ih _ _ (h x y e a)

/-- A checkable certificate of a least nontrivial state partition. -/
structure Certificate (f : S → A → S) (p : S → U) : Prop where
  stable : Stable f p
  live : Live p
  connected : ∀ x y, ∃ w : List A, w.foldl f x = y
  separate : ∀ x y, p x ≠ p y → ∃ w : List A, ∀ a,
    f (w.foldl f x) a = w.foldl f x ∨ f (w.foldl f y) a = w.foldl f y

theorem compulsory {f : S → A → S} {p : S → U} (cert : Certificate f p)
    {r : S → C} (h : Stable f r) (live : Live r) : Reads r p := by
  apply (fibre _ _).mpr
  intro x y e
  by_contra diff
  obtain ⟨w,dis⟩ := cert.separate x y diff
  let u := w.foldl f x
  let v := w.foldl f y
  have eq : r u = r v := along h w x y e
  have fixed (a : A) : r (f u a) = r u := by
    rcases dis a with l|l
    · exact congrArg r l
    · exact (h u v eq a).trans ((congrArg r l).trans eq.symm)
  have all (z : S) : r z = r u := by
    obtain ⟨t,ht⟩ := cert.connected u z
    rw [← ht]
    clear ht
    induction t with
    | nil => rfl
    | cons a t ih => exact (along h t _ _ (fixed a)).trans ih
  obtain ⟨s,t,ne⟩ := live
  exact ne ((all s).trans (all t).symm)

abbrev Site := Bool × Bool
def send (x a : Site) := if x.1 = a.1 then x else a
theorem sample : Certificate send Prod.fst := by
  constructor
  · unfold Stable
    decide +kernel
  · exact ⟨(true,false),(false,false),by decide +kernel⟩
  · intro x y
    exact ⟨[(!y.1,false),y],by cases x; cases y; simp [send]; split_ifs <;> simp_all⟩
  · intro x y h
    refine ⟨[],?_⟩
    change ∀ a, send x a = x ∨ send y a = y
    exact (by decide +kernel : ∀ x y : Site, x.1 ≠ y.1 → ∀ a, send x a = x ∨ send y a = y) x y h

-- A sampled return forgets a sign. A coherent comparison can detect it.
def amp (b : Bool) : Int := if b then -64 else 64
def sampled (b : Bool) := (amp b)^2
def coherent (b : Bool) := (amp b + 64)^2
theorem wiring : ¬ Reads sampled id ∧ Reads coherent id := by
  rw [fibre, fibre]
  decide +kernel

theorem localFailure {X Y : Type} (K : X → Y) (Q : X → X) (Q' P : Y → Y)
    (n : X) (zero : Y) (locality : ∀ x, Q' (K x) = K (Q x))
    (killed : K (Q n) = zero) (sector : P (K n) = Q' (K n)) :
    P (K n) = zero := sector.trans ((locality n).trans killed)

/-- Retaining the complete failed branch permits backward recovery by additivity. -/
theorem backward {X Y : Type} [AddCommGroup X] [AddCommGroup Y]
    (p : X →+ X) (load run : X → Y) (undo : Y → Y) (failure : X →+ Y)
    (reverse : ∀ x, undo (run x) = load x) (proj : ∀ x, p (p x) = p x)
    (yes : ∀ a, p a = a → failure a = 0)
    (no : ∀ b, p b = 0 → failure b = run b) (x : X) :
    undo (failure x) = load (x - p x) ∧ p (x - p x) = 0 := by
  have z : p (x - p x) = 0 := by rw [map_sub, proj, sub_self]
  have e := no _ z
  rw [map_sub, yes _ (proj x), sub_zero] at e
  exact ⟨(congrArg undo e).trans (reverse _), z⟩

open Obelisk.Readings.MixedWrites.Persistent
theorem signed_order (u : H) :
    push (push u 1) 2 ≠ push (push u 2) 1 :=
  ((persistent u 1 2 3).2.2 (by decide +kernel) (by decide +kernel) (by decide +kernel)).1

theorem order_blind (u : H) :
    ¬ Reads (fun b : Bool => if b then (push (push u 1) 2).1 else (push (push u 2) 1).1)
      (fun b => if b then push (push u 1) 2 else push (push u 2) 1) := by
  intro h
  apply signed_order u
  exact (fibre _ _).mp h true false ((by decide +kernel :
    ∀ x : H, (push (push x 1) 2).1 = (push (push x 2) 1).1) u)

open Matrix
variable {m n : Type} [Fintype m] [Fintype n]
abbrev Bit := ZMod 2
theorem subadd (A B : Matrix m m Bit) : (A+B).rank ≤ A.rank + B.rank := by
  unfold Matrix.rank
  rw [Matrix.mulVecLin_add]
  exact (Submodule.finrank_mono (LinearMap.range_add_le A.mulVecLin B.mulVecLin)).trans
    ((Nat.le_add_right _ _).trans (Submodule.finrank_sup_add_finrank_inf_eq A.mulVecLin.range B.mulVecLin.range).le)

theorem gram (B X : Matrix m n Bit) (D : Matrix m m Bit) (N : Matrix n n Bit)
    (zero : N = 0) (lift : D = B * Xᵀ + X * Bᵀ + X * N * Xᵀ) :
    D.rank ≤ 2 * B.rank := by
  rw [lift, zero, Matrix.mul_zero, Matrix.zero_mul, add_zero, two_mul]
  exact (subadd _ _).trans (Nat.add_le_add (rank_mul_le_left _ _)
    ((rank_mul_le_right _ _).trans (rank_transpose B).le))

theorem shared (B C X : Matrix m n Bit) (D E : Matrix m m Bit)
    (h : D = B * Xᵀ + X * Bᵀ) (k : E = C * Xᵀ + X * Cᵀ) :
    (D+E).rank ≤ 2 * (B+C).rank := by
  apply gram _ X _ 0 rfl
  rw [h,k, Matrix.mul_zero, Matrix.zero_mul, add_zero, Matrix.transpose_add,
    Matrix.add_mul, Matrix.mul_add]
  ac_rfl

theorem impossible : ¬ ∃ X : Matrix (Fin 2) (Fin 2) Bit,
    (1 : Matrix (Fin 2) (Fin 2) Bit) = 0 * Xᵀ + X * (0 : Matrix (Fin 2) (Fin 2) Bit)ᵀ := by
  rintro ⟨X,h⟩
  have e := gram (0 : Matrix (Fin 2) (Fin 2) Bit) X 1 0 rfl (by simp at h)
  simp at e

theorem neededPorts {f : S → A → S} {p : S → U} (cert : Certificate f p)
    {r : S → C} (h : Stable f r) (live : Live r)
    {L : Type} (label : A → L)
    (update : ∀ s a b, label a = label b → r (f s a) = r (f s b))
    (separates : ∀ a b, a ≠ b → ∃ s, p (f s a) ≠ p (f s b)) :
    Function.Injective label := by
  intro a b eq
  by_contra ne
  obtain ⟨s,obs⟩ := separates a b ne
  exact obs ((fibre _ _).mp (compulsory cert h live) _ _ (update s a b eq))

theorem witness : Reads (id : Site → Site) Prod.fst ∧
    ¬ Reads sampled id ∧ Reads coherent id :=
  ⟨compulsory sample (fun _ _ e a => congrArg (fun s => send s a) e)
    ⟨(false,false),(true,true),by decide +kernel⟩, wiring⟩

#print axioms neededPorts
#print axioms witness
#print axioms subadd
#print axioms backward
#print axioms fibre
#print axioms compulsory
#print axioms sample
#print axioms wiring
#print axioms localFailure
#print axioms signed_order
#print axioms order_blind
#print axioms gram
#print axioms shared
#print axioms impossible
end V8

-- ../synthesis-map/Probe.lean

-- Verbatim proof body from bare-returns/Minimum.lean


set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

namespace Relief

abbrev Draw := Fin 64
abbrev Col := Fin 12

-- Exact contraction profiles, with closed-loop scalar absorbed into the coefficient.
def profiles : Array (Nat × Nat × Nat) := #[
  (1,1,0), (17,17,0), (51,51,0), (255,255,0),
  (146028888081,146028888081,0), (1103806595329,1103806595329,0),
  (2267742740481,2267742740481,0), (18764712120593,18764712120593,0),
  (35253091566081,35253091566081,0), (56294136361779,56294136361779,0),
  (225395588779263,1095216660735,224300372118528),
  (281470681808895,281470681808895,0)]

def row (t : Bool) (i : Draw) (j : Col) : Int :=
  let (a,b,c) := profiles[j.val]!
  if t then (b.testBit i.val).toInt - (c.testBit i.val).toInt
  else (a.testBit i.val).toInt

def exception (i : Draw) := (224300372118528 : Nat).testBit i.val

def census : Array (Array Nat) := #[
  #[0, 0, 0, 52, 172, 668, 1436, 2738, 3674, 3830, 2770, 1172, 252, 22],
  #[0, 0, 0, 2, 6, 39, 65, 105, 74, 20, 2, 0, 0, 0],
  #[0, 0, 26, 72, 386, 1025, 2893, 5511, 8700, 9944, 8305, 4730, 1498, 182],
  #[0, 2, 3, 17, 46, 185, 417, 929, 1378, 1558, 1161, 497, 116, 12],
  #[0, 0, 0, 0, 6, 14, 46, 44, 40, 16, 2, 0, 0, 0],
  #[0, 0, 2, 14, 232, 792, 2544, 5324, 9064, 11246, 10412, 6570, 2314, 322],
  #[0, 0, 15, 41, 138, 236, 390, 444, 488, 406, 283, 148, 42, 4],
  #[0, 0, 3, 6, 39, 75, 163, 216, 258, 158, 32, 0, 0, 0],
  #[0, 0, 15, 41, 138, 236, 390, 444, 488, 406, 283, 148, 42, 4],
  #[0, 11, 31, 242, 734, 2660, 6352, 13742, 22579, 30095, 29929, 21222, 9707, 2066],
  #[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 21, 84, 494, 1339, 2953, 4463, 4861, 3377, 1229, 172]]
def expansion : Array (Nat × Nat × Int) := #[
  (0, 10, 16384),
  (1, 3, -16384),
  (1, 3, -16384),
  (2, 3, 32768),
  (1, 9, -1024),
  (2, 2, 1024),
  (2, 2, 1024),
  (3, 3, -1024),
  (1, 9, -1024),
  (2, 2, 1024),
  (2, 2, 1024),
  (3, 3, -1024),
  (2, 9, 2048),
  (3, 9, -64),
  (3, 9, -64),
  (4, 11, 64)]
def weights (j : Col) : Int :=
  if j = 2 then 4096 else if j = 3 then -2048 else if j = 9 then -128
  else if j = 10 then 16384 else if j = 11 then 64 else 0

def calcNum (t : Bool) (i : Draw) : Int :=
  ((List.finRange 12).map fun j => row t i j * weights j).sum

def rawNum (t : Bool) (i : Draw) : Int :=
  let g := i.val / 8
  let hOdd := (i.val % 8).testBit 1
  if g = 0 then (if hOdd then 14400 else 18368)
  else if g = 4 then (if hOdd then 16448 else 16320)
  else if g = 1 ∨ g = 5 then (if hOdd then (if t then -16320 else 16448) else -64)
  else 0

theorem agreesWithReplay : ∀ (t : Bool) (i : Draw), calcNum t i = rawNum t i := by
  decide +kernel

def sumSq (t : Bool) : Int := ((List.finRange 64).map fun i => (rawNum t i)^2).sum

def click (t : Bool) : ℚ := (sumSq t : ℚ) / (8192 * 4^5)^2

theorem normalizedRates : click false = 49521/536870912 ∧
    click true = 49265/536870912 ∧ click false - click true = 1/2097152 := by
  decide +kernel

def seen (j : Col) (d : Fin 14) := 0 < (census[j.val]!)[d.val]!
theorem key : ∀ (j : Col) (d : Fin 14), 0 < (census[j.val]!)[d.val]! →
    (j = 10 → d.val = 0) ∧ (j = 11 → 4 ≤ d.val) := by decide +kernel

theorem signs : ∀ i j, row true i j =
    if exception i && (j == 10) then -row false i j else row false i j := by decide +kernel
theorem onlyTwo : ∀ i j, exception i = true → j ≠ 10 → j ≠ 11 →
    row false i j = 0 := by decide +kernel

-- Two resolutions of a single projector can change the overlay loop count by at most one.
abbrev Res (n : Nat) := Fin n → Bool
def near {n : Nat} (a b : Res n) : Prop := ∃ i, ∀ j, j ≠ i → a j = b j
theorem diameter {n : Nat} (d : Res n → Nat)
    (step : ∀ a b, near a b → d b ≤ d a + 1) (x y : Res n) : d y ≤ d x+n := by
  let path (k : Nat) : Res n := fun j => if j.val < k then y j else x j
  have aux : ∀ k, k ≤ n → d (path k) ≤ d x + k := by
    intro k
    induction k with
    | zero => intro _; simp [path]
    | succ k ih =>
      intro hk
      have h : near (path k) (path (k+1)) := by
        refine ⟨⟨k,hk⟩,?_⟩
        intro j hj
        have ne : j.val ≠ k := fun h => hj (Fin.ext h)
        unfold path
        split <;> split <;> first | rfl | omega
      exact (step _ _ h).trans (Nat.add_le_add_right (ih (by omega)) _)
  have last : path n = y := by funext j; simp [path,j.isLt]
  simpa only [last] using aux n le_rfl

structure Diagram (n : Nat) where
  col : Res n → Col
  dist : Res n → Fin 14
  coefficient : Res n → ℝ
  valid : ∀ a, seen (col a) (dist a)
  localChange : ∀ a b, near a b → (dist b).val ≤ (dist a).val+1

variable {n : Nat} (p : Diagram n)
def branch (t : Bool) (i : Draw) : ℝ :=
  ∑ a, p.coefficient a * (row t i (p.col a) : ℝ)

theorem belowFour (h : n < 4) (i : Draw) :
    (branch p false i)^2 = (branch p true i)^2 := by
  by_cases neg : ∃ a, p.col a = 10
  · obtain ⟨a,ha⟩ := neg
    have pos (b) : p.col b ≠ 11 := by
      intro hb
      have u := (key _ _ (p.valid a)).1 ha
      have v := (key _ _ (p.valid b)).2 hb
      have w := diameter (fun x => (p.dist x).val) p.localChange a b
      omega
    by_cases ex : exception i = true
    · have m : branch p true i = -branch p false i := by
        unfold branch
        rw [← Finset.sum_neg_distrib]
        apply Finset.sum_congr rfl
        intro b _
        by_cases e : p.col b = 10
        · simp [signs,ex,e]
        · simp [signs,onlyTwo i _ ex e (pos b)]
      rw [m,neg_sq]
    · simp [branch,signs,ex]
  · push Not at neg
    have m : branch p true i = branch p false i := by
      apply Finset.sum_congr rfl
      intro a _
      simp [signs,neg a]
    rw [m]

theorem lower (h : n < 4) :
    (∑ i, (branch p false i)^2) = ∑ i, (branch p true i)^2 :=
  Finset.sum_congr rfl fun i _ => belowFour p h i

def contribution (j : Col) (i : Fin 16) : Int :=
  let (_,k,w) := expansion[i.val]!
  if k = j.val then w else 0

theorem aggregate : ∀ j : Col,
    ((List.finRange 16).map (contribution j)).sum = weights j := by decide +kernel
theorem four : click false ≠ click true := by decide +kernel
end Relief
-- Axiom audit
#print axioms Relief.agreesWithReplay
#print axioms Relief.normalizedRates
#print axioms Relief.key
#print axioms Relief.signs
#print axioms Relief.onlyTwo
#print axioms Relief.diameter
#print axioms Relief.belowFour
#print axioms Relief.lower
#print axioms Relief.aggregate
#print axioms Relief.four

-- Verbatim proof body from bare-returns/Bounds.lean


set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000
namespace Limits

-- A common cap of norm at most one on the two orthogonal output sectors.
structure Cap (e o : ℝ) : Prop where
  split : ∃ α u v : ℝ, 0 ≤ α ∧ α ≤ 1 ∧ 0 ≤ u ∧ 0 ≤ v ∧ u+v ≤ 1 ∧
    e ≤ α*u ∧ o ≤ (1-α)*v

theorem capBound {e o : ℝ} (h : Cap e o) (_he : 0 ≤ e) (ho : 0 ≤ o) :
    0 ≤ 1-(e+o) ∧ 4*e*o ≤ (1-(e+o))^2 := by
  obtain ⟨a,u,v,ha,hb,hu,hv,hs,h1,h2⟩ := h.split
  have z : 0 ≤ (1-a)*u+a*v := by nlinarith
  have le : (1-a)*u+a*v ≤ 1-(e+o) := by linarith
  have m := mul_le_mul h1 h2 ho (mul_nonneg ha hu)
  have hi := pow_le_pow_left₀ z le 2
  exact ⟨le_trans z le, by nlinarith [sq_nonneg ((1-a)*u-a*v)]⟩

-- e is total even-sector click mass. r is the common residual odd mass.
structure Trial where
  e : ℝ
  r : ℝ
  c : ℝ
  d : ℝ
  pos : 0 ≤ r
  parity : (d-c)^2 ≤ 6*e
  plain : Cap e (r+12*c^2)
  twist : Cap e (r+4*c^2+8*d^2)

variable (s : Trial)
def odd (t : Bool) : ℝ :=
  if t then s.r+4*s.c^2+8*s.d^2 else s.r+12*s.c^2
def hit (t : Bool) := s.e+odd s t
def out (t b : Bool) := if b then hit s t else 1-hit s t

theorem epos : 0 ≤ s.e := by nlinarith [s.parity, sq_nonneg (s.d-s.c)]
theorem opos (t : Bool) : 0 ≤ odd s t := by
  cases t <;> simp [odd] <;> nlinarith [s.pos]
theorem cap (t : Bool) : 0 ≤ 1-hit s t ∧ 4*s.e*odd s t ≤ (1-hit s t)^2 := by
  apply capBound _ (epos s) (opos s t)
  cases t
  · exact s.plain
  · exact s.twist
theorem positive (t b : Bool) : 0 ≤ out s t b := by
  cases b
  · exact (cap s t).1
  · exact add_nonneg (epos s) (opos s t)

theorem ellipse (x c r : ℝ) (hr : 0 ≤ r) :
    let u := x^2/6+12*c^2
    let v := x^2/6+4*c^2+8*(x+c)^2
    (v+r)^2-50*(u+r)*(v+r)+17*(u+r)^2 ≤ 0 := by
  intro u v
  have hu : 0 ≤ u := by unfold u; positivity
  have hv : 0 ≤ v := by unfold v; positivity
  calc
    _ = -(8/9)*(x^2-72*x*c-72*c^2)^2 - 48*r*v - 16*r*u - 32*r^2 := by
      unfold u v; ring
    _ ≤ 0 := by nlinarith [mul_nonneg hr hu, mul_nonneg hr hv,
                  sq_nonneg (x^2-72*x*c-72*c^2)]

theorem clickCone : (hit s true)^2-50*hit s false*hit s true+17*(hit s false)^2 ≤ 0 := by
  have h := ellipse (s.d-s.c) s.c (s.r+s.e-(s.d-s.c)^2/6) (by linarith [s.parity,s.pos])
  simp only [hit,odd,ite_true,Bool.false_eq_true,ite_false]
  linarith

theorem clickRatio : hit s true ≤ 50*hit s false ∧ hit s false ≤ 3*hit s true := by
  have h : 0 ≤ hit s true := positive s true true
  constructor
  · by_contra! a
    have ht : 0 < hit s true := by
      have : 0 ≤ hit s false := positive s false true
      linarith
    nlinarith [clickCone s,mul_pos ht (sub_pos.mpr a)]
  · simp [hit,odd]; nlinarith [s.pos,epos s]

theorem gap : (hit s true-hit s false)^2 ≤ 144*s.e*odd s true := by
  have h : 8*(s.d+s.c)^2 ≤ 3*odd s true := by
    simp [odd]; nlinarith [s.pos, sq_nonneg (2*s.d-s.c)]
  calc
    _ = 8*(s.d-s.c)^2*(8*(s.d+s.c)^2) := by simp [hit,odd]; ring
    _ ≤ 8*(6*s.e)*(3*odd s true) := by
      exact mul_le_mul (by linarith [s.parity]) h (by positivity) (by have := epos s; positivity)
    _ = _ := by ring

theorem missRatio (t : Bool) : 1-hit s (!t) ≤ 7*(1-hit s t) := by
  by_cases h : hit s (!t) ≤ hit s t
  · have g : (hit s t-hit s (!t))^2 ≤ 144*s.e*odd s t := by
      cases t
      · have k : odd s true ≤ odd s false := by simpa [hit] using h
        simp only [Bool.not_false]
        rw [← neg_sub (hit s true),neg_sq]
        exact le_trans (gap s) (mul_le_mul_of_nonneg_left k (by have := epos s; positivity))
      · exact gap s
    nlinarith [(cap s t).1,(cap s t).2]
  · linarith [(cap s t).1]

theorem ratio (t b : Bool) : out s (!t) b ≤ (if b then 50 else 7)*out s t b := by
  cases b
  · exact missRatio s t
  · cases t
    · exact (clickRatio s).1
    · change hit s false ≤ 50*hit s true
      have : 0 ≤ hit s true := positive s true true
      linarith [(clickRatio s).2]
abbrev Draw := Fin 64
abbrev Col := Fin 12

-- Exact contraction profiles, with closed-loop scalar absorbed into the coefficient.
def profiles : Array (Nat × Nat × Nat) := #[
  (1,1,0), (17,17,0), (51,51,0), (255,255,0),
  (146028888081,146028888081,0), (1103806595329,1103806595329,0),
  (2267742740481,2267742740481,0), (18764712120593,18764712120593,0),
  (35253091566081,35253091566081,0), (56294136361779,56294136361779,0),
  (225395588779263,1095216660735,224300372118528),
  (281470681808895,281470681808895,0)]

def row (t : Bool) (i : Draw) (j : Col) : Int :=
  let (a,b,c) := profiles[j.val]!
  if t then (b.testBit i.val).toInt - (c.testBit i.val).toInt
  else (a.testBit i.val).toInt

def exception (i : Draw) := (224300372118528 : Nat).testBit i.val

theorem untwistedRow : ∀ (i : Draw) (j : Col),
    row false i j = row true (if exception i then 34 else i) j := by decide +kernel

theorem twistedRow : ∀ (i : Draw) (j : Col), row true i j =
    if exception i then 2 * row false 8 j - 2 * row false 32 j + row false 34 j
    else row false i j := by decide +kernel

open scoped BigOperators

def amp (t : Bool) (i : Draw) (v : Col → ℝ) : ℝ := ∑ j : Col, (row t i j : ℝ) * v j

def E : Finset Draw := Finset.univ.filter fun i => !i.val.testBit 1
def O : Finset Draw := Finset.univ.filter fun i => i.val.testBit 1
def F : Finset Draw := {8,40,32}
def C : Finset Draw := {34,35,38,39}
def D : Finset Draw := {10,11,14,15,42,43,46,47}

theorem partition : F ⊆ E ∧ C ⊆ O ∧ D ⊆ O \ C ∧ C.card = 4 ∧ D.card = 8 ∧
    E ∪ O = Finset.univ ∧ Disjoint E O := by decide +kernel

theorem classes : ∀ i : Draw, ∀ j : Col,
    (i ∈ E → row true i j = row false i j) ∧
    (i ∈ (O \ C) \ D → row true i j = row false i j) ∧
    (i ∈ C → ∀ t, row t i j = row false 34 j) ∧
    (i ∈ D → row false i j = row false 34 j ∧ row true i j = row true 10 j) ∧
    row false 40 j = row false 8 j := by decide +kernel

variable (v : Col → ℝ)
def mass (t : Bool) (K : Finset Draw) := ∑ i ∈ K, (amp t i v)^2

theorem sameMass (K : Finset Draw)
    (h : ∀ i ∈ K, ∀ j, row true i j = row false i j) :
    mass v true K = mass v false K := by
  apply Finset.sum_congr rfl
  intro i hi
  simp only [amp,h i hi]

theorem copies (t u : Bool) (K : Finset Draw) (k : Draw)
    (h : ∀ i ∈ K, ∀ j, row t i j = row u k j) :
    mass v t K = K.card * (amp u k v)^2 := by
  unfold mass
  rw [← nsmul_eq_mul, ← Finset.sum_const]
  apply Finset.sum_congr rfl
  intro i hi
  simp only [amp,h i hi]

theorem pieces (t : Bool) {J K : Finset Draw} (h : J ⊆ K) :
    mass v t K = mass v t (K \ J) + mass v t J :=
  (Finset.sum_sdiff h).symm

theorem control : (amp true 10 v-amp false 34 v)^2 ≤ 6*mass v false E := by
  have h : amp true 10 v = 2*amp false 8 v - 2*amp false 32 v + amp false 34 v := by
    unfold amp
    simp only [twistedRow 10,show exception 10 = true by decide +kernel, ite_true,
      Int.cast_add, Int.cast_sub, Int.cast_mul, Int.cast_ofNat, add_mul, sub_mul,
      Finset.sum_add_distrib, Finset.sum_sub_distrib, mul_assoc, ← Finset.mul_sum]
  have m : amp false 40 v = amp false 8 v := by
    have a : ∀ j, row false 40 j = row false 8 j := fun j => (classes 0 j).2.2.2.2
    simp only [amp,a]
  have n : 0 ≤ mass v false (E \ F) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have e : mass v false F = 2*(amp false 8 v)^2+(amp false 32 v)^2 := by
    unfold mass F
    rw [Finset.sum_insert (by decide +kernel),Finset.sum_insert (by decide +kernel),
      Finset.sum_singleton,m]
    ring
  rw [pieces v false partition.1,e,h]
  nlinarith [sq_nonneg (2*amp false 8 v+amp false 32 v)]

def residual := mass v false ((O \ C) \ D)
theorem splitOdd :
    mass v false O = residual v + 12*(amp false 34 v)^2 ∧
    mass v true O = residual v + 4*(amp false 34 v)^2 + 8*(amp true 10 v)^2 := by
  obtain ⟨_,hc,hd,nc,nd,_,_⟩ := partition
  have c (t : Bool) := copies v t false C 34 fun i hi j => (classes i j).2.2.1 hi t
  have d := copies v false false D 34 fun i hi j => ((classes i j).2.2.2.1 hi).1
  have d' := copies v true true D 10 fun i hi j => ((classes i j).2.2.2.1 hi).2
  have r := sameMass v ((O \ C) \ D) fun i hi j => (classes i j).2.1 hi
  unfold residual
  constructor
  · rw [pieces v false hc,pieces v false hd,c,d,nc,nd]; push_cast; ring
  · rw [pieces v true hc,pieces v true hd,c,d',r,nc,nd]; push_cast; ring

theorem packageTrial (h : ∀ t, Cap (mass v t E) (mass v t O)) :
    ∃ s : Trial, ∀ t, hit s t = mass v t Finset.univ := by
  have even := sameMass v E fun i hi j => (classes i j).1 hi
  have f := h false
  have g := h true
  rw [(splitOdd v).1] at f
  rw [even,(splitOdd v).2] at g
  refine ⟨⟨_,residual v,_,_,by unfold residual mass; exact Finset.sum_nonneg fun _ _ => sq_nonneg _,control v,f,g⟩,?_⟩
  intro t
  obtain ⟨_,_,_,_,_,un,dis⟩ := partition
  have p : mass v t Finset.univ = mass v t E + mass v t O := by
    unfold mass; rw [← un,Finset.sum_union dis]
  rw [p]
  cases t
  · rw [(splitOdd v).1]; rfl
  · rw [even,(splitOdd v).2]; rfl

-- Settings may depend on every previous bit. Along one path the settings are fixed.
abbrev Path := List (Trial × Bool)
def likelihood (t : Bool) : Path → ℝ
  | [] => 1
  | (a,b)::w => out a t b * likelihood t w
def cost : Path → ℝ
  | [] => 1
  | (_,b)::w => (if b then 50 else 7) * cost w

theorem nn (t : Bool) (w : Path) : 0 ≤ likelihood t w := by
  induction w with
  | nil => exact zero_le_one
  | cons a w ih => exact mul_nonneg (positive a.1 t a.2) ih

theorem pathRatio (t : Bool) (w : Path) :
    likelihood (!t) w ≤ cost w * likelihood t w := by
  induction w with
  | nil => simp [cost,likelihood]
  | cons a w ih =>
    obtain ⟨s,b⟩ := a
    simp only [likelihood,cost]
    have k := mul_le_mul (ratio s t b) ih (nn (!t) w)
      (le_trans (positive s (!t) b) (ratio s t b))
    exact k.trans_eq (by ring)

theorem shared (t : Bool) (w : Path) (h : 0 < likelihood t w) : 0 < likelihood (!t) w := by
  by_contra! k
  have z := le_antisymm k (nn (!t) w)
  have p := pathRatio (!t) w
  rw [Bool.not_not,z,mul_zero] at p
  exact (not_lt.mpr p) h

theorem noStop (answer : Path → Option Bool)
    (safe : ∀ w t r, 0 < likelihood t w → answer w = some r → r=t)
    (w : Path) (t r : Bool) (h : 0 < likelihood t w) : answer w ≠ some r := by
  intro a
  have x := (safe w t r h a).symm.trans (safe w (!t) r (shared t w h) a)
  cases t <;> contradiction

abbrev Live := {p : Bool × Path // 0 < likelihood p.1 p.2}
def record (p : Live) := p.val.2
def target (p : Live) := p.val.1
theorem cannotDecode (w : Path) (h : 0 < likelihood false w) :
    ¬ ∃ f : {y // ∃ p, record p = y} → Bool, ∀ p, f ⟨record p,p,rfl⟩ = target p := by
  intro decode
  have k := (Obelisk.recovery_iff_constant_on_fibres record target).mp decode
  exact Bool.false_ne_true (k ⟨(false,w),h⟩ ⟨(true,w),shared false w h⟩ rfl)

end Limits
-- Axiom audit
#print axioms Limits.capBound
#print axioms Limits.epos
#print axioms Limits.opos
#print axioms Limits.cap
#print axioms Limits.positive
#print axioms Limits.ellipse
#print axioms Limits.clickCone
#print axioms Limits.clickRatio
#print axioms Limits.gap
#print axioms Limits.missRatio
#print axioms Limits.ratio
#print axioms Limits.untwistedRow
#print axioms Limits.twistedRow
#print axioms Limits.partition
#print axioms Limits.classes
#print axioms Limits.sameMass
#print axioms Limits.copies
#print axioms Limits.pieces
#print axioms Limits.control
#print axioms Limits.splitOdd
#print axioms Limits.packageTrial
#print axioms Limits.nn
#print axioms Limits.pathRatio
#print axioms Limits.shared
#print axioms Limits.noStop
#print axioms Limits.cannotDecode

-- Exact v8 fragments

namespace Integrated
def rate (m : Fin 16) (t : Bool) : ℚ :=
  if m = 15 then Relief.click t else
    (#[(3/32768 : ℚ), (369/4194304 : ℚ), (369/4194304 : ℚ), (3/32768 : ℚ), (1/16384 : ℚ), (995/16777216 : ℚ), (995/16777216 : ℚ), (65649/1073741824 : ℚ), (1/16384 : ℚ), (995/16777216 : ℚ), (995/16777216 : ℚ), (65649/1073741824 : ℚ), (3/32768 : ℚ), (369/4194304 : ℚ), (369/4194304 : ℚ)])[m.val]!
open Seam
set_option maxHeartbeats 9000000
variable {M : Type} (c : Script M) (s : State M) (r : Join.Rule) (sel : Selected r)

theorem maskFacts : (∀ m t, 0 < rate m t) ∧
    (∀ m, rate m false ≠ rate m true ↔ m = 15) ∧
    (∀ t, rate 0 t = 3/32768) := by decide +kernel

theorem scalar (t : Bool) : Relief.rawNum t 10 = 256 * V8.amp t + 64 := by
  cases t <;> decide +kernel

theorem rows (t : Bool) : Relief.sumSq t =
    8 * (256 * V8.amp t + 64)^2 + (Relief.sumSq false - 8 * (256 * V8.amp false + 64)^2) := by
  cases t <;> decide +kernel

theorem recoverBool {Y : Type} (f : Bool → Y) :
    Cups.Recover f ↔ f false ≠ f true := by
  unfold Cups.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h k => Bool.false_ne_true (h _ _ k)
  · intro h a b e
    cases a <;> cases b
    · rfl
    · exact (h e).elim
    · exact (h e.symm).elim
    · rfl

include sel in
theorem controllers :
    ¬ Uniform c s r Overlap.paired ∧ Uniform c s r Moving.click ∧
    (∀ m, Uniform c s r (rate m) ↔ m = 15) ∧
    (∀ n, n < 4 → ∀ p : Relief.Diagram n,
      ¬ Uniform c s r (fun t => ∑ i, (Relief.branch p t i)^2)) := by
  obtain ⟨a,_,b,_⟩ := Overlap.split c s r sel
  refine ⟨a,b,?_,?_⟩
  · intro m
    rw [uniform c s r sel, recoverBool, maskFacts.2.1]
  · intro n h p
    rw [uniform c s r sel, recoverBool]
    exact fun bad => bad (Relief.lower p h)

-- A finite supported path does not select even the first divergent bank view.
include sel in
theorem obstruct (w : Limits.Path) (hw : 0 < Limits.likelihood false w) :
    ¬ ∃ f : List (State M) → Limits.Path → ReuseBank.C,
      ∀ x : World, 0 < Limits.likelihood x.1 w →
        f (seen c s x) w = ReuseBank.view (Compact.embed (after x.1 r)) := by
  rintro ⟨f,h⟩
  apply noSimulation c s r sel
  refine ⟨fun z => f z w,fun x => h x ?_⟩
  cases x.1
  · exact hw
  · exact Limits.shared false w hw

-- A fixed unknown positive scale is common to readings from one apparatus.
abbrev Gain := {g : ℚ // 0 < g}
abbrev Lab := Bool × Gain
def observed (m : Fin 16) (x : Lab) := x.2.val * rate m x.1
def pair (a b : Fin 16) (x : Lab) := (observed a x, observed b x)
theorem oneFails (m : Fin 16) : ¬ V8.Reads (observed m) Prod.fst := by
  intro h
  have e := (V8.fibre _ _).mp h
  exact Bool.false_ne_true (e (false,⟨rate m true,maskFacts.1 m true⟩)
    (true,⟨rate m false,maskFacts.1 m false⟩) (mul_comm _ _))

theorem pairIff (a b : Fin 16) : V8.Reads (pair a b) Prod.fst ↔
    rate a false * rate b true ≠ rate a true * rate b false := by
  rw [V8.fibre]
  constructor
  · intro h he
    apply Bool.false_ne_true
    apply h (false,⟨rate a true,maskFacts.1 a true⟩) (true,⟨rate a false,maskFacts.1 a false⟩)
    exact Prod.ext (mul_comm _ _) he.symm
  · intro ne x y h
    have u : x.2.val * rate a x.1 = y.2.val * rate a y.1 := congrArg Prod.fst h
    have v : x.2.val * rate b x.1 = y.2.val * rate b y.1 := congrArg Prod.snd h
    have eq : rate a x.1 * rate b y.1 = rate a y.1 * rate b x.1 := by
      apply mul_left_cancel₀ (ne_of_gt x.2.property)
      calc
        _ = (x.2.val * rate a x.1) * rate b y.1 := by ring
        _ = rate a y.1 * (y.2.val * rate b y.1) := by rw [u]; ring
        _ = _ := by rw [← v]; ring
    cases x with | mk i g =>
      cases y with | mk j k =>
        cases i <;> cases j <;> first | rfl | exact (ne eq).elim | exact (ne eq.symm).elim

theorem classify (a b : Fin 16) : V8.Reads (pair a b) Prod.fst ↔
    (a = 15 ∧ b ≠ 15) ∨ (a ≠ 15 ∧ b = 15) := by
  rw [pairIff]
  have off (m : Fin 16) (h : m ≠ 15) : rate m false = rate m true :=
    by_contra fun e => h ((maskFacts.2.1 m).mp e)
  have d := Relief.four
  by_cases ha : a = 15 <;> by_cases hb : b = 15
  · simp [ha,hb,mul_comm]
  · rw [off b hb,ha]
    have z := ne_of_gt (maskFacts.1 b true)
    simp [hb,z,show rate 15 false ≠ rate 15 true from d]
  · rw [off a ha,hb]
    have z := ne_of_gt (maskFacts.1 a true)
    simp [ha,z,show rate 15 true ≠ rate 15 false from Ne.symm d]
  · simp [off a ha,off b hb,ha,hb]

-- Concrete gain-free compiler using a reference and the four-reflection reading.
def choose (z : ℚ × ℚ) := decide (z.2 * rate 0 false = z.1 * rate 15 true)
theorem calibration (x : Lab) : choose (pair 0 15 x) = x.1 := by
  rcases x with ⟨t,g⟩
  have p := ne_of_gt g.property
  have q := ne_of_gt (maskFacts.1 0 false)
  have d : rate 15 false ≠ rate 15 true := Relief.four
  cases t
  · apply decide_eq_false
    change g.val * rate 15 false * rate 0 false ≠ g.val * rate 0 false * rate 15 true
    intro h
    apply d
    apply mul_left_cancel₀ p
    apply mul_right_cancel₀ q
    linear_combination h
  · apply decide_eq_true
    change g.val * rate 15 true * rate 0 false = g.val * rate 0 true * rate 15 true
    rw [maskFacts.2.2 false,maskFacts.2.2 true]; ring

theorem runCalibrated (x : Lab) (site : Join.Site) (n : Nat) :
    let word := program (choose (pair 0 15 x)) r site n
    play (Compact.embed site) word = Compact.embed (Encounter.run (contact x.1 r) n site) ∧
    play (play (Compact.embed site) word) (undo word) = Compact.embed site := by
  rw [calibration]
  exact ⟨runProgram _ _ _ _,reverseWord _ _⟩

theorem actual : Uniform demo start (Join.policy true) (rate 15) :=
  ((controllers demo start _ lamp_selected).2.2.1 _).mpr rfl

open ObeliskV6.Bridges
open ObeliskV6.Bridges.QuaternionFourClass (tt)
open ObeliskV6.Bridges.CosetTransport
open Obelisk.Readings.ClosureMemory (prod)

-- A matched lower bound for the larger family of per-setting gain conventions.
def gainFor (t : Bool) (m : Fin 16) : Gain :=
  ⟨rate m (!t),maskFacts.1 m (!t)⟩
theorem privateScales : (fun m => observed m (false,gainFor false m)) =
    (fun m => observed m (true,gainFor true m)) := by
  funext m
  exact mul_comm _ _

-- Under the common-gain convention the recovered bit predicts the signed lift
-- and every decorated table. The two inputs share the same world parameter.
theorem endToEnd (x : Lab) (i : Fin 4) (l : Fin 3) (site : Join.Site) (n : Nat) :
    let t := choose (pair 0 15 x)
    let word := program t r site n
    Decorates (bulk x.1) tt i l (model x.1 l) ∧
    (∀ A, Decorates (bulk x.1) tt i l A → Table A (prod t)) ∧
    mulT x.1 2 2 = (if t then 4 else 0) ∧
    play (Compact.embed site) word = Compact.embed (Encounter.run (contact x.1 r) n site) ∧
    play (play (Compact.embed site) word) (undo word) = Compact.embed site := by
  rw [calibration]
  obtain ⟨base, tables⟩ := Seam.realized x.1 i l
  exact ⟨base,tables,(Seam.liftSquare x.1).2,runProgram _ _ _ _,reverseWord _ _⟩

-- Collision on actual terminal paths even with access to the classical transcript.
include sel in
theorem cannotStop
    (f : List (State M) → Limits.Path → Option ReuseBank.C)
    (safe : ∀ x : World, ∀ w y, 0 < Limits.likelihood x.1 w →
      f (seen c s x) w = some y → y = ReuseBank.view (Compact.embed (after x.1 r)))
    (x : World) (w : Limits.Path) (hw : 0 < Limits.likelihood x.1 w) :
    f (seen c s x) w = none := by
  have eq : seen c s x = seen c s (!x.1,!x.2) := by
    rcases x with ⟨t,l⟩
    cases t
    · simpa using (Seam.same c s (!l)).symm
    · exact Seam.same c s l
  cases h : f (seen c s x) w with
  | none => rfl
  | some y =>
    have a := safe x w y hw h
    rw [eq] at h
    have b := safe (!x.1,!x.2) w y (Limits.shared x.1 w hw) h
    have z := a.symm.trans b
    have d := (Seam.direct r sel).2.1
    rcases x with ⟨t,l⟩
    cases t
    · exact (d z).elim
    · exact (d z.symm).elim

-- Retain the 4I branch for a removed gate, so every denominator stays 4^4.
-- Expansion indices list bits most significant first, switch indices least first.
def active (m i : Fin 16) : Bool :=
  (List.range 4).all fun b => !(i.val.testBit (3-b)) || m.val.testBit b

def resolved (m : Fin 16) (j : Relief.Col) : Int :=
  ((List.finRange 16).map fun i =>
    if active m i then Relief.contribution j i else 0).sum

def raw (m : Fin 16) (t : Bool) (i : Relief.Draw) : Int :=
  ((List.finRange 12).map fun j => Relief.row t i j * resolved m j).sum

def exact (m : Fin 16) (t : Bool) : ℚ :=
  (↑(((List.finRange 64).map fun i => (raw m t i)^2).sum) : ℚ) / (8192 * 4^5)^2

set_option maxHeartbeats 50000000 in
theorem allMasks : ∀ m t, exact m t = rate m t := by decide +kernel

end Integrated
#print axioms V8.fibre
#print axioms V8.wiring
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Seam.uniform
#print axioms Overlap.split
#print axioms Integrated.maskFacts
#print axioms Integrated.scalar
#print axioms Integrated.rows
#print axioms Integrated.recoverBool
#print axioms Integrated.controllers
#print axioms Integrated.obstruct
#print axioms Integrated.oneFails
#print axioms Integrated.pairIff
#print axioms Integrated.classify
#print axioms Integrated.calibration
#print axioms Integrated.runCalibrated
#print axioms Integrated.actual
#print axioms Integrated.privateScales
#print axioms Integrated.endToEnd
#print axioms Integrated.cannotStop
#print axioms Integrated.allMasks

-- ../strip-intersection/Probe.lean
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

namespace Strips
-- Ring calculations on local tangles. No commutativity is assumed.
section Local
variable {A : Type} [Ring A]
def cross (e : A) := 1 - 4*e

theorem twice (e : A) (ee : e*e = 8*e) :
    cross e * cross e - 1 = 120*e := by
  unfold cross
  calc
    _ = 16*(e*e)-8*e := by noncomm_ring
    _ = _ := by rw [ee]; noncomm_ring

theorem braidDefect (e f : A) (ee : e*e = 8*e) (ff : f*f = 8*f)
    (ef : e*f*e = e) (fe : f*e*f = f) :
    cross e*cross f*cross e - cross f*cross e*cross f = 60*(e-f) := by
  unfold cross
  calc
    _ = -4*(e-f)+16*(e*e-f*f)-64*(e*f*e-f*e*f) := by noncomm_ring
    _ = _ := by rw [ee,ff,ef,fe]; noncomm_ring

theorem slideDefect (e f u v : A) (eu : e*u = 8*u) (fu : f*u = v) (ev : e*v = u) :
    cross e*(cross f*u) = -4*v - 15*u := by
  unfold cross
  simp only [sub_mul, one_mul, mul_assoc, fu, mul_sub, eu]
  have h : e*(4*v) = 4*u := by rw [← ev]; noncomm_ring
  rw [h]
  noncomm_ring

theorem distant (e f : A) (h : e*f = f*e) : cross e*cross f = cross f*cross e := by
  unfold cross
  calc
    _ = 1-4*(e+f)+16*(e*f) := by noncomm_ring
    _ = _ := by rw [h]; noncomm_ring

theorem localRules (h : (15:A) = 0) (e f u v : A)
    (ee : e*e = 8*e) (ff : f*f = 8*f) (ef : e*f*e = e) (fe : f*e*f = f)
    (eu : e*u = 8*u) (fu : f*u = v) (ev : e*v = u) :
    cross e*cross e = 1 ∧ cross e*cross f*cross e = cross f*cross e*cross f ∧
    cross e*(cross f*u) = -4*v ∧ cross e*u = -u := by
  have h30 : (30:A) = 0 := by rw [show (30:A) = 2*15 by norm_num,h,mul_zero]
  have h60 : (60:A) = 0 := by rw [show (60:A) = 4*15 by norm_num,h,mul_zero]
  have h120 : (120:A) = 0 := by rw [show (120:A) = 8*15 by norm_num,h,mul_zero]
  refine ⟨sub_eq_zero.mp ?_, sub_eq_zero.mp ?_, ?_, ?_⟩
  · rw [twice e ee,h120,zero_mul]
  · rw [braidDefect e f ee ff ef fe,h60,zero_mul]
  · rw [slideDefect e f u v eu fu ev,h,zero_mul,sub_zero]
  · unfold cross
    rw [sub_mul,one_mul,mul_assoc,eu]
    calc
      _ = -u - 30*u := by noncomm_ring
      _ = _ := by rw [h30,zero_mul,sub_zero]

theorem units : (4:ZMod 15)*4 = 1 ∧ (-4:ZMod 15)*(-4) = 1 ∧
    (8:ZMod 15)*2 = 1 := by decide +kernel
end Local
end Strips

namespace Repair
def amp (cs : List (Nat × Nat × Nat × Int)) (t : Bool) (i : Nat) : Int :=
  (cs.map fun (x,y,z,w) => w * (if t then (y.testBit i).toInt - (z.testBit i).toInt
     else (x.testBit i).toInt)).sum

def forward : List (Nat × Nat × Nat × Int) := [(40081181822374617099021967336663374689070242439363138860516168901269037707599555374943972238897031632417460497, 40081181822374617099021967336663374689070242439363138860516168901269037707599555374943972238897031632417460497, 0, 1), (467873717770909927225937361906576358238174036257157262963223761493412891528399479084949092282844727226662963, 467873717770909927225937361906576358238174036257157262963223761493412891528399479084949092282844727226662963, 0, 1), (31521244226479181998269340882408861073598956112800550109770033289869515669576056331294062807696987071840225545958195, 31521244226479181998269340882408861073598956112800550109770033289869515669576056331294062807696987071840225545958195, 0, -1), (155957905923636642408645787302192119412724678752385754321074587164470963842799826361649697427614909075554321, 155957905923636642408645787302192119412724678752385754321074587164470963842799826361649697427614909075554321, 0, -2), (31521203989339453700015599451795737108032147629833431994245418452626027236067384888938861502075050747193684052943377, 20973279232404436271222012805026907562589188697622155909613524095594113538900800127047800545199162604220539176493585, 10547924756935017428793586646768829545442958932211276084631894357031913697166584761891060956875888142973144876449792, 1)]
theorem forward_only : (∀ j : Fin 512, amp forward false j.val = 0) ∧
    amp forward true 19 ≠ 0 := by decide +kernel
#print axioms forward_only

def reverse : List (Nat × Nat × Nat × Int) := [(120243545467123851297065902009990124067210727318089416581548506703807113122798666124831916716691094897252381491, 120243545467123851297065902009990124067210727318089416581548506703807113122798666124831916716691094897252381491, 0, 1), (40081181822374617099021967336663374689070242439363138860516168901269037707599555374943972238897031632417460497, 40081181822374617099021967336663374689070242439363138860516168901269037707599555374943972238897031632417460497, 0, -1), (56294136361779, 56294136361779, 0, -1), (18764712120593, 18764712120593, 0, 2), (4345610440760506954909398999918083767803700784489097481003141478669208053956680326913724689, 4345610440760506954909398999918083767803700784489097481003141478669208053956680326913724689, 0, -1), (3689348814741910323, 3689348814741910323, 0, 2), (1229782938247303441, 1229782938247303441, 0, -4), (7880280995733428718604517472542373911629154589616807882214014640891879699261954887869202497757148530234969512162099, 427197407184182016455845923386447183835826707469592972418754324631315832348240282551824533369651, 7880280995733428718177320065358191895173308666230360698378187933422286726843200563237886665408908247683144978792448, -1), (2626760331911142906201505824180791303876384863205602627404671546963959899753984962623067499252382843411656504054033, 142399135728060672151948641128815727945275569156530990806251441543771944116080094183941511123217, 2626760331911142906059106688452730631724436222076786899459395977807428908947733521079295555136302749227714992930816, 1), (7880401239278895842455808020028722760992789436245626094504944483847406772728856181823109325861784286281229325775667, 7880401239278895842455808020028722760992789436245626094504944483847406772728856181823109325861784286281229325775667, 0, -1), (2626800413092965280818602673342907586997596478748542031501648161282468924242952060607703108620594762093743108591889, 2626800413092965280818602673342907586997596478748542031501648161282468924242952060607703108620594762093743108591889, 0, 1), (284798271456121344303897282257631455890551138313061981612502883087543888232158958584944774942993, 284798271456121344303897282257631455890551138313061981612502883087543888232158958584944774942993, 0, 2)]
theorem reverse_only : (∀ j : Fin 512, amp reverse true j.val = 0) ∧
    amp reverse false 81 ≠ 0 := by decide +kernel
#print axioms reverse_only

def square : List (Nat × Nat × Nat × Int) := [(31521123982933714874418050334922512224235321266171731897479103446913988596109155037340155979592351315793965732344627, 1708770073489744643542086601250289103966351713224841688736352784388609317956718325061385817174835, 31521123982933714872709280261432767580693234664921442793512751733689146907372802252951546661635632990732579915169792, -1), (7880280995733428718604517472542373911629154589616807882214014640891879699261954887869202497757148530234969512162099, 427197407184182016455845923386447183835826707469592972418754324631315832348240282551824533369651, 7880280995733428718177320065358191895173308666230360698378187933422286726843200563237886665408908247683144978792448, 1), (31521244226479181998269340882408861073598956112800550109770033289869515669576056331294062807696987071840225545958195, 31521244226479181998269340882408861073598956112800550109770033289869515669576056331294062807696987071840225545958195, 0, 1), (7880401239278895842455808020028722760992789436245626094504944483847406772728856181823109325861784286281229325775667, 7880401239278895842455808020028722760992789436245626094504944483847406772728856181823109325861784286281229325775667, 0, -1)]
theorem square_only : (∀ j : Fin 512, amp square false j.val = 0) ∧
    amp square true 80 ≠ 0 := by decide +kernel
#print axioms square_only
end Repair

namespace Strips
abbrev Row := Fin 512
def patterns : Array (Nat × Nat) :=
  #[(1,0),(2,0),(3,0),(4,0),(0,1),(0,3),(0,4),(1,1),(2,2),(4,4)]

theorem cover : ∀ i : Fin 10, ∀ u : Fin 5, u.val ≠ 0 →
    let (x,y) := patterns[i.val]!
    (u.val*x)%5 ≠ 0 ∨ (u.val*y)%5 ≠ 0 := by decide +kernel

-- The external sieve supplies either a common nonzero trit or the residue
-- pair at rows 1 and 65, up to a projective unit. Input amplitudes are
-- integers after removing nonzero common normalization.
structure Screen (a : Bool → Row → ℤ) : Prop where
  trit : (∃ j, a false j = a true j ∧ a false j % 3 ≠ 0) ∨
    ∃ i : Fin 10, ∃ u : Fin 5, u.val ≠ 0 ∧
      ∀ t, (a t 1 % 5).toNat = (u.val * (patterns[i.val]!).1)%5 ∧
        (a t 65 % 5).toNat = (u.val * (patterns[i.val]!).2)%5

theorem common {a : Bool → Row → ℤ} (h : Screen a) :
    ∃ j, ∀ t, a t j ≠ 0 := by
  rcases h.trit with ⟨j,e,x⟩ | ⟨i,u,hu,hh⟩
  · have v : a false j ≠ 0 := fun z => x (by rw [z]; rfl)
    exact ⟨j,fun t => by cases t; exact v; rw [← e]; exact v⟩
  · rcases cover i u hu with x|y
    · refine ⟨1,fun t z => x ?_⟩
      exact (hh t).1.symm.trans (by rw [z];rfl)
    · refine ⟨65,fun t z => y ?_⟩
      exact (hh t).2.symm.trans (by rw [z];rfl)

theorem outside {a : Bool → Row → ℤ} (h : Screen a) (t : Bool) :
    ¬ (∀ j, a t j = 0) := by
  obtain ⟨j,hj⟩ := common h
  exact fun v => hj t (v j)

-- The terminal effect can be pulled back through subunital instruments.
-- A first split into nonempty orthogonal sectors leaves a strict miss.
def Split (p : ℝ) : Prop := ∃ x y a : ℝ, 0 < x ∧ 0 < y ∧ x+y ≤ 1 ∧
    0 ≤ a ∧ a ≤ 1 ∧ p ≤ a*x+(1-a)*y

theorem splitStrict {p : ℝ} (h : Split p) : p < 1 := by
  obtain ⟨x,y,a,hx,hy,hl,ha,hb,hp⟩ := h
  have e : a*x+(1-a)*y ≤ max x y := by
    rcases le_total x y with m|m
    · rw [max_eq_right m]; nlinarith
    · rw [max_eq_left m]; nlinarith
  exact lt_of_le_of_lt (hp.trans e) (max_lt (by linarith) (by linarith))

-- An intact prefix either continues identically or has a first loss.
inductive Trace : (Bool → ℝ) → Prop where
  | close (p : ℝ) : Trace (fun _ => p)
  | reject (p : Bool → ℝ) (b : ℝ) (loss : b < 1) (sub : ∀ t, p t ≤ b) : Trace p
  | sectors (p : Bool → ℝ) (both : ∀ t, Split (p t)) : Trace p
  | pass {p : Bool → ℝ} (rest : Trace p) : Trace p

theorem missed {p : Bool → ℝ} (h : Trace p) (s t : Bool) :
    0 < 1-p s → 0 < 1-p t := by
  induction h with
  | close a => exact id
  | reject p b u h => intro _; linarith [h t]
  | sectors p e => intro _; linarith [splitStrict (e t)]
  | pass _ ih => exact ih

structure Trial where
  a : Bool → Row → ℤ
  sieve : Screen a
  p : Bool → ℝ
  trace : Trace p
  pool : ∀ t j, a t j ≠ 0 → 0 < p t
  bound : ∀ t, p t ≤ 1

def out (p : Trial) (t r : Bool) := if r then p.p t else 1-p.p t
theorem bit (p : Trial) (s t r : Bool) : 0 < out p s r → 0 < out p t r := by
  cases r
  · exact missed p.trace s t
  · obtain ⟨j,h⟩ := common p.sieve
    exact fun _ => p.pool t j (h t)

abbrev History := List (Trial × Bool)
def mass (t : Bool) : History → ℝ
  | [] => 1
  | (p,r)::h => out p t r * mass t h
theorem nn (p : Trial) (t r : Bool) : 0 ≤ out p t r := by
  cases r
  · exact sub_nonneg.mpr (p.bound t)
  · obtain ⟨j,h⟩ := common p.sieve
    exact (p.pool t j (h t)).le
theorem shared (s t : Bool) (w : History) : 0 < mass s w → 0 < mass t w := by
  induction w with
  | nil => exact id
  | cons a w h =>
    rcases a with ⟨p,r⟩
    simp only [mass]
    intro e
    have x := pos_of_mul_pos_right e (nn p s r)
    have y := pos_of_mul_pos_left e x.le
    exact mul_pos (bit p s t r y) (h x)
def read (w : {x : Bool × History // 0 < mass x.1 x.2}) := w.val.2
def goal (w : {x : Bool × History // 0 < mass x.1 x.2}) := w.val.1
theorem collision (w : History) (h : 0 < mass false w) :
    ¬ ∃ f : {y // ∃ x, read x = y} → Bool, ∀ x, f ⟨read x,x,rfl⟩ = goal x := by
  intro e
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres read goal).mp e
    ⟨(false,w),h⟩ ⟨(true,w),shared false true w h⟩ rfl)
theorem abstain (ans : History → Option Bool)
    (safe : ∀ w t r, 0 < mass t w → ans w = some r → r = t)
    (w : History) (u : Bool) (hw : 0 < mass u w) : ans w = none := by
  cases h : ans w with
  | none => rfl
  | some r => exact False.elim (Bool.false_ne_true
      ((safe w false r (shared u false w hw) h).symm.trans (safe w true r (shared u true w hw) h)))

def exampleTrial : Trial where
  a := fun _ j => if j.val &&& 146 = 0 then 1 else 0
  sieve := ⟨Or.inl ⟨0,rfl,by decide +kernel⟩⟩
  p := fun _ => 1
  trace := Trace.pass (Trace.pass (Trace.pass (Trace.close _)))
  pool := by intros;norm_num
  bound := by intros;norm_num

theorem nonempty : 0 < mass false [(exampleTrial,true)] := by
  norm_num [mass,out,exampleTrial]
end Strips
#print axioms Strips.twice
#print axioms Strips.braidDefect
#print axioms Strips.slideDefect
#print axioms Strips.distant
#print axioms Strips.localRules
#print axioms Strips.units
#print axioms Strips.cover
#print axioms Strips.common
#print axioms Strips.outside
#print axioms Strips.splitStrict
#print axioms Strips.missed
#print axioms Strips.bit
#print axioms Strips.nn
#print axioms Strips.shared
#print axioms Strips.collision
#print axioms Strips.abstain
#print axioms Strips.nonempty

-- Event.lean
set_option autoImplicit false
namespace Cert_Event
open ObeliskFundamental

def r_0_list : List Nat := [0, 1, 0, 1]
def r_0 (i : Fin 4) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 0, 1]
def q_0 (i : Fin 4) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨1, by decide +kernel⟩ : Fin 4)) (y := (⟨3, by decide +kernel⟩ : Fin 4)) rfl (by decide +kernel) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 0, 1, 1]
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 0, 1]
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨2, by decide +kernel⟩ : Fin 4)) (y := (⟨3, by decide +kernel⟩ : Fin 4)) rfl (by decide +kernel) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 1, 0, 1]
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 1, 0, 1]
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def bw_3_0_list : List Bool := [false, false, true, true]
def bw_3_0 (i : Fin 4) : Bool := bw_3_0_list.getD i.1 false
def bw_3_1_list : List Bool := [false, true, false, true]
def bw_3_1 (i : Fin 4) : Bool := bw_3_1_list.getD i.1 false
def ftgt_3_list : List Bool := [false, false, false, true]
def ftgt_3 (i : Fin 4) : Bool := ftgt_3_list.getD i.1 false
inductive Bank_3 : (Fin 4 → Bool) → Prop where
  | w0 : Bank_3 bw_3_0
  | w1 : Bank_3 bw_3_1
def cancelS_3 : List (Fin 4) := [(⟨0, by decide +kernel⟩ : Fin 4), (⟨1, by decide +kernel⟩ : Fin 4), (⟨2, by decide +kernel⟩ : Fin 4), (⟨3, by decide +kernel⟩ : Fin 4)]
theorem j_3_build0_refuted : ¬ InAffine Bank_3 ftgt_3 := by
  apply cancellation_refutes_free_build cancelS_3 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_4_0_list : List Bool := [false, false, true, true]
def w_4_0 (i : Fin 4) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, true, false, true]
def w_4_1 (i : Fin 4) : Bool := w_4_1_list.getD i.1 false
def w_4_2 (x : Fin 4) : Bool := (xor true (w_4_0 x)) && (xor true (w_4_1 x))
def tgt_4_0_list : List Bool := [false, false, false, true]
def tgt_4_0 (i : Fin 4) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 4) : Bool := (xor (xor (xor true (w_4_0 x)) (w_4_1 x)) (w_4_2 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

def tgt_4_1_list : List Bool := [false, true, false, false]
def tgt_4_1 (i : Fin 4) : Bool := tgt_4_1_list.getD i.1 false
def out_4_1 (x : Fin 4) : Bool := (xor (xor true (w_4_0 x)) (w_4_2 x))
theorem j_4_build_target_1 : out_4_1 = tgt_4_1 := checkBoolEq_sound rfl

#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_proved
#print axioms j_3_build0_refuted
#print axioms j_4_build_target_0
#print axioms j_4_build_target_1
end Cert_Event

-- Rate.lean
set_option autoImplicit false
namespace Cert_Rate
open ObeliskFundamental

def r_0_list : List Nat := [0, 1, 0, 1]
def r_0 (i : Fin 4) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 1, 1]
def q_0 (i : Fin 4) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide +kernel⟩ : Fin 4)) (y := (⟨2, by decide +kernel⟩ : Fin 4)) rfl (by decide +kernel) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [1, 1, 0, 0]
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 1, 1]
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 0, 1, 1]
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 1, 1]
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

#print axioms j_0_covers_refuted
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
end Cert_Rate

-- Fibre.lean
set_option autoImplicit false
namespace Cert_Fibre
open ObeliskFundamental

def r_0_list : List Nat := [0, 1, 2, 0, 2, 3]
def r_0 (i : Fin 6) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 0, 1, 1, 1]
def q_0 (i : Fin 6) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide +kernel⟩ : Fin 6)) (y := (⟨3, by decide +kernel⟩ : Fin 6)) rfl (by decide +kernel) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 1, 2, 0, 2, 3]
def r_1 (i : Fin 6) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 0, 0, 0, 1]
def q_1 (i : Fin 6) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 1, 2, 0, 2, 3]
def r_2 (i : Fin 6) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 1, 0, 0, 0, 0]
def q_2 (i : Fin 6) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def dreads_mat_3 : List (List Bool) := [[false, false], [false, true], [true, false], [false, false], [true, false], [true, true]]
def dreads_3 (x : Fin 6) (r : Fin 2) : Bool := (dreads_mat_3.getD x.1 []).getD r.1 false
def dtgt_3_list : List Bool := [false, false, false, true, true, true]
def dtgt_3 (i : Fin 6) : Bool := dtgt_3_list.getD i.1 false
theorem j_3_derive_refuted : (∀ r : Fin 2, dreads_3 ⟨0, by decide +kernel⟩ r = dreads_3 ⟨3, by decide +kernel⟩ r) ∧ dtgt_3 ⟨0, by decide +kernel⟩ ≠ dtgt_3 ⟨3, by decide +kernel⟩ := by decide +kernel

#print axioms j_0_covers_refuted
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
#print axioms j_3_derive_refuted
end Cert_Fibre

-- Update.lean
set_option autoImplicit false
namespace Cert_Update
open ObeliskFundamental

def og_gens_0 : List Nat := [65535, 65280, 61680, 52428, 43690]
def og_aff_0 (c : Nat) : Nat := (List.range 5).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_0.getD i 0) else acc) 0
def og_in_ext_0 (g t : Nat) : Bool := (List.range 32).any (fun c => let base := og_aff_0 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_0 : Bool := (List.range 32).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_0 a) &&& (og_aff_0 b); ([65416, 62194] : List Nat).all (fun t => og_in_ext_0 g t)))
theorem j_0_build1_refuted : og_one_gate_feasible_0 = false := by decide +kernel

#print axioms j_0_build1_refuted
end Cert_Update

-- Latch.lean
set_option autoImplicit false
namespace Cert_Latch
open ObeliskFundamental

def w_0_0_list : List Bool := [false, false, true, true]
def w_0_0 (i : Fin 4) : Bool := w_0_0_list.getD i.1 false
def w_0_1_list : List Bool := [false, true, false, true]
def w_0_1 (i : Fin 4) : Bool := w_0_1_list.getD i.1 false
def w_0_2 (x : Fin 4) : Bool := (xor true (w_0_0 x)) && (xor true (w_0_1 x))
def tgt_0_0_list : List Bool := [false, true, true, true]
def tgt_0_0 (i : Fin 4) : Bool := tgt_0_0_list.getD i.1 false
def out_0_0 (x : Fin 4) : Bool := (xor true (w_0_2 x))
theorem j_0_build_target_0 : out_0_0 = tgt_0_0 := checkBoolEq_sound rfl

#print axioms j_0_build_target_0
end Cert_Latch

-- ../../../witness-29078/Carry.lean
namespace Carry
abbrev State (Edge : Type) := Edge → Bool
def applyMask {E : Type} (s u : State E) : State E := fun e => s e ^^ u e
theorem difference {E : Type} (s t u : State E) :
    applyMask (applyMask s u) (applyMask t u) = applyMask s t := by
  funext e
  change ((s e ^^ u e) ^^ (t e ^^ u e)) = (s e ^^ t e)
  cases s e <;> cases t e <;> cases u e <;> decide +kernel
theorem twoLaps {E : Type} (s u : State E) :
    applyMask (applyMask s u) u = s := by
  funext e
  change ((s e ^^ u e) ^^ u e) = s e
  cases s e <;> cases u e <;> decide +kernel
abbrev Code := Bool × Bool × Bool
def next (c : Code) : Code :=
  let (x,y,z) := c
  let j := x && y
  (x ^^ y ^^ z ^^ j, true ^^ x ^^ z ^^ j, true ^^ y ^^ j)
def G : Code := (true,true,true)
def E : Code := (false,false,true)
def F : Code := (true,false,true)
def H : Code := (false,true,true)
def I : Code := (false,false,false)
theorem succession : next G = E ∧ next E = F ∧ next F = H ∧ next H = I ∧ next I = H := by decide +kernel
theorem erased (α : Type) (w : Code → α)
    (inj : ∀ x y, w (next x) = w (next y) → w x = w y) : w F = w I := by
  apply inj
  rfl
#print axioms difference
#print axioms twoLaps
#print axioms succession
#print axioms erased
end Carry

-- ../../../witness-29078/FinalTrace.lean
set_option autoImplicit false
namespace Cert_Survive
open ObeliskFundamental

def dreads_mat_0 : List (List Bool) := [[false, false], [false, true], [true, false], [true, true]]
def dreads_0 (x : Fin 4) (r : Fin 2) : Bool := (dreads_mat_0.getD x.1 []).getD r.1 false
def dtgt_0_list : List Bool := [false, true, false, false]
def dtgt_0 (i : Fin 4) : Bool := dtgt_0_list.getD i.1 false
def dform_0 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide +kernel⟩ : Fin 2)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide +kernel⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨1, by decide +kernel⟩ : Fin 2)))))
theorem j_0_derive_proved : ∀ x : Fin 4, dform_0.eval (dreads_0 x) = dtgt_0 x := by decide +kernel

def dreads_mat_1 : List (List Bool) := [[false], [false], [true], [true]]
def dreads_1 (x : Fin 4) (r : Fin 1) : Bool := (dreads_mat_1.getD x.1 []).getD r.1 false
def dtgt_1_list : List Bool := [false, true, false, false]
def dtgt_1 (i : Fin 4) : Bool := dtgt_1_list.getD i.1 false
theorem j_1_derive_refuted : (∀ r : Fin 1, dreads_1 ⟨0, by decide +kernel⟩ r = dreads_1 ⟨1, by decide +kernel⟩ r) ∧ dtgt_1 ⟨0, by decide +kernel⟩ ≠ dtgt_1 ⟨1, by decide +kernel⟩ := by decide +kernel

def dreads_mat_2 : List (List Bool) := [[false], [true], [false], [true]]
def dreads_2 (x : Fin 4) (r : Fin 1) : Bool := (dreads_mat_2.getD x.1 []).getD r.1 false
def dtgt_2_list : List Bool := [false, true, false, false]
def dtgt_2 (i : Fin 4) : Bool := dtgt_2_list.getD i.1 false
theorem j_2_derive_refuted : (∀ r : Fin 1, dreads_2 ⟨1, by decide +kernel⟩ r = dreads_2 ⟨3, by decide +kernel⟩ r) ∧ dtgt_2 ⟨1, by decide +kernel⟩ ≠ dtgt_2 ⟨3, by decide +kernel⟩ := by decide +kernel

def bw_3_0_list : List Bool := [false, false, true, true]
def bw_3_0 (i : Fin 4) : Bool := bw_3_0_list.getD i.1 false
def bw_3_1_list : List Bool := [false, true, false, true]
def bw_3_1 (i : Fin 4) : Bool := bw_3_1_list.getD i.1 false
def ftgt_3_list : List Bool := [false, true, false, false]
def ftgt_3 (i : Fin 4) : Bool := ftgt_3_list.getD i.1 false
inductive Bank_3 : (Fin 4 → Bool) → Prop where
  | w0 : Bank_3 bw_3_0
  | w1 : Bank_3 bw_3_1
def cancelS_3 : List (Fin 4) := [(⟨0, by decide +kernel⟩ : Fin 4), (⟨1, by decide +kernel⟩ : Fin 4), (⟨2, by decide +kernel⟩ : Fin 4), (⟨3, by decide +kernel⟩ : Fin 4)]
theorem j_3_build0_refuted : ¬ InAffine Bank_3 ftgt_3 := by
  apply cancellation_refutes_free_build cancelS_3 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_4_0_list : List Bool := [false, false, true, true]
def w_4_0 (i : Fin 4) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, true, false, true]
def w_4_1 (i : Fin 4) : Bool := w_4_1_list.getD i.1 false
def w_4_2 (x : Fin 4) : Bool := (xor true (w_4_0 x)) && (xor true (w_4_1 x))
def tgt_4_0_list : List Bool := [false, true, false, false]
def tgt_4_0 (i : Fin 4) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 4) : Bool := (xor (xor true (w_4_0 x)) (w_4_2 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

#print axioms j_0_derive_proved
#print axioms j_1_derive_refuted
#print axioms j_2_derive_refuted
#print axioms j_3_build0_refuted
#print axioms j_4_build_target_0
end Cert_Survive

-- Join.lean
set_option maxHeartbeats 8000000
namespace Boundary
open ObeliskUnified ObeliskFundamental
theorem same {X Y Z : Type} (r : X → Y) (q : X → Z) :
    (Covers r q ↔ V8.Reads r q) ∧ (V8.Reads r q ↔ Reads r q) :=
  ⟨(V8.fibre r q).symm, (V8.fibre r q).trans (fibre_iff r q).symm⟩

theorem commonSum : ∀ i : Fin 10, ∀ u : Fin 5, u.val ≠ 0 →
    let (x,y) := Strips.patterns[i.val]!
    (u.val*x%5 + u.val*y%5)%5 ≠ 0 := by decide +kernel

theorem checksum {a : Bool → Strips.Row → ℤ} (h : Strips.Screen a) :
    (∃ j, a false j = a true j ∧ a false j % 3 ≠ 0) ∨
    ∀ t, ((a t 1 % 5).toNat + (a t 65 % 5).toNat)%5 ≠ 0 := by
  rcases h.trit with ok|⟨i,u,hu,hh⟩
  · exact .inl ok
  right
  intro t
  rw [(hh t).1,(hh t).2]
  exact commonSum i u hu

def wins (s t : Bool) : Prop :=
  ∃ i : Fin 512, Repair.amp (if s then Repair.forward else Repair.reverse) t i.val ≠ 0

theorem wins_iff (s t : Bool) : wins s t ↔ s = t := by
  cases s <;> cases t
  · exact iff_of_true ⟨81,Repair.reverse_only.2⟩ rfl
  · exact iff_of_false (fun ⟨i,h⟩ => h (Repair.reverse_only.1 i)) (by decide +kernel)
  · exact iff_of_false (fun ⟨i,h⟩ => h (Repair.forward_only.1 i)) (by decide +kernel)
  · exact iff_of_true ⟨19,Repair.forward_only.2⟩ rfl

def button (i : Fin 6) := Cert_Fibre.dreads_3 i 0
def click (i : Fin 6) := Cert_Fibre.dreads_3 i 1
def world (i : Fin 6) := Cert_Fibre.dtgt_3 i
theorem legal (s b t : Bool) :
    (∃ i, button i = s ∧ click i = b ∧ world i = t) ↔ (b = true → wins s t) := by
  rw [wins_iff]
  cases s <;> cases b <;> cases t <;> decide +kernel

theorem joined :
    ¬ V8.Reads Cert_Fibre.r_0 Cert_Fibre.q_0 ∧
    V8.Reads Cert_Fibre.r_1 Cert_Fibre.q_1 ∧ V8.Reads Cert_Fibre.r_2 Cert_Fibre.q_2 :=
  ⟨fun h => Cert_Fibre.j_0_covers_refuted ((same _ _).1.mpr h),
   (same _ _).1.mp Cert_Fibre.j_1_covers_proved, (same _ _).1.mp Cert_Fibre.j_2_covers_proved⟩

theorem link : ∀ i : Fin 6,
    Cert_Fibre.r_0 i = 2*(button i).toNat + (click i).toNat ∧
    Cert_Fibre.q_0 i = (world i).toNat ∧
    Cert_Fibre.q_1 i = (button i && click i).toNat ∧
    Cert_Fibre.q_2 i = (xor (click i) (button i && click i)).toNat := by decide +kernel

theorem backend : ∀ i : Fin 4,
    Cert_Event.out_4_0 i = ObeliskDictionary.changeBit (Cert_Event.w_4_0 i) (Cert_Event.w_4_1 i) ∧
    Cert_Event.out_4_1 i = ObeliskDictionary.otherBit (Cert_Event.w_4_1 i) (Cert_Event.out_4_0 i) := by
  decide +kernel

-- The state records exclusions. A history refuting both worlds is inconsistent.
abbrev State := Bool × Bool
abbrev Symbol := Bool × Bool
def update (x : State) (a : Symbol) : State :=
  (x.1 || (a.1 && a.2), x.2 || (xor a.2 (a.1 && a.2)))
def ok (x : State) := !(x.1 && x.2)
def empty : State := (false,false)
def forbid (t : Bool) (x : State) := if t then x.2 else x.1

theorem semantic (t : Bool) (x : State) (w : List Symbol) :
    forbid t (w.foldl update x) = false ↔
      forbid t x = false ∧ ∀ a ∈ w, a.2 = true → wins a.1 t := by
  induction w generalizing x with
  | nil => simp
  | cons a w ih =>
    have step : forbid t (update x a) = false ↔
        forbid t x = false ∧ (a.2 = true → wins a.1 t) := by
      rw [wins_iff]
      clear ih
      revert t x a
      decide +kernel
    simp only [List.foldl_cons, ih,step,List.forall_mem_cons,and_assoc]

theorem separates : ∀ x y : State, ok x = ok y →
    (∀ a, ok (update x a) = ok (update y a)) → x = y := by decide +kernel

theorem future_exact {C : Type} (r : State → C) :
    Covers r (futureView update ok) ↔ Function.Injective r := by
  constructor
  · intro h x y e
    exact separates x y (congrFun (h x y e) []) (fun a => congrFun (h x y e) [a])
  · intro h x y e
    rw [h e]

theorem reachable : ∀ x : State, ∃ a b, update (update empty a) b = x := by decide +kernel

theorem stable_min {C : Type} (r : State → C) (stable : V8.Stable update r)
    (view : V8.Reads r ok) : Function.Injective r := by
  intro x y e
  have h := (V8.fibre _ _).mp view
  exact separates x y (h x y e) (fun a => h _ _ (stable x y e a))

theorem live_insufficient :
    V8.Stable update Prod.fst ∧ V8.Live (Prod.fst : State → Bool) ∧
    ¬ V8.Reads (Prod.fst : State → Bool) ok := by
  refine ⟨fun x y e a => congrArg (fun z => z || (a.1 && a.2)) e,
    ⟨(true,false),empty,by decide +kernel⟩,?_⟩
  intro h
  exact Ne.symm Bool.false_ne_true ((V8.fibre _ _).mp h (true,false) (true,true) rfl)

theorem irreversible {C : Type} (r : State → C) (h : Covers r (futureView update ok)) :
    ¬ (∀ a x y, r (update x a) = r (update y a) → r x = r y) := by
  intro rev
  exact Bool.false_ne_true (congrArg Prod.fst ((future_exact r).mp h
    (rev (true,true) empty (true,false) rfl)))

theorem bare (w : Strips.History) (h : 0 < Strips.mass false w) :
    ¬ Covers Strips.read Strips.goal :=
  fun k => Strips.collision w h ((same _ _).1.mp k)
end Boundary

namespace Boundary
open ObeliskUnified
def raw0 : List ℤ := [18368, 18368, 0, 0, 18368, 18368, 0, 0, 18368, 18368, 0, 0, 18368, 18368, 0, 0, 0, 0, 14400, 14400, 0, 0, 14400, 14400, 0, 0, 14400, 14400, 0, 0, 14400, 14400, 18368, 18368, 0, 0, 18368, 18368, 0, 0, 18368, 18368, 0, 0, 18368, 18368, 0, 0, 0, 0, 14400, 14400, 0, 0, 14400, 14400, 0, 0, 14400, 14400, 0, 0, 14400, 14400, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16320, 16320, 0, 0, 16320, 16320, 0, 0, 16320, 16320, 0, 0, 16320, 16320, 0, 0, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 16320, 16320, 0, 0, 16320, 16320, 0, 0, 16320, 16320, 0, 0, 16320, 16320, 0, 0, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def raw1 : List ℤ := [18368, 18368, 0, 0, 18368, 18368, 0, 0, 18368, 18368, 0, 0, 18368, 18368, 0, 0, 0, 0, 14400, 14400, 0, 0, 14400, 14400, 0, 0, 14400, 14400, 0, 0, 14400, 14400, 18368, 18368, 0, 0, 18368, 18368, 0, 0, 18368, 18368, 0, 0, 18368, 18368, 0, 0, 0, 0, 14400, 14400, 0, 0, 14400, 14400, 0, 0, 14400, 14400, 0, 0, 14400, 14400, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, 0, 0, -16320, -16320, 0, 0, -16320, -16320, 0, 0, -16320, -16320, 0, 0, -16320, -16320, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, 0, 0, -16320, -16320, 0, 0, -16320, -16320, 0, 0, -16320, -16320, 0, 0, -16320, -16320, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16320, 16320, 0, 0, 16320, 16320, 0, 0, 16320, 16320, 0, 0, 16320, 16320, 0, 0, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 16320, 16320, 0, 0, 16320, 16320, 0, 0, 16320, 16320, 0, 0, 16320, 16320, 0, 0, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, 0, 0, 16448, 16448, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, 0, 0, -16320, -16320, 0, 0, -16320, -16320, 0, 0, -16320, -16320, 0, 0, -16320, -16320, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, -64, -64, 0, 0, 0, 0, -16320, -16320, 0, 0, -16320, -16320, 0, 0, -16320, -16320, 0, 0, -16320, -16320, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def energy (r : List ℤ) := (r.map fun x => x*x).sum
theorem realRates :
    raw0.length = 512 ∧ raw1.length = 512 ∧
    energy raw0 * 536870912 = 49521 * 16777216^2 ∧
    energy raw1 * 536870912 = 49265 * 16777216^2 := by decide +kernel

theorem band : ∀ i : Fin 4, Cert_Rate.r_1 i =
    (decide (49393 * 16777216^2 <
      energy (if Cert_Rate.q_1 i = 0 then raw0 else raw1) * 536870912)).toNat := by
  decide +kernel

def p (t : Bool) : ℚ := if t then 49265/536870912 else 49521/536870912
def observation (x : Integrated.Lab) := x.2.val * p x.1
def reference (x : Integrated.Lab) := x.2.val * (3/32768 : ℚ)

theorem calibration :
    ¬ V8.Reads observation Prod.fst ∧ ¬ V8.Reads reference Prod.fst ∧
    V8.Reads (fun x => (observation x, reference x)) Prod.fst := by
  simp only [V8.fibre]
  refine ⟨fun h => Bool.false_ne_true (h (false,⟨p true,by norm_num [p]⟩)
    (true,⟨p false,by norm_num [p]⟩) (mul_comm _ _)),
    fun h => Bool.false_ne_true (h (false,⟨1,by norm_num⟩) (true,⟨1,by norm_num⟩) rfl), ?_⟩
  intro x y e
  have a : x.2.val = y.2.val := mul_right_cancel₀ (show (3/32768 : ℚ) ≠ 0 by norm_num)
    (show reference x = reference y from congrArg Prod.snd e)
  have b : x.2.val * p x.1 = y.2.val * p y.1 := congrArg Prod.fst e
  rw [← a] at b
  have c := mul_left_cancel₀ x.2.property.ne' b
  cases hx : x.1 <;> cases hy : y.1 <;> first | rfl | norm_num [hx,hy,p] at c

theorem erased (t b : Bool) : ∃ s : Bool, b = true → wins s t :=
  ⟨t,fun _ => (wins_iff t t).mpr rfl⟩
theorem erasedWord (t : Bool) (w : List Bool) :
    ∃ h : List Symbol, h.map Prod.snd = w ∧ forbid t (h.foldl update empty) = false := by
  refine ⟨w.map fun b => (t,b),by simp [Function.comp_def],(semantic _ _ _).mpr ⟨?_,?_⟩⟩
  · cases t <;> rfl
  · intro a ha _
    obtain ⟨b,_,rfl⟩ := List.mem_map.mp ha
    exact (wins_iff t t).mpr rfl
end Boundary

namespace Boundary
theorem not_compulsory : ¬ V8.Certificate update ok := by
  intro h
  exact live_insufficient.2.2 (V8.compulsory h live_insufficient.1 live_insufficient.2.1)
end Boundary

namespace Boundary
abbrev Input := State × Symbol
abbrev Wire := Input → Bool
def plus (f g : Wire) : Wire := fun x => xor (f x) (g x)
def gate (f g : Wire) : Wire := fun x => f x && g x
def u : Wire := fun x => x.1.1
def v : Wire := fun x => x.1.2
def s : Wire := fun x => x.2.1
def b : Wire := fun x => x.2.2
def left : Wire := fun x => (update x.1 x.2).1
def right : Wire := fun x => (update x.1 x.2).2
def lit (k : Fin 5) : Wire := ![u,v,s,b,fun _ => true] k
-- All affine readouts of the input wires and the two stored gate results.
inductive Span (g h : Wire) : Wire → Prop
  | var (k : Fin 5) : Span g h (lit k)
  | first : Span g h g
  | second : Span g h h
  | add {a b} : Span g h a → Span g h b → Span g h (plus a b)
def nilWire : Wire := fun _ => false
def parity (f : Wire) : List Input → Bool
  | [] => false
  | x::xs => xor (f x) (parity f xs)
def face (i : Bool) : List Input :=
  [false,true].flatMap fun z =>
   [false,true].flatMap fun a =>
    [false,true].map fun d => ((if i then (false,z) else (z,false)),(a,d))
def mark (f : Wire) : State := (parity f (face false), parity f (face true))
def addMark (x y : State) : State := (xor x.1 y.1,xor x.2 y.2)
theorem parAdd (f g : Wire) (l : List Input) :
    parity (plus f g) l = xor (parity f l) (parity g l) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [parity,ih,plus]
    exact (show ∀ i j k m : Bool, xor (xor i j) (xor k m) = xor (xor i k) (xor j m) by
      decide +kernel) _ _ _ _

theorem markAdd (f g : Wire) : mark (plus f g) = addMark (mark f) (mark g) := by
  simp only [mark,parAdd,addMark]

theorem lowProduct {f g : Wire} (hf : Span nilWire nilWire f) (hg : Span nilWire nilWire g) :
    mark (gate f g) = empty := by
  induction hf with
  | first | second => rfl
  | var i =>
    induction hg with
    | first | second =>
      rw [show gate (lit i) nilWire = nilWire by funext x; simp [gate,nilWire]]
      rfl
    | var j =>
      exact (show ∀ k l : Fin 5, mark (gate (lit k) (lit l)) = empty by decide +kernel) i j
    | @add a d _ _ ha hd =>
      rw [show gate (lit i) (plus a d) = plus (gate (lit i) a) (gate (lit i) d) by
            funext x
            exact (show ∀ p q r : Bool, (p && xor q r) = xor (p && q) (p && r) by
              decide +kernel) _ _ _,markAdd,ha,hd]
      rfl
  | @add a d _ _ ha hd =>
    rw [show gate (plus a d) g = plus (gate a g) (gate d g) by
          funext x
          exact (show ∀ p q r : Bool, (xor p q && r) = xor (p && r) (q && r) by
            decide +kernel) _ _ _,markAdd,ha,hd]
    rfl

theorem obstruction {g h f : Wire} (hg : mark g = empty) (hf : Span g h f) :
    mark f = empty ∨ mark f = mark h := by
  induction hf with
  | var k => exact .inl ((show ∀ i : Fin 5, mark (lit i) = empty by decide +kernel) k)
  | first => exact .inl hg
  | second => exact .inr rfl
  | add _ _ p q =>
    rw [markAdd]
    exact (show ∀ x y z : State, x = empty ∨ x = z → y = empty ∨ y = z →
      addMark x y = empty ∨ addMark x y = z by decide +kernel) _ _ _ p q

-- Even grant the second paid wire an arbitrary truth table.
theorem two_fail {a d : Wire} (ha : Span nilWire nilWire a) (hd : Span nilWire nilWire d)
    (h : Wire) : ¬ (Span (gate a d) h left ∧ Span (gate a d) h right) := by
  rintro ⟨el,er⟩
  have pl := obstruction (lowProduct ha hd) el
  have pr := obstruction (lowProduct ha hd) er
  exact (show ∀ z : State, mark left = empty ∨ mark left = z →
    mark right = empty ∨ mark right = z → False by decide +kernel) _ pl pr

theorem three_work :
    let j := gate s b
    let k := plus b j
    left = plus (plus u j) (gate u j) ∧ right = plus (plus v k) (gate v k) := by
  dsimp only
  constructor <;> funext x <;> revert x <;> decide +kernel
end Boundary

namespace Boundary
def inputAt (i : Fin 16) : Input := ((i.val.testBit 3,i.val.testBit 2),(i.val.testBit 1,i.val.testBit 0))
theorem update_link : ∀ i : Fin 16,
    left (inputAt i) = (65416 : Nat).testBit i.val ∧
    right (inputAt i) = (62194 : Nat).testBit i.val ∧
    ∀ j : Fin 4, lit (j.castSucc) (inputAt i) =
      (Cert_Update.og_gens_0.getD (j.val+1) 0).testBit i.val := by decide +kernel
end Boundary

namespace Boundary
def idx (x y : Bool) : Fin 4 :=
  if x then (if y then 3 else 2) else (if y then 1 else 0)
def compiled (x : State) (a : Symbol) : State :=
  let i := idx a.1 a.2
  (Cert_Latch.out_0_0 (idx x.1 (Cert_Event.out_4_0 i)),
   Cert_Latch.out_0_0 (idx x.2 (Cert_Event.out_4_1 i)))
theorem compile_eq : compiled = update := by
  funext x a
  revert x a
  decide +kernel

theorem compiled_history (x : State) (t : Bool) (w : List Symbol) :
    forbid t (w.foldl compiled x) = false ↔
      forbid t x = false ∧ ∀ a ∈ w, a.2 = true → wins a.1 t := by
  rw [compile_eq]
  exact semantic _ _ _

-- A row-wise identity at the particular rate setting, including the hidden third draw.
def copyRow (i : Fin 64) (n : ℤ) : List ℤ :=
  if i.val.testBit 1 then [0,0,n,n,0,0,n,n] else [n,n,0,0,n,n,0,0]
theorem refine64 : ∀ t : Bool, (if t then raw1 else raw0) =
    (List.finRange 64).flatMap (fun i => copyRow i (Relief.rawNum t i)) := by decide +kernel
theorem isometry : ∀ i : Fin 64, ∀ n : ℤ, energy (copyRow i n) = 4*(n*n) := by
  intro i n
  unfold copyRow
  split <;> simp [energy] <;> ring

theorem samePair (x : Integrated.Lab) :
    (reference x,observation x) = Integrated.pair 0 15 x := by
  apply Prod.ext
  · change x.2.val * (3/32768 : ℚ) = x.2.val * Integrated.rate 0 x.1
    rw [Integrated.maskFacts.2.2]
  · change x.2.val * p x.1 = x.2.val * Relief.click x.1
    cases x.1 <;> simp [p,Relief.normalizedRates.1,Relief.normalizedRates.2.1]

theorem recoveredSquare (x : Integrated.Lab) :
    let t := Integrated.choose (reference x,observation x)
    t = x.1 ∧ Seam.mulT x.1 2 2 = (if t then 4 else 0) := by
  rw [samePair,Integrated.calibration]
  exact ⟨rfl,(Seam.liftSquare _).2⟩

theorem recoveredProgram (x : Integrated.Lab) (r : Join.Rule) (site : Join.Site) (n : Nat) :
    let t := Integrated.choose (reference x,observation x)
    let word := Seam.program t r site n
    Seam.play (Compact.embed site) word =
      Compact.embed (Encounter.run (Seam.contact x.1 r) n site) ∧
    Seam.play (Seam.play (Compact.embed site) word) (Seam.undo word) = Compact.embed site := by
  rw [samePair]
  exact Integrated.runCalibrated r x site n
end Boundary

namespace Boundary
theorem sameTrace : Cert_Survive.out_4_0 = Cert_Event.out_4_1 ∧
    Cert_Survive.w_4_0 = Cert_Event.w_4_0 ∧ Cert_Survive.w_4_1 = Cert_Event.w_4_1 := by
  rw [Cert_Survive.j_4_build_target_0,Cert_Event.j_4_build_target_1]
  exact ⟨rfl,rfl,rfl⟩

theorem idem : ∀ x a, update (update x a) a = update x a := by decide +kernel

theorem mask_collapse {E : Type} (w : State → Carry.State E) (m : Symbol → Carry.State E)
    (h : ∀ x a, w (update x a) = Carry.applyMask (w x) (m a)) :
    ∀ x, w x = w empty := by
  have fixed (x : State) (a : Symbol) : w (update x a) = w x := by
    calc
      _ = w (update (update x a) a) := congrArg w (idem x a).symm
      _ = Carry.applyMask (Carry.applyMask (w x) (m a)) (m a) := by rw [h,h]
      _ = w x := Carry.twoLaps _ _
  intro x
  obtain ⟨a,b,rfl⟩ := reachable x
  rw [fixed,fixed]

-- Feedback suppresses an exclusion that is already recorded.
def remember (x : State) : Carry.State Bool := fun t => forbid t x
def feedback (x : State) (a : Symbol) : Carry.State Bool := fun t =>
  let d := if t then Cert_Survive.out_4_0 (idx a.1 a.2) else Cert_Event.out_4_0 (idx a.1 a.2)
  xor d (forbid t x && d)
theorem feedback_exact (x : State) (a : Symbol) :
    remember (compiled x a) = Carry.applyMask (remember x) (feedback x a) := by
  funext t
  revert x a t
  decide +kernel
end Boundary

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Boundary.same
#print axioms Boundary.commonSum
#print axioms Boundary.checksum
#print axioms Boundary.wins_iff
#print axioms Boundary.legal
#print axioms Boundary.joined
#print axioms Boundary.link
#print axioms Boundary.backend
#print axioms Boundary.semantic
#print axioms Boundary.separates
#print axioms Boundary.future_exact
#print axioms Boundary.reachable
#print axioms Boundary.stable_min
#print axioms Boundary.live_insufficient
#print axioms Boundary.irreversible
#print axioms Boundary.bare
#print axioms Boundary.realRates
#print axioms Boundary.band
#print axioms Boundary.calibration
#print axioms Boundary.erased
#print axioms Boundary.erasedWord
#print axioms Boundary.not_compulsory
#print axioms Boundary.parAdd
#print axioms Boundary.markAdd
#print axioms Boundary.lowProduct
#print axioms Boundary.obstruction
#print axioms Boundary.two_fail
#print axioms Boundary.three_work
#print axioms Boundary.update_link
#print axioms Boundary.compile_eq
#print axioms Boundary.compiled_history
#print axioms Boundary.refine64
#print axioms Boundary.isometry
#print axioms Boundary.samePair
#print axioms Boundary.recoveredSquare
#print axioms Boundary.recoveredProgram
#print axioms Boundary.sameTrace
#print axioms Boundary.idem
#print axioms Boundary.mask_collapse
#print axioms Boundary.feedback_exact
