/- Agent-written, 2026-12-28. Step 9 through a record (DERIVATION step 9; obl/README.md, "Distance, and what a record
tells"). Until now checked by number on 1,500 random records (obl_checks.py). Here for any number of cases and any record,
over any ordered field. A record gives each case a value Rl i; the answer is y i, 1 or -1. P keeps only the record: it
averages over the cases with the same record value. T is the signed answer.
- Keeping the record is symmetric and keeping it twice is keeping it once (P_symm, P_idem).
- The defect of asking twice through the record, P - (P T P)², is Lᵀ L with L = (1 - P) T P (defect_is_LL); it is zero
  exactly when every record value forces the answer (defect_zero_iff_forced).
- With J = 2 P - 1, the signed return done twice, (J T)², is -1 on what the record keeps exactly when every record value
  leaves the answer balanced (quarter_iff_balanced), and then on its image by T too (quarter_on_image). -/
open Lean.Grind
set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.deprecated false
namespace RecordTurn
variable {F : Type} [Field F] [LE F] [LT F] [Std.LawfulOrderLT F] [Std.IsLinearOrder F] [OrderedRing F]
theorem sq_nn (x : F) : 0 ≤ x * x := by have := OrderedRing.sq_nonneg (a := x); grind
theorem sq_zero (x : F) (h : x * x = 0) : x = 0 := by
  apply Classical.byContradiction; intro hn
  rcases (by grind : x < 0 ∨ 0 < x) with h1 | h1
  · have := OrderedRing.mul_pos (by grind : 0 < -x) (by grind : 0 < -x); grind
  · have := OrderedRing.mul_pos h1 h1; grind
/-- Sum over the cases 0 .. n-1 -/
def sm : Nat → (Nat → F) → F
  | 0, _ => 0
  | k + 1, f => sm k f + f k
theorem sm_congr (n : Nat) (f g : Nat → F) (h : ∀ i, i < n → f i = g i) : sm n f = sm n g := by
  induction n with
  | zero => rfl
  | succ k ih => simp only [sm]; rw [ih (fun i hi => h i (by omega)), h k (by omega)]
theorem sm_add (n : Nat) (f g : Nat → F) : sm n (fun i => f i + g i) = sm n f + sm n g := by
  induction n with
  | zero => simp only [sm]; grind
  | succ k ih => simp only [sm, ih]; grind
theorem sm_sub (n : Nat) (f g : Nat → F) : sm n (fun i => f i - g i) = sm n f - sm n g := by
  induction n with
  | zero => simp only [sm]; grind
  | succ k ih => simp only [sm, ih]; grind
theorem sm_mul (n : Nat) (a : F) (f : Nat → F) : sm n (fun i => a * f i) = a * sm n f := by
  induction n with
  | zero => simp only [sm]; grind
  | succ k ih => simp only [sm, ih]; grind
theorem sm_swap (n m : Nat) (h : Nat → Nat → F) : sm n (fun i => sm m (fun j => h i j)) = sm m (fun j => sm n (fun i => h i j)) := by
  induction n with
  | zero => simp only [sm]; induction m with
    | zero => rfl
    | succ k ih => simp only [sm, ← ih]; grind
  | succ k ih => simp only [sm]; rw [ih, ← sm_add]
theorem sm_nonneg (n : Nat) (f : Nat → F) (h : ∀ i, i < n → 0 ≤ f i) : 0 ≤ sm n f := by
  induction n with
  | zero => show (0:F) ≤ 0; grind
  | succ k ih => simp only [sm]; have := ih (fun i hi => h i (by omega)); have := h k (by omega); grind
theorem sm_sq_zero (n : Nat) (f : Nat → F) (h : sm n (fun i => f i * f i) = 0) : ∀ i, i < n → f i = 0 := by
  induction n with
  | zero => intro i hi; omega
  | succ k ih =>
    simp only [sm] at h
    have a := sm_nonneg k (fun i => f i * f i) (fun i _ => sq_nn (f i))
    have b := sq_nn (f k)
    have h1 : sm k (fun i => f i * f i) = 0 := by grind
    have h2 : f k * f k = 0 := by grind
    intro i hi
    rcases (by omega : i < k ∨ i = k) with hi | rfl
    · exact ih h1 i hi
    · exact sq_zero _ h2
theorem sm_zero (n : Nat) : sm n (fun _ => (0:F)) = 0 := by
  induction n with
  | zero => rfl
  | succ k ih => simp only [sm, ih]; grind
theorem sm_single (n i : Nat) (hi : i < n) (a : Nat → F) : sm n (fun j => (if j = i then 1 else 0) * a j) = a i := by
  induction n with
  | zero => omega
  | succ k ih =>
    simp only [sm]
    by_cases e : i = k
    · subst e
      rw [sm_congr _ _ (fun _ => 0) (fun j hj => by rw [if_neg (by omega)]; grind)]
      have : sm i (fun _ => (0:F)) = 0 := by induction i with
        | zero => rfl
        | succ m ih' => simp only [sm]; grind
      rw [this, if_pos rfl]; grind
    · rw [ih (by omega), if_neg (by omega)]; grind
/-! A record: case i has record value Rl i and answer y i, which is 1 or -1 -/
variable (n : Nat) (Rl : Nat → Nat) (y : Nat → F)
/-- 1 when cases i and j have the same record value -/
def ind (i j : Nat) : F := if Rl j = Rl i then 1 else 0
/-- How many cases share the record value of case i -/
def cnt (i : Nat) : F := sm n (fun j => ind Rl i j)
/-- Keep only the record: average over the cases with the same record value -/
def P (f : Nat → F) (i : Nat) : F := sm n (fun j => ind Rl i j * f j) / cnt n Rl i
/-- The answer, signed -/
def T (f : Nat → F) (i : Nat) : F := y i * f i
def ip (f g : Nat → F) : F := sm n (fun i => f i * g i)
theorem ind_symm (i j : Nat) : (ind Rl i j : F) = ind Rl j i := by
  simp only [ind]; by_cases h : Rl j = Rl i
  · rw [if_pos h, if_pos h.symm]
  · rw [if_neg h, if_neg (fun e => h e.symm)]
theorem ind_same (i j k : Nat) (h : Rl j = Rl i) : (ind Rl i k : F) = ind Rl j k := by simp only [ind, h]
theorem cnt_pos (i : Nat) (hi : i < n) : (0 : F) < cnt n Rl i := by
  simp only [cnt]
  have h1 := sm_nonneg n (fun j => (ind Rl i j : F)) (fun j _ => by simp only [ind]; split <;> grind)
  have : (1 : F) ≤ sm n (fun j => (ind Rl i j : F)) := by
    have e : sm n (fun j => (ind Rl i j : F)) = sm n (fun j => (if j = i then 1 else 0) * ind Rl i j) +
        sm n (fun j => (1 - (if j = i then 1 else 0)) * ind Rl i j) := by
      rw [← sm_add]; apply sm_congr; intro j _; grind
    rw [e, sm_single n i hi]
    have := sm_nonneg n (fun j => (1 - (if j = i then (1:F) else 0)) * ind Rl i j) (fun j _ => by
      simp only [ind]; split <;> split <;> grind)
    have hii : (ind Rl i i : F) = 1 := by simp [ind]
    rw [hii]; grind
  have := OrderedRing.zero_lt_one (R := F); grind
theorem cnt_same (i j : Nat) (h : Rl j = Rl i) : (cnt n Rl i : F) = cnt n Rl j := by
  simp only [cnt]; apply sm_congr; intro k _; exact ind_same (F := F) Rl i j k h
theorem P_same (f : Nat → F) (i j : Nat) (h : Rl j = Rl i) : P n Rl f i = P n Rl f j := by
  simp only [P]; rw [cnt_same n Rl i j h]; congr 1; apply sm_congr; intro k _; rw [ind_same Rl i j k h]
/-- Keeping only the record twice is keeping it once -/
theorem P_idem (f : Nat → F) (i : Nat) (hi : i < n) : P n Rl (P n Rl f) i = P n Rl f i := by
  have hc := cnt_pos (F := F) n Rl i hi
  rw [show P n Rl (P n Rl f) i = sm n (fun j => ind Rl i j * P n Rl f j) / cnt n Rl i from rfl]
  rw [sm_congr _ _ (fun j => P n Rl f i * ind Rl i j) (fun j _ => by
    simp only [ind]; split
    · rename_i h; rw [P_same n Rl f i j h]; grind
    · grind), sm_mul]
  show P n Rl f i * cnt n Rl i / cnt n Rl i = P n Rl f i
  have : (cnt n Rl i : F) ≠ 0 := by grind
  grind
/-- **Keeping the record is symmetric** (P_symm) -/
theorem P_symm (f g : Nat → F) : ip n (P n Rl f) g = ip n f (P n Rl g) := by
  simp only [ip, P]
  have l : sm n (fun i => sm n (fun j => ind Rl i j * f j) / cnt n Rl i * g i) =
      sm n (fun i => sm n (fun j => ind Rl i j * f j * g i / cnt n Rl i)) := by
    apply sm_congr; intro i _
    rw [show sm n (fun j => ind Rl i j * f j) / cnt n Rl i * g i = (g i / cnt n Rl i) * sm n (fun j => ind Rl i j * f j) by grind,
      ← sm_mul]; congr 1; funext j; grind
  have r : sm n (fun j => f j * (sm n (fun i => ind Rl j i * g i) / cnt n Rl j)) =
      sm n (fun j => sm n (fun i => ind Rl i j * f j * g i / cnt n Rl i)) := by
    apply sm_congr; intro j _
    rw [show f j * (sm n (fun i => ind Rl j i * g i) / cnt n Rl j) = (f j / cnt n Rl j) * sm n (fun i => ind Rl j i * g i) by grind,
      ← sm_mul]
    apply sm_congr; intro i _
    simp only [ind]; split
    · rename_i h; rw [if_pos h.symm, cnt_same n Rl i j h.symm]; grind
    · rename_i h; rw [if_neg (fun e => h e.symm)]; grind
  rw [l, r, sm_swap]
theorem T_symm (f g : Nat → F) : ip n (T y f) g = ip n f (T y g) := by
  simp only [ip, T]; apply sm_congr; intro i _; grind
theorem P_congr (f g : Nat → F) (h : ∀ j, j < n → f j = g j) (k : Nat) : P n Rl f k = P n Rl g k := by
  simp only [P]; congr 1; apply sm_congr; intro j hj; rw [h j hj]
theorem P_mul (c : F) (f : Nat → F) (k : Nat) : P n Rl (fun j => c * f j) k = c * P n Rl f k := by
  simp only [P]; rw [show (fun j => ind Rl k j * (c * f j)) = (fun j => c * (ind Rl k j * f j)) from funext fun j => by grind,
    sm_mul]; grind
theorem P_sub (f g : Nat → F) (k : Nat) : P n Rl (fun j => f j - g j) k = P n Rl f k - P n Rl g k := by
  simp only [P]; rw [show (fun j => ind Rl k j * (f j - g j)) = (fun j => ind Rl k j * f j - ind Rl k j * g j) from
    funext fun j => by grind, sm_sub]; grind
theorem ip_congr (f f' g g' : Nat → F) (hf : ∀ i, i < n → f i = f' i) (hg : ∀ i, i < n → g i = g' i) : ip n f g = ip n f' g' := by
  simp only [ip]; apply sm_congr; intro i hi; rw [hf i hi, hg i hi]
theorem ip_sub_right (f g h : Nat → F) : ip n f (fun i => g i - h i) = ip n f g - ip n f h := by
  simp only [ip]; rw [← sm_sub]; apply sm_congr; intro i _; grind
theorem ip_sub_left (f g h : Nat → F) : ip n (fun i => f i - g i) h = ip n f h - ip n g h := by
  simp only [ip]; rw [← sm_sub]; apply sm_congr; intro i _; grind
theorem ip_single (i : Nat) (hi : i < n) (h : Nat → F) : ip n (fun j => if j = i then 1 else 0) h = h i := by
  simp only [ip]; exact sm_single n i hi h
variable (hy : ∀ i, y i * y i = 1)
include hy
theorem TT (f : Nat → F) (i : Nat) : T y (T y f) i = f i := by
  simp only [T]; have := hy i; grind
/-- Ask, keep only the record, and see what of the answer is lost: L = (1 - P) T P -/
def L (f : Nat → F) (i : Nat) : F := T y (P n Rl f) i - P n Rl (T y (P n Rl f)) i
/-- The defect of asking twice through the record: P - (P T P)² -/
def Df (g : Nat → F) (i : Nat) : F := P n Rl g i - P n Rl (T y (P n Rl (T y (P n Rl g)))) i
omit hy in
theorem P_idem' (f : Nat → F) : ∀ i, i < n → P n Rl (P n Rl f) i = P n Rl f i := fun i hi => P_idem n Rl f i hi
/-- **The defect is L L** (defect_is_LL): for all f, g, ⟨L f, L g⟩ = ⟨f, Df g⟩. So Df = Lᵀ L -/
theorem defect_is_LL (f g : Nat → F) : ip n (L n Rl y f) (L n Rl y g) = ip n f (Df n Rl y g) := by
  unfold L Df
  rw [ip_sub_left, ip_sub_right, ip_sub_right, ip_sub_right]
  generalize hu : T y (P n Rl f) = u
  generalize hw : T y (P n Rl g) = w
  have a : ip n (P n Rl u) w = ip n u (P n Rl w) := P_symm n Rl u w
  have b : ip n (P n Rl u) (P n Rl w) = ip n u (P n Rl w) := by
    rw [P_symm]; exact ip_congr n _ _ _ _ (fun _ _ => rfl) (P_idem' n Rl w)
  have c : ip n u w = ip n f (P n Rl g) := by
    rw [← hu, ← hw, T_symm, ip_congr n _ (P n Rl f) _ (P n Rl g) (fun _ _ => rfl) (fun i _ => TT y hy _ i), P_symm]
    exact ip_congr n _ _ _ _ (fun _ _ => rfl) (P_idem' n Rl g)
  have d : ip n u (P n Rl w) = ip n f (P n Rl (T y (P n Rl w))) := by
    rw [← hu, T_symm, P_symm]
  rw [a, b, c, d]; grind
/-- Forced: every record value leaves one answer -/
def forced : Prop := ∀ i j, i < n → j < n → Rl i = Rl j → y i = y j
omit hy in
theorem P_ind (i0 k : Nat) (hk : k < n) : P n Rl (fun j => (ind Rl i0 j : F)) k = (ind Rl i0 k : F) := by
  have hc := cnt_pos (F := F) n Rl k hk
  have : (cnt n Rl k : F) ≠ 0 := by grind
  simp only [P]
  by_cases h : Rl k = Rl i0
  · rw [sm_congr _ _ (fun j => ind Rl k j) (fun j _ => by rw [ind_same (F := F) Rl k i0 j h.symm]; simp only [ind]; split <;> grind)]
    show cnt n Rl k / cnt n Rl k = _
    simp only [ind, h]; grind
  · rw [sm_congr _ _ (fun _ => 0) (fun j _ => by simp only [ind]; split <;> split <;> grind)]
    have : sm n (fun _ => (0:F)) = 0 := by
      have := sm_mul n 0 (fun _ => (0:F)); grind
    rw [this]; simp only [ind]; rw [if_neg h]; grind
/-- **The defect is zero exactly when the answer is forced at every record value** (defect_zero_iff_forced) -/
theorem defect_zero_iff_forced : (∀ g i, i < n → Df n Rl y g i = 0) ↔ forced n Rl y := by
  constructor
  · intro hD i0 j0 hi0 hj0 e
    have z := defect_is_LL n Rl y hy (fun j => ind Rl i0 j) (fun j => ind Rl i0 j)
    rw [ip_congr n _ _ _ (fun _ => 0) (fun _ _ => rfl) (fun i hi => hD _ i hi)] at z
    have z0 : ip n (fun j => ind Rl i0 j) (fun _ => (0:F)) = 0 := by
      simp only [ip]; rw [sm_congr _ _ (fun _ => 0) (fun i _ => by grind), sm_zero]
    rw [z0] at z
    have Lz := sm_sq_zero n _ z
    have A := Lz i0 hi0; have B := Lz j0 hj0
    simp only [L] at A B
    have pa := P_ind (F := F) n Rl i0 i0 hi0; have pb := P_ind (F := F) n Rl i0 j0 hj0
    have same := P_same n Rl (T y (P n Rl (fun j => ind Rl i0 j))) i0 j0 e.symm
    simp only [T] at A B same
    rw [pa] at A; rw [pb] at B
    have i1 : (ind Rl i0 i0 : F) = 1 := by simp [ind]
    have i2 : (ind Rl i0 j0 : F) = 1 := by simp [ind, e]
    rw [i1] at A; rw [i2] at B
    grind
  · intro hf g i hi
    have Lz : ∀ f k, k < n → L n Rl y f k = 0 := by
      intro f k hk
      have hc := cnt_pos (F := F) n Rl k hk
      have : (cnt n Rl k : F) ≠ 0 := by grind
      simp only [L]
      rw [show P n Rl (T y (P n Rl f)) k = sm n (fun j => ind Rl k j * (y j * P n Rl f j)) / cnt n Rl k from rfl]
      rw [sm_congr _ _ (fun j => (y k * P n Rl f k) * ind Rl k j) (fun j hj => by
        simp only [ind]; split
        · rename_i h; rw [hf j k hj hk h, P_same n Rl f k j h]; grind
        · grind), sm_mul]
      show y k * P n Rl f k - y k * P n Rl f k * cnt n Rl k / cnt n Rl k = 0
      grind
    have := defect_is_LL n Rl y hy (fun j => if j = i then 1 else 0) g
    rw [ip_single n i hi] at this
    rw [← this, ip_congr n _ (fun _ => 0) _ (fun _ => 0) (fun k hk => Lz _ k hk) (fun k hk => Lz _ k hk)]
    simp only [ip]; rw [sm_congr _ _ (fun _ => 0) (fun i _ => by grind), sm_zero]
/-- Balanced: at every record value the answers add up to zero -/
def balanced : Prop := ∀ i, i < n → sm n (fun j => ind Rl i j * y j) = 0
/-- J = 2 P - 1, then T: the signed return through the record -/
def JT (v : Nat → F) (k : Nat) : F := 2 * P n Rl (T y v) k - T y v k
/-- **The signed return, done twice, is -1 exactly when every record value leaves the answer balanced**
(quarter_iff_balanced). On everything the record keeps, and on its image by T -/
theorem quarter_iff_balanced :
    (∀ f k, k < n → JT n Rl y (JT n Rl y (P n Rl f)) k = - P n Rl f k) ↔ balanced n Rl y := by
  have Q_of_bal : balanced n Rl y → ∀ f k, k < n → P n Rl (T y (P n Rl f)) k = 0 := by
    intro hb f k hk
    have hc := cnt_pos (F := F) n Rl k hk
    rw [show P n Rl (T y (P n Rl f)) k = sm n (fun j => ind Rl k j * (y j * P n Rl f j)) / cnt n Rl k from rfl]
    rw [sm_congr _ _ (fun j => P n Rl f k * (ind Rl k j * y j)) (fun j _ => by
      simp only [ind]; split
      · rename_i h; rw [P_same n Rl f k j h]; grind
      · grind), sm_mul, hb k hk]
    grind
  -- JT (JT (P f)) = 4 P T Q f - P f - 2 T Q f, with Q f = P T P f
  have expand : ∀ f k, k < n → JT n Rl y (JT n Rl y (P n Rl f)) k =
      4 * P n Rl (T y (P n Rl (T y (P n Rl f)))) k - P n Rl f k - 2 * (y k * P n Rl (T y (P n Rl f)) k) := by
    intro f k hk
    have tv : ∀ j, T y (JT n Rl y (P n Rl f)) j = 2 * T y (P n Rl (T y (P n Rl f))) j - P n Rl f j := by
      intro j; simp only [JT, T]; have := hy j; grind
    simp only [JT]
    rw [P_congr n Rl _ _ (fun j _ => tv j), P_sub, P_mul, P_idem n Rl f k hk]
    simp only [T, JT]; have := hy k; grind
  constructor
  · intro H i hi
    -- from the hypothesis: 4 P T Q f = 2 T Q f on every case, for every f
    have key : ∀ f k, k < n → 4 * P n Rl (T y (P n Rl (T y (P n Rl f)))) k = 2 * (y k * P n Rl (T y (P n Rl f)) k) := by
      intro f k hk; have := H f k hk; rw [expand f k hk] at this; grind
    have Pk : ∀ f k, k < n → P n Rl (T y (P n Rl (T y (P n Rl f)))) k = 0 := by
      intro f k hk
      have e1 := P_congr n Rl _ _ (fun j hj => key f j hj) k
      rw [P_mul, P_mul, P_idem n Rl _ k hk] at e1
      have e1' : P n Rl (fun j => y j * P n Rl (T y (P n Rl f)) j) k = P n Rl (T y (P n Rl (T y (P n Rl f)))) k := rfl
      rw [e1'] at e1; grind
    have Q0 : ∀ f k, k < n → P n Rl (T y (P n Rl f)) k = 0 := by
      intro f k hk
      have := key f k hk; rw [Pk f k hk] at this
      have h2 : y k * (y k * P n Rl (T y (P n Rl f)) k) = 0 := by grind
      have := hy k; grind
    -- take f = 1: P 1 = 1, and P T 1 is the average answer
    have one : ∀ k, k < n → P n Rl (fun _ => (1:F)) k = 1 := by
      intro k hk; have hc := cnt_pos (F := F) n Rl k hk
      show sm n (fun j => ind Rl k j * 1) / cnt n Rl k = 1
      rw [show (fun j => (ind Rl k j : F) * 1) = (fun j => ind Rl k j) from funext fun j => by grind]
      show cnt n Rl k / cnt n Rl k = 1
      grind
    have q := Q0 (fun _ => 1) i hi
    have hc := cnt_pos (F := F) n Rl i hi
    rw [P_congr n Rl _ (fun j => y j) (fun j hj => by simp only [T]; rw [one j hj]; grind)] at q
    show sm n (fun j => ind Rl i j * y j) = 0
    have : sm n (fun j => ind Rl i j * y j) / cnt n Rl i = 0 := q
    have : (cnt n Rl i : F) ≠ 0 := by grind
    grind
  · intro hb f k hk
    rw [expand f k hk, Q_of_bal hb f k hk]
    rw [P_congr n Rl _ (fun _ => 0) (fun j hj => by simp only [T]; rw [Q_of_bal hb f j hj]; grind)]
    have : P n Rl (fun _ => (0:F)) k = 0 := by
      have := P_mul n Rl 0 (fun _ => (0:F)) k; grind
    rw [this]; grind
/-- **And on the image by T** (quarter_on_image): when balanced, the signed return done twice is -1 on T P f too -/
theorem quarter_on_image (hb : balanced n Rl y) (f : Nat → F) (k : Nat) (hk : k < n) :
    JT n Rl y (JT n Rl y (T y (P n Rl f))) k = - T y (P n Rl f) k := by
  have Q0 : ∀ j, j < n → P n Rl (T y (P n Rl f)) j = 0 := (quarter_iff_balanced n Rl y hy).2 hb |> fun _ => by
    intro j hj
    have hc := cnt_pos (F := F) n Rl j hj
    rw [show P n Rl (T y (P n Rl f)) j = sm n (fun i => ind Rl j i * (y i * P n Rl f i)) / cnt n Rl j from rfl]
    rw [sm_congr _ _ (fun i => P n Rl f j * (ind Rl j i * y i)) (fun i _ => by
      simp only [ind]; split
      · rename_i h; rw [P_same n Rl f j i h]; grind
      · grind), sm_mul, hb j hj]
    grind
  have first : ∀ j, j < n → JT n Rl y (T y (P n Rl f)) j = P n Rl f j := by
    intro j hj
    simp only [JT]
    rw [P_congr n Rl _ (P n Rl f) (fun i _ => TT y hy _ i), P_idem n Rl f j hj, TT y hy]; grind
  show 2 * P n Rl (T y (JT n Rl y (T y (P n Rl f)))) k - T y (JT n Rl y (T y (P n Rl f))) k = - T y (P n Rl f) k
  rw [P_congr n Rl _ (T y (P n Rl f)) (fun j hj => by simp only [T]; rw [first j hj]), Q0 k hk]
  simp only [T]; rw [first k hk]; grind
end RecordTurn
#print axioms RecordTurn.P_symm
#print axioms RecordTurn.P_idem
#print axioms RecordTurn.defect_is_LL
#print axioms RecordTurn.defect_zero_iff_forced
#print axioms RecordTurn.quarter_iff_balanced
#print axioms RecordTurn.quarter_on_image
