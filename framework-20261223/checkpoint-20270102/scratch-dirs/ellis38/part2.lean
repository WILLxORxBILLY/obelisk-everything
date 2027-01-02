/-! ## The new part. Two starts, S and S', and a map φ between their items. -/
variable {S' V' : Type*} [AddCommGroup V'] [Module (ZMod 2) V'] {B' : V' →ₗ[ZMod 2] V' →ₗ[ZMod 2] ZMod 2} {m' : S' → V'}
/-- the same derivation, with other start items -/
def re (φ : S → S') : D S → D S' | .item s => .item (φ s) | .fire u v => .fire (re φ u) (re φ v)
/-- the two starts agree on the items of A -/
def Agree (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (B' : V' →ₗ[ZMod 2] V' →ₗ[ZMod 2] ZMod 2) (m' : S' → V') (φ : S → S') (A : Set S) : Prop := ∀ s ∈ A, ∀ t ∈ A, B (m s) (m t) = B' (m' (φ s)) (m' (φ t))
def In (A : Set S) (w : D S) : Prop := ∀ s, From s w → s ∈ A
theorem same_table (φ : S → S') (A : Set S) (h : Agree B m B' m' φ A) (u v : D S) (hu : In A u) (hv : In A v) : B (mean m u) (mean m v) = B' (mean m' (re φ u)) (mean m' (re φ v)) := by
  induction u with
  | item s =>
    induction v with
    | item t => exact h s (hu s rfl) t (hv t rfl)
    | fire x y ix iy => simp only [re, mean, map_add] at *; rw [ix (fun s h => hv s (Or.inl h)), iy (fun s h => hv s (Or.inr h))]
  | fire x y ix iy => simp only [re, mean, map_add, LinearMap.add_apply]; rw [ix (fun s h => hu s (Or.inl h)), iy (fun s h => hu s (Or.inr h))]
theorem re_world (φ : S → S') (A : Set S) (h : Agree B m B' m' φ A) (n : ℕ) (w : D S) (hw : In A w) (i : w ∈ World B m n) : re φ w ∈ World B' m' n := by
  obtain ⟨a, b⟩ := i
  have d : ∀ w : D S, depth (re φ w) = depth w := by intro w; induction w with
    | item s => rfl
    | fire u v iu iv => simp only [re, depth, iu, iv]
  refine ⟨?_, by rw [d]; exact b⟩
  clear b; induction w with
  | item s => trivial
  | fire u v iu iv =>
    have hu : In A u := fun s h => hw s (Or.inl h); have hv : In A v := fun s h => hw s (Or.inr h)
    exact ⟨iu hu a.1, iv hv a.2.1, by rw [← same_table φ A h u v hu hv]; exact a.2.2⟩
/-- the items within reach: F counts steps from a, perhaps in several directions -/
def Reach {ι : Type*} (F : ι → S → ℕ) (n L : ℕ) : Set S := {s | ∀ i, F i s + 1 ≤ (L + 1) * 2 ^ n}
/-- **1. What lies within reach is all that a reader has.** Let two starts agree on the items within (L + 1) 2^n steps of a. Then, at depth n, whatever lies within L links of a in the first lies as many links from φ a in the second, made in the same way. -/
theorem same_within_reach {ι : Type*} (F : ι → S → ℕ) (hF : ∀ i, Counts B m (F i)) (a : S) (Fa : ∀ i, F i a = 0) (φ : S → S') (n L : ℕ) (h : Agree B m B' m' φ (Reach F n L)) (k : ℕ) (hk : k ≤ L) (v : D S)
    (w : Way (linked B m) (World B m n) k (.item a) v) : In (Reach F n L) v ∧ Way (linked B' m') (World B' m' n) k (.item (φ a)) (re φ v) := by
  have inside : ∀ k v, k ≤ L → Way (linked B m) (World B m n) k (.item a) v → In (Reach F n L) v := by
    intro k v hk w s hs i
    have := (not_nearer (F i) (hF i) n k _ _ w a s rfl hs).2; rw [Fa i, zero_add] at this
    exact this.trans (Nat.mul_le_mul_right _ (by omega))
  refine ⟨inside k v hk w, ?_⟩
  generalize e : (D.item a) = u at w
  induction w with
  | stay x => subst e; exact .stay (re_world φ _ h n (.item a) (inside 0 _ (Nat.zero_le _) (.stay x)) x)
  | @step k u v w p x l ih =>
    subst e
    have iv := inside k v (by omega) p; have iw := inside (k + 1) w hk (.step p x l)
    exact .step (ih (by omega) rfl) (re_world φ _ h n w iw x) (by unfold linked; rw [← same_table φ _ h v w iv iw]; exact l)
/-- and two things within reach compare in the first start as they do in the second -/
theorem same_comparisons {ι : Type*} (F : ι → S → ℕ) (φ : S → S') (n L : ℕ) (h : Agree B m B' m' φ (Reach F n L)) (u v : D S) (hu : In (Reach F n L) u) (hv : In (Reach F n L) v) : linked B m u v ↔ linked B' m' (re φ u) (re φ v) := by
  unfold linked; rw [same_table φ _ h u v hu hv]
/-! ## Closed or endless. The net of k dimensions, once with whole numbers and once with whole numbers around a circle of N. -/
/-- neighbours: one coordinate differs by one, and the others are the same -/
def Near {k : ℕ} {K : Type*} [Ring K] (x y : Fin k → K) : Prop := ∃ i, (y i = x i + 1 ∨ x i = y i + 1) ∧ ∀ j, j ≠ i → x j = y j
theorem round_is_straight (N ρ : ℕ) (big : 2 * ρ + 1 < N) (a b : ℤ) (ha : a.natAbs ≤ ρ) (hb : b.natAbs ≤ ρ) (c : ℤ) (hc : c.natAbs ≤ 1) : ((b : ZMod N) = (a : ZMod N) + (c : ZMod N)) ↔ b = a + c := by
  constructor
  · intro h
    have d : (N : ℤ) ∣ (b - (a + c)) := by
      rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]; push_cast; rw [h]; ring
    have := Int.eq_zero_of_abs_lt_dvd d (by rw [abs_lt]; omega)
    omega
  · rintro rfl; push_cast; rfl
theorem near_agree {k : ℕ} (N ρ : ℕ) (big : 2 * ρ + 1 < N) (x y : Fin k → ℤ) (hx : ∀ i, (x i).natAbs ≤ ρ) (hy : ∀ i, (y i).natAbs ≤ ρ) :
    Near x y ↔ Near (fun i => ((x i : ℤ) : ZMod N)) (fun i => ((y i : ℤ) : ZMod N)) := by
  have one : ∀ i, (((y i : ℤ) : ZMod N) = ((x i : ℤ) : ZMod N) + 1 ↔ y i = x i + 1) := fun i => by have := round_is_straight N ρ big (x i) (y i) (hx i) (hy i) 1 (by decide); simpa using this
  have two : ∀ i, (((x i : ℤ) : ZMod N) = ((y i : ℤ) : ZMod N) + 1 ↔ x i = y i + 1) := fun i => by have := round_is_straight N ρ big (y i) (x i) (hy i) (hx i) 1 (by decide); simpa using this
  have eq : ∀ i, (((x i : ℤ) : ZMod N) = ((y i : ℤ) : ZMod N) ↔ x i = y i) := fun i => by have := round_is_straight N ρ big (y i) (x i) (hy i) (hx i) 0 (by decide); simpa using this
  constructor
  · rintro ⟨i, h, r⟩; exact ⟨i, h.imp (one i).2 (two i).2, fun j hj => (eq j).2 (r j hj)⟩
  · rintro ⟨i, h, r⟩; exact ⟨i, h.imp (one i).1 (two i).1, fun j hj => (eq j).1 (r j hj)⟩
/-- **2. That space has no end can never be seen.** The endless net of k dimensions and the closed one, N around. As long as 2 (L + 1) 2^n ≤ N, all that lies within L links of a place at depth n is the same in both: the same things, made in the same way, as many links away. (a) From the endless net to the closed one. (b) From the closed one to the endless one, and there and back is the same thing. -/
theorem endless_is_never_seen {k : ℕ} (N n L : ℕ) (big : 2 * ((L + 1) * 2 ^ n) ≤ N)
    (p : (Fin k → ℤ) → V) (hB : ∀ x y, B (p x) (p y) = 1 ↔ Near x y) (p' : (Fin k → ZMod N) → V') (hB' : ∀ x y, B' (p' x) (p' y) = 1 ↔ Near x y) :
    let φ : (Fin k → ℤ) → (Fin k → ZMod N) := fun x i => ((x i : ℤ) : ZMod N)
    let ψ : (Fin k → ZMod N) → (Fin k → ℤ) := fun x i => (x i).valMinAbs
    (∀ j ≤ L, ∀ v, Way (linked B p) (World B p n) j (.item 0) v → Way (linked B' p') (World B' p' n) j (.item (φ 0)) (re φ v)) ∧
    (∀ j ≤ L, ∀ v, Way (linked B' p') (World B' p' n) j (.item 0) v → Way (linked B p) (World B p n) j (.item (ψ 0)) (re ψ v) ∧ re φ (re ψ v) = v) := by
  intro φ ψ
  have pos : 1 ≤ (L + 1) * 2 ^ n := Nat.mul_pos (Nat.succ_pos _) (Nat.pos_of_ne_zero (by positivity))
  have : NeZero N := ⟨by omega⟩
  have eq2 : ∀ a b : ZMod 2, (a = 1 ↔ b = 1) → a = b := by decide
  have back : ∀ x, φ (ψ x) = x := fun x => funext fun i => ZMod.coe_valMinAbs (x i)
  constructor
  · intro j hj v w
    refine (same_within_reach (F := fun i (x : Fin k → ℤ) => (x i).natAbs) ?_ 0 (fun i => rfl) φ n L ?_ j hj v w).2
    · intro i x y h; obtain ⟨l, c, r⟩ := (hB x y).1 h
      by_cases e : i = l
      · subst e; dsimp only; omega
      · have := r i e; dsimp only; omega
    · intro x hx y hy
      refine eq2 _ _ ((hB x y).trans ((near_agree N ((L + 1) * 2 ^ n - 1) (by omega) x y ?_ ?_).trans (hB' _ _).symm))
      · intro i; have := hx i; dsimp only at this; omega
      · intro i; have := hy i; dsimp only at this; omega
  · intro j hj v w
    refine ⟨(same_within_reach (F := fun i (x : Fin k → ZMod N) => (x i).valMinAbs.natAbs) ?_ 0 (fun i => by simp) ψ n L ?_ j hj v w).2, ?_⟩
    · intro i x y h; obtain ⟨l, c, r⟩ := (hB' x y).1 h
      have st : ∀ a : ZMod N, (a + 1).valMinAbs.natAbs ≤ a.valMinAbs.natAbs + 1 ∧ a.valMinAbs.natAbs ≤ (a + 1).valMinAbs.natAbs + 1 := by
        intro a
        have small1 : ∀ c : ℤ, ((c : ℤ) : ZMod N).valMinAbs.natAbs ≤ c.natAbs := by
          intro c; exact ZMod.natAbs_min_of_le_div_two N _ c (ZMod.coe_valMinAbs _) (ZMod.natAbs_valMinAbs_le _)
        constructor
        · have := small1 (a.valMinAbs + 1); push_cast at this; omega
        · have := small1 ((a + 1).valMinAbs - 1); push_cast at this; rw [add_sub_cancel_right] at this; omega
      by_cases e : i = l
      · subst e; dsimp only; rcases c with c | c
        · rw [c]; exact ⟨(st (x i)).2, (st (x i)).1⟩
        · rw [c]; exact ⟨(st (y i)).1, (st (y i)).2⟩
      · dsimp only; rw [r i e]; omega
    · intro x hx y hy
      refine eq2 _ _ ((hB' x y).trans (Iff.trans ?_ (hB _ _).symm))
      have := near_agree N ((L + 1) * 2 ^ n - 1) (by omega) (ψ x) (ψ y) (fun i => by have := hx i; dsimp only at this; show (x i).valMinAbs.natAbs ≤ _; omega) (fun i => by have := hy i; dsimp only at this; show (y i).valMinAbs.natAbs ≤ _; omega)
      rw [this]; have a := back x; have b := back y; simp only [φ] at a b; rw [a, b]
    · clear w; induction v with
      | item s => simp only [re]; rw [back]
      | fire u v iu iv => simp only [re]; rw [iu, iv]
/-- **3. That space is closed can be seen, in the end.** If two items are at most P steps apart and 2^n is P or more, they are at most 3 links apart at depth n. -/
theorem closed_shows (x : ℕ → S) (d P n : ℕ) (hd : 1 ≤ d) (hr : Row B m x (d + 1)) (all : d ≤ P) (late : P ≤ 2 ^ n) : ∃ k ≤ 3, Way (linked B m) (World B m n) k (.item (x 0)) (.item (x d)) := by
  obtain ⟨k, b, w⟩ := not_farther_any x d n hd hr
  refine ⟨k, ?_, w⟩
  have pos : 0 < 2 ^ n := Nat.pos_of_ne_zero (by positivity)
  exact Nat.le_of_mul_le_mul_right (by omega : k * 2 ^ n ≤ 3 * 2 ^ n) pos
/-- **4. What distances tell of a start is how it grows.** f counts the steps from a. Whatever start item is within L links at depth n was within (L + 1) 2^n - 1 steps; and whatever was within (L - 2) 2^n steps is within L links. -/
theorem reads_growth (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (f : S → ℕ) (x : ℕ → S) (d n L : ℕ) (hd : 1 ≤ d) (hx : Shortest B m f x d) :
    (∀ k ≤ L, Way (linked B m) (World B m n) k (.item (x 0)) (.item (x d)) → d + 1 ≤ (L + 1) * 2 ^ n) ∧
    (d + 2 * 2 ^ n ≤ L * 2 ^ n → ∃ k ≤ L, Way (linked B m) (World B m n) k (.item (x 0)) (.item (x d))) := by
  have x0 := hx.2.1 0 (Nat.zero_le _); have xd := hx.2.1 d le_rfl
  constructor
  · intro k hk w; have := (not_nearer f hx.1 n k _ _ w (x 0) (x d) rfl rfl).2; rw [x0, xd, zero_add] at this
    exact this.trans (Nat.mul_le_mul_right _ (by omega))
  · intro h; obtain ⟨k, b, w⟩ := not_farther_any x d n hd (shortest_row self sym f x d hx)
    exact ⟨k, Nat.le_of_mul_le_mul_right (b.trans h) (Nat.pos_of_ne_zero (by positivity)), w⟩
end Large
