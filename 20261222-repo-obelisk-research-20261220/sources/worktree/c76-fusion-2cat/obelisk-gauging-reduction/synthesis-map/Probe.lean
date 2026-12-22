import Generation
import Obelisk
import Mathlib.Tactic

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
namespace V8
variable {S A C U : Type}

def Reads (r : S → C) (p : S → U) :=
  ∃ d : {c // ∃ x, r x = c} → U, ∀ x, d ⟨r x,x,rfl⟩ = p x

theorem fibre (r : S → C) (p : S → U) :
    Reads r p ↔ ∀ x y, r x = r y → p x = p y :=
  Obelisk.recovery_iff_constant_on_fibres r p

def amp (b : Bool) : Int := if b then -64 else 64
def sampled (b : Bool) := (amp b)^2
def coherent (b : Bool) := (amp b + 64)^2
theorem wiring : ¬ Reads sampled id ∧ Reads coherent id := by
  rw [fibre, fibre]
  decide +kernel

end V8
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
