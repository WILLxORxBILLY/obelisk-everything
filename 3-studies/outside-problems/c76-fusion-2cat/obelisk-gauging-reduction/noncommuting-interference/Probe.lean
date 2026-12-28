import ForceDictionary
import StandardComplexity
import Obelisk
import Mathlib.Tactic

set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

namespace BareContinuation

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

/-- Vanishing of all draw amplitudes is equivalent for the two worlds, for any
real linear weighting of the twelve profiles. This includes normalized circuits
in the scope of the independently established planar diagram reduction. -/
theorem commonKernel (v : Col → ℝ) :
    (∀ i, amp false i v = 0) ↔ (∀ i, amp true i v = 0) := by
  constructor
  · intro h i
    unfold amp
    simp only [twistedRow i]
    split
    · simp only [Int.cast_add, Int.cast_sub, Int.cast_mul, Int.cast_ofNat,
        add_mul, sub_mul, Finset.sum_add_distrib, Finset.sum_sub_distrib, mul_assoc,
        ← Finset.mul_sum]
      change 2 * amp false 8 v - 2 * amp false 32 v + amp false 34 v = 0
      rw [h 8, h 32, h 34]
      norm_num
    · exact h i
  · intro h i
    simpa only [amp, untwistedRow i] using h (if exception i then 34 else i)

/-- A positive click (some branch amplitude is nonzero) has common support. -/
theorem commonClick (v : Col → ℝ) :
    (∃ i, amp false i v ≠ 0) ↔ (∃ i, amp true i v ≠ 0) := by
  simpa only [not_forall] using not_congr (commonKernel v)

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

def trialLaw (t : Bool) : List ℚ := [1/2, 0, 1/2 - click t, click t]

theorem law : ∀ t, (trialLaw t).sum = 1 ∧ 0 < click t ∧ click t < 1/2 := by
  decide +kernel

def pathMassNum (i : Draw) : Nat :=
  let g := i.val / 8
  let y := (i.val % 8).testBit 1
  if g = 0 then (if y then 225 else 287)
  else if g = 1 ∨ g = 4 ∨ g = 5 then (if y then 257 else 255)
  else 0

/-- Exact sum of the replayed two-return path masses, before the final cap. -/
theorem samplerMass : (↑(((List.finRange 64).map pathMassNum).sum) : ℚ) / 16384 = 1/2 := by
  decide +kernel

/-- Recovery is of the exact rate, not of the individual trial outcome. -/
theorem exactRateRecovery : ∃ decode : {y // ∃ t, click t = y} → Bool,
    ∀ t, decode ⟨click t, t, rfl⟩ = t := by
  refine (Obelisk.recovery_iff_constant_on_fibres click id).2 ?_
  intro a b h
  cases a <;> cases b <;> first | rfl | exfalso; have hr := normalizedRates; norm_num [hr.1, hr.2.1] at h

#print axioms untwistedRow
#print axioms twistedRow
#print axioms commonKernel
#print axioms commonClick
#print axioms agreesWithReplay
#print axioms normalizedRates
#print axioms law
#print axioms samplerMass
#print axioms exactRateRecovery

end BareContinuation

namespace Imbalance
-- Signed occupation differences, measured on even minus odd positions.
-- n counts pairs of positions, not matched cups.
structure Window where
  n : ℕ
  even : ℤ
  odd : ℤ
  xeven : ℤ
  xodd : ℤ
  ok : 0 ≤ xeven ∧ xeven ≤ even ∧ even ≤ n ∧
       0 ≤ xodd ∧ xodd ≤ odd ∧ odd ≤ n
def d (a : Window) := a.even - a.odd
def q (a : Window) := a.xeven - a.xodd
def admissible (a : Window) := (a.even + a.odd) % 2 = 0
def physical (a : Window) (g : Bool) := if g then a.xeven + a.xodd else (0:ℤ)
def updated (a : Window) (g : Bool) := if g then d a - q a else q a
def localBit (a : Window) (g : Bool) := if g then d a / 2 else (0:ℤ)

theorem local_charge (a : Window) (g : Bool) (h : admissible a) :
    (2 * physical a g - (updated a g - q a) - 2 * localBit a g) % 4 = 0 := by
  unfold admissible at h
  cases g <;> simp [physical,updated,localBit,d,q]; omega

theorem threshold (a b : Window) (g : Bool) (h : admissible a) (bal : d a + d b = 0)
    (diff : localBit a g % 2 ≠ 0) : 2 ≤ a.n ∧ 2 ≤ b.n := by
  have ha := a.ok
  have hb := b.ok
  unfold admissible at h
  cases g <;> simp [localBit,d] at diff bal; omega

theorem exceptional (a b : Window) (g : Bool) (h : admissible a)
    (bal : d a + d b = 0) (width : a.n + b.n = 4) :
    localBit a g % 2 ≠ 0 ↔ g = true ∧ a.n = 2 ∧ b.n = 2 ∧
      ((a.even = 2 ∧ a.odd = 0 ∧ b.even = 0 ∧ b.odd = 2) ∨
       (a.even = 0 ∧ a.odd = 2 ∧ b.even = 2 ∧ b.odd = 0)) := by
  have ha := a.ok
  have hb := b.ok
  unfold admissible at h
  cases g <;> simp [localBit,d] at bal ⊢; omega

-- Charge at the seam is (alternating e, alternating eX).
abbrev State := ℤ × ℤ
def join (a b : Window) : State := (d a + d b, q a + q b)

-- A matched insertion changes both occupancies by identical amounts.
theorem matched (x y u v e z : ℤ) :
    ((x+e)-(y+e),(u+z)-(v+z)) = (x-y,u-v) := by simp
inductive Trace (allowed : Window → Window → Prop) : State → State → ℤ → ℤ → Prop
 | strip (s : State) : Trace allowed s s 0 0
 | draw (a b : Window) (g : Bool) (ok : admissible a) (menu : allowed a b) :
    Trace allowed (join a b) (d a + d b, updated a g + q b) (physical a g) (localBit a g)
 | seq {x y z : State} {p r u v : ℤ} :
    Trace allowed x y p r → Trace allowed y z u v → Trace allowed x z (p+u) (r+v)

variable {A : Window → Window → Prop} {s t : State} {p r : ℤ}
theorem telescope (h : Trace A s t p r) :
    s.1 = t.1 ∧ (2*p - (t.2 - s.2) - 2*r) % 4 = 0 := by
  induction h with
  | strip => simp
  | draw a b g ok _ =>
    have h := local_charge a g ok
    simp only [join]
    exact ⟨trivial,by omega⟩
  | seq _ _ i j => constructor <;> omega
theorem vacuum (h : Trace A (0,0) (0,0) p r) : p % 2 = r % 2 := by
  have z := (telescope h).2
  simp only at z
  omega

def thin (a b : Window) : Prop := a.n < 2 ∨ b.n < 2
theorem thin_zero (h : Trace thin s t p r) (bal : s.1 = 0) : r % 2 = 0 := by
  induction h with
  | strip => rfl
  | draw a b g ok menu =>
    by_contra hn
    have z := threshold a b g ok bal hn
    unfold thin at menu
    omega
  | seq h₁ _ i j =>
    have l := i bal
    have m := j ((telescope h₁).1.symm.trans bal)
    omega
theorem all_depth (h : Trace thin (0,0) (0,0) p r) : p % 2 = 0 :=
  (vacuum h).trans (thin_zero h rfl)
open BareContinuation
theorem sharp : (∀ p r : ℤ, Trace thin (0,0) (0,0) p r → p % 2 = 0) ∧
    click false ≠ click true :=
  ⟨fun _ _ h => all_depth h, by norm_num [normalizedRates.1,normalizedRates.2.1]⟩
end Imbalance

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
#print axioms Strips.localRules
#print axioms Imbalance.vacuum
#print axioms Obelisk.recovery_iff_constant_on_fibres
namespace Active
def core : List ℕ := [1, 34, 146028888064, 1099511628032, 2199023263744, 17592186048512, 35184372089344, 73014444048, 204, 72339069031481344, 577586654361944064, 9241386435498737664, 224300372118528, 2459528347070365696]
def picks : List ℕ := [0, 1, 33, 8, 13, 12, 9, 4, 2, 16, 22, 18, 10, 17]
def first : List ℕ := [18368, 896, 0, 0, 1920, 896, 0, 0, 18368, 896, 0, 0, 1920, 896, 0, 0, 0, 2048, 0, 0, 2048, 2048, 0, 0, 0, 2048, 0, 0, 2048, 2048, 0, 0, 18368, 896, 0, 0, 1920, 896, 0, 0, 18368, 896, 0, 0, 1920, 896, 0, 0, 0, 2048, 0, 0, 2048, 2048, 0, 0, 0, 2048, 0, 0, 2048, 2048, 0, 0]
def second : List ℕ := [18368, 896, 0, 0, 1920, 896, 0, 0, 18368, 896, 0, 0, 1920, 896, 0, 0, 0, 0, 0, 0, 2048, 0, 0, 0, 0, 0, 0, 0, 2048, 0, 0, 0, 18368, 896, 0, 0, 1920, 896, 0, 0, 18368, 896, 0, 0, 1920, 896, 0, 0, 0, 0, 0, 0, 2048, 0, 0, 0, 0, 0, 0, 0, 2048, 0, 0, 0]
end Active

namespace Active
abbrev G := Fin 8
abbrev H := Fin 64
abbrev C := Fin 14
def mask (i : C) := core.getD i.val 0
def rep (i : C) : H := ⟨picks.getD i.val 0 % 64, Nat.mod_lt _ (by decide +kernel)⟩
def onRow (i : C) (j : H) := (mask i).testBit j.val
theorem atRep : ∀ i, onRow i (rep i) = true := by decide +kernel
theorem pairwise : ∀ i k : C, i ≠ k → mask i &&& mask k = 0 := by decide +kernel
theorem disjoint {i k : C} {j : H} (a : onRow i j) (b : onRow k j) : i = k := by
  by_contra h
  have e := congrArg (fun m : ℕ => m.testBit j.val) (pairwise i k h)
  unfold onRow at a b
  simp [Nat.testBit_and,a,b] at e
-- Each classified pair of support masks contains one of the 14 cores.
def screened (x y : H → ℤ) : Prop :=
  ∃ i, ∀ j, onRow i j → x j % 5 ≠ 0 ∧ y j % 5 ≠ 0
theorem shared (x y : H → ℤ) (h : screened x y) :
    ∃ i, x (rep i) ≠ 0 ∧ y (rep i) ≠ 0 := by
  obtain ⟨i,hi⟩ := h
  have r := hi _ (atRep i)
  exact ⟨i, by omega⟩
def click (x : H → ℤ) : Prop := ∃ j, x j ≠ 0
theorem barrier (x y : H → ℤ) (wide : Bool)
    (fold : wide = true → screened x y)
    (thin : wide = false → x = y) : click x ↔ click y := by
  cases wide
  · rw [thin rfl]
  · obtain ⟨i,a,b⟩ := shared x y (fold rfl)
    exact iff_of_true ⟨_,a⟩ ⟨_,b⟩
theorem minimum {J : Type} [Fintype J] (p : J → H)
    (covers : ∀ i, ∃ j, onRow i (p j)) : 14 ≤ Fintype.card J := by
  obtain ⟨s,hs⟩ := Classical.axiomOfChoice covers
  have inj : Function.Injective s := by
    intro a b e
    apply disjoint (hs a)
    rw [e]
    exact hs b
  simpa [C] using Fintype.card_le_of_injective s inj
theorem serialMinimum {J : Type} [Fintype J] {n : ℕ} (p : J → Fin n → H)
    (covers : ∀ s : Fin n → C, ∃ j, ∀ k, onRow (s k) (p j k)) :
    14^n ≤ Fintype.card J := by
  obtain ⟨f,hf⟩ := Classical.axiomOfChoice covers
  have inj : Function.Injective f := by
    intro a b e
    funext k
    apply disjoint (hf a k)
    rw [e]
    exact hf b k
  simpa [C] using Fintype.card_le_of_injective f inj

def raw (t : Bool) (j : H) := (if t then second else first).getD j.val 0
def yBit (j : H) := decide (j.val / 8 % 4 ≥ 2)
def xBit (j : H) := decide (j.val % 2 = 1)
def keep (j : H) := yBit j && xBit j
def noncomm (j : H) := decide (j.val / 8 % 4 ≠ 0 ∧ j.val % 4 ≠ 0 ∧ j.val / 8 % 4 ≠ j.val % 4)
theorem exclusiveRows : ∀ j : H, (if keep j then
    raw false j = 2048 ∧ raw true j = 0 else raw false j = raw true j) ∧
    (raw false j ≠ 0 → keep j = noncomm j) ∨
    (keep j = true ∧ raw false j = 0 ∧ raw true j = 0) := by decide +kernel
def tag (j : H) := decide (j.val / 8 % 4 ≥ 2 ∧ j.val % 4 = 1)
theorem exactRows : ∀ j : H, (if tag j then
    raw false j = 2048 ∧ raw true j = 0 else raw false j = raw true j) ∧
    (raw false j ≠ 0 → tag j = noncomm j ∧ tag j = keep j) := by decide +kernel
def mass (t : Bool) (gate : H → Bool) :=
  ((List.finRange 64).map (fun j => if gate j then (raw t j)^2 else 0)).sum
theorem rates : mass false keep = 2^25 ∧ mass true keep = 0 ∧
    mass false (fun _ => true) = 86733 * 2^14 ∧
    mass true (fun _ => true) = 84685 * 2^14 ∧
    mass false noncomm = 2^25 ∧ mass true noncomm = 0 := by decide +kernel
theorem exactRecovery : ∃ d : {y // ∃ t, mass t keep = y} → Bool,
    ∀ t, d ⟨mass t keep,t,rfl⟩ = t := by
  refine (Obelisk.recovery_iff_constant_on_fibres (fun t => mass t keep) id).2 ?_
  intro a b h
  cases a <;> cases b <;> first | rfl | exfalso; norm_num [rates.1,rates.2.1] at h
-- The three common positive corners and one exclusive corner rule out a
-- single XOR of arbitrary local functions even with arbitrary decoding.
theorem noXor (f g : G → Bool) (d : Bool → Bool)
    (h : ∀ j : H, raw false j ≠ 0 →
      d (xor (f ⟨j.val/8,by omega⟩) (g ⟨j.val%8,by omega⟩)) = tag j) : False := by
  have h1 : d (xor (f 0) (g 1)) = false := h 1 (by decide +kernel)
  have h2 : d (xor (f 2) (g 4)) = false := h 20 (by decide +kernel)
  have h3 : d (xor (f 2) (g 1)) = true := h 17 (by decide +kernel)
  have h4 : d (xor (f 0) (g 4)) = false := h 4 (by decide +kernel)
  have block : ∀ a b c e : Bool, d (xor a c) = false → d (xor b e) = false →
      d (xor b c) = true → d (xor a e) = false → False := by
    intro a b c e
    cases a <;> cases b <;> cases c <;> cases e <;> simp <;> grind
  exact block _ _ _ _ h1 h2 h3 h4
end Active

#print axioms Active.atRep
#print axioms Active.pairwise
#print axioms Active.disjoint
#print axioms Active.shared
#print axioms Active.barrier
#print axioms Active.minimum
#print axioms Active.serialMinimum
#print axioms Active.exclusiveRows
#print axioms Active.exactRows
#print axioms Active.rates
#print axioms Active.exactRecovery
#print axioms Active.noXor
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

#print axioms Active.inverseFrame
#print axioms Active.conjugate
#print axioms Active.increment
#print axioms Active.walkSum
#print axioms Active.signFlip
#print axioms Active.sparseColour
#print axioms Active.twoBlind
#print axioms Active.cyclicSum


set_option autoImplicit false
namespace Cert_Mark
open ObeliskFundamental

def r_0_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6, 6, 7, 7, 7]
def r_0 (i : Fin 28) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1]
def q_0 (i : Fin 28) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨8, by decide +kernel⟩ : Fin 28)) (y := (⟨9, by decide +kernel⟩ : Fin 28)) rfl (by decide +kernel) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 1, 4, 5, 0, 1, 4, 5, 1, 4, 5, 1, 4, 5, 0, 1, 4, 5, 0, 1, 4, 5, 1, 4, 5, 1, 4, 5]
def r_1 (i : Fin 28) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1]
def q_1 (i : Fin 28) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨1, by decide +kernel⟩ : Fin 28)) (y := (⟨8, by decide +kernel⟩ : Fin 28)) rfl (by decide +kernel) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 0]
def r_2 (i : Fin 28) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1]
def q_2 (i : Fin 28) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide +kernel⟩ : Fin 28)) (y := (⟨8, by decide +kernel⟩ : Fin 28)) rfl (by decide +kernel) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1]
def r_3 (i : Fin 28) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1]
def q_3 (i : Fin 28) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 2, 3, 2, 2, 3, 2, 0, 1, 0, 1, 0, 1, 0, 1, 2, 3, 2, 2, 3, 2]
def r_4 (i : Fin 28) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1]
def q_4 (i : Fin 28) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
#print axioms j_4_covers_proved
end Cert_Mark
