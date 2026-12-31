/-
Count.lean -- how many things are there in all? As an amount: without end. But the remainders settle. Lean 4.15.0 core only. No imports. No `sorry`.
One x and one y. A thing is x, or y, or [u, v] with u other to v. [u, v] and [v, u] are two things (decision 2). Kinds: 1 means x, 2 means y, 3 means both; two are other when their kinds differ. Read the number in binary, from the small end: that is, by its remainders by 2, 4, 8, ...
1. `level_is`        `level t` lists the things that are at most t makings deep, `once`: each of them once.
   `more_than_twice` how many there are of each kind at level t + 1: the start, and twice a product. Twice, for each two make in both orders.
2. `settles`         numbers that go on in this way (start plus twice a sum of products), for any start and any kinds: after t levels the last t + 1 binary digits never change again (`for_ever`).
   `last_digits`     so it is for the things of one x and one y.
   `remembers`       and the settled digits tell the start: two starts that end alike began alike.
3. `solves`          the number of kind x that is reached solves a = 1 + 4 a^3, to as many digits as one likes. The number of kind "both" is 2 a^2.
4. `one_each`        if [u, v] and [v, u] were one thing, the last digit would go 1, 1, 0, 1, 1, 0 without end. So it is decision 2 that makes the digits settle.
This is not "how many": from three x and three y the total settles to 0 (`Audit44.three_and_three_things`). It rests on whole groups: a thing with k makings has 2^k forms (`Audit44.how_many_forms`), so for the things of any start on any net it is the same (`Audit44.any_start`).
Only by powers of 2 does it hold for every start (`Audit44.base_three`). The rule is step 156's, the equation step 130's with weight 1.
-/
namespace Count
inductive Th | x | y | two (u v : Th)
open Th
def plus (a b : Fin 4) : Fin 4 := ⟨a.1 ^^^ b.1, Nat.xor_lt_two_pow (n := 2) a.isLt b.isLt⟩
def other (a b : Fin 4) : Bool := a != 0 && b != 0 && a != b
def kind : Th → Fin 4 | x => 1 | y => 2 | two u v => plus (kind u) (kind v)
/-- made of others all the way down -/
def Right : Th → Prop | x => True | y => True | two u v => Right u ∧ Right v ∧ other (kind u) (kind v) = true
def depth : Th → Nat | x => 0 | y => 0 | two u v => max (depth u) (depth v) + 1
/-- what u makes, as the first of the two, with the things of l -/
def row (u : Th) : List Th → List Th | [] => [] | v :: l => if other (kind u) (kind v) = true then two u v :: row u l else row u l
def pairs : List Th → List Th → List Th | [], _ => [] | u :: k, l => row u l ++ pairs k l
def level : Nat → List Th | 0 => [x, y] | t + 1 => x :: y :: pairs (level t) (level t)
/-! ## 1. The list is right -/
theorem mem_row {u a : Th} {l : List Th} : a ∈ row u l ↔ ∃ v, v ∈ l ∧ other (kind u) (kind v) = true ∧ a = two u v := by
  induction l with
  | nil => exact ⟨(fun h => nomatch h), fun ⟨_, h, _⟩ => nomatch h⟩
  | cons v l ih =>
    unfold row
    by_cases o : other (kind u) (kind v) = true
    · rw [if_pos o, List.mem_cons, ih]
      constructor
      · rintro (h | ⟨w, m, r⟩)
        · exact ⟨v, List.mem_cons_self _ _, o, h⟩
        · exact ⟨w, List.mem_cons_of_mem _ m, r⟩
      · rintro ⟨w, m, r, e⟩
        rcases List.mem_cons.1 m with h | h
        · exact .inl (by rw [e, h])
        · exact .inr ⟨w, h, r, e⟩
    · rw [if_neg o, ih]
      constructor
      · rintro ⟨w, m, r⟩; exact ⟨w, List.mem_cons_of_mem _ m, r⟩
      · rintro ⟨w, m, r, e⟩
        rcases List.mem_cons.1 m with h | h
        · rw [h] at r; exact absurd r o
        · exact ⟨w, h, r, e⟩
theorem mem_pairs {a : Th} {k l : List Th} : a ∈ pairs k l ↔ ∃ u v, u ∈ k ∧ v ∈ l ∧ other (kind u) (kind v) = true ∧ a = two u v := by
  induction k with
  | nil => exact ⟨(fun h => nomatch h), fun ⟨_, _, h, _⟩ => nomatch h⟩
  | cons u k ih =>
    unfold pairs; rw [List.mem_append, mem_row, ih]
    constructor
    · rintro (⟨v, m, r⟩ | ⟨w, v, m, r⟩)
      · exact ⟨u, v, List.mem_cons_self _ _, m, r⟩
      · exact ⟨w, v, List.mem_cons_of_mem _ m, r⟩
    · rintro ⟨w, v, m, n, r, e⟩
      rcases List.mem_cons.1 m with h | h
      · rw [h] at r e; exact .inl ⟨v, n, r, e⟩
      · exact .inr ⟨w, v, h, n, r, e⟩
/-- **`level t` holds just the things that are at most t makings deep.** -/
theorem level_is (t : Nat) : ∀ a, a ∈ level t ↔ Right a ∧ depth a ≤ t := by
  induction t with
  | zero =>
    intro a; cases a with
    | x => exact ⟨fun _ => ⟨trivial, Nat.le_refl _⟩, fun _ => List.mem_cons_self _ _⟩
    | y => exact ⟨fun _ => ⟨trivial, Nat.le_refl _⟩, fun _ => List.mem_cons_of_mem _ (List.mem_cons_self _ _)⟩
    | two u v => exact ⟨fun h => by simp [level] at h, fun h => absurd h.2 (by simp [depth])⟩
  | succ t ih =>
    intro a; cases a with
    | x => exact ⟨fun _ => ⟨trivial, Nat.zero_le _⟩, fun _ => List.mem_cons_self _ _⟩
    | y => exact ⟨fun _ => ⟨trivial, Nat.zero_le _⟩, fun _ => List.mem_cons_of_mem _ (List.mem_cons_self _ _)⟩
    | two u v =>
      have e : two u v ∈ level (t + 1) ↔ two u v ∈ pairs (level t) (level t) := by simp [level]
      rw [e, mem_pairs]
      constructor
      · rintro ⟨p, q, mp, mq, o, h⟩
        injection h with h1 h2; subst h1; subst h2
        have a := (ih _).1 mp; have b := (ih _).1 mq
        exact ⟨⟨a.1, b.1, o⟩, Nat.succ_le_succ (Nat.max_le.2 ⟨a.2, b.2⟩)⟩
      · rintro ⟨⟨a, b, o⟩, d⟩
        have d := Nat.max_le.1 (Nat.le_of_succ_le_succ d)
        exact ⟨u, v, (ih _).2 ⟨a, d.1⟩, (ih _).2 ⟨b, d.2⟩, o, rfl⟩
theorem once_row (u : Th) {l : List Th} (h : l.Pairwise (· ≠ ·)) : (row u l).Pairwise (· ≠ ·) := by
  induction l with
  | nil => exact .nil
  | cons v l ih =>
    obtain ⟨a, b⟩ := List.pairwise_cons.1 h
    unfold row; split
    · refine List.pairwise_cons.2 ⟨fun w m e => ?_, ih b⟩
      obtain ⟨z, mz, _, r⟩ := mem_row.1 m
      rw [r] at e; injection e with _ e; exact a z mz e
    · exact ih b
theorem once_pairs {k l : List Th} (hk : k.Pairwise (· ≠ ·)) (hl : l.Pairwise (· ≠ ·)) : (pairs k l).Pairwise (· ≠ ·) := by
  induction k with
  | nil => exact .nil
  | cons u k ih =>
    obtain ⟨a, b⟩ := List.pairwise_cons.1 hk
    refine List.pairwise_append.2 ⟨once_row u hl, ih b, fun p mp q mq e => ?_⟩
    obtain ⟨_, _, _, r⟩ := mem_row.1 mp
    obtain ⟨w, _, mw, _, _, s⟩ := mem_pairs.1 mq
    rw [r, s] at e; injection e with e _; exact a w mw e
/-- **Each once.** -/
theorem once (t : Nat) : (level t).Pairwise (· ≠ ·) := by
  induction t with
  | zero => exact List.pairwise_cons.2 ⟨fun a m => (by rw [List.mem_singleton.1 m]; exact fun h => nomatch h), List.pairwise_singleton _ _⟩
  | succ t ih =>
    refine List.pairwise_cons.2 ⟨fun a m => ?_, List.pairwise_cons.2 ⟨fun a m => ?_, once_pairs ih ih⟩⟩
    · rcases List.mem_cons.1 m with h | h
      · rw [h]; exact fun h => nomatch h
      · obtain ⟨_, _, _, _, _, r⟩ := mem_pairs.1 h; rw [r]; exact fun h => nomatch h
    · obtain ⟨_, _, _, _, _, r⟩ := mem_pairs.1 m; rw [r]; exact fun h => nomatch h
/-- how many of kind c are in l -/
def num (c : Fin 4) : List Th → Nat | [] => 0 | a :: l => (if kind a = c then 1 else 0) + num c l
theorem num_append (c : Fin 4) (k l : List Th) : num c (k ++ l) = num c k + num c l := by
  induction k with
  | nil => exact (Nat.zero_add _).symm
  | cons a k ih => show _ + num c (k ++ l) = _ + num c k + num c l; rw [ih, Nat.add_assoc]
theorem fits : ∀ p q c : Fin 4, (other p q = true ∧ plus p q = c) ↔ (other p (plus p c) = true ∧ q = plus p c) := by decide
theorem num_row (u : Th) (c : Fin 4) (l : List Th) : num c (row u l) = if other (kind u) (plus (kind u) c) = true then num (plus (kind u) c) l else 0 := by
  induction l with
  | nil => show 0 = _; split <;> rfl
  | cons v l ih =>
    have f := fits (kind u) (kind v) c
    unfold row
    by_cases o : other (kind u) (kind v) = true
    · rw [if_pos o]; show (if plus (kind u) (kind v) = c then 1 else 0) + num c (row u l) = _
      rw [ih]
      by_cases e : plus (kind u) (kind v) = c
      · have g := f.1 ⟨o, e⟩
        rw [if_pos e, if_pos g.1, if_pos g.1]; show _ = (if kind v = _ then 1 else 0) + _; rw [if_pos g.2]
      · rw [if_neg e, Nat.zero_add]
        by_cases g : other (kind u) (plus (kind u) c) = true
        · rw [if_pos g, if_pos g]; show _ = (if kind v = _ then 1 else 0) + _; rw [if_neg fun h => e (f.2 ⟨g, h⟩).2, Nat.zero_add]
        · rw [if_neg g, if_neg g]
    · rw [if_neg o, ih]
      by_cases g : other (kind u) (plus (kind u) c) = true
      · rw [if_pos g, if_pos g]; show _ = (if kind v = _ then 1 else 0) + _; rw [if_neg fun h => o (f.2 ⟨g, h⟩).1, Nat.zero_add]
      · rw [if_neg g, if_neg g]
theorem four {P : Fin 4 → Prop} (a : P 0) (b : P 1) (c : P 2) (d : P 3) : ∀ p, P p := fun p => match p with | 0 => a | 1 => b | 2 => c | 3 => d
/-- who makes what with whom: x with y makes both, x with both makes y, y with both makes x -/
def tab (l : List Th) (p c : Fin 4) : Nat := match p, c with | 1, 2 => num 3 l | 1, 3 => num 2 l | 2, 1 => num 3 l | 2, 3 => num 1 l | 3, 1 => num 2 l | 3, 2 => num 1 l | _, _ => 0
theorem tab_is (l : List Th) : ∀ p c : Fin 4, (if other p (plus p c) = true then num (plus p c) l else 0) = tab l p c := by
  refine four ?_ ?_ ?_ ?_ <;> refine four ?_ ?_ ?_ ?_ <;> rfl
theorem num_pairs (k l : List Th) : num 0 (pairs k l) = 0 ∧ num 1 (pairs k l) = num 2 k * num 3 l + num 3 k * num 2 l ∧ num 2 (pairs k l) = num 1 k * num 3 l + num 3 k * num 1 l ∧ num 3 (pairs k l) = num 1 k * num 2 l + num 2 k * num 1 l := by
  induction k with
  | nil => simp [pairs, num]
  | cons u k ih =>
    obtain ⟨i0, i1, i2, i3⟩ := ih
    have h : ∀ c, num c (pairs (u :: k) l) = (if other (kind u) (plus (kind u) c) = true then num (plus (kind u) c) l else 0) + num c (pairs k l) := fun c => by
      show num c (row u l ++ pairs k l) = _; rw [num_append, num_row]
    have n : ∀ c, num c (u :: k) = (if kind u = c then 1 else 0) + num c k := fun _ => rfl
    rw [h, h, h, h, i0, i1, i2, i3, n, n, n]
    generalize kind u = p; revert p
    simp only [tab_is]
    refine four ?_ ?_ ?_ ?_ <;> simp [tab, Nat.add_mul] <;> omega
/-! ## 2. The digits -/
/-- start plus twice a sum of products. K: the kinds; `I c`: each two kinds, once, that make c -/
def val {K : Type} (s : K → Nat) (I : K → List (K × K)) : Nat → K → Nat
  | 0, c => s c
  | t + 1, c => s c + 2 * ((I c).map fun e => val s I t e.1 * val s I t e.2).foldr (· + ·) 0
theorem settles {K : Type} (s : K → Nat) (I : K → List (K × K)) (t : Nat) : ∀ c, val s I (t + 1) c % 2 ^ (t + 1) = val s I t c % 2 ^ (t + 1) := by
  induction t with
  | zero => intro c; show (s c + 2 * _) % 2 = s c % 2; exact Nat.add_mul_mod_self_left _ _ _
  | succ t ih =>
    intro c
    show (s c + 2 * _) % 2 ^ (t + 1 + 1) = (s c + 2 * _) % 2 ^ (t + 1 + 1)
    have sums : ∀ l : List (K × K), ((l.map fun e => val s I (t + 1) e.1 * val s I (t + 1) e.2).foldr (· + ·) 0) % 2 ^ (t + 1) = ((l.map fun e => val s I t e.1 * val s I t e.2).foldr (· + ·) 0) % 2 ^ (t + 1) := fun l => by
      induction l with
      | nil => rfl
      | cons e l il =>
        show (_ * _ + _) % _ = (_ * _ + _) % _
        rw [Nat.add_mod, Nat.mul_mod, ih e.1, ih e.2, il, ← Nat.mul_mod, ← Nat.add_mod]
    rw [Nat.pow_succ 2 (t + 1), Nat.mul_comm (2 ^ (t + 1)) 2, Nat.add_mod, Nat.mul_mod_mul_left, sums, ← Nat.mul_mod_mul_left, ← Nat.add_mod]
/-- **After t levels the last t + 1 digits never change again.** -/
theorem for_ever {K : Type} (s : K → Nat) (I : K → List (K × K)) (t j : Nat) (c : K) : val s I (t + j) c % 2 ^ (t + 1) = val s I t c % 2 ^ (t + 1) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    have d : 2 ^ (t + 1) ∣ 2 ^ (t + j + 1) := Nat.pow_dvd_pow 2 (by omega)
    have e := congrArg (· % 2 ^ (t + 1)) (settles s I (t + j) c)
    simp only [Nat.mod_mod_of_dvd _ d] at e
    exact e.trans ih
theorem cancel {n a b p q : Nat} (h : (a + p) % n = (b + q) % n) (e : p % n = q % n) : a % n = b % n := by
  have h' : (a + p) % n = (b + p) % n := h.trans (by rw [Nat.add_mod, ← e, ← Nat.add_mod])
  rcases Nat.eq_zero_or_pos n with z | pos
  · subst z; rw [Nat.mod_zero, Nat.mod_zero] at *; omega
  · have k : p + (n - p % n) = n * (p / n + 1) := by have := Nat.div_add_mod p n; have := Nat.mod_lt p pos; rw [Nat.mul_add]; omega
    have : (a + p + (n - p % n)) % n = (b + p + (n - p % n)) % n := by rw [Nat.add_mod, h', ← Nat.add_mod]
    rwa [Nat.add_assoc, k, Nat.add_assoc, k, Nat.add_mul_mod_self_left, Nat.add_mul_mod_self_left] at this
/-- **The end remembers the start.** Two starts, the same kinds. If at level t the last t + 1 digits are the same for every kind, so are those of the two starts. So the settled digits, all of them, tell the start exactly. -/
theorem remembers {K : Type} (s s' : K → Nat) (I : K → List (K × K)) (t : Nat) (same : ∀ c, val s I t c % 2 ^ (t + 1) = val s' I t c % 2 ^ (t + 1)) (c : K) : s c % 2 ^ (t + 1) = s' c % 2 ^ (t + 1) := by
  have sums : ∀ l : List (K × K), (2 * (l.map fun e => val s I t e.1 * val s I t e.2).foldr (· + ·) 0) % 2 ^ (t + 1) = (2 * (l.map fun e => val s' I t e.1 * val s' I t e.2).foldr (· + ·) 0) % 2 ^ (t + 1) := fun l => by
    have : ((l.map fun e => val s I t e.1 * val s I t e.2).foldr (· + ·) 0) % 2 ^ (t + 1) = ((l.map fun e => val s' I t e.1 * val s' I t e.2).foldr (· + ·) 0) % 2 ^ (t + 1) := by
      induction l with
      | nil => rfl
      | cons e l il =>
        show (_ * _ + _) % _ = (_ * _ + _) % _
        rw [Nat.add_mod, Nat.mul_mod, same e.1, same e.2, il, ← Nat.mul_mod, ← Nat.add_mod]
    rw [Nat.mul_mod, this, ← Nat.mul_mod]
  exact cancel ((settles s I t c).trans ((same c).trans (settles s' I t c).symm)) (sums (I c))
/-- one x and one y -/
def start (c : Fin 4) : Nat := if c = 1 then 1 else if c = 2 then 1 else 0
def makers (c : Fin 4) : List (Fin 4 × Fin 4) := if c = 1 then [(2, 3)] else if c = 2 then [(1, 3)] else if c = 3 then [(1, 2)] else []
/-- **The start, and twice a product.** -/
theorem more_than_twice (t : Nat) : num 1 (level (t + 1)) = 1 + 2 * (num 2 (level t) * num 3 (level t)) ∧ num 2 (level (t + 1)) = 1 + 2 * (num 1 (level t) * num 3 (level t)) ∧ num 3 (level (t + 1)) = 2 * (num 1 (level t) * num 2 (level t)) := by
  obtain ⟨_, a, b, c⟩ := num_pairs (level t) (level t)
  refine ⟨?_, ?_, ?_⟩
  · show 1 + (0 + num 1 (pairs _ _)) = _; rw [a, Nat.mul_comm (num 3 (level t))]; omega
  · show 0 + (1 + num 2 (pairs _ _)) = _; rw [b, Nat.mul_comm (num 3 (level t))]; omega
  · show 0 + (0 + num 3 (pairs _ _)) = _; rw [c, Nat.mul_comm (num 2 (level t))]; omega
theorem num_is (t : Nat) : num 1 (level t) = val start makers t 1 ∧ num 2 (level t) = val start makers t 2 ∧ num 3 (level t) = val start makers t 3 := by
  induction t with
  | zero => decide
  | succ t ih =>
    obtain ⟨a, b, c⟩ := more_than_twice t
    rw [a, b, c, ih.1, ih.2.1, ih.2.2]
    refine ⟨?_, ?_, ?_⟩
    · show _ = 1 + 2 * (_ * _ + 0); rfl
    · show _ = 1 + 2 * (_ * _ + 0); rfl
    · show _ = 0 + 2 * (_ * _ + 0); rw [Nat.zero_add]; rfl
/-- **The things of one x and one y:** from level t on, the last t + 1 binary digits of how many there are, of each kind, are fixed. -/
theorem last_digits (t j : Nat) : num 1 (level (t + j)) % 2 ^ (t + 1) = num 1 (level t) % 2 ^ (t + 1) ∧ num 2 (level (t + j)) % 2 ^ (t + 1) = num 2 (level t) % 2 ^ (t + 1) ∧ num 3 (level (t + j)) % 2 ^ (t + 1) = num 3 (level t) % 2 ^ (t + 1) := by
  obtain ⟨a, b, c⟩ := num_is t; obtain ⟨a', b', c'⟩ := num_is (t + j)
  rw [a, b, c, a', b', c']; exact ⟨for_ever _ _ t j 1, for_ever _ _ t j 2, for_ever _ _ t j 3⟩
/-! ## 3. What it is -/
theorem alike (t : Nat) : num 1 (level t) = num 2 (level t) := by
  induction t with
  | zero => rfl
  | succ t ih => obtain ⟨a, b, _⟩ := more_than_twice t; rw [a, b, ih]
theorem put {n p q : Nat} (h : p % n = q % n) (r : Nat) : (1 + 2 * (p * r)) % n = (1 + 2 * (q * r)) % n := by
  have a : (p * r) % n = (q * r) % n := by rw [Nat.mul_mod, h, ← Nat.mul_mod]
  have b : (2 * (p * r)) % n = (2 * (q * r)) % n := by rw [Nat.mul_mod, a, ← Nat.mul_mod]
  rw [Nat.add_mod, b, ← Nat.add_mod]
/-- **a = 1 + 4 a^3, to t + 1 digits;** and the number of kind "both" is 2 a^2. -/
theorem solves (t : Nat) : (1 + 4 * (num 1 (level t) * num 1 (level t) * num 1 (level t))) % 2 ^ (t + 1) = num 1 (level t) % 2 ^ (t + 1) ∧ num 3 (level t) % 2 ^ (t + 1) = 2 * (num 1 (level t) * num 1 (level t)) % 2 ^ (t + 1) := by
  have a2 := (more_than_twice (t + 1)).1
  have c1 := (more_than_twice t).2.2
  have s2 := (last_digits t 2).1; have s1 := (last_digits t 1).1; have r1 := (last_digits t 1).2.2
  rw [← alike (t + 1), c1, ← alike t] at a2
  rw [c1, ← alike t] at r1
  refine ⟨?_, r1.symm⟩
  rw [← s2, a2]
  generalize num 1 (level t) = a at s1 ⊢
  have e : 1 + 4 * (a * a * a) = 1 + 2 * (a * (2 * (a * a))) := by
    have : a * (2 * (a * a)) = 2 * (a * a * a) := by rw [Nat.mul_left_comm, Nat.mul_assoc]
    rw [this]; omega
  rw [e]; exact put s1.symm _
/-! ## 4. If [u, v] and [v, u] were one thing -/
/-- kinds x, y and both: the start, and a product, once -/
def single : Nat → Nat × Nat × Nat | 0 => (1, 1, 0) | t + 1 => let (a, b, c) := single t; (1 + b * c, 1 + a * c, a * b)
/-- **The last digit never settles.** -/
theorem one_each (t : Nat) : (single (3 * t)).1 % 2 = 1 ∧ (single (3 * t + 1)).1 % 2 = 1 ∧ (single (3 * t + 2)).1 % 2 = 0 := by
  have p1 : ∀ u v : Nat, (1 + u * v) % 2 = (1 + u % 2 * (v % 2)) % 2 := fun u v => by rw [Nat.add_mod, Nat.mul_mod, ← Nat.add_mod]
  have p2 : ∀ u v : Nat, (u * v) % 2 = (u % 2 * (v % 2)) % 2 := fun u v => Nat.mul_mod _ _ _
  have step : ∀ a b c : Nat, a % 2 = 1 → b % 2 = 1 → c % 2 = 0 → (1 + b * c) % 2 = 1 ∧ (1 + a * c) % 2 = 1 ∧ (a * b) % 2 = 1 := fun a b c ha hb hc => by
    rw [p1 b, p1 a, p2 a, ha, hb, hc]; decide
  have step' : ∀ a b c : Nat, a % 2 = 1 → b % 2 = 1 → c % 2 = 1 → (1 + b * c) % 2 = 0 ∧ (1 + a * c) % 2 = 0 ∧ (a * b) % 2 = 1 := fun a b c ha hb hc => by
    rw [p1 b, p1 a, p2 a, ha, hb, hc]; decide
  have step'' : ∀ a b c : Nat, a % 2 = 0 → b % 2 = 0 → c % 2 = 1 → (1 + b * c) % 2 = 1 ∧ (1 + a * c) % 2 = 1 ∧ (a * b) % 2 = 0 := fun a b c ha hb hc => by
    rw [p1 b, p1 a, p2 a, ha, hb, hc]; decide
  have all : ∀ t, (single (3 * t)).1 % 2 = 1 ∧ (single (3 * t)).2.1 % 2 = 1 ∧ (single (3 * t)).2.2 % 2 = 0 := fun t => by
    induction t with
    | zero => decide
    | succ t ih =>
      have p := step _ _ _ ih.1 ih.2.1 ih.2.2
      have q := step' _ _ _ p.1 p.2.1 p.2.2
      exact step'' _ _ _ q.1 q.2.1 q.2.2
  have h := all t
  have p := step _ _ _ h.1 h.2.1 h.2.2
  exact ⟨h.1, p.1, (step' _ _ _ p.1 p.2.1 p.2.2).1⟩
#print axioms level_is
#print axioms once
#print axioms more_than_twice
#print axioms for_ever
#print axioms last_digits
#print axioms remembers
#print axioms solves
#print axioms one_each
end Count
