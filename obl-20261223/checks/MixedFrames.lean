/- Agent-written, 2026-12-28. Step 26, the mixed half: no full frame from five wires on, even with axes mixed from charges
with amounts (README, "No full frame from five wires on"). Over any ordered commutative ring, so for the real numbers too.
Core Lean only. A frame on D amounts: k tables A 0, ..., A (k-1), each symmetric, each a question (A A = the plain table),
every two other (A B = - B A). Full: for every state f, the squares of the leans fᵀ A f add up to (fᵀ f)². Step 1
(frame_count): a full frame of k ≥ 2 axes has 2 k = D + 2. Step 2 (frame_room): k mutually other axes have 2^(k-1) ≤ D D, by
the products over the subsets of the first k - 1 axes, which are at right angles (ortho), and Bessel's inequality entry by
entry (bessel_entry). Together (no_full_frame): with D = 2^n, n ≥ 5 is impossible. one_wire_frame shows the hypotheses can
hold: X and Z on one wire are a full frame. -/
open Lean.Grind
set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.deprecated false
set_option linter.unusedSimpArgs false
namespace Mixed
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
/-! Counting numbers in R: nr n = 1 + ... + 1 -/
def nr : Nat → R
  | 0 => 0
  | n + 1 => nr n + 1
theorem nr_add (a b : Nat) : (nr (a + b) : R) = nr a + nr b := by
  induction b with
  | zero => simp only [nr, Nat.add_zero]; grind
  | succ b ih => rw [show a + (b + 1) = (a + b) + 1 by omega]; simp only [nr]; rw [ih]; grind
theorem nr_mul (a b : Nat) : (nr (a * b) : R) = nr a * nr b := by
  induction b with
  | zero => simp only [nr, Nat.mul_zero]; grind
  | succ b ih => rw [Nat.mul_succ, nr_add, ih]; simp only [nr]; grind
theorem nr_nonneg (a : Nat) : (0 : R) ≤ nr a := by
  induction a with
  | zero => simp only [nr]; grind
  | succ a ih => simp only [nr]; have := OrderedRing.zero_lt_one (R := R); grind
theorem nr_lt (a b : Nat) (h : a < b) : (nr a : R) < nr b := by
  obtain ⟨c, rfl⟩ : ∃ c, b = a + (c + 1) := ⟨b - a - 1, by omega⟩
  rw [nr_add]; simp only [nr]; have := nr_nonneg (R := R) c; have := OrderedRing.zero_lt_one (R := R); grind
theorem nr_le_iff (a b : Nat) : (nr a : R) ≤ nr b ↔ a ≤ b := by
  constructor
  · intro h; apply Classical.byContradiction; intro hn; have := nr_lt (R := R) b a (by omega); grind
  · intro h; by_cases e : a = b
    · subst e; grind
    · have := nr_lt (R := R) a b (by omega); grind
theorem nr_inj (a b : Nat) (h : (nr a : R) = nr b) : a = b := by
  have := (nr_le_iff (R := R) a b).1 (by grind); have := (nr_le_iff (R := R) b a).1 (by grind); omega
/-! Finite sums -/
def S : Nat → (Nat → R) → R
  | 0, _ => 0
  | n + 1, f => S n f + f n
theorem S_congr (n : Nat) (f g : Nat → R) (h : ∀ i, i < n → f i = g i) : S n f = S n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [S]; rw [ih (fun i hi => h i (by omega)), h n (by omega)]
theorem S_add (n : Nat) (f g : Nat → R) : S n (fun i => f i + g i) = S n f + S n g := by
  induction n with
  | zero => simp only [S]; grind
  | succ n ih => simp only [S]; rw [ih]; grind
theorem S_smul (n : Nat) (c : R) (f : Nat → R) : S n (fun i => c * f i) = c * S n f := by
  induction n with
  | zero => simp only [S]; grind
  | succ n ih => simp only [S]; rw [ih]; grind
theorem S_neg (n : Nat) (f : Nat → R) : S n (fun i => - f i) = - S n f := by
  induction n with
  | zero => simp only [S]; grind
  | succ n ih => simp only [S]; rw [ih]; grind
theorem S_zero (n : Nat) : S n (fun _ => (0 : R)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [S]; rw [ih]; grind
theorem S_const (n : Nat) (c : R) : S n (fun _ => c) = nr n * c := by
  induction n with
  | zero => simp only [S, nr]; grind
  | succ n ih => simp only [S, nr]; rw [ih]; grind
theorem S_swap (n m : Nat) (f : Nat → Nat → R) : S n (fun i => S m (fun j => f i j)) = S m (fun j => S n (fun i => f i j)) := by
  induction n with
  | zero => simp only [S]; rw [S_zero]
  | succ n ih => simp only [S]; rw [ih, ← S_add]
theorem S_nonneg (n : Nat) (f : Nat → R) (h : ∀ i, i < n → 0 ≤ f i) : 0 ≤ S n f := by
  induction n with
  | zero => simp only [S]; grind
  | succ n ih => simp only [S]; have := ih (fun i hi => h i (by omega)); have := h n (by omega); grind
theorem S_le (n : Nat) (f g : Nat → R) (h : ∀ i, i < n → f i ≤ g i) : S n f ≤ S n g := by
  have := S_nonneg n (fun i => g i - f i) (fun i hi => by have := h i hi; grind)
  have e : S n (fun i => g i - f i) = S n g - S n f := by
    rw [show (fun i => g i - f i) = (fun i => g i + - f i) by funext i; grind, S_add, S_neg]; grind
  grind
/-- A sum with one term picked out -/
theorem S_delta (n a : Nat) (f : Nat → R) (ha : a < n) : S n (fun i => (if i = a then (1 : R) else 0) * f i) = f a := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [S]
    by_cases h : a = n
    · subst h
      rw [S_congr _ _ (fun _ => 0) (fun i hi => by rw [if_neg (by omega)]; grind), S_zero, if_pos rfl]; grind
    · rw [ih (by omega), if_neg (Ne.symm h)]; grind
theorem S_delta' (n a : Nat) (f : Nat → R) (ha : a < n) : S n (fun i => f i * (if i = a then (1 : R) else 0)) = f a := by
  rw [S_congr _ _ (fun i => (if i = a then (1 : R) else 0) * f i) (fun i _ => by grind), S_delta n a f ha]
theorem S_split2 (n m : Nat) (f : Nat → Nat → R) : S n (fun i => S m (fun j => f i j)) = S n (fun i => S m (fun j => f i j)) := rfl
/-! Matrices of size D, as tables Nat → Nat → R; only entries below D count -/
abbrev Mat (R : Type) := Nat → Nat → R
def one : Mat R := fun a b => if a = b then 1 else 0
def mul (D : Nat) (X Y : Mat R) : Mat R := fun a b => S D (fun c => X a c * Y c b)
def tr (D : Nat) (X : Mat R) : R := S D (fun a => X a a)
def tp (X : Mat R) : Mat R := fun a b => X b a
def smul (c : R) (X : Mat R) : Mat R := fun a b => c * X a b
/-- Equal on the D × D table -/
def meq (D : Nat) (X Y : Mat R) : Prop := ∀ a b, a < D → b < D → X a b = Y a b
theorem meq_refl (D : Nat) (X : Mat R) : meq D X X := fun _ _ _ _ => rfl
theorem meq_symm {D : Nat} {X Y : Mat R} (h : meq D X Y) : meq D Y X := fun a b ha hb => (h a b ha hb).symm
theorem meq_trans {D : Nat} {X Y Z : Mat R} (h1 : meq D X Y) (h2 : meq D Y Z) : meq D X Z :=
  fun a b ha hb => (h1 a b ha hb).trans (h2 a b ha hb)
theorem mul_assoc' (D : Nat) (X Y Z : Mat R) : mul D (mul D X Y) Z = mul D X (mul D Y Z) := by
  funext a b; simp only [mul]
  rw [S_congr D (fun c => S D (fun e => X a e * Y e c) * Z c b) (fun c => S D (fun e => X a e * Y e c * Z c b))
    (fun c _ => by rw [show S D (fun e => X a e * Y e c) * Z c b = Z c b * S D (fun e => X a e * Y e c) by grind, ← S_smul]
                   apply S_congr; intro e _; grind)]
  rw [S_swap]; apply S_congr; intro e _
  rw [show (fun c => X a e * Y e c * Z c b) = (fun c => X a e * (Y e c * Z c b)) by funext c; grind, S_smul]
theorem one_mul' (D : Nat) (X : Mat R) : meq D (mul D one X) X := by
  intro a b ha hb; simp only [mul, one]
  rw [S_congr _ _ (fun c => (if c = a then (1 : R) else 0) * X c b) (fun c _ => by by_cases h : a = c <;> simp [h] <;> grind),
    S_delta D a _ ha]
theorem mul_one' (D : Nat) (X : Mat R) : meq D (mul D X one) X := by
  intro a b ha hb; simp only [mul, one]
  rw [S_congr _ _ (fun c => X a c * (if c = b then (1 : R) else 0)) (fun c _ => by by_cases h : c = b <;> simp [h]),
    S_delta' D b _ hb]
theorem mul_congr (D : Nat) {X X' Y Y' : Mat R} (hX : meq D X X') (hY : meq D Y Y') : meq D (mul D X Y) (mul D X' Y') := by
  intro a b ha hb; simp only [mul]; apply S_congr; intro c hc; rw [hX a c ha hc, hY c b hc hb]
theorem tr_congr (D : Nat) {X Y : Mat R} (h : meq D X Y) : tr D X = tr D Y := by
  simp only [tr]; apply S_congr; intro a ha; exact h a a ha ha
theorem tr_comm (D : Nat) (X Y : Mat R) : tr D (mul D X Y) = tr D (mul D Y X) := by
  simp only [tr, mul]; rw [S_swap]; apply S_congr; intro a _; apply S_congr; intro c _; grind
theorem tr_one (D : Nat) : tr D (one : Mat R) = nr D := by
  simp only [tr, one]; rw [S_congr _ _ (fun _ => (1 : R)) (fun a _ => by simp), S_const]; grind
theorem tp_mul (D : Nat) (X Y : Mat R) : tp (mul D X Y) = mul D (tp Y) (tp X) := by
  funext a b; simp only [tp, mul]; apply S_congr; intro c _; grind
theorem smul_mul (D : Nat) (c : R) (X Y : Mat R) : mul D (smul c X) Y = smul c (mul D X Y) := by
  funext a b; simp only [mul, smul]; rw [← S_smul]; apply S_congr; intro e _; grind
theorem mul_smul (D : Nat) (c : R) (X Y : Mat R) : mul D X (smul c Y) = smul c (mul D X Y) := by
  funext a b; simp only [mul, smul]; rw [← S_smul]; apply S_congr; intro e _; grind
theorem tr_smul (D : Nat) (c : R) (X : Mat R) : tr D (smul c X) = c * tr D X := by simp only [tr, smul]; rw [S_smul]
theorem smul_smul (c d : R) (X : Mat R) : smul c (smul d X) = smul (c * d) X := by funext a b; simp only [smul]; grind
theorem smul_congr (D : Nat) (c : R) {X Y : Mat R} (h : meq D X Y) : meq D (smul c X) (smul c Y) := by
  intro a b ha hb; simp only [smul]; rw [h a b ha hb]
theorem smul_congr' {D : Nat} (c d : R) {X Y : Mat R} (hc : c = d) (h : meq D X Y) : meq D (smul c X) (smul d Y) := by
  subst hc; exact smul_congr D c h
/-! Step 1: fullness fixes the number of axes -/
/-- The lean of a state f on an axis X: fᵀ X g, and its size fᵀ f -/
def Bf (D : Nat) (X : Mat R) (f g : Nat → R) : R := S D (fun x => S D (fun y => f x * X x y * g y))
def nn (D : Nat) (f : Nat → R) : R := S D (fun x => f x * f x)
def e (a : Nat) : Nat → R := fun x => if x = a then 1 else 0
/-- **A frame**: k axes on D amounts. Each is a symmetric table, a question (its square is the plain table), every two
are other (A B = - B A), and the frame is full: for every state, the squares of the leans add up to the square of its size -/
structure Frame (D k : Nat) (A : Nat → Mat R) : Prop where
  sym : ∀ i, i < k → ∀ a b, a < D → b < D → A i a b = A i b a
  sq : ∀ i, i < k → meq D (mul D (A i) (A i)) one
  anti : ∀ i j, i < k → j < k → i ≠ j → meq D (mul D (A i) (A j)) (smul (-1) (mul D (A j) (A i)))
theorem Bf_e (D : Nat) (X : Mat R) (a b : Nat) (ha : a < D) (hb : b < D) : Bf D X (e a) (e b) = X a b := by
  simp only [Bf, e]
  rw [S_congr _ _ (fun x => (if x = a then (1 : R) else 0) * S D (fun y => X x y * (if y = b then (1 : R) else 0)))
    (fun x _ => by rw [← S_smul]; apply S_congr; intro y _; grind)]
  rw [S_delta D a _ ha, S_delta' D b _ hb]
theorem Bf_add_left (D : Nat) (X : Mat R) (f g h : Nat → R) (c : R) :
    Bf D X (fun x => f x + c * g x) h = Bf D X f h + c * Bf D X g h := by
  simp only [Bf]; rw [← S_smul, ← S_add]; apply S_congr; intro x _; rw [← S_smul, ← S_add]; apply S_congr; intro y _; grind
theorem Bf_add_right (D : Nat) (X : Mat R) (f g h : Nat → R) (c : R) :
    Bf D X f (fun y => g y + c * h y) = Bf D X f g + c * Bf D X f h := by
  simp only [Bf]; rw [← S_smul, ← S_add]; apply S_congr; intro x _; rw [← S_smul, ← S_add]; apply S_congr; intro y _; grind
theorem nn_e (D a : Nat) (ha : a < D) : nn D (e a) = (1 : R) := by
  simp only [nn, e]; rw [S_congr _ _ (fun x => (if x = a then (1 : R) else 0) * 1) (fun x _ => by by_cases h : x = a <;> simp [h] <;> grind),
    S_delta D a _ ha]
theorem nn_pair (D a b : Nat) (ha : a < D) (hb : b < D) (hab : a ≠ b) (c : R) (hc : c * c = 1) :
    nn D (fun x => e a x + c * e b x) = (1 + 1 : R) := by
  simp only [nn, e]
  rw [S_congr _ _ (fun x => (if x = a then (1 : R) else 0) * 1 + (if x = b then (1 : R) else 0) * (c * c))
    (fun x _ => by by_cases h1 : x = a <;> by_cases h2 : x = b <;> simp [h1, h2] <;> grind), S_add, S_delta D a _ ha,
    S_delta D b _ hb, hc]
/-- The two evaluations of fullness: at a single input, and at the sum and the difference of two -/
theorem lean_single (D k : Nat) (A : Nat → Mat R) (full : ∀ f : Nat → R, S k (fun i => Bf D (A i) f f * Bf D (A i) f f) = nn D f * nn D f)
    (a : Nat) (ha : a < D) : S k (fun i => A i a a * A i a a) = 1 := by
  have h := full (e a); rw [nn_e D a ha] at h
  have h' : S k (fun i => Bf D (A i) (e a) (e a) * Bf D (A i) (e a) (e a)) = S k (fun i => A i a a * A i a a) :=
    S_congr _ _ _ (fun i _ => by rw [Bf_e D (A i) a a ha ha])
  grind
theorem lean_pair (D k : Nat) (A : Nat → Mat R) (fr : Frame D k A)
    (full : ∀ f : Nat → R, S k (fun i => Bf D (A i) f f * Bf D (A i) f f) = nn D f * nn D f)
    (a b : Nat) (ha : a < D) (hb : b < D) :
    S k (fun i => A i a a * A i b b + (1 + 1) * (A i a b * A i a b)) = 1 + (if a = b then 1 + 1 else 0) := by
  by_cases hab : a = b
  · subst hab
    rw [S_congr _ _ (fun i => (1 + 1 + 1) * (A i a a * A i a a)) (fun i _ => by grind), S_smul, lean_single D k A full a ha]
    simp; grind
  · have bf : ∀ (c : R) (i : Nat), i < k → Bf D (A i) (fun x => e a x + c * e b x) (fun x => e a x + c * e b x)
        = A i a a + c * c * A i b b + (1 + 1) * c * A i a b := by
      intro c i hi
      rw [Bf_add_left, Bf_add_right, Bf_add_right, Bf_e D _ a a ha ha, Bf_e D _ a b ha hb, Bf_e D _ b a hb ha,
        Bf_e D _ b b hb hb, fr.sym i hi b a hb ha]; grind
    have p1 := full (fun x => e a x + 1 * e b x)
    have p2 := full (fun x => e a x + (-1) * e b x)
    rw [nn_pair D a b ha hb hab 1 (by grind)] at p1
    rw [nn_pair D a b ha hb hab (-1) (by grind)] at p2
    rw [S_congr _ _ _ (fun i hi => by rw [bf 1 i hi])] at p1
    rw [S_congr _ _ _ (fun i hi => by rw [bf (-1) i hi])] at p2
    have sa := lean_single D k A full a ha
    have sb := lean_single D k A full b hb
    have comb : S k (fun i => (1 + 1 + 1 + 1) * (A i a a * A i b b + (1 + 1) * (A i a b * A i a b))) =
        S k (fun i => (A i a a + 1 * 1 * A i b b + (1 + 1) * 1 * A i a b) * (A i a a + 1 * 1 * A i b b + (1 + 1) * 1 * A i a b))
        + S k (fun i => (A i a a + -1 * -1 * A i b b + (1 + 1) * -1 * A i a b) * (A i a a + -1 * -1 * A i b b + (1 + 1) * -1 * A i a b))
        + (-(1 + 1)) * S k (fun i => A i a a * A i a a) + (-(1 + 1)) * S k (fun i => A i b b * A i b b) := by
      rw [← S_smul, ← S_smul, ← S_add, ← S_add, ← S_add]; apply S_congr; intro i _; grind
    rw [S_smul, p1, p2, sa, sb] at comb
    rw [if_neg hab]; grind
theorem cancel_pos (c x y : R) (hc : 0 < c) (h : c * x = c * y) : x = y := by
  apply Classical.byContradiction; intro hn
  by_cases h1 : x < y
  · have := OrderedRing.mul_lt_mul_of_pos_left h1 hc; grind
  · have h2 : y < x := by grind
    have := OrderedRing.mul_lt_mul_of_pos_left h2 hc; grind
/-- **An axis other to another has no trace** (tr_zero): tr A = tr(B A B) = - tr A -/
theorem tr_zero (D k : Nat) (A : Nat → Mat R) (fr : Frame D k A) (i j : Nat) (hi : i < k) (hj : j < k) (hij : i ≠ j) :
    tr D (A i) = 0 := by
  have e1 : tr D (A i) = tr D (mul D (A i) (mul D (A j) (A j))) :=
    tr_congr D (meq_symm (meq_trans (mul_congr D (meq_refl D (A i)) (fr.sq j hj)) (mul_one' D (A i))))
  have e2 : tr D (mul D (A i) (mul D (A j) (A j))) = tr D (mul D (A j) (mul D (A i) (A j))) := by
    rw [← mul_assoc', tr_comm]
  have e3 : tr D (mul D (A j) (mul D (A i) (A j))) = - tr D (mul D (A i) (mul D (A j) (A j))) := by
    rw [← mul_assoc', tr_congr D (mul_congr D (fr.anti j i hj hi (Ne.symm hij)) (meq_refl D (A j))), smul_mul, tr_smul,
      mul_assoc']; grind
  have : (1 + 1 : R) * tr D (A i) = (1 + 1) * 0 := by grind
  exact cancel_pos _ _ _ (by have := OrderedRing.zero_lt_one (R := R); grind) this
theorem sumsq_tr (D k : Nat) (A : Nat → Mat R) (fr : Frame D k A) (i : Nat) (hi : i < k) :
    S D (fun a => S D (fun b => A i a b * A i a b)) = nr D := by
  rw [← tr_one (R := R) D, ← tr_congr D (fr.sq i hi)]; simp only [tr, mul]
  apply S_congr; intro a ha; apply S_congr; intro b hb; rw [fr.sym i hi b a hb ha]
/-- **Fullness fixes the number of axes** (frame_count): a full frame of k ≥ 2 axes on D amounts has 2 k = D + 2 -/
theorem frame_count (D k : Nat) (A : Nat → Mat R) (fr : Frame D k A)
    (full : ∀ f : Nat → R, S k (fun i => Bf D (A i) f f * Bf D (A i) f f) = nn D f * nn D f)
    (hk : 2 ≤ k) (hD : 1 ≤ D) : 2 * k = D + 2 := by
  have two : (0 : R) < 1 + 1 := by have := OrderedRing.zero_lt_one (R := R); grind
  -- every entry pair, summed
  have L : S D (fun a => S D (fun b => S k (fun i => A i a a * A i b b + (1 + 1) * (A i a b * A i a b)))) =
      S D (fun a => S D (fun b => 1 + (if a = b then (1 + 1 : R) else 0))) :=
    S_congr _ _ _ (fun a ha => S_congr _ _ _ (fun b hb => lean_pair D k A fr full a b ha hb))
  have rhs : S D (fun a => S D (fun b => 1 + (if a = b then (1 + 1 : R) else 0))) = nr D * (nr D + (1 + 1)) := by
    rw [S_congr _ _ (fun _ => nr D + (1 + 1)) (fun a ha => by
      rw [S_add, S_const, S_congr _ _ (fun b => (if b = a then (1 : R) else 0) * (1 + 1))
        (fun b _ => by by_cases h : b = a <;> simp [h, Eq.comm] <;> grind), S_delta D a _ ha]; grind), S_const]
  have lhs : S D (fun a => S D (fun b => S k (fun i => A i a a * A i b b + (1 + 1) * (A i a b * A i a b)))) =
      nr k * ((1 + 1) * nr D) := by
    rw [S_congr _ _ (fun a => S k (fun i => S D (fun b => A i a a * A i b b + (1 + 1) * (A i a b * A i a b))))
      (fun a _ => S_swap _ _ _), S_swap]
    rw [S_congr _ _ (fun _ => (1 + 1) * nr D) (fun i hi => by
      have hj : ∃ j, j < k ∧ j ≠ i := ⟨if i = 0 then 1 else 0, by split <;> omega, by split <;> omega⟩
      obtain ⟨j, hj, hji⟩ := hj
      have t0 := tr_zero D k A fr i j hi hj (Ne.symm hji)
      have sq := sumsq_tr D k A fr i hi
      rw [S_congr _ _ (fun a => A i a a * S D (fun b => A i b b) + (1 + 1) * S D (fun b => A i a b * A i a b))
        (fun a _ => by rw [S_add, S_smul, S_smul]), S_add, S_smul]
      simp only [tr] at t0; rw [t0, sq, S_congr _ _ (fun _ => (0 : R)) (fun a _ => by grind), S_zero]; grind), S_const]
  rw [lhs, rhs] at L
  have hDp : (0 : R) < nr D := by have := nr_lt (R := R) 0 D (by omega); simp only [nr] at this; exact this
  have c : (nr (2 * k) : R) = nr (D + 2) := by
    rw [nr_mul, nr_add]; simp only [nr]
    apply cancel_pos (nr D) _ _ hDp; grind
  exact nr_inj _ _ c
/-! Step 2: mutually other axes are limited by their room. Products of axes over lists of indices -/
def prodL (D : Nat) (A : Nat → Mat R) : List Nat → Mat R
  | [] => one
  | i :: l => mul D (A i) (prodL D A l)
theorem smul_one' (X : Mat R) : smul 1 X = X := by funext a b; simp only [smul]; grind
theorem tp_congr {D : Nat} {X Y : Mat R} (h : meq D X Y) : meq D (tp X) (tp Y) := fun a b ha hb => h b a hb ha
theorem tp_one (D : Nat) : meq D (tp (one : Mat R)) one := by
  intro a b _ _; simp only [tp, one]; by_cases h : a = b <;> simp [h, Eq.comm]
theorem prodL_single (D : Nat) (A : Nat → Mat R) (i : Nat) : meq D (prodL D A [i]) (A i) := by
  simp only [prodL]; exact mul_one' D (A i)
theorem prodL_append (D : Nat) (A : Nat → Mat R) (l1 l2 : List Nat) :
    meq D (prodL D A (l1 ++ l2)) (mul D (prodL D A l1) (prodL D A l2)) := by
  induction l1 with
  | nil => simp only [List.nil_append, prodL]; exact meq_symm (one_mul' D _)
  | cons i l1 ih =>
    simp only [List.cons_append, prodL]
    rw [mul_assoc']; exact mul_congr D (meq_refl D (A i)) ih
/-- Turning a product over reverses it -/
theorem tp_prodL (D k : Nat) (A : Nat → Mat R) (fr : Frame D k A) (l : List Nat) (hl : ∀ i, i ∈ l → i < k) :
    meq D (tp (prodL D A l)) (prodL D A l.reverse) := by
  induction l with
  | nil => exact tp_one D
  | cons i l ih =>
    simp only [prodL, tp_mul, List.reverse_cons]
    have hi : i < k := hl i List.mem_cons_self
    have hA : meq D (tp (A i)) (A i) := fun a b ha hb => fr.sym i hi b a hb ha
    exact meq_trans (mul_congr D (ih (fun j hj => hl j (List.mem_cons_of_mem i hj))) hA)
      (meq_symm (meq_trans (prodL_append D A l.reverse [i]) (mul_congr D (meq_refl D _) (prodL_single D A i))))
/-- A product and its reverse cancel -/
theorem prodL_cancel (D k : Nat) (A : Nat → Mat R) (fr : Frame D k A) (l : List Nat) (hl : ∀ i, i ∈ l → i < k) :
    meq D (prodL D A (l.reverse ++ l)) one := by
  induction l with
  | nil => exact meq_refl D _
  | cons x l ih =>
    have hx : x < k := hl x List.mem_cons_self
    have hl' : ∀ i, i ∈ l → i < k := fun j hj => hl j (List.mem_cons_of_mem x hj)
    simp only [List.reverse_cons, List.append_assoc, List.singleton_append]
    refine meq_trans (prodL_append D A l.reverse (x :: x :: l)) ?_
    have hxx : meq D (prodL D A (x :: x :: l)) (prodL D A l) := by
      simp only [prodL]; rw [← mul_assoc']
      exact meq_trans (mul_congr D (fr.sq x hx) (meq_refl D _)) (one_mul' D _)
    exact meq_trans (mul_congr D (meq_refl D _) hxx) (meq_trans (meq_symm (prodL_append D A l.reverse l)) (ih hl'))
/-- The sign an axis pays to cross a product: -1 for each other axis in it -/
def sg (i : Nat) : List Nat → R
  | [] => 1
  | j :: l => (if j = i then 1 else -1) * sg i l
/-- **An axis crosses a product** (push): A_i P = sg P A_i -/
theorem push (D k : Nat) (A : Nat → Mat R) (fr : Frame D k A) (i : Nat) (hi : i < k) (l : List Nat) (hl : ∀ j, j ∈ l → j < k) :
    meq D (mul D (A i) (prodL D A l)) (smul (sg i l) (mul D (prodL D A l) (A i))) := by
  induction l with
  | nil => simp only [prodL, sg]; rw [smul_one']; exact meq_trans (mul_one' D _) (meq_symm (one_mul' D _))
  | cons j l ih =>
    have hj : j < k := hl j List.mem_cons_self
    have ih' := ih (fun x hx => hl x (List.mem_cons_of_mem j hx))
    simp only [prodL, sg]
    rw [← mul_assoc']
    by_cases e : j = i
    · subst e; rw [if_pos rfl, mul_assoc']
      refine meq_trans (mul_congr D (meq_refl D _) ih') ?_
      rw [mul_smul, ← mul_assoc', show (1 : R) * sg j l = sg j l by grind]; exact meq_refl D _
    · rw [if_neg e]
      refine meq_trans (mul_congr D (fr.anti i j hi hj (Ne.symm e)) (meq_refl D _)) ?_
      rw [smul_mul, mul_assoc']
      refine meq_trans (smul_congr D _ (mul_congr D (meq_refl D _) ih')) ?_
      rw [mul_smul, smul_smul, ← mul_assoc']; exact meq_refl D _
/-! The normal form of a product -/
def toggle (i : Nat) : List Nat → List Nat
  | [] => [i]
  | j :: l => if i < j then i :: j :: l else if i = j then l else j :: toggle i l
def canon : List Nat → List Nat
  | [] => []
  | i :: w => toggle i (canon w)
theorem toggle_sub (i x : Nat) (l : List Nat) (h : x ∈ toggle i l) : x = i ∨ x ∈ l := by
  induction l with
  | nil => simp only [toggle, List.mem_singleton] at h; exact Or.inl h
  | cons j l ih =>
    simp only [toggle] at h
    split at h
    · simp only [List.mem_cons] at h ⊢; omega
    · split at h
      · exact Or.inr (List.mem_cons_of_mem j h)
      · simp only [List.mem_cons] at h ⊢; rcases h with h | h
        · exact Or.inr (Or.inl h)
        · rcases ih h with h | h
          · exact Or.inl h
          · exact Or.inr (Or.inr h)
theorem sorted_toggle (i : Nat) (l : List Nat) (hl : l.Pairwise (· < ·)) : (toggle i l).Pairwise (· < ·) := by
  induction l with
  | nil => simp [toggle]
  | cons j l ih =>
    have hl' := List.pairwise_cons.mp hl
    simp only [toggle]
    split
    · rename_i h; refine List.pairwise_cons.mpr ⟨?_, hl⟩
      intro x hx; simp only [List.mem_cons] at hx; rcases hx with hx | hx
      · omega
      · have := hl'.1 x hx; omega
    · split
      · exact hl'.2
      · rename_i h1 h2; refine List.pairwise_cons.mpr ⟨?_, ih hl'.2⟩
        intro x hx; rcases toggle_sub i x l hx with hx | hx
        · omega
        · exact hl'.1 x hx
theorem mem_toggle (i x : Nat) (l : List Nat) (hl : l.Pairwise (· < ·)) :
    x ∈ toggle i l ↔ ((x ∈ l ∧ x ≠ i) ∨ (x = i ∧ i ∉ l)) := by
  induction l with
  | nil => simp [toggle]
  | cons j l ih =>
    have hl' := List.pairwise_cons.mp hl
    have big : ∀ y, y ∈ l → j < y := hl'.1
    simp only [toggle]
    split
    · rename_i h
      have : i ∉ j :: l := by
        intro m; simp only [List.mem_cons] at m; rcases m with m | m
        · omega
        · have := big i m; omega
      simp only [List.mem_cons] at this ⊢
      constructor
      · intro hx; rcases hx with hx | hx | hx
        · exact Or.inr ⟨hx, this⟩
        · left; refine ⟨Or.inl hx, ?_⟩; omega
        · left; refine ⟨Or.inr hx, ?_⟩; have := big x hx; omega
      · intro hx; rcases hx with ⟨hx, _⟩ | ⟨hx, _⟩
        · exact Or.inr hx
        · exact Or.inl hx
    · split
      · rename_i h1 h2; subst h2
        simp only [List.mem_cons]
        constructor
        · intro hx; left; refine ⟨Or.inr hx, ?_⟩; have := big x hx; omega
        · intro hx; rcases hx with ⟨hx, hne⟩ | ⟨_, hn⟩
          · rcases hx with hx | hx
            · exact absurd hx hne
            · exact hx
          · exact absurd (Or.inl trivial) hn
      · rename_i h1 h2
        simp only [List.mem_cons]
        rw [ih hl'.2]
        constructor
        · intro hx; rcases hx with hx | ⟨hx, hne⟩ | ⟨hx, hn⟩
          · left; exact ⟨Or.inl hx, by omega⟩
          · left; exact ⟨Or.inr hx, hne⟩
          · right; refine ⟨hx, ?_⟩; intro m; rcases m with m | m
            · omega
            · exact hn m
        · intro hx; rcases hx with ⟨hx | hx, hne⟩ | ⟨hx, hn⟩
          · left; exact hx
          · right; left; exact ⟨hx, hne⟩
          · right; right; exact ⟨hx, fun m => hn (Or.inr m)⟩
theorem sorted_canon (w : List Nat) : (canon w).Pairwise (· < ·) := by
  induction w with
  | nil => simp [canon]
  | cons i w ih => simp only [canon]; exact sorted_toggle i _ ih
theorem mem_canon (x : Nat) (w : List Nat) : x ∈ canon w ↔ w.count x % 2 = 1 := by
  induction w with
  | nil => simp [canon]
  | cons i w ih =>
    simp only [canon]; rw [mem_toggle i x _ (sorted_canon w), ih, List.count_cons]
    by_cases h : x = i
    · subst h; simp only [beq_self_eq_true, ite_true, ne_eq, not_true_eq_false, and_false, false_or, true_and]
      rw [ih]; omega
    · have : (i == x) = false := by simp; omega
      simp [this, h]
theorem canon_sub (x : Nat) (w : List Nat) (h : x ∈ canon w) : x ∈ w := by
  rw [mem_canon] at h; have hp : 0 < w.count x := by omega
  exact List.count_pos_iff.mp hp
theorem toggle_prod (D k : Nat) (A : Nat → Mat R) (fr : Frame D k A) (i : Nat) (hi : i < k) (l : List Nat)
    (hl : l.Pairwise (· < ·)) (hk : ∀ j, j ∈ l → j < k) :
    ∃ ε : R, (ε = 1 ∨ ε = -1) ∧ meq D (mul D (A i) (prodL D A l)) (smul ε (prodL D A (toggle i l))) := by
  induction l with
  | nil => exact ⟨1, Or.inl rfl, by rw [smul_one']; simp only [toggle, prodL]; exact meq_refl D _⟩
  | cons j l ih =>
    have hl' := List.pairwise_cons.mp hl
    have hj : j < k := hk j List.mem_cons_self
    simp only [toggle]
    split
    · exact ⟨1, Or.inl rfl, by rw [smul_one']; simp only [prodL]; exact meq_refl D _⟩
    · split
      · rename_i h1 h2; subst h2
        refine ⟨1, Or.inl rfl, ?_⟩; rw [smul_one']; simp only [prodL]; rw [← mul_assoc']
        exact meq_trans (mul_congr D (fr.sq i hi) (meq_refl D _)) (one_mul' D _)
      · rename_i h1 h2
        obtain ⟨ε, hε, hm⟩ := ih hl'.2 (fun x hx => hk x (List.mem_cons_of_mem j hx))
        have hε' : -ε = 1 ∨ -ε = -1 := by rcases hε with h | h <;> grind
        refine ⟨-ε, hε', ?_⟩
        simp only [prodL]; rw [← mul_assoc']
        refine meq_trans (mul_congr D (fr.anti i j hi hj h2) (meq_refl D _)) ?_
        rw [smul_mul, mul_assoc']
        refine meq_trans (smul_congr D _ (mul_congr D (meq_refl D _) hm)) ?_
        rw [mul_smul, smul_smul]; refine smul_congr' _ _ ?_ (meq_refl D _); grind
/-- **Every product is ± the product of its normal form** (normalize) -/
theorem normalize (D k : Nat) (A : Nat → Mat R) (fr : Frame D k A) (w : List Nat) (hw : ∀ j, j ∈ w → j < k) :
    ∃ ε : R, (ε = 1 ∨ ε = -1) ∧ meq D (prodL D A w) (smul ε (prodL D A (canon w))) := by
  induction w with
  | nil => exact ⟨1, Or.inl rfl, by rw [smul_one']; exact meq_refl D _⟩
  | cons i w ih =>
    obtain ⟨ε, hε, hm⟩ := ih (fun j hj => hw j (List.mem_cons_of_mem i hj))
    obtain ⟨ε', hε', hm'⟩ := toggle_prod D k A fr i (hw i List.mem_cons_self) (canon w) (sorted_canon w)
      (fun j hj => hw j (List.mem_cons_of_mem i (canon_sub j w hj)))
    have hεε : ε * ε' = 1 ∨ ε * ε' = -1 := by rcases hε with h | h <;> rcases hε' with h' | h' <;> grind
    refine ⟨ε * ε', hεε, ?_⟩
    simp only [prodL, canon]
    refine meq_trans (mul_congr D (meq_refl D _) hm) ?_
    rw [mul_smul]; refine meq_trans (smul_congr D _ hm') ?_; rw [smul_smul]; exact meq_refl D _
theorem sg_val (i : Nat) (l : List Nat) (hl : l.Nodup) :
    (sg i l : R) = if (l.length + (if i ∈ l then 1 else 0)) % 2 = 0 then 1 else -1 := by
  induction l with
  | nil => simp [sg]
  | cons j l ih =>
    have hl' := List.nodup_cons.mp hl
    simp only [sg, List.length_cons, List.mem_cons]; rw [ih hl'.2]
    by_cases e : j = i
    · subst e; simp only [if_pos rfl, hl'.1, true_or, if_true, if_false]
      have : (l.length + 1 + 1) % 2 = (l.length + 0) % 2 := by omega
      rw [this]; split <;> grind
    · have e' : (i = j) = False := by simp; omega
      simp only [e, if_false, e', false_or]
      by_cases m : i ∈ l
      · simp only [m, if_true]
        have : (l.length + 1 + 1) % 2 = 0 ↔ ¬ (l.length + 1) % 2 = 0 := by omega
        by_cases p : (l.length + 1) % 2 = 0 <;> simp [p, this] <;> grind
      · simp only [m, if_false]
        have : (l.length + 1 + 0) % 2 = 0 ↔ ¬ (l.length + 0) % 2 = 0 := by omega
        by_cases p : (l.length + 0) % 2 = 0 <;> simp [p, this] <;> grind
/-- **A product of axes other than the plain one has no trace** (tr_prodL_zero). Over the first k - 1 axes: one of its own
axes (if it has an even number) or the last axis (if odd) turns it round -/
theorem tr_prodL_zero (D k : Nat) (A : Nat → Mat R) (fr : Frame D k A) (hk : 1 ≤ k) (u : List Nat)
    (hu : u.Pairwise (· < ·)) (hne : u ≠ []) (hlt : ∀ j, j ∈ u → j < k - 1) : tr D (prodL D A u) = 0 := by
  have nd : u.Nodup := hu.imp (fun h => Nat.ne_of_lt h)
  have huk : ∀ j, j ∈ u → j < k := fun j hj => by have := hlt j hj; omega
  obtain ⟨i, hi, hσ⟩ : ∃ i, i < k ∧ (sg i u : R) = -1 := by
    by_cases ev : u.length % 2 = 0
    · refine ⟨u.head hne, huk _ (List.head_mem hne), ?_⟩
      rw [sg_val _ _ nd, if_pos (List.head_mem hne)]; rw [if_neg (by omega)]
    · refine ⟨k - 1, by omega, ?_⟩
      have : k - 1 ∉ u := fun m => by have := hlt _ m; omega
      rw [sg_val _ _ nd, if_neg this]; rw [if_neg (by omega)]
  have back : tr D (mul D (mul D (prodL D A u) (A i)) (A i)) = tr D (prodL D A u) := by
    rw [mul_assoc']; exact tr_congr D (meq_trans (mul_congr D (meq_refl D _) (fr.sq i hi)) (mul_one' D _))
  have e2 : tr D (mul D (mul D (prodL D A u) (A i)) (A i)) = tr D (mul D (mul D (A i) (prodL D A u)) (A i)) := by
    rw [tr_comm, ← mul_assoc']
  have e3 : tr D (mul D (mul D (A i) (prodL D A u)) (A i)) = - tr D (mul D (mul D (prodL D A u) (A i)) (A i)) := by
    rw [tr_congr D (mul_congr D (push D k A fr i hi u huk) (meq_refl D _)), smul_mul, tr_smul, hσ]; grind
  have e : tr D (prodL D A u) = - tr D (prodL D A u) := by grind
  have : (1 + 1 : R) * tr D (prodL D A u) = (1 + 1) * 0 := by grind
  exact cancel_pos _ _ _ (by have := OrderedRing.zero_lt_one (R := R); grind) this
theorem sorted_eq (l1 l2 : List Nat) (h1 : l1.Pairwise (· < ·)) (h2 : l2.Pairwise (· < ·)) (h : ∀ x, x ∈ l1 ↔ x ∈ l2) :
    l1 = l2 := by
  induction l1 generalizing l2 with
  | nil => cases l2 with
    | nil => rfl
    | cons b l2 => exact absurd ((h b).2 List.mem_cons_self) (by simp)
  | cons a l1 ih => cases l2 with
    | nil => exact absurd ((h a).1 List.mem_cons_self) (by simp)
    | cons b l2 =>
      have p1 := List.pairwise_cons.mp h1; have p2 := List.pairwise_cons.mp h2
      have hab : a = b := by
        have ha := (h a).1 List.mem_cons_self; have hb := (h b).2 List.mem_cons_self
        simp only [List.mem_cons] at ha hb
        rcases ha with ha | ha
        · exact ha
        · rcases hb with hb | hb
          · exact hb.symm
          · have := p2.1 a ha; have := p1.1 b hb; omega
      subst hab
      congr 1
      apply ih l2 p1.2 p2.2; intro x
      constructor
      · intro hx; have := (h x).1 (List.mem_cons_of_mem a hx); simp only [List.mem_cons] at this
        rcases this with e | e
        · have := p1.1 x hx; omega
        · exact e
      · intro hx; have := (h x).2 (List.mem_cons_of_mem a hx); simp only [List.mem_cons] at this
        rcases this with e | e
        · have := p2.1 x hx; omega
        · exact e
theorem count_sorted (x : Nat) (l : List Nat) (hl : l.Pairwise (· < ·)) : l.count x = if x ∈ l then 1 else 0 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have p := List.pairwise_cons.mp hl
    rw [List.count_cons, ih p.2]
    by_cases e : x = a
    · subst e; have : x ∉ l := fun m => by have := p.1 x m; omega
      simp [this]
    · have : (a == x) = false := by simp; omega
      simp [this, e]
/-- **Different products are at right angles; each has size D** (ortho): tr(P_sᵀ P_t) = D if s = t, else 0, for subsets s, t
of the first k - 1 axes -/
theorem ortho (D k : Nat) (A : Nat → Mat R) (fr : Frame D k A) (hk : 1 ≤ k) (s t : List Nat)
    (hs : s.Pairwise (· < ·)) (ht : t.Pairwise (· < ·)) (hsk : ∀ j, j ∈ s → j < k - 1) (htk : ∀ j, j ∈ t → j < k - 1) :
    tr D (mul D (tp (prodL D A s)) (prodL D A t)) = if s = t then nr D else 0 := by
  have hs' : ∀ j, j ∈ s → j < k := fun j hj => by have := hsk j hj; omega
  have ht' : ∀ j, j ∈ t → j < k := fun j hj => by have := htk j hj; omega
  have base : meq D (mul D (tp (prodL D A s)) (prodL D A t)) (prodL D A (s.reverse ++ t)) :=
    meq_trans (mul_congr D (tp_prodL D k A fr s hs') (meq_refl D _)) (meq_symm (prodL_append D A _ _))
  by_cases h : s = t
  · subst h; rw [if_pos rfl, tr_congr D (meq_trans base (prodL_cancel D k A fr s hs')), tr_one]
  · rw [if_neg h]
    have hw : ∀ j, j ∈ s.reverse ++ t → j < k := by
      intro j hj; simp only [List.mem_append, List.mem_reverse] at hj; rcases hj with hj | hj
      · exact hs' j hj
      · exact ht' j hj
    obtain ⟨ε, _, hn⟩ := normalize D k A fr (s.reverse ++ t) hw
    have hx : ∃ x, ¬ (x ∈ s ↔ x ∈ t) := by
      apply Classical.byContradiction; intro hno; apply h; apply sorted_eq s t hs ht; intro x
      apply Classical.byContradiction; intro hx; exact hno ⟨x, hx⟩
    obtain ⟨x, hxst⟩ := hx
    have hne : canon (s.reverse ++ t) ≠ [] := by
      intro e
      have : x ∈ canon (s.reverse ++ t) := by
        rw [mem_canon, List.count_append, List.count_reverse, count_sorted x s hs, count_sorted x t ht]
        by_cases a : x ∈ s <;> by_cases b : x ∈ t <;> simp [a, b] at hxst ⊢
      rw [e] at this; simp at this
    have hlt : ∀ j, j ∈ canon (s.reverse ++ t) → j < k - 1 := by
      intro j hj; have := canon_sub j _ hj; simp only [List.mem_append, List.mem_reverse] at this
      rcases this with a | a
      · exact hsk j a
      · exact htk j a
    rw [tr_congr D (meq_trans base hn), tr_smul, tr_prodL_zero D k A fr hk _ (sorted_canon _) hne hlt]; grind
/-! The subsets of the first n axes, and sums over them -/
def subs : Nat → List (List Nat)
  | 0 => [[]]
  | n + 1 => subs n ++ (subs n).map (· ++ [n])
theorem subs_length (n : Nat) : (subs n).length = 2 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [subs, List.length_append, List.length_map, ih]; rw [Nat.pow_succ]; omega
theorem subs_mem (n : Nat) (s : List Nat) (h : s ∈ subs n) : s.Pairwise (· < ·) ∧ ∀ j, j ∈ s → j < n := by
  induction n generalizing s with
  | zero => simp only [subs, List.mem_singleton] at h; subst h; simp
  | succ n ih =>
    simp only [subs, List.mem_append, List.mem_map] at h
    rcases h with h | ⟨s', hs', rfl⟩
    · obtain ⟨a, b⟩ := ih s h; exact ⟨a, fun j hj => by have := b j hj; omega⟩
    · obtain ⟨a, b⟩ := ih s' hs'
      refine ⟨List.pairwise_append.mpr ⟨a, by simp, fun x hx y hy => ?_⟩, fun j hj => ?_⟩
      · simp only [List.mem_singleton] at hy; subst hy; exact b x hx
      · simp only [List.mem_append, List.mem_singleton] at hj; rcases hj with hj | hj
        · have := b j hj; omega
        · omega
theorem nodup_map_snoc (n : Nat) (l : List (List Nat)) (hl : l.Nodup) : (l.map (· ++ [n])).Nodup := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have hl' := List.nodup_cons.mp hl
    simp only [List.map_cons]
    refine List.nodup_cons.mpr ⟨?_, ih hl'.2⟩
    intro m; simp only [List.mem_map] at m; obtain ⟨y, hy, e⟩ := m
    have : y = x := List.append_cancel_right e
    subst this; exact hl'.1 hy
theorem subs_nodup (n : Nat) : (subs n).Nodup := by
  induction n with
  | zero => simp [subs]
  | succ n ih =>
    simp only [subs]
    refine List.nodup_append.mpr ⟨ih, ?_, ?_⟩
    · exact nodup_map_snoc n (subs n) ih
    · intro x hx y hy e; subst e
      simp only [List.mem_map] at hy; obtain ⟨s', _, rfl⟩ := hy
      have := (subs_mem n _ hx).2 n (by simp); omega
def ls (l : List (List Nat)) (f : List Nat → R) : R := match l with
  | [] => 0
  | x :: l => f x + ls l f
theorem ls_congr (l : List (List Nat)) (f g : List Nat → R) (h : ∀ x, x ∈ l → f x = g x) : ls l f = ls l g := by
  induction l with
  | nil => rfl
  | cons x l ih => simp only [ls]; rw [h x List.mem_cons_self, ih (fun y hy => h y (List.mem_cons_of_mem x hy))]
theorem ls_add (l : List (List Nat)) (f g : List Nat → R) : ls l (fun x => f x + g x) = ls l f + ls l g := by
  induction l with
  | nil => simp only [ls]; grind
  | cons x l ih => simp only [ls]; rw [ih]; grind
theorem ls_smul (l : List (List Nat)) (c : R) (f : List Nat → R) : ls l (fun x => c * f x) = c * ls l f := by
  induction l with
  | nil => simp only [ls]; grind
  | cons x l ih => simp only [ls]; rw [ih]; grind
theorem ls_const (l : List (List Nat)) (c : R) : ls l (fun _ => c) = nr l.length * c := by
  induction l with
  | nil => simp only [ls, List.length_nil, nr]; grind
  | cons x l ih => simp only [ls, List.length_cons, nr]; rw [ih]; grind
theorem ls_S (l : List (List Nat)) (n : Nat) (f : List Nat → Nat → R) :
    ls l (fun x => S n (fun i => f x i)) = S n (fun i => ls l (fun x => f x i)) := by
  induction l with
  | nil => simp only [ls]; rw [S_zero]
  | cons x l ih => simp only [ls]; rw [ih, ← S_add]
theorem ls_mul (l : List (List Nat)) (f g : List Nat → R) : ls l f * ls l g = ls l (fun s => ls l (fun t => f s * g t)) := by
  induction l with
  | nil => simp only [ls]; grind
  | cons x l ih =>
    simp only [ls]
    rw [ls_add, show (fun t => f x * g t) = (fun t => f x * g t) from rfl, ls_smul (l) (f x) g]
    have : ls l f * (g x + ls l g) = ls l (fun s => f s * g x) + ls l f * ls l g := by
      rw [show (fun s => f s * g x) = (fun s => g x * f s) by funext s; grind, ls_smul]; grind
    rw [ih] at this; grind
theorem ls_zero (l : List (List Nat)) (f : List Nat → R) (h : ∀ x, x ∈ l → f x = 0) : ls l f = 0 := by
  rw [ls_congr l f (fun _ => 0) h, ls_const]; grind
theorem ls_delta (l : List (List Nat)) (hl : l.Nodup) (s : List Nat) (hs : s ∈ l) (g : List Nat → R) (d : R) :
    ls l (fun t => g t * (if s = t then d else 0)) = g s * d := by
  induction l with
  | nil => simp at hs
  | cons x l ih =>
    have hl' := List.nodup_cons.mp hl
    simp only [ls]
    by_cases e : s = x
    · subst e
      rw [ls_zero l _ (fun t ht => by rw [if_neg (by intro h; subst h; exact hl'.1 ht)]; grind), if_pos rfl]; grind
    · rw [if_neg e, ih hl'.2 (by simp only [List.mem_cons] at hs; rcases hs with h | h; exact absurd h e; exact h)]; grind
/-- The size of the product of two tables, entry by entry: tr(Xᵀ Y) -/
theorem inner_tr (D : Nat) (X Y : Mat R) : tr D (mul D (tp X) Y) = S D (fun x => S D (fun y => X x y * Y x y)) := by
  simp only [tr, mul, tp]; rw [S_swap]
theorem cancel_le (c x y : R) (hc : 0 < c) (h : c * x ≤ c * y) : x ≤ y := by
  apply Classical.byContradiction; intro hn
  have h1 : y < x := by grind
  have := OrderedRing.mul_lt_mul_of_pos_left h1 hc; grind
theorem sq_nn (x : R) : 0 ≤ x * x := by have := OrderedRing.sq_nonneg (a := x); grind
/-- **Bessel's inequality, entry by entry** (bessel_entry): over the products P_s, the squares of the (a, b) entries add up
to at most D -/
theorem bessel_entry (D k : Nat) (A : Nat → Mat R) (fr : Frame D k A) (hk : 1 ≤ k) (hD : 1 ≤ D) (a b : Nat)
    (ha : a < D) (hb : b < D) :
    ls (subs (k - 1)) (fun s => prodL D A s a b * prodL D A s a b) ≤ nr D := by
  have hDp : (0 : R) < nr D := by have := nr_lt (R := R) 0 D (by omega); simp only [nr] at this; exact this
  generalize hL : subs (k - 1) = L
  have hLn : L.Nodup := hL ▸ subs_nodup (k - 1)
  have hLm : ∀ s, s ∈ L → s.Pairwise (· < ·) ∧ ∀ j, j ∈ s → j < k - 1 := fun s hs => subs_mem (k - 1) s (hL ▸ hs)
  -- c s, the (a, b) entries; Y, the table Σ c_s P_s; E, D at (a, b)
  let c : List Nat → R := fun s => prodL D A s a b
  let Y : Nat → Nat → R := fun x y => ls L (fun s => c s * prodL D A s x y)
  let E : Nat → Nat → R := fun x y => (if x = a then 1 else 0) * ((if y = b then 1 else 0) * nr D)
  have pos : 0 ≤ S D (fun x => S D (fun y => (E x y - Y x y) * (E x y - Y x y))) :=
    S_nonneg _ _ (fun x _ => S_nonneg _ _ (fun y _ => sq_nn _))
  have split : S D (fun x => S D (fun y => (E x y - Y x y) * (E x y - Y x y))) =
      S D (fun x => S D (fun y => E x y * E x y)) + (-(1 + 1)) * S D (fun x => S D (fun y => E x y * Y x y))
        + S D (fun x => S D (fun y => Y x y * Y x y)) := by
    rw [← S_smul, ← S_add, ← S_add]; apply S_congr; intro x _
    rw [← S_smul, ← S_add, ← S_add]; apply S_congr; intro y _; grind
  have t1 : S D (fun x => S D (fun y => E x y * E x y)) = nr D * nr D := by
    rw [S_congr _ _ (fun x => (if x = a then (1 : R) else 0) * S D (fun y => (if y = b then (1 : R) else 0) * (nr D * nr D * (if x = a then 1 else 0))))
      (fun x _ => by rw [← S_smul]; apply S_congr; intro y _; simp only [E]; by_cases h1 : x = a <;> by_cases h2 : y = b <;> simp [h1, h2] <;> grind)]
    rw [S_delta D a _ ha, S_delta D b _ hb, if_pos rfl]; grind
  have t2 : S D (fun x => S D (fun y => E x y * Y x y)) = nr D * ls L (fun s => c s * c s) := by
    rw [S_congr _ _ (fun x => (if x = a then (1 : R) else 0) * S D (fun y => (if y = b then (1 : R) else 0) * (nr D * Y x y)))
      (fun x _ => by rw [← S_smul]; apply S_congr; intro y _; simp only [E]; grind)]
    rw [S_delta D a _ ha, S_delta D b _ hb]
  have t3 : S D (fun x => S D (fun y => Y x y * Y x y)) = nr D * ls L (fun s => c s * c s) := by
    have e1 : ∀ x y, Y x y * Y x y = ls L (fun s => ls L (fun t => (c s * c t) * (prodL D A s x y * prodL D A t x y))) := by
      intro x y; simp only [Y]; rw [ls_mul]; apply ls_congr; intro s _; apply ls_congr; intro t _; grind
    rw [S_congr _ _ _ (fun x _ => S_congr _ _ _ (fun y _ => e1 x y))]
    rw [S_congr _ _ _ (fun x _ => (ls_S L D _).symm), (ls_S L D _).symm]
    rw [ls_congr _ _ (fun s => ls L (fun t => (c s * c t) * (if s = t then nr D else 0))) (fun s hs => by
      rw [S_congr _ _ _ (fun x _ => (ls_S L D _).symm), (ls_S L D _).symm]; apply ls_congr; intro t ht
      rw [S_congr _ _ (fun x => (c s * c t) * S D (fun y => prodL D A s x y * prodL D A t x y)) (fun x _ => by rw [← S_smul]),
        S_smul, ← inner_tr, ortho D k A fr hk s t (hLm s hs).1 (hLm t ht).1 (hLm s hs).2 (hLm t ht).2])]
    rw [ls_congr _ _ (fun s => c s * c s * nr D) (fun s hs => ls_delta L hLn s hs (fun t => c s * c t) (nr D))]
    rw [show (fun s => c s * c s * nr D) = (fun s => nr D * (c s * c s)) by funext s; grind, ls_smul]
  rw [split, t1, t2, t3] at pos
  exact cancel_le (nr D) _ _ hDp (by grind)
/-- **Mutually other axes are limited by their room** (frame_room): a frame of k ≥ 1 axes on D amounts has 2^(k-1) ≤ D D -/
theorem frame_room (D k : Nat) (A : Nat → Mat R) (fr : Frame D k A) (hk : 1 ≤ k) (hD : 1 ≤ D) : 2 ^ (k - 1) ≤ D * D := by
  have hDp : (0 : R) < nr D := by have := nr_lt (R := R) 0 D (by omega); simp only [nr] at this; exact this
  have le : S D (fun a => S D (fun b => ls (subs (k - 1)) (fun s => prodL D A s a b * prodL D A s a b))) ≤
      S D (fun _ => S D (fun _ => (nr D : R))) :=
    S_le _ _ _ (fun a ha => S_le _ _ _ (fun b hb => bessel_entry D k A fr hk hD a b ha hb))
  rw [S_congr _ _ _ (fun a _ => (ls_S _ D _).symm), (ls_S _ D _).symm] at le
  rw [ls_congr _ _ (fun _ => nr D) (fun s hs => by
    rw [← inner_tr, ortho D k A fr hk s s (subs_mem _ s hs).1 (subs_mem _ s hs).1 (subs_mem _ s hs).2 (subs_mem _ s hs).2, if_pos rfl]),
    ls_const, subs_length, S_const, S_const] at le
  have : (nr (2 ^ (k - 1)) : R) ≤ nr (D * D) := by rw [nr_mul]; exact cancel_le (nr D) _ _ hDp (by grind)
  exact (nr_le_iff _ _).1 this
/-- **No full frame from five wires on, even with mixed axes** (no_full_frame). On n wires, D = 2^n amounts. Axes: any
symmetric tables, each a question, every two other, at least two of them. If the frame is full, then 2 k = D + 2 and
2^(k-1) ≤ D D; so 2^(2^(n-1)) ≤ 4^n, which fails for n ≥ 5 -/
theorem frame_bounds (D k : Nat) (A : Nat → Mat R) (fr : Frame D k A)
    (full : ∀ f : Nat → R, S k (fun i => Bf D (A i) f f * Bf D (A i) f f) = nn D f * nn D f) (hk : 2 ≤ k) (hD : 1 ≤ D) :
    2 * k = D + 2 ∧ 2 ^ (k - 1) ≤ D * D :=
  ⟨frame_count D k A fr full hk hD, frame_room D k A fr (by omega) hD⟩
theorem grows (n : Nat) (h : 5 ≤ n) : 2 * n < 2 ^ (n - 1) := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases e : n = 4
    · subst e; decide
    · have := ih (by omega)
      rw [show n + 1 - 1 = (n - 1) + 1 by omega, Nat.pow_succ]; omega
theorem no_full_frame (n k : Nat) (hn : 5 ≤ n) (A : Nat → Mat R) (fr : Frame (2 ^ n) k A)
    (full : ∀ f : Nat → R, S k (fun i => Bf (2 ^ n) (A i) f f * Bf (2 ^ n) (A i) f f) = nn (2 ^ n) f * nn (2 ^ n) f)
    (hk : 2 ≤ k) : False := by
  have hD : 1 ≤ 2 ^ n := Nat.one_le_two_pow
  obtain ⟨c, r⟩ := frame_bounds (2 ^ n) k A fr full hk hD
  have e : 2 ^ n = 2 * 2 ^ (n - 1) := by rw [← Nat.pow_succ']; congr 1; omega
  have hk1 : k - 1 = 2 ^ (n - 1) := by omega
  rw [hk1, ← Nat.pow_add] at r
  have : 2 ^ (n - 1) ≤ n + n := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).1 r
  have := grows n hn; omega
/-- **The hypotheses are not empty** (one_wire_frame): X and Z on one wire are a full frame of 2 axes on 2 amounts, so
frame_bounds applies to it: 2 · 2 = 2 + 2 and 2^1 ≤ 2 · 2 -/
def XZ (i : Nat) : Mat R := fun a b =>
  if i = 0 then (if (a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0) then 1 else 0)
  else (if a = 0 ∧ b = 0 then 1 else if a = 1 ∧ b = 1 then -1 else 0)
theorem one_wire_frame : Frame 2 2 (XZ (R := R)) ∧
    ∀ f : Nat → R, S 2 (fun i => Bf 2 (XZ i) f f * Bf 2 (XZ i) f f) = nn 2 f * nn 2 f := by
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
  · intro i hi a b ha hb
    obtain rfl | rfl : i = 0 ∨ i = 1 := by omega
    all_goals obtain rfl | rfl : a = 0 ∨ a = 1 := by omega
    all_goals obtain rfl | rfl : b = 0 ∨ b = 1 := by omega
    all_goals simp [XZ]
  · intro i hi a b ha hb
    obtain rfl | rfl : i = 0 ∨ i = 1 := by omega
    all_goals obtain rfl | rfl : a = 0 ∨ a = 1 := by omega
    all_goals obtain rfl | rfl : b = 0 ∨ b = 1 := by omega
    all_goals simp [XZ, mul, one, S] <;> grind
  · intro i j hi hj hij a b ha hb
    obtain rfl | rfl : i = 0 ∨ i = 1 := by omega
    all_goals obtain rfl | rfl : j = 0 ∨ j = 1 := by omega
    all_goals (try omega)
    all_goals obtain rfl | rfl : a = 0 ∨ a = 1 := by omega
    all_goals obtain rfl | rfl : b = 0 ∨ b = 1 := by omega
    all_goals simp [XZ, mul, smul, S] <;> grind
  · intro f; simp [XZ, Bf, nn, S]; grind
end Mixed
#print axioms Mixed.frame_count
#print axioms Mixed.ortho
#print axioms Mixed.bessel_entry
#print axioms Mixed.frame_room
#print axioms Mixed.frame_bounds
#print axioms Mixed.no_full_frame#print axioms Mixed.one_wire_frame
