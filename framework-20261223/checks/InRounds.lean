import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # One at a time, in lots, or all together: when does the mix settle? Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 148)
Steps 132, 140 and 144 let one comparison go at a time. Here all ready ones may go together, in rounds. K is the set of kinds: finite, shut (two others in K make a kind of K), and it hangs
together. A leaning f says how far each kind is from even. Near even, a round multiplies a leaning with (sum of f over the others of m) = r f(m) by 2r/d, where each kind is other to d kinds.
1. `least`: 2r/d is never below −1, and it is −1 just when f adds up to 0 on every line a, b, a + b.
2. `below_one`: it is below 1 for every leaning that is not the same everywhere.
3. `only_one_pair`: a leaning that adds up to 0 on every line, and is not 0, exists only where being silent carries over (a silent to b, b to c, so a to c): copies of one pair.
4. `three_sorts`: there the kinds are of three sorts, and `one_pair_swings`: there such a leaning exists.
5. `upside_down`: on one pair a round turns the mix upside down, and two rounds give it back, for any numbers.
6. `lots_settle`: if a lot is θ times what is there, a leaning is multiplied by (1 + θ λ) / (1 + θ), which is between −1 and 1 for every θ, also if λ = −1. -/
open Finset
namespace InRounds
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
structure Frame (V : Type) where
  add : V → V → V
  B : V → V → Bool
  comm : ∀ m n, add m n = add n m
  assoc : ∀ m n k, add (add m n) k = add m (add n k)
  back : ∀ m n, add (add m n) n = m
  B_add : ∀ a m n, B a (add m n) = xor (B a m) (B a n)
  self : ∀ a, B a a = false
  symm : ∀ a b, B a b = B b a
variable {V : Type} [DecidableEq V] (F : Frame V) (K : Finset V)
def Shut : Prop := ∀ a ∈ K, ∀ b ∈ K, F.B a b = true → F.add a b ∈ K
/-- joined by a run of others inside K -/
inductive Joined : V → V → Prop
  | here (a : V) : Joined a a
  | step (a b c : V) : Joined a b → c ∈ K → F.B b c = true → Joined a c
def HangsTogether : Prop := ∀ a ∈ K, ∀ b ∈ K, Joined F K a b
/-- f adds up to 0 on every line -/
def ZeroOnLines (f : V → ℝ) : Prop := ∀ a ∈ K, ∀ b ∈ K, F.B a b = true → f a + f b + f (F.add a b) = 0
variable {F K}
theorem add_B (a b c : V) : F.B (F.add a b) c = xor (F.B a c) (F.B b c) := by rw [F.symm, F.B_add, F.symm c a, F.symm c b]
theorem back' (a b : V) : F.add a (F.add a b) = b := by rw [F.comm a b, F.comm, F.back]
/-- two kinds are one, or other, or some kind is other to both -/
theorem near (sh : Shut F K) {a b : V} (ha : a ∈ K) (j : Joined F K a b) : b ∈ K ∧ (a = b ∨ F.B a b = true ∨ ∃ t ∈ K, F.B t a = true ∧ F.B t b = true) := by
  induction j with
  | here => exact ⟨ha, Or.inl rfl⟩
  | step b c _ hc o ih =>
    obtain ⟨hb, h⟩ := ih; refine ⟨hc, ?_⟩
    rcases h with rfl | h | ⟨t, ht, t1, t2⟩
    · exact Or.inr (Or.inl o)
    · exact Or.inr (Or.inr ⟨b, hb, by rw [F.symm]; exact h, o⟩)
    · cases q : F.B t c with
      | true => exact Or.inr (Or.inr ⟨t, ht, t1, q⟩)
      | false => cases s : F.B b a with
        | true => exact Or.inr (Or.inr ⟨b, hb, s, o⟩)
        | false => exact Or.inr (Or.inr ⟨F.add t b, sh t ht b hb t2, by rw [add_B, t1, s]; rfl, by rw [add_B, q, o]; rfl⟩)
/-- on two silent kinds such a leaning is the same -/
theorem same_if_silent (sh : Shut F K) (hang : HangsTogether F K) {f : V → ℝ} (z : ZeroOnLines F K f) {u v : V} (hu : u ∈ K) (hv : v ∈ K) (s : F.B u v = false) : f u = f v := by
  rcases (near sh hu (hang u hu v hv)).2 with rfl | h | ⟨t, ht, t1, t2⟩
  · rfl
  · rw [s] at h; exact Bool.noConfusion h
  · have h1 := z t ht u hu t1; have h2 := z t ht v hv t2
    have k1 := sh t ht u hu t1; have k2 := sh t ht v hv t2
    have h3 := z _ k1 v hv (by rw [add_B, t2, s]; rfl)
    have h4 := z _ k2 u hu (by rw [add_B, t1, F.symm, s]; rfl)
    have e : F.add (F.add t v) u = F.add (F.add t u) v := by rw [F.assoc, F.comm v u, ← F.assoc]
    rw [e] at h4; linarith
/-- **3. Only copies of one pair.** If a leaning adds up to 0 on every line and is not 0 everywhere, being silent carries over. -/
theorem only_one_pair (sh : Shut F K) (hang : HangsTogether F K) {f : V → ℝ} (z : ZeroOnLines F K f) (nz : ∃ v ∈ K, f v ≠ 0) :
    ∀ a ∈ K, ∀ b ∈ K, ∀ c ∈ K, F.B a b = false → F.B b c = false → F.B a c = false := by
  intro a ha b hb c hc s1 s2
  by_contra o; rw [Bool.not_eq_false] at o
  obtain ⟨v, hv, fv⟩ := nz; apply fv
  have hk := sh a ha c hc o
  have e1 := same_if_silent sh hang z ha hb s1
  have e2 := same_if_silent sh hang z hb hc s2
  have s3 : F.B b (F.add a c) = false := by rw [F.B_add, F.symm, s1, s2]; rfl
  have e3 := same_if_silent sh hang z hb hk s3
  have t := z a ha c hc o
  have zero : f b = 0 := by linarith
  cases q1 : F.B v a with
  | false => rw [same_if_silent sh hang z hv ha q1]; linarith
  | true => cases q2 : F.B v c with
    | false => rw [same_if_silent sh hang z hv hc q2]; linarith
    | true => rw [same_if_silent sh hang z hv hk (by rw [F.B_add, q1, q2]; rfl)]; linarith
/-- **4. Three sorts.** If being silent carries over, each kind is silent to just one of x, y, x + y, for any two others x and y. -/
theorem three_sorts (sh : Shut F K) (tr : ∀ a ∈ K, ∀ b ∈ K, ∀ c ∈ K, F.B a b = false → F.B b c = false → F.B a c = false) {x y : V} (hx : x ∈ K) (hy : y ∈ K) (o : F.B x y = true) :
    ∀ v ∈ K, (F.B v x = false ∧ F.B v y = true ∧ F.B v (F.add x y) = true) ∨ (F.B v x = true ∧ F.B v y = false ∧ F.B v (F.add x y) = true) ∨
      (F.B v x = true ∧ F.B v y = true ∧ F.B v (F.add x y) = false) := by
  intro v hv; rw [F.B_add]
  cases p : F.B v x <;> cases q : F.B v y
  · have := tr x hx v hv y hy (by rw [F.symm]; exact p) q; rw [o] at this; exact Bool.noConfusion this
  · simp
  · simp
  · simp
/-- there a leaning that adds up to 0 on every line exists: 1 on the sort of x, −1 on the sort of y, 0 on the third -/
theorem one_pair_swings (sh : Shut F K) (tr : ∀ a ∈ K, ∀ b ∈ K, ∀ c ∈ K, F.B a b = false → F.B b c = false → F.B a c = false) {x y : V} (hx : x ∈ K) (hy : y ∈ K) (o : F.B x y = true) :
    ∃ f : V → ℝ, ZeroOnLines F K f ∧ f x ≠ 0 := by
  let f : V → ℝ := fun v => (if F.B v x then 0 else 1) - (if F.B v y then 0 else 1)
  refine ⟨f, fun a ha b hb h => ?_, by simp [f, F.self, o]⟩
  have A := three_sorts sh tr hx hy o a ha; have C := three_sorts sh tr hx hy o b hb
  have n1 : ¬(F.B a x = false ∧ F.B b x = false) := fun ⟨p, q⟩ => by have := tr a ha x hx b hb p (by rw [F.symm]; exact q); rw [h] at this; exact Bool.noConfusion this
  have n2 : ¬(F.B a y = false ∧ F.B b y = false) := fun ⟨p, q⟩ => by have := tr a ha y hy b hb p (by rw [F.symm]; exact q); rw [h] at this; exact Bool.noConfusion this
  have n3 : ¬(F.B a (F.add x y) = false ∧ F.B b (F.add x y) = false) := fun ⟨p, q⟩ => by
    have := tr a ha _ (sh x hx y hy o) b hb p (by rw [F.symm]; exact q); rw [h] at this; exact Bool.noConfusion this
  simp only [f, add_B]
  rcases A with ⟨a1, a2, a3⟩ | ⟨a1, a2, a3⟩ | ⟨a1, a2, a3⟩ <;> rcases C with ⟨b1, b2, b3⟩ | ⟨b1, b2, b3⟩ | ⟨b1, b2, b3⟩ <;> simp [a1, a2, a3, b1, b2, b3] at n1 n2 n3 ⊢
/-! ## How much a round multiplies a leaning -/
variable (F K) in
/-- the kinds other to m -/
def others (m : V) : Finset V := K.filter fun n => F.B m n = true
variable (F K) in
/-- f is a pure leaning: the sum over the others of m is r f(m) -/
def Pure (f : V → ℝ) (r : ℝ) : Prop := ∀ m ∈ K, ∑ n ∈ others F K m, f n = r * f m
/-- **All kinds have equally many others.** For two others a and b the turn by a + b takes the others of a to those of b. -/
theorem equally_many (sh : Shut F K) (hang : HangsTogether F K) {a b : V} (ha : a ∈ K) (hb : b ∈ K) : (others F K a).card = (others F K b).card := by
  have one : ∀ a ∈ K, ∀ b ∈ K, F.B a b = true → (others F K a).card ≤ (others F K b).card := by
    intro a ha b hb o
    let t : V → V := fun n => if F.B n (F.add a b) = true then F.add n (F.add a b) else n
    have tt : ∀ n, t (t n) = n := fun n => by
      by_cases h : F.B n (F.add a b) = true
      · have h2 : F.B (F.add n (F.add a b)) (F.add a b) = true := by rw [add_B, h, F.self]; rfl
        simp only [t, h, if_true, h2, F.back]
      · simp only [t, if_neg h]
    refine card_le_card_of_injOn t (fun n hn => ?_) fun x _ y _ e => by rw [← tt x, ← tt y, e]
    obtain ⟨h1, h2⟩ := mem_filter.1 hn
    have k := sh a ha b hb o
    apply mem_filter.2
    by_cases h : F.B n (F.add a b) = true
    · have e : t n = F.add n (F.add a b) := if_pos h
      have q : F.B b n = false := by rw [F.B_add, F.symm n a, h2, F.symm n b] at h; revert h; cases F.B b n <;> simp
      rw [e]; exact ⟨sh n h1 _ k h, by rw [F.B_add, F.B_add, F.self, q, F.symm b a, o]; rfl⟩
    · have e : t n = n := if_neg h
      have q : F.B b n = true := by rw [F.B_add, F.symm n a, h2, F.symm n b] at h; revert h; cases F.B b n <;> simp
      rw [e]; exact ⟨h1, q⟩
  have along : ∀ {u v}, u ∈ K → Joined F K u v → v ∈ K ∧ (others F K u).card = (others F K v).card := by
    intro u v hu j; induction j with
    | here => exact ⟨hu, rfl⟩
    | step b c _ hc o ih => exact ⟨hc, ih.2.trans (le_antisymm (one b ih.1 c hc o) (one c hc b ih.1 (by rw [F.symm]; exact o)))⟩
  exact (along ha (hang a ha b hb)).2
/-- the sum over the ordered pairs of others in K may be taken with (m, n) → (m, m + n) -/
theorem turn_pairs (sh : Shut F K) (g : V → V → ℝ) : ∑ m ∈ K, ∑ n ∈ others F K m, g m (F.add m n) = ∑ m ∈ K, ∑ n ∈ others F K m, g m n := by
  refine sum_congr rfl fun m hm => ?_
  have im : ∀ n ∈ others F K m, F.add m n ∈ others F K m := fun n hn => by
    obtain ⟨h1, h2⟩ := mem_filter.1 hn; exact mem_filter.2 ⟨sh m hm n h1 h2, by rw [F.B_add, F.self, h2]; rfl⟩
  exact sum_nbij' (fun n => F.add m n) (fun n => F.add m n) im im (fun n _ => back' m n) (fun n _ => back' m n) fun n _ => rfl
theorem swap_pairs (g : V → V → ℝ) : ∑ m ∈ K, ∑ n ∈ others F K m, g m n = ∑ m ∈ K, ∑ n ∈ others F K m, g n m := by
  unfold others; simp only [sum_filter]; rw [sum_comm]; refine sum_congr rfl fun m _ => sum_congr rfl fun n _ => ?_; rw [F.symm n m]
theorem squares {f : V → ℝ} {r : ℝ} {d : ℕ} (reg : ∀ m ∈ K, (others F K m).card = d) (p : Pure F K f r) :
    ∑ m ∈ K, ∑ n ∈ others F K m, f m ^ 2 = d * ∑ m ∈ K, f m ^ 2 ∧ ∑ m ∈ K, ∑ n ∈ others F K m, f m * f n = r * ∑ m ∈ K, f m ^ 2 := by
  constructor
  · rw [mul_sum]; exact sum_congr rfl fun m hm => by rw [sum_const, nsmul_eq_mul, reg m hm]
  · rw [mul_sum]; exact sum_congr rfl fun m hm => by rw [← mul_sum, p m hm]; ring
/-- the squares of what f adds up to on the lines -/
theorem on_lines (sh : Shut F K) {f : V → ℝ} {r : ℝ} {d : ℕ} (reg : ∀ m ∈ K, (others F K m).card = d) (p : Pure F K f r) :
    ∑ m ∈ K, ∑ n ∈ others F K m, (f m + f n + f (F.add m n)) ^ 2 = 3 * (d + 2 * r) * ∑ m ∈ K, f m ^ 2 := by
  obtain ⟨s1, s2⟩ := squares reg p
  have a2 : ∑ m ∈ K, ∑ n ∈ others F K m, f n ^ 2 = ∑ m ∈ K, ∑ n ∈ others F K m, f m ^ 2 := (swap_pairs (F := F) fun m _ => f m ^ 2).symm
  have a3 : ∑ m ∈ K, ∑ n ∈ others F K m, f (F.add m n) ^ 2 = ∑ m ∈ K, ∑ n ∈ others F K m, f n ^ 2 := turn_pairs sh fun _ k => f k ^ 2
  have b1 : ∑ m ∈ K, ∑ n ∈ others F K m, f m * f (F.add m n) = ∑ m ∈ K, ∑ n ∈ others F K m, f m * f n := turn_pairs sh fun m k => f m * f k
  have b2 : ∑ m ∈ K, ∑ n ∈ others F K m, f n * f (F.add m n) = ∑ m ∈ K, ∑ n ∈ others F K m, f m * f n := by
    rw [swap_pairs (F := F) fun m n => f n * f (F.add m n)]; rw [← b1]; exact sum_congr rfl fun m _ => sum_congr rfl fun n _ => by rw [F.comm n m]
  have e : ∀ m n, (f m + f n + f (F.add m n)) ^ 2 = f m ^ 2 + f n ^ 2 + f (F.add m n) ^ 2 + (f m * f n + f m * f n) + (f m * f (F.add m n) + f m * f (F.add m n)) + (f n * f (F.add m n) + f n * f (F.add m n)) := fun m n => by ring
  simp only [e, sum_add_distrib]; rw [a3, a2, b1, b2, s1, s2]; ring
theorem size_pos {f : V → ℝ} (nz : ∃ v ∈ K, f v ≠ 0) : 0 < ∑ m ∈ K, f m ^ 2 := by
  obtain ⟨v, hv, h⟩ := nz; exact sum_pos' (fun m _ => sq_nonneg _) ⟨v, hv, by positivity⟩
/-- **1. Never below −1, and −1 only if f adds up to 0 on every line.** (2r/d ≥ −1 is d + 2r ≥ 0.) -/
theorem least (sh : Shut F K) {f : V → ℝ} {r : ℝ} {d : ℕ} (reg : ∀ m ∈ K, (others F K m).card = d) (p : Pure F K f r) (nz : ∃ v ∈ K, f v ≠ 0) :
    0 ≤ d + 2 * r ∧ (d + 2 * r = 0 ↔ ZeroOnLines F K f) := by
  have h := on_lines sh reg p; have s := size_pos nz
  have nn : 0 ≤ ∑ m ∈ K, ∑ n ∈ others F K m, (f m + f n + f (F.add m n)) ^ 2 := sum_nonneg fun m _ => sum_nonneg fun n _ => sq_nonneg _
  refine ⟨by by_contra q; push_neg at q; nlinarith, fun q => ?_, fun q => ?_⟩
  · rw [show 3 * (d + 2 * r) * ∑ m ∈ K, f m ^ 2 = 0 by rw [q]; ring] at h
    intro a ha b hb o
    have h1 := (sum_eq_zero_iff_of_nonneg fun m _ => sum_nonneg fun n _ => sq_nonneg _).1 h a ha
    have h2 := (sum_eq_zero_iff_of_nonneg fun n _ => sq_nonneg _).1 h1 b (mem_filter.2 ⟨hb, o⟩)
    exact pow_eq_zero_iff two_ne_zero |>.1 h2
  · rw [sum_eq_zero fun m hm => sum_eq_zero fun n hn => by rw [q m hm n (mem_filter.1 hn).1 (mem_filter.1 hn).2]; ring] at h
    rcases mul_eq_zero.1 h.symm with h | h
    · linarith
    · exact absurd h s.ne'
/-- **So the mix can swing for ever in rounds only on copies of one pair.** -/
theorem swings_only_there (sh : Shut F K) (hang : HangsTogether F K) {f : V → ℝ} {r : ℝ} {d : ℕ} (reg : ∀ m ∈ K, (others F K m).card = d) (p : Pure F K f r) (nz : ∃ v ∈ K, f v ≠ 0)
    (q : d + 2 * r = 0) : ∀ a ∈ K, ∀ b ∈ K, ∀ c ∈ K, F.B a b = false → F.B b c = false → F.B a c = false :=
  only_one_pair sh hang ((least sh reg p nz).2.1 q) nz
/-- **2. Below 1** for every pure leaning that is not the same everywhere -/
theorem below_one (sh : Shut F K) (hang : HangsTogether F K) {f : V → ℝ} {r : ℝ} {d : ℕ} (reg : ∀ m ∈ K, (others F K m).card = d) (p : Pure F K f r)
    (un : ∃ a ∈ K, ∃ b ∈ K, f a ≠ f b) : r < d := by
  obtain ⟨a, ha, b, hb, ne⟩ := un
  obtain ⟨s1, s2⟩ := squares reg p
  have a2 : ∑ m ∈ K, ∑ n ∈ others F K m, f n ^ 2 = ∑ m ∈ K, ∑ n ∈ others F K m, f m ^ 2 := (swap_pairs (F := F) fun m _ => f m ^ 2).symm
  have h : ∑ m ∈ K, ∑ n ∈ others F K m, (f m - f n) ^ 2 = 2 * (d - r) * ∑ m ∈ K, f m ^ 2 := by
    have e : ∀ m n, (f m - f n) ^ 2 = f m ^ 2 + f n ^ 2 - (f m * f n + f m * f n) := fun m n => by ring
    simp only [e, sum_sub_distrib, sum_add_distrib]; rw [a2, s1, s2]; ring
  have s : 0 < ∑ m ∈ K, f m ^ 2 := size_pos (by by_cases z : f a = 0; exacts [⟨b, hb, fun w => ne (by rw [z, w])⟩, ⟨a, ha, z⟩])
  have nn : 0 ≤ ∑ m ∈ K, ∑ n ∈ others F K m, (f m - f n) ^ 2 := sum_nonneg fun m _ => sum_nonneg fun n _ => sq_nonneg _
  by_contra q; push_neg at q
  have z : ∑ m ∈ K, ∑ n ∈ others F K m, (f m - f n) ^ 2 = 0 := le_antisymm (by rw [h]; nlinarith) nn
  have same : ∀ m ∈ K, ∀ n ∈ K, F.B m n = true → f m = f n := fun m hm n hn o => by
    have h1 := (sum_eq_zero_iff_of_nonneg fun m _ => sum_nonneg fun n _ => sq_nonneg _).1 z m hm
    have h2 := (sum_eq_zero_iff_of_nonneg fun n _ => sq_nonneg _).1 h1 n (mem_filter.2 ⟨hn, o⟩)
    exact sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h2)
  have along : ∀ {u v}, u ∈ K → Joined F K u v → v ∈ K ∧ f u = f v := by
    intro u v hu j; induction j with
    | here => exact ⟨hu, rfl⟩
    | step b c _ hc o ih => exact ⟨hc, ih.2.trans (same b ih.1 c hc o)⟩
  exact ne (along ha (hang a ha b hb)).2
/-! ## One pair, and lots -/
/-- **5. Upside down.** One round on large numbers x, y, z of one pair gives 2yz, 2zx, 2xy, which is 2xyz times 1/x, 1/y, 1/z; two rounds give 8xyz times x, y, z. -/
theorem upside_down (x y z : ℝ) : 2 * ((2 * (z * x)) * (2 * (x * y))) = 8 * (x * y * z) * x ∧ 2 * ((2 * (x * y)) * (2 * (y * z))) = 8 * (x * y * z) * y ∧
    2 * ((2 * (y * z)) * (2 * (z * x))) = 8 * (x * y * z) * z := by refine ⟨?_, ?_, ?_⟩ <;> ring
/-- **6. Lots.** For every size θ ≥ 0 of a lot, beside what is there -/
theorem lots_settle (θ l : ℝ) (t : 0 ≤ θ) (h1 : -1 ≤ l) (h2 : l < 1) (some' : 0 < θ) : |(1 + θ * l) / (1 + θ)| < 1 := by
  rw [abs_div, abs_of_pos (by linarith : 0 < 1 + θ), div_lt_one (by linarith), abs_lt]; constructor <;> nlinarith
end InRounds
#print axioms InRounds.equally_many
#print axioms InRounds.only_one_pair
#print axioms InRounds.three_sorts
#print axioms InRounds.one_pair_swings
#print axioms InRounds.least
#print axioms InRounds.swings_only_there
#print axioms InRounds.below_one
#print axioms InRounds.lots_settle
