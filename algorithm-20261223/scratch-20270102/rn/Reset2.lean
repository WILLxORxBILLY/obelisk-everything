namespace ObeliskChain
attribute [local instance] Classical.propDecidable
theorem nodup_length_le {Q : Type} : ∀ (L lQ : List Q), L.Nodup → (∀ q ∈ L, q ∈ lQ) → L.length ≤ lQ.length
  | [], _, _, _ => Nat.zero_le _
  | a :: L, lQ, hn, hs => by
    rw [List.nodup_cons] at hn
    have ha : a ∈ lQ := hs a (List.mem_cons_self a L)
    have hsub : ∀ q ∈ L, q ∈ lQ.erase a := fun q hq => by
      have hne : q ≠ a := fun e => hn.1 (e ▸ hq)
      exact (List.mem_erase_of_ne hne).mpr (hs q (List.mem_cons_of_mem a hq))
    have := nodup_length_le L (lQ.erase a) hn.2 hsub
    rw [List.length_erase_of_mem ha] at this
    have hpos : 0 < lQ.length := List.length_pos_of_mem ha
    simp only [List.length_cons]; omega
theorem nodup_append_of {Q : Type} : ∀ (l1 l2 : List Q), l1.Nodup → l2.Nodup → (∀ q ∈ l1, q ∉ l2) → (l1 ++ l2).Nodup
  | [], _, _, h2, _ => h2
  | a :: l1, l2, h1, h2, hd => by
    rw [List.nodup_cons] at h1
    show (a :: (l1 ++ l2)).Nodup
    rw [List.nodup_cons]
    refine ⟨fun h => ?_, nodup_append_of l1 l2 h1.2 h2 (fun q hq => hd q (List.mem_cons_of_mem a hq))⟩
    rcases List.mem_append.mp h with h | h
    · exact h1.1 h
    · exact hd a (List.mem_cons_self a l1) h
def catMap {I Q : Type} (g : I → List Q) : List I → List Q
  | [] => []
  | x :: l => g x ++ catMap g l

/-! ## 67. The Reset Lifetime Theorem (`3-studies/whole-picture-and-reviews/recovery-export/README.md`, lines 21 to 29):
    a fixed reversible step on a bit and N reservoir states, fed arbitrary bits and asked to output 0 each time, has
    at most ⌊N/2^n⌋ starting states that survive n rounds; the record's construction attains it at every n. -/
namespace ResetLifetime
/-- Starting states that output 0 on every n-bit input sequence. -/
def inS (U : Bool → Nat → Bool × Nat) : Nat → Nat → Bool
  | 0, _ => true
  | n + 1, e => (!(U false e).1 && inS U n (U false e).2) && (!(U true e).1 && inS U n (U true e).2)
def cnt (U : Bool → Nat → Bool × Nat) (N n : Nat) : Nat := ((List.range N).filter (inS U n)).length
theorem nodup_map_on {A B : Type} (f : A → B) : ∀ l : List A, l.Nodup → (∀ x ∈ l, ∀ y ∈ l, f x = f y → x = y) →
    (l.map f).Nodup
  | [], _, _ => List.nodup_nil
  | a :: l, hn, h => by
    rw [List.map_cons, List.nodup_cons]
    have hn' := List.nodup_cons.mp hn
    refine ⟨fun hm => ?_, nodup_map_on f l hn'.2 fun x hx y hy e => h x (List.mem_cons_of_mem a hx) y (List.mem_cons_of_mem a hy) e⟩
    obtain ⟨y, hy, e⟩ := List.mem_map.mp hm
    exact hn'.1 (h y (List.mem_cons_of_mem a hy) a (List.mem_cons_self a l) e ▸ hy)
/-- Each round at least halves the surviving states: 2|S_(n+1)| ≤ |S_n|. -/
theorem halving (U : Bool → Nat → Bool × Nat) (N n : Nat) (hU : ∀ b e, e < N → (U b e).2 < N)
    (inj : ∀ b e b' e', e < N → e' < N → U b e = U b' e' → b = b' ∧ e = e') :
    2 * cnt U N (n + 1) ≤ cnt U N n := by
  let A := (List.range N).filter (inS U (n + 1))
  have hA : A.Nodup := (List.nodup_range N).filter _
  have memA : ∀ e ∈ A, e < N ∧ inS U (n + 1) e = true := fun e he => by
    have := List.mem_filter.mp he; exact ⟨List.mem_range.mp this.1, this.2⟩
  have out0 : ∀ e ∈ A, ∀ b, (U b e).1 = false ∧ inS U n (U b e).2 = true := fun e he b => by
    have h := (memA e he).2
    simp only [inS, Bool.and_eq_true, Bool.not_eq_true'] at h
    cases b
    · exact ⟨h.1.1, h.1.2⟩
    · exact ⟨h.2.1, h.2.2⟩
  let L := A.map (fun e => (U false e).2) ++ A.map (fun e => (U true e).2)
  have hL : L.Nodup := by
    apply nodup_append_of
    · exact nodup_map_on _ A hA fun x hx y hy e =>
        (inj false x false y (memA x hx).1 (memA y hy).1 (Prod.ext (by rw [(out0 x hx false).1, (out0 y hy false).1]) e)).2
    · exact nodup_map_on _ A hA fun x hx y hy e =>
        (inj true x true y (memA x hx).1 (memA y hy).1 (Prod.ext (by rw [(out0 x hx true).1, (out0 y hy true).1]) e)).2
    · intro q hq hq'
      obtain ⟨x, hx, ex⟩ := List.mem_map.mp hq
      obtain ⟨y, hy, ey⟩ := List.mem_map.mp hq'
      have := inj false x true y (memA x hx).1 (memA y hy).1
        (Prod.ext (by rw [(out0 x hx false).1, (out0 y hy true).1]) (ex.trans ey.symm))
      exact absurd this.1 (by decide)
  have sub : ∀ q ∈ L, q ∈ (List.range N).filter (inS U n) := by
    intro q hq
    rcases List.mem_append.mp hq with h | h <;> obtain ⟨x, hx, ex⟩ := List.mem_map.mp h <;> rw [← ex] <;>
      exact List.mem_filter.mpr ⟨List.mem_range.mpr (hU _ x (memA x hx).1), (out0 x hx _).2⟩
  have := nodup_length_le L _ hL sub
  simp only [L, List.length_append, List.length_map] at this
  show 2 * A.length ≤ _; unfold cnt; omega
theorem filter_true_len : ∀ N, ((List.range N).filter (fun _ => true)).length = N
  | 0 => rfl
  | N + 1 => by rw [List.range_succ, List.filter_append, List.length_append, filter_true_len N]; simp
/-- The Reset Lifetime Theorem: 2^n · |S_n| ≤ N, that is |S_n| ≤ ⌊N/2^n⌋. -/
theorem lifetime (U : Bool → Nat → Bool × Nat) (N : Nat) (hU : ∀ b e, e < N → (U b e).2 < N)
    (inj : ∀ b e b' e', e < N → e' < N → U b e = U b' e' → b = b' ∧ e = e') :
    ∀ n, 2 ^ n * cnt U N n ≤ N ∧ cnt U N n ≤ N / 2 ^ n := by
  have main : ∀ n, 2 ^ n * cnt U N n ≤ N := by
    intro n
    induction n with
    | zero =>
      show 1 * ((List.range N).filter (fun _ => true)).length ≤ N
      rw [filter_true_len]; omega
    | succ n ih =>
      have h := halving U N n hU inj
      have : 2 ^ (n + 1) * cnt U N (n + 1) = 2 ^ n * (2 * cnt U N (n + 1)) := by
        rw [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm 2]
      rw [this]; exact Nat.le_trans (Nat.mul_le_mul_left _ h) ih
  intro n
  exact ⟨main n, (Nat.le_div_iff_mul_le (Nat.pos_pow_of_pos n (by decide))).mpr (by rw [Nat.mul_comm]; exact main n)⟩
/-- The record's construction: (b, e) goes to the quotient and remainder of 2e + b on division by N. -/
def U0 (N : Nat) (b : Bool) (e : Nat) : Bool × Nat := (decide (N ≤ 2 * e + b.toNat), (2 * e + b.toNat) % N)
theorem U0_maps (N : Nat) (b : Bool) (e : Nat) (he : e < N) : (U0 N b e).2 < N := Nat.mod_lt _ (by omega)
theorem U0_inj (N : Nat) (b : Bool) (e : Nat) (b' : Bool) (e' : Nat) (he : e < N) (he' : e' < N)
    (h : U0 N b e = U0 N b' e') : b = b' ∧ e = e' := by
  simp only [U0, Prod.mk.injEq] at h
  obtain ⟨h1, h2⟩ := h
  have k : ∀ x, x < 2 * N → x = (if N ≤ x then N else 0) + x % N := fun x hx => by
    by_cases c : N ≤ x
    · rw [if_pos c, Nat.mod_eq_sub_mod c, Nat.mod_eq_of_lt (by omega)]; omega
    · rw [if_neg c, Nat.mod_eq_of_lt (by omega)]; omega
  have hb : ∀ c : Bool, c.toNat ≤ 1 := fun c => by cases c <;> decide
  have x1 := k (2 * e + b.toNat) (by have := hb b; omega)
  have x2 := k (2 * e' + b'.toNat) (by have := hb b'; omega)
  have eq : 2 * e + b.toNat = 2 * e' + b'.toNat := by
    rw [x1, x2, h2]
    have : (N ≤ 2 * e + b.toNat) ↔ (N ≤ 2 * e' + b'.toNat) := by simpa using h1
    by_cases c : N ≤ 2 * e + b.toNat
    · rw [if_pos c, if_pos (this.mp c)]
    · rw [if_neg c, if_neg (fun c' => c (this.mpr c'))]
  cases b <;> cases b' <;> simp at eq ⊢ <;> omega
/-- It survives n rounds from e exactly when 2^n (e + 1) ≤ N. -/
theorem U0_survives (N : Nat) : ∀ n e, e < N → (inS (U0 N) n e = true ↔ 2 ^ n * (e + 1) ≤ N) := by
  intro n
  induction n with
  | zero => intro e he; simp [inS]; omega
  | succ n ih =>
    intro e he
    simp only [inS, U0, Bool.and_eq_true, Bool.not_eq_true', decide_eq_false_iff_not, Nat.not_le]
    simp only [Bool.toNat_false, Bool.toNat_true, Nat.add_zero]
    have p := Nat.pos_pow_of_pos n (show 0 < 2 by decide)
    have e2 : 2 ^ (n + 1) * (e + 1) = 2 ^ n * (2 * e + 1 + 1) := by
      rw [Nat.pow_succ, Nat.mul_assoc, show 2 * (e + 1) = 2 * e + 1 + 1 by omega]
    rw [e2]
    constructor
    · intro ⟨⟨_, _⟩, ⟨h3, h4⟩⟩
      rw [Nat.mod_eq_of_lt h3] at h4
      exact (ih _ h3).mp h4
    · intro h
      have big : 2 * e + 1 + 1 ≤ 2 ^ n * (2 * e + 1 + 1) := Nat.le_mul_of_pos_left _ p
      have h3 : 2 * e + 1 < N := by omega
      have h0 : 2 * e < N := by omega
      refine ⟨⟨h0, ?_⟩, ⟨h3, ?_⟩⟩
      · rw [Nat.mod_eq_of_lt h0]
        exact (ih _ h0).mpr (Nat.le_trans (Nat.mul_le_mul_left _ (by omega)) h)
      · rw [Nat.mod_eq_of_lt h3]; exact (ih _ h3).mpr h
theorem count_below (K : Nat) : ∀ N, ((List.range N).filter (fun e => decide (e < K))).length = min K N
  | 0 => by simp
  | N + 1 => by
    rw [List.range_succ, List.filter_append, List.length_append, count_below K N]
    by_cases h : N < K
    · simp [h]; omega
    · simp [h]; omega
/-- Sharp at every n: the construction keeps exactly ⌊N/2^n⌋ starting states. -/
theorem U0_sharp (N n : Nat) : cnt (U0 N) N n = N / 2 ^ n := by
  have p := Nat.pos_pow_of_pos n (show 0 < 2 by decide)
  unfold cnt
  rw [show (List.range N).filter (inS (U0 N) n) = (List.range N).filter (fun e => decide (e < N / 2 ^ n)) from
    List.filter_congr fun e he => by
      have he' := List.mem_range.mp he
      apply Bool.eq_iff_iff.mpr
      rw [U0_survives N n e he', decide_eq_true_eq]
      show 2 ^ n * (e + 1) ≤ N ↔ e + 1 ≤ N / 2 ^ n
      rw [Nat.le_div_iff_mul_le p, Nat.mul_comm]]
  rw [count_below]; exact Nat.min_eq_left (Nat.div_le_self _ _)
end ResetLifetime

/-! ## 68. The Directional Preparation Theorem (same file, line 33): for N = 2^k the forward device (row 86's
    construction) and its inverse, the backward device, each accept 2^(k−n) preparations for n ≤ k rounds, and exactly
    2^max(k−2n, 0) preparations work in both directions. -/
namespace Directional
open ResetLifetime
/-- The backward device: the inverse step. Input q enters at the top bit; the lowest bit leaves. -/
def V0 (k : Nat) (q : Bool) (r : Nat) : Bool × Nat := (decide (r % 2 = 1), q.toNat * 2 ^ (k - 1) + r / 2)
theorem mod_two_mul (r P : Nat) (hP : 0 < P) : r % (2 * P) = 0 ↔ r % 2 = 0 ∧ (r / 2) % P = 0 := by
  have hr : r = 2 * (r / 2) + r % 2 := (Nat.div_add_mod r 2).symm
  have ht : r % 2 < 2 := Nat.mod_lt _ (by decide)
  constructor
  · intro h
    have h2 : r % 2 = 0 := by
      have := Nat.mod_mod_of_dvd r (Nat.dvd_mul_right 2 P); rw [h, Nat.zero_mod] at this; exact this.symm
    refine ⟨h2, ?_⟩
    rw [hr, h2, Nat.add_zero, Nat.mul_mod_mul_left] at h; omega
  · intro ⟨h2, h3⟩
    rw [hr, h2, Nat.add_zero, Nat.mul_mod_mul_left, h3]
/-- The backward device survives n ≤ k rounds from r < 2^k exactly when the n lowest bits of r are 0. -/
theorem V0_survives (k : Nat) : ∀ n r, n ≤ k → r < 2 ^ k → (inS (V0 k) n r = true ↔ r % 2 ^ n = 0) := by
  intro n
  induction n with
  | zero => intro r _ _; simp [inS, Nat.mod_one]
  | succ n ih =>
    intro r hn hr
    have hk1 : 2 ^ n ∣ 2 ^ (k - 1) := Nat.pow_dvd_pow 2 (by omega)
    have top : 2 ^ (k - 1) + r / 2 < 2 ^ k := by
      have : 2 ^ k = 2 * 2 ^ (k - 1) := by rw [← Nat.pow_succ']; congr 1; omega
      omega
    have low : r / 2 < 2 ^ k := by omega
    simp only [inS, V0, Bool.toNat_false, Bool.toNat_true, Nat.zero_mul, Nat.one_mul, Nat.zero_add,
      Bool.and_eq_true, Bool.not_eq_true', decide_eq_false_iff_not]
    rw [ih _ (by omega) low, ih _ (by omega) top]
    rw [show 2 ^ (n + 1) = 2 * 2 ^ n from by rw [Nat.pow_succ, Nat.mul_comm],
      mod_two_mul r _ (Nat.pos_pow_of_pos n (by decide))]
    have shift : (2 ^ (k - 1) + r / 2) % 2 ^ n = (r / 2) % 2 ^ n := by
      rw [Nat.add_mod, Nat.mod_eq_zero_of_dvd hk1, Nat.zero_add, Nat.mod_mod]
    rw [shift]
    constructor
    · intro ⟨⟨h1, h2⟩, _⟩; exact ⟨by omega, h2⟩
    · intro ⟨h1, h2⟩; exact ⟨⟨by omega, h2⟩, ⟨by omega, h2⟩⟩

theorem V0_maps (k : Nat) (hk : 1 ≤ k) (q : Bool) (r : Nat) (hr : r < 2 ^ k) : (V0 k q r).2 < 2 ^ k := by
  have e : 2 ^ k = 2 * 2 ^ (k - 1) := by rw [← Nat.pow_succ']; congr 1; omega
  show q.toNat * 2 ^ (k - 1) + r / 2 < 2 ^ k
  cases q <;> simp <;> omega
theorem V0_inj (k : Nat) (hk : 1 ≤ k) (q : Bool) (r : Nat) (q' : Bool) (r' : Nat) (hr : r < 2 ^ k) (hr' : r' < 2 ^ k)
    (h : V0 k q r = V0 k q' r') : q = q' ∧ r = r' := by
  have e : 2 ^ k = 2 * 2 ^ (k - 1) := by rw [← Nat.pow_succ']; congr 1; omega
  simp only [V0, Prod.mk.injEq, decide_eq_decide] at h
  obtain ⟨h1, h2⟩ := h
  have d1 := Nat.div_add_mod r 2; have d2 := Nat.div_add_mod r' 2
  cases q <;> cases q' <;> simp at h2 <;> refine ⟨by first | rfl | omega, by omega⟩
/-- The forward device survives n ≤ k rounds from e exactly when e < 2^(k − n): its n top bits are 0. -/
theorem U0_survives_pow (k n e : Nat) (hn : n ≤ k) (he : e < 2 ^ k) :
    inS (U0 (2 ^ k)) n e = true ↔ e < 2 ^ (k - n) := by
  rw [U0_survives _ n e he]
  have split : 2 ^ k = 2 ^ n * 2 ^ (k - n) := by rw [← Nat.pow_add]; congr 1; omega
  rw [split]
  have p := Nat.pos_pow_of_pos n (show 0 < 2 by decide)
  constructor
  · intro h; exact Nat.le_of_mul_le_mul_left h p
  · intro h; exact Nat.mul_le_mul_left _ h
theorem block (P Q : Nat) (hP : 0 < P) (hQ : ((List.range (P * Q)).filter (fun r => decide (r % P = 0))).length = Q) :
    ∀ j, j ≤ P → ((List.range (P * Q + j)).filter (fun r => decide (r % P = 0))).length = Q + (if j = 0 then 0 else 1)
  | 0, _ => by simpa using hQ
  | j + 1, hj => by
    rw [show P * Q + (j + 1) = (P * Q + j) + 1 by omega, List.range_succ, List.filter_append, List.length_append,
      block P Q hP hQ j (by omega)]
    have m : (P * Q + j) % P = j := by
      rw [Nat.add_comm, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]
    by_cases j0 : j = 0
    · subst j0; simp [m]
    · simp [m, j0]
/-- Multiples of P below P·Q number Q. -/
theorem multiples (P : Nat) (hP : 0 < P) : ∀ Q, ((List.range (P * Q)).filter (fun r => decide (r % P = 0))).length = Q
  | 0 => by simp
  | Q + 1 => by
    have := block P Q hP (multiples P hP Q) P (Nat.le_refl P)
    rw [show P * (Q + 1) = P * Q + P by rw [Nat.mul_succ]]
    rw [this]; simp; omega
theorem restrict (K : Nat) (p : Nat → Bool) : ∀ d,
    ((List.range (K + d)).filter (fun e => decide (e < K) && p e)).length = ((List.range K).filter p).length
  | 0 => by
    rw [Nat.add_zero]; congr 1; apply List.filter_congr; intro e he
    have := List.mem_range.mp he; simp [this]
  | d + 1 => by
    rw [show K + (d + 1) = (K + d) + 1 by omega, List.range_succ, List.filter_append, List.length_append, restrict K p d]
    simp; intro h; omega
/-- The backward device also accepts exactly 2^(k − n) preparations. -/
theorem V0_count (k n : Nat) (hk : 1 ≤ k) (hn : n ≤ k) : cnt (V0 k) (2 ^ k) n = 2 ^ (k - n) := by
  unfold cnt
  have split : 2 ^ k = 2 ^ n * 2 ^ (k - n) := by rw [← Nat.pow_add]; congr 1; omega
  rw [List.filter_congr (q := fun r => decide (r % 2 ^ n = 0)) (fun r hr => by
    apply Bool.eq_iff_iff.mpr; rw [V0_survives k n r hn (List.mem_range.mp hr), decide_eq_true_eq])]
  rw [split]; exact multiples _ (Nat.pos_pow_of_pos n (by decide)) _
/-- And the forward device: 2^(k − n). -/
theorem U0_count (k n : Nat) (hn : n ≤ k) : cnt (U0 (2 ^ k)) (2 ^ k) n = 2 ^ (k - n) := by
  rw [U0_sharp, Nat.pow_div hn (by decide)]
/-- Exactly 2^max(k − 2n, 0) preparations work in both directions. -/
theorem both_count (k n : Nat) (hk : 1 ≤ k) (hn : n ≤ k) :
    ((List.range (2 ^ k)).filter (fun e => inS (U0 (2 ^ k)) n e && inS (V0 k) n e)).length =
      2 ^ (k - 2 * n) := by
  have p := Nat.pos_pow_of_pos n (show 0 < 2 by decide)
  have split : 2 ^ k = 2 ^ (k - n) + (2 ^ k - 2 ^ (k - n)) := by
    have : 2 ^ (k - n) ≤ 2 ^ k := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  rw [List.filter_congr (q := fun e => decide (e < 2 ^ (k - n)) && decide (e % 2 ^ n = 0)) (fun e he => by
    have he' := List.mem_range.mp he
    apply Bool.eq_iff_iff.mpr
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    rw [U0_survives_pow k n e hn he', V0_survives k n e hn he'])]
  rw [split, restrict]
  by_cases h2 : 2 * n ≤ k
  · rw [show 2 ^ (k - n) = 2 ^ n * 2 ^ (k - 2 * n) by rw [← Nat.pow_add]; congr 1; omega]
    exact multiples _ p _
  · have small : 2 ^ (k - n) ≤ 2 ^ n := Nat.pow_le_pow_right (by decide) (by omega)
    have pos := Nat.pos_pow_of_pos (k - n) (show 0 < 2 by decide)
    have := block (2 ^ n) 0 p (by simp) (2 ^ (k - n)) small
    rw [Nat.mul_zero, Nat.zero_add] at this
    rw [this, show k - 2 * n = 0 by omega]; simp; omega
/-- Beyond k rounds the forward device keeps no preparation. -/
theorem U0_beyond (k n : Nat) (hn : k < n) : cnt (U0 (2 ^ k)) (2 ^ k) n = 0 := by
  rw [U0_sharp]; apply Nat.div_eq_of_lt
  have h1 : 2 ^ k < 2 ^ (k + 1) := by rw [Nat.pow_succ]; have := Nat.pos_pow_of_pos k (show 0 < 2 by decide); omega
  exact Nat.lt_of_lt_of_le h1 (Nat.pow_le_pow_right (by decide) hn)
end Directional

end ObeliskChain
