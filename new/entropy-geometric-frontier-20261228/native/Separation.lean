import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.BinaryEntropy

/-!
Only the acceptance bit is observed. A probe (a,b,c) has already absorbed
k into all three coordinates, so a = k*e. We only need 0 < a ≤ 2 ≤ k.
-/
namespace RimContinuation
noncomputable section

@[ext] structure Form where
  d : ℝ
  x : ℝ
  z : ℝ

def sq (p : Form) := p.x^2 + p.z^2
def rad (p : Form) := Real.sqrt (sq p)
def cell (p : Form) := 0 ≤ p.d ∧ p.d^2 ≤ sq p ∧ sq p ≤ 1 ∧ 0 < sq p
def probe (w : Form) := 0 < w.d ∧ w.d ≤ 2 ∧ sq w = w.d^2
def det (p q : Form) := p.z * q.x - p.x * q.z
def dot (p q : Form) := p.x * q.x + p.z * q.z

def step (p w : Form) : Form :=
  ⟨det p w, p.z*w.d-p.d*w.z, p.d*w.x-p.x*w.d⟩

def yes (p w : Form) := 0 < (step p w).d ∧ sq (step p w) ≤ 1

/-- Any symmetric relation preserving all accepted continuations. -/
structure Persistent (R : Form → Form → Prop) : Prop where
  sym {p q : Form} : R p q → R q p
  valid {p q : Form} : R p q → cell p
  keep {p q w : Form} : R p q → probe w → yes p w →
    yes q w ∧ R (step p w) (step q w)

variable {p q w : Form} {R : Form → Form → Prop}

theorem residual (p : Form) (hw : probe w) :
    sq (step p w) - (step p w).d^2 = (p.d*w.d-dot p w)^2 := by
  have e := hw.2.2
  unfold sq at e
  simp only [sq, step, det, dot]
  linear_combination (p.d^2-p.x^2-p.z^2)*e

theorem successor (hw : probe w) (h : yes p w) : cell (step p w) := by
  have e := residual p hw
  have h' := h.1
  exact ⟨h'.le, by nlinarith only [e,sq_nonneg (p.d*w.d-dot p w)],
    h.2, by nlinarith only [e,sq_nonneg (p.d*w.d-dot p w),h']⟩

theorem rad_sq (h : cell p) : (rad p)^2 = sq p := Real.sq_sqrt h.2.2.2.le
theorem rad_pos (h : cell p) : 0 < rad p := Real.sqrt_pos.2 h.2.2.2

theorem cross_bound (p q : Form) : (dot p q)^2 + (det p q)^2 = sq p * sq q := by
  unfold dot det sq
  ring

/-- A small probe parallel to q cannot be accepted at q. -/
theorem side (H : Persistent R) (h : R p q) : det p q ≤ 0 := by
  have hp := H.valid h
  have hq := H.valid (H.sym h)
  let w : Form := ⟨rad q/2,q.x/2,q.z/2⟩
  have hw : probe w := by
    simp only [probe, w]
    refine ⟨half_pos (rad_pos hq), by nlinarith [rad_sq hq, hq.2.2.1], ?_⟩
    have e := rad_sq hq
    unfold sq at *
    nlinarith
  by_contra! e
  have hx : yes p w := by
    constructor
    · simp only [step,w,det]
      unfold det at e
      linarith
    have hu : sq (step p w) ≤ 2*(sq p*w.d^2+p.d^2*sq w) := by
      simp only [step,sq]
      nlinarith only [sq_nonneg (p.z*w.d+p.d*w.z),sq_nonneg (p.d*w.x+p.x*w.d)]
    rw [hw.2.2] at hu
    have hs : w.d^2 ≤ 1/4 := by simp only [w]; nlinarith [rad_sq hq, hq.2.2.1]
    nlinarith only [hu,hs,mul_le_mul_of_nonneg_right hp.2.2.1 (sq_nonneg w.d),
      mul_le_mul_of_nonneg_right hp.2.1 (sq_nonneg w.d)]
  have h0 := (H.keep h hw hx).1.1
  simp only [step,det,w] at h0
  linarith

theorem aligned (H : Persistent R) (h : R p q) : det p q = 0 := by
  have e := side H (H.sym h)
  have f := side H h
  unfold det at *
  linarith

def ortho (p : Form) (a : ℝ) : Form := ⟨a,a*p.z/rad p,-a*p.x/rad p⟩

theorem orth_probe (h : cell p) {a : ℝ} (ha : 0 < a) (hc : a ≤ 2) :
    probe (ortho p a) := by
  refine ⟨ha,hc,?_⟩
  have r := rad_pos h
  simp only [ortho,sq]
  field_simp
  have e := rad_sq h
  unfold sq at e
  rw [e]
  ring

theorem orth_rad (h : cell p) (a : ℝ) (q : Form) :
    sq (step q (ortho p a)) =
    a^2*(sq q + q.d^2 - 2*q.d*(q.x*p.z-q.z*p.x)/rad p) := by
  have hr := rad_pos h
  simp only [step,ortho,sq]
  field_simp
  have e := rad_sq h
  unfold sq at e
  linear_combination -(a^2*q.d^2)*e

theorem orth_yes (h : cell p) {a : ℝ} (ha : 0 < a) (hc : a^2*(sq p+p.d^2) ≤ 1) :
    yes p (ortho p a) := by
  constructor
  · simp only [step,det,ortho]
    have hr := rad_pos h
    field_simp
    have e := h.2.2.2
    unfold sq at e
    nlinarith [mul_pos ha e]
  · rw [orth_rad h]
    simpa [mul_comm] using hc

theorem aligned_slope (H : Persistent R) (h : R p q) :
    dot p q = rad p * rad q ∧ p.d*rad q = q.d*rad p := by
  have hp := H.valid h
  have hq := H.valid (H.sym h)
  have hr := rad_pos hp
  have hs := rad_pos hq
  have obs := H.keep h (orth_probe hp (by norm_num : (0:ℝ) < 1/2) (by norm_num))
    (orth_yes hp (by norm_num) (by nlinarith [hp.2.1,hp.2.2.1]))
  have hd := obs.1.1
  have h₁ : 0 < dot p q := by
    simp only [step,det,ortho] at hd
    field_simp at hd
    unfold dot
    nlinarith
  have h₂ : dot p q = rad p * rad q := by
    have e := cross_bound p q
    rw [aligned H h, ← rad_sq hp, ← rad_sq hq, ← mul_pow] at e
    nlinarith [mul_pos hr hs]
  refine ⟨h₂, ?_⟩
  have os := aligned H obs.2
  have e : det (step p (ortho p (1/2))) (step q (ortho p (1/2))) =
      (det p q + (p.d * dot p q - q.d * sq p) / rad p)/4 := by
    simp only [step, det, ortho, dot, sq]
    field_simp
    ring
  rw [os, aligned H h, h₂, ← rad_sq hp] at e
  field_simp at e
  nlinarith

theorem grow (H : Persistent R) (h : R p q) (lt : sq p < sq q) :
    ∃ u v : Form, R u v ∧ sq u < sq v ∧ 4*sq p ≤ sq u := by
  have hp := H.valid h
  have hq := H.valid (H.sym h)
  have h₁ : rad p < rad q := by nlinarith [rad_pos hp,rad_pos hq,rad_sq hp,rad_sq hq]
  have h₂ : p.d ≤ q.d := by
    apply le_of_mul_le_mul_right _ (rad_pos hp)
    nlinarith only [mul_le_mul_of_nonneg_left h₁.le hp.1,(aligned_slope H h).2]
  have h₃ : sq p+p.d^2 < sq q+q.d^2 := by nlinarith [hp.1]
  have e (a : ℝ) (ha : 0 < a) :
      sq (step p (ortho p a)) = a^2*(sq p+p.d^2) ∧
      sq (step p (ortho p a)) < sq (step q (ortho p a)) := by
    have eq : q.x*p.z-q.z*p.x = 0 := by
      have eq' := aligned H h
      unfold det at eq'
      linarith
    rw [orth_rad hp, orth_rad hp, eq, mul_comm p.x p.z, sub_self]
    simpa using mul_lt_mul_of_pos_left h₃ (pow_pos ha 2)
  have cap : (2:ℝ)^2 * (sq p+p.d^2) ≤ 1 := by
    by_contra! gt
    let b := Real.sqrt (sq p+p.d^2)
    have hb : 0 < b := Real.sqrt_pos.mpr (by linarith)
    have hb' : b^2 = sq p+p.d^2 := Real.sq_sqrt (by linarith)
    have ha := inv_pos.mpr hb
    have hl : b⁻¹ ≤ 2 := (inv_le_iff_one_le_mul₀ hb).mpr (by nlinarith)
    have he : (b⁻¹)^2 * (sq p+p.d^2) = 1 := by rw [← hb']; field_simp
    have cap' := (H.keep h (orth_probe hp ha hl) (orth_yes hp ha he.le)).1.2
    linarith only [cap',he,(e _ ha).1,(e _ ha).2]
  have ha : (0:ℝ) < 2 := by norm_num
  have stable := (H.keep h (orth_probe hp ha le_rfl) (orth_yes hp ha cap)).2
  exact ⟨_, _, stable, (e 2 ha).2, by nlinarith [(e 2 ha).1]⟩

theorem radius_unique (H : Persistent R) (h : R p q) : sq q ≤ sq p := by
  by_contra! lt
  have all (n : ℕ) : ∃ u v : Form, R u v ∧ sq u < sq v ∧ 4^n * sq p ≤ sq u := by
    induction n with
    | zero => exact ⟨p,q,h,lt,by simp⟩
    | succ n ih =>
      obtain ⟨u,v,h₁,h₂,h₃⟩ := ih
      obtain ⟨x,y,hx,hy,hc⟩ := grow H h₁ h₂
      exact ⟨x,y,hx,hy,by rw [pow_succ]; linarith⟩
  obtain ⟨n,hn⟩ := pow_unbounded_of_one_lt (1 / sq p) (show (1:ℝ) < 4 by norm_num)
  obtain ⟨u,v,hu,_,he⟩ := all n
  linarith [(div_lt_iff₀ (H.valid h).2.2.2).mp hn,(H.valid hu).2.2.1]

theorem separation (H : Persistent R) (h : R p q) : p = q := by
  have hp := H.valid h
  have e := le_antisymm (radius_unique H h) (radius_unique H (H.sym h))
  have same : rad p = rad q := by unfold rad; rw [e]
  obtain ⟨d,s⟩ := aligned_slope H h
  rw [← same, ← pow_two, rad_sq hp] at d
  rw [← same] at s
  have eq : (p.x-q.x)^2 + (p.z-q.z)^2 = 0 := by
    unfold dot sq at d
    unfold sq at e
    nlinarith only [d,e]
  ext
  · exact mul_right_cancel₀ (rad_pos hp).ne' s
  · nlinarith [sq_nonneg (p.z-q.z)]
  · nlinarith [sq_nonneg (p.x-q.x)]

/-- A word is visible by whether every successive probe was admitted. -/
def Enabled (p : Form) : List Form → Prop
  | [] => True
  | w :: ws => probe w ∧ yes p w ∧ Enabled (step p w) ws

def Same (p q : Form) :=
  cell p ∧ cell q ∧ ∀ ws : List Form, Enabled p ws ↔ Enabled q ws

theorem stable : Persistent Same where
  sym h := ⟨h.2.1,h.1,fun ws => (h.2.2 ws).symm⟩
  valid h := h.1
  keep {p q w} h hw hp := by
    have hq := ((h.2.2 [w]).mp ⟨hw,hp,trivial⟩).2.1
    refine ⟨hq, successor hw hp, successor hw hq, fun ws => ?_⟩
    exact ⟨fun h' => ((h.2.2 (w::ws)).mp ⟨hw,hp,h'⟩).2.2,
      fun h' => ((h.2.2 (w::ws)).mpr ⟨hw,hq,h'⟩).2.2⟩

theorem finite_word_iff (hp : cell p) (hq : cell q) :
    (∀ ws : List Form, Enabled p ws ↔ Enabled q ws) ↔ p = q :=
  ⟨fun h => separation stable ⟨hp,hq,h⟩, by rintro rfl; exact fun _ => Iff.rfl⟩

theorem bounded_step (hp : cell p) (hw : probe w) :
    sq (step p w) ≤ 16*sq p := by
  have hu : sq (step p w) ≤ 2*(sq p*w.d^2+p.d^2*sq w) := by
    simp only [step,sq]
    nlinarith only [sq_nonneg (p.z*w.d+p.d*w.z),sq_nonneg (p.d*w.x+p.x*w.d)]
  rw [hw.2.2] at hu
  have hs : w.d^2 ≤ 4 := by nlinarith [hw.1,hw.2.1]
  nlinarith only [hu,mul_le_mul_of_nonneg_left hs hp.2.2.2.le,
    mul_le_mul_of_nonneg_right hp.2.1 (sq_nonneg w.d)]

def half (p : Form) : Form := ⟨p.d/2,p.x/2,p.z/2⟩

theorem same_short (ws : List Form) (hp : cell p)
    (h : 16^ws.length * sq p ≤ 1) : Enabled p ws ↔ Enabled (half p) ws := by
  induction ws generalizing p with
  | nil => exact Iff.rfl
  | cons w ws ih =>
    rw [Enabled,Enabled]
    by_cases hw : probe w
    · have b : 16^ws.length * sq (step p w) ≤ 1 := by
        rw [List.length_cons, pow_succ] at h
        nlinarith only [h,mul_le_mul_of_nonneg_left (bounded_step hp hw)
          (show (0:ℝ) ≤ 16^ws.length by positivity)]
      have cap : sq (step p w) ≤ 1 := by
        have nn : 0 ≤ sq (step p w) := by unfold sq; positivity
        exact le_trans (le_mul_of_one_le_left nn (one_le_pow₀ (by norm_num))) b
      have eq : step (half p) w = half (step p w) := by
        ext <;> simp only [half,step,det] <;> ring
      have sqh : sq (half (step p w)) = sq (step p w) / 4 := by
        simp only [sq,half]
        ring
      have same : yes p w ↔ yes (half p) w := by
        unfold yes
        rw [eq,sqh]
        change (_ ∧ _) ↔ (0 < (step p w).d/2 ∧ _)
        constructor <;> rintro ⟨hh,_⟩ <;> constructor <;> linarith
      rw [eq,← same]
      exact and_congr_right fun _ => and_congr_right fun hy => ih (successor hw hy) b
    · simp [hw]

theorem no_uniform_horizon (n : ℕ) :
    ∃ p q : Form, cell p ∧ cell q ∧ p ≠ q ∧
      ∀ ws : List Form, ws.length ≤ n → (Enabled p ws ↔ Enabled q ws) := by
  let a := (4:ℝ)^n
  have ha : 1 ≤ a := one_le_pow₀ (by norm_num)
  have hd : 0 < a⁻¹ := inv_pos.mpr (by linarith)
  have hc : a⁻¹ ≤ 1 := inv_le_one_of_one_le₀ ha
  let p : Form := ⟨a⁻¹,a⁻¹,0⟩
  have hp : cell p := by
    simp only [cell,sq,p]; exact ⟨hd.le,by nlinarith,by nlinarith,by nlinarith⟩
  have hq : cell (half p) := by
    simp only [cell,sq,p,half]; exact ⟨by linarith,by nlinarith,by nlinarith,by nlinarith⟩
  have hne : p ≠ half p := by
    intro e
    have ee := congrArg Form.d e
    simp only [p,half] at ee
    linarith
  refine ⟨p,half p,hp,hq,hne,fun ws h => same_short ws hp ?_⟩
  have he : 16^n * sq p = 1 := by
    have e : (16:ℝ)^n = a^2 := by
      unfold a
      rw [← pow_mul,mul_comm,pow_mul]
      norm_num
    rw [e]
    simp only [p,sq,zero_pow (by decide : 2 ≠ 0),add_zero,← mul_pow]
    rw [mul_inv_cancel₀ (show a ≠ 0 by linarith),one_pow]
  exact le_trans (mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num) h)
    hp.2.2.2.le) he.le

#print axioms residual
#print axioms successor
#print axioms aligned_slope
#print axioms grow
#print axioms radius_unique
#print axioms separation
#print axioms finite_word_iff
#print axioms no_uniform_horizon

end
end RimContinuation
