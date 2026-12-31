import Crossing

/-! Report 27. Four-slide crossing when neither mass is calibrated. -/
set_option autoImplicit false
namespace FreeMass
open Finset
noncomputable section

/-- a = total active mass, b = net signed flat contribution.
u,v are the first and second moments of the conditional active means. -/
def radiusSq (a b u v : ℝ) := (b+a*u)^2+a*(1-v)
def residual (a b u v : ℝ) := 3*(radiusSq a b u v)^2-64*a*(1-v)
def base (a b : ℝ) := 3*(b^2+a)^2-64*a
def gap (a b u v : ℝ) :=
    3*(radiusSq a b u v - (b^2+a))^2 +
    6*(b^2+a)*a^2*u^2 + a*(64-6*(b^2+a))*v

theorem restore (u v : ℝ) :
    residual (4/147) (6/7) u v = ActionTriangle.Crossing.residual u v := rfl

theorem split (a b u v : ℝ) :
    residual a b u v = base a b + gap a b u v + (12*(b^2+a)*b*a)*u := by
  unfold residual base gap radiusSq
  ring

theorem physical {a b : ℝ} (ha : 0 < a) (hp : a+b ≤ 1) (hn : a-b ≤ 1) :
    b^2+a ≤ 1 := by
  have h1 : a ≤ 1 := by linarith
  nlinarith only [mul_nonneg (sub_nonneg.mpr hp) (sub_nonneg.mpr hn),
    mul_nonneg ha.le (sub_nonneg.mpr h1)]

theorem lower {a b u v : ℝ} (ha : 0 < a) (h : b^2+a ≤ 1) (hv : 0 ≤ v) :
    6*(b^2+a)*a^2*u^2 + 58*a*v ≤ gap a b u v := by
  unfold gap
  linarith only [sq_nonneg (radiusSq a b u v - (b^2+a)),
    mul_nonneg (mul_nonneg ha.le (sub_nonneg.mpr h)) hv]

theorem sharp {a b u v : ℝ} (ha : 0 < a) (h : b^2+a ≤ 1) (hv : 0 ≤ v) :
    0 ≤ gap a b u v ∧ (gap a b u v = 0 ↔ u = 0 ∧ v = 0) := by
  have h₁ := lower (u := u) ha h hv
  have p : 0 < 6*(b^2+a)*a^2 :=
    mul_pos (mul_pos (by norm_num) (add_pos_of_nonneg_of_pos (sq_nonneg b) ha))
      (sq_pos_of_ne_zero ha.ne')
  have q : 0 < 58*a := mul_pos (by norm_num) ha
  have hu := mul_nonneg p.le (sq_nonneg u)
  have hx := mul_nonneg q.le hv
  refine ⟨by linarith only [hu,hx,h₁], ?_⟩
  constructor
  · intro he
    have zu : 6*(b^2+a)*a^2*u^2 = 0 := by linarith only [he,hu,hx,h₁]
    have zv : 58*a*v = 0 := by linarith only [he,hu,hx,h₁]
    exact ⟨sq_eq_zero_iff.mp ((mul_eq_zero.mp zu).resolve_left p.ne'),
      (mul_eq_zero.mp zv).resolve_left q.ne'⟩
  · rintro ⟨rfl,rfl⟩
    simp [gap,radiusSq]

section Average
variable {I : Type*} [Fintype I]

/-- The test coefficients need only give a normalized balanced list. -/
theorem average (a b : ℝ) (w u v : I → ℝ) (hw : ∑ i, w i = 1)
    (bal : ∑ i, w i * u i = 0) :
    ∑ i, w i * residual a b (u i) (v i) =
      base a b + ∑ i, w i * gap a b (u i) (v i) := by
  have e (i : I) : w i * residual a b (u i) (v i) =
      w i * base a b + w i * gap a b (u i) (v i) + (12*(b^2+a)*b*a)*(w i*u i) := by
    rw [split]
    ring
  simp_rw [e]
  rw [sum_add_distrib,sum_add_distrib,← sum_mul,← mul_sum,hw,bal,
    mul_zero,add_zero,one_mul]

theorem rigidity {a b : ℝ} (ha : 0 < a) (h : b^2+a ≤ 1)
    (w u v : I → ℝ) (hw : ∑ i, w i = 1) (hw' : ∀ i, 0 < w i)
    (bal : ∑ i, w i * u i = 0) (hv : ∀ i, 0 ≤ v i) :
    base a b ≤ ∑ i, w i * residual a b (u i) (v i) ∧
    ((∑ i, w i * residual a b (u i) (v i)) = base a b ↔
      ∀ i, u i = 0 ∧ v i = 0) := by
  rw [average a b w u v hw bal]
  have pos (i : I) := mul_nonneg (hw' i).le (sharp (u := u i) ha h (hv i)).1
  refine ⟨le_add_of_nonneg_right (sum_nonneg fun i _ => pos i), ?_⟩
  rw [add_eq_left]
  constructor
  · intro he i
    have hz := (sum_eq_zero_iff_of_nonneg (s := univ) (fun j _ => pos j)).mp he i (mem_univ i)
    exact (sharp ha h (hv i)).2.mp ((mul_eq_zero.mp hz).resolve_left (hw' i).ne')
  · intro he
    refine sum_eq_zero fun i _ => ?_
    rw [(sharp ha h (hv i)).2.mpr (he i),mul_zero]

theorem crossing_iff {a b : ℝ} (ha : 0 < a) (h : b^2+a ≤ 1) (hb : 0 ≤ base a b)
    (w u v : I → ℝ) (hw : ∑ i, w i = 1) (hw' : ∀ i, 0 < w i)
    (bal : ∑ i, w i * u i = 0) (hv : ∀ i, 0 ≤ v i) :
    (∑ i, w i * residual a b (u i) (v i)) = 0 ↔
      base a b = 0 ∧ ∀ i, u i = 0 ∧ v i = 0 := by
  obtain ⟨lo,eq⟩ := rigidity ha h w u v hw hw' bal hv
  constructor
  · intro he
    have hz := le_antisymm (lo.trans he.le) hb
    exact ⟨hz, eq.mp (he.trans hz.symm)⟩
  · rintro ⟨hz,he⟩
    exact (eq.mpr he).trans hz

theorem cell_zero (p m : I → ℝ) (hp : ∀ i, 0 < p i) :
    ∑ i, p i * m i ^ 2 = 0 ↔ ∀ i, m i = 0 := by
  constructor
  · intro he i
    have hh (j : I) := mul_nonneg (hp j).le (sq_nonneg (m j))
    have hz := (sum_eq_zero_iff_of_nonneg (s := univ) (fun j _ => hh j)).mp he i (mem_univ i)
    exact sq_eq_zero_iff.mp ((mul_eq_zero.mp hz).resolve_left (hp i).ne')
  · intro he
    simp [he]
end Average

/-- Rational parametrization of every nondegenerate zero-moment crossing. -/
def rad (y : ℝ) : ℝ := 64 / (64*y^2+3)
def active (y : ℝ) : ℝ := (3/64) * (rad y)^2
def signed (y : ℝ) : ℝ := y * rad y

theorem on_shell (y : ℝ) : base (active y) (signed y) = 0 := by
  have h : 0 < 64*y^2+3 := by linarith only [sq_nonneg y]
  have e : (signed y)^2 + active y = rad y := by
    unfold signed active rad
    field_simp
  rw [base,e,active]
  ring

theorem inverse {a b : ℝ} (ha : 0 < a) (h : base a b = 0) :
    let y := b / (b^2+a)
    rad y = b^2+a ∧ active y = a ∧ signed y = b := by
  dsimp
  have e : 0 < b^2+a := add_pos_of_nonneg_of_pos (sq_nonneg b) ha
  have he : 0 < 64*(b/(b^2+a))^2+3 := by linarith only [sq_nonneg (b/(b^2+a))]
  unfold base at h
  have hr : rad (b / (b^2+a)) = b^2+a := by
    rw [rad, div_eq_iff he.ne']
    field_simp
    linarith only [h]
  refine ⟨hr,?_,?_⟩
  · rw [active,hr]
    linarith only [h]
  · rw [signed,hr,div_mul_cancel₀ _ e.ne']

theorem counted : active (9/8) = 4/147 ∧ signed (9/8) = 6/7 ∧
    base (4/147) (6/7) = 0 := by
  norm_num [active,signed,rad,base]

theorem distinct : active 1 = 192/4489 ∧ signed 1 = 64/67 ∧
    0 < active 1 ∧ active 1 + signed 1 < 1 ∧ active 1 - signed 1 < 1 ∧
    active 1 ≠ 4/147 ∧ signed 1 ≠ 6/7 ∧ residual (active 1) (signed 1) 0 0 = 0 := by
  norm_num [active,signed,rad,residual,radiusSq]

/-- On the physical shell a larger active mass forces a larger absolute flat bias. -/
theorem shell_order {a b c d : ℝ}
    (ha : 0 < a) (hac : a < c) (hp : b^2+a ≤ 1) (hq : d^2+c ≤ 1)
    (hb : base a b = 0) (hd : base c d = 0) :
    b^2 < d^2 := by
  by_contra! no
  unfold base at hb hd
  have h₁ := mul_nonneg (sub_nonneg.mpr no)
    (add_nonneg (add_nonneg (sq_nonneg b) ha.le) (add_nonneg (sq_nonneg d) (ha.trans hac).le))
  have h₂ := mul_nonneg (sub_nonneg.mpr hac.le)
    (add_nonneg (sub_nonneg.mpr hp) (sub_nonneg.mpr hq))
  linarith only [hb,hd,h₁,h₂,hac]

theorem ratio_unique {a b c d r : ℝ}
    (ha : 0 < a) (hc : 0 < c) (hp : b^2+a ≤ 1) (hq : d^2+c ≤ 1)
    (hb : base a b = 0) (hd : base c d = 0)
    (hr : b = r*(1-a)) (hr' : d = r*(1-c)) :
    a = c ∧ b = d := by
  have aux (x y : ℝ) (hxy : x < y) (hy : y ≤ 1) :
      (r*(1-y))^2 ≤ (r*(1-x))^2 := by
    have h : (1-y)^2 ≤ (1-x)^2 :=
      pow_le_pow_left₀ (sub_nonneg.mpr hy) (by linarith only [hxy]) 2
    rw [mul_pow,mul_pow]
    exact mul_le_mul_of_nonneg_left h (sq_nonneg r)
  rcases lt_trichotomy a c with h|h|h
  · have f := shell_order ha h hp hq hb hd
    rw [hr,hr'] at f
    exact False.elim ((aux a c h (by linarith only [hq,sq_nonneg d])).not_gt f)
  · exact ⟨h,by rw [hr,hr',h]⟩
  · have f := shell_order hc h hq hp hd hb
    rw [hr,hr'] at f
    exact False.elim ((aux c a h (by linarith only [hp,sq_nonneg b])).not_gt f)

theorem ratio_counted {a b : ℝ} (ha : 0 < a) (hp : b^2+a ≤ 1)
    (hb : base a b = 0) (hr : b = (126/143)*(1-a)) :
    a = 4/147 ∧ b = 6/7 :=
  ratio_unique ha (by norm_num) hp (by norm_num) hb counted.2.2 hr (by norm_num)

/-- A whole ray of admissible positive, and rational for rational y, examples. -/
theorem ray {y : ℝ} (hy : 1 ≤ y) :
    0 < active y ∧ 0 < signed y ∧ active y+signed y < 1 := by
  have h : 0 < 64*y^2+3 := by linarith only [sq_nonneg y]
  have p : 0 < rad y := div_pos (by norm_num) h
  refine ⟨mul_pos (by norm_num) (sq_pos_of_ne_zero p.ne'),
    mul_pos (by linarith only [hy]) p, ?_⟩
  have d : 67 ≤ 64*y^2+3 := by nlinarith only [hy]
  have g : 64*y ≤ 64*y^2 := by nlinarith only [hy]
  have q := mul_le_mul_of_nonneg_right g h.le
  unfold active signed rad
  field_simp
  linarith only [q,d]

section Perturb
/-- An address tilt towards the phase with name zero. -/
def tilt (e : ℝ) (i : Fin 512) := (1-e)/512+if i = 0 then e else 0

theorem law (e : ℝ) : ∑ i, tilt e i = 1 := by
  unfold tilt
  rw [sum_add_distrib]
  simp
  ring

theorem positive {e : ℝ} (lo : -(1/511) < e) (hi : e < 1) (i : Fin 512) :
    0 < tilt e i := by
  unfold tilt
  split <;> linarith

theorem changed {e : ℝ} (ne : e ≠ 0) : tilt e 0 ≠ 1/512 := by
  simp only [tilt,ite_true]
  intro h
  apply ne
  linarith

theorem tilt_read (e : ℝ) (f : Fin 512 → ℝ) (bal : ∑ i, f i = 0) :
    ∑ i, tilt e i * f i = e * f 0 := by
  unfold tilt
  simp_rw [add_mul]
  rw [sum_add_distrib, ← mul_sum,bal]
  simp [ite_mul]

/-- Two address types of equal active mass. -/
theorem pair (e : ℝ) (f : Fin 512 → ℝ) (bal : ∑ i, f i = 0)
    (unit : f 0 ^ 2 = 1) :
    let x := ∑ i, tilt e i * f i
    let y := ∑ i, tilt (-e) i * f i
    (x+y)/2 = 0 ∧ (x^2+y^2)/2 = e^2 := by
  dsimp
  rw [tilt_read e f bal,tilt_read (-e) f bal,mul_pow,mul_pow,unit]
  constructor <;> ring

def adjust (e : ℝ) := (4/147)/(1-e^2)

/-- Every balanced probe has the same counted point, even before averaging. -/
theorem mimic {e : ℝ} (ne : 1-e^2 ≠ 0) :
    adjust e * (1-e^2) = 4/147 ∧
    radiusSq (adjust e) (6/7) 0 (e^2) = 16/21 ∧
    residual (adjust e) (6/7) 0 (e^2) = 0 := by
  have h : adjust e * (1-e^2) = 4/147 := div_mul_cancel₀ _ ne
  refine ⟨h, ?_, ?_⟩
  · rw [radiusSq,h]
    norm_num
  · rw [residual,radiusSq,h,mul_assoc 64,h]
    norm_num

theorem uncalibrated :
    let a := adjust (1/512)
    4/147 < a ∧ a+6/7 < 1 ∧ a-6/7 < 1 ∧ base a (6/7) < 0 := by
  norm_num [adjust,base]
end Perturb

/-! Keeping all flat masses equal and all address totals equal. -/
def yStar : ℝ := 9/8 + 1/100000000
def aStar : ℝ := 1 - (143/126) * signed yStar
def denominator : ℝ := 295312597265627430000021200000063
def e₁ : ℝ := 3446163880320426 / denominator
def e₂ : ℝ := 9655524968076076 / denominator
def e₃ : ℝ := 338961738613809689151446137068 / denominator
def vStar : ℝ := (0^2 + e₁^2 + e₂^2 + e₃^2)/4

theorem keeps_counts :
    (4/147 < aStar ∧ aStar < 1) ∧
    signed yStar = (126/143)*(1-aStar) ∧
    0 < e₁ ∧ e₁ < e₂ ∧ e₂ < e₃ ∧ e₃ < 1/511 ∧
    aStar*(1-vStar) = active yStar := by
  norm_num [aStar,yStar,signed,active,rad,vStar,e₁,e₂,e₃,denominator]

theorem equal_groups :
    residual aStar (signed yStar) 0 vStar = 0 ∧
    aStar ≠ 4/147 ∧ signed yStar ≠ 6/7 ∧ vStar ≠ 0 := by
  have h := keeps_counts.2.2.2.2.2.2
  refine ⟨?_, ?_⟩
  · rw [residual,radiusSq,h,mul_assoc 64,h,mul_zero,add_zero]
    exact on_shell yStar
  · norm_num [aStar,yStar,signed,rad,vStar,e₁,e₂,e₃,denominator]

/-- The two signs change only the active mean. -/
theorem coarse {a b u : ℝ} (ha : 0 < a) (hb : b ≠ 0) :
    residual a b u (u^2) = 0 ∧ residual a b (-u) (u^2) = 0 ↔
    u = 0 ∧ base a b = 0 := by
  constructor
  · rintro ⟨h₁,h₂⟩
    have e : 24*((b^2+a^2*u^2)+a*(1-u^2))*b*a*u = 0 := by
      calc
        _ = residual a b u (u^2) - residual a b (-u) (u^2) := by
          unfold residual radiusSq
          ring
        _ = 0 := by rw [h₁,h₂,sub_zero]
    have hpos : 0 ≤ a*(1-u^2) := by
      have q := h₁
      unfold residual at q
      linarith only [q,sq_nonneg (radiusSq a b u (u^2))]
    have n : 24*((b^2+a^2*u^2)+a*(1-u^2))*b*a ≠ 0 :=
      mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num)
        (add_pos_of_pos_of_nonneg (add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero hb)
          (mul_nonneg (sq_nonneg a) (sq_nonneg u))) hpos).ne') hb) ha.ne'
    have z := (mul_eq_zero.mp e).resolve_left n
    refine ⟨z,?_⟩
    rw [z] at h₁
    simpa [base,residual,radiusSq] using h₁
  · rintro ⟨rfl,e⟩
    simpa [base,residual,radiusSq] using e

/-- Two disjoint negative sets leave positive flat mass outside their union. -/
theorem disjoint {F S T : ℝ} (h : S+T < F) : F-2*S ≠ 0 ∨ F-2*T ≠ 0 := by
  by_contra! no
  linarith only [h,no.1,no.2]

theorem fine {a b v : ℝ} (ha : 0 < a) (hp : b^2+a ≤ 1)
    (h : base a b = 0) (hv : 0 ≤ v) (e : residual a b 0 v = 0) : v = 0 := by
  rw [split,h,zero_add,mul_zero,add_zero] at e
  exact ((sharp ha hp hv).2.mp e).2

theorem two_shells {a b c : ℝ} (ha : 0 < a)
    (hb : base a b = 0) (hc : base a c = 0) : b^2 = c^2 := by
  have p : 0 < b^2 + a + (c^2+a) :=
    add_pos (add_pos_of_nonneg_of_pos (sq_nonneg b) ha)
      (add_pos_of_nonneg_of_pos (sq_nonneg c) ha)
  unfold base at hb hc
  have e : (b^2 - c^2) * (b^2+a+(c^2+a)) = 0 := by linarith only [hb,hc]
  exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right p.ne')

/-- A mixed circular list has a strict upward jump. Seventeen windows, those
containing its incoming element, have sums at least the jump. This is the
only local incidence assumption of the result. -/
theorem windows {I : Type*} [Fintype I] [DecidableEq I] (s : I → ℝ)
    (F : ℝ) (card : Fintype.card I = 286) (pos : ∀ k, 0 < s k)
    (total : ∑ k, s k = 17*F)
    (same : ∀ i j, (F-2*s i)^2 = (F-2*s j)^2)
    (inc : (∃ i j, s i ≠ s j) → ∃ i j, ∃ D : Finset I,
      s j < s i ∧ D.card = 17 ∧ ∀ k ∈ D, s i - s j ≤ s k) :
    ∀ i j, s i = s j := by
  by_contra! no
  obtain ⟨i,j,D,h,hd,hh⟩ := inc no
  have key (k : I) : s k = s i ∨ s k = F-s i := by
    have e : (s k - s i)*(s k-(F-s i)) = 0 := by linarith only [same k i]
    simpa only [mul_eq_zero,sub_eq_zero] using e
  have swap := (key j).resolve_left h.ne
  have lo (k : I) : s j ≤ s k := by
    rcases key k with e|e <;> linarith only [h,swap,e]
  have avg := sum_le_sum (s := (univ : Finset I)) (fun k _ => lo k)
  rw [total,sum_const,card_univ,card,nsmul_eq_mul] at avg
  norm_num at avg
  have large (k : I) (hk : k ∈ D) : s k = s i := by
    refine (key k).resolve_right ?_
    intro e
    linarith only [hh k hk,e,avg,swap,pos j]
  have point (k : I) : s j + (if k ∈ D then s i - s j else 0) ≤ s k := by
    split
    · next hk => linarith only [large k hk]
    · simpa using lo k
  have agg := sum_le_sum (s := (univ : Finset I)) (fun k _ => point k)
  rw [total,sum_add_distrib,sum_const,card_univ,card,nsmul_eq_mul,
      ← sum_filter] at agg
  simp [hd] at agg
  linarith only [agg,swap,pos j]

/-- A step having one orbit admits only constant nonincreasing readings. -/
theorem constant_cycle {I : Type*} (step : I → I)
    (orbit : ∀ i j, ∃ n : ℕ, (step^[n]) i = j)
    (f : I → ℝ) (mono : ∀ i, f (step i) ≤ f i) :
    ∀ i j, f i = f j := by
  have h (i : I) (n : ℕ) : f ((step^[n]) i) ≤ f i := by
    induction n with
    | zero => exact le_rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact (mono _).trans ih
  have hl (i j : I) : f j ≤ f i := by
    obtain ⟨n,rfl⟩ := orbit i j
    exact h i n
  exact fun i j => le_antisymm (hl j i) (hl i j)

/-- s i is the window beginning at i. A shift removes x i and admits
x (jump i). For the 286-cycle, jump advances 17 positions. -/
theorem equal_flats {I : Type*} [Fintype I] [DecidableEq I]
    (x s : I → ℝ) (F : ℝ) (step jump : I → I) (card : Fintype.card I = 286)
    (orbit : ∀ i j, ∃ n : ℕ, (step^[n]) i = j)
    (reach : ∀ i j, ∃ n : ℕ, (jump^[n]) i = j)
    (weight : ∀ i, 0 < x i) (pos : ∀ k, 0 < s k)
    (total : ∑ k, s k = 17*F)
    (moving : ∀ i, s (step i) - s i = x (jump i) - x i)
    (seen : ∀ i, ∃ D : Finset I, D.card = 17 ∧ ∀ k ∈ D, x i ≤ s k)
    (same : ∀ i j, (F-2*s i)^2 = (F-2*s j)^2) :
    ∀ i j, x i = x j := by
  have e : ∀ i j, s i = s j := by
    refine windows s F card pos total same ?_
    intro mixed
    have up : ∃ i, s i < s (step i) := by
      by_contra! no
      obtain ⟨i,j,h⟩ := mixed
      exact h (constant_cycle step orbit s no i j)
    obtain ⟨i,hi⟩ := up
    obtain ⟨D,len,mem⟩ := seen (jump i)
    refine ⟨step i,i,D,hi,len,?_⟩
    intro k hk
    linarith only [mem k hk,moving i,weight i]
  exact constant_cycle jump reach x
    (fun i => by linarith only [moving i,e (step i) i])

#print axioms constant_cycle
#print axioms equal_flats
#print axioms coarse
#print axioms disjoint
#print axioms fine
#print axioms two_shells
#print axioms windows

#print axioms restore
#print axioms split
#print axioms physical
#print axioms lower
#print axioms sharp
#print axioms average
#print axioms rigidity
#print axioms crossing_iff
#print axioms cell_zero
#print axioms on_shell
#print axioms inverse
#print axioms counted
#print axioms distinct
#print axioms shell_order
#print axioms ratio_unique
#print axioms ratio_counted
#print axioms ray
#print axioms law
#print axioms positive
#print axioms changed
#print axioms tilt_read
#print axioms pair
#print axioms mimic
#print axioms uncalibrated
#print axioms keeps_counts
#print axioms equal_groups

end
end FreeMass
