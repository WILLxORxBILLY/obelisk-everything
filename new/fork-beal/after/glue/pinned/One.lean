import Init

/-!
Binary incoming-fibre certificates. The two choices are the supplied
letters. An empty list means that this row demands no incoming copies.
The lemmas hold even for lists with repetitions, hence also for ordinary
partial deterministic controllers. They need no new language operations.
-/

namespace One
variable {S : Type}

def sum (l : List S) (x : S → Nat) : Nat :=
  match l with
  | [] => 0
  | s::ss => x s + sum ss x

theorem sum_mono (l : List S) {x y : S → Nat} (h : ∀ i, x i ≤ y i) :
    sum l x ≤ sum l y := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons i ss ih => exact Nat.add_le_add (h i) ih

theorem sum_tight (l : List S) {x y : S → Nat} (h : ∀ i, x i ≤ y i)
    (le : sum l y ≤ sum l x) : ∀ i ∈ l, x i = y i := by
  induction l with
  | nil => simp
  | cons i ss ih =>
    have hi := h i
    have hs := sum_mono ss h
    simp only [sum] at le
    intro j hj
    rcases List.mem_cons.mp hj with rfl | hj
    · omega
    · exact ih (by omega) j hj

theorem sum_add (l : List S) (x y : S → Nat) :
    sum l (fun i => x i + y i) = sum l x + sum l y := by
  induction l with
  | nil => rfl
  | cons i ss ih => simp only [sum, ih]; omega

theorem sum_scale (l : List S) (x : S → Nat) (k : Nat) :
    sum l (fun i => k * x i) = k * sum l x := by
  induction l with
  | nil => simp [sum]
  | cons i ss ih => simp only [sum, ih, Nat.mul_add]

def width (n : Nat) := if n ≤ 1 then 0 else (n-1).log2 + 1

theorem width_iff {n k : Nat} : width n ≤ k ↔ n ≤ 2^k := by
  by_cases h : n ≤ 1
  · have pow := Nat.pow_pos (n := k) (by decide : 0 < 2)
    simp only [width, h, ↓reduceIte]
    omega
  · simp only [width, h, ↓reduceIte, Nat.add_one_le_iff]
    rw [Nat.log2_lt (by omega : n-1 ≠ 0)]
    omega

/-- The precise threshold available from a lower count alone. -/
theorem budget_iff (L U : Nat) : width U ≤ width L + 1 ↔ U ≤ 2 * 2^(width L) := by
  rw [width_iff, Nat.pow_succ, Nat.mul_comm]

theorem budget {L C U : Nat} (lower : L ≤ C) (fits : U ≤ 2 * 2^(width L)) :
    width U ≤ width C + 1 := by
  have mono : width L ≤ width C :=
    width_iff.mpr (Nat.le_trans lower (width_iff.mp (Nat.le_refl _)))
  exact Nat.le_trans ((budget_iff L U).mpr fits) (Nat.add_le_add_right mono 1)

theorem factor_two {L C U : Nat} (lower : L ≤ C) (factor : U ≤ 2*L) :
    width U ≤ width C + 1 :=
  budget lower (Nat.le_trans factor (Nat.mul_le_mul_left 2 (width_iff.mp (Nat.le_refl _))))

abbrev Rows (S : Type) := S → Bool → List S

def Fit (src : Rows S) (x : S → Nat) :=
  ∀ i, 1 ≤ x i ∧ ∀ a, sum (src i a) x ≤ 2 * x i

variable {src : Rows S} {x y : S → Nat}

theorem meet (u : Fit src x) (v : Fit src y) :
    Fit src (fun i => min (x i) (y i)) := by
  intro i
  dsimp only
  refine ⟨by have := u i; have := v i; omega, ?_⟩
  intro a
  have ux := Nat.le_trans (sum_mono (src i a)
    (fun j => Nat.min_le_left (x j) (y j))) ((u i).2 a)
  have vy := Nat.le_trans (sum_mono (src i a)
    (fun j => Nat.min_le_right (x j) (y j))) ((v i).2 a)
  omega

/-- Accepted allocations need not be optimal, even on a nonempty graph
where the minimum is unique. Every positive scaling is accepted. -/
theorem scale_fit (hx : Fit src x) {k : Nat} (hk : 0 < k) :
    Fit src (fun i => k * x i) := by
  intro i
  refine ⟨Nat.mul_pos hk (hx i).1, ?_⟩
  intro a
  rw [sum_scale, Nat.mul_left_comm 2 k]
  exact Nat.mul_le_mul_left k ((hx i).2 a)

theorem multiple (hx : Fit src x) (i : S) :
    ∃ y, Fit src y ∧ x i < y i := by
  refine ⟨_, scale_fit hx (k:=2) (by decide), ?_⟩
  have h := (hx i).1
  omega

def Minimizes (src : Rows S) (ss : List S) (x : S → Nat) :=
  Fit src x ∧ ∀ y, Fit src y → sum ss x ≤ sum ss y

theorem least {ss : List S} (all : ∀ i, i ∈ ss)
    (u : Minimizes src ss x) (v : Fit src y) : ∀ i, x i ≤ y i := by
  intro i
  have eq := sum_tight ss (fun j => Nat.min_le_left (x j) (y j))
    (u.2 _ (meet u.1 v)) i (all i)
  omega

theorem unique {ss : List S} (all : ∀ i, i ∈ ss)
    (u : Minimizes src ss x) (v : Minimizes src ss y) : x = y := by
  funext i
  exact Nat.le_antisymm (least all u v.1 i) (least all v u.1 i)

def half (n : Nat) := (n+1)/2
def step (src : Rows S) (x : S → Nat) (i : S) :=
  max (x i) (max (half (sum (src i false) x)) (half (sum (src i true) x)))

theorem fixed (pos : ∀ i, 1 ≤ x i) : Fit src x ↔ step src x = x := by
  constructor
  · intro h
    funext i
    have := (h i).2 false
    have := (h i).2 true
    unfold step half
    omega
  · intro h i
    have eq := congrFun h i
    unfold step half at eq
    refine ⟨pos i, ?_⟩
    intro a
    cases a <;> omega

theorem monotone (src : Rows S) (h : ∀ j, x j ≤ y j) :
    ∀ i, step src x i ≤ step src y i := by
  intro i
  have hx := h i
  have lo := sum_mono (src i false) h
  have hi := sum_mono (src i true) h
  unfold step half
  omega

theorem subadditive (src : Rows S) (x y : S → Nat) (i : S) :
    step src (fun j => x j + y j) i ≤ step src x i + step src y i := by
  unfold step half
  simp only [sum_add]
  omega

theorem subscale (src : Rows S) (x : S → Nat) (k : Nat) (i : S) :
    step src (fun j => k*x j) i ≤ k * step src x i := by
  induction k with
  | zero => unfold step half; rw [sum_scale, sum_scale]; simp
  | succ k ih =>
    simp only [Nat.succ_mul]
    exact Nat.le_trans (subadditive src (fun j => k*x j) x i) (Nat.add_le_add_right ih _)

theorem lower_step (v : Fit src y) (h : ∀ j, x j ≤ y j) :
    ∀ i, step src x i ≤ y i := by
  have eq := (fixed (fun j => (v j).1)).mp v
  intro i
  exact Nat.le_trans (monotone src h i) (Nat.le_of_eq (congrFun eq i))


namespace Local

/-- A bit test is a pair of a variable and a prescribed Boolean value.
Forbidden tuples specify all assignments excluded on those variables. -/
abbrev Tests (S : Type) := List (S × Bool)
abbrev Counts (S : Type) := Tests S → Nat
def Respects (x : S → Bool) (c : Tests S) := ∀ p ∈ c, x p.1 = p.2

/-- Ordinary consistent subset tables give these list counts by ignoring
duplicate identical requests and assigning zero to contradictory tuples.
Only the displayed equations to the declared depth are needed. -/
structure Tables (F : Tests S → Prop) (depth : Nat) (μ : Counts S) : Prop where
  perm : ∀ l l' : Tests S, l.length ≤ depth → l.Perm l' → μ l = μ l'
  split : ∀ (l : Tests S) (i : S), l.length < depth →
    μ ((i,false)::l) + μ ((i,true)::l) = μ l
  forbid : ∀ c, F c → c.length ≤ depth → μ c = 0

variable {μ : Counts S} {F : Tests S → Prop} {d : Nat}

theorem smaller (h : Tables F d μ) (p : S × Bool) (l : Tests S) (hl : l.length < d) :
    μ (p::l) ≤ μ l := by
  rcases p with ⟨i,b⟩
  have eq := h.split l i hl
  cases b <;> omega

theorem project (h : Tables F d μ) (p : S × Bool) (l : Tests S)
    (hl : l.length < d) : μ (p::l) ≤ μ [p] := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons q l ih =>
    simp only [List.length_cons] at hl
    rw [h.perm _ _ (by simp; omega) (List.Perm.swap q p l)]
    exact Nat.le_trans (smaller h q (p::l) (by simp; omega)) (ih (by omega))

/-- Retain one positive branch. It realizes a valid table one level lower. -/
theorem pin (h : Tables F (d+1) μ) (p : S × Bool) :
    Tables F d (fun l => μ (p::l)) := by
  constructor
  · intro l l' le eq
    exact h.perm _ _ (by simp; omega) (List.Perm.cons p eq)
  · intro l i le
    rw [h.perm _ _ (by simp; omega) (List.Perm.swap (i,false) p l),
        h.perm _ _ (by simp; omega) (List.Perm.swap (i,true) p l)]
    exact h.split _ i (by simp; omega)
  · intro c bad le
    exact Nat.eq_zero_of_le_zero (Nat.le_trans (smaller h p c (by omega))
      (Nat.le_of_eq (h.forbid c bad (by omega))))

def Split (μ : Counts S) := ∃ i, 0 < μ [(i, false)] ∧ 0 < μ [(i, true)]

/-- With no split, the same assignment respects every positive local
requirement. No extension to a global probability table is assumed. -/
theorem no_split (h : Tables F d μ) (k : 0 < μ []) (nosplit : ¬ Split μ)
    (arity : ∀ c, F c → c.length ≤ d) :
    ∃ x : S → Bool, ∀ c, F c → ¬Respects x c := by
  let x := fun i => decide (μ [(i, false)] = 0)
  have zero : ∀ (i : S) (b : Bool), x i = b → μ [(i,!b)] = 0 := by
    intro i b eq
    have cannot : ¬(0 < μ [(i,false)] ∧ 0 < μ [(i,true)]) :=
      fun pair => nosplit ⟨i,pair⟩
    cases b <;> simp [x] at eq ⊢ <;> omega
  have full : ∀ c : Tests S, c.length ≤ d → Respects x c → μ c = μ [] := by
    intro c
    induction c with
    | nil => intro _ _; rfl
    | cons p l ih =>
      rcases p with ⟨i,b⟩
      intro le agree
      have lt : l.length < d := by simp only [List.length_cons] at le; omega
      have head : x i = b := agree (i,b) (by simp)
      have pr := project h (i,!b) l lt
      rw [zero i b head] at pr
      have pair := h.split l i lt
      have tail := ih (by omega) (fun q hq => agree q (List.mem_cons_of_mem _ hq))
      cases b <;> simp only [Bool.not_false,Bool.not_true] at pr <;> omega
  exact ⟨x, fun c bad agree => by
    have a := full c (arity c bad) agree
    have b := h.forbid c bad (arity c bad)
    omega⟩

theorem minority (h : Tables F d μ) (hd : 0 < d) (s : Split μ) :
    ∃ p : S × Bool, 0 < μ [p] ∧ 2 * μ [p] ≤ μ [] := by
  obtain ⟨i,a,b⟩ := s
  have k := h.split [] i hd
  rcases Nat.le_total (μ [(i,false)]) (μ [(i,true)]) with le|le
  · exact ⟨(i,false),a,by omega⟩
  · exact ⟨(i,true),b,by omega⟩

/-- Depth r+j suffices at arity r when the total is below 2^(j+1). -/
theorem extraction {r j : Nat} (arity : ∀ c, F c → c.length ≤ r)
    (h : Tables F (r+j) μ) (pos : 0 < μ []) (limit : μ [] < 2^(j+1)) :
    ∃ x : S → Bool, ∀ c, F c → ¬Respects x c := by
  induction j generalizing μ with
  | zero =>
    by_cases hr : 0 < r
    · apply no_split h pos _ arity
      intro s
      obtain ⟨p,a,b⟩ := minority h hr s
      omega
    · refine ⟨fun _ => false, ?_⟩
      intro c bad _
      have len := arity c bad
      have eq : c = [] := List.length_eq_zero_iff.mp (by omega)
      subst c
      have := h.forbid [] bad (by simp)
      omega
  | succ j ih =>
    by_cases s : Split μ
    · obtain ⟨p,a,b⟩ := minority h (by omega) s
      apply ih (pin h p) a
      rw [Nat.pow_succ _ (j+1)] at limit
      omega
    · exact no_split h pos s (fun c bad => Nat.le_trans (arity c bad) (by omega))

theorem depth_three {K : Nat} (arity : ∀ c, F c → c.length ≤ 3)
    (h : Tables F (3+K.log2) μ) (pos : 0 < μ []) (limit : μ [] ≤ K) :
    ∃ x : S → Bool, ∀ c, F c → ¬Respects x c :=
  extraction arity h pos (Nat.lt_of_le_of_lt limit Nat.lt_log2_self)

end Local

theorem paired_penalty (z M : Int) (pos : 0 < M) :
    (-z) % M + z % M = if z % M = 0 then 0 else M := by
  simp only [Int.neg_emod, Int.dvd_iff_emod_eq_zero, Int.natAbs_of_nonneg (Int.le_of_lt pos)]
  split <;> omega


/-- A single affine comparison follows from its two endpoints. -/
theorem endpoints {A B C D t K : Nat} (lt : t ≤ K) (zero : A ≤ C)
    (last : A + K*B ≤ C + K*D) : A + t*B ≤ C + t*D := by
  rcases Nat.le_total B D with h|h
  · exact Nat.add_le_add zero (Nat.mul_le_mul_left t h)
  · have h1 := Nat.mul_le_mul_left (K-t) h
    have eq1 : K*B = t*B + (K-t)*B := by rw [← Nat.add_mul, Nat.add_sub_of_le lt]
    have eq2 : K*D = t*D + (K-t)*D := by rw [← Nat.add_mul, Nat.add_sub_of_le lt]
    omega

def line (x d : S → Nat) (t : Nat) := fun j => x j + t*d j

/-- For each coordinate of a stage, use one and the same witness at both
endpoints. The old-coordinate option is bookkeeping for inflationary step. -/
def Stage (src : Rows S) (K : Nat) (x d y e : S → Nat) :=
  ∀ i, (y i ≤ x i ∧ line y e K i ≤ line x d K i) ∨
       ∃ a, 2*y i ≤ sum (src i a) x + 1 ∧
            2*line y e K i ≤ sum (src i a) (line x d K) + 1

theorem affine_row {d e : S → Nat} {i : S} {r : List S} {t K : Nat}
    (lt : t ≤ K) (zero : 2*y i ≤ sum r x + 1)
    (last : 2*line y e K i ≤ sum r (line x d K) + 1) :
    line y e t i ≤ half (sum r (line x d t)) := by
  unfold line at last ⊢
  rw [sum_add, sum_scale, Nat.mul_add, Nat.mul_left_comm 2 K] at last
  have h := endpoints (B:=2*e i) (D:=sum r d) lt zero (by omega)
  rw [sum_add, sum_scale]
  unfold half
  rw [Nat.mul_left_comm t 2] at h
  omega

theorem interpolate {d e : S → Nat} {K t : Nat}
    (h : Stage src K x d y e) (lt : t ≤ K) :
    ∀ i, line y e t i ≤ step src (line x d t) i := by
  intro i
  unfold step
  rcases h i with ⟨h1,h2⟩|⟨a,h1,h2⟩
  · exact Nat.le_trans (endpoints lt h1 h2) (Nat.le_max_left _ _)
  · have h3 := affine_row (d:=d) (e:=e) lt h1 h2
    cases a <;> omega

/-- A period may consist of several distinct stage witnesses. -/
def Carries (src : Rows S) (K : Nat) (x d y e : S → Nat) :=
  ∀ (z : S → Nat), Fit src z → ∀ t, t ≤ K →
    (∀ i, line x d t i ≤ z i) → ∀ i, line y e t i ≤ z i

theorem stage_carries {d e : S → Nat} {K : Nat} (h : Stage src K x d y e) :
    Carries src K x d y e := by
  intro z v t lt base i
  exact Nat.le_trans (interpolate h lt i) (lower_step v base i)

theorem concatenate {d e w f : S → Nat} {K : Nat}
    (p : Carries src K x d y e) (q : Carries src K y e w f) :
    Carries src K x d w f :=
  fun z v t lt base => q z v t lt (p z v t lt base)

/-- K+1 whole periods can be skipped with a common affine witness.
Each repeated stage family checks transitions at t=0 and t=K.
This certifies a lower bound without any extra physical step. -/
theorem jump {d z : S → Nat} {K : Nat}
    (period : Carries src K x d (fun i => x i + d i) d)
    (v : Fit src z) (base : ∀ i, x i ≤ z i) :
    ∀ i, line x d (K+1) i ≤ z i := by
  suffices all : ∀ t : Nat, t ≤ K+1 → ∀ i, line x d t i ≤ z i from
    all _ (Nat.le_refl _)
  intro t
  induction t with
  | zero => intro _; simpa [line] using base
  | succ t ih =>
    intro lt i
    have h := period z v t (by omega) (ih (by omega)) i
    unfold line at h ⊢
    change x i + d i + t*d i ≤ z i at h
    rw [Nat.succ_mul]
    omega


namespace Guard

def down (v : S → Nat) (D : Nat) := fun i => v i / D

theorem floor_load (l : List S) (v : S → Nat) (D : Nat) :
    D * sum l (down v D) ≤ sum l v := by
  rw [← sum_scale]
  apply sum_mono
  intro i
  exact Nat.le_of_add_right_le (Nat.le_of_eq (Nat.div_add_mod (v i) D))

/-- The uniform D-1 allowance is strictly smaller than the familiar D
for a fixed common denominator. No per-source allowance appears. -/
theorem floor_row {D : Nat} (pos : 0 < D) (v : S → Nat) (i : S) (l : List S)
    (slack : sum l v + (D-1) ≤ 2*v i) :
    sum l (down v D) ≤ 2 * down v D i := by
  have loads := floor_load l v D
  have rem := Nat.mod_lt (v i) pos
  have dec := Nat.div_add_mod (v i) D
  apply Nat.le_of_lt_succ
  suffices h : D * sum l (down v D) < D * (2 * down v D i + 1) from
    Nat.lt_of_mul_lt_mul_left h
  rw [Nat.mul_add, Nat.mul_left_comm D 2, Nat.mul_one]
  change D * sum l (down v D) < 2 * (D * (v i / D)) + D
  omega

/-- An even *rounded* incoming load needs no extra rational slack. -/
theorem even_row {D : Nat} (pos : 0 < D) (v : S → Nat) (i : S) (l : List S)
    (weak : sum l v ≤ 2*v i) (even : sum l (down v D) % 2 = 0) :
    sum l (down v D) ≤ 2 * down v D i := by
  have loads := floor_load l v D
  have rem := Nat.mod_lt (v i) pos
  have dec := Nat.div_add_mod (v i) D
  have gap : sum l (down v D) < 2 * down v D i + 2 := by
    apply Nat.lt_of_mul_lt_mul_left (a:=D)
    rw [Nat.mul_add, Nat.mul_left_comm D 2]
    change D * sum l (down v D) < 2 * (D * (v i / D)) + D * 2
    omega
  omega

/-- At the target v=2D−1 three distinct unit sources disprove the D−2
version of the uniform row test, for every denominator D≥2. -/
theorem sharp {D : Nat} (h : 2 ≤ D) :
    D+D+D + (D-2) = 2*(2*D-1) ∧
    2*((2*D-1)/D) < D/D + D/D + D/D := by
  have p : 0 < D := by omega
  rw [Nat.div_self p]
  have small : (2*D-1)/D < 2 := (Nat.div_lt_iff_lt_mul p).mpr (by omega)
  omega

abbrev Mask (S : Type) := S → Bool → Bool

def Bound (src : Rows S) (guard : Mask S) (D : Nat) (v : S → Nat) :=
  ∀ i, D ≤ v i ∧ ∀ a, sum (src i a) v + (if guard i a then D else 0) ≤ 2*v i

def EvenRows (src : Rows S) (guard : Mask S) (x : S → Nat) :=
  ∀ i a, guard i a = false → sum (src i a) x % 2 = 0

variable {guard : Mask S} {D : Nat} {v c b : S → Nat}

theorem floor_fit (hd : 0 < D) (bd : Bound src guard D v)
    (even : EvenRows src guard (down v D)) : Fit src (down v D) := by
  intro i
  refine ⟨?_, ?_⟩
  · have le := (bd i).1
    unfold down
    apply Nat.not_lt.mp
    intro bad
    have lt : v i / D < 1 := by omega
    have := (Nat.div_lt_iff_lt_mul hd).mp lt
    rw [Nat.one_mul] at this
    omega
  · intro a
    have row := (bd i).2 a
    cases eq : guard i a with
    | false =>
      simp [eq] at row
      exact even_row hd _ _ _ row (even i a eq)
    | true =>
      simp [eq] at row
      exact floor_row hd _ _ _ (by omega)

/-- A comparison vector g = 2c − b need not be computed by the allocator.
Discount b can come from any nonnegative integer vector. -/
theorem discount {g : S → Nat} (fit : Fit src c)
    (pos : ∀ i, 1 ≤ g i) (eq : ∀ i, g i + b i = 2*c i)
    (charge : ∀ i a, (if guard i a then 1 else 0) + 2*b i ≤
      sum (src i a) b + 2*(2*c i - sum (src i a) c)) :
    Bound src guard D (fun i => D*g i) := by
  intro i
  refine ⟨?_, ?_⟩
  · have h := Nat.mul_le_mul_left D (pos i)
    rwa [Nat.mul_one] at h
  · intro a
    rw [sum_scale, Nat.mul_left_comm 2 D]
    have eqRow : sum (src i a) g + sum (src i a) b = 2 * sum (src i a) c := by
      rw [← sum_add, show (fun j => g j + b j) = (fun j => 2*c j) from funext eq, sum_scale]
    have hi := eq i
    have rem := (fit i).2 a
    have bill := charge i a
    cases h : guard i a with
    | false =>
      simp [h] at bill ⊢
      exact Nat.mul_le_mul_left D (by omega)
    | true =>
      simp [h] at bill ⊢
      rw [← Nat.mul_succ]
      exact Nat.mul_le_mul_left D (by omega)

/-- A rational least envelope is no greater than any integer comparison
vector on its own denominator grid. This weaker property suffices. -/
theorem doubled_width (ss : List S) (hd : 0 < D)
    (bd : Bound src guard D v) (even : EvenRows src guard (down v D))
    (minLP : ∀ w, Bound src guard D w → ∀ i, v i ≤ w i)
    (fit : Fit src c) (bill : ∀ i a, guard i a = true → sum (src i a) c < 2*c i) :
    Fit src (down v D) ∧ width (sum ss (down v D)) ≤ width (sum ss c) + 1 := by
  have trial : Bound src guard D (fun i => D*(2*c i)) := by
    apply discount (b:=fun _ => 0) fit
    · intro i; have := (fit i).1; omega
    · intro i; rfl
    · intro i a
      cases e : guard i a with
      | false => simp
      | true => have pr := bill i a e; simp; omega
  refine ⟨floor_fit hd bd even, factor_two (Nat.le_refl _) ?_⟩
  rw [← sum_scale]
  apply sum_mono
  intro i
  rw [down, Nat.div_le_iff_le_mul hd, Nat.mul_comm (2*c i)]
  have := minLP _ trial i
  omega
end Guard


namespace Sink

/-- For a saturated sink with primitive positive ray p, use fan i=2*p_i
on each externally loaded row i. The common multiplier pays every row. -/
def Pays (fan demand : S → Nat) (m : Nat) :=
  0 < m ∧ ∀ i, demand i ≤ m * fan i

theorem transport {q m n : Nat} (hq : 0 < q) {fan a b : S → Nat}
    (more : ∀ i, a i ≤ q * b i)
    (leastA : ∀ k, Pays fan a k → m ≤ k) (fitsB : Pays fan b n) :
    m ≤ q * n ∧ ∀ p : Nat, m * p ≤ q * (n * p) := by
  have bound : m ≤ q * n := by
    apply leastA
    refine ⟨Nat.mul_pos hq fitsB.1, ?_⟩
    intro i
    rw [Nat.mul_assoc]
    exact Nat.le_trans (more i) (Nat.mul_le_mul_left q (fitsB.2 i))
  refine ⟨bound, ?_⟩
  intro p
  rw [← Nat.mul_assoc]
  exact Nat.mul_le_mul_right p bound

end Sink

#print axioms width_iff
#print axioms budget_iff
#print axioms budget
#print axioms factor_two
#print axioms meet
#print axioms scale_fit
#print axioms multiple
#print axioms least
#print axioms unique
#print axioms fixed
#print axioms monotone
#print axioms subadditive
#print axioms subscale
#print axioms lower_step
#print axioms Local.project
#print axioms Local.pin
#print axioms Local.no_split
#print axioms Local.minority
#print axioms Local.extraction
#print axioms Local.depth_three
#print axioms paired_penalty
#print axioms endpoints
#print axioms affine_row
#print axioms interpolate
#print axioms stage_carries
#print axioms concatenate
#print axioms jump
#print axioms Guard.floor_row
#print axioms Guard.even_row
#print axioms Guard.sharp
#print axioms Guard.floor_fit
#print axioms Guard.discount
#print axioms Guard.doubled_width
#print axioms Sink.transport
end One
