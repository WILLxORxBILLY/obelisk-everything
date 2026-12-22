import Obelisk
import Mathlib.Tactic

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
