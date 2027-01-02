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

namespace Third
open scoped BigOperators
abbrev J := Fin 512
def coeff : List ℤ := [-628047840, 152816552, 4763865480, -1165090050, 1243146240, 294599760, -2408595840, -570787035, 7507093440, -1003581600, 3338880, -16186800, 26552368, 501790800, 517977600, -7507093440, -327944192, -78504288, 531886592, 150484788, -118904325]
def paths : Array (List ℤ) := #[[-952320, -3809280, 123392, -30720, -29760, -1904640, -960, -61440, -29760, 587776, -3571200, 492032, 115200, 1175552, 15376, 1984, -111600, -7142400, 3840, 245760, 3936256], [-952320, -3809280, 123392, -30720, -29760, -1904640, -960, -61440, 0, 587776, -3571200, 492032, 115200, 1175552, 15376, 31744, -111600, -7142400, 3840, 245760, 3936256], [0, 0, 0, 0, -29760, 126976, -960, -978944, -29760, 0, 0, 0, 0, 122880, 15376, 1984, -111600, 476160, 3840, 491520, 3936256], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7936, -31744, 7936, 507904, 4096, 262144, 2031616], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 131072, -119040, -31744, 7936, 507904, 4096, 262144, 2031616], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 131072, 7936, -31744, 7936, 507904, 4096, 262144, 2031616], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 253952, -3809280, 122880, 0, -119040, -31744, 7936, 507904, 4096, 262144, 2031616], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 253952, 253952, 122880, 0, 7936, -31744, 7936, 507904, 4096, 262144, 2031616], [0, 0, 0, 0, 0, 0, 0, 0, 0, 65536, 253952, 253952, 122880, 131072, 7936, -31744, 7936, 507904, 4096, 262144, 2031616], [0, 0, 0, 0, 0, 0, 0, 0, 31744, 0, 253952, -3809280, 122880, 0, -119040, 0, 7936, 507904, 4096, 262144, 2031616], [0, 0, 0, 0, 0, 0, 0, 0, 31744, 0, 253952, 253952, 122880, 0, 7936, 0, 7936, 507904, 4096, 262144, 2031616], [0, 0, 0, 0, 0, 0, 0, 0, 31744, 65536, 253952, 253952, 122880, 131072, 7936, 0, 7936, 507904, 4096, 262144, 2031616], [0, 0, 0, 0, 1984, -1904640, -15296, -61440, -29760, 0, 0, 0, 0, 1175552, 7440, 1984, 7440, -7142400, 7680, 245760, 3936256], [0, 0, 0, 0, 1984, 126976, -15296, -978944, -29760, 0, 0, 0, 0, 57344, 7440, 1984, 7440, 476160, 7680, 491520, 3936256], [0, 0, 0, 0, 3968, 253952, 1088, 69632, -29760, 0, 0, 0, 0, 122880, 15376, 1984, 7440, -7142400, 7680, 245760, 3936256], [0, 0, 0, 0, 3968, 253952, 1088, 69632, -29760, 0, 0, 0, 0, 1175552, 7440, 1984, -111600, 476160, 3840, 491520, 3936256], [0, 0, 0, 0, 3968, 2285568, 1088, 135168, -29760, 0, 0, 0, 0, 122880, 15376, 1984, 7440, 476160, 7680, 491520, 3936256], [0, 0, 0, 0, 3968, 2285568, 2112, 69632, -29760, 0, 0, 0, 0, 57344, 7440, 1984, -111600, 476160, 7680, 245760, 3936256], [0, 0, 0, 0, 35712, 253952, 1088, 135168, -29760, 0, 0, 0, 0, 57344, 7440, 1984, 7440, -7142400, 3840, 491520, 3936256], [0, 0, 0, 0, 35712, 253952, 2112, 69632, -29760, 0, 0, 0, 0, 1175552, 7440, 1984, 7440, 476160, 7680, 491520, 3936256], [0, 0, 0, 0, 35712, 2285568, 2112, 135168, -29760, 0, 0, 0, 0, 57344, 7440, 1984, 7440, 476160, 7680, 491520, 3936256], [63488, -3809280, 16896, -489472, 1984, 126976, -15296, -978944, -29760, 28672, 238080, 238080, 115200, 57344, 7440, 1984, 7440, 476160, 7680, 491520, 3936256], [63488, -3809280, 16896, -489472, 1984, 126976, -15296, -978944, -29760, 61440, 238080, 238080, 115200, 122880, 7440, 1984, 7440, 476160, 7680, 491520, 3936256], [63488, -3809280, 16896, -489472, 1984, 126976, -15296, -978944, 0, 28672, 238080, 238080, 115200, 57344, 7440, 31744, 7440, 476160, 7680, 491520, 3936256], [63488, -3809280, 16896, -489472, 1984, 126976, -15296, -978944, 0, 61440, 238080, 238080, 115200, 122880, 7440, 31744, 7440, 476160, 7680, 491520, 3936256], [126976, 507904, 16896, 34816, 3968, 253952, 1088, 69632, -29760, 61440, -3571200, 238080, 254464, 122880, 7440, 1984, -111600, -7142400, 3840, 245760, 3936256], [126976, 507904, 16896, 34816, 3968, 253952, 1088, 69632, 0, 61440, -3571200, 238080, 254464, 122880, 7440, 31744, -111600, -7142400, 3840, 245760, 3936256], [126976, 507904, 25088, 67584, 3968, 253952, 2112, 135168, -29760, 28672, -3571200, 238080, 254464, 57344, 7440, 1984, -111600, -7142400, 7680, 491520, 3936256], [126976, 507904, 25088, 67584, 3968, 253952, 2112, 135168, 0, 28672, -3571200, 238080, 254464, 57344, 7440, 31744, -111600, -7142400, 7680, 491520, 3936256], [126976, 507904, 139776, 34816, 3968, 253952, 1088, 69632, -29760, 587776, 238080, 492032, 254464, 1175552, 15376, 1984, 7440, 476160, 7680, 491520, 3936256], [126976, 507904, 139776, 34816, 3968, 253952, 1088, 69632, 0, 587776, 238080, 492032, 254464, 1175552, 15376, 31744, 7440, 476160, 7680, 491520, 3936256], [1142784, 507904, 147968, 34816, 35712, 2285568, 1088, 69632, -29760, 28672, 238080, 238080, 254464, 57344, 7440, 1984, 7440, 476160, 3840, 245760, 3936256], [1142784, 507904, 147968, 34816, 35712, 2285568, 1088, 69632, 0, 28672, 238080, 238080, 254464, 57344, 7440, 31744, 7440, 476160, 3840, 245760, 3936256], [1142784, 507904, 156160, 67584, 35712, 2285568, 2112, 135168, -29760, 28672, 238080, 238080, 254464, 57344, 7440, 1984, 7440, 476160, 7680, 491520, 3936256], [1142784, 507904, 156160, 67584, 35712, 2285568, 2112, 135168, -29760, 61440, 238080, 238080, 254464, 122880, 7440, 1984, 7440, 476160, 7680, 491520, 3936256], [1142784, 507904, 156160, 67584, 35712, 2285568, 2112, 135168, 0, 28672, 238080, 238080, 254464, 57344, 7440, 31744, 7440, 476160, 7680, 491520, 3936256], [1142784, 507904, 156160, 67584, 35712, 2285568, 2112, 135168, 0, 61440, 238080, 238080, 254464, 122880, 7440, 31744, 7440, 476160, 7680, 491520, 3936256]]
def totals : Array ℤ := #[0, 0, 0, 0, 0, 0, 65770723737600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def lookup : Array Nat := #[1, 13, 3, 3, 0, 13, 3, 3, 24, 14, 3, 3, 22, 14, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 25, 2, 3, 3, 23, 2, 3, 3, 24, 14, 3, 3, 22, 14, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 31, 20, 3, 3, 30, 20, 3, 3, 33, 18, 3, 3, 32, 18, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 37, 17, 3, 3, 35, 17, 3, 3, 29, 19, 3, 3, 28, 19, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 10, 4, 3, 3, 7, 4, 3, 3, 12, 6, 3, 3, 9, 6, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 12, 5, 3, 3, 9, 5, 3, 3, 12, 6, 3, 3, 9, 6, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 10, 4, 3, 3, 7, 4, 3, 3, 12, 6, 3, 3, 9, 6, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 12, 5, 3, 3, 9, 5, 3, 3, 12, 6, 3, 3, 9, 6, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 31, 16, 3, 3, 30, 16, 3, 3, 36, 21, 3, 3, 34, 21, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 27, 15, 3, 3, 26, 15, 3, 3, 36, 21, 3, 3, 34, 21, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 31, 20, 3, 3, 30, 20, 3, 3, 29, 19, 3, 3, 28, 19, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 37, 17, 3, 3, 35, 17, 3, 3, 33, 18, 3, 3, 32, 18, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 10, 4, 3, 3, 7, 4, 3, 3, 12, 6, 3, 3, 9, 6, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 12, 5, 3, 3, 9, 5, 3, 3, 12, 6, 3, 3, 9, 6, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 10, 4, 3, 3, 7, 4, 3, 3, 12, 6, 3, 3, 9, 6, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 12, 5, 3, 3, 9, 5, 3, 3, 12, 6, 3, 3, 9, 6, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 1, 13, 3, 3, 0, 13, 3, 3, 24, 14, 3, 3, 22, 14, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 25, 2, 3, 3, 23, 2, 3, 3, 24, 14, 3, 3, 22, 14, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 31, 20, 3, 3, 30, 20, 3, 3, 33, 18, 3, 3, 32, 18, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 37, 17, 3, 3, 35, 17, 3, 3, 29, 19, 3, 3, 28, 19, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 10, 4, 3, 3, 7, 4, 3, 3, 11, 4, 3, 3, 8, 4, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 12, 5, 3, 3, 9, 5, 3, 3, 11, 4, 3, 3, 8, 4, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 10, 4, 3, 3, 7, 4, 3, 3, 11, 4, 3, 3, 8, 4, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 12, 5, 3, 3, 9, 5, 3, 3, 11, 4, 3, 3, 8, 4, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 31, 16, 3, 3, 30, 16, 3, 3, 36, 21, 3, 3, 34, 21, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 27, 15, 3, 3, 26, 15, 3, 3, 36, 21, 3, 3, 34, 21, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 31, 20, 3, 3, 30, 20, 3, 3, 29, 19, 3, 3, 28, 19, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 37, 17, 3, 3, 35, 17, 3, 3, 33, 18, 3, 3, 32, 18, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 10, 4, 3, 3, 7, 4, 3, 3, 11, 4, 3, 3, 8, 4, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 12, 5, 3, 3, 9, 5, 3, 3, 11, 4, 3, 3, 8, 4, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 10, 4, 3, 3, 7, 4, 3, 3, 11, 4, 3, 3, 8, 4, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 12, 5, 3, 3, 9, 5, 3, 3, 11, 4, 3, 3, 8, 4, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3]
def filter0 : Array ℤ := #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -256, 0, 0, 0, -256, 0, 0, 0, -256, 0, 0, 0, -256, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -256, 0, 0, 0, -256, 0, 0, 0, -256, 0, 0, 0, -256, 0, 0]
def filter1 : Array ℤ := #[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -256, 0, 0, 0, -256, 0, 0, 0, -256, 0, 0, 0, -256, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -256, 0, 0, 0, -256, 0, 0, 0, -256, 0, 0, 0, -256, 0, 0]
def factor : ℤ := 125447700
def key (t : Bool) (j : J) := lookup.getD (t.toNat * 512 + j.val) 99
def dot (i : Nat) := (List.zipWith (· * ·) coeff (paths.getD i [])).sum
def amp (t : Bool) (j : J) := dot (key t j)
def pair (j : J) : Active.H := ⟨j.val / 8, by omega⟩
def lastT (j : J) := decide (j.val % 4 = 1)
def goal (j : J) := Active.tag (pair j) && lastT j
def product (t : Bool) (j : J) :=
  (if t then filter1 else filter0).getD (pair j).val 0 * (Active.raw t (pair j) : ℤ)

theorem sums : ∀ i : Fin 38, dot i.val = totals.getD i.val 0 := by decide +kernel
theorem address : ∀ t : Bool, ∀ j : J, key t j < 38 ∧
    totals.getD (key t j) 0 = (if !t && goal j then 65770723737600 else 0) ∧
    totals.getD (key t j) 0 = (if lastT j then -factor * product t j else 0) := by
  decide +kernel

theorem lifted (t : Bool) (j : J) :
    amp t j = (if !t && goal j then 65770723737600 else 0) ∧
    amp t j = (if lastT j then -factor * product t j else 0) := by
  have h := address t j
  unfold amp
  rw [show dot (key t j) = _ from sums ⟨key t j,h.1⟩]
  exact h.2

def click (t : Bool) := ∃ j, amp t j ≠ 0

theorem clicked : click false ∧ ¬click true := by
  constructor
  · refine ⟨137, ?_⟩
    rw [(lifted false 137).1]
    decide +kernel
  · rintro ⟨j,h⟩
    exact h (by simp [(lifted true j).1])

theorem recovered : ∃ d : {y // ∃ t, click t = y} → Bool,
    ∀ t, d ⟨click t,t,rfl⟩ = t := by
  refine (Obelisk.recovery_iff_constant_on_fibres click id).2 ?_
  intro a b h
  cases a <;> cases b <;> first | rfl | simp [clicked.1,clicked.2] at h

-- Pull the test through the final two insertions.
theorem transfer (x : Fin 132 → ℤ) (T : Fin 1430 → Fin 132 → ℤ)
    (w : Fin 1430 → ℤ) :
    (∑ i, w i * ∑ k, T i k * x k) = ∑ k, (∑ i, w i * T i k) * x k := by
  simp only [Finset.mul_sum, Finset.sum_mul, mul_assoc]
  rw [Finset.sum_comm]

abbrev Single :=  Fin 465 × Fin 10395 × Fin 13 × Fin 15
theorem size : Fintype.card Single = 942566625 := by
  simp [Single, Fintype.card_prod]

abbrev Double := Fin 10754 × Fin 523005
abbrev Code := Single ⊕ Double
theorem doubleSize : Fintype.card Double = 5624395770 ∧
    (2027025 : ℕ)^2 = 4108830350625 := by
  simp [Double, Fintype.card_prod]

-- An involution transfers across the middle pairing and cancels on the right.
theorem move {L R V : Type} (x : L) (y : R) (f : L → L) (g : R → R)
    (B : L → R → V) (slide : ∀ l r, B (f l) r = B l (g r))
    (inv : ∀ r, g (g r) = r) : B (f x) (g y) = B x y := by
  rw [slide, inv]

-- Two simultaneous swaps fix the outer matching.
theorem outer {L V : Type} (x : L) (f g : L → L)
    (B : L → V) (slide : ∀ l, B (f l) = B (g l))
    (inv : ∀ l, g (g l) = l) : B (f (g x)) = B x := by
  rw [slide, inv]

#print axioms doubleSize
#print axioms move
#print axioms outer

def support (m : Bool → J → ℤ) (t : Bool) := ∃ j, m t j ≠ 0
-- Hypotheses supplied by the diagram reduction and external finite sweep.
theorem obstruction {Circuit : Type} (m : Circuit → Bool → J → ℤ)
    (test : Code → Bool → J → ℤ)
    (compile : ∀ c, ∃ p, ∀ t j, test p t j % 5 ≠ 0 → m c t j ≠ 0)
    (sweep : ∀ p, ∃ j, ∀ t, test p t j % 5 ≠ 0) :
    (∀ c, ∃ j, ∀ t, m c t j ≠ 0) ∧
    ¬ (∃ d : {y // ∃ t, (fun c => support (m c) t) = y} → Bool,
        ∀ t, d ⟨(fun c => support (m c) t),t,rfl⟩ = t) := by
  have common : ∀ c, ∃ j, ∀ t, m c t j ≠ 0 := by
    intro c
    obtain ⟨p,h⟩ := compile c
    obtain ⟨j,hj⟩ := sweep p
    exact ⟨j,fun t => h t j (hj t)⟩
  refine ⟨common, ?_⟩
  intro h
  have bad := (Obelisk.recovery_iff_constant_on_fibres
    (fun t c => support (m c) t) id).1 h false true
  apply Bool.false_ne_true
  apply bad
  funext c
  obtain ⟨j,hj⟩ := common c
  exact propext ⟨fun _ => ⟨j,hj true⟩, fun _ => ⟨j,hj false⟩⟩

-- Each row difference belongs to the twisted row span.
theorem uniqueOutput (u v : J → Fin 1430 → ℚ) (b : J → J → ℚ)
    (rel : ∀ j i, u j i = (if goal j then u 137 i else 0) + ∑ k, b j k * v k i)
    (x : Fin 1430 → ℚ) (zero : ∀ k, ∑ i, v k i * x i = 0) (j : J) :
    ∑ i, u j i * x i = if goal j then ∑ i, u 137 i * x i else 0 := by
  have h : ∑ i, (∑ k, b j k * v k i) * x i = 0 := by
    simp only [Finset.sum_mul, mul_assoc]
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, zero, mul_zero, Finset.sum_const_zero]
  simp only [rel j, add_mul, Finset.sum_add_distrib, h, add_zero]
  by_cases hj : goal j = true <;> simp [hj]

#print axioms lifted
#print axioms recovered
#print axioms transfer
#print axioms size
#print axioms obstruction
#print axioms uniqueOutput
namespace Central
def weights : List ℤ := [-284902626, 488454728, 597680764, 1160448095, 147544280, -2477306080, 4269765760, -3160437920, -3020244468, -28403403404, -144880320, 16010537780, 1499882800, -33544640720, -3977965320, -655180000, 10379073920, 1030946504, 149981888, -2501240736, -19305885440, 10708901120, -44657068800, 252611840, 14159558400, -2262870272, 757835520, 252611840, -2936804400, -7955163600, 757835520, -16704100480, 1539807232, -11191624960, 252611840, 837607680, 90766400, -746841280, -124051078080, -11746450560, 259848606720, -978870880, 978870880]
def paths : Array (List ℤ) := #[[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [2031616, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -7618560, 0, 0, 0, 0, 0, 507904, 0, 0, 0, 7936, 0, 7936, 0, 7936, 0, 7936, 0, 0, 0, 0, 7936, 0, 7936, 0, 0, 0, -983040, 0, 0, 0, 0], [2031616, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 507904, 0, 0, 0, 0, 0, 507904, 0, 0, 0, 7936, 0, -119040, 0, 7936, 0, 7936, 0, 0, 0, 0, 7936, 0, 7936, 0, 0, 0, 65536, 0, 0, 0, 0], [2031616, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 507904, 0, 0, 0, 0, 0, 507904, 0, 0, 0, 7936, 0, 7936, 0, 7936, 0, -119040, 0, 0, 0, 0, 7936, 0, 7936, 0, 0, 0, 65536, 0, 0, 0, 0], [2031616, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 507904, 0, 0, 0, 0, 0, 507904, 0, 0, 0, 7936, 0, 7936, 0, 7936, 0, 7936, 0, 0, 0, 0, 7936, 0, -119040, 0, 0, 0, 65536, 0, 0, 0, 0], [2031616, 0, 1015808, 0, 0, 0, 0, 0, 0, 0, 0, -7618560, 0, -3809280, 0, 0, 0, 507904, 0, 253952, 0, 7936, 0, -119040, 0, 7936, 0, 7936, 0, 0, 0, 0, 7936, 0, 7936, 0, 0, 0, -983040, 0, -491520, 0, 0], [2031616, 0, 1015808, 0, 0, 0, 0, 0, 0, 0, 0, 507904, 0, 253952, 0, 0, 0, 507904, 0, 253952, 0, 7936, 0, 7936, 0, 7936, 0, -119040, 0, 0, 0, 0, 7936, 0, -119040, 0, 0, 0, 65536, 0, 32768, 0, 65536], [2031616, 0, 1015808, 0, 0, 0, 0, 0, 0, 0, 0, 507904, 0, 253952, 0, 0, 0, 507904, 0, 253952, 0, 7936, 0, 7936, 0, 7936, 0, 7936, 0, 0, 0, 0, 7936, 0, 7936, 0, 0, 0, 65536, 0, 32768, 0, 0], [2031616, 0, 1015808, 0, 0, 0, 0, 0, 0, 0, 0, 507904, 0, 253952, 0, 0, 0, 507904, 0, 253952, 0, 7936, 0, 7936, 0, 7936, 0, 7936, 0, 0, 0, 0, 7936, 0, 7936, 0, 0, 0, 65536, 0, 32768, 0, 65536], [2031616, 1015808, 1015808, 0, 0, 0, 0, 0, 0, 0, 0, -7618560, -3809280, -3809280, 0, 0, 0, 507904, 253952, 253952, 0, 7936, 0, -119040, 0, 7936, 0, -119040, 0, 0, 0, 31744, 7936, 0, -119040, 0, 0, 0, -983040, -491520, -491520, 0, 0], [2031616, 1015808, 1015808, 0, 0, 0, 0, 0, 0, 0, 0, 507904, 253952, 253952, 0, 0, 0, 507904, 253952, 253952, 0, 7936, 0, 7936, 0, 7936, 0, 7936, 0, 0, 0, 31744, 7936, 0, 7936, 0, 0, 0, 65536, 32768, 32768, 0, 0], [2031616, 1015808, 1015808, 0, 0, 0, 0, 0, 0, 0, 0, 507904, 253952, 253952, 0, 0, 0, 507904, 253952, 253952, 0, 7936, 0, 7936, 0, 7936, 0, 7936, 0, 0, 0, 31744, 7936, 0, 7936, 0, 0, 0, 65536, 32768, 32768, 65536, 65536], [3936256, 0, 0, -7618560, 0, 0, 15872, 15872, -33728, -33728, 15872, 476160, 0, 0, 126976, 0, 0, 476160, 0, 0, 3968, -111600, -29760, 15376, 35712, 7440, 1984, 7440, -16368, 110608, 35712, -29760, 7440, 1984, 7440, 5952, 5952, -25792, -8192, 0, 0, 0, 0], [3936256, 0, 0, -7618560, 0, 0, 15872, 15872, -33728, -33728, 15872, 476160, 0, 0, 126976, 0, 0, 476160, 0, 0, 35712, 7440, 1984, 7440, 3968, -111600, -29760, 15376, -16368, -16368, 35712, -29760, 7440, 1984, 7440, -25792, 5952, 5952, -8192, 0, 0, 0, 0], [3936256, 0, 0, -7618560, 0, 0, 15872, 15872, -33728, -33728, 15872, 476160, 0, 0, 126976, 0, 0, 476160, 0, 0, 35712, 7440, 1984, 7440, 35712, 7440, 1984, 7440, 110608, -16368, 3968, -29760, -111600, -29760, 15376, -25792, -25792, -25792, -8192, 0, 0, 0, 0], [3936256, 0, 0, -7618560, 0, 0, 15872, 15872, -33728, -33728, 15872, 984064, 0, 0, -1904640, 0, 0, -7142400, 0, 0, 3968, 7440, 1984, 7440, 3968, 7440, 1984, 7440, -8432, -8432, 3968, -29760, 7440, 1984, 7440, 5952, -25792, 5952, 61440, 0, 0, 0, 0], [3936256, 0, 0, 1015808, 0, 0, -119040, 15872, -33728, -33728, 15872, 476160, 0, 0, 253952, 0, 0, -7142400, 0, 0, 1984, 7440, 3968, 15376, 35712, 7440, 35712, 7440, -16368, 110608, 35712, -29760, 7440, 35712, 7440, -27776, -25792, -25792, -4096, 0, 0, 0, 0], [3936256, 0, 0, 1015808, 0, 0, -119040, 15872, -33728, -33728, 15872, 476160, 0, 0, 2285568, 0, 0, 476160, 0, 0, 1984, 7440, 35712, 7440, 3968, -111600, 3968, 7440, 110608, -16368, 35712, -29760, 7440, 3968, 15376, 416640, -25792, 5952, -8192, 0, 0, 0, 0], [3936256, 0, 0, 1015808, 0, 0, -119040, 15872, -33728, -33728, 15872, 476160, 0, 0, 2285568, 0, 0, 476160, 0, 0, 1984, 7440, 35712, 7440, 35712, 7440, 3968, 15376, -16368, -16368, 3968, -29760, -111600, 3968, 7440, -27776, 5952, -25792, -8192, 0, 0, 0, 0], [3936256, 0, 0, 1015808, 0, 0, -119040, 15872, -33728, -33728, 15872, 984064, 0, 0, 253952, 0, 0, 476160, 0, 0, -29760, -111600, 3968, 7440, 3968, 7440, 35712, 7440, -8432, -8432, 3968, -29760, 7440, 35712, 7440, -27776, 5952, 5952, 122880, 0, 0, 0, 0], [3936256, 0, 0, 1015808, 0, 0, 15872, -119040, -33728, -33728, 15872, 476160, 0, 0, 253952, 0, 0, -7142400, 0, 0, 35712, 7440, 35712, 7440, 1984, 7440, 35712, 7440, 110608, -16368, 35712, -29760, 7440, 3968, 15376, -25792, 416640, -27776, -8192, 0, 0, 0, 0], [3936256, 0, 0, 1015808, 0, 0, 15872, -119040, -33728, -33728, 15872, 476160, 0, 0, 2285568, 0, 0, 476160, 0, 0, 3968, -111600, 3968, 7440, 1984, 7440, 3968, 15376, -16368, -16368, 35712, -29760, 7440, 35712, 7440, 5952, -27776, -27776, -4096, 0, 0, 0, 0], [3936256, 0, 0, 1015808, 0, 0, 15872, -119040, -33728, -33728, 15872, 476160, 0, 0, 2285568, 0, 0, 476160, 0, 0, 35712, 7440, 3968, 15376, 1984, 7440, 35712, 7440, -16368, 110608, 3968, -29760, -111600, 3968, 7440, 5952, -27776, 416640, -8192, 0, 0, 0, 0], [3936256, 0, 0, 1015808, 0, 0, 15872, -119040, -33728, -33728, 15872, 984064, 0, 0, 253952, 0, 0, 476160, 0, 0, 3968, 7440, 35712, 7440, -29760, -111600, 3968, 7440, -8432, -8432, 3968, -29760, 7440, 35712, 7440, -25792, -27776, -27776, 122880, 0, 0, 0, 0], [3936256, 0, 0, 1015808, 0, 0, 15872, 15872, -33728, -33728, -119040, 476160, 0, 0, 253952, 0, 0, -7142400, 0, 0, 35712, 7440, 35712, 7440, 35712, 7440, 3968, 15376, -16368, -16368, 1984, -29760, 7440, 35712, 7440, 5952, -25792, 5952, -8192, 0, 0, 0, 0], [3936256, 0, 0, 1015808, 0, 0, 15872, 15872, -33728, -33728, -119040, 476160, 0, 0, 2285568, 0, 0, 476160, 0, 0, 3968, -111600, 3968, 7440, 35712, 7440, 35712, 7440, 110608, -16368, 1984, -29760, 7440, 3968, 15376, -25792, -25792, 5952, -4096, 0, 0, 0, 0], [3936256, 0, 0, 1015808, 0, 0, 15872, 15872, -33728, -33728, -119040, 476160, 0, 0, 2285568, 0, 0, 476160, 0, 0, 35712, 7440, 3968, 15376, 3968, -111600, 3968, 7440, -16368, 110608, 1984, -29760, 7440, 35712, 7440, -25792, 5952, -25792, -8192, 0, 0, 0, 0], [3936256, 0, 0, 1015808, 0, 0, 15872, 15872, -33728, -33728, -119040, 984064, 0, 0, 253952, 0, 0, 476160, 0, 0, 3968, 7440, 35712, 7440, 3968, 7440, 35712, 7440, -8432, -8432, -29760, -29760, -111600, 3968, 7440, 5952, 5952, -25792, 122880, 0, 0, 0, 0], [3936256, 0, 1968128, -7618560, 0, -3809280, -119040, 15872, -33728, 29760, 15872, 476160, 0, 238080, 126976, 0, 63488, 476160, 0, 238080, 1984, 7440, 1984, 7440, 3968, -111600, -29760, 15376, 110608, -496, 3968, -29760, -111600, -29760, 15376, 416640, -25792, -25792, -8192, 0, -4096, 0, 61440], [3936256, 0, 1968128, -7618560, 0, -3809280, -119040, 15872, -33728, 29760, 15872, 476160, 0, 238080, 126976, 0, 63488, 476160, 0, 238080, 1984, 7440, 1984, 7440, 35712, 7440, 1984, 7440, -16368, -496, 35712, -29760, 7440, 1984, 7440, -27776, 5952, 5952, -8192, 0, -4096, 0, 28672], [3936256, 0, 1968128, -7618560, 0, -3809280, -119040, 15872, -33728, 29760, 15872, 984064, 0, 492032, -1904640, 0, -952320, -7142400, 0, -3571200, -29760, -111600, -29760, 15376, 3968, 7440, 1984, 7440, -8432, 7440, 3968, -29760, 7440, 1984, 7440, -27776, -25792, -25792, 61440, 0, 30720, 0, 587776], [3936256, 0, 1968128, 1015808, 0, 507904, 15872, -119040, -33728, 29760, -119040, 476160, 0, 238080, 253952, 0, 126976, -7142400, 0, -3571200, 3968, -111600, 3968, 7440, 1984, 7440, 3968, 15376, 110608, -496, 1984, -29760, 7440, 3968, 15376, -25792, 416640, -27776, -4096, 0, -2048, 0, 61440], [3936256, 0, 1968128, 1015808, 0, 507904, 15872, -119040, -33728, 29760, -119040, 476160, 0, 238080, 2285568, 0, 1142784, 476160, 0, 238080, 35712, 7440, 35712, 7440, 1984, 7440, 35712, 7440, -16368, -496, 1984, -29760, 7440, 35712, 7440, 5952, -27776, -27776, -8192, 0, -4096, 0, 28672], [3936256, 0, 1968128, 1015808, 0, 507904, 15872, -119040, -33728, 29760, -119040, 984064, 0, 492032, 253952, 0, 126976, 476160, 0, 238080, 3968, 7440, 3968, 15376, -29760, -111600, 3968, 7440, -8432, 7440, -29760, -29760, -111600, 3968, 7440, -25792, -27776, 416640, 122880, 0, 61440, 0, 587776], [3936256, 0, 1968128, 1015808, 0, 507904, 15872, 15872, -33728, 29760, 15872, 476160, 0, 238080, 253952, 0, 126976, -7142400, 0, -3571200, 3968, -111600, 3968, 7440, 35712, 7440, 35712, 7440, -16368, -496, 35712, -29760, 7440, 35712, 7440, 5952, -25792, 5952, -8192, 0, -4096, 0, 28672], [3936256, 0, 1968128, 1015808, 0, 507904, 15872, 15872, -33728, 29760, 15872, 476160, 0, 238080, 2285568, 0, 1142784, 476160, 0, 238080, 35712, 7440, 35712, 7440, 3968, -111600, 3968, 7440, -16368, -496, 3968, -29760, -111600, 3968, 7440, -25792, 5952, -25792, -4096, 0, -2048, 0, 28672], [3936256, 0, 1968128, 1015808, 0, 507904, 15872, 15872, -33728, 29760, 15872, 476160, 0, 238080, 2285568, 0, 1142784, 476160, 0, 238080, 35712, 7440, 35712, 7440, 35712, 7440, 3968, 15376, 110608, -496, 35712, -29760, 7440, 3968, 15376, -25792, -25792, 5952, -8192, 0, -4096, 0, 61440], [3936256, 0, 1968128, 1015808, 0, 507904, 15872, 15872, -33728, 29760, 15872, 984064, 0, 492032, 253952, 0, 126976, 476160, 0, 238080, 3968, 7440, 3968, 15376, 3968, 7440, 35712, 7440, -8432, 7440, 3968, -29760, 7440, 35712, 7440, 5952, 5952, -25792, 122880, 0, 61440, 0, 587776], [3936256, 1968128, 1968128, -7618560, -3809280, -3809280, -119040, -119040, 29760, 29760, -119040, 476160, 238080, 238080, 126976, 63488, 63488, 476160, 238080, 238080, 1984, 7440, 1984, 7440, 1984, 7440, 1984, 7440, -496, -496, 1984, 0, 7440, 1984, 7440, -27776, -27776, -27776, -8192, -4096, -4096, 28672, 28672], [3936256, 1968128, 1968128, -7618560, -3809280, -3809280, -119040, -119040, 29760, 29760, -119040, 476160, 238080, 238080, 126976, 63488, 63488, 476160, 238080, 238080, 1984, 7440, 1984, 7440, 1984, 7440, 1984, 7440, -496, -496, 1984, 0, 7440, 1984, 7440, -27776, -27776, -27776, -8192, -4096, -4096, 61440, 61440], [3936256, 1968128, 1968128, -7618560, -3809280, -3809280, -119040, -119040, 29760, 29760, -119040, 984064, 492032, 492032, -1904640, -952320, -952320, -7142400, -3571200, -3571200, -29760, -111600, -29760, 15376, -29760, -111600, -29760, 15376, 7440, 7440, -29760, 0, -111600, -29760, 15376, 416640, 416640, 416640, 61440, 30720, 30720, 587776, 587776], [3936256, 1968128, 1968128, 1015808, 507904, 507904, 15872, 15872, 29760, 29760, 15872, 476160, 238080, 238080, 253952, 126976, 126976, -7142400, -3571200, -3571200, 3968, -111600, 3968, 7440, 3968, -111600, 3968, 7440, -496, -496, 3968, 0, -111600, 3968, 7440, -25792, -25792, -25792, -8192, -4096, -4096, 28672, 28672], [3936256, 1968128, 1968128, 1015808, 507904, 507904, 15872, 15872, 29760, 29760, 15872, 476160, 238080, 238080, 253952, 126976, 126976, -7142400, -3571200, -3571200, 3968, -111600, 3968, 7440, 3968, -111600, 3968, 7440, -496, -496, 3968, 0, -111600, 3968, 7440, -25792, -25792, -25792, -4096, -2048, -2048, 61440, 61440], [3936256, 1968128, 1968128, 1015808, 507904, 507904, 15872, 15872, 29760, 29760, 15872, 476160, 238080, 238080, 2285568, 1142784, 1142784, 476160, 238080, 238080, 35712, 7440, 35712, 7440, 35712, 7440, 35712, 7440, -496, -496, 35712, 0, 7440, 35712, 7440, 5952, 5952, 5952, -8192, -4096, -4096, 28672, 28672], [3936256, 1968128, 1968128, 1015808, 507904, 507904, 15872, 15872, 29760, 29760, 15872, 476160, 238080, 238080, 2285568, 1142784, 1142784, 476160, 238080, 238080, 35712, 7440, 35712, 7440, 35712, 7440, 35712, 7440, -496, -496, 35712, 0, 7440, 35712, 7440, 5952, 5952, 5952, -8192, -4096, -4096, 61440, 61440], [3936256, 1968128, 1968128, 1015808, 507904, 507904, 15872, 15872, 29760, 29760, 15872, 476160, 238080, 238080, 2285568, 1142784, 1142784, 476160, 238080, 238080, 35712, 7440, 35712, 7440, 35712, 7440, 35712, 7440, -496, -496, 35712, 0, 7440, 35712, 7440, 5952, 5952, 5952, -4096, -2048, -2048, 28672, 28672], [3936256, 1968128, 1968128, 1015808, 507904, 507904, 15872, 15872, 29760, 29760, 15872, 984064, 492032, 492032, 253952, 126976, 126976, 476160, 238080, 238080, 3968, 7440, 3968, 15376, 3968, 7440, 3968, 15376, 7440, 7440, 3968, 0, 7440, 3968, 15376, -25792, -25792, -25792, 122880, 61440, 61440, 587776, 587776]]
def totals : Array ℤ := #[0, 0, 0, 0, 0, 0, 0, 0, 64151281991680, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def ids : Array Nat := #[40, 15, 0, 0, 30, 15, 0, 0, 38, 13, 0, 0, 29, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 39, 12, 0, 0, 28, 12, 0, 0, 38, 14, 0, 0, 29, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 46, 23, 0, 0, 37, 27, 0, 0, 45, 21, 0, 0, 35, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 44, 22, 0, 0, 36, 26, 0, 0, 41, 20, 0, 0, 34, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 1, 0, 0, 5, 1, 0, 0, 11, 3, 0, 0, 8, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 2, 0, 0, 6, 2, 0, 0, 11, 4, 0, 0, 8, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 1, 0, 0, 5, 1, 0, 0, 11, 3, 0, 0, 8, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 2, 0, 0, 6, 2, 0, 0, 11, 4, 0, 0, 8, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 46, 19, 0, 0, 33, 19, 0, 0, 43, 18, 0, 0, 32, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 42, 16, 0, 0, 31, 16, 0, 0, 43, 17, 0, 0, 32, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 46, 27, 0, 0, 37, 23, 0, 0, 41, 24, 0, 0, 34, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 44, 26, 0, 0, 36, 22, 0, 0, 45, 25, 0, 0, 35, 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 1, 0, 0, 5, 1, 0, 0, 11, 3, 0, 0, 8, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 2, 0, 0, 6, 2, 0, 0, 11, 4, 0, 0, 8, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 1, 0, 0, 5, 1, 0, 0, 11, 3, 0, 0, 8, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 2, 0, 0, 6, 2, 0, 0, 11, 4, 0, 0, 8, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 15, 0, 0, 30, 15, 0, 0, 38, 13, 0, 0, 29, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 39, 12, 0, 0, 28, 12, 0, 0, 38, 14, 0, 0, 29, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 46, 23, 0, 0, 37, 27, 0, 0, 45, 21, 0, 0, 35, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 44, 22, 0, 0, 36, 26, 0, 0, 41, 20, 0, 0, 34, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 1, 0, 0, 5, 1, 0, 0, 10, 3, 0, 0, 7, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 2, 0, 0, 6, 2, 0, 0, 10, 4, 0, 0, 7, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 1, 0, 0, 5, 1, 0, 0, 10, 3, 0, 0, 7, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 2, 0, 0, 6, 2, 0, 0, 10, 4, 0, 0, 7, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 46, 19, 0, 0, 33, 19, 0, 0, 43, 18, 0, 0, 32, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 42, 16, 0, 0, 31, 16, 0, 0, 43, 17, 0, 0, 32, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 46, 27, 0, 0, 37, 23, 0, 0, 41, 24, 0, 0, 34, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 44, 26, 0, 0, 36, 22, 0, 0, 45, 25, 0, 0, 35, 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 1, 0, 0, 5, 1, 0, 0, 10, 3, 0, 0, 7, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 2, 0, 0, 6, 2, 0, 0, 10, 4, 0, 0, 7, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 1, 0, 0, 5, 1, 0, 0, 10, 3, 0, 0, 7, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 2, 0, 0, 6, 2, 0, 0, 10, 4, 0, 0, 7, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def key (t : Bool) (j : J) := ids.getD (t.toNat * 512 + j.val) 99
def dot (i : Nat) := (List.zipWith (· * ·) weights (paths.getD i [])).sum
def amp (t : Bool) (j : J) := dot (key t j)
def goal (j : J) := Active.tag (pair j) && decide (j.val % 8 = 4)
theorem sums : ∀ i : Fin 47, dot i.val = totals.getD i.val 0 := by decide +kernel
theorem address : ∀ t : Bool, ∀ j : J, key t j < 47 ∧
    totals.getD (key t j) 0 = (if !t && goal j then 64151281991680 else 0) := by
  decide +kernel
theorem lifted (t : Bool) (j : J) :
    amp t j = (if !t && goal j then 64151281991680 else 0) := by
  have h := address t j
  unfold amp
  rw [show dot (key t j) = _ from sums ⟨key t j,h.1⟩]
  exact h.2

theorem click : support amp false ∧ ¬support amp true := by
  constructor
  · refine ⟨140, ?_⟩
    rw [lifted]
    decide +kernel
  · rintro ⟨j,h⟩
    exact h (by simp [lifted])

def shape (i : Fin 40) (j : J) (a b : ℚ) :=
  if i.val % 10 = 2 then
    if Third.goal j then a else if i.val / 10 % 2 = 1 ∧ goal j then b else 0
  else 0

-- Row relations and pivot independence are certified externally over the integers.
theorem classification (cut : Fin 40) (u v : J → Fin 1430 → ℚ) (b : J → J → ℚ)
    (rel : ∀ j i, u j i = shape cut j (u 137 i) (u 140 i) + ∑ k, b j k * v k i)
    (x : Fin 1430 → ℚ) (zero : ∀ k, ∑ i, v k i * x i = 0) (j : J) :
    ∑ i, u j i * x i = shape cut j (∑ i, u 137 i * x i) (∑ i, u 140 i * x i) := by
  have h : ∑ i, (∑ k, b j k * v k i) * x i = 0 := by
    simp only [Finset.sum_mul, mul_assoc]
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, zero, mul_zero, Finset.sum_const_zero]
  simp only [rel j, add_mul, Finset.sum_add_distrib, h, add_zero]
  unfold shape
  by_cases hc : cut.val % 10 = 2
  · by_cases ha : Third.goal j = true
    · simp [hc, ha]
    · by_cases hb : cut.val / 10 % 2 = 1 ∧ goal j = true
      · simp only [ite_eq_left hc, ite_eq_right ha, ite_eq_left hb]
      · simp only [ite_eq_left hc, ite_eq_right ha, ite_eq_right hb, zero_mul, Finset.sum_const_zero]
  · simp [hc]

theorem noUniform (i : Fin 40) (a b c : ℚ)
    (h : ∀ j, shape i j a b = if Active.tag (pair j) then c else 0) : c = 0 := by
  have z := h 136
  have off : Third.goal 136 = false ∧ goal 136 = false ∧ Active.tag (pair 136) = true := by
    decide +kernel
  simpa [shape, off.1, off.2.1, off.2.2] using z.symm

#print axioms lifted
#print axioms click
#print axioms classification
#print axioms noUniform
end Central

end Third

set_option autoImplicit false
namespace Cert_Signal
open ObeliskFundamental

def r_0_list : List Nat := [0, 0, 1, 1]
def r_0 (i : Fin 4) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 0, 1]
def q_0 (i : Fin 4) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨2, by decide +kernel⟩ : Fin 4)) (y := (⟨3, by decide +kernel⟩ : Fin 4)) rfl (by decide +kernel) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 1, 0, 1]
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 0, 1]
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨1, by decide +kernel⟩ : Fin 4)) (y := (⟨3, by decide +kernel⟩ : Fin 4)) rfl (by decide +kernel) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 1, 2, 3]
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 0, 1]
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_proved
end Cert_Signal
