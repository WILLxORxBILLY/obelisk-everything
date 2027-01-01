import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Tactic
/-! # The share along the way. Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027. (CHAIN step 294)
The growing register. Every two things that are other make a thing, both ways. X is the finite set of meanings there are; N m holds the meanings other to m; t m a is the sum of m and a. The order rule: things come in levels. Level 0 is the start. An act waits for all acts whose younger maker is of an earlier level, and, if that is the same, whose older maker is. So the acts of level i on level j (j at most i) are level 1 + i(i+1)/2 + j. Within a level any order.
1. `all_before`      the things before a level of younger makers n are the start and what all things of the levels below n make: one exact law from prefix to prefix.
2. `one_pass`        one pass brings the shares nearer to even by a fixed part, if they are near enough and 2 lam < h.
3. `levels_shrink`   the largest level grows at most by its square, and so does the whole: its part of the whole goes to nothing.
4. `even_on_the_way` so if one whole pass is near enough, then at EVERY later moment, in any order within the levels, all shares are as near to even as one likes. -/
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
open Finset
namespace EvenWay
variable {X : Type*} [Fintype X] [DecidableEq X]
structure Frame (N : X → Finset X) (t : X → X → X) (h : ℕ) (lam : ℝ) : Prop where
  size : ∀ m, (N m).card = h
  sym : ∀ a m, a ∈ N m → m ∈ N a
  stay : ∀ a m, a ∈ N m → t m a ∈ N m
  comm : ∀ a m, a ∈ N m → t m a = t a m
  back : ∀ a m, a ∈ N m → t m (t m a) = a
  pos : 0 ≤ lam
  spread : ∀ δ : X → ℝ, ∑ m, δ m = 0 → ∑ m, (∑ a ∈ N m, δ a) ^ 2 ≤ lam ^ 2 * ∑ m, δ m ^ 2
variable {N : X → Finset X} {t : X → X → X} {h : ℕ} {lam : ℝ}
/-- what f-many and g-many things make: how many of each meaning -/
def made (N : X → Finset X) (t : X → X → X) (f g : X → ℝ) (m : X) : ℝ := ∑ a ∈ N m, f a * g (t m a)
theorem swap (F : Frame N t h lam) (m : X) (f : X → ℝ) : ∑ a ∈ N m, f (t m a) = ∑ a ∈ N m, f a :=
  Finset.sum_nbij' (t m) (t m) (fun a ha => F.stay a m ha) (fun a ha => F.stay a m ha) (fun a ha => F.back a m ha) (fun a ha => F.back a m ha) (fun a ha => rfl)
theorem made_comm (F : Frame N t h lam) (f g : X → ℝ) (m : X) : made N t f g m = made N t g f m := by
  unfold made; rw [← swap F m fun a => f a * g (t m a)]
  exact Finset.sum_congr rfl fun a ha => by rw [F.back a m ha, mul_comm]
theorem total (F : Frame N t h lam) (f g : X → ℝ) : ∑ m, made N t f g m = ∑ a, f a * ∑ b ∈ N a, g b := by
  unfold made
  rw [Finset.sum_comm' (s := univ) (t := fun m => N m) (t' := univ) (s' := fun a => N a) (fun m a => ⟨fun h => ⟨F.sym _ _ h.2, mem_univ _⟩, fun h => ⟨mem_univ _, F.sym _ _ h.1⟩⟩)]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.mul_sum, ← swap F a fun b => f a * g b]
  exact Finset.sum_congr rfl fun m hm => by rw [F.comm a m (F.sym _ _ hm)]
theorem made_add (f g k : X → ℝ) (m : X) : made N t f (fun x => g x + k x) m = made N t f g m + made N t f k m := by
  unfold made; rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun a _ => by ring
theorem made_nonneg {f g : X → ℝ} (hf : ∀ x, 0 ≤ f x) (hg : ∀ x, 0 ≤ g x) (m : X) : 0 ≤ made N t f g m := Finset.sum_nonneg fun a _ => mul_nonneg (hf _) (hg _)
theorem total_le (F : Frame N t h lam) {f g : X → ℝ} (hf : ∀ x, 0 ≤ f x) (hg : ∀ x, 0 ≤ g x) : ∑ m, made N t f g m ≤ (∑ a, f a) * ∑ a, g a := by
  rw [total F, Finset.sum_mul]
  exact Finset.sum_le_sum fun a _ => mul_le_mul_of_nonneg_left (Finset.sum_le_univ_sum_of_nonneg hg) (hf a)

/-! ## Lengths -/
noncomputable def len (v : X → ℝ) : ℝ := Real.sqrt (∑ m, v m ^ 2)
theorem len_nonneg (v : X → ℝ) : 0 ≤ len v := Real.sqrt_nonneg _
theorem len_sq (v : X → ℝ) : len v ^ 2 = ∑ m, v m ^ 2 := Real.sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _)
theorem len_eq (v : X → ℝ) : len v = ‖(WithLp.equiv 2 (X → ℝ)).symm v‖ := by
  rw [EuclideanSpace.norm_eq]; unfold len; congr 1; exact Finset.sum_congr rfl fun m _ => by simp
theorem len_add (u v : X → ℝ) : len (fun m => u m + v m) ≤ len u + len v := by
  rw [len_eq, len_eq, len_eq]; exact norm_add_le ((WithLp.equiv 2 (X → ℝ)).symm u) ((WithLp.equiv 2 (X → ℝ)).symm v)
theorem len_mul (c : ℝ) (v : X → ℝ) : len (fun m => c * v m) = |c| * len v := by
  unfold len; rw [show ∑ m, (c * v m) ^ 2 = c ^ 2 * ∑ m, v m ^ 2 by rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring, Real.sqrt_mul (sq_nonneg c), Real.sqrt_sq_eq_abs]
theorem len_le {v : X → ℝ} {c : ℝ} (hc : 0 ≤ c) (hv : ∑ m, v m ^ 2 ≤ c ^ 2) : len v ≤ c := by rw [← Real.sqrt_sq hc]; exact Real.sqrt_le_sqrt hv
theorem len_all {v : X → ℝ} {c : ℝ} (hc : 0 ≤ c) (hv : ∀ m, |v m| ≤ c) : len v ≤ Real.sqrt (Fintype.card X) * c := by
  refine len_le (mul_nonneg (Real.sqrt_nonneg _) hc) ?_
  rw [mul_pow, Real.sq_sqrt (Nat.cast_nonneg _)]
  calc ∑ m, v m ^ 2 ≤ ∑ _m : X, c ^ 2 := Finset.sum_le_sum fun m _ => by rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) (hv m) 2
    _ = _ := by rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
theorem abs_le_abs_of_sq_le_sq {x y : ℝ} (h : x ^ 2 ≤ y ^ 2) : |x| ≤ |y| := sq_le_sq.1 h
theorem one_le_len (v : X → ℝ) (m : X) : |v m| ≤ len v := by
  unfold len; rw [← Real.sqrt_sq_eq_abs]; exact Real.sqrt_le_sqrt (Finset.single_le_sum (f := fun m => v m ^ 2) (fun _ _ => sq_nonneg _) (mem_univ m))
/-- the part of each meaning, less the even share; not yet divided by the total -/
noncomputable def off (c : X → ℝ) (m : X) : ℝ := c m - (∑ x, c x) / Fintype.card X
theorem len_off {c : X → ℝ} (hc : ∀ x, 0 ≤ c x) : len (off c) ≤ ∑ x, c x := by
  have T0 : 0 ≤ ∑ x, c x := Finset.sum_nonneg fun x _ => hc x
  refine len_le T0 ?_
  rcases Nat.eq_zero_or_pos (Fintype.card X) with z | pos
  · haveI := Fintype.card_eq_zero_iff.1 z; simp
  have kp : (0:ℝ) < Fintype.card X := by exact_mod_cast pos
  have e : ∑ m, off c m ^ 2 = ∑ m, c m ^ 2 - (∑ x, c x) ^ 2 / Fintype.card X := by
    unfold off
    calc _ = ∑ m, (c m ^ 2 - 2 * ((∑ x, c x) / Fintype.card X) * c m + ((∑ x, c x) / Fintype.card X) ^ 2) := Finset.sum_congr rfl fun _ _ => by ring
      _ = _ := by rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]; field_simp; ring
  rw [e]
  have s : ∑ m, c m ^ 2 ≤ (∑ x, c x) ^ 2 := Finset.sum_sq_le_sq_sum_of_nonneg fun x _ => hc x
  have : 0 ≤ (∑ x, c x) ^ 2 / Fintype.card X := by positivity
  linarith

/-! ## One pass -/
/-- **One pass.** c things, T in all. What they make has total near h/K of T², and its shares are nearer to even -/
theorem one_pass (F : Frame N t h lam) (ne : 0 < Fintype.card X) (c : X → ℝ) :
    |∑ m, made N t c c m - h / Fintype.card X * (∑ x, c x) ^ 2| ≤ lam * len (off c) ^ 2 ∧
    len (off (made N t c c)) ≤ 2 * lam / Fintype.card X * |∑ x, c x| * len (off c) + (Real.sqrt (Fintype.card X) + lam / Real.sqrt (Fintype.card X)) * len (off c) ^ 2 := by
  have kp : (0:ℝ) < Fintype.card X := by exact_mod_cast ne
  set K : ℝ := (Fintype.card X : ℝ) with hK
  set T := ∑ x, c x with hT
  set e := T / K with he
  set δ := off c with hδ
  have cd : ∀ x, c x = e + δ x := fun x => by rw [hδ]; unfold off; ring
  have z : ∑ m, δ m = 0 := by
    have : ∑ x, c x = ∑ x, (e + δ x) := Finset.sum_congr rfl fun x _ => cd x
    rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← hT, he] at this
    rw [show (Fintype.card X : ℝ) * (T / K) = T from by rw [← hK]; field_simp] at this; linarith
  set b := fun m => ∑ a ∈ N m, δ a with hb
  set q := made N t δ δ with hq
  have bl : len b ≤ lam * len δ := len_le (mul_nonneg F.pos (len_nonneg _)) (by rw [mul_pow, len_sq]; exact F.spread δ z)
  have form : ∀ m, made N t c c m = h * e ^ 2 + 2 * e * b m + q m := fun m => by
    rw [hq, hb]; unfold made
    calc _ = ∑ a ∈ N m, (e ^ 2 + e * δ a + e * δ (t m a) + δ a * δ (t m a)) := Finset.sum_congr rfl fun a _ => by rw [cd, cd (t m a)]; ring
      _ = _ := by rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, swap F m δ, Finset.sum_const, F.size, nsmul_eq_mul]; ring
  have sb : ∑ m, b m = 0 := by
    have := total F (fun _ => (1:ℝ)) δ
    have r : ∑ m, made N t (fun _ => (1:ℝ)) δ m = ∑ m, b m := Finset.sum_congr rfl fun m _ => by unfold made; simp only [one_mul]; exact swap F m δ
    have l : ∑ m, made N t (fun _ => (1:ℝ)) δ m = ∑ m, made N t δ (fun _ => (1:ℝ)) m := Finset.sum_congr rfl fun m _ => made_comm F _ _ m
    rw [← r, l, total F]
    calc _ = ∑ a, δ a * (h:ℝ) := Finset.sum_congr rfl fun a _ => by rw [Finset.sum_const, F.size, nsmul_eq_mul, mul_one]
      _ = 0 := by rw [← Finset.sum_mul, z, zero_mul]
  have sq0 : |∑ m, q m| ≤ lam * len δ ^ 2 := by
    rw [hq, total F]
    have cs : (∑ m, δ m * b m) ^ 2 ≤ (len δ * len b) ^ 2 := by rw [mul_pow, len_sq, len_sq]; exact Finset.sum_mul_sq_le_sq_mul_sq univ δ b
    have ca : |∑ m, δ m * b m| ≤ len δ * len b := by
      have := abs_le_abs_of_sq_le_sq cs; rwa [abs_of_nonneg (mul_nonneg (len_nonneg δ) (len_nonneg b))] at this
    exact ca.trans (by nlinarith [len_nonneg δ, len_nonneg b])
  have tot : ∑ m, made N t c c m = h / K * T ^ 2 + ∑ m, q m := by
    rw [Finset.sum_congr rfl fun m _ => form m, Finset.sum_add_distrib, Finset.sum_add_distrib, show ∑ m, 2 * e * b m = 2 * e * ∑ m, b m from (Finset.mul_sum _ _ _).symm, sb, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, he, ← hK]; field_simp; ring
  refine ⟨by rw [tot, add_sub_cancel_left]; exact sq0, ?_⟩
  have qm : ∀ m, |q m| ≤ len δ ^ 2 := fun m => by
    rw [hq, len_sq]; unfold made
    calc _ ≤ ∑ a ∈ N m, |δ a * δ (t m a)| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ a ∈ N m, (δ a ^ 2 + δ (t m a) ^ 2) / 2 := Finset.sum_le_sum fun a _ => by rw [abs_mul]; nlinarith [sq_abs (δ a), sq_abs (δ (t m a)), sq_nonneg (|δ a| - |δ (t m a)|)]
      _ = ∑ a ∈ N m, δ a ^ 2 := by rw [← Finset.sum_div, Finset.sum_add_distrib, swap F m fun a => δ a ^ 2]; ring
      _ ≤ _ := Finset.sum_le_univ_sum_of_nonneg fun _ => sq_nonneg _
  have split : off (made N t c c) = fun m => (2 * e * b m + q m) + (-(∑ x, q x) / K) := by
    funext m; unfold off; rw [tot, form, he]; rw [← hK]; field_simp; ring
  have l1 : len (fun m => 2 * e * b m) ≤ 2 * lam / K * |T| * len δ := by
    rw [len_mul, abs_mul, he, abs_div, abs_of_pos kp, abs_of_pos (two_pos : (0:ℝ) < 2)]
    calc _ ≤ 2 * (|T| / K) * (lam * len δ) := mul_le_mul_of_nonneg_left bl (by positivity)
      _ = _ := by ring
  have l2 : len q ≤ Real.sqrt K * len δ ^ 2 := len_all (sq_nonneg _) qm
  have l3 : len (fun _ : X => -(∑ x, q x) / K) ≤ lam / Real.sqrt K * len δ ^ 2 := by
    have := len_all (X := X) (v := fun _ => -(∑ x, q x) / K) (c := lam * len δ ^ 2 / K) (div_nonneg (mul_nonneg F.pos (sq_nonneg _)) kp.le) fun _ => by
      rw [abs_div, abs_neg, abs_of_pos kp]; exact div_le_div_of_nonneg_right sq0 kp.le
    refine this.trans (le_of_eq ?_)
    have sk : Real.sqrt K * Real.sqrt K = K := Real.mul_self_sqrt kp.le
    have skp : 0 < Real.sqrt K := Real.sqrt_pos.2 kp
    rw [← hK, div_mul_eq_mul_div, mul_div_assoc', div_eq_div_iff kp.ne' skp.ne']
    calc _ = (Real.sqrt K * Real.sqrt K) * (lam * len δ ^ 2) := by ring
      _ = _ := by rw [sk]; ring
  rw [split]
  calc _ ≤ len (fun m => 2 * e * b m + q m) + len (fun _ : X => -(∑ x, q x) / K) := len_add _ _
    _ ≤ (len (fun m => 2 * e * b m) + len q) + _ := add_le_add_right (len_add _ _) _
    _ ≤ _ := by rw [add_mul]; linarith

/-! ## 2. The common frame of an order rule -/
def upto (lev : ℕ → X → ℝ) (n : ℕ) (m : X) : ℝ := ∑ i ∈ range n, lev i m
variable {lev : ℕ → X → ℝ}
theorem upto_nonneg (L : ∀ n x, 0 ≤ lev n x) (n : ℕ) (x : X) : 0 ≤ upto lev n x := Finset.sum_nonneg fun i _ => L i x
theorem upto_mono (L : ∀ n x, 0 ≤ lev n x) {a b : ℕ} (h : a ≤ b) (x : X) : upto lev a x ≤ upto lev b x :=
  Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono h) fun i _ _ => L i x
/-- how many things before level n; the largest level up to n; its part of the whole; how far the shares are from even -/
def all (lev : ℕ → X → ℝ) (n : ℕ) : ℝ := ∑ x, upto lev n x
def size (lev : ℕ → X → ℝ) (n : ℕ) : ℝ := ∑ x, lev n x
noncomputable def big (lev : ℕ → X → ℝ) : ℕ → ℝ | 0 => size lev 0 | n + 1 => max (big lev n) (size lev (n + 1))
noncomputable def part (lev : ℕ → X → ℝ) (n : ℕ) : ℝ := big lev n / all lev n
noncomputable def far (c : X → ℝ) : ℝ := len (off c) / ∑ x, c x
theorem size_le_big {i n : ℕ} (h : i ≤ n) : size lev i ≤ big lev n := by
  induction n with
  | zero => obtain rfl : i = 0 := by omega
            exact le_rfl
  | succ n ih =>
    rcases Nat.lt_or_ge n i with l | l
    · obtain rfl : i = n + 1 := by omega
      exact le_max_right _ _
    · exact (ih l).trans (le_max_left _ _)
theorem big_le {n : ℕ} {c : ℝ} (h : ∀ i ≤ n, size lev i ≤ c) : big lev n ≤ c := by
  induction n with
  | zero => exact h 0 le_rfl
  | succ n ih => exact max_le (ih fun i hi => h i (by omega)) (h _ le_rfl)
theorem size_nonneg (L : ∀ n x, 0 ≤ lev n x) (n : ℕ) : 0 ≤ size lev n := Finset.sum_nonneg fun x _ => L n x
/-- **An order rule.** Things come in levels; before level G n all acts are done whose makers both stand below level n, and no others. From i0 on the start is small -/
structure Rule (N : X → Finset X) (t : X → X → X) (G : ℕ → ℕ) (i0 : ℕ) (start : X → ℝ) (lev : ℕ → X → ℝ) : Prop where
  low : ∀ n x, 0 ≤ lev n x
  st : ∀ x, 0 ≤ start x
  one : 1 ≤ size lev 0
  far_on : ∀ n, 1 ≤ n → n < G n
  before : ∀ n m, upto lev (G n) m = start m + made N t (upto lev n) (upto lev n) m
  shrink : ∀ i n, i0 ≤ i → n < G (i + 1) → big lev n ≤ 2 * big lev i ^ 2
  small : ∀ i, i0 ≤ i → ∑ x, start x ≤ big lev i * all lev i
  pos : 1 ≤ i0
variable {G : ℕ → ℕ} {i0 : ℕ} {start : X → ℝ}
theorem one_le_all (R : Rule N t G i0 start lev) {n : ℕ} (p : 1 ≤ n) : 1 ≤ all lev n := by
  refine R.one.trans (Finset.sum_le_sum fun x _ => ?_)
  have := upto_mono R.low p x; simpa [upto] using this
theorem off_add (u v : X → ℝ) : off (fun x => u x + v x) = fun m => off u m + off v m := by funext m; unfold off; rw [Finset.sum_add_distrib]; ring


/-! ## 3. At every later moment -/
/-- what the numbers have to meet: e how near is near enough, g and s what one pass does, k the weight of the levels, b how small they must be, r the gain -/
structure Enough (K h lam e g s k b r : ℝ) : Prop where
  s0 : 0 < s
  sh : s ≤ h / K - lam * e ^ 2
  gg : 2 * lam / K + (Real.sqrt K + lam / Real.sqrt K) * e ≤ g
  k0 : 0 < k
  b1 : b ≤ 1
  eb : e ≤ k * b
  r1 : g / s ≤ r
  r2 : 4 / s + 2 * k * b / s ≤ r * k
  r0 : 0 ≤ r
  lt : r < 1
variable {e g s k b r : ℝ}
noncomputable def gap (k : ℝ) (lev : ℕ → X → ℝ) (n : ℕ) : ℝ := far (upto lev n) + k * part lev n
theorem far_nonneg {c : X → ℝ} (hc : ∀ x, 0 ≤ c x) : 0 ≤ far c := div_nonneg (len_nonneg _) (Finset.sum_nonneg fun x _ => hc x)
theorem part_nonneg (L : ∀ n x, 0 ≤ lev n x) (n : ℕ) : 0 ≤ part lev n := div_nonneg ((size_nonneg L n).trans (size_le_big le_rfl)) (Finset.sum_nonneg fun x _ => upto_nonneg L n x)
set_option maxHeartbeats 1600000 in
theorem a_pass (F : Frame N t h lam) (ne : 0 < Fintype.card X) (R : Rule N t G i0 start lev) (E : Enough (Fintype.card X) h lam e g s k b r) (i : ℕ) (pi : i0 ≤ i) (near : gap k lev i ≤ e) :
    (∀ c : X → ℝ, (∀ x, upto lev (G i) x ≤ c x) → (∀ x, c x ≤ upto lev (G (i + 1)) x) → far c ≤ r * gap k lev i) ∧ ∀ n, G i ≤ n → n < G (i + 1) → gap k lev n ≤ r * gap k lev i := by
  have L := R.low
  have p : 1 ≤ i := R.pos.trans pi
  have T1 := one_le_all R p
  set T := all lev i with hT
  have Tp : 0 < T := by linarith
  set d := far (upto lev i) with hd
  set q := part lev i with hq
  have d0 : 0 ≤ d := far_nonneg (upto_nonneg L i)
  have q0 : 0 ≤ q := part_nonneg L i
  have ge : gap k lev i = d + k * q := rfl
  rw [ge] at near ⊢
  have kq := mul_nonneg E.k0.le q0
  have de : d ≤ e := by linarith
  have qb : q ≤ b := le_of_mul_le_mul_left (by linarith [E.eb]) E.k0
  have ld : len (off (upto lev i)) = d * T := by rw [hd]; unfold far; rw [show ∑ x, upto lev i x = T from rfl]; field_simp
  have bT : big lev i = q * T := by rw [hq]; unfold part; rw [← hT]; field_simp
  have cn : ∑ x, upto lev i x = T := rfl
  obtain ⟨w1, w2⟩ := one_pass F ne (upto lev i)
  rw [cn, ld] at w1 w2
  have kp : (0:ℝ) < Fintype.card X := by exact_mod_cast ne
  set M := ∑ m, made N t (upto lev i) (upto lev i) m with hM
  have Ms : s * T ^ 2 ≤ M := by
    have a := (abs_le.1 w1).1
    have dd : d ^ 2 ≤ e ^ 2 := pow_le_pow_left₀ d0 de 2
    have l2 : lam * (d * T) ^ 2 ≤ lam * e ^ 2 * T ^ 2 := by rw [mul_pow, ← mul_assoc]; exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left dd F.pos) (sq_nonneg _)
    nlinarith [mul_le_mul_of_nonneg_right E.sh (sq_nonneg T)]
  have Mf : len (off (made N t (upto lev i) (upto lev i))) ≤ g * d * T ^ 2 := by
    refine w2.trans ?_
    rw [abs_of_pos Tp]
    have z : 0 ≤ Real.sqrt (Fintype.card X) + lam / Real.sqrt (Fintype.card X) := add_nonneg (Real.sqrt_nonneg _) (div_nonneg F.pos (Real.sqrt_nonneg _))
    calc _ = (2 * lam / Fintype.card X + (Real.sqrt (Fintype.card X) + lam / Real.sqrt (Fintype.card X)) * d) * (d * T ^ 2) := by ring
      _ ≤ g * (d * T ^ 2) := mul_le_mul_of_nonneg_right ((add_le_add_left (mul_le_mul_of_nonneg_left de z) _).trans E.gg) (by positivity)
      _ = _ := by ring
  have sT : 0 < s * T ^ 2 := mul_pos E.s0 (by positivity)
  have st0 : ∑ x, start x ≤ q * T ^ 2 := by have := R.small i pi; rw [bT, ← hT] at this; linarith
  have final : (g * d * T ^ 2 + 4 * q * T ^ 2) / (s * T ^ 2) ≤ r * (d + k * q) - k * (2 / s * (b * q)) := by
    have sn : s ≠ 0 := E.s0.ne'
    have Tn : T ≠ 0 := Tp.ne'
    rw [show (g * d * T ^ 2 + 4 * q * T ^ 2) / (s * T ^ 2) = g / s * d + 4 / s * q by rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, ← add_mul, mul_div_mul_right _ _ (pow_ne_zero 2 Tn)]]
    have a1 := mul_le_mul_of_nonneg_right E.r1 d0
    have a2 := mul_le_mul_of_nonneg_right E.r2 q0
    have : (4 / s + 2 * k * b / s) * q = 4 / s * q + k * (2 / s * (b * q)) := by ring
    nlinarith
  have any : ∀ c : X → ℝ, (∀ x, upto lev (G i) x ≤ c x) → (∀ x, c x ≤ upto lev (G (i + 1)) x) → far c ≤ r * (d + k * q) - k * (2 / s * (b * q)) := by
    intro c lo hi
    refine le_trans ?_ final
    have wn : ∀ x, 0 ≤ c x - made N t (upto lev i) (upto lev i) x := fun x => by have := lo x; rw [R.before] at this; linarith [R.st x]
    have cs : c = fun x => made N t (upto lev i) (upto lev i) x + (c x - made N t (upto lev i) (upto lev i) x) := by funext x; ring
    have ws : ∑ x, (c x - made N t (upto lev i) (upto lev i) x) ≤ 4 * q * T ^ 2 := by
      have up : ∀ x, c x - made N t (upto lev i) (upto lev i) x ≤ start x + (2 * made N t (lev i) (upto lev i) x + made N t (lev i) (lev i) x) := fun x => by
        have a := hi x; rw [R.before] at a
        have u : upto lev (i + 1) = fun x => upto lev i x + lev i x := by funext x; exact Finset.sum_range_succ _ _
        rw [u, made_add, made_comm F (fun x => upto lev i x + lev i x) (upto lev i), made_comm F (fun x => upto lev i x + lev i x) (lev i), made_add, made_add, made_comm F (upto lev i) (lev i)] at a; linarith
      refine (Finset.sum_le_sum fun x _ => up x).trans ?_
      rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum]
      have t1 := total_le F (L i) (upto_nonneg L i); have t2 := total_le F (L i) (L i)
      have si := size_le_big (lev := lev) (le_refl i); rw [bT] at si
      have sn := size_nonneg L i
      rw [cn] at t1; rw [show ∑ x, lev i x = size lev i from rfl] at t1 t2
      have x1 : size lev i * T ≤ q * T ^ 2 := by nlinarith
      have x2 : size lev i * size lev i ≤ q * T ^ 2 := by
        have : size lev i ≤ T := si.trans (by nlinarith [E.b1])
        nlinarith
      linarith
    have cT : s * T ^ 2 ≤ ∑ x, c x := by rw [cs, Finset.sum_add_distrib]; have := Finset.sum_nonneg fun x (_ : x ∈ univ) => wn x; linarith
    have num : len (off c) ≤ g * d * T ^ 2 + 4 * q * T ^ 2 := by
      rw [cs, off_add]; exact (len_add _ _).trans (add_le_add Mf ((len_off wn).trans ws))
    unfold far
    have g0 : 0 ≤ g * d * T ^ 2 + 4 * q * T ^ 2 := (len_nonneg _).trans num
    exact (div_le_div_of_nonneg_right num (sT.le.trans cT)).trans (div_le_div_of_nonneg_left g0 sT cT)
  have kk : 0 ≤ k * (2 / s * (b * q)) := by have := E.s0; have := E.k0; have := q0.trans qb; positivity
  refine ⟨fun c lo hi => (any c lo hi).trans (by linarith), fun n lo hi => ?_⟩
  have f1 := any (upto lev n) (fun x => upto_mono L lo x) (fun x => upto_mono L hi.le x)
  have An : s * T ^ 2 ≤ all lev n := by
    have a1 : all lev (G i) ≤ all lev n := Finset.sum_le_sum fun x _ => upto_mono L lo x
    have a2 : all lev (G i) = ∑ x, start x + M := by unfold all; rw [hM, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun x _ => R.before i x
    linarith [Finset.sum_nonneg fun x (_ : x ∈ univ) => R.st x]
  have pn : part lev n ≤ 2 / s * (b * q) := by
    unfold part
    have bb := R.shrink i n pi hi; rw [bT] at bb
    calc _ ≤ 2 * (q * T) ^ 2 / all lev n := div_le_div_of_nonneg_right bb (sT.le.trans An)
      _ ≤ 2 * (q * T) ^ 2 / (s * T ^ 2) := div_le_div_of_nonneg_left (by positivity) sT An
      _ = 2 / s * (q * q) := by have := E.s0; field_simp; ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right qb q0) (by have := E.s0; positivity)
  show far (upto lev n) + k * part lev n ≤ _
  have := mul_le_mul_of_nonneg_left pn E.k0.le
  linarith
theorem between (R : Rule N t G i0 start lev) (n0 n : ℕ) (p : 1 ≤ n0) (h : G n0 ≤ n) : ∃ i, n0 ≤ i ∧ G i ≤ n ∧ n < G (i + 1) := by
  have a := R.far_on n0 p
  refine ⟨Nat.findGreatest (fun i => G i ≤ n) n, Nat.le_findGreatest (by omega) h, Nat.findGreatest_spec (P := fun i => G i ≤ n) (show n0 ≤ n by omega) h, ?_⟩
  by_contra no; push_neg at no
  have b := R.far_on (Nat.findGreatest (fun i => G i ≤ n) n + 1) (by omega)
  have := Nat.le_findGreatest (P := fun i => G i ≤ n) (show Nat.findGreatest (fun i => G i ≤ n) n + 1 ≤ n by omega) no; omega
/-- **Even along the way.** If from level n0 to level G n0 (one whole pass) the gap is at most e, then at every later moment, whatever the order inside the levels, each share is as near to even as one likes -/
theorem even_on_the_way (F : Frame N t h lam) (ne : 0 < Fintype.card X) (R : Rule N t G i0 start lev) (E : Enough (Fintype.card X) h lam e g s k b r) (n0 : ℕ) (pn : i0 ≤ n0) (window : ∀ n, n0 ≤ n → n < G n0 → gap k lev n ≤ e) (η : ℝ) (pos : 0 < η) :
    ∃ n1, ∀ n, n1 ≤ n → ∀ c : X → ℝ, (∀ x, upto lev n x ≤ c x) → (∀ x, c x ≤ upto lev (n + 1) x) → ∀ m, |c m / ∑ x, c x - 1 / Fintype.card X| ≤ η := by
  have L := R.low
  have p : 1 ≤ n0 := R.pos.trans pn
  have e0 : 0 ≤ e := le_trans (add_nonneg (far_nonneg (upto_nonneg L n0)) (mul_nonneg E.k0.le (part_nonneg L n0))) (window n0 le_rfl (R.far_on n0 p))
  have stay : ∀ n, n0 ≤ n → gap k lev n ≤ e := by
    intro n; induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro hn; rcases Nat.lt_or_ge n (G n0) with l | l
      · exact window n hn l
      · obtain ⟨i, h1, h2, h3⟩ := between R n0 n p l
        have hi := ih i (by have := R.far_on i (by omega); omega) h1
        exact ((a_pass F ne R E i (by omega) hi).2 n h2 h3).trans (by nlinarith [E.r0, E.lt, mul_le_mul_of_nonneg_left hi E.r0])
  have fall : ∀ j : ℕ, ∃ n1, n0 ≤ n1 ∧ ∀ n, n1 ≤ n → gap k lev n ≤ r ^ j * e := by
    intro j; induction j with
    | zero => exact ⟨n0, le_rfl, fun n hn => by rw [pow_zero, one_mul]; exact stay n hn⟩
    | succ j ih =>
      obtain ⟨n1, h0, h1⟩ := ih
      refine ⟨G n1, by have := R.far_on n1 (by omega); omega, fun n hn => ?_⟩
      obtain ⟨i, a1, a2, a3⟩ := between R n1 n (by omega) hn
      refine ((a_pass F ne R E i (by omega) (stay i (by omega))).2 n a2 a3).trans ?_
      rw [pow_succ, mul_comm (r ^ j) r, mul_assoc]; exact mul_le_mul_of_nonneg_left (h1 i a1) E.r0
  obtain ⟨j, hj⟩ : ∃ j : ℕ, r ^ j * e < η := by
    have := (tendsto_pow_atTop_nhds_zero_of_lt_one E.r0 E.lt).mul_const e; rw [zero_mul] at this
    exact (this.eventually (gt_mem_nhds pos)).exists
  obtain ⟨n1, h0, h1⟩ := fall j
  refine ⟨G n1, fun n hn c lo hi m => ?_⟩
  obtain ⟨i, a1, a2, a3⟩ := between R n1 n (by omega) hn
  have fc := (a_pass F ne R E i (by omega) (stay i (by omega))).1 c (fun x => (upto_mono L a2 x).trans (lo x)) (fun x => (hi x).trans (upto_mono L a3 x))
  have gi := h1 i a1
  have g0 : 0 ≤ gap k lev i := add_nonneg (far_nonneg (upto_nonneg L i)) (mul_nonneg E.k0.le (part_nonneg L i))
  have cp : 1 ≤ ∑ x, c x := (one_le_all R (show 1 ≤ n by have := R.far_on n1 (by omega); omega)).trans (Finset.sum_le_sum fun x _ => lo x)
  have sp : |c m / ∑ x, c x - 1 / Fintype.card X| = |off c m| / ∑ x, c x := by
    rw [← abs_of_pos (show 0 < ∑ x, c x by linarith), ← abs_div, abs_of_pos (show 0 < ∑ x, c x by linarith)]
    congr 1; unfold off
    have kp : (Fintype.card X : ℝ) ≠ 0 := by exact_mod_cast ne.ne'
    have : ∑ x, c x ≠ 0 := by linarith
    rw [sub_div, div_right_comm, div_self this]
  rw [sp]
  have : |off c m| / ∑ x, c x ≤ far c := div_le_div_of_nonneg_right (one_le_len _ m) (by linarith)
  nlinarith [E.lt, E.r0, mul_le_mul_of_nonneg_right E.lt.le g0]

/-! ## 4. First rule: by the shape of the past, without names -/
/-- the first level whose younger maker is of level n -/
def Gs : ℕ → ℕ | 0 => 1 | n + 1 => Gs n + (n + 1)
theorem Gs_is (n : ℕ) : 2 * Gs n = 2 + n * (n + 1) := by induction n with | zero => rfl | succ n ih => show 2 * (Gs n + (n + 1)) = _; rw [mul_add, ih]; ring
theorem lt_Gs (n : ℕ) : n < Gs n := by induction n with | zero => exact one_pos | succ n ih => show n + 1 < Gs n + (n + 1); omega
theorem Gs_mono : StrictMono Gs := strictMono_nat_of_lt_succ fun n => by show Gs n < Gs n + (n + 1); omega
theorem place (n : ℕ) (pos : 1 ≤ n) : ∃ i j, j ≤ i ∧ n = Gs i + j := by
  induction n with
  | zero => omega
  | succ n ih =>
    rcases Nat.eq_zero_or_pos n with z | p
    · subst z; exact ⟨0, 0, le_rfl, rfl⟩
    · obtain ⟨i, j, hj, e⟩ := ih p
      rcases Nat.lt_or_ge j i with l | l
      · exact ⟨i, j + 1, l, by omega⟩
      · exact ⟨i + 1, 0, Nat.zero_le _, by show n + 1 = Gs i + (i + 1) + 0; omega⟩
/-- **The order rule.** Level 0 is the start. The acts of level i on level j, both ways, are the level Gs i + j -/
structure Levels (N : X → Finset X) (t : X → X → X) (lev : ℕ → X → ℝ) : Prop where
  start : ∀ x, 0 ≤ lev 0 x
  one : 1 ≤ ∑ x, lev 0 x
  old : ∀ i j, j < i → ∀ m, lev (Gs i + j) m = 2 * made N t (lev i) (lev j) m
  own : ∀ i m, lev (Gs i + i) m = made N t (lev i) (lev i) m
theorem lev_nonneg (L : Levels N t lev) : ∀ n x, 0 ≤ lev n x := by
  intro n; induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro x; rcases Nat.eq_zero_or_pos n with z | p
    · subst z; exact L.start x
    · obtain ⟨i, j, hj, e⟩ := place n p
      have hi := lt_Gs i
      rcases Nat.lt_or_ge j i with l | l
      · rw [e, L.old i j l]; exact mul_nonneg two_pos.le (made_nonneg (ih i (by omega)) (ih j (by omega)) x)
      · obtain rfl : j = i := le_antisymm hj l
        rw [e, L.own]; exact made_nonneg (ih j (by omega)) (ih j (by omega)) x
theorem made_upto (f : X → ℝ) (n : ℕ) (m : X) : made N t f (upto lev n) m = ∑ j ∈ range n, made N t f (lev j) m := by
  unfold made upto; rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun a _ => Finset.mul_sum _ _ _
/-- **From prefix to prefix.** What is there before the younger makers of level n come to act is the start, and what all things of the levels below n make -/
theorem all_before (F : Frame N t h lam) (L : Levels N t lev) (n : ℕ) (m : X) : upto lev (Gs n) m = lev 0 m + made N t (upto lev n) (upto lev n) m := by
  induction n with
  | zero => simp [upto, Gs, made]
  | succ n ih =>
    have e : upto lev (Gs (n + 1)) m = upto lev (Gs n) m + (2 * made N t (lev n) (upto lev n) m + made N t (lev n) (lev n) m) := by
      show ∑ i ∈ range (Gs n + (n + 1)), lev i m = _
      rw [Finset.sum_range_add, Finset.sum_range_succ, L.own, made_upto, Finset.mul_sum]
      congr 2; exact Finset.sum_congr rfl fun j hj => L.old n j (Finset.mem_range.1 hj) m
    have u : upto lev (n + 1) = fun x => upto lev n x + lev n x := by funext x; exact Finset.sum_range_succ _ _
    rw [e, ih, u, made_add, made_comm F (fun x => upto lev n x + lev n x) (upto lev n), made_comm F (fun x => upto lev n x + lev n x) (lev n), made_add, made_add, made_comm F (upto lev n) (lev n)]; ring
/-- **The largest level at most squares, times two** -/
theorem levels_shrink (F : Frame N t h lam) (L : Levels N t lev) (i n : ℕ) (hn : n < Gs (i + 1)) : big lev n ≤ 2 * big lev i ^ 2 := by
  have b1 : 1 ≤ big lev i := L.one.trans (size_le_big (Nat.zero_le i))
  refine big_le fun k hk => ?_
  rcases Nat.eq_zero_or_pos k with z | p
  · subst z; have := size_le_big (lev := lev) (Nat.zero_le i); nlinarith
  · obtain ⟨a, b, hb, e⟩ := place k p
    have ai : a ≤ i := by
      by_contra no; have := Gs_mono.monotone (show i + 1 ≤ a by omega); omega
    have sa := size_le_big (lev := lev) ai
    have sb := size_le_big (lev := lev) (hb.trans ai)
    have na := size_nonneg (lev_nonneg L) a; have nb := size_nonneg (lev_nonneg L) b
    have pr : size lev a * size lev b ≤ big lev i ^ 2 := by rw [sq]; exact mul_le_mul sa sb nb (na.trans sa)
    have tl := total_le F (lev_nonneg L a) (lev_nonneg L b)
    rcases Nat.lt_or_ge b a with l | l
    · have : size lev k = 2 * ∑ m, made N t (lev a) (lev b) m := by unfold size; rw [e, Finset.mul_sum]; exact Finset.sum_congr rfl fun m _ => L.old a b l m
      rw [this]; unfold size at pr; linarith
    · obtain rfl : b = a := le_antisymm hb l
      have : size lev k = ∑ m, made N t (lev b) (lev b) m := by unfold size; rw [e]; exact Finset.sum_congr rfl fun m _ => L.own b m
      rw [this]; unfold size at pr; nlinarith [sq_nonneg (big lev i)]
/-- **The first rule is an order rule** -/
theorem levels_rule (F : Frame N t h lam) (L : Levels N t lev) : Rule N t Gs 1 (lev 0) lev where
  low := lev_nonneg L
  st := L.start
  one := L.one
  far_on := fun n _ => lt_Gs n
  before := all_before F L
  shrink := fun i n _ => levels_shrink F L i n
  small := fun i p => by
    have a : size lev 0 ≤ big lev i := size_le_big (Nat.zero_le i)
    have b : 1 ≤ all lev i := L.one.trans (Finset.sum_le_sum fun x _ => by have := upto_mono (lev_nonneg L) p x; simpa [upto] using this)
    have c : 1 ≤ size lev 0 := L.one
    have : ∑ x, lev 0 x = size lev 0 := rfl
    rw [this]; nlinarith
  pos := le_rfl

/-! ## 5. Second rule: one line. The start things stand in an order, and after that first come, first served -/
def Gl (q : ℕ) : ℕ → ℕ | 0 => q | n + 1 => Gl q n + 2 * n
/-- **One line.** Places 0 to q - 1 hold the start. Then the thing at place i meets each thing that stands before it, in order, both ways. Where the two are silent the place stays empty -/
structure Line (N : X → Finset X) (t : X → X → X) (q : ℕ) (lev : ℕ → X → ℝ) : Prop where
  two : 2 ≤ q
  low : ∀ n x, 0 ≤ lev n x
  first : size lev 0 = 1
  single : ∀ n, size lev n ≤ 1
  alone : ∀ i m, made N t (lev i) (lev i) m = 0
  meet : ∀ i j, j < i → ∀ m, lev (Gl q i + 2 * j) m = made N t (lev i) (lev j) m ∧ lev (Gl q i + 2 * j + 1) m = made N t (lev i) (lev j) m
theorem line_before (F : Frame N t h lam) {q : ℕ} (L : Line N t q lev) (n : ℕ) (m : X) : upto lev (Gl q n) m = upto lev q m + made N t (upto lev n) (upto lev n) m := by
  induction n with
  | zero => simp [Gl, made, upto]
  | succ n ih =>
    have pairs : ∀ k, k ≤ n → ∑ j ∈ range (2 * k), lev (Gl q n + j) m = 2 * ∑ j ∈ range k, made N t (lev n) (lev j) m := by
      intro k; induction k with
      | zero => intro _; simp
      | succ k ik =>
        intro hk; rw [show 2 * (k + 1) = 2 * k + 1 + 1 by ring, Finset.sum_range_succ, Finset.sum_range_succ, ik (by omega), Finset.sum_range_succ, (L.meet n k (by omega) m).1, ← add_assoc (Gl q n), (L.meet n k (by omega) m).2]; ring
    have e : upto lev (Gl q (n + 1)) m = upto lev (Gl q n) m + 2 * made N t (lev n) (upto lev n) m := by
      show ∑ i ∈ range (Gl q n + 2 * n), lev i m = _
      rw [Finset.sum_range_add, pairs n le_rfl, made_upto]; rfl
    have u : upto lev (n + 1) = fun x => upto lev n x + lev n x := by funext x; exact Finset.sum_range_succ _ _
    rw [e, ih, u, made_add, made_comm F (fun x => upto lev n x + lev n x) (upto lev n), made_comm F (fun x => upto lev n x + lev n x) (lev n), made_add, made_add, made_comm F (upto lev n) (lev n), L.alone]; ring
theorem Gl_far (q : ℕ) (two : 2 ≤ q) : ∀ n, 1 ≤ n → n < Gl q n := by
  intro n hn; induction n with
  | zero => omega
  | succ n ih => rcases Nat.eq_zero_or_pos n with z | p
                 · subst z; show 1 < q + 2 * 0; omega
                 · have := ih p; show n + 1 < Gl q n + 2 * n; omega
/-- **The second rule is an order rule.** Every level is one thing or none -/
theorem line_rule (F : Frame N t h lam) {q : ℕ} (L : Line N t q lev) : Rule N t (Gl q) q (upto lev q) lev := by
  have b1 : ∀ n, big lev n = 1 := fun n => le_antisymm (big_le fun i _ => L.single i) (L.first ▸ size_le_big (Nat.zero_le n))
  refine ⟨L.low, upto_nonneg L.low q, L.first.ge, Gl_far q L.two, line_before F L, fun i n _ _ => by rw [b1, b1]; norm_num, fun i hi => ?_, by have := L.two; omega⟩
  rw [b1, one_mul]; exact Finset.sum_le_sum fun x _ => upto_mono L.low hi x

/-! ## 5b. The same line, with any order inside a turn (added with step 310) -/
def Gt (q : ℕ) (w : ℕ → ℕ) : ℕ → ℕ | 0 => q | n + 1 => Gt q w n + w n
/-- **Turns.** Places 0 to q - 1 hold the start. Turn i fills the next w i places with all that thing i makes with the things before it, in any order -/
structure Turns (N : X → Finset X) (t : X → X → X) (q : ℕ) (w : ℕ → ℕ) (lev : ℕ → X → ℝ) : Prop where
  low : ∀ n x, 0 ≤ lev n x
  first : size lev 0 = 1
  single : ∀ n, size lev n ≤ 1
  alone : ∀ i m, made N t (lev i) (lev i) m = 0
  far_on : ∀ n, 1 ≤ n → n < Gt q w n
  turn : ∀ i m, ∑ j ∈ range (w i), lev (Gt q w i + j) m = 2 * made N t (lev i) (upto lev i) m
theorem turns_before (F : Frame N t h lam) {q : ℕ} {w : ℕ → ℕ} (L : Turns N t q w lev) (n : ℕ) (m : X) : upto lev (Gt q w n) m = upto lev q m + made N t (upto lev n) (upto lev n) m := by
  induction n with
  | zero => simp [Gt, made, upto]
  | succ n ih =>
    have e : upto lev (Gt q w (n + 1)) m = upto lev (Gt q w n) m + 2 * made N t (lev n) (upto lev n) m := by
      show ∑ i ∈ range (Gt q w n + w n), lev i m = _
      rw [Finset.sum_range_add, L.turn]; rfl
    have u : upto lev (n + 1) = fun x => upto lev n x + lev n x := by funext x; exact Finset.sum_range_succ _ _
    rw [e, ih, u, made_add, made_comm F (fun x => upto lev n x + lev n x) (upto lev n), made_comm F (fun x => upto lev n x + lev n x) (lev n), made_add, made_add, made_comm F (upto lev n) (lev n), L.alone]; ring
/-- **Any order inside a turn is an order rule** -/
theorem turns_rule (F : Frame N t h lam) {q : ℕ} (two : 1 ≤ q) {w : ℕ → ℕ} (L : Turns N t q w lev) : Rule N t (Gt q w) q (upto lev q) lev := by
  have b1 : ∀ n, big lev n = 1 := fun n => le_antisymm (big_le fun i _ => L.single i) (L.first ▸ size_le_big (Nat.zero_le n))
  refine ⟨L.low, upto_nonneg L.low q, L.first.ge, L.far_on, turns_before F L, fun i n _ _ => by rw [b1, b1]; norm_num, fun i hi => ?_, two⟩
  rw [b1, one_mul]; exact Finset.sum_le_sum fun x _ => upto_mono L.low hi x

/-! ## 5c. Groups that take their turn together (added with step 314) -/
/-- **Groups.** A level is a group of at most g things. Turn i fills the next w i levels with all that the things of group i make with all before them and with one another, in any order -/
structure Groups (N : X → Finset X) (t : X → X → X) (q i0 : ℕ) (g : ℝ) (w : ℕ → ℕ) (lev : ℕ → X → ℝ) : Prop where
  low : ∀ n x, 0 ≤ lev n x
  one : 1 ≤ size lev 0
  most : ∀ n, size lev n ≤ g
  grown : g ≤ 2 * big lev i0 ^ 2
  late : q ≤ i0
  pos : 1 ≤ i0
  far_on : ∀ n, 1 ≤ n → n < Gt q w n
  turn : ∀ i m, ∑ j ∈ range (w i), lev (Gt q w i + j) m = 2 * made N t (lev i) (upto lev i) m + made N t (lev i) (lev i) m
theorem groups_before (F : Frame N t h lam) {q i0 : ℕ} {g : ℝ} {w : ℕ → ℕ} (L : Groups N t q i0 g w lev) (n : ℕ) (m : X) : upto lev (Gt q w n) m = upto lev q m + made N t (upto lev n) (upto lev n) m := by
  induction n with
  | zero => simp [Gt, made, upto]
  | succ n ih =>
    have e : upto lev (Gt q w (n + 1)) m = upto lev (Gt q w n) m + (2 * made N t (lev n) (upto lev n) m + made N t (lev n) (lev n) m) := by
      show ∑ i ∈ range (Gt q w n + w n), lev i m = _
      rw [Finset.sum_range_add, L.turn]; rfl
    have u : upto lev (n + 1) = fun x => upto lev n x + lev n x := by funext x; exact Finset.sum_range_succ _ _
    rw [e, ih, u, made_add, made_comm F (fun x => upto lev n x + lev n x) (upto lev n), made_comm F (fun x => upto lev n x + lev n x) (lev n), made_add, made_add, made_comm F (upto lev n) (lev n)]; ring
/-- **Groups of bounded size are an order rule** -/
theorem groups_rule (F : Frame N t h lam) {q i0 : ℕ} {g : ℝ} {w : ℕ → ℕ} (L : Groups N t q i0 g w lev) : Rule N t (Gt q w) i0 (upto lev q) lev := by
  have up : ∀ i, 1 ≤ big lev i := fun i => L.one.trans (size_le_big (Nat.zero_le i))
  have mono : ∀ {a b : ℕ}, a ≤ b → big lev a ≤ big lev b := fun h => big_le fun i hi => size_le_big (hi.trans h)
  refine ⟨L.low, upto_nonneg L.low q, L.one, L.far_on, groups_before F L, fun i n hi _ => ?_, fun i hi => ?_, L.pos⟩
  · have a : big lev n ≤ g := big_le fun k _ => L.most k
    have b := mono hi
    have c := up i0
    nlinarith [L.grown]
  · have a : ∑ x, upto lev q x ≤ all lev i := Finset.sum_le_sum fun x _ => upto_mono L.low (L.late.trans hi) x
    have b : 0 ≤ all lev i := Finset.sum_nonneg fun x _ => upto_nonneg L.low i x
    nlinarith [up i]

/-! ## 6. There is such a frame -/
/-- if any two different meanings have q others in common, the second number is the root of h - q -/
theorem spread_of_common (q : ℕ) (qh : q ≤ h) (size : ∀ m, (N m).card = h) (sym : ∀ a m, a ∈ N m → m ∈ N a) (common : ∀ a b, a ≠ b → (N a ∩ N b).card = q) (δ : X → ℝ) (z : ∑ m, δ m = 0) :
    ∑ m, (∑ a ∈ N m, δ a) ^ 2 ≤ Real.sqrt ((h:ℝ) - q) ^ 2 * ∑ m, δ m ^ 2 := by
  rw [Real.sq_sqrt (by have : (q:ℝ) ≤ h := by exact_mod_cast qh
                       linarith)]
  have ind : ∀ m, ∑ a ∈ N m, δ a = ∑ a, if a ∈ N m then δ a else 0 := fun m => by rw [Finset.sum_ite_mem, Finset.univ_inter]
  have cnt : ∀ a b, ∑ m, (if a ∈ N m then (1:ℝ) else 0) * (if b ∈ N m then 1 else 0) = if a = b then (h:ℝ) else q := fun a b => by
    have e : ∀ m, (if a ∈ N m then (1:ℝ) else 0) * (if b ∈ N m then 1 else 0) = if m ∈ N a ∩ N b then 1 else 0 := fun m => by
      have h1 : a ∈ N m ↔ m ∈ N a := ⟨sym _ _, sym _ _⟩
      have h2 : b ∈ N m ↔ m ∈ N b := ⟨sym _ _, sym _ _⟩
      simp only [h1, h2, Finset.mem_inter]; split_ifs <;> simp_all
    rw [Finset.sum_congr rfl fun m _ => e m, Finset.sum_ite_mem, Finset.univ_inter, Finset.sum_const, nsmul_eq_mul, mul_one]
    split_ifs with ab
    · subst ab; rw [Finset.inter_self, size]
    · rw [common a b ab]
  have sq : ∑ m, (∑ a ∈ N m, δ a) ^ 2 = ∑ a, ∑ b, δ a * δ b * (if a = b then (h:ℝ) else q) := by
    calc _ = ∑ m, ∑ a, ∑ b, δ a * δ b * ((if a ∈ N m then (1:ℝ) else 0) * (if b ∈ N m then 1 else 0)) := Finset.sum_congr rfl fun m _ => by
            rw [ind, pow_two, Finset.sum_mul_sum]; exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by split_ifs <;> ring
      _ = ∑ a, ∑ b, ∑ m, δ a * δ b * ((if a ∈ N m then (1:ℝ) else 0) * (if b ∈ N m then 1 else 0)) := by rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun a _ => Finset.sum_comm
      _ = _ := Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by rw [← Finset.mul_sum, cnt]
  have inner : ∀ a, ∑ b, δ a * δ b * (if a = b then (h:ℝ) else q) = ((h:ℝ) - q) * δ a ^ 2 := fun a => by
    have : ∀ b, δ a * δ b * (if a = b then (h:ℝ) else q) = q * δ a * δ b + (if a = b then ((h:ℝ) - q) * (δ a * δ b) else 0) := fun b => by split_ifs <;> ring
    rw [Finset.sum_congr rfl fun b _ => this b, Finset.sum_add_distrib, ← Finset.mul_sum, z, Finset.sum_ite_eq, if_pos (Finset.mem_univ a)]; ring
  rw [sq, Finset.sum_congr rfl fun a _ => inner a, ← Finset.mul_sum]
/-- the fifteen meanings of two pairs: x + 1 for x below 15, as sums of 1, 2, 4, 8; the pairs are 1, 2 and 4, 8 -/
def bit (x i : ℕ) : Bool := x.testBit i
def oth (x y : Fin 15) : Bool := xor (xor (bit (x+1) 0 && bit (y+1) 1) (bit (x+1) 1 && bit (y+1) 0)) (xor (bit (x+1) 2 && bit (y+1) 3) (bit (x+1) 3 && bit (y+1) 2))
def plus (x y : Fin 15) : Fin 15 := ⟨((((x:ℕ) + 1) ^^^ ((y:ℕ) + 1)) - 1) % 15, Nat.mod_lt _ (by norm_num)⟩
theorem two_pairs : Frame (fun m : Fin 15 => univ.filter fun a => oth a m = true) plus 8 (Real.sqrt ((8:ℕ) - (4:ℕ))) where
  size := by decide +kernel
  sym := by decide +kernel
  stay := by decide +kernel
  comm := by decide +kernel
  back := by decide +kernel
  pos := Real.sqrt_nonneg _
  spread := spread_of_common 4 (by norm_num) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end EvenWay
#print axioms EvenWay.one_pass
#print axioms EvenWay.a_pass
#print axioms EvenWay.even_on_the_way
#print axioms EvenWay.all_before
#print axioms EvenWay.levels_shrink
#print axioms EvenWay.levels_rule
#print axioms EvenWay.line_before
#print axioms EvenWay.line_rule
#print axioms EvenWay.turns_rule
#print axioms EvenWay.groups_rule
#print axioms EvenWay.spread_of_common
#print axioms EvenWay.two_pairs
