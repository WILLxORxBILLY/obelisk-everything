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

end ObeliskChain
