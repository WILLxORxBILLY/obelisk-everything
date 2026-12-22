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





/-!
A marking is a Boolean test on required distinctions W. Its admissibility
can come from endpoint cuts, parity equations, or another XOR-closed family.
Admissibility is about descriptions, never closure of physical occurrences.
-/

set_option autoImplicit false
namespace CriticalCover

variable {W I : Type} {U : (W → Bool) → Prop} {d : ℕ}

def Closed (U : (W → Bool) → Prop) : Prop :=
  ∀ a b, U a → U b → U (fun w => xor (a w) (b w))

def col (m : I → W → Bool) (w : W) : I → Bool := fun i => m i w
def blank (I : Type) : I → Bool := fun _ => false

def Valid (U : (W → Bool) → Prop) (m : I → W → Bool) : Prop := ∀ i, U (m i)
def Covers (m : I → W → Bool) : Prop := ∀ w, col m w ≠ blank I

/-- d is a lower bound on the number of bits. We exhibit a cover separately. -/
def Lower (U : (W → Bool) → Prop) (d : ℕ) : Prop :=
  ∀ (J : Type) [Fintype J] (n : J → W → Bool), Valid U n → Covers n → d ≤ Fintype.card J

/-- Eliminate bit j after adding it into each other bit marked by v. -/
def project (v : I → Bool) (j : I) (x : I → Bool) : {i : I // i ≠ j} → Bool :=
  fun i => if v i then xor (x i) (x j) else x i

def reduceBy (m : I → W → Bool) (v : I → Bool) (j : I) :
    {i : I // i ≠ j} → W → Bool := fun i w => project v j (col m w) i

theorem valid_reduction {m : I → W → Bool} (h : Closed U) (hm : Valid U m)
    (v : I → Bool) (j : I) : Valid U (reduceBy m v j) := by
  intro i
  unfold reduceBy project col
  cases v i.val
  · exact hm i.val
  · exact h _ _ (hm i.val) (hm j)

theorem pivot {v : I → Bool} (hv : v ≠ blank I) : ∃ j, v j = true := by
  by_contra h
  apply hv
  funext i
  exact Bool.eq_false_iff.mpr (fun hi => h ⟨i,hi⟩)

/-- Pointwise quantitative statement. The new misses are exactly the old v's. -/
theorem exact_loss {m : I → W → Bool} (hc : Covers m) {v : I → Bool}
    {j : I} (hj : v j = true) (w : W) :
    col (reduceBy m v j) w = blank _ ↔ col m w = v := by
  constructor
  · intro h
    have bit (i : I) : col m w i = (v i && col m w j) := by
      by_cases eq : i = j
      · rw [eq,hj,Bool.true_and]
      have hi : (if v i then xor (col m w i) (col m w j) else col m w i) = false :=
        congrFun h ⟨i,eq⟩
      revert hi
      cases v i <;> cases col m w i <;> cases col m w j <;> decide +kernel
    cases e : col m w j with
    | false =>
      exfalso
      apply hc w
      funext i
      rw [bit i,e,Bool.and_false]
      rfl
    | true =>
      funext i
      rw [bit i,e,Bool.and_true]
  · intro eq
    funext i
    change project v j (col m w) i = false
    rw [eq]
    unfold project
    rw [hj]
    cases v i.val <;> rfl

theorem keep {m : I → W → Bool} (hc : Covers m) {v : I → Bool}
    {j : I} (hj : v j = true) (absent : ¬∃ w, col m w = v) :
    Covers (reduceBy m v j) :=
  fun w eq => absent ⟨w, (exact_loss hc hj w).mp eq⟩

/-- At the minimum bit width, every nonzero column occurs. W need not be finite. -/
theorem saturation [Fintype I] {m : I → W → Bool} (h : Closed U)
    (lo : Lower U (Fintype.card I)) (hm : Valid U m) (hc : Covers m)
    (v : I → Bool) (hv : v ≠ blank I) : ∃ w, col m w = v := by
  classical
  obtain ⟨j,hj⟩ := pivot hv
  by_contra absent
  have bad := lo _ _ (valid_reduction h hm v j) (keep hc hj absent)
  exact (Nat.not_le_of_gt (Fintype.card_subtype_lt (p := fun i => i ≠ j)
    (x := j) (fun ne => ne rfl))) bad

section Finite
variable [Fintype W] [Fintype I] [DecidableEq I]

def reports (m : I → W → Bool) : Finset (I → Bool) := Finset.univ.image (col m)

def count (m : I → W → Bool) (v : I → Bool) : ℕ :=
  (Finset.univ.filter (fun w => col m w = v)).card

/-- If one fewer marking always misses at least t sites, every nonzero
report in the present cover occurs at least t times. -/
theorem multiplicity {m : I → W → Bool} (h : Closed U)
    (hm : Valid U m) (hc : Covers m) {t : ℕ}
    (loss : ∀ (J : Type) [Fintype J] [DecidableEq J] (a : J → W → Bool),
      Fintype.card J = Fintype.card I - 1 → Valid U a → t ≤ count a (blank J))
    (v : I → Bool) (hv : v ≠ blank I) : t ≤ count m v := by
  obtain ⟨j,hj⟩ := pivot hv
  have size : Fintype.card {i : I // i ≠ j} = Fintype.card I - 1 := by
    simpa only [Fintype.card_subtype_eq] using
      Fintype.card_subtype_compl (fun i : I => i = j)
  have q := loss _ _ size (valid_reduction h hm v j)
  have e : count (reduceBy m v j) (blank _) = count m v :=
    congrArg Finset.card (Finset.filter_congr (fun w _ => exact_loss hc hj w))
  exact e ▸ q

theorem upper {m : I → W → Bool} (hc : Covers m) :
    (reports m).card + 1 ≤ 2 ^ Fintype.card I := by
  have hz : blank I ∉ reports m := by
    intro eq
    obtain ⟨w,_,e⟩ := Finset.mem_image.mp eq
    exact hc w e
  rw [← Finset.card_insert_of_notMem hz]
  simpa only [Fintype.card_fun, Fintype.card_bool] using
    Finset.card_le_univ (insert (blank I) (reports m))

/-- Even a nonminimal description must use at least 2^d - 1 distinct reports. -/
theorem every_width (h : Closed U) (lo : Lower U d)
    {m : I → W → Bool} (hm : Valid U m) (hc : Covers m) :
    2 ^ d ≤ (reports m).card + 1 := by
  generalize en : Fintype.card I = n
  induction n using Nat.strong_induction_on generalizing I with
  | ind n ih =>
    by_cases full : ∀ v : I → Bool, v ≠ blank I → ∃ w, col m w = v
    · have eq : insert (blank I) (reports m) = Finset.univ := by
        apply Finset.eq_univ_of_forall
        intro v
        by_cases z : v = blank I
        · exact Finset.mem_insert.mpr (.inl z)
        obtain ⟨w,ew⟩ := full v z
        exact Finset.mem_insert.mpr (.inr (Finset.mem_image.mpr ⟨w,Finset.mem_univ _,ew⟩))
      have count := Finset.card_insert_le (blank I) (reports m)
      rw [eq,Finset.card_univ,Fintype.card_fun,Fintype.card_bool] at count
      exact le_trans (Nat.pow_le_pow_right (by decide +kernel) (lo I m hm hc)) count
    · obtain ⟨v,hv⟩ := not_forall.mp full
      obtain ⟨nz,absent⟩ := not_imp.mp hv
      obtain ⟨j,hj⟩ := pivot nz
      have lt : Fintype.card {i : I // i ≠ j} < n := by
        rw [← en]
        exact Fintype.card_subtype_lt (x := j) (fun ne => ne rfl)
      have small := ih _ lt (valid_reduction h hm v j) (keep hc hj absent) rfl
      have eq : reports (reduceBy m v j) = (reports m).image (project v j) := by
        unfold reports
        rw [Finset.image_image]
        rfl
      rw [eq] at small
      exact le_trans small (Nat.add_le_add_right Finset.card_image_le 1)

theorem exact_minimum (h : Closed U) (lo : Lower U (Fintype.card I))
    {m : I → W → Bool} (hm : Valid U m) (hc : Covers m) :
    (reports m).card + 1 = 2 ^ Fintype.card I :=
  Nat.le_antisymm (upper hc) (every_width h lo hm hc)

end Finite
end CriticalCover

#print axioms CriticalCover.exact_loss
#print axioms CriticalCover.saturation
#print axioms CriticalCover.multiplicity
#print axioms CriticalCover.every_width
#print axioms CriticalCover.exact_minimum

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

#print axioms Imbalance.local_charge
#print axioms Imbalance.threshold
#print axioms Imbalance.exceptional
#print axioms Imbalance.matched
#print axioms Imbalance.telescope
#print axioms Imbalance.vacuum
#print axioms Imbalance.thin_zero
#print axioms Imbalance.all_depth
#print axioms Imbalance.sharp

namespace ExactCode
def decode : Array ℕ := #[0, 9, 10, 0, 12, 0, 0, 0, 0, 9, 10, 3, 12, 0, 6, 15, 0, 9, 10, 0, 12, 5, 6, 31, 0, 9, 10, 3, 12, 5, 0, 47]
def sub : Array ℕ := #[0, 130, 136, 10, 160, 34, 40, 170, 204, 78, 68, 198, 108, 238, 228, 102, 240, 114, 120, 250, 80, 210, 216, 90, 60, 190, 180, 54, 156, 30, 20, 150]
def base : Array ℕ := #[0, 3, 9, 3, 33, 3, 9, 15, 90, 0, 6, 0, 0, 3, 0, 0, 102, 0, 0, 3, 18, 0, 0, 0, 90, 3, 0, 0, 0, 0, 6, 0]
def exampleOf : Array ℕ := #[0, 6, 18, 24, 66, 72, 96, 102, 90, 105]
def b (x i : ℕ) := (x.testBit i).toNat
def valid (x : ℕ) : Prop :=
  x < 256 ∧ b x 0+b x 2+b x 4+b x 6 = b x 1+b x 3+b x 5+b x 7
instance (x : ℕ) : Decidable (valid x) := by unfold valid; infer_instance
def diff (x j k : ℕ) := (x.testBit j ^^ x.testBit k).toNat
def parity (x : ℕ) := diff x 0 1 + 2*diff x 2 3 + 4*diff x 4 5
def five (x : ℕ) := parity x + 8*diff x 0 2 + 16*diff x 0 4
def response (x : ℕ) := parity x + 8*diff x 6 7 +
   (if x = 90 ∨ x = 165 then 16 else 0) + (if x = 105 ∨ x = 150 then 32 else 0)
theorem table : ∀ x : Fin 256, valid x → five x < 32 ∧ decode[five x]! = response x := by
  decide +kernel
abbrev Word8 := {x : ℕ // valid x}
theorem recover :
    ∃ d : {r // ∃ x : Word8, five x = r} → ℕ, ∀ x : Word8, d ⟨five x,x,rfl⟩ = response x := by
  refine ⟨fun k => decode[k.val]!, fun x => ?_⟩
  exact (table ⟨x,x.property.1⟩ x.property).2

theorem table10 : ∀ i j : Fin 10, valid exampleOf[i.val]! ∧
    (response exampleOf[i.val]! = response exampleOf[j.val]! → i = j) := by decide +kernel
theorem collisions : ∀ k : Fin 32, k.val ≠ 0 →
    let a := base[k.val]!
    let z := a ^^^ sub[k.val]!
    valid a ∧ valid z ∧ response a ≠ response z := by decide +kernel
theorem linearset : ∀ i j : Fin 32, i ≠ j →
    let k := i.val ^^^ j.val
    k < 32 ∧ k ≠ 0 ∧ sub[i.val]! ^^^ sub[j.val]! = sub[k]! := by decide +kernel

def distinguishes {C : Type} (r : ℕ → C) : Prop :=
  ∀ x y, valid x → valid y → r x = r y → response x = response y
theorem unrestricted {C : Type} [Fintype C] (r : ℕ → C) (h : distinguishes r) :
    10 ≤ Fintype.card C := by
  have inj : Function.Injective (fun i : Fin 10 => r exampleOf[i.val]!) := by
    intro i j eq
    exact (table10 i j).2 (h _ _ (table10 i j).1 (table10 j i).1 eq)
  simpa using Fintype.card_le_of_injective _ inj

theorem exponential {C : Type} [Fintype C] (r : ℕ → C) (h : distinguishes r)
    (lin : ∀ x y z, r x = r y → r z = r (z ^^^ (x ^^^ y))) :
    2^5 ≤ Fintype.card C := by
  have inj : Function.Injective (fun i : Fin 32 => r sub[i.val]!) := by
    intro i j eq
    by_contra ne
    obtain ⟨lt,nz,he⟩ := linearset i j ne
    obtain ⟨ha,hz,hd⟩ := collisions ⟨_,lt⟩ nz
    apply hd
    apply h _ _ ha hz
    change r base[i.val ^^^ j.val]! = r (base[i.val ^^^ j.val]! ^^^ sub[i.val ^^^ j.val]!)
    rw [←he]
    exact lin _ _ _ eq
  simpa using Fintype.card_le_of_injective _ inj

theorem xor_rule {k : ℕ} (r : ℕ → Fin k → Bool)
    (lin : ∀ a b j, r (a ^^^ b) j = (r a j ^^ r b j)) (h : distinguishes r) : 5 ≤ k := by
  have n := exponential r h (by
    intro a b z he
    funext j
    rw [lin,lin,he]
    simp)
  rw [Fintype.card_fun,Fintype.card_bool,Fintype.card_fin] at n
  exact (Nat.pow_le_pow_iff_right (by decide +kernel : 1 < 2)).mp n

open CriticalCover
-- Saturation on all required differences follows from the shared Obelisk lemma.
theorem alphabet {W : Type} [Fintype W] {U : (W → Bool) → Prop}
    (cl : Closed U) (lo : Lower U (Fintype.card (Fin 5)))
    {m : Fin 5 → W → Bool} (hm : Valid U m) (hc : Covers m) :
    (reports m).card + 1 = 32 := by
  simpa using CriticalCover.exact_minimum cl lo hm hc
end ExactCode

#print axioms ExactCode.table
#print axioms ExactCode.recover
#print axioms ExactCode.table10
#print axioms ExactCode.collisions
#print axioms ExactCode.linearset
#print axioms ExactCode.unrestricted
#print axioms ExactCode.exponential
#print axioms ExactCode.xor_rule
#print axioms ExactCode.alphabet

namespace Channel
open Imbalance
-- Integer C4 coordinate change of sum of oriented e-coordinate over one cut.
theorem cyctile (a : Window) (n : ℤ) (h : admissible a) :
    (n * d a - 2 * localBit a (decide (n % 2 = 1))) % 4 = 0 := by
  have hh : d a = 2 * (d a / 2) := by
    unfold admissible at h
    unfold d
    omega
  have hn : n = n%2 + 2*(n/2) := by omega
  have he : n*d a = (n%2)*(2*(d a/2)) + 4*((n/2)*(d a/2)) := by
    calc
      n*d a = (n%2+2*(n/2))*(2*(d a/2)) := congrArg₂ (· * ·) hn hh
      _ = _ := by ring
  rw [he]
  rcases (show n%2 = 0 ∨ n%2 = 1 by omega) with hz|hz <;>
    simp [hz,localBit]

theorem along (xs : List (Window × ℤ)) (h : ∀ z ∈ xs, admissible z.1) :
    ((xs.map fun z => z.2 * d z.1).sum -
      2 * (xs.map fun z => localBit z.1 (decide (z.2 % 2 = 1))).sum) % 4 = 0 := by
  induction xs with
  | nil => rfl
  | cons z xs ih =>
    have t := cyctile z.1 z.2 (h z (by simp))
    have u := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons,List.sum_cons]
    omega

theorem abelian (xs : List (Window × ℤ)) (h : ∀ z ∈ xs, admissible z.1)
    (closed : (xs.map fun z => z.2 * d z.1).sum % 4 = 0) :
    (xs.map fun z => localBit z.1 (decide (z.2 % 2 = 1))).sum % 2 = 0 := by
  have w := along xs h
  omega

-- Lower subspaces for a forward obstruction. No transitivity or group
-- assumption on the operations is used.
variable {V A : Type} [Preorder V]
theorem forward (f : V → A → V) (mon : ∀ a, Monotone (fun s => f s a))
    (family : Set V) (stable : ∀ s ∈ family, ∀ a, ∃ u ∈ family, u ≤ f s a)
    (s : V) (init : ∃ b ∈ family, b ≤ s) (w : List A) :
    ∃ b ∈ family, b ≤ w.foldl f s := by
  induction w generalizing s with
  | nil => exact init
  | cons a w ih =>
    obtain ⟨b,hb,le⟩ := init
    obtain ⟨u,hu,h⟩ := stable b hb a
    exact ih (f s a) ⟨u,hu,h.trans (mon a le)⟩

theorem unbounded (f : V → A → V) (mon : ∀ a, Monotone (fun s => f s a))
    (family : Set V) (stable : ∀ s ∈ family, ∀ a, ∃ u ∈ family, u ≤ f s a)
    (s k : V) (init : ∃ b ∈ family, b ≤ s) (live : ∀ b ∈ family, ¬ b ≤ k)
    (w : List A) : ¬ w.foldl f s ≤ k := by
  obtain ⟨b,hb,le⟩ := forward f mon family stable s init w
  exact fun h => live b hb (le.trans h)
open BareContinuation
def sectors : Array (ℤ × ℤ × ℤ × ℤ) := #[(18368, 0, 0, 0), (18368, 0, 0, 0), (14400, 0, 0, 0), (14400, 0, 0, 0), (18368, 0, 0, 0), (18368, 0, 0, 0), (14400, 0, 0, 0), (14400, 0, 0, 0), (-64, 0, 0, 0), (-64, 0, 0, 0), (64, 16384, 0, 0), (64, 16384, 0, 0), (-64, 0, 0, 0), (-64, 0, 0, 0), (64, 16384, 0, 0), (64, 16384, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (16320, 0, 0, 0), (16320, 0, 0, 0), (16448, 0, 0, 0), (16448, 0, 0, 0), (16320, 0, 0, 0), (16320, 0, 0, 0), (16448, 0, 0, 0), (16448, 0, 0, 0), (-64, 0, 0, 0), (-64, 0, 0, 0), (64, 16384, 0, 0), (64, 16384, 0, 0), (-64, 0, 0, 0), (-64, 0, 0, 0), (64, 16384, 0, 0), (64, 16384, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0), (0, 0, 0, 0)]
theorem localizes : ∀ i : Fin 64,
    let (a,b,c,d) := sectors[i.val]!
    c = 0 ∧ d = 0 ∧ rawNum false i = a+b ∧ rawNum true i = a-b ∧
    (b ≠ 0 ↔ exception i = true) := by decide +kernel
end Channel

#print axioms Channel.cyctile
#print axioms Channel.along
#print axioms Channel.abelian
#print axioms Channel.forward
#print axioms Channel.unbounded
#print axioms Channel.localizes



set_option autoImplicit false
namespace Cert_Offset
open ObeliskFundamental

def r_0_list : List Nat := [0, 0, 3, 3, 0, 0, 5, 6, 6, 5, 5, 6, 6, 5, 0, 0, 3, 3, 0, 0, 9, 10, 10, 9, 15, 12, 12, 15, 15, 12, 12, 9, 10, 10, 9, 9, 10, 10, 9, 12, 12, 15, 15, 12, 12, 15, 9, 10, 10, 9, 0, 0, 3, 3, 0, 0, 5, 6, 6, 5, 5, 6, 6, 5, 0, 0, 3, 3, 0, 0]
def r_0 (i : Fin 70) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0, 4, 5, 5, 4, 6, 7, 7, 8, 9, 7, 7, 4, 5, 5, 4, 4, 5, 5, 4, 7, 7, 9, 8, 7, 7, 6, 4, 5, 5, 4, 0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0]
def q_0 (i : Fin 70) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨24, by decide +kernel⟩ : Fin 70)) (y := (⟨27, by decide +kernel⟩ : Fin 70)) rfl (by decide +kernel) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 1, 2, 2, 1, 0, 3, 4, 5, 6, 6, 5, 4, 3, 0, 1, 2, 2, 1, 0, 7, 8, 9, 10, 11, 12, 13, 14, 14, 13, 12, 7, 8, 9, 10, 10, 9, 8, 7, 12, 13, 14, 14, 13, 12, 11, 10, 9, 8, 7, 0, 1, 2, 2, 1, 0, 3, 4, 5, 6, 6, 5, 4, 3, 0, 1, 2, 2, 1, 0]
def r_1 (i : Fin 70) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0, 4, 5, 5, 4, 6, 7, 7, 8, 9, 7, 7, 4, 5, 5, 4, 4, 5, 5, 4, 7, 7, 9, 8, 7, 7, 6, 4, 5, 5, 4, 0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0]
def q_1 (i : Fin 70) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨27, by decide +kernel⟩ : Fin 70)) (y := (⟨28, by decide +kernel⟩ : Fin 70)) rfl (by decide +kernel) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 1, 2, 3, 0, 1, 4, 5, 6, 4, 4, 6, 5, 4, 1, 0, 3, 2, 1, 0, 7, 8, 9, 7, 10, 11, 12, 13, 10, 11, 12, 14, 9, 8, 14, 14, 8, 9, 14, 12, 11, 10, 13, 12, 11, 10, 7, 9, 8, 7, 0, 1, 2, 3, 0, 1, 4, 5, 6, 4, 4, 6, 5, 4, 1, 0, 3, 2, 1, 0]
def r_2 (i : Fin 70) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0, 4, 5, 5, 4, 6, 7, 7, 8, 9, 7, 7, 4, 5, 5, 4, 4, 5, 5, 4, 7, 7, 9, 8, 7, 7, 6, 4, 5, 5, 4, 0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0]
def q_2 (i : Fin 70) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨24, by decide +kernel⟩ : Fin 70)) (y := (⟨28, by decide +kernel⟩ : Fin 70)) rfl (by decide +kernel) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0]
def r_3 (i : Fin 70) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0, 4, 5, 5, 4, 6, 7, 7, 8, 9, 7, 7, 4, 5, 5, 4, 4, 5, 5, 4, 7, 7, 9, 8, 7, 7, 6, 4, 5, 5, 4, 0, 0, 1, 1, 0, 0, 2, 3, 3, 2, 2, 3, 3, 2, 0, 0, 1, 1, 0, 0]
def q_3 (i : Fin 70) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
end Cert_Offset
