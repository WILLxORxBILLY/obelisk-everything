/-! # Born's rule from menus of pooled records, in whole numbers. Lean 4.15.0 core, no Mathlib. No theorem is cited.
A record is a pool of words with whole-number weights (step 9). Some records can be answers (`Answer`; for one pair they are step 27's
cone). A menu is a list of answers that adds up to n times the whole. `share` counts how often an answer comes up. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace BornFromPools

structure Records where
  R : Type
  add : R → R → R
  smul : Int → R → R
  zero : R
  whole : R
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zadd : ∀ a, add zero a = a
  one_smul : ∀ a, smul 1 a = a
  zero_smul : ∀ a, smul 0 a = zero
  add_smul : ∀ (m n : Int) a, smul (m + n) a = add (smul m a) (smul n a)
  smul_add : ∀ (m : Int) a b, smul m (add a b) = add (smul m a) (smul m b)
  mul_smul : ∀ (m n : Int) a, smul m (smul n a) = smul (m * n) a
  Answer : R → Prop
  nothing : Answer zero
  merge : ∀ a b, Answer a → Answer b → Answer (add a b)
  complete : ∀ a, Answer a → ∃ r n, Answer r ∧ add a r = smul n whole

variable (A : Records)
def total : List A.R → A.R
  | [] => A.zero
  | a :: l => A.add a (total l)
def sumShares {T : Type} (share : T → Int) : List T → Int
  | [] => 0
  | a :: l => share a + sumShares share l

/-- The two premises. (1) The shares in a menu add up to the whole. (2) A share belongs to the record alone: it is a function of the
record, whichever menu it is in and however it was pooled ("same record, same answer", steps 10 and 31). (2) is in the type of `share`. -/
structure Shares where
  share : A.R → Int
  menu : ∀ (l : List A.R) (n : Int), (∀ a ∈ l, A.Answer a) → total A l = A.smul n A.whole → sumShares share l = n * share A.whole
variable {A} (S : Shares A)

/-- **Pooling two answers adds their shares.** Not assumed: the menus {a, b, r} and {a + b, r} have the same total. -/
theorem shares_add (a b : A.R) (ha : A.Answer a) (hb : A.Answer b) : S.share (A.add a b) = S.share a + S.share b := by
  obtain ⟨r, n, hr, e⟩ := A.complete _ (A.merge a b ha hb)
  have az : ∀ x, A.add x A.zero = x := fun x => by rw [A.comm, A.zadd]
  have m1 := S.menu [A.add a b, r] n (by simp [A.merge a b ha hb, hr]) (by simp [total, az, e])
  have m2 := S.menu [a, b, r] n (by simp [ha, hb, hr]) (by simp only [total, az]; rw [← A.assoc]; exact e)
  simp only [sumShares] at m1 m2; omega

theorem share_nothing : S.share A.zero = 0 := by
  have h := shares_add S A.zero A.zero A.nothing A.nothing; rw [A.zadd] at h; omega

theorem copies (a : A.R) (ha : A.Answer a) : ∀ n : Nat, A.Answer (A.smul n a) ∧ S.share (A.smul n a) = n * S.share a
  | 0 => by
      have e : A.smul ((0 : Nat) : Int) a = A.zero := A.zero_smul a
      rw [e]; exact ⟨A.nothing, by rw [share_nothing]; simp⟩
  | n + 1 => by
      obtain ⟨h1, h2⟩ := copies a ha n
      have e : A.smul ((n + 1 : Nat) : Int) a = A.add (A.smul n a) a := by rw [Int.natCast_add, A.add_smul]; congr 1; exact A.one_smul a
      rw [e]; refine ⟨A.merge _ _ h1 ha, ?_⟩
      rw [shares_add S _ _ h1 ha, h2, Int.natCast_add, Int.add_mul]; simp

/-- A word: 1 + w and 1 − w are both answers. Its reading is the share of 1 + w minus the share of the whole. -/
def Word (w : A.R) : Prop := A.Answer (A.add A.whole w) ∧ A.Answer (A.add A.whole (A.smul (-1) w))
def reading (w : A.R) : Int := S.share (A.add A.whole w) - S.share A.whole

theorem cancels (w : A.R) (c : Int) : A.add (A.smul c w) (A.smul c (A.smul (-1) w)) = A.zero := by
  rw [A.mul_smul, ← A.add_smul]; have : c + c * -1 = 0 := by omega
  rw [this, A.zero_smul]

theorem other_answer (w : A.R) (hw : Word w) : S.share (A.add A.whole (A.smul (-1) w)) = S.share A.whole - reading S w := by
  have az : ∀ x, A.add x A.zero = x := fun x => by rw [A.comm, A.zadd]
  have h := S.menu [A.add A.whole w, A.add A.whole (A.smul (-1) w)] 2 (by simp [hw.1, hw.2]) (by
    have c := cancels (A := A) w 1; rw [A.one_smul, A.one_smul] at c
    have two : A.smul 2 A.whole = A.add A.whole A.whole := by
      have : (2 : Int) = 1 + 1 := rfl
      rw [this, A.add_smul, A.one_smul]
    simp only [total, az, two]
    rw [A.assoc, ← A.assoc w, A.comm w A.whole, A.assoc A.whole w, c, az])
  simp only [sumShares, reading] at h ⊢; omega

/-- A pool: t times the whole plus whole-number weights on words. -/
def pool (t : Int) : List (Int × A.R) → A.R
  | [] => A.smul t A.whole
  | (c, w) :: l => A.add (pool t l) (A.smul c w)
def predicted (t : Int) : List (Int × A.R) → Int
  | [] => t * S.share A.whole
  | (c, w) :: l => predicted t l + c * reading S w

theorem predicted_shift (t d : Int) : ∀ l, predicted S (t + d) l = predicted S t l + d * S.share A.whole
  | [] => by simp only [predicted, Int.add_mul]
  | (c, w) :: l => by simp only [predicted, predicted_shift t d l]; omega
theorem pool_shift (t d : Int) : ∀ l : List (Int × A.R), pool (A := A) (t + d) l = A.add (pool t l) (A.smul d A.whole)
  | [] => A.add_smul t d _
  | (c, w) :: l => by
      simp only [pool, pool_shift t d l]
      rw [A.assoc, A.comm (A.smul d A.whole), ← A.assoc]

/-- **Born's rule.** The share of any pooled answer is t·(whole) plus each weight times the reading of its word. -/
theorem born : ∀ (l : List (Int × A.R)) (t : Int), (∀ p ∈ l, Word p.2) → A.Answer (pool t l) → S.share (pool t l) = predicted S t l
  | [], t, _, h => by
      simp only [pool, predicted]
      have az : ∀ x, A.add x A.zero = x := fun x => by rw [A.comm, A.zadd]
      have := S.menu [A.smul t A.whole] t (by simpa [pool] using h) (by simp [total, az])
      simpa [sumShares] using this
  | (c, w) :: l, t, hw, h => by
      have hwd := hw (c, w) (List.mem_cons_self _ _)
      have rest : ∀ p ∈ l, Word p.2 := fun p hp => hw p (List.mem_cons_of_mem _ hp)
      have az : ∀ x, A.add x A.zero = x := fun x => by rw [A.comm, A.zadd]
      by_cases hc : 0 ≤ c
      · obtain ⟨d, hd⟩ := Int.eq_ofNat_of_zero_le hc
        obtain ⟨h1, h2⟩ := copies S _ hwd.2 d
        have e : A.add (pool t ((c, w) :: l)) (A.smul d (A.add A.whole (A.smul (-1) w))) = pool (t + c) l := by
          rw [pool_shift, hd]; simp only [pool]
          rw [A.smul_add, A.assoc, ← A.assoc (A.smul _ w), A.comm (A.smul _ w), A.assoc (A.smul _ A.whole), cancels, az]
        have s1 := shares_add S _ _ h h1
        rw [e, born l (t + c) rest (by rw [← e]; exact A.merge _ _ h h1), h2, other_answer S w hwd, predicted_shift, Int.mul_sub, ← hd] at s1
        simp only [predicted]; omega
      · obtain ⟨d, hd⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ -c by omega)
        obtain ⟨h1, h2⟩ := copies S _ hwd.1 d
        have cd : c = -(d : Int) := by omega
        have e : A.add (pool t ((c, w) :: l)) (A.smul d (A.add A.whole w)) = pool (t + -c) l := by
          rw [pool_shift, hd]; simp only [pool]
          have z : A.add (A.smul c w) (A.smul d w) = A.zero := by rw [← A.add_smul, cd]; have : -(d : Int) + d = 0 := by omega
                                                                  rw [this, A.zero_smul]
          rw [A.smul_add, A.assoc, ← A.assoc (A.smul c w), A.comm (A.smul c w), A.assoc (A.smul _ A.whole), z, az]
        have s1 := shares_add S _ _ h h1
        have r : S.share (A.add A.whole w) = S.share A.whole + reading S w := by unfold reading; omega
        rw [e, born l (t + -c) rest (by rw [← e]; exact A.merge _ _ h h1), h2, r, predicted_shift, Int.mul_add, ← hd] at s1
        simp only [predicted]; rw [Int.neg_mul] at s1; rw [Int.neg_mul] at s1; omega

/-- **With one word kept.** If every word in the pool but r reads 0 (step 64) and r reads as the whole, only r's weight counts: 3r + 4w,
as the answer 5 + 3r + 4w out of 10, has share 8. -/
theorem three_four_five (r w : A.R) (hr : Word r) (hw : Word w) (kept : reading S r = S.share A.whole) (zero : reading S w = 0)
    (h : A.Answer (pool 5 [(3, r), (4, w)])) : S.share (pool 5 [(3, r), (4, w)]) = 8 * S.share A.whole := by
  rw [born S _ _ (by simp [hr, hw]) h]; simp only [predicted, kept, zero]; omega

/-! ## One pair: the allowed readings are exactly the ball. -/
/-- Let x, y, z be the readings of the three words, D the share of the whole, and suppose every answer (t, a, b, c) of the cone
t² ≥ a² + b² + c², t ≥ 0, has a share t·D + a·x + b·y + c·z that is not negative. Then x² + y² + z² ≤ D². -/
theorem readings_lie_in_the_ball (D x y z : Int) (hD : 0 < D)
    (pos : ∀ t a b c : Int, 0 ≤ t → a * a + b * b + c * c ≤ t * t → 0 ≤ t * D + a * x + b * y + c * z) :
    x * x + y * y + z * z ≤ D * D := by
  apply Classical.byContradiction; intro no
  have sq : ∀ u : Int, 0 ≤ u * u := fun u => by
    rcases Int.le_total 0 u with h | h
    · exact Int.mul_nonneg h h
    · have := Int.mul_nonneg (Int.neg_nonneg_of_nonpos h) (Int.neg_nonneg_of_nonpos h); rwa [Int.neg_mul_neg] at this
  obtain ⟨s, es⟩ : ∃ s, s = x * x + y * y + z * z := ⟨_, rfl⟩
  obtain ⟨v, ev⟩ : ∃ v, v = D * D := ⟨_, rfl⟩
  rw [← es, ← ev] at no
  have hs : v < s := by omega
  have hv : 0 < v := by rw [ev]; exact Int.mul_pos hD hD
  have m : ∀ u : Int, (-(2 * D * u)) * (-(2 * D * u)) = 4 * (v * (u * u)) := fun u => by
    have four : (4 : Int) = 2 * 2 := rfl
    rw [Int.neg_mul_neg, ev, four]
    simp only [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  have square : ∀ p r : Int, (p + r) * (p + r) = p * p + 2 * (r * p) + r * r := fun p r => by
    have a := Int.add_mul p r (p + r); have b := Int.mul_add p p r; have c := Int.mul_add r p r; have d := Int.mul_comm p r; omega
  have k := pos (s + v) (-(2 * D * x)) (-(2 * D * y)) (-(2 * D * z)) (by omega) (by
    rw [m, m, m, square]
    have e : v * s = v * (x * x) + v * (y * y) + v * (z * z) := by rw [es, Int.mul_add, Int.mul_add]
    have d := sq (s + -v); rw [square, Int.neg_mul, Int.neg_mul_neg] at d
    omega)
  have n : ∀ u : Int, -(2 * D * u) * u = -(2 * (D * (u * u))) := fun u => by rw [Int.neg_mul, Int.mul_assoc, Int.mul_assoc]
  rw [n, n, n] at k
  have f : D * s = D * (x * x) + D * (y * y) + D * (z * z) := by rw [es, Int.mul_add, Int.mul_add]
  have g : (s + v) * D = D * s + D * v := by rw [Int.add_mul, Int.mul_comm s, Int.mul_comm v]
  have lt : D * v < D * s := Int.mul_lt_mul_of_pos_left hs hD
  omega

/-- The other way round: inside the ball every answer of the cone has a share that is not negative. So nothing smaller is forced. -/
theorem ball_is_enough (D x y z : Int) (hD : 0 ≤ D) (ball : x * x + y * y + z * z ≤ D * D) (t a b c : Int) (ht : 0 ≤ t)
    (cone : a * a + b * b + c * c ≤ t * t) : 0 ≤ t * D + a * x + b * y + c * z := by
  apply Classical.byContradiction; intro no
  have sq : ∀ u : Int, 0 ≤ u * u := fun u => by
    rcases Int.le_total 0 u with h | h
    · exact Int.mul_nonneg h h
    · have := Int.mul_nonneg (Int.neg_nonneg_of_nonpos h) (Int.neg_nonneg_of_nonpos h); rwa [Int.neg_mul_neg] at this
  have square : ∀ p r : Int, (p + r) * (p + r) = p * p + 2 * (p * r) + r * r := fun p r => by
    have a := Int.add_mul p r (p + r); have b := Int.mul_add p p r; have c := Int.mul_add r p r; have d := Int.mul_comm p r; omega
  -- |a x + b y + c z| ≤ t D, from the sum of three squares (a y − b x)² + (a z − c x)² + (b z − c y)² ≥ 0
  obtain ⟨w, ew⟩ : ∃ w, w = a * x + b * y + c * z := ⟨_, rfl⟩
  have tD : 0 ≤ t * D := Int.mul_nonneg ht hD
  have big : t * D < -w := by omega
  have pq : ∀ p r p' r' : Int, (p * r) * (p' * r') = (p * p') * (r * r') := fun p r p' r' => by
    simp only [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  have cross : ∀ p q r u : Int, (p * u) * (q * r) = (p * r) * (q * u) := fun p q r u => by
    simp only [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  have ww : w * w ≤ (a * a + b * b + c * c) * (x * x + y * y + z * z) := by
    have h1 := sq (a * y + -(b * x)); have h2 := sq (a * z + -(c * x)); have h3 := sq (b * z + -(c * y))
    rw [square, Int.neg_mul_neg, Int.mul_neg] at h1 h2 h3
    rw [pq a y a y, pq b x b x, cross a b x y] at h1
    rw [pq a z a z, pq c x c x, cross a c x z] at h2
    rw [pq b z b z, pq c y c y, cross b c y z] at h3
    have e1 : w * w = (a * x) * (a * x) + (b * y) * (b * y) + (c * z) * (c * z) + 2 * ((a * x) * (b * y)) + 2 * ((a * x) * (c * z)) + 2 * ((b * y) * (c * z)) := by
      rw [ew, square (a * x + b * y), square (a * x), Int.add_mul]; omega
    rw [pq a x a x, pq b y b y, pq c z c z] at e1
    have e2 : (a * a + b * b + c * c) * (x * x + y * y + z * z) = (a * a) * (x * x) + (a * a) * (y * y) + (a * a) * (z * z) + ((b * b) * (x * x) + (b * b) * (y * y) + (b * b) * (z * z))
        + ((c * c) * (x * x) + (c * c) * (y * y) + (c * c) * (z * z)) := by
      simp only [Int.add_mul, Int.mul_add]; omega
    omega
  have upper : (a * a + b * b + c * c) * (x * x + y * y + z * z) ≤ (t * t) * (D * D) :=
    Int.le_trans (Int.mul_le_mul_of_nonneg_right cone (by have := sq x; have := sq y; have := sq z; omega)) (Int.mul_le_mul_of_nonneg_left ball (sq t))
  have lower : (t * D) * (t * D) < w * w := by
    have l1 : (t * D) * (t * D) ≤ (t * D) * (-w) := Int.mul_le_mul_of_nonneg_left (by omega) tD
    have l2 : (t * D) * (-w) < (-w) * (-w) := Int.mul_lt_mul_of_pos_right big (by omega)
    rw [Int.neg_mul_neg w w] at l2; omega
  rw [pq] at lower; omega

/-! ## One pair, start to finish. This also shows that the premises can be met, so the theorem is not about nothing. -/
def Cone (p : Int × Int × Int × Int) : Prop := 0 ≤ p.1 ∧ p.2.1 * p.2.1 + p.2.2.1 * p.2.2.1 + p.2.2.2 * p.2.2.2 ≤ p.1 * p.1
theorem four {p q : Int × Int × Int × Int} (h1 : p.1 = q.1) (h2 : p.2.1 = q.2.1) (h3 : p.2.2.1 = q.2.2.1) (h4 : p.2.2.2 = q.2.2.2) : p = q := by
  obtain ⟨a, b, c, d⟩ := p; obtain ⟨a', b', c', d'⟩ := q; simp_all
theorem square_sum (p r : Int) : (p + r) * (p + r) = p * p + 2 * (p * r) + r * r := by
  have a := Int.add_mul p r (p + r); have b := Int.mul_add p p r; have c := Int.mul_add r p r; have d := Int.mul_comm p r; omega
theorem cone_merges (p q : Int × Int × Int × Int) (hp : Cone p) (hq : Cone q) :
    Cone (p.1 + q.1, p.2.1 + q.2.1, p.2.2.1 + q.2.2.1, p.2.2.2 + q.2.2.2) := by
  obtain ⟨t, a, b, c⟩ := p; obtain ⟨t', a', b', c'⟩ := q; obtain ⟨p1, p2⟩ := hp; obtain ⟨q1, q2⟩ := hq
  simp only at p1 p2 q1 q2
  have k := ball_is_enough t' (-a') (-b') (-c') q1 (by rw [Int.neg_mul_neg, Int.neg_mul_neg, Int.neg_mul_neg]; exact q2) t a b c p1 p2
  rw [Int.mul_neg, Int.mul_neg, Int.mul_neg] at k
  refine ⟨by simp only; omega, ?_⟩
  simp only; rw [square_sum, square_sum, square_sum, square_sum]; omega

/-- The records of one pair: (t, a, b, c) stands for t·1 + a·X + b·Y + c·Z with whole-number weights. The answers are the cone of step 27. -/
def onePair : Records where
  R := Int × Int × Int × Int
  add p q := (p.1 + q.1, p.2.1 + q.2.1, p.2.2.1 + q.2.2.1, p.2.2.2 + q.2.2.2)
  smul n p := (n * p.1, n * p.2.1, n * p.2.2.1, n * p.2.2.2)
  zero := (0, 0, 0, 0)
  whole := (1, 0, 0, 0)
  assoc a b c := four (by simp only; omega) (by simp only; omega) (by simp only; omega) (by simp only; omega)
  comm a b := four (by simp only; omega) (by simp only; omega) (by simp only; omega) (by simp only; omega)
  zadd a := four (by simp only; omega) (by simp only; omega) (by simp only; omega) (by simp only; omega)
  one_smul a := four (Int.one_mul _) (Int.one_mul _) (Int.one_mul _) (Int.one_mul _)
  zero_smul a := four (Int.zero_mul _) (Int.zero_mul _) (Int.zero_mul _) (Int.zero_mul _)
  add_smul m n a := four (Int.add_mul _ _ _) (Int.add_mul _ _ _) (Int.add_mul _ _ _) (Int.add_mul _ _ _)
  smul_add m a b := four (Int.mul_add _ _ _) (Int.mul_add _ _ _) (Int.mul_add _ _ _) (Int.mul_add _ _ _)
  mul_smul m n a := four (Int.mul_assoc _ _ _).symm (Int.mul_assoc _ _ _).symm (Int.mul_assoc _ _ _).symm (Int.mul_assoc _ _ _).symm
  Answer := Cone
  nothing := ⟨by simp only; omega, by simp only; omega⟩
  merge := cone_merges
  complete a ha := ⟨(a.1, -a.2.1, -a.2.2.1, -a.2.2.2), 2 * a.1, ⟨ha.1, by simp only [Int.neg_mul_neg]; exact ha.2⟩,
    four (by simp only; omega) (by simp only; omega) (by simp only; omega) (by simp only; omega)⟩
def wX : onePair.R := ((0 : Int), (1 : Int), (0 : Int), (0 : Int))
def wY : onePair.R := ((0 : Int), (0 : Int), (1 : Int), (0 : Int))
def wZ : onePair.R := ((0 : Int), (0 : Int), (0 : Int), (1 : Int))
theorem the_three_words : Word (A := onePair) wX ∧ Word (A := onePair) wY ∧ Word (A := onePair) wZ := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> exact ⟨by decide, by decide⟩

/-- **One pair, forward.** Any rule for shares that meets the premises and is never negative is Born's rule for one point of the ball. -/
theorem one_pair_forward (S : Shares onePair) (whole : 0 < S.share onePair.whole) (pos : ∀ p, Cone p → 0 ≤ S.share p) :
    ∃ x y z : Int, x * x + y * y + z * z ≤ S.share onePair.whole * S.share onePair.whole ∧
      ∀ t a b c : Int, Cone (t, a, b, c) → S.share (t, a, b, c) = t * S.share onePair.whole + a * x + b * y + c * z := by
  have rule : ∀ t a b c : Int, Cone (t, a, b, c) →
      S.share (t, a, b, c) = t * S.share onePair.whole + a * reading S wX + b * reading S wY + c * reading S wZ := by
    intro t a b c h
    have e : pool (A := onePair) t [(c, wZ), (b, wY), (a, wX)] = (t, a, b, c) := by
      apply four <;> simp only [pool, onePair, wX, wY, wZ] <;> omega
    have k := born S [(c, wZ), (b, wY), (a, wX)] t (by
      intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with e | e | e <;> subst e
      · exact the_three_words.2.2
      · exact the_three_words.2.1
      · exact the_three_words.1) (by rw [e]; exact h)
    rw [e] at k; rw [k]; simp only [predicted]
  refine ⟨reading S wX, reading S wY, reading S wZ, ?_, rule⟩
  apply readings_lie_in_the_ball _ _ _ _ whole
  intro t a b c ht h
  rw [← rule t a b c ⟨ht, h⟩]; exact pos _ ⟨ht, h⟩

/-- **One pair, back.** Every point of the ball gives a rule that meets the premises and is never negative. So nothing more is forced. -/
theorem one_pair_back (D x y z : Int) (hD : 0 ≤ D) (ball : x * x + y * y + z * z ≤ D * D) :
    ∃ S : Shares onePair, S.share onePair.whole = D ∧ (∀ p, Cone p → 0 ≤ S.share p) ∧
      ∀ t a b c : Int, S.share (t, a, b, c) = t * D + a * x + b * y + c * z := by
  let f : Int × Int × Int × Int → Int := fun p => p.1 * D + p.2.1 * x + p.2.2.1 * y + p.2.2.2 * z
  have f1 : f (1, 0, 0, 0) = D := by simp only [f]; omega
  have fadd : ∀ p q : onePair.R, f (onePair.add p q) = f p + f q := by
    rintro ⟨t, a, b, c⟩ ⟨t', a', b', c'⟩; simp only [f, onePair, Int.add_mul]; omega
  refine ⟨⟨f, fun l n _ e => ?_⟩, f1, fun p h => ball_is_enough D x y z hD ball _ _ _ _ h.1 h.2, fun _ _ _ _ => rfl⟩
  have k : ∀ l : List onePair.R, sumShares f l = f (total onePair l) := by
    intro l; induction l with
    | nil => simp only [sumShares, total, f, onePair]; omega
    | cons p l ih => simp only [sumShares, total]; rw [fadd, ih]
  rw [k l, e]
  show f (n * 1, n * 0, n * 0, n * 0) = n * f (1, 0, 0, 0)
  rw [f1]; simp only [f, Int.mul_zero, Int.mul_one]; omega
end BornFromPools
#print axioms BornFromPools.shares_add
#print axioms BornFromPools.born
#print axioms BornFromPools.three_four_five
#print axioms BornFromPools.readings_lie_in_the_ball
#print axioms BornFromPools.ball_is_enough
#print axioms BornFromPools.one_pair_forward
#print axioms BornFromPools.one_pair_back
