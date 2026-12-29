import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! Endpoint and sign comparisons on the same independent fair glide words.
No distribution on histories or addresses is used. -/
noncomputable section
set_option autoImplicit false
namespace PacketSpectrum

abbrev Word := List Bool

def sign (b : Bool) : ℝ := if b then -1 else 1

theorem square (b : Bool) : sign b ^ 2 = 1 := by cases b <;> norm_num [sign]

def raw : Word → ℝ
  | [] => 0
  | b :: w => sign b + raw w

def parity : Word → ℝ
  | [] => 1
  | b :: w => sign b * parity w

theorem parity_square (w : Word) : parity w ^ 2 = 1 := by
  induction w with
  | nil => simp [parity]
  | cons b w ih => rw [parity, mul_pow, square, ih, one_mul]

/-- Unnormalized sums over all sign products of indicated order. -/
def mode : Word → ℕ → ℝ
  | [], 0 => 1
  | [], _ + 1 => 0
  | _ :: _, 0 => 1
  | b :: w, j+1 => mode w (j+1) + sign b * mode w j

theorem mode_zero (w : Word) : mode w 0 = 1 := by cases w <;> rfl

theorem mode_one (w : Word) : mode w 1 = raw w := by
  induction w with
  | nil => rfl
  | cons b w ih => rw [mode, mode_zero, mul_one, raw, ih, add_comm]

theorem above (w : Word) (j : ℕ) (h : w.length < j) : mode w j = 0 := by
  induction w generalizing j with
  | nil => cases j <;> simp_all [mode]
  | cons b w ih =>
    rw [List.length_cons] at h
    cases j with
    | zero => omega
    | succ j => rw [mode, ih _ (by omega), ih _ (by omega), mul_zero, add_zero]

theorem top (w : Word) : mode w w.length = parity w := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    rw [List.length_cons, mode, above _ _ (by omega), zero_add, ih, parity]

/-- Multiplication by the actual terminal parity reverses the mode order. -/
theorem reverse_mode (w : Word) (i j : ℕ) (h : i + j = w.length) :
    parity w * mode w i = mode w j := by
  induction w generalizing i j with
  | nil =>
    simp only [List.length_nil] at h
    have hi : i = 0 := by omega
    have hj : j = 0 := by omega
    simp [hi,hj,parity]
  | cons b w ih =>
    rw [List.length_cons] at h
    cases i with
    | zero =>
      rw [zero_add] at h
      rw [mode_zero, mul_one, h, ← List.length_cons, top]
    | succ i =>
      cases j with
      | zero =>
        have hi : i+1=(b::w).length := by simp; omega
        rw [hi, top, mode_zero, ← pow_two, parity_square]
      | succ j =>
        rw [parity, mode, mode]
        calc
          _ = sign b * (parity w * mode w (i+1)) +
              sign b^2 * (parity w * mode w i) := by ring
          _ = _ := by
            rw [square, ih (i+1) j (by omega), ih i (j+1) (by omega)]
            ring

/-- The tridiagonal action of the terminal glide coefficient. -/
theorem ladder (w : Word) (j : ℕ) :
    raw w * mode w (j+1) =
      (j+2:ℝ) * mode w (j+2) + (w.length - (j:ℝ)) * mode w j := by
  induction w generalizing j with
  | nil => cases j <;> simp [mode,raw]
  | cons b w ih =>
    rw [raw, List.length_cons, mode, mode]
    push_cast
    have eq : raw w * mode w j =
        (j+1:ℝ) * mode w (j+1) + (w.length - (j:ℝ)+1) * (if j=0 then 0 else mode w (j-1)) := by
      cases j with
      | zero => simp [mode_zero, mode_one]
      | succ n =>
        simp only [Nat.succ_ne_zero, ite_false, Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one]
        rw [ih n]
        ring
    have low : mode (b::w) j = mode w j + sign b * (if j=0 then 0 else mode w (j-1)) := by
      cases j <;> simp [mode_zero, mode]
    rw [low]
    linear_combination ih j + sign b * eq + mode w j * square b

/-- Fair expectation conditional on the number of signs. -/
def avg {K : Type} [Field K] : ℕ → (Word → K) → K
  | 0, f => f []
  | n+1, f => (avg n (fun w => f (false::w)) + avg n (fun w => f (true::w))) / 2

theorem avg_add {K : Type} [Field K] (n : ℕ) (f g : Word → K) :
    avg n (fun w => f w + g w) = avg n f + avg n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih =>
    rw [avg, avg, avg,
      ih (fun w => f (false::w)) (fun w => g (false::w)),
      ih (fun w => f (true::w)) (fun w => g (true::w))]
    ring

theorem avg_scale {K : Type} [Field K] (n : ℕ) (c : K) (f : Word → K) :
    avg n (fun w => c * f w) = c * avg n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    rw [avg, avg, ih (fun w => f (false::w)), ih (fun w => f (true::w))]
    ring

theorem avg_congr {K : Type} [Field K] (n : ℕ) (f g : Word → K)
    (h : ∀ w : Word, w.length = n → f w = g w) : avg n f = avg n g := by
  induction n generalizing f g with
  | zero => exact h [] rfl
  | succ n ih =>
    rw [avg, avg, ih (fun w => f (false::w)) (fun w => g (false::w))
      (fun w hw => h _ (by simp [hw])), ih (fun w => f (true::w)) (fun w => g (true::w))
      (fun w hw => h _ (by simp [hw]))]

theorem mean_mode (n i : ℕ) : avg n (fun w => mode w i) = if i=0 then 1 else 0 := by
  induction n with
  | zero => cases i <;> simp [avg,mode]
  | succ n ih =>
    rw [avg, ← avg_add]
    have e (w : Word) : mode (false::w) i + mode (true::w) i = 2 * mode w i := by
      cases i <;> simp [mode_zero,mode,sign] <;> ring
    simp_rw [e]
    rw [avg_scale, ih]
    ring

theorem gram (n i j : ℕ) :
    avg n (fun w => mode w i * mode w j) = if i=j then (n.choose i:ℝ) else 0 := by
  induction n generalizing i j with
  | zero => cases i <;> cases j <;> simp [avg,mode]
  | succ n ih =>
    cases i with
    | zero => simp [mode_zero, mean_mode, eq_comm]
    | succ i =>
      cases j with
      | zero => simp [mode_zero, mean_mode]
      | succ j =>
        rw [avg, ← avg_add]
        have e (w : Word) :
            mode (false::w) (i+1) * mode (false::w) (j+1) +
            mode (true::w) (i+1) * mode (true::w) (j+1) =
            2 * (mode w (i+1) * mode w (j+1) + mode w i * mode w j) := by
          simp [mode,sign]
          ring
        simp_rw [e]
        rw [avg_scale, avg_add, ih, ih, Nat.choose_succ_succ]
        by_cases h : i=j <;> simp [h]; ring

/-- The Gram entry of the two leakage maps on a constant-per-fibre record. -/
def leakage (n : ℕ) (f g : Word → ℝ) :=
  avg n (fun w => (f w - avg n f) * (g w - avg n g))

theorem leakage_modes {n i j : ℕ} (hi : 0 < i) (hj : 0 < j) :
    leakage n (fun w => mode w i) (fun w => mode w j) =
      if i=j then (n.choose i:ℝ) else 0 := by
  simp only [leakage, mean_mode, Nat.ne_of_gt hi, Nat.ne_of_gt hj, ite_false, sub_zero, gram]

theorem raw_defect (n : ℕ) : leakage n raw raw = n := by
  simpa only [mode_one, ite_true, Nat.choose_one_right] using
    (leakage_modes (n:=n) (i:=1) (j:=1) (by decide) (by decide))

theorem replace_top (n : ℕ) (f : Word → ℝ) :
    leakage n f parity = leakage n f (fun w => mode w n) := by
  have h (w : Word) (hw : w.length = n) : parity w = mode w n := by rw [← hw, top]
  rw [leakage, leakage, avg_congr n parity (fun w => mode w n) h]
  exact avg_congr _ _ _ (fun w hw => by rw [h w hw])

theorem leak_symm (n : ℕ) (f g : Word → ℝ) : leakage n f g = leakage n g f := by
  exact avg_congr _ _ _ (fun _ _ => mul_comm _ _)

theorem parity_defect (n : ℕ) (h : 0<n) : leakage n parity parity = 1 := by
  rw [replace_top, leak_symm, replace_top, leakage_modes h h]
  simp

theorem raw_parity (n : ℕ) (h : 1<n) : leakage n raw parity = 0 := by
  rw [replace_top]
  simpa only [mode_one, Nat.ne_of_lt h, ite_false] using
    (leakage_modes (n:=n) (i:=1) (j:=n) (by decide) (by omega))

/-- Coefficient of either leakage Gram operator, and their cross term, at every
    actual count of a packet with q blocks. No law on histories. -/
theorem packet_grams (q : ℕ) (hq : 0<q) (c : Bool) :
    let k := if c then 4*q else 0
    leakage k raw raw / (4*q:ℝ) = (if c then 1 else 0) ∧
    leakage k parity parity = (if c then 1 else 0) ∧
    leakage k raw parity = 0 := by
  cases c with
  | false => simp [leakage,avg]
  | true =>
    have pos : (4*(q:ℝ)) ≠ 0 := by positivity
    simp [raw_defect, parity_defect _ (show 0<4*q by omega),
      raw_parity _ (show 1<4*q by omega), pos]

open Complex in
/-- The phase of the signed sum at any real parameter. -/
theorem phase_word (w : Word) (t : ℝ) :
    exp (((t:ℂ) * raw w) * I) =
      (w.map (fun b => (Real.cos t:ℂ) + sign b * Real.sin t * I)).prod := by
  induction w with
  | nil => simp [raw]
  | cons b w ih =>
    rw [raw, Complex.ofReal_add, mul_add, add_mul, exp_add, ih, List.map_cons, List.prod_cons]
    congr 1
    rw [exp_mul_I]
    cases b <;> simp [sign]

open Complex in
theorem phase_parity (w : Word) :
    exp ((((Real.pi / 2:ℝ):ℂ) * raw w) * I) = I^w.length * parity w := by
  rw [phase_word]
  induction w with
  | nil => simp [parity]
  | cons b w ih =>
    rw [List.map_cons, List.prod_cons, ih, parity, List.length_cons, pow_succ]
    simp [Real.cos_pi_div_two,Real.sin_pi_div_two]
    ring

open Complex in
theorem packet_phase (w : Word) (q : ℕ) (c : Bool)
    (hk : w.length = if c then 4*q else 0) :
    exp ((((Real.pi / 2:ℝ):ℂ) * raw w) * I) = parity w := by
  rw [phase_parity, hk]
  cases c <;> simp [pow_mul, I_pow_four]

open Complex in
theorem phase_mean (n : ℕ) (t : ℝ) :
    avg n (fun w => exp (((t:ℂ) * raw w) * I)) = (Real.cos t:ℂ)^n := by
  induction n with
  | zero => simp [avg,raw]
  | succ n ih =>
    rw [avg, ← avg_add]
    have e (w : Word) :
        exp (((t:ℂ) * raw (false::w)) * I) + exp (((t:ℂ) * raw (true::w)) * I) =
        (2*(Real.cos t:ℂ)) * exp (((t:ℂ) * raw w) * I) := by
      simp only [phase_word,List.map_cons,List.prod_cons]
      simp [sign]
      ring
    simp_rw [e]
    rw [avg_scale, ih, pow_succ]
    ring

theorem scalar_defect (n : ℕ) (t : ℝ) :
    1 - (Real.cos t ^ n)^2 =
    Real.sin t^2 * ∑ i ∈ Finset.range n, (Real.cos t^2)^i := by
  rw [← pow_mul, Nat.mul_comm, pow_mul]
  rw [show Real.sin t^2=-(Real.cos t^2-1) by linarith [Real.sin_sq_add_cos_sq t],
    neg_mul,mul_geom_sum]
  ring

open Filter Topology
theorem tangent (n : ℕ) :
    Tendsto (fun t : ℝ => (1 - (Real.cos t ^ n)^2) / t^2)
      (𝓝[≠] 0) (𝓝 (n:ℝ)) := by
  let p : ℝ → ℝ := fun t => ∑ j ∈ Finset.range n, (Real.cos t^2)^j
  have cp : Continuous p := by unfold p; fun_prop
  have p0 : p 0 = n := by simp [p]
  have hp : Tendsto p (𝓝[≠] 0) (𝓝 (n:ℝ)) :=
    p0 ▸ (cp.continuousAt (x:=0)).continuousWithinAt
  have h := (Real.tendsto_sin_div_nhdsNE_zero.pow 2).mul hp
  simp only [one_pow, one_mul] at h
  apply h.congr'
  exact Eventually.of_forall fun t => by dsimp [p]; rw [scalar_defect]; ring

/-- Ordinary moments of degree j cannot see a mode of higher order. -/
theorem orthogonal_powers (n j i : ℕ) (hlt : j < i) :
    avg n (fun w => raw w ^ j * mode w i) = 0 := by
  induction j generalizing i with
  | zero => simp [mean_mode, Nat.ne_of_gt hlt]
  | succ j ih =>
    cases i with
    | zero => omega
    | succ i =>
      have expand (w : Word) (hw : w.length = n) :
          raw w ^ (j+1) * mode w (i+1) =
          (i+2:ℝ) * (raw w ^ j * mode w (i+2)) +
          ((n:ℝ)-i) * (raw w^j * mode w i) := by
        rw [pow_succ,mul_assoc,ladder,hw]
        ring
      rw [avg_congr n _ _ expand, avg_add, avg_scale, avg_scale, ih (i+2) (by omega),
        ih i (by omega)]
      ring

theorem parity_orthogonal (n j : ℕ) (hlt : j < n) :
    avg n (fun w => raw w ^ j * parity w) = 0 := by
  rw [← orthogonal_powers n j n hlt]
  exact avg_congr _ _ _ (fun w hw => by rw [← hw, top])

#print axioms square
#print axioms parity_square
#print axioms mode_zero
#print axioms mode_one
#print axioms above
#print axioms top
#print axioms reverse_mode
#print axioms ladder
#print axioms avg_add
#print axioms avg_scale
#print axioms avg_congr
#print axioms mean_mode
#print axioms gram
#print axioms leakage_modes
#print axioms raw_defect
#print axioms replace_top
#print axioms leak_symm
#print axioms parity_defect
#print axioms raw_parity
#print axioms packet_grams
#print axioms phase_word
#print axioms phase_parity
#print axioms packet_phase
#print axioms phase_mean
#print axioms scalar_defect
#print axioms tangent
#print axioms orthogonal_powers
#print axioms parity_orthogonal
end PacketSpectrum
