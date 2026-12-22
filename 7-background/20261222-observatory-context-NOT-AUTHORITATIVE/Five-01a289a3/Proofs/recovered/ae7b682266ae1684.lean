import Obelisk.Recovery
import Obelisk.Readings.Dynamics.Divisible
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace WeakSync
noncomputable section
abbrev P := ℝ × ℝ
def Disk (z : P) := z.1^2 + z.2^2 ≤ 1
def slack (z : P) := 1 - z.1^2 - z.2^2
def rot (z : P) : P := ((3*z.1-4*z.2)/5,(4*z.1+3*z.2)/5)
def back (z : P) : P := ((3*z.1+4*z.2)/5,(-4*z.1+3*z.2)/5)
def test (d : ℝ) (z : P) : P :=
  ((5*z.1+d)/(5+d*z.1),3*z.2/(5+d*z.1))
def response (z : P) := ((5+4*z.1)/10,(5+4*(rot z).1)/10)

theorem separate : Function.Injective response := by
  intro a b h
  have x := congrArg Prod.fst h
  have y := congrArg Prod.snd h
  simp only [response,rot] at x y
  exact Prod.ext (by linarith) (by linarith)

theorem repair {X Y : Type} (f : X → Y) (state : X → P) :
    (∃ g : {y // ∃ x, f x = y} → P, ∀ x, g ⟨f x,x,rfl⟩ = response (state x)) ↔
    ∀ a b, f a = f b → state a = state b := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h a b e => separate (h a b e),fun h a b e => congrArg response (h a b e)⟩

theorem denom (d : ℝ) (hd : d^2 = 16) (z : P) (h : Disk z) : 0 < 5+d*z.1 := by
  unfold Disk at h
  have u : (d*z.1)^2 ≤ 16 := by rw [mul_pow,hd]; nlinarith [sq_nonneg z.2]
  nlinarith [sq_nonneg (d*z.1+5)]

theorem defect (d : ℝ) (hd : d^2 = 16) (z : P) (h : Disk z) :
    slack (test d z) = 9 * slack z / (5+d*z.1)^2 := by
  have pos := denom d hd z h
  unfold slack test
  dsimp
  have pp : 0 < 5 + z.1*d := by linarith
  field_simp [pp.ne',pos.ne']
  nlinarith [congrArg (fun t : ℝ => t*z.1^2) hd]

theorem preserves (d : ℝ) (hd : d^2 = 16) (z : P) (h : Disk z) : Disk (test d z) := by
  have u : 0 ≤ slack (test d z) := by
    rw [defect d hd z h]
    exact div_nonneg (mul_nonneg (by norm_num) (by unfold slack; unfold Disk at h; linarith))
      (sq_nonneg _)
  unfold slack at u
  unfold Disk
  linarith

theorem inject (d : ℝ) (hd : d^2 = 16) (a b : P) (ha : Disk a) (hb : Disk b)
    (eq : test d a = test d b) : a = b := by
  have x := congrArg Prod.fst eq
  have y := congrArg Prod.snd eq
  simp only [test] at x y
  have aa := denom d hd a ha
  have bb := denom d hd b hb
  rw [div_eq_div_iff aa.ne' bb.ne'] at x y
  have e : a.1 = b.1 := by
    nlinarith [congrArg (fun t : ℝ => t*a.1) hd,congrArg (fun t : ℝ => t*b.1) hd]
  rw [e] at y
  exact Prod.ext e (by linarith [mul_right_cancel₀ bb.ne' y])

def step : Option Bool → P → P
  | none => rot
  | some b => test (if b then 4 else -4)

theorem stepDisk (e : Option Bool) (a : P) (ha : Disk a) : Disk (step e a) := by
  cases e with
  | none => unfold Disk at *; simp only [step,rot]; linarith
  | some b => exact preserves (if b then 4 else -4) (by cases b <;> norm_num) a ha

theorem noReset (w : List (Option Bool)) (a b : P) (ha : Disk a) (hb : Disk b)
    (h : response (w.foldl (fun z e => step e z) a) =
         response (w.foldl (fun z e => step e z) b)) : a = b := by
  induction w generalizing a b with
  | nil => exact separate h
  | cons e w ih =>
    have eq := ih _ _ (stepDisk e a ha) (stepDisk e b hb) h
    cases e with
    | none =>
      have x := congrArg Prod.fst eq
      have y := congrArg Prod.snd eq
      simp only [step,rot] at x y
      exact Prod.ext (by linarith) (by linarith)
    | some c => exact inject (if c then 4 else -4) (by cases c <;> norm_num) a b ha hb eq

-- Stationary point mass equation with the denominators cleared.
def Balance (m : P → ℝ) := ∀ z, Disk z →
  10*(25-16*z.1^2)*(2*m z-m (back z)) =
    9*((5+4*z.1)*m (test (-4) z)+(5-4*z.1)*m (test 4 z))

theorem maxStep (m : P → ℝ) (bal : Balance m) (M : ℝ) (p : 0 < M)
    (bound : ∀ z, m z ≤ M) (z : P) (h : Disk z) (e : m z = M) :
    z.1^2 = 1 ∧ m (back z) = M := by
  have eq := bal z h
  rw [e] at eq
  have a := mul_le_mul_of_nonneg_left (bound (test (-4) z)) (denom 4 (by norm_num) z h).le
  have b := mul_le_mul_of_nonneg_left (bound (test 4 z)) (denom (-4) (by norm_num) z h).le
  have u : z.1^2 ≤ 1 := by unfold Disk at h; linarith [sq_nonneg z.2]
  have q : 0 < 25-16*z.1^2 := by linarith
  have r := mul_le_mul_of_nonneg_left (bound (back z)) q.le
  have w : (25-16*z.1^2)*M ≤ 9*M := by linarith
  have v := le_of_mul_le_mul_right w p
  have x : z.1^2 = 1 := by linarith
  rw [x] at eq
  exact ⟨x,by linarith [bound (back z)]⟩

theorem noPositiveMaximum (m : P → ℝ) (bal : Balance m) (z : P) (h : Disk z)
    (bound : ∀ y, m y ≤ m z) : m z ≤ 0 := by
  by_contra! p
  obtain ⟨x,e⟩ := maxStep m bal _ p bound z h rfl
  have hz : Disk (back z) := by unfold Disk at *; simp only [back]; linarith
  have f := (maxStep m bal _ p bound _ hz e).1
  have y : z.2 = 0 := by unfold Disk at h; nlinarith
  simp only [back,y] at f
  linarith

theorem branch (d : ℝ) (hd : d^2 = 16) (z : P) (h : Disk z) :
    (5+d*z.1)/10 * Real.sqrt (slack (test d z)) = 3/10 * Real.sqrt (slack z) := by
  have hp := denom d hd z h
  have u : 0 ≤ slack z := by unfold slack; unfold Disk at h; linarith
  rw [defect d hd z h,Real.sqrt_div (by positivity),Real.sqrt_mul (by norm_num),
    Real.sqrt_sq hp.le,show Real.sqrt 9 = 3 by rw [show (9:ℝ) = 3^2 by norm_num, Real.sqrt_sq (by norm_num)]]
  field_simp

theorem purify (z : P) (h : Disk z) :
    (Real.sqrt (slack (rot z)) +
      (5+4*z.1)/10 * Real.sqrt (slack (test 4 z)) +
      (5+(-4)*z.1)/10 * Real.sqrt (slack (test (-4) z))) / 2 =
      4/5 * Real.sqrt (slack z) := by
  have r : slack (rot z) = slack z := by simp only [slack,rot]; ring
  rw [r,branch 4 (by norm_num) z h,branch (-4) (by norm_num) z h]
  ring

def Circle := {z : P // z.1^2 + z.2^2 = 1}
def north : Circle := ⟨(0,1),by norm_num⟩
def south : Circle := ⟨(0,-1),by norm_num⟩
def w (z : Circle) := (response z.val).1
def signBit (z : Circle) := decide (0 ≤ z.val.2)

theorem minimum :
    (∀ (Y : Type) (f : Circle → Y),
      (∃ g : {y // ∃ x : Circle, (w x,f x) = y} → P,
        ∀ x, g ⟨(w x,f x),x,rfl⟩ = response x.val) → f north ≠ f south) ∧
    (∃ g : {y // ∃ x : Circle, (w x,signBit x) = y} → P,
        ∀ x, g ⟨(w x,signBit x),x,rfl⟩ = response x.val) := by
  constructor
  · intro Y f h e
    have u := (repair (fun z => (w z,f z)) Subtype.val).mp h north south (Prod.ext rfl e)
    have a := congrArg Prod.snd u
    norm_num [north,south] at a
  · apply (repair (fun z => (w z,signBit z)) Subtype.val).mpr
    rintro ⟨⟨x,y⟩,h⟩ ⟨⟨u,v⟩,k⟩ eq
    simp only [Prod.mk.injEq,w,response,signBit,decide_eq_decide] at eq
    dsimp at h k
    obtain ⟨a,b⟩ := eq
    have f : x = u := by linarith
    subst u
    have g : y^2 = v^2 := by linarith
    have c := sq_eq_sq_iff_eq_or_eq_neg.mp g
    rcases c with c|c
    · exact Prod.ext rfl c
    · by_cases t : 0 ≤ y
      · have l := b.mp t
        have e : y = v := by linarith
        exact Prod.ext rfl e
      · have l := mt b.mpr t
        exfalso
        linarith

open Obelisk.Readings.Dynamics
-- The symmetric drive has W with probability 1/2 and the two rotations
-- with probability 1/4 each. Rotations report an independent fair sign.
def lag : ℕ → ℚ
  | 0 => 1
  | n+1 => 4/25 * (4/5)^n

theorem decay (n : ℕ) : 0 < lag n ∧ lag (n+1) ≤ lag n := by
  cases n with
  | zero => norm_num [lag]
  | succ k =>
    have t : (0:ℚ) < (4/5)^k := by positivity
    simp only [lag,pow_succ]
    constructor <;> linarith

theorem divisible : Divisible 2 (fun n => sym2 (lag n)) := by
  intro i j h
  have a : Antitone lag := antitone_nat_of_succ_le (fun k => (decay k).2)
  have p := (decay i).1
  have r := div_pos (decay j).1 p
  rw [sym2_divides_iff]
  exact ⟨lag j / lag i,by linarith,(div_le_one p).mpr (a h),(div_mul_cancel₀ _ p.ne').symm⟩

end
end WeakSync
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms WeakSync.separate
#print axioms WeakSync.repair
#print axioms WeakSync.denom
#print axioms WeakSync.defect
#print axioms WeakSync.preserves
#print axioms WeakSync.inject
#print axioms WeakSync.stepDisk
#print axioms WeakSync.noReset
#print axioms WeakSync.maxStep
#print axioms WeakSync.noPositiveMaximum
#print axioms WeakSync.branch
#print axioms WeakSync.purify
#print axioms WeakSync.minimum
#print axioms WeakSync.decay
#print axioms WeakSync.divisible
