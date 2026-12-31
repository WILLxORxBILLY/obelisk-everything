import Budget

/- Work on the attained set. The receipt must retain the old record and
   authenticate a designated target. Forgetting without such a join changes the problem. -/
set_option autoImplicit false
namespace Capture
open Finset SignedReceipt
open scoped Classical
noncomputable section

variable {Ω R A B : Type*} [Fintype Ω]
variable [Fintype R] [Fintype A] [Fintype B]
variable {w : Ω → ℝ} (hw : ∀ i, 0 < w i)

def Keeps (w x v : Ω → ℝ) (r : Ω → R) :=
  ∀ i, (predict w x r i)^2 = v i

def Cost (w x : Ω → ℝ) (r : Ω → R) (a : Ω → A) :=
  U w x r - U w x (SignedReceipt.join r a)

omit [Fintype Ω] [Fintype R] [Fintype A] in
theorem join_old (r : Ω → R) (a : Ω → A) : finer r (SignedReceipt.join r a) :=
  fun _ _ h => congrArg Prod.fst h

omit [Fintype Ω] [Fintype R] [Fintype A] in
theorem join_target (r : Ω → R) (a : Ω → A) : finer a (SignedReceipt.join r a) :=
  fun _ _ h => congrArg Prod.snd h

omit [Fintype Ω] [Fintype R] [Fintype A] [Fintype B] in
theorem least {r : Ω → R} {a : Ω → A} {s : Ω → B}
    (old : finer r s) (auth : finer a s) : finer (SignedReceipt.join r a) s :=
  fun i j h => Prod.ext (old i j h) (auth i j h)

include hw

theorem energy (x : Ω → ℝ) (r : Ω → R) :
    ∑ i, w i * (x i)^2 = U w x r + ∑ i, w i * (predict w x r i)^2 := by
  simpa [distSq] using projection hw x (fun _ => 0) r (by intro i j h; rfl)

theorem preserves {r : Ω → R} {s : Ω → B} {x v : Ω → ℝ}
    (base : Keeps w x v r) (old : finer r s) :
    Keeps w x v s ↔ predict w x s = predict w x r := by
  constructor
  · intro h
    apply (no_gain hw x old).mp
    have p := energy hw x r
    have q := energy hw x s
    unfold Keeps at base h
    simp_rw [base] at p
    simp_rw [h] at q
    exact add_right_cancel (p.symm.trans q)
  · intro h i
    rw [h,base i]

omit [Fintype R] [Fintype A] in
theorem priced {r : Ω → R} {a : Ω → A} {s : Ω → B} (x : Ω → ℝ)
    (old : finer r s) (auth : finer a s) :
    U w x r - U w x s = Cost w x r a + gain w x (SignedReceipt.join r a) s := by
  unfold Cost
  linarith only [refine_one hw x (least old auth)]

omit [Fintype R] [Fintype A] in
theorem minimal {r : Ω → R} {a : Ω → A} {s : Ω → B} (x : Ω → ℝ)
    (old : finer r s) (auth : finer a s) : Cost w x r a ≤ U w x r - U w x s := by
  exact sub_le_sub_left (decreasing hw x (least old auth)) _

omit [Fintype R] [Fintype A] in
theorem minimal_eq {r : Ω → R} {a : Ω → A} {s : Ω → B} (x : Ω → ℝ)
    (old : finer r s) (auth : finer a s) :
    Cost w x r a = U w x r - U w x s ↔
      predict w x s = predict w x (SignedReceipt.join r a) := by
  unfold Cost
  rw [sub_right_inj]
  exact no_gain hw x (least old auth)

theorem exact_iff {r : Ω → R} {a : Ω → A} {x v : Ω → ℝ}
    (base : Keeps w x v r) :
    (∃ s : Ω → (R × A), finer r s ∧ finer a s ∧ Keeps w x v s) ↔
       Cost w x r a = 0 := by
  constructor
  · rintro ⟨s,old,auth,h⟩
    have e := (no_gain hw x old).mpr ((preserves hw base old).mp h)
    have b := minimal hw x old auth
    have c := decreasing hw x (join_old r a)
    unfold Cost at b ⊢
    linarith only [b,c,e]
  · intro h
    exact ⟨SignedReceipt.join r a, join_old r a, join_target r a,
      (preserves hw base (join_old r a)).mpr
        ((no_gain hw x (join_old r a)).mp (sub_eq_zero.mp h))⟩

theorem strict_price {r : Ω → R} {a : Ω → A} {s : Ω → B} {x v : Ω → ℝ}
    (base : Keeps w x v r) (old : finer r s) (auth : finer a s)
    (bad : ¬ Keeps w x v (SignedReceipt.join r a)) : ¬ Keeps w x v s := by
  intro h
  apply bad
  have b := minimal hw x old auth
  have e := (no_gain hw x old).mpr ((preserves hw base old).mp h)
  have c := decreasing hw x (join_old r a)
  unfold Cost at b
  apply (preserves hw base (join_old r a)).mpr
  apply (no_gain hw x (join_old r a)).mp
  linarith only [b,e,c]

theorem entropy_iff {r : Ω → R} {s : Ω → B} {x v : Ω → ℝ}
    (sign : ∀ i, x i ^ 2 = 1) (base : Keeps w x v r) (old : finer r s) :
    Keeps w x v s ↔ Cnd w x r = Cnd w x s := by
  rw [preserves hw base old,chain_zero hw sign old,no_gain hw x old]

omit [Fintype R] [Fintype B] in
theorem defect_iff {r : Ω → R} {s : Ω → B} {x v : Ω → ℝ}
    (sign : ∀ i, x i ^ 2 = 1) (base : Keeps w x v r) :
    Keeps w x v s ↔ D w x s (fun _ => 1) = D w x r (fun _ => 1) := by
  rw [funext_iff]
  apply forall_congr'
  intro i
  rw [compressed hw x _ s (fun _ _ _ => rfl) sign,
      compressed hw x _ r (fun _ _ _ => rfl) sign, base i, one_mul, one_mul, sub_right_inj]

theorem squeezed {r : Ω → R} {a : Ω → A} {s : Ω → B} {x v : Ω → ℝ}
    (base : Keeps w x v r) (old : finer r a) (shorter : finer a s)
    (top : Keeps w x v s) : Keeps w x v a := by
  have total : finer r s := fun i j e => old i j (shorter i j e)
  apply (preserves hw base old).mpr
  apply (no_gain hw x old).mp
  have h := (no_gain hw x total).mpr ((preserves hw base total).mp top)
  exact le_antisymm (h.symm ▸ decreasing hw x shorter) (decreasing hw x old)

omit hw

/- The sign on one counted active address. Codes need not be surjective. -/

def bitsign (x : Ω → Bool) (i : Ω) : ℝ := if x i then 1 else -1

def count (x : Ω → Bool) (r : Ω → R) (a : R) (b : Bool) : ℕ :=
  ∑ i, if r i = a ∧ x i = b then 1 else 0

def leaf (p q : ℕ) : Prop := 9*p = 119*q ∨ 9*q = 119*p

def FinitePeak (x : Ω → Bool) (r : Ω → R) :=
  Keeps (fun _ => 1) (bitsign x) (fun _ => (55/64 : ℝ)^2) r

omit [Fintype R] in
theorem counts (x : Ω → Bool) (r : Ω → R) (a : R) :
    mass (fun _ => 1) r a = (count x r a true:ℝ) + count x r a false ∧
    moment (fun _ => 1) (bitsign x) r a = (count x r a true:ℝ) - count x r a false := by
  unfold mass moment count bitsign
  push_cast
  rw [← sum_add_distrib,← sum_sub_distrib]
  constructor <;> refine sum_congr rfl (fun i _ => ?_) <;>
    by_cases h : r i = a <;> cases hi : x i <;> simp [h]

theorem ratio (p q : ℕ) (h : 0 < (p:ℝ)+q) :
    (((p:ℝ)-q)/(p+q))^2 = (55/64:ℝ)^2 ↔ leaf p q := by
  rw [sq_eq_sq_iff_eq_or_eq_neg,div_eq_iff h.ne',div_eq_iff h.ne']
  have a : (9:ℝ)*p = 119*q ↔ 9*p = 119*q := by norm_cast
  have b : (9:ℝ)*q = 119*p ↔ 9*q = 119*p := by norm_cast
  rw [leaf,← a,← b]
  apply or_congr <;> constructor <;> intro e <;> linarith

theorem reduced (p q : ℕ) :
    9*p = 119*q ↔ ∃ k : ℕ, p = 119*k ∧ q = 9*k := by
  constructor
  · intro h
    have d : 9 ∣ q :=
      (show Nat.Coprime 9 119 by decide).dvd_of_dvd_mul_left
        (by rw [← h]; exact Nat.dvd_mul_right 9 p)
    obtain ⟨k,hk⟩ := d
    exact ⟨k,by omega,hk⟩
  · rintro ⟨k,h,g⟩
    omega

omit [Fintype R] in
theorem peak_iff (x : Ω → Bool) (r : Ω → R) :
    FinitePeak x r ↔ ∀ i, leaf (count x r (r i) true) (count x r (r i) false) := by
  apply forall_congr'
  intro i
  have h := mass_pos (w:=fun _ => 1) (fun _ => zero_lt_one) r i
  obtain ⟨a,b⟩ := counts x r (r i)
  rw [a] at h
  rw [predict,a,b,ratio _ _ h]

theorem minimum_leaf (p q : ℕ) (h : leaf p q) :
    128 ∣ p+q := by
  unfold leaf at h
  rw [reduced, reduced] at h
  rcases h with ⟨k,h,g⟩|⟨k,h,g⟩ <;> exact ⟨k,by omega⟩

theorem count_total (x : Ω → Bool) (r : Ω → R) :
    (∑ a, (count x r a true + count x r a false)) = Fintype.card Ω := by
  unfold count
  simp_rw [← sum_add_distrib]
  rw [sum_comm]
  have id (i : Ω) (a : R) :
      (if r i = a ∧ x i = true then 1 else 0 : ℕ) +
      (if r i = a ∧ x i = false then 1 else 0 : ℕ) =
      (if r i = a then 1 else 0) := by cases h : x i <;> simp
  simp_rw [id]
  simp

theorem peak_card (x : Ω → Bool) (r : Ω → R) (h : FinitePeak x r) :
    128 * (univ.image r).card ≤ Fintype.card Ω := by
  let c (a : R) := count x r a true + count x r a false
  rw [← count_total x r, mul_comm]
  calc
    _ = ∑ _a ∈ univ.image r, 128 := (sum_const_nat (by intros; rfl)).symm
    _ ≤ ∑ a ∈ univ.image r, c a := by
      apply sum_le_sum
      intro a ha
      obtain ⟨i, _, rfl⟩ := mem_image.mp ha
      have pos := mass_pos (w:=fun _ => 1) (fun _ => zero_lt_one) r i
      rw [(counts x r (r i)).1] at pos
      have hpos : 0 < c (r i) := by unfold c; exact_mod_cast pos
      exact Nat.le_of_dvd hpos (minimum_leaf _ _ ((peak_iff x r).mp h i))
    _ ≤ ∑ a, c a := sum_le_sum_of_subset (subset_univ _)

omit [Fintype A] in
theorem four_sites (x : Ω → Bool) (s : Ω → B) (h : FinitePeak x s)
    (act : Ω → A) (ha : finer act s) (size : Fintype.card Ω = 512) :
    (univ.image act).card ≤ 4 := by
  have h1 := peak_card x s h
  have h2 : (univ.image act).card ≤ (univ.image s).card := by
    let rep (a : A) (h : a ∈ univ.image act) : Ω := Classical.choose (mem_image.mp h)
    have eq (a : A) (h : a ∈ univ.image act) : act (rep a h) = a :=
      (Classical.choose_spec (mem_image.mp h)).2
    let f : ↥(univ.image act) → ↥(univ.image s) :=
      fun a => ⟨s (rep a.val a.property),mem_image_of_mem s (mem_univ _)⟩
    have inj : Function.Injective f := by
      intro a b e
      apply Subtype.ext
      exact (eq a.val a.property).symm.trans
        ((ha _ _ (congrArg Subtype.val e)).trans (eq b.val b.property))
    simpa only [Fintype.card_coe] using Fintype.card_le_of_injective f inj
  omega

theorem copied_peak (x : Ω → Bool) (r : Ω → R) (a : Ω → A) (s : Ω → B)
    (hr : FinitePeak x r) (old : finer r s) (auth : finer a s) (hs : FinitePeak x s) :
    ∀ i, leaf (count x (SignedReceipt.join r a) (r i,a i) true)
      (count x (SignedReceipt.join r a) (r i,a i) false) := by
  have h := squeezed (w:=fun _ => 1) (fun _ => zero_lt_one)
    hr (join_old r a) (least old auth) hs
  exact (peak_iff x (SignedReceipt.join r a)).mp h

theorem split_options (p q : ℕ) (hp : p ≤ 238) (hq : q ≤ 18)
    (keep : leaf p q) :
    (p = 0 ∧ q = 0) ∨ (p = 119 ∧ q = 9) ∨ (p = 238 ∧ q = 18) := by
  unfold leaf at keep
  rw [reduced,reduced] at keep
  rcases keep with ⟨k,h,g⟩|⟨k,h,g⟩ <;> omega

theorem split_bars_peak {x : Ω → Bool} {r : Ω → R} {a : Ω → A} {s : Ω → B}
    (hr : FinitePeak x r) (old : finer r s) (auth : finer a s) (i : Ω)
    (p q : ℕ)
    (hp : count x (SignedReceipt.join r a) (r i,a i) true = p)
    (hq : count x (SignedReceipt.join r a) (r i,a i) false = q)
    (smallp : p ≤ 238) (smallq : q ≤ 18) (live : 0 < p+q) (proper : p+q < 256)
    (off : p+q ≠ 128) : ¬ FinitePeak x s := by
  intro hs
  have e := copied_peak x r a s hr old auth hs i
  rw [hp,hq] at e
  have o := split_options p q smallp smallq e
  omega

/- The variance inside one optimally biased leaf. The newly issued site has
   p positives and q negatives. The complement inherits the other occurrences. -/
def splitGain (N p q : ℝ) : ℝ :=
  (p+q)/N * ((p-q)/(p+q) - 55/64)^2 +
    (N-(p+q))/N * ((N*(55/64)-(p-q))/(N-(p+q)) - 55/64)^2

theorem split_formula (N p q : ℝ) (pos : 0 < p+q) (small : p+q < N) :
    splitGain N p q = (9*p-119*q)^2 / (4096*(p+q)*(N-(p+q))) := by
  have hN : 0 < N := pos.trans small
  have h : 0 < N-(p+q) := sub_pos.mpr small
  unfold splitGain
  field_simp
  ring

theorem split_zero (N p q : ℝ) (pos : 0 < p+q) (small : p+q < N) :
    splitGain N p q = 0 ↔ 9*p=119*q := by
  rw [split_formula N p q pos small, div_eq_zero_iff,
    or_iff_left (mul_pos (mul_pos (by norm_num) pos) (sub_pos.mpr small)).ne',
    sq_eq_zero_iff,sub_eq_zero]

theorem det_unit (p q : ℕ) (n : p + q < 256)
    (unit : 9*p = 119*q+1 ∨ 119*q = 9*p+1) :
    p+q = 57 ∨ p+q = 71 ∨ p+q = 185 ∨ p+q = 199 := by
  omega

theorem unit_products (p q : ℕ) (n : p + q < 256)
    (unit : 9*p = 119*q+1 ∨ 119*q = 9*p+1) :
    ((p:ℝ)+q)*(256-(p+q)) ≤ 13135 := by
  have t := det_unit p q n unit
  have e : (p:ℝ)+q = 57 ∨ (p:ℝ)+q = 71 ∨ (p:ℝ)+q = 185 ∨ (p:ℝ)+q = 199 := by
    exact_mod_cast t
  rcases e with h|h|h|h <;> rw [h] <;> norm_num

theorem split_gap (p q : ℕ) (pos : 0 < p + q) (n : p + q < 256)
    (off : 9*p ≠ 119*q) :
    (1:ℝ)/(4096*13135) ≤ splitGain 256 p q := by
  have a : 0 < (p:ℝ)+q := by exact_mod_cast pos
  have b : (p:ℝ)+q < 256 := by exact_mod_cast n
  rw [split_formula _ _ _ a b,div_le_div_iff₀ (by norm_num)
    (mul_pos (mul_pos (by norm_num) a) (sub_pos.mpr b))]
  by_cases s : 9*p = 119*q+1 ∨ 119*q = 9*p+1
  · have d := unit_products p q n s
    have e : (9*(p:ℝ)-119*q)^2=1 := by
      have t : 9*(p:ℝ) = 119*q+1 ∨ 119*(q:ℝ) = 9*p+1 := by exact_mod_cast s
      rcases t with t|t
      · rw [t]
        ring
      · rw [t]
        ring
    rw [e]
    linarith
  · have big : 119*q+2 ≤ 9*p ∨ 9*p+2 ≤ 119*q := by omega
    have t : 119*(q:ℝ)+2 ≤ 9*p ∨ 9*(p:ℝ)+2 ≤ 119*q := by exact_mod_cast big
    have l : 4 ≤ (9*(p:ℝ)-119*q)^2 := by
      rcases t with t|t
      · nlinarith [sq_nonneg (9*(p:ℝ)-119*q-2)]
      · nlinarith [sq_nonneg (9*(p:ℝ)-119*q+2)]
    linarith only [l,sq_nonneg ((p:ℝ)+q-128)]

theorem attain_gap : splitGain 256 66 5 = (1:ℝ)/(4096*13135) := by
  norm_num [splitGain]


/- A selected site may be a binary event in a much richer transcript. Decode
   the event on actual worlds. This certifies a lower bound for that whole tape. -/

def units (_ : Ω) : ℝ := 1
def blank (_ : Ω) : Unit := ()
def siteMean (x a : Ω → Bool) (b : Bool) :=
  moment units (bitsign x) a b / mass units a b

theorem two_cells (a : Ω → Bool) (g : Bool → ℝ) :
    ∑ i, g (a i) = mass units a true * g true + mass units a false * g false := by
  unfold mass units
  rw [sum_mul,sum_mul,← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  cases e : a i <;> simp

theorem blank_mean (x : Ω → Bool) (n : Fintype.card Ω = 256)
    (sx : ∑ i, bitsign x i = 220) (i : Ω) :
    predict units (bitsign x) blank i = 55/64 := by
  simp [predict,moment,mass,units,blank,n,sx]
  norm_num

theorem event_identity (x a : Ω → Bool) (n : Fintype.card Ω = 256)
    (sx : ∑ i, bitsign x i = 220)
    (p q : ℕ) (hp : count x a true true = p) (hq : count x a true false = q) :
    (U units (bitsign x) blank - U units (bitsign x) a) / 256 = splitGain 256 p q := by
  obtain ⟨u,v⟩ := counts x a true
  rw [hp,hq] at u v
  have mu : mass units a true = (p:ℝ)+q := u
  have nu : moment units (bitsign x) a true = (p:ℝ)-q := v
  have am : mass units a false = 256-((p:ℝ)+q) := by
    have h : mass units a true + mass units a false = 256 := by
      have t := two_cells a (fun _ => 1)
      simpa [n] using t.symm
    linarith only [mu,h]
  have bm : moment units (bitsign x) a false = 256*(55/64)-((p:ℝ)-q) := by
    have h : moment units (bitsign x) a true + moment units (bitsign x) a false = 220 := by
      rw [← sx]
      unfold moment units
      rw [← sum_add_distrib]
      apply sum_congr rfl
      intro i _
      cases hi : a i <;> simp
    linarith only [nu,h]
  have h := refine_one (w:=@units Ω) (fun _ => zero_lt_one) (bitsign x)
    (r:=blank) (s:=a) (fun _ _ _ => rfl)
  rw [h,add_sub_cancel_left,gain,distSq]
  simp_rw [blank_mean x n sx]
  have r := two_cells a (fun b => (siteMean x a b - 55/64)^2)
  change ((∑ i, (1:ℝ) * (siteMean x a (a i) - 55/64)^2)/256) = _
  simp only [one_mul]
  rw [r]
  unfold siteMean splitGain
  rw [mu,nu,am,bm]
  ring

theorem sharp_site_cost (x a : Ω → Bool) (n : Fintype.card Ω = 256)
    (sx : ∑ i, bitsign x i = 220)
    (p q : ℕ) (hp : count x a true true = p) (hq : count x a true false = q)
    (pos : 0 < p + q) (small : p+q < 256) (off : 9*p ≠ 119*q)
    (s : Ω → B) (auth : finer a s) :
    (1:ℝ)/(4096*13135) ≤ (U units (bitsign x) blank - U units (bitsign x) s) / 256 := by
  have h := split_gap p q pos small off
  rw [← event_identity x a n sx p q hp hq] at h
  have m := decreasing (w:=@units Ω) (fun _ => zero_lt_one) (bitsign x) auth
  linarith only [h,m]

theorem gap_all_transcripts (x : Ω → Bool) (n : Fintype.card Ω = 256)
    (sx : ∑ i, bitsign x i = 220) (s : Ω → B)
    (loss : U units (bitsign x) s ≠ U units (bitsign x) blank) :
    (1:ℝ)/(4096*13135) ≤ (U units (bitsign x) blank - U units (bitsign x) s) / 256 := by
  have posU : ∀ i : Ω, 0 < units i := fun _ => zero_lt_one
  have bad : ¬ (∀ i, predict units (bitsign x) s i = 55/64) := by
    intro h
    apply loss.symm
    apply (no_gain posU (bitsign x) (r:=blank) (s:=s) (fun _ _ _ => rfl)).mpr
    funext i
    rw [h i,blank_mean x n sx i]
  push Not at bad
  obtain ⟨i,hi⟩ := bad
  have some : ∃ j, s j ≠ s i := by
    by_contra! h
    apply loss
    exact le_antisymm
      (decreasing posU (bitsign x) (r:=blank) (s:=s) (fun _ _ _ => rfl))
      (decreasing posU (bitsign x) (r:=s) (s:=blank)
        (fun u v _ => (h u).trans (h v).symm))
  obtain ⟨j,hj⟩ := some
  let a (k : Ω) : Bool := decide (s k = s i)
  have hm : mass units a true = mass units s (s i) := by simp [mass,a]
  have hn : moment units (bitsign x) a true = moment units (bitsign x) s (s i) := by
    simp [moment,a]
  let p := count x a true true
  let q := count x a true false
  have mu : mass units a true = (p:ℝ)+q := (counts x a true).1
  have nu : moment units (bitsign x) a true = (p:ℝ)-q := (counts x a true).2
  have pos : 0 < (p:ℝ)+q := by rw [← mu,hm]; exact mass_pos posU s i
  have small : (p:ℝ)+q < 256 := by
    have eq : mass units a true + mass units a false = 256 := by
      simpa [n] using (two_cells a (fun _ => 1)).symm
    have zz := mass_pos posU a j
    have ff : a j = false := by simp [a,hj]
    rw [ff] at zz
    linarith only [zz,mu,eq]
  have off : 9*p ≠ 119*q := by
    intro e
    have d : 9*(p:ℝ) = 119*q := by exact_mod_cast e
    apply hi
    rw [predict,← hm,← hn,mu,nu,div_eq_iff pos.ne']
    linarith only [d]
  exact sharp_site_cost x a n sx p q rfl rfl (by exact_mod_cast pos)
    (by exact_mod_cast small) off s (fun u v e => by simp [a,e])

#print axioms join_old
#print axioms join_target
#print axioms least
#print axioms energy
#print axioms preserves
#print axioms priced
#print axioms minimal
#print axioms minimal_eq
#print axioms exact_iff
#print axioms strict_price
#print axioms entropy_iff
#print axioms defect_iff
#print axioms squeezed
#print axioms counts
#print axioms ratio
#print axioms reduced
#print axioms peak_iff
#print axioms minimum_leaf
#print axioms count_total
#print axioms peak_card
#print axioms four_sites
#print axioms copied_peak
#print axioms split_options
#print axioms split_bars_peak
#print axioms split_formula
#print axioms split_zero
#print axioms det_unit
#print axioms unit_products
#print axioms split_gap
#print axioms attain_gap
#print axioms two_cells
#print axioms blank_mean
#print axioms event_identity
#print axioms sharp_site_cost
#print axioms gap_all_transcripts
end
end Capture
