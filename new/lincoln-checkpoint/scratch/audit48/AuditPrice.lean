/-
AuditPrice.lean -- audit of Price.lean. Lean 4.15.0, core only. No `sorry`. Imports Price, OnlyThoseTwo.
1. `total_told`                     if the total of the gaps is told, adding one number to all weights changes the price by a fixed amount. So then only the differences a - c and b - c count, and "a gap by itself costs nothing" says nothing.
   `minus_the_count`                readings that are other to each other: the count taken with a minus is the sum of squares, less the square of the total. So with a told total it has a least, and it is the least of the squares.
   `silence_has_to_be_shared`       if some two others are both silent to a third, the count with a minus has no floor, also with a told total.
2. `a_line_with_a_least`            the count as it is: with the difference of two gaps told, it has just one least.
3. `common_makings`, `its_own_makings`  another count of comparings: how many acts went into both things. It looks at the two only, it is never below 0, and a made thing by itself costs something.
4. `three_cases`                    "the same meaning", "other", "silent": no shared turn mixes them. So "what they mean only" and "no names" leave three numbers free.
-/
import Price
import OnlyThoseTwo
namespace AuditPrice
open Audit44 Th Happen OneLine Price
variable {S K I : Type}
theorem sum_congr (f g : I → Int) : ∀ l : List I, (∀ a, a ∈ l → f a = g a) → sum f l = sum g l
  | [], _ => rfl
  | a :: l, h => by show f a + sum f l = g a + sum g l; rw [h a (List.mem_cons_self _ _), sum_congr f g l fun b m => h b (List.mem_cons_of_mem _ m)]
theorem sum_add (f g : I → Int) : ∀ l : List I, sum (fun a => f a + g a) l = sum f l + sum g l
  | [] => rfl
  | a :: l => by show f a + g a + sum (fun a => f a + g a) l = f a + sum f l + (g a + sum g l); rw [sum_add f g l]; omega
theorem sum_mul (c : Int) (f : I → Int) : ∀ l : List I, sum (fun a => c * f a) l = c * sum f l
  | [] => (Int.mul_zero c).symm
  | a :: l => by show c * f a + sum (fun a => c * f a) l = c * (f a + sum f l); rw [sum_mul c f l, Int.mul_add]
theorem cost_congr (w w' : I → I → Int) (g : I → Int) (l : List I) (h : ∀ i j, i ∈ l → j ∈ l → w i j = w' i j) : cost w g l = cost w' g l :=
  sum_congr _ _ l fun i mi => sum_congr _ _ l fun j mj => by rw [h i j mi mj]
theorem cost_add (w w' : I → I → Int) (g : I → Int) (l : List I) : cost (fun i j => w i j + w' i j) g l = cost w g l + cost w' g l := by
  unfold cost; rw [← sum_add]; exact sum_congr _ _ l fun i _ => by rw [← sum_add]; exact sum_congr _ _ l fun j _ => Int.add_mul _ _ _
/-- a weight that is a product costs a square -/
theorem cost_product (m g : I → Int) (l : List I) : cost (fun i j => m i * m j) g l = sum (fun i => m i * g i) l * sum (fun i => m i * g i) l := by
  unfold cost
  rw [sum_congr _ (fun i => sum (fun i => m i * g i) l * (m i * g i)) l fun i _ => ?_, sum_mul]
  rw [sum_congr _ (fun j => (m i * g i) * (m j * g j)) l fun j _ => by simp only [Int.mul_assoc, Int.mul_left_comm], sum_mul]; exact Int.mul_comm _ _
theorem cost_same (k : Int) (g : I → Int) (l : List I) : cost (fun _ _ => k) g l = k * (sum g l * sum g l) := by
  have h := cost_product (fun _ => 1) g l
  have e : sum (fun i => 1 * g i) l = sum g l := sum_congr _ _ l fun i _ => Int.one_mul _
  rw [e] at h; rw [← h]; unfold cost
  rw [← sum_mul]; exact sum_congr _ _ l fun i _ => by rw [← sum_mul]; exact sum_congr _ _ l fun j _ => by rw [Int.one_mul, Int.one_mul]
/-! ## 1. Where the total is told -/
/-- **One number added to all weights is a fixed amount.** -/
theorem total_told (w : I → I → Int) (k : Int) (g : I → Int) (l : List I) : cost (fun i j => w i j + k) g l = cost w g l + k * (sum g l * sum g l) := by rw [cost_add w (fun _ _ => k), cost_same]
/-- **The count with a minus is the sum of squares,** less the square of the total, if the readings are other to each other. -/
theorem minus_the_count (N : Net S K) (g : Th S → Int) {l : List (Th S)} (nd : l.Nodup) (o : ∀ u v, u ∈ l → v ∈ l → u ≠ v → N.other (kind N u) (kind N v) = true) :
    cost (fun u v => - rest N u v) g l = 2 * sum (fun u => g u * g u) l - 2 * (sum g l * sum g l) := by
  classical
  have step : cost (fun u v => - rest N u v) g l = cost (fun u v => (if u = v then 2 else 0) + (-2)) g l := cost_congr _ _ g l fun u v mu mv => by
    unfold rest; by_cases e : u = v
    · rw [if_pos e, e, N.self]; rfl
    · rw [if_neg e, o u v mu mv e]; rfl
  rw [step, total_told]
  have diag : cost (fun u v => if u = v then 2 else 0) g l = 2 * sum (fun u => g u * g u) l := by
    unfold cost; rw [← sum_mul]
    refine sum_congr _ _ l fun u mu => ?_
    rw [sum_one (fun v => (if u = v then 2 else 0) * (g u * g v)) l nd mu fun v ne => by show (if u = v then 2 else 0) * _ = 0; rw [if_neg (Ne.symm ne)]; exact Int.zero_mul _, if_pos rfl]
  rw [diag]; omega
/-- so of two ways with the same total, the one with the smaller squares costs less -/
theorem it_picks_the_squares (N : Net S K) (g g' : Th S → Int) {l : List (Th S)} (nd : l.Nodup) (o : ∀ u v, u ∈ l → v ∈ l → u ≠ v → N.other (kind N u) (kind N v) = true) (told : sum g l = sum g' l) :
    cost (fun u v => - rest N u v) g l ≤ cost (fun u v => - rest N u v) g' l ↔ sum (fun u => g u * g u) l ≤ sum (fun u => g' u * g' u) l := by
  rw [minus_the_count N g nd o, minus_the_count N g' nd o, told]; omega
open Classical in
/-- **But two others that are both silent to a third take the floor away,** also if the total is told to be 0. -/
theorem silence_has_to_be_shared (N : Net S K) {u v t : Th S} (uv : N.other (kind N u) (kind N v) = true) (ut : N.other (kind N u) (kind N t) = false) (vt : N.other (kind N v) (kind N t) = false) :
    ¬ ∃ M, ∀ g : Th S → Int, sum g [u, v, t] = 0 → M ≤ cost (fun u v => - rest N u v) g [u, v, t] := fun ⟨M, f⟩ => by
  have ne : u ≠ v := fun e => by rw [e, N.self] at uv; cases uv
  have nt : t ≠ u := fun e => by subst e; rw [N.back, uv] at vt; cases vt
  have nt' : t ≠ v := fun e => by subst e; rw [uv] at ut; cases ut
  let s : Int := M.natAbs + 1
  let g : Th S → Int := fun a => if a = t then -2 * s else s
  have gt : g t = -2 * s := if_pos rfl
  have gu : g u = s := if_neg (Ne.symm nt)
  have gv : g v = s := if_neg (Ne.symm nt')
  have h := f g (by show g u + (g v + (g t + 0)) = 0; rw [gt, gu, gv]; omega)
  have r : ∀ a b, rest N a b = if N.other (kind N a) (kind N b) = true then 2 else 0 := fun _ _ => rfl
  have e : cost (fun u v => - rest N u v) g [u, v, t] = -4 * (s * s) := by
    show (-rest N u u * (g u * g u) + (-rest N u v * (g u * g v) + (-rest N u t * (g u * g t) + 0))) + ((-rest N v u * (g v * g u) + (-rest N v v * (g v * g v) + (-rest N v t * (g v * g t) + 0))) + ((-rest N t u * (g t * g u) + (-rest N t v * (g t * g v) + (-rest N t t * (g t * g t) + 0))) + 0)) = _
    rw [r, r, r, r, r, r, r, r, r, N.self, N.self, N.self, uv, ut, vt, N.back (kind N v) (kind N u), uv, N.back (kind N t) (kind N u), ut, N.back (kind N t) (kind N v), vt, gu, gv]
    simp only [if_true, Bool.false_eq_true, if_false, Int.neg_zero, Int.zero_mul]; omega
  rw [e] at h
  have big : s ≤ s * s := by have : (1 : Int) * s ≤ s * s := Int.mul_le_mul_of_nonneg_right (by show (1 : Int) ≤ M.natAbs + 1; omega) (by show (0 : Int) ≤ M.natAbs + 1; omega); rwa [Int.one_mul] at this
  have : s = M.natAbs + 1 := rfl
  omega
/-! ## 2. The count as it is, on a line -/
abbrev bn := Audit46.bareNet
abbrev tx : Th Bool := st false
abbrev ty : Th Bool := st true
/-- **x and y, and it is told that the gap of x is 2 more than that of y:** the count has just one least, at 1 and -1. -/
theorem a_line_with_a_least : ∀ g : Th Bool → Int, g tx = g ty + 2 → -4 ≤ cost (rest bn) g [tx, ty] ∧ (cost (rest bn) g [tx, ty] = -4 ↔ g tx = 1 ∧ g ty = -1) := fun g t => by
  have e : cost (rest bn) g [tx, ty] = 4 * (g ty * g ty) + 8 * g ty := by
    show (rest bn tx tx * (g tx * g tx) + (rest bn tx ty * (g tx * g ty) + 0)) + ((rest bn ty tx * (g ty * g tx) + (rest bn ty ty * (g ty * g ty) + 0)) + 0) = _
    rw [show rest bn tx tx = 0 from rfl, show rest bn tx ty = 2 from rfl, show rest bn ty tx = 2 from rfl, show rest bn ty ty = 0 from rfl, t]
    have a : (g ty + 2) * g ty = g ty * g ty + 2 * g ty := Int.add_mul _ _ _
    have b : g ty * (g ty + 2) = g ty * g ty + g ty * 2 := Int.mul_add _ _ _
    rw [a, b]; omega
  rw [e]; generalize hs : g ty = s
  rw [hs] at t
  have sq : 0 ≤ (s + 1) * (s + 1) := by
    rcases Int.le_total 0 (s + 1) with h | h
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
  have ex : (s + 1) * (s + 1) = s * s + 2 * s + 1 := by rw [Int.add_mul, Int.mul_add]; omega
  rw [ex] at sq
  refine ⟨by omega, fun h => ?_, fun ⟨_, h⟩ => by rw [h]; rfl⟩
  have z : (s + 1) * (s + 1) = 0 := by rw [ex]; omega
  have := (Int.mul_eq_zero.1 z).elim id id
  omega
/-! ## 3. How many comparings went into both -/
open Classical in
/-- of the acts E: how many went into u and into v -/
noncomputable def both (E : List (Act S)) (u v : Th S) : Int := Price.sum (fun e => (if e ∈ into u then 1 else 0) * (if e ∈ into v then 1 else 0)) E
theorem square (a : Int) : 0 ≤ a * a := by
  rcases Int.le_total 0 a with h | h
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
/-- **A count of comparings with a floor.** It looks at the two only: at how they were made. -/
theorem common_makings (E : List (Act S)) (g : Th S → Int) (l : List (Th S)) : 0 ≤ cost (both E) g l := by
  classical
  induction E with
  | nil => rw [cost_congr (both []) (fun _ _ => 0) g l fun _ _ _ _ => rfl, cost_same, Int.zero_mul]; exact Int.le_refl _
  | cons e E ih =>
    rw [cost_congr (both (e :: E)) (fun u v => (if e ∈ into u then 1 else 0) * (if e ∈ into v then 1 else 0) + both E u v) g l fun _ _ _ _ => rfl, cost_add (fun u v => (if e ∈ into u then (1 : Int) else 0) * (if e ∈ into v then 1 else 0)), cost_product]
    exact Int.add_nonneg (square _) ih
/-- **and by itself a made thing costs something:** as many as went into it -/
theorem its_own_makings (E : List (Act S)) {u v : Th S} (m : (u, v) ∈ E) : 0 < both E (two u v) (two u v) := by
  classical
  have pos : ∀ F : List (Act S), 0 ≤ both F (two u v) (two u v) := fun F => by
    induction F with
    | nil => exact Int.le_refl _
    | cons e F ih => exact Int.add_nonneg (square _) ih
  induction E with
  | nil => cases m
  | cons e E ih =>
    show 0 < (if e ∈ into (two u v) then (1 : Int) else 0) * (if e ∈ into (two u v) then 1 else 0) + both E (two u v) (two u v)
    rcases List.mem_cons.1 m with c | c
    · have i : e ∈ into (two u v) := by rw [← c]; exact List.mem_cons_self _ _
      rw [if_pos i]; have := pos E; omega
    · have := ih c; have s := square (if e ∈ into (two u v) then (1 : Int) else 0); omega
/-! ## 4. Three cases -/
open OnlyThoseTwo in
/-- **No shared turn mixes "mean the same", "other" and "silent".** So a law that reads what the two mean, and names nothing, may give each of them its own number. -/
theorem three_cases {M : Type} [DecidableEq M] (F : Frame M) (α β γ : Int) (a m n : M) :
    (if turn F a m = turn F a n then α else if F.B (turn F a m) (turn F a n) = true then β else γ) = if m = n then α else if F.B m n = true then β else γ := by
  have keep : F.B (turn F a m) (turn F a n) = F.B m n := by
    cases h : F.B a m <;> cases k : F.B a n
    · rw [turn_zero F h, turn_zero F k]
    · rw [turn_zero F h, turn_one F k, F.B_add, F.symm m a, h]; cases F.B m n <;> rfl
    · rw [turn_one F h, turn_zero F k, B_add', k]; cases F.B m n <;> rfl
    · rw [turn_one F h, turn_one F k, F.B_add, B_add', B_add', k, F.self, F.symm m a, h]; cases F.B m n <;> rfl
  have twice : ∀ m, turn F a (turn F a m) = m := fun m => by
    cases h : F.B a m
    · rw [turn_zero F h, turn_zero F h]
    · rw [turn_one F h, turn_one F (by rw [F.B_add, h, F.self]; rfl), F.back]
  have inj : turn F a m = turn F a n ↔ m = n := ⟨fun e => by rw [← twice m, e, twice], fun e => by rw [e]⟩
  rw [keep]; by_cases e : m = n
  · rw [if_pos (inj.2 e), if_pos e]
  · rw [if_neg fun c => e (inj.1 c), if_neg e]
end AuditPrice
#print axioms AuditPrice.total_told
#print axioms AuditPrice.minus_the_count
#print axioms AuditPrice.it_picks_the_squares
#print axioms AuditPrice.silence_has_to_be_shared
#print axioms AuditPrice.a_line_with_a_least
#print axioms AuditPrice.common_makings
#print axioms AuditPrice.its_own_makings
#print axioms AuditPrice.three_cases
