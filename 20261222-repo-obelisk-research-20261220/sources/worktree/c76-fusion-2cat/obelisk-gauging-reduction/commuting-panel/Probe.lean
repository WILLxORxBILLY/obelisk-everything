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

namespace Panel
abbrev K := ZMod 4

def wave (z : K) : ℤ := if z = 0 then 1 else if z = 2 then -1 else 0
theorem flip : ∀ z, wave (z + 2) = -wave z := by decide +kernel
theorem double : ∀ z : K, z ≠ 0 → z = 2 ∨ z + z = 2 := by decide +kernel

variable {X Y : Type} [AddCommGroup X] [AddCommGroup Y] [Fintype X] [Fintype Y]
theorem vanish (f : X →+ K) (c : K) (h : ∃ x, f x ≠ 0) :
    ∑ x, wave (f x + c) = 0 := by
  obtain ⟨x,hx⟩ := h
  have htwo : ∃ t, f t = 2 := by
    rcases double _ hx with a|a
    · exact ⟨x,a⟩
    · exact ⟨x+x,by rw [map_add,a]⟩
  obtain ⟨t,ht⟩ := htwo
  have heq : (∑ x, wave (f x + c)) = ∑ x, -wave (f x + c) := by
    rw [← Equiv.sum_comp (Equiv.addRight t) (fun x => wave (f x + c))]
    apply Finset.sum_congr rfl
    intro i _
    change wave (f (i+t) + c) = _
    rw [map_add,ht,add_right_comm,flip]
  rw [Finset.sum_neg_distrib] at heq
  omega

-- X assigns Z/4 heights to the split loops. d is the difference across the join.
-- P(x,y) pairs the active signed sums with a history of powers on the i-axis.
def joined (P : X →+ Y →+ K) (d : X →+ K) (y : Y) :=
  ∀ x, d x = 0 → P x y = 0
def free (P : X →+ Y →+ K) (y : Y) := ∀ x, P x y = 0
theorem oddLift (P : X →+ Y →+ K) (d : X →+ K)
    (split : ∃ x, d x = 1) (same : ∀ y, joined P d y → free P y) :
    ∃ x, (∀ y, P x y = 0) ∧ d x + d x ≠ 0 := by
  classical
  by_contra! bad
  let v (x : X) (y : Y) := wave (P x y + (d x + d x))
  have hc (y : Y) : ∑ x, v x y = 0 := by
    let g : X →+ K := {
      toFun := fun x => P x y + (d x + d x)
      map_zero' := by simp
      map_add' := by intros; simp only [map_add,AddMonoidHom.add_apply]; abel }
    have h : ∃ x, g x ≠ 0 := by
      by_contra! e
      have j : joined P d y := by
        intro x hx
        simpa [g,hx] using e x
      obtain ⟨x,hx⟩ := split
      have r : (1:K)+1 ≠ 0 := by decide +kernel
      apply r
      simpa [g,hx,same y j x] using e x
    simpa [g,v] using vanish g 0 h
  have hz : (∑ x, ∑ y, v x y) = 0 := by rw [Finset.sum_comm];simp [hc]
  have hp : 0 < ∑ x, ∑ y, v x y := by
    apply Finset.sum_pos'
    · intro x _
      by_cases h : ∀ y, P x y = 0
      · simp [v,h,bad x h,wave]
      · push Not at h
        exact le_of_eq (vanish (P x) (d x + d x) h).symm
    · refine ⟨0,Finset.mem_univ _,?_⟩
      simp [v,wave,Fintype.card_pos]
  omega

-- B sends split loop heights to signed prefix sums. The area identity
-- P(x,Bz) = P(z,Bx) holds for closed oriented routing.
theorem twoAxes (P : X →+ Y →+ K) (d : X →+ K) (B : X →+ Y)
    (split : ∃ x, d x = 1)
    (area : ∀ x z, P x (B z) = P z (B x))
    (sameI : ∀ y, joined P d y → free P y)
    (sameJ : ∀ y, free P y → (∃ x, (∀ z, P x z = 0) ∧ y = B x) →
      ∃ w, d w = 0 ∧ (∀ z, P w z + P w z = 0) ∧ y + y = B w + B w) :
    ∃ u, d u + d u ≠ 0 ∧ (∀ z, P u z + P u z = 0) ∧ B u + B u = 0 := by
  obtain ⟨x,hx,hd⟩ := oddLift P d split sameI
  obtain ⟨w,hw,hp,hb⟩ := sameJ (B x) (fun z => (area z x).trans (hx (B z))) ⟨x,hx,rfl⟩
  refine ⟨x-w,by rw [map_sub,hw,sub_zero];exact hd,?_,?_⟩
  · intro z
    rw [map_sub,AddMonoidHom.sub_apply,hx,zero_sub,←neg_add,hp,neg_zero]
  · rw [map_sub,sub_add_sub_comm,hb,sub_self]

-- Every such odd vector gives a second coset of the joined offset kernel.
def valid (P : X →+ Y →+ K) (B : X →+ Y) (x : X) :=
  (∀ z, P x z + P x z = 0) ∧ B x + B x = 0
omit [Fintype X] [Fintype Y] in
theorem strict (P : X →+ Y →+ K) (d : X →+ K) (B : X →+ Y)
    (u : X) (hu : d u + d u ≠ 0) (v : valid P B u) :
    {x | valid P B x ∧ d x + d x = 0} ⊂ {x | valid P B x} := by
  exact ⟨fun _ h => h.1,fun h => hu (h v).2⟩

-- A turn exchanges adjacent blocks u,v. Signed counts are additive.
theorem turnArea (ux vx uz vz : K) :
    (vx*uz - ux*vz) = (ux+vx)*uz - ux*(uz+vz) := by ring
end Panel

#print axioms Panel.flip
#print axioms Panel.double
#print axioms Panel.vanish
#print axioms Panel.oddLift
#print axioms Panel.twoAxes
#print axioms Panel.strict
#print axioms Panel.turnArea
namespace Panel
abbrev G := Fin 8
def mul (g a : G) : Nat :=
  let x := g.val % 2
  let y := g.val / 2 % 2
  let u := a.val % 2
  let v := a.val / 2 % 2
  (x ^^^ u) + 2 * (y ^^^ v) + 4 * (g.val / 4 ^^^ a.val / 4 ^^^ x*u ^^^ y*v ^^^ y*u)
def pair (g h : G) : Bool :=
  decide (g.val % 4 = 0 ∨ h.val % 4 = 0 ∨ g.val % 4 = h.val % 4)
theorem commute : ∀ g h, pair g h = decide (mul g h = mul h g) := by decide +kernel
def panel (g h k : G) : Bool := pair g h && pair g k && pair h k
def axis (g : G) : Bool := decide (g.val % 4 < 2)
def center (g : G) : Bool := decide (g.val % 4 = 0)
def tip (g : G) : Bool := decide (g.val % 4 = 1)
def live (g h k : G) := tip g && axis h && !axis k
-- Four unnormalized path counts from the two independent contractions.
def raw (g h k : G) : ℤ :=
  16 * (if axis g && axis h && axis k then 16 else 0)
  - 4 * (if axis g && axis h then 64 else 0)
  - 4 * (if center g && axis h && axis k then 64 else 0)
  + (if center g && axis h then 256 else 0)
theorem factor : ∀ g h k, raw g h k = if live g h k then -256 else 0 := by decide +kernel
theorem repair : ∀ g h k, live g h k = (!panel g h k && tip g && axis h) := by decide +kernel
theorem dark : ∀ g h k, panel g h k → raw g h k = 0 := by
  intro g h k hp
  simp [factor,repair,hp]
theorem escape : raw 1 0 2 = -256 ∧ (raw 1 0 2 : ZMod 5) = 4 ∧
    (raw 1 0 2 : ZMod 3) = 2 := by decide +kernel
def size (f : G → G → G → Bool) : Nat :=
  ((List.finRange 8).map fun g => ((List.finRange 8).map fun h =>
     ((List.finRange 8).filter (f g h)).length).sum).sum
theorem census : size panel = 176 ∧ size live = 32 := by decide +kernel
def rate : ℚ := (size live : ℚ) * (-256 / (8192*4*4*8*2^3))^2
theorem rate_value : rate = 1 / 33554432 := by rw [rate,census.2];norm_num

-- A commuting history projects to a commuting prefix. A fixed surviving
-- prefix is a unit over the integers' fraction field and at both odd primes.
variable {T F : Type} [Field F]
def pref (u : T → F) (g h k : G) (t : T) : F := (raw g h k : F) * u t
theorem panelSplice (u : T → F) (g h k : G) (t : T) (p : panel g h k) :
    pref u g h k t = 0 := by simp [pref,dark g h k p]
theorem splice (u : T → F) (unit : (-256 : F) ≠ 0) :
    (∀ g h k t, pref u g h k t = 0) ↔ (∀ t, u t = 0) := by
  constructor
  · intro h t
    have e := h 1 0 2 t
    apply (mul_eq_zero.mp (show (-256 : F) * u t = 0 by simpa only [pref,escape.1,Int.cast_neg,Int.cast_ofNat] using e)).resolve_left unit
  · intro h g i k t
    simp [pref,h]
def gated (t : Bool) : ℚ := rate * BareContinuation.click t
theorem rates : gated false = 49521 / 2^54 ∧ gated true = 49265 / 2^54 ∧
    gated false - gated true = 1 / 2^46 := by
  obtain ⟨a,b,_⟩ := BareContinuation.normalizedRates
  norm_num [gated,rate_value,a,b]
theorem recovery : ∃ decode : {y // ∃ t, gated t = y} → Bool,
    ∀ t, decode ⟨gated t, t, rfl⟩ = t := by
  refine (Obelisk.recovery_iff_constant_on_fibres gated id).2 ?_
  intro a b h
  cases a <;> cases b <;> first | rfl | exfalso; norm_num [rates.1,rates.2.1] at h
end Panel

#print axioms Panel.commute
#print axioms Panel.factor
#print axioms Panel.repair
#print axioms Panel.dark
#print axioms Panel.escape
#print axioms Panel.census
#print axioms Panel.rate_value
#print axioms Panel.panelSplice
#print axioms Panel.splice
#print axioms Panel.rates
#print axioms Panel.recovery
namespace Panel
variable {X Y : Type} [AddCommGroup X] [AddCommGroup Y] [Fintype X] [Fintype Y]
open scoped Classical
noncomputable def weight (P : X →+ Y →+ K) (B : X →+ Y) (x : X) : ℤ :=
  if valid P B x then 1 else 0
noncomputable def together (P : X →+ Y →+ K) (d : X →+ K) (B : X →+ Y) (x : X) : ℤ :=
  if d x + d x = 0 then weight P B x else 0
omit [Fintype Y] in
theorem equalHalves (P : X →+ Y →+ K) (d : X →+ K) (B : X →+ Y)
    (u : X) (hu : d u + d u ≠ 0) (v : valid P B u) :
    (∑ x, weight P B x) = 2 * ∑ x, together P d B x := by
  have parity : ∀ a b : K, b + b ≠ 0 →
      ((a+b)+(a+b) = 0 ↔ a+a ≠ 0) := by decide +kernel
  have eq (x : X) : weight P B x = together P d B x + together P d B (x+u) := by
    have vx : valid P B (x+u) ↔ valid P B x := by
      unfold valid
      simp only [map_add,AddMonoidHom.add_apply,
        add_add_add_comm (P x _) (P u _) (P x _) (P u _),
        add_add_add_comm (B x) (B u) (B x) (B u),v.1,v.2,add_zero]
    unfold together weight
    simp only [map_add,parity _ _ hu,vx]
    by_cases h : d x + d x = 0 <;> simp [h]
  calc
    _ = ∑ x, (together P d B x + together P d B (x+u)) :=
      Finset.sum_congr rfl (fun x _ => eq x)
    _ = _ := by
      rw [Finset.sum_add_distrib,two_mul]
      exact congrArg _ (Equiv.sum_comp (Equiv.addRight u) (together P d B))
-- Counts use a common Z/4 lift for both binary offset sets.
-- The extra tag contributes the factor 4 on the split side.
theorem oneReflection (P : X →+ Y →+ K) (d : X →+ K) (B : X →+ Y)
    (split : ∃ x, d x = 1)
    (area : ∀ x z, P x (B z) = P z (B x))
    (sameI : ∀ y, joined P d y → free P y)
    (sameJ : ∀ y, free P y → (∃ x, (∀ z, P x z = 0) ∧ y = B x) →
      ∃ w, d w = 0 ∧ (∀ z, P w z + P w z = 0) ∧ y + y = B w + B w)
    (h : (↑(∑ x, together P d B x) : ZMod 5) ≠ 0) :
    let s := (4 * ∑ x, weight P B x : ℤ)
    let j := ∑ x, together P d B x
    s = 8*j ∧ (↑(4*j-s) : ZMod 5) ≠ 0 ∧ (↑(4*s-j) : ZMod 5) ≠ 0 := by
  obtain ⟨u,hu,hp,hb⟩ := twoAxes P d B split area sameI sameJ
  have eq := equalHalves P d B u hu ⟨hp,hb⟩
  have ar : ∀ a : ZMod 5, a ≠ 0 →
    4*a-4*(2*a) ≠ 0 ∧ 4*(4*(2*a))-a ≠ 0 := by decide +kernel
  dsimp only
  rw [eq]
  refine ⟨by ring,?_⟩
  push_cast at h ⊢
  exact ar _ h

-- Signed turn area before reduction to Z/4. Closed paths telescope.
theorem areaStep (ux vx uz vz : ℤ) :
    (vx*uz - vz*ux) - (ux*vz - uz*vx) = 2*((ux+vx)*uz-(uz+vz)*ux) := by ring
theorem areaSum {ι : Type} [Fintype ι] (a b δ : ι → ℤ)
    (closed : ∑ i, δ i = 0) (turn : ∀ i, δ i = 2 * (a i - b i)) :
    ∑ i, a i = ∑ i, b i := by
  simp_rw [turn] at closed
  rw [← Finset.mul_sum, Finset.sum_sub_distrib] at closed
  omega
end Panel

#print axioms Panel.equalHalves
#print axioms Panel.oneReflection
#print axioms Panel.areaStep
#print axioms Panel.areaSum
namespace Panel
def two (g h : G) : ℤ :=
  16 * (if axis g && axis h then 16 else 0)
  - 4 * (if axis h then 64 else 0)
  - 4 * (if axis g && center h then 64 else 0)
  + (if center h then 256 else 0)
theorem productLaw : ∀ g h, two g h = if !axis g && tip h then -256 else 0 := by decide +kernel
theorem minimumEscape : (∀ g h, pair g h → two g h = 0) ∧ two 2 1 = -256 ∧
    (two 2 1 : ZMod 5) = 4 ∧ (two 2 1 : ZMod 3) = 2 := by decide +kernel
def pairs (f : G → G → Bool) :=
  ((List.finRange 8).map fun g => ((List.finRange 8).filter (f g)).length).sum
theorem counts : pairs pair = 40 ∧ pairs (fun g h => !axis g && tip h) = 8 := by decide +kernel
def success : ℚ := (8 : ℚ) * (-256 / (8192*16*4))^2
theorem joint : success = 1/2^19 ∧ success * BareContinuation.click false = 49521/2^48 ∧
    success * BareContinuation.click true = 49265/2^48 ∧
    success * (BareContinuation.click false - BareContinuation.click true) = 1/2^40 := by
  obtain ⟨a,b,_⟩ := BareContinuation.normalizedRates
  norm_num [success,a,b]
variable {T F : Type} [Field F]
def gate (u : T → F) (g h : G) (t : T) : F := (two g h : F) * u t
theorem reduce (u : T → F) (unit : (-256 : F) ≠ 0) :
    (∀ g h t, pair g h → gate u g h t = 0) ∧
    ((∀ g h t, gate u g h t = 0) ↔ (∀ t, u t = 0)) := by
  refine ⟨fun g h t p => by simp [gate,minimumEscape.1 g h p],?_,?_⟩
  · intro h t
    have e : (-256 : F) * u t = 0 := by
      simpa only [gate,minimumEscape.2.1,Int.cast_neg,Int.cast_ofNat] using h 2 1 t
    exact (mul_eq_zero.mp e).resolve_left unit
  · intro h g i t
    simp [gate,h]

-- Three single-return preparations at the very same cut (0,4,2).
abbrev Tri := Fin 3
def mark (g : G) : Tri := if center g then 0 else if tip g then 1 else 2
def brick (s : Tri) (g : G) : ℤ :=
  if s = 0 then (if center g then 64 else 0)
  else if s = 1 then 4*(if axis g then 16 else 0) - (if center g then 64 else 0)
  else 4*(if axis g then 1024 else 0) - 4096
theorem disjoint : ∀ s g, ((brick s g : ZMod 5) ≠ 0 ↔ mark g = s) ∧
    (brick s g ≠ 0 ↔ mark g = s) := by decide +kernel
local instance : Fact (Nat.Prime 5) := ⟨by decide +kernel⟩
def readout {n : ℕ} (s : Fin n → Tri) (g : Fin n → G) : ZMod 5 :=
  ∏ i, (brick (s i) (g i) : ZMod 5)
theorem cylinder {n : ℕ} (s : Fin n → Tri) (g : Fin n → G) :
    readout s g ≠ 0 ↔ (fun i => mark (g i)) = s := by
  rw [readout,Finset.prod_ne_zero_iff,funext_iff]
  simp only [Finset.mem_univ,true_implies,(disjoint _ _).1]
theorem exponential {n : ℕ} {J : Type} [Fintype J] (p : J → Fin n → G)
    (hits : ∀ s, ∃ j, readout s (p j) ≠ 0) : 3^n ≤ Fintype.card J := by
  have h : Function.Surjective (fun j i => mark (p j i)) := by
    intro s
    obtain ⟨j,hj⟩ := hits s
    exact ⟨j,(cylinder _ _).mp hj⟩
  simpa [Tri] using Fintype.card_le_of_surjective _ h
def rep (s : Tri) : G := ⟨s.val,by omega⟩
theorem optimal {n : ℕ} (s : Fin n → Tri) :
    readout s (fun i => rep (s i)) ≠ 0 := by
  rw [cylinder]
  exact funext (fun i => (show ∀ j, mark (rep j) = j by decide +kernel) (s i))
-- Mask convention: the least significant bit is +1.
def atlas : List Nat := [1,17,34,50,51,204,238,254,255]
theorem transversal : ∀ m ∈ atlas, ∃ j : Tri, m.testBit (rep j).val = true := by
  simp only [atlas,List.forall_mem_cons,List.not_mem_nil,IsEmpty.forall_iff,forall_const,and_true]
  decide +kernel
theorem upper {n : ℕ} (row : Fin n → G → ZMod 5)
    (ok : ∀ i, ∃ m ∈ atlas, ∀ g, (row i g ≠ 0 ↔ m.testBit g.val = true)) :
    ∃ s : Fin n → Tri, (∏ i, row i (rep (s i))) ≠ 0 := by
  have f (i : Fin n) : ∃ j, row i (rep j) ≠ 0 := by
    obtain ⟨m,hm,e⟩ := ok i
    obtain ⟨j,hj⟩ := transversal _ hm
    exact ⟨j,(e _).mpr hj⟩
  obtain ⟨s,hs⟩ := Classical.axiomOfChoice f
  exact ⟨s,Finset.prod_ne_zero_iff.mpr fun i _ => hs i⟩
end Panel
namespace Panel
theorem twoRepair : ∀ g h, (!axis g && tip h) = (!pair g h && tip h) := by decide +kernel
theorem sharpRecovery : ∃ decode : {y // ∃ t, success * BareContinuation.click t = y} → Bool,
    ∀ t, decode ⟨success * BareContinuation.click t, t, rfl⟩ = t := by
  refine (Obelisk.recovery_iff_constant_on_fibres (fun t => success * BareContinuation.click t) id).2 ?_
  intro a b h
  cases a <;> cases b <;> first | rfl | exfalso; norm_num [joint.2.1,joint.2.2.1] at h
end Panel

#print axioms Panel.productLaw
#print axioms Panel.minimumEscape
#print axioms Panel.counts
#print axioms Panel.joint
#print axioms Panel.reduce
#print axioms Panel.disjoint
#print axioms Panel.cylinder
#print axioms Panel.exponential
#print axioms Panel.optimal
#print axioms Panel.transversal
#print axioms Panel.upper
#print axioms Panel.twoRepair
#print axioms Panel.sharpRecovery
namespace Panel
-- 0 is the centre and also means no pending noncentral draw.
-- Count one sign comparison when a pending tag is matched.
def bits (p : Tri) : List Tri → ℕ
  | [] => 0
  | a :: l => if p ≠ 0 ∧ a = p then bits 0 l + 1 else bits a l
def patterns (n : ℕ) (p : Tri) :=
  ∑ v : Fin n → Tri, 2 ^ bits p (List.ofFn v)
theorem next (n : ℕ) (p : Tri) : patterns (n+1) p =
    ∑ a : Tri, if p ≠ 0 ∧ a = p then 2 * patterns n 0 else patterns n a := by
  unfold patterns
  rw [← Equiv.sum_comp (Fin.consEquiv (fun _ : Fin (n+1) => Tri))]
  rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro a _
  change (∑ v : Fin n → Tri, 2 ^ bits p (List.ofFn (Fin.cons a v : Fin (n+1) → Tri))) = _
  by_cases h : p ≠ 0 ∧ a = p
  · simp [List.ofFn_succ,bits,h,Finset.mul_sum,pow_succ,mul_comm]
  · simp [List.ofFn_succ,bits,h]
theorem state (n : ℕ) :
    patterns (n+1) 0 = patterns n 0 + patterns n 1 + patterns n 2 ∧
    patterns (n+1) 1 = 3*patterns n 0 + patterns n 2 ∧
    patterns (n+1) 2 = 3*patterns n 0 + patterns n 1 := by
  rw [next,next n 1,next n 2]
  simp [Tri,Fin.sum_univ_succ]
  omega
theorem recurrence (n : ℕ) :
    patterns (n+2) 0 = 2 * patterns (n+1) 0 + 5 * patterns n 0 := by
  obtain ⟨a,b,c⟩ := state n
  have h := (state (n+1)).1
  rw [h,b,c,a]
  ring
theorem initial : patterns 0 0 = 1 ∧ patterns 1 0 = 3 := by
  rw [(state 0).1]
  simp [patterns,bits]
abbrev Code (n : ℕ) := Σ v : Fin n → Tri, Fin (2 ^ bits 0 (List.ofFn v))
theorem lowerPanel {n : ℕ} {J : Type} [Fintype J] (p : J → Fin n → G)
    (record : (Fin n → G) → Code n) (hits : ∀ s, ∃ j, record (p j) = s) :
    patterns n 0 ≤ Fintype.card J := by
  have h : Function.Surjective (fun j => record (p j)) := hits
  simpa [Code,patterns,Fintype.card_sigma] using Fintype.card_le_of_surjective _ h
-- Each of four coherent two-draw preparations keeps just one sign relation.
def mask (m : ℕ) (g h : G) := m.testBit (8*g.val+h.val)
def rel (a : Tri) (neg : Bool) (g h : G) :=
  mark g == a && mark h == a && g.val % 4 == h.val % 4 &&
    (decide (g.val / 4 ≠ h.val / 4) == neg)
def diff (m k : ℕ) (g h : G) : ℤ :=
  (if mask m g h then 1 else 0) - (if mask k g h then 1 else 0)
theorem signs : ∀ g h,
    diff 35253091566081 68719476737 g h = (if rel 1 false g h then 1 else 0) ∧
    diff 2267742740481 68719476737 g h = (if rel 1 true g h then 1 else 0) ∧
    diff 35253091566081 9241421688590303745 g h = (if rel 2 false g h then -1 else 0) ∧
    diff 2267742740481 577588922104684545 g h = (if rel 2 true g h then -1 else 0) := by
  decide +kernel
end Panel

#print axioms Panel.next
#print axioms Panel.state
#print axioms Panel.recurrence
#print axioms Panel.initial
#print axioms Panel.lowerPanel
#print axioms Panel.signs


set_option autoImplicit false
namespace Cert_Panel
open ObeliskFundamental

def r_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1]
def r_0 (i : Fin 12) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0]
def q_0 (i : Fin 12) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide +kernel⟩ : Fin 12)) (y := (⟨6, by decide +kernel⟩ : Fin 12)) rfl (by decide +kernel) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 4, 4, 5, 5, 6]
def r_1 (i : Fin 12) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0]
def q_1 (i : Fin 12) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 1, 0, 1, 2, 3, 3, 4, 5, 4, 5, 6]
def r_2 (i : Fin 12) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0]
def q_2 (i : Fin 12) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨5, by decide +kernel⟩ : Fin 12)) (y := (⟨6, by decide +kernel⟩ : Fin 12)) rfl (by decide +kernel) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 1, 2, 3, 0, 1, 3, 4, 5, 6, 7, 6]
def r_3 (i : Fin 12) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0]
def q_3 (i : Fin 12) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨3, by decide +kernel⟩ : Fin 12)) (y := (⟨6, by decide +kernel⟩ : Fin 12)) rfl (by decide +kernel) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 0, 1, 2, 3, 7]
def r_4 (i : Fin 12) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0]
def q_4 (i : Fin 12) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

#print axioms j_0_covers_refuted
#print axioms j_1_covers_proved
#print axioms j_2_covers_refuted
#print axioms j_3_covers_refuted
#print axioms j_4_covers_proved
end Cert_Panel
