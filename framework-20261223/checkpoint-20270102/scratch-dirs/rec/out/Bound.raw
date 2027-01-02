/-
Audit 8. "All of n" needs a record of at least 2^n - 1 entries under the law of Record.lean, for every n. Lean 4.15.0 core only.
Way of seeing it: the copy has three places, 0, 1, 2, and starts at 0. A recorded item that says yes moves it one on; one that says no swaps 1 and 2.
The answer is "it is not at 0". Written with signs, the place after a record of L entries is a sum of L + 1 sign patterns mod 3;
the "all of n" pattern needs all 2^n of them.
-/
namespace Bound
abbrev F := Fin 3
/-- minus, mod 3 -/
instance : Neg F := ⟨fun x => x + x⟩
def sgn (b : Bool) : F := cond b 2 1
/-- parity of S and r on the first n places -/
def par : Nat → (Nat → Bool) → (Nat → Bool) → Bool
  | 0, _, _ => false
  | n+1, S, r => xor (S n && r n) (par n S r)
def allOf : Nat → (Nat → Bool) → Bool
  | 0, _ => true
  | n+1, r => r n && allOf n r
abbrev Term := Bool × (Nat → Bool)
def val (n : Nat) : List Term → (Nat → Bool) → F
  | [], _ => 0
  | t :: l, r => sgn (xor t.1 (par n t.2 r)) + val n l r
def put (r : Nat → Bool) (n : Nat) (b : Bool) : Nat → Bool := fun i => if i = n then b else r i
theorem par_put (S r : Nat → Bool) (b : Bool) : ∀ n m, n ≤ m → par n S (put r m b) = par n S r
  | 0, _, _ => rfl
  | n+1, m, h => by simp only [par, par_put S r b n m (Nat.le_of_succ_le h), put]; rw [if_neg (by omega)]
theorem allOf_put (r : Nat → Bool) (b : Bool) : ∀ n m, n ≤ m → allOf n (put r m b) = allOf n r
  | 0, _, _ => rfl
  | n+1, m, h => by simp only [allOf, allOf_put r b n m (Nat.le_of_succ_le h), put]; rw [if_neg (by omega)]
theorem val_put (r : Nat → Bool) (b : Bool) (n m : Nat) (h : n ≤ m) : ∀ l, val n l (put r m b) = val n l r
  | [] => rfl
  | t :: l => by simp only [val, par_put t.2 r b n m h, val_put r b n m h l]
def off (n : Nat) (l : List Term) := l.filter (fun t => !t.2 n)
def on (n : Nat) (l : List Term) := l.filter (fun t => t.2 n)
theorem count (n : Nat) : ∀ l, (off n l).length + (on n l).length = l.length
  | [] => rfl
  | t :: l => by
      have := count n l
      simp only [off, on, List.filter_cons] at this ⊢
      cases t.2 n <;> simp <;> omega
theorem ar0 : ∀ a b c : F, a + (b + c) = b + (a + c) := by decide
theorem ar1 : ∀ a b c : F, a + (b + c) = a + b + c := by decide
theorem ar2 : ∀ (s : Bool) (a b : F), sgn (!s) + (a + -b) = a + -(sgn s + b) := by decide
theorem split (n : Nat) (r : Nat → Bool) : ∀ l, val (n+1) l r = val n (off n l) r + cond (r n) (- val n (on n l) r) (val n (on n l) r)
  | [] => by cases h : r n <;> simp [val, off, on, h] <;> decide
  | t :: l => by
      have ih := split n r l
      simp only [val, par, off, on, List.filter_cons] at ih ⊢
      rw [ih]
      cases h : t.2 n <;> cases k : r n <;> simp only [Bool.not_true, Bool.not_false, Bool.false_and, Bool.true_and, Bool.false_xor, cond_true, cond_false, if_true, if_false, val, ite_true, ite_false, Bool.false_eq_true]
      · exact ar1 _ _ _
      · exact ar1 _ _ _
      · exact ar0 _ _ _
      · have : (t.1 ^^ (true ^^ par n t.2 r)) = !(t.1 ^^ par n t.2 r) := by cases t.1 <;> cases par n t.2 r <;> rfl
        rw [this]; exact ar2 _ _ _
theorem two : ∀ (a b e : F), a + b = 0 → a + -b = e → a = -e ∧ b = e := by decide
theorem ne_neg : ∀ e : F, e ≠ 0 → -e ≠ 0 := by decide
/-- a sum of sign patterns that is e where all n say yes, and 0 elsewhere, has at least 2^n terms -/
theorem full : ∀ (n : Nat) (l : List Term) (e : F), e ≠ 0 → (∀ r, val n l r = cond (allOf n r) e 0) → 2 ^ n ≤ l.length
  | 0, l, e, he, h => by
      cases l with
      | nil => exact absurd (h (fun _ => true)).symm he
      | cons t l => simp
  | n+1, l, e, he, h => by
      have key : ∀ r, val n (off n l) r = cond (allOf n r) (-e) 0 ∧ val n (on n l) r = cond (allOf n r) e 0 := by
        intro r
        have h0 := h (put r n false); have h1 := h (put r n true)
        rw [split] at h0 h1
        have p0 : put r n false n = false := by simp [put]
        have p1 : put r n true n = true := by simp [put]
        simp only [p0, p1, val_put r _ n n (Nat.le_refl n), allOf, allOf_put r _ n n (Nat.le_refl n), Bool.false_and, Bool.true_and, cond_true, cond_false] at h0 h1
        have := two _ _ _ h0 h1
        cases hh : allOf n r <;> simp only [hh, cond_true, cond_false] at this ⊢
        · exact ⟨by rw [this.1]; decide, this.2⟩
        · exact this
      have a := full n (off n l) (-e) (ne_neg e he) (fun r => (key r).1)
      have b := full n (on n l) e he (fun r => (key r).2)
      have c := count n l
      rw [Nat.pow_succ]; omega

/-! ## The three places -/
def move (b : Bool) (x : F) : F := cond b (x + 1) (-x)
def place (r : Nat → Bool) : List Nat → F → F
  | [], x => x
  | c :: h, x => place r h (move (r c) x)
def only (c : Nat) : Nat → Bool := fun i => i == c
def flip (S : Nat → Bool) (c : Nat) : Nat → Bool := fun i => xor (S i) (i == c)
theorem par_flip (S r : Nat → Bool) (c : Nat) : ∀ n, par n (flip S c) r = xor (par n S r) (decide (c < n) && r c)
  | 0 => by simp [par]
  | n+1 => by
      simp only [par, par_flip S r c n, flip]
      by_cases h : n = c
      · subst h; simp; cases S n <;> cases r n <;> cases par n S r <;> rfl
      · have : (n == c) = false := by simp [h]
        have e : decide (c < n + 1) = decide (c < n) := by simp; omega
        rw [this, e]; cases S n <;> cases r n <;> cases par n S r <;> cases decide (c < n) <;> cases r c <;> rfl
theorem par_only (r : Nat → Bool) (c n : Nat) (h : c < n) : par n (only c) r = r c := by
  have e : only c = flip (fun _ => false) c := by funext i; simp [only, flip]
  have z : ∀ n, par n (fun _ => false) r = false := by intro n; induction n with | zero => rfl | succ n ih => simp [par, ih]
  rw [e, par_flip, z]; simp [h]
def turnT (c : Nat) (l : List Term) : List Term := l.map (fun t => (!t.1, flip t.2 c))
theorem val_app (n : Nat) (r : Nat → Bool) (m : List Term) : ∀ l, val n (l ++ m) r = val n l r + val n m r
  | [] => by simp [val]
  | t :: l => by
      show sgn (xor t.1 (par n t.2 r)) + val n (l ++ m) r = _
      rw [val_app n r m l]; exact ar1 _ _ _
theorem ar3 : ∀ (s b : Bool) (v : F), sgn (xor (!s) b) + cond b v (-v) = cond b (sgn s + v) (-(sgn s + v)) := by decide
theorem val_turn (n c : Nat) (h : c < n) (r : Nat → Bool) : ∀ l, val n (turnT c l) r = cond (r c) (val n l r) (- val n l r)
  | [] => by cases k : r c <;> simp only [turnT, List.map_nil, val, cond_true, cond_false]; decide
  | t :: l => by
      have ih := val_turn n c h r l
      simp only [turnT, List.map_cons, val] at ih ⊢
      rw [ih, par_flip]; simp only [h, decide_true, Bool.true_and]
      have := ar3 (xor t.1 (par n t.2 r)) (r c) (val n l r)
      rw [← this]; congr 2; cases t.1 <;> cases par n t.2 r <;> cases r c <;> rfl
theorem ar4 : ∀ (b : Bool) (v : F), move b (v + 2) = (cond b v (-v) + (sgn (xor true b) + 0)) + 2 := by decide
theorem ar5 : ∀ b : Bool, move b 0 = (sgn (xor false b) + 0) + 2 := by decide
theorem walk (n : Nat) : ∀ (h : List Nat) (l : List Term), (∀ c, c ∈ h → c < n) →
    ∃ m : List Term, m.length = l.length + h.length ∧ ∀ r, place r h (val n l r + 2) = val n m r + 2
  | [], l, _ => ⟨l, rfl, fun _ => rfl⟩
  | c :: h, l, k => by
      have hc := k c (List.mem_cons_self _ _)
      obtain ⟨m, lm, em⟩ := walk n h (turnT c l ++ [(true, only c)]) (fun d hd => k d (List.mem_cons_of_mem _ hd))
      refine ⟨m, by rw [lm]; simp [turnT]; omega, fun r => ?_⟩
      rw [← em r]; simp only [place]; congr 1
      rw [val_app, val_turn n c hc]; simp only [val, par_only r c n hc]; exact ar4 _ _
/-- the place after a record of L entries is a sum of L + 1 sign patterns -/
theorem terms (n c : Nat) (h : List Nat) (k : ∀ d, d ∈ c :: h → d < n) :
    ∃ m : List Term, m.length = (c :: h).length + 1 ∧ ∀ r, place r (c :: h) 0 = val n m r := by
  have hc := k c (List.mem_cons_self _ _)
  obtain ⟨m, lm, em⟩ := walk n h [(false, only c)] (fun d hd => k d (List.mem_cons_of_mem _ hd))
  refine ⟨m ++ [(true, fun _ => false)], by simp [lm]; omega, fun r => ?_⟩
  have z : ∀ n, par n (fun _ => false) r = false := by intro n; induction n with | zero => rfl | succ n ih => simp [par, ih]
  rw [val_app]; simp only [val, z]; show _ = val n m r + 2
  rw [← em r]; simp only [place, val, par_only r c n hc]; congr 1; exact ar5 _
theorem places_bound (n : Nat) (h : List Nat) (k : ∀ d, d ∈ h → d < n) (a : ∀ r, (place r h 0 != 0) = allOf n r) : 2 ^ n ≤ h.length + 1 := by
  cases h with
  | nil =>
      have := a (fun _ => true)
      have t : ∀ n, allOf n (fun _ => true) = true := by intro n; induction n with | zero => rfl | succ n ih => simp [allOf, ih]
      rw [t] at this; exact absurd this (by decide)
  | cons c h =>
      obtain ⟨m, lm, em⟩ := terms n c h k
      have t : ∀ n, allOf n (fun _ => true) = true := by intro n; induction n with | zero => rfl | succ n ih => simp [allOf, ih]
      have sm : ∀ n r, allOf n r = true → ∀ S, par n S r = par n S (fun _ => true) := by
        intro n; induction n with
        | zero => intros; rfl
        | succ n ih => intro r hr S; simp only [allOf, Bool.and_eq_true] at hr; simp only [par, hr.1, ih r hr.2 S]
      have vm : ∀ l r, allOf n r = true → val n l r = val n l (fun _ => true) := by
        intro l; induction l with
        | nil => intros; rfl
        | cons t l ih => intro r hr; simp only [val, sm n r hr, ih r hr]
      rw [← lm]
      refine full n m (val n m (fun _ => true)) ?_ ?_
      · have := a (fun _ => true); rw [t, em] at this; intro z; rw [z] at this; exact absurd this (by decide)
      · intro r; have := a r; rw [em] at this
        cases hh : allOf n r
        · rw [hh] at this; simp only [cond_false]; revert this; generalize val n m r = v; revert v; decide
        · simp only [cond_true]; exact vm m r hh

/-! ## Back to Record.lean's law -/
variable {V : Type} (add : V → V → V) (B : V → V → Bool)
structure Laws : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
def turn (a x : V) : V := if B a x then add x a else x
def carry (y : V) : List V → V → V
  | [], x => x
  | c :: h, x => carry y h (turn add B y (turn add B c x))
def Q (h : List V) (y : V) : Bool := B y (carry add B y h y)
variable {add B}
theorem reads_turn (L : Laws add B) (z a x : V) : B z (turn add B a x) = xor (B z x) (B a x && B z a) := by
  unfold turn; cases h : B a x <;> simp [L.addR]
/-- the copy x is at place p: every start item reads x as (p ≠ 1 and its reading of y), y reads x as (p ≠ 0) -/
def At (B : V → V → Bool) (item : Nat → V) (n : Nat) (y x : V) (p : F) : Prop :=
  (∀ i, i < n → B (item i) x = ((p != 1) && B (item i) y)) ∧ B y x = (p != 0)
theorem at_step (L : Laws add B) (item : Nat → V) (n : Nat) (quiet : ∀ i j, i < n → j < n → B (item i) (item j) = false)
    (y x : V) (p : F) (c : Nat) (hc : c < n) (f : At B item n y x p) :
    At B item n y (turn add B y (turn add B (item c) x)) (move (B (item c) y) p) := by
  obtain ⟨f1, f2⟩ := f
  refine ⟨fun i hi => ?_, ?_⟩
  · rw [reads_turn L, reads_turn L, reads_turn L, f1 i hi, f1 c hc, f2, quiet i c hi hc, L.sym y (item c)]
    clear f1 f2; generalize B (item c) y = a; generalize B (item i) y = b; revert p a b; decide
  · rw [reads_turn L, reads_turn L, f1 c hc, f2, L.silent, L.sym y (item c)]
    clear f1 f2; generalize B (item c) y = a; revert p a; decide
theorem at_all (L : Laws add B) (item : Nat → V) (n : Nat) (quiet : ∀ i j, i < n → j < n → B (item i) (item j) = false) (y : V) :
    ∀ (h : List Nat) (x : V) (p : F), (∀ d, d ∈ h → d < n) → At B item n y x p → At B item n y (carry add B y (h.map item) x) (place (fun i => B (item i) y) h p)
  | [], _, _, _, f => f
  | c :: h, x, p, k, f => at_all L item n quiet y h _ _ (fun d hd => k d (List.mem_cons_of_mem _ hd)) (at_step L item n quiet y x p c (k c (List.mem_cons_self _ _)) f)
/-- **Lower bound.** n items silent to each other, and for every pattern of readings a thing y with it. A record of these items that asks
"all of them" for every y has at least 2^n - 1 entries. -/
theorem all_of_n_is_long (L : Laws add B) (item : Nat → V) (n : Nat) (quiet : ∀ i j, i < n → j < n → B (item i) (item j) = false)
    (every : ∀ r : Nat → Bool, ∃ y, ∀ i, i < n → B (item i) y = r i)
    (h : List Nat) (k : ∀ d, d ∈ h → d < n) (a : ∀ y, Q add B (h.map item) y = allOf n (fun i => B (item i) y)) : 2 ^ n ≤ h.length + 1 := by
  refine places_bound n h k (fun r => ?_)
  obtain ⟨y, e⟩ := every r
  have f := at_all L item n quiet y h y 0 k ⟨fun i _ => by simp, by rw [L.silent]; decide⟩
  have q : Q add B (h.map item) y = _ := f.2
  rw [a y] at q
  have ex : ∀ m, m ≤ n → allOf m (fun i => B (item i) y) = allOf m r := by
    intro m; induction m with
    | zero => intros; rfl
    | succ m ih => intro hm; simp only [allOf, ih (Nat.le_of_succ_le hm), e m hm]
  have pl : ∀ (h : List Nat) (x : F), (∀ d, d ∈ h → d < n) → place (fun i => B (item i) y) h x = place r h x := by
    intro h; induction h with
    | nil => intros; rfl
    | cons c h ih => intro x k; simp only [place, e c (k c (List.mem_cons_self _ _))]; exact ih _ (fun d hd => k d (List.mem_cons_of_mem _ hd))
  rw [ex n (Nat.le_refl n), pl h 0 k] at q
  exact q.symm
#print axioms places_bound
#print axioms all_of_n_is_long
end Bound
