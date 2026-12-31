import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-! When exchange on primitive shifts forces a unique joint return. -/
namespace Exchange
noncomputable section
set_option autoImplicit false
variable {A : Type*} [AddCommGroup A] {q : A → ℝ} {x y a b : A}

/-- Balanced mixing with one allowed translation. -/
def Shift (q : A → ℝ) (a : A) : Prop :=
  ∀ x, q (x + a) + q (x - a) = 2 * q x + 2 * q a

/-- Harmonicity alone on a translation. -/
def Flat (q : A → ℝ) (a : A) : Prop :=
  ∀ x, q (x + a) + q (x - a) = 2 * q x

theorem ray (f : A → ℝ) (s : A) (c : ℝ)
    (h : ∀ t, f (t + s) + f (t - s) = 2 * f t + 2 * c)
    (t : A) (n : ℕ) :
    f (t + n • s) = f t + (n:ℝ) * (f (t+s) - f t) + n * ((n:ℝ) - 1) * c := by
  induction n using Nat.twoStepInduction with
  | zero => simp
  | one => simp
  | more i h0 h1 =>
    have h2 := h (t + (i + 1) • s)
    rw [show t + (i + 1) • s + s = t + (i+2) • s by rw [succ_nsmul s (i+1)]; abel,
        show t + (i + 1) • s - s = t + i • s by rw [succ_nsmul]; abel,
        h0, h1] at h2
    push_cast at *
    linear_combination h2

theorem Flat.rayEq (h : Flat q y) (x : A) (n : ℕ) :
    q (x+n • y) = q x + (n:ℝ) * (q (x+y) - q x) := by
  simpa using ray q y 0 (fun t => by simpa using h t) x n

theorem Flat.strip (h : Flat q y) (x : A) (n : ℕ)
    (hp : 0 ≤ q (x+n • y)) (hm : 0 ≤ q (x - n • y)) :
    n * |q (x+y) - q x| ≤ q x := by
  have h' : Flat q (-y) := by
    intro t
    rw [sub_neg_eq_add, ← sub_eq_add_neg, add_comm]
    exact h t
  have r := h'.rayEq x n
  rw [smul_neg, ← sub_eq_add_neg, ← sub_eq_add_neg, (show q (x-y) = 2 * q x - q (x+y) by linarith [h x])] at r
  rw [r] at hm
  rw [h.rayEq] at hp
  rw [← abs_of_nonneg (show 0 ≤ (n:ℝ) by positivity), ← abs_mul, abs_le]
  constructor <;> linarith

theorem Flat.constant (h : Flat q y) (hn : ∀ x, 0 ≤ q x) (x : A) :
    q (x+y) = q x := by
  by_contra hh
  have hpos : 0 < |q (x+y) - q x| := abs_pos.mpr (sub_ne_zero.mpr hh)
  obtain ⟨n, hn'⟩ := exists_nat_gt (q x / |q (x+y) - q x|)
  exact (not_lt_of_ge (h.strip x n (hn _) (hn _))) ((div_lt_iff₀ hpos).mp hn')


theorem Shift.even (h0 : q 0 = 0) (h : Shift q a) : q (-a) = q a := by
  have e := h 0
  rw [zero_add, zero_sub, h0] at e
  linarith

theorem Shift.neg (h0 : q 0 = 0) (h : Shift q a) : Shift q (-a) := by
  intro x
  rw [sub_neg_eq_add, ← sub_eq_add_neg, add_comm, h.even h0]
  exact h x

theorem Shift.nsmul (h0 : q 0 = 0) (h : Shift q a) (n : ℕ) :
    q (n • a) = (n:ℝ)^2 * q a := by
  have e := ray q a (q a) h 0 n
  rw [zero_add, zero_add, h0] at e
  linear_combination e

theorem Shift.zsmul (h0 : q 0 = 0) (h : Shift q a) (n : ℤ) :
    q (n • a) = (n:ℝ)^2 * q a := by
  cases n with
  | ofNat m =>
    rw [Int.ofNat_eq_natCast, natCast_zsmul, h.nsmul h0]
    norm_cast
  | negSucc m =>
    rw [Int.negSucc_eq, show (m:ℤ)+1 = ((m+1:ℕ):ℤ) by simp,
      neg_smul, natCast_zsmul, ← smul_neg, (h.neg h0).nsmul h0, h.even h0]
    push_cast
    ring

theorem Shift.diag (h0 : q 0 = 0) (ha : Shift q a) (hb : Shift q b) (n : ℕ) :
    q (n • (a+b)) = (n:ℝ)^2 * q (a+b) := by
  rw [smul_add]
  have r := ray q b (q b) hb (n • a) n
  rw [ha.nsmul h0, add_comm (n • a) b] at r
  have s := ray q a (q a) ha b n
  rw [add_comm b a] at s
  rw [r, s]
  ring

def delta (q : A → ℝ) (x d : A) : ℝ := q (x+d) + q (x-d) - 2 * q x

theorem delta_zero (q : A → ℝ) (x : A) : delta q x 0 = 0 := by
  simp [delta, two_mul]

theorem Shift.delta_dir (h : Shift q a) (x : A) : Shift (delta q x) a := by
  intro b
  simp only [delta, ← add_assoc, show x - (b + a) = (x-b)-a by abel,
    show x - (b - a) = x-b+a by abel, show x + (b - a) = x+b-a by abel]
  linarith [h (x+b), h (x-b), h x]

theorem Shift.delta_flat (h : Shift q a) (d : A) : Flat (fun x => delta q x d) a := by
  intro t
  simp only [delta, show t + a + d = t + d + a by abel,
    show t + a - d = t-d+a by abel, show t - a + d = t+d-a by abel,
    show t - a - d = t-d-a by abel]
  linarith [h (t+d), h (t-d), h t]

theorem delta_nonneg (hn : ∀ x, 0 ≤ q x) (ha : Shift q a) (hb : Shift q b) (x : A) :
    0 ≤ delta q x (a+b) := by
  by_contra! neg
  obtain ⟨n, h⟩ := exists_nat_gt ((2 * q x) / -delta q x (a+b))
  have hp : 0 < -delta q x (a+b) := neg_pos.mpr neg
  have bl := (div_lt_iff₀ hp).mp h
  have he := (ha.delta_dir x).diag (delta_zero q x) (hb.delta_dir x) n
  have hi : (n:ℝ) ≤ (n:ℝ)^2 := by exact_mod_cast Nat.le_self_pow (by decide) n
  have scale := mul_le_mul_of_nonneg_right hi hp.le
  unfold delta at *
  linarith [hn (x+n • (a+b)), hn (x-n • (a+b))]

theorem closure {S : Set A} (hS : ∀ y, y ∈ AddSubgroup.closure S)
    (h0 : q 0 = 0) (hn : ∀ x, 0 ≤ q x) (gen : ∀ a ∈ S, Shift q a) :
    ∀ d, Shift q d := by
  intro d
  induction hS d using AddSubgroup.closure_induction with
  | mem y hy => exact gen y hy
  | zero => intro x; simp [h0, two_mul]
  | neg y _ ih => exact ih.neg h0
  | add a b _ _ ha hb =>
    have same : ∀ t x, delta q (x+t) (a+b) = delta q x (a+b) := by
      intro t
      induction hS t using AddSubgroup.closure_induction with
      | mem y hy => exact ((gen y hy).delta_flat (a+b)).constant (delta_nonneg hn ha hb)
      | zero => simp
      | add y z _ _ u v =>
        intro x
        rw [← add_assoc, v, u]
      | neg y _ u =>
        intro x
        exact (show delta q (x + -y) (a+b) = delta q x (a+b) by
          have := u (x + -y)
          rw [show x + -y + y = x by abel] at this
          exact this.symm)
    have e : q (-(a+b)) = q (a+b) := by
      have v := hb (-a)
      rw [← neg_add', ha.even h0, show -a + b = b - a by abel] at v
      have t := ha b
      rw [add_comm b a] at t
      linarith
    intro x
    have r := same x 0
    rw [zero_add] at r
    unfold delta at r
    rw [zero_add, zero_sub, h0, e] at r
    linarith

/-- A zero-charge direction cannot change any charge, by exchange and positivity. -/
theorem invariant (hx : Shift q y) (hy : q y = 0) (hn : ∀ x, 0 ≤ q x) (x : A) :
    q (x+y) = q x := by
  have h : Flat q y := by intro z; simpa [hy] using hx z
  exact h.constant hn x

/-- An old calibrated ray and its kernel already force the rank-one return. -/
theorem rank_one {S : Set A} (hS : ∀ y, y ∈ AddSubgroup.closure S)
    (h0 : q 0 = 0) (hn : ∀ x, 0 ≤ q x) (gen : ∀ a ∈ S, Shift q a)
    (L : A →+ ℤ) (F : A) (hp : 0 < L F) (cal : q F = (L F:ℝ))
    (null : ∀ y, L y = 0 → q y = 0) (x : A) :
    (L F:ℝ) * q x = (L x:ℝ)^2 := by
  have ex := closure hS h0 hn gen
  have hz : L ((L x) • F - (L F) • x) = 0 := by
    rw [map_sub, map_zsmul, map_zsmul, smul_eq_mul, smul_eq_mul]
    ring
  have eq := invariant (ex _) (null _ hz) hn ((L F) • x)
  rw [show (L F) • x + ((L x) • F - (L F) • x) = (L x) • F by abel,
      (ex F).zsmul h0, (ex x).zsmul h0, cal] at eq
  apply mul_left_cancel₀ (show (L F:ℝ) ≠ 0 by exact_mod_cast hp.ne')
  linear_combination -eq

/-- Sufficiency is sharp, the proposed charge passes every exchange. -/
theorem sharp (L : A →+ ℤ) (F : A) (hp : 0 < L F) :
    let r := fun x => (L x:ℝ)^2 / (L F:ℝ)
    r 0 = 0 ∧ (∀ x, 0 ≤ r x) ∧ (∀ a, Shift r a) ∧ r F = (L F:ℝ)
      ∧ (∀ y, L y = 0 → r y = 0) := by
  have hf : 0 < (L F:ℝ) := by exact_mod_cast hp
  dsimp only
  refine ⟨by simp, fun x => by positivity, ?_, ?_, fun y hy => by simp [hy]⟩
  · intro a x
    dsimp only
    rw [map_add, map_sub]
    push_cast
    ring
  · field_simp

theorem null_spans {S : Set A} (hS : ∀ y, y ∈ AddSubgroup.closure S)
    (h0 : q 0 = 0) (hn : ∀ x, 0 ≤ q x)
    (ex : ∀ a, Shift q a) (L : A →+ A) (null : ∀ a ∈ S, q (L a) = 0) :
    ∀ x, q (L x) = 0 := by
  intro x
  induction hS x using AddSubgroup.closure_induction with
  | zero => rwa [map_zero]
  | mem y hy => exact null y hy
  | neg y _ ih => rw [map_neg, (ex _).even h0, ih]
  | add a b _ _ ha hb => rw [map_add, invariant (ex _) hb hn, ha]

/-- Only generator-many kernel checks are needed. -/
theorem rank_generators {S : Set A} (hS : ∀ y, y ∈ AddSubgroup.closure S)
    (h0 : q 0 = 0) (hn : ∀ x, 0 ≤ q x) (gen : ∀ a ∈ S, Shift q a)
    (L : A →+ ℤ) (F : A) (hp : 0 < L F) (cal : q F = (L F:ℝ))
    (null : ∀ a ∈ S, q ((L a) • F - (L F) • a) = 0) (x : A) :
    (L F:ℝ) * q x = (L x:ℝ)^2 := by
  let P : A →+ A := {
    toFun := fun z => (L z) • F - (L F) • z
    map_zero' := by simp
    map_add' := fun a b => by rw [map_add, add_smul, smul_add]; abel }
  have ex := closure hS h0 hn gen
  apply rank_one hS h0 hn gen L F hp cal _ x
  intro y hy
  have hy' : q ((L y) • F - (L F) • y) = 0 := null_spans hS h0 hn ex P null y
  rw [hy, zero_smul, zero_sub, (ex _).even h0, (ex y).zsmul h0] at hy'
  have hne : 0 < (L F:ℝ) := by exact_mod_cast hp
  exact (mul_eq_zero.mp hy').resolve_left (by positivity)

/-- N is the total charge. Along x+nF the calibrated cross term is L x. -/
theorem residual {S : Set A} (hS : ∀ y, y ∈ AddSubgroup.closure S)
    (h0 : q 0 = 0) (hn : ∀ x, 0 ≤ q x) (gen : ∀ a ∈ S, Shift q a)
    (L : A →+ ℤ) (F : A) (cal : q F = (L F:ℝ))
    (N : A → ℝ) (eN : ∀ a, Shift N a) (le : ∀ x, q x ≤ N x)
    (NF : N F = (L F:ℝ))
    (dot : ∀ x, N ((L F) • x - (L x) • F) =
      (L F:ℝ)^2 * N x - (L F:ℝ) * (L x:ℝ)^2) (x : A) :
    q ((L F) • x - (L x) • F) = (L F:ℝ)^2 * q x - (L F:ℝ) * (L x:ℝ)^2 := by
  have ex := closure hS h0 hn gen
  have n0 : N 0 = 0 := by
    have e := eN 0 0
    rw [zero_add, sub_zero] at e
    linarith
  let R := fun y => N y - q y
  have rp : ∀ y, 0 ≤ R y := fun y => sub_nonneg.mpr (le y)
  have r0 : R 0 = 0 := by simp [R,n0,h0]
  have re : ∀ y, Shift R y := by
    intro y t
    unfold R
    linarith [ex y t, eN y t]
  have nul : R (-((L x) • F)) = 0 := by
    rw [(re _).even r0, (re _).zsmul r0]
    simp [R,cal,NF]
  have r := invariant (re _) nul rp ((L F) • x)
  rw [← sub_eq_add_neg, (re _).zsmul r0] at r
  unfold R at r
  rw [dot] at r
  linear_combination -r

/-- One scalar budget over a finite family of generating letters forces equality. -/
theorem budget {S : Finset A} (hS : ∀ y, y ∈ AddSubgroup.closure (S : Set A))
    (h0 : q 0 = 0) (hn : ∀ x, 0 ≤ q x) (gen : ∀ a ∈ S, Shift q a)
    (L : A →+ ℤ) (F : A) (hp : 0 < L F) (cal : q F = (L F:ℝ))
    (N : A → ℝ) (eN : ∀ a, Shift N a) (le : ∀ x, q x ≤ N x)
    (NF : N F = (L F:ℝ))
    (dot : ∀ x, N ((L F) • x - (L x) • F) =
      (L F:ℝ)^2 * N x - (L F:ℝ) * (L x:ℝ)^2)
    (cap : (L F:ℝ) * ∑ a ∈ S, q a ≤ ∑ a ∈ S, (L a:ℝ)^2) (x : A) :
    (L F:ℝ) * q x = (L x:ℝ)^2 := by
  have ex := closure hS h0 hn gen
  have eq := residual hS h0 hn gen L F cal N eN le NF dot
  have H : (∑ a ∈ S, q ((L F) • a - (L a) • F)) ≤ 0 := by
    simp_rw [eq]
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
    have hne : 0 < (L F:ℝ) := by exact_mod_cast hp
    linarith [mul_le_mul_of_nonneg_left cap hne.le]
  have hv := Finset.sum_eq_zero_iff_of_nonneg
    (s := S) (f := fun a => q ((L F) • a - (L a) • F)) (fun _ _ => hn _)
  have z := hv.mp (le_antisymm H (Finset.sum_nonneg (fun _ _ => hn _)))
  apply rank_generators hS h0 hn gen L F hp cal _ x
  intro a ha
  rw [← neg_sub, (ex _).even h0]
  exact z a ha

section Integral
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def letter (i : ι) (j : ι) := if i = j then (1:ℤ) else 0

def pairing (F : ι → ℤ) : (ι → ℤ) →+ ℤ where
  toFun x := ∑ i, x i * F i
  map_zero' := by simp
  map_add' x y := by simp [add_mul, Finset.sum_add_distrib]

def whole (F : ι → ℤ) : ℝ := ∑ i, (F i : ℝ)^2

omit [DecidableEq ι] in
theorem cast_pair (F x : ι → ℤ) :
    (pairing F x : ℝ) = ∑ i, (x i : ℝ) * (F i : ℝ) := by
  simp [pairing]

omit [DecidableEq ι] in
theorem letter_exchange (F : ι → ℤ) :
    Shift whole F := by
  intro x
  simp only [whole, Pi.add_apply, Pi.sub_apply, Int.cast_add, Int.cast_sub,
    Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl (fun i _ => by ring)

theorem table_budget (F : ι → ℤ) (hF : 0 < whole F) (p : (ι → ℤ) → ℝ)
    (hn : ∀ x, 0 ≤ p x) (le : ∀ x, p x ≤ whole x) (cal : p F = whole F)
    (mix : ∀ i, Shift p (letter i)) (cap : ∑ i : ι, p (letter i) ≤ 1)
    (x : ι → ℤ) :
    whole F * p x = (∑ i, (x i:ℝ) * (F i:ℝ))^2 := by
  classical
  let S := Finset.univ.image (@letter ι _)
  have hS : ∀ y : ι → ℤ, y ∈ AddSubgroup.closure (S : Set (ι → ℤ)) := by
    intro y
    have e : (∑ i, (y i) • letter i) = y := by
      funext j
      rw [Finset.sum_apply]
      simp [Pi.smul_apply, letter]
    rw [← e]
    apply sum_mem
    intro i _
    exact AddSubgroup.zsmul_mem _ (AddSubgroup.subset_closure
      (show letter i ∈ (S : Set (ι → ℤ)) from Finset.mem_image_of_mem _ (Finset.mem_univ i))) _
  have inj : Function.Injective (@letter ι _) := by
    intro i j h
    by_contra hne
    have hh := congrFun h j
    simp [letter,hne] at hh
  have hg : ∀ a ∈ S, Shift p a := by
    intro a ha
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp ha
    exact mix i
  let L := pairing F
  have hf : whole F = (L F:ℝ) := by
    rw [show L = pairing F from rfl, cast_pair]
    simp [whole, pow_two]
  have hp : 0 < L F := by rw [hf] at hF; exact_mod_cast hF
  have h0 : p 0 = 0 := le_antisymm (by simpa [whole] using le 0) (hn _)
  have hd : ∀ t, whole ((L F) • t - (L t) • F) =
      (L F:ℝ)^2 * whole t - (L F:ℝ) * (L t:ℝ)^2 := by
    intro t
    have he : whole ((L F) • t - (L t) • F) =
      (L F:ℝ)^2 * whole t - 2 * L F * L t * (∑ i, (t i:ℝ) * F i) +
        (L t:ℝ)^2 * whole F := by
      simp only [whole, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, Int.cast_sub, Int.cast_mul,
        Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl (fun i _ => by ring)
    rw [he, ← cast_pair, hf]
    show (L F:ℝ)^2 * whole t - 2 * L F * L t * (L t : ℝ) + _ = _
    ring
  have hc : (L F:ℝ) * ∑ a ∈ S, p a ≤ ∑ a ∈ S, (L a:ℝ)^2 := by
    unfold S
    rw [Finset.sum_image inj.injOn, Finset.sum_image inj.injOn]
    have ht : ∀ i : ι, L (letter i) = F i := by
      intro i
      simp [L,pairing,letter]
    simp_rw [ht]
    rw [← hf]
    simpa [whole] using mul_le_mul_of_nonneg_left cap hF.le
  rw [hf, ← cast_pair]
  exact budget hS h0 hn hg L F hp (cal.trans hf) whole letter_exchange le hf hd hc x

end Integral
end
end Exchange
#print axioms Exchange.Flat.strip
#print axioms Exchange.closure
#print axioms Exchange.rank_one
#print axioms Exchange.sharp
#print axioms Exchange.rank_generators
#print axioms Exchange.residual
#print axioms Exchange.budget
#print axioms Exchange.table_budget
