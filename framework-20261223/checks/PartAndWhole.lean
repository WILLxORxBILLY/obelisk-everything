import Mathlib.Tactic
/-! # What can have a part in what. Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 182)
The start is any net, as in step 178 (`dist` counts links; a thing made of u and v has the places of both; its makers share a place). The things hold one order only: "went into the making of" (step 176 and
`Now176.lean`). Here: `Line u v n`: v is made from u in n steps, each time with some partner. No schedule, no beat and no shared moment is used. Each thing has two counts in itself: its size, how many start items
it is made of, and its depth, how many steps of making are under it.
1. `cone_by_size`: if u is a part of v, no place of v is more than (size v - size u) links from the places of u. On every net. One link for each start item, and no more.
2. `cone`: by depth: not more than 2^(depth v) - 2^(depth u) links.
3. `all_by_size`, `all_of_it`: on a row all of both is reached. 4. `clock`: a line from u to v has at most (depth v - depth u) steps; by 3 it can have them near and far.
5. `with_a_minus`: with z the size: the condition is that (links)^2 - (change of z)^2 is not above 0.
6. On a row, by spreads: `inside`: a part lies in the whole; `nested_is_enough`: for any wider spread some thing with it has u as a part. 7. `spread_cone`: lying in it is a cone in middle and width. -/
namespace PartAndWhole
inductive T (P : Type*) | item (a b : P) | made (u v : T P)
open T
variable {P : Type*}
def places : T P → Set P | item a b => {a, b} | made u v => places u ∪ places v
def depth : T P → ℕ | item _ _ => 0 | made u v => max (depth u) (depth v) + 1
def size : T P → ℕ | item _ _ => 1 | made u v => size u + size v
variable (dist : P → P → ℕ)
/-- an item joins places one link apart; the two makers share a place -/
def Ok : T P → Prop | item a b => dist a b ≤ 1 | made u v => Ok u ∧ Ok v ∧ ∃ p, p ∈ places u ∧ p ∈ places v
variable {dist} (self : ∀ p, dist p p = 0) (symm : ∀ p q, dist p q = dist q p) (tri : ∀ p q r, dist p r ≤ dist p q + dist q r)
include self symm tri
/-- step 178: no two places of a thing are more than 2^depth links apart -/
theorem wide : ∀ {u : T P}, Ok dist u → ∀ {p q}, p ∈ places u → q ∈ places u → dist p q ≤ 2 ^ depth u
  | item a b, h, p, q, hp, hq => by
    have h : dist a b ≤ 1 := h
    simp only [places, Set.mem_insert_iff, Set.mem_singleton_iff] at hp hq
    show dist p q ≤ 1
    rcases hp with rfl | rfl <;> rcases hq with rfl | rfl
    · rw [self]; omega
    · exact h
    · rw [symm]; exact h
    · rw [self]; omega
  | made u v, h, p, q, hp, hq => by
    obtain ⟨hu, hv, r, ru, rv⟩ := h
    have pu : 2 ^ depth u ≤ 2 ^ max (depth u) (depth v) := Nat.pow_le_pow_right (by norm_num) (le_max_left _ _)
    have pv : 2 ^ depth v ≤ 2 ^ max (depth u) (depth v) := Nat.pow_le_pow_right (by norm_num) (le_max_right _ _)
    have e : 2 ^ depth (made u v) = 2 ^ max (depth u) (depth v) + 2 ^ max (depth u) (depth v) := by show 2 ^ (_ + 1) = _; ring
    rw [e]
    rcases hp with hp | hp <;> rcases hq with hq | hq
    · have := wide hu hp hq; omega
    · have a := wide hu hp ru; have b := wide hv rv hq; have := tri p r q; omega
    · have a := wide hv hp rv; have b := wide hu ru hq; have := tri p r q; omega
    · have := wide hv hp hq; omega
omit self symm tri
/-- u is a part of v, n steps down -/
inductive Line (u : T P) : T P → ℕ → Prop
  | here : Line u u 0
  | left {w n} (v : T P) : Line u w n → Line u (made w v) (n + 1)
  | right {w n} (v : T P) : Line u w n → Line u (made v w) (n + 1)
include self symm tri
/-- no two places of a thing are more than its size apart -/
theorem wide_by_size : ∀ {u : T P}, Ok dist u → ∀ {p q}, p ∈ places u → q ∈ places u → dist p q ≤ size u
  | item a b, h, p, q, hp, hq => by simpa [depth, size] using wide self symm tri (u := item a b) h hp hq
  | made u v, h, p, q, hp, hq => by
    obtain ⟨hu, hv, r, ru, rv⟩ := h
    show dist p q ≤ size u + size v
    rcases hp with hp | hp <;> rcases hq with hq | hq
    · have := wide_by_size hu hp hq; omega
    · have a := wide_by_size hu hp ru; have b := wide_by_size hv rv hq; have := tri p r q; omega
    · have a := wide_by_size hv hp rv; have b := wide_by_size hu ru hq; have := tri p r q; omega
    · have := wide_by_size hv hp hq; omega
/-- **1. The cone, by size.** -/
theorem cone_by_size {u v : T P} {n : ℕ} (l : Line u v n) (h : Ok dist v) : ∀ p ∈ places v, ∃ q ∈ places u, dist q p + size u ≤ size v := by
  have step : ∀ {w x : T P}, (∀ p ∈ places w, ∃ q ∈ places u, dist q p + size u ≤ size w) → Ok dist x → (∃ r, r ∈ places w ∧ r ∈ places x) →
      ∀ p, p ∈ places w ∨ p ∈ places x → ∃ q ∈ places u, dist q p + size u ≤ size w + size x := by
    rintro w x ih ox ⟨r, rw', rx⟩ p hp
    rcases hp with hp | hp
    · obtain ⟨q, hq, e⟩ := ih p hp; exact ⟨q, hq, by omega⟩
    · obtain ⟨q, hq, e⟩ := ih r rw'
      have := wide_by_size self symm tri ox rx hp; have := tri q r p; exact ⟨q, hq, by omega⟩
  induction l with
  | here => intro p hp; exact ⟨p, hp, by rw [self]; omega⟩
  | left v _ ih => obtain ⟨a, b, r, x, y⟩ := h; exact fun p hp => step (ih a) b ⟨r, x, y⟩ p hp
  | right v _ ih => obtain ⟨a, b, r, x, y⟩ := h; exact fun p hp => by show ∃ q ∈ places u, _ ≤ size _ + size _; rw [add_comm (size v)]; exact step (ih b) a ⟨r, y, x⟩ p hp.symm
/-- **2. The cone, by depth.** -/
theorem cone {u v : T P} {n : ℕ} (l : Line u v n) (h : Ok dist v) : ∀ p ∈ places v, ∃ q ∈ places u, dist q p + 2 ^ depth u ≤ 2 ^ depth v := by
  have step : ∀ {w x z : T P}, (∀ p ∈ places w, ∃ q ∈ places u, dist q p + 2 ^ depth u ≤ 2 ^ depth w) → Ok dist x → (∃ r, r ∈ places w ∧ r ∈ places x) → depth z = max (depth w) (depth x) + 1 →
      ∀ p, p ∈ places w ∨ p ∈ places x → ∃ q ∈ places u, dist q p + 2 ^ depth u ≤ 2 ^ depth z := by
    rintro w x z ih ox ⟨r, rw', rx⟩ dz p hp
    have a : 2 ^ depth w ≤ 2 ^ max (depth w) (depth x) := Nat.pow_le_pow_right (by norm_num) (le_max_left _ _)
    have b : 2 ^ depth x ≤ 2 ^ max (depth w) (depth x) := Nat.pow_le_pow_right (by norm_num) (le_max_right _ _)
    have c : 2 ^ depth z = 2 ^ max (depth w) (depth x) + 2 ^ max (depth w) (depth x) := by rw [dz]; ring
    have o1 : 0 < 2 ^ depth u := by positivity
    have o2 : 0 < 2 ^ max (depth w) (depth x) := by positivity
    rcases hp with hp | hp
    · obtain ⟨q, hq, e⟩ := ih p hp; exact ⟨q, hq, by omega⟩
    · obtain ⟨q, hq, e⟩ := ih r rw'
      have := wide self symm tri ox rx hp; have := tri q r p; exact ⟨q, hq, by omega⟩
  induction l with
  | here => intro p hp; exact ⟨p, hp, by rw [self]; omega⟩
  | left v _ ih => obtain ⟨a, b, r, x, y⟩ := h; exact fun p hp => step (ih a) b ⟨r, x, y⟩ rfl p hp
  | right v _ ih => obtain ⟨a, b, r, x, y⟩ := h; exact fun p hp => step (ih b) a ⟨r, y, x⟩ (by show max _ _ + 1 = _; rw [max_comm]) p hp.symm
omit self symm tri
/-- **4. The clock.** -/
theorem clock {u v : T P} {n : ℕ} (l : Line u v n) : n + depth u ≤ depth v := by
  induction l with
  | here => omega
  | left v _ ih => show _ ≤ max _ _ + 1; have := le_max_left (depth ‹T P›) (depth v); omega
  | right v _ ih => show _ ≤ max _ _ + 1; have := le_max_right (depth v) (depth ‹T P›); omega
/-! ## On a row all of the cone is reached -/
def rd (p q : ℤ) : ℕ := (p - q).natAbs
/-- straight things of the row: an item joins x and x + 1; two makers that lie end to end, and either may come first -/
inductive Row : T ℤ → ℤ → ℤ → Prop
  | item (x : ℤ) : Row (item x (x + 1)) x (x + 1)
  | made {u v p r q} : Row u p r → Row v r q → p ≠ q → Row (made u v) p q
  | made' {u v p r q} : Row u p r → Row v r q → p ≠ q → Row (made v u) p q
theorem Row.has {u p q} (h : Row u p q) : p ∈ places u ∧ q ∈ places u := by
  induction h with
  | item x => exact ⟨Or.inl rfl, Or.inr rfl⟩
  | made _ _ _ i j => exact ⟨Or.inl i.1, Or.inr j.2⟩
  | made' _ _ _ i j => exact ⟨Or.inr i.1, Or.inl j.2⟩
theorem Row.ok {u p q} (h : Row u p q) : Ok rd u := by
  induction h with
  | item x => show (x - (x + 1)).natAbs ≤ 1; omega
  | made a b _ i j => exact ⟨i, j, _, a.has.2, b.has.1⟩
  | made' a b _ i j => exact ⟨j, i, _, b.has.1, a.has.2⟩
/-- a thing from x to x + d, at most s deep, when d is at most 2^s -/
theorem halves : ∀ (s d : ℕ) (x : ℤ), 1 ≤ d → d ≤ 2 ^ s → ∃ u, Row u x (x + d) ∧ depth u ≤ s
  | 0, d, x, h1, h2 => by
    obtain rfl : d = 1 := by simp at h2; omega
    exact ⟨item x (x + 1), by exact_mod_cast Row.item x, le_rfl⟩
  | s + 1, d, x, h1, h2 => by
    rcases Nat.lt_or_ge d 2 with c | c
    · obtain ⟨u, a, b⟩ := halves s d x h1 (by have : 1 ≤ 2 ^ s := Nat.one_le_two_pow; omega); exact ⟨u, a, by omega⟩
    · have q : 2 ^ (s + 1) = 2 * 2 ^ s := by ring
      obtain ⟨u, a, b⟩ := halves s (d - d / 2) x (by omega) (by omega)
      obtain ⟨v, a', b'⟩ := halves s (d / 2) (x + (d - d / 2 : ℕ)) (by omega) (by omega)
      have ends : x + (d - d / 2 : ℕ) + (d / 2 : ℕ) = x + d := by push_cast [Nat.cast_sub (Nat.div_le_self d 2)]; ring
      rw [ends] at a'
      exact ⟨made u v, a.made a' (by omega), Nat.succ_le_succ (max_le b b')⟩
/-- **3. All of it, and the same clock.** u goes from a to b. For every k from n to 2^t - 2^s, t = s + n, there is a thing t deep that ends k links further on, and has u as a part n steps down. -/
theorem all_of_it {u : T ℤ} {a b : ℤ} (hu : Row u a b) (ab : a < b) : ∀ (n k : ℕ), n ≤ k → k + 2 ^ depth u ≤ 2 ^ (depth u + n) → ∃ v, Row v a (b + k) ∧ depth v = depth u + n ∧ Line u v n
  | 0, k, _, h2 => by
    obtain rfl : k = 0 := by rw [add_zero] at h2; omega
    exact ⟨u, by simpa using hu, rfl, Line.here⟩
  | n + 1, k, h1, h2 => by
    have q : 2 ^ (depth u + (n + 1)) = 2 ^ (depth u + n) + 2 ^ (depth u + n) := by rw [← add_assoc]; ring
    have m : n + 2 ^ depth u ≤ 2 ^ (depth u + n) := by
      rw [pow_add]; have x : n + 1 ≤ 2 ^ n := Nat.lt_two_pow_self; have y : 1 ≤ 2 ^ depth u := Nat.one_le_two_pow
      nlinarith
    have o1 : 0 < 2 ^ depth u := by positivity
    have o2 : 0 < 2 ^ (depth u + n) := by positivity
    obtain ⟨v, r, d, l⟩ := all_of_it hu ab n (min (k - 1) (2 ^ (depth u + n) - 2 ^ depth u)) (by omega) (by omega)
    obtain ⟨w, r', d'⟩ := halves (depth u + n) (k - min (k - 1) (2 ^ (depth u + n) - 2 ^ depth u)) (b + (min (k - 1) (2 ^ (depth u + n) - 2 ^ depth u) : ℕ)) (by omega) (by omega)
    have e : b + (min (k - 1) (2 ^ (depth u + n) - 2 ^ depth u) : ℕ) + (k - min (k - 1) (2 ^ (depth u + n) - 2 ^ depth u) : ℕ) = b + k := by
      rw [Nat.cast_sub (by omega)]; ring
    rw [e] at r'
    exact ⟨made v w, r.made r' (by omega), by show max _ _ + 1 = _; rw [d, max_eq_left d']; ring, l.left w⟩
/-- **3. By size.** For every k there is a thing with k start items more that ends k links further on and has u as a part. -/
theorem all_by_size {u : T ℤ} {a b : ℤ} (hu : Row u a b) (ab : a < b) : ∀ k : ℕ, ∃ v, Row v a (b + k) ∧ size v = size u + k ∧ Line u v k
  | 0 => ⟨u, by simpa using hu, rfl, Line.here⟩
  | k + 1 => by
    obtain ⟨v, r, s, l⟩ := all_by_size hu ab k
    have i := Row.item (b + k)
    rw [show b + (k : ℤ) + 1 = b + ((k + 1 : ℕ) : ℤ) by push_cast; ring] at i
    exact ⟨made v _, r.made i (by push_cast; omega), by show size v + 1 = _; omega, l.left _⟩
/-- **5. With a minus.** -/
theorem with_a_minus (x m n : ℕ) (h : m ≤ n) : x + m ≤ n ↔ (x : ℤ) ^ 2 - ((n : ℤ) - m) ^ 2 ≤ 0 := by
  have g : (m : ℤ) ≤ n := by exact_mod_cast h
  constructor
  · intro q; have q' : (x : ℤ) + m ≤ n := by exact_mod_cast q
    have : (x : ℤ) ^ 2 ≤ ((n : ℤ) - m) ^ 2 := pow_le_pow_left₀ (by positivity) (by linarith) 2
    linarith
  · intro q; have : (x : ℤ) ≤ n - m := abs_le_of_sq_le_sq' (by linarith) (by linarith) |>.2
    have q' : (x : ℤ) + m ≤ n := by linarith
    exact_mod_cast q'
/-! ## 6. On a row, by spreads (after the Maldacena session's review): the spread of a thing is from its least place to its greatest -/
/-- a part lies in the whole -/
theorem inside {P : Type*} {u v : T P} {n : ℕ} (l : Line u v n) : places u ⊆ places v := by
  induction l with
  | here => exact fun _ h => h
  | left _ _ ih => exact fun _ h => Or.inl (ih h)
  | right _ _ ih => exact fun _ h => Or.inr (ih h)
/-- all places of u are between a and b -/
def In (u : T ℤ) (a b : ℤ) : Prop := ∀ p ∈ places u, a ≤ p ∧ p ≤ b
/-- **6. And lying in it is enough:** let u have the spread from a to b, and take any wider spread, i further to the left and j further to the right. Some thing with that spread has u as a part. -/
theorem nested_is_enough {u : T ℤ} {a b : ℤ} (hu : Row u a b) (ab : a < b) (iu : In u a b) (i j : ℕ) : ∃ v n, Row v (a - i) (b + j) ∧ In v (a - i) (b + j) ∧ Line u v n := by
  have right : ∀ j : ℕ, ∃ v, Row v a (b + j) ∧ In v a (b + j) ∧ Line u v j := fun j => by
    induction j with
    | zero => exact ⟨u, by simpa using hu, by simpa using iu, Line.here⟩
    | succ k ih =>
      obtain ⟨v, r, iv, l⟩ := ih
      have t := Row.item (b + k)
      refine ⟨made v (item (b + k) (b + k + 1)), ?_, ?_, l.left _⟩
      · have := r.made t (by omega); rwa [show b + ((k + 1 : ℕ) : ℤ) = b + k + 1 by push_cast; ring]
      · intro p hp; rcases hp with hp | hp
        · have := iv p hp; push_cast; omega
        · simp only [places, Set.mem_insert_iff, Set.mem_singleton_iff] at hp; push_cast; omega
  obtain ⟨w, rw', iw, lw⟩ := right j
  have left : ∀ i : ℕ, ∃ v n, Row v (a - i) (b + j) ∧ In v (a - i) (b + j) ∧ Line u v n := fun i => by
    induction i with
    | zero => exact ⟨w, j, by simpa using rw', by simpa using iw, lw⟩
    | succ k ih =>
      obtain ⟨v, n, r, iv, l⟩ := ih
      have t := Row.item (a - k - 1)
      rw [show a - (k : ℤ) - 1 + 1 = a - k by ring] at t
      refine ⟨made (item (a - k - 1) (a - k)) v, n + 1, ?_, ?_, l.right _⟩
      · have := t.made r (by omega); rwa [show a - ((k + 1 : ℕ) : ℤ) = a - k - 1 by push_cast; ring]
      · intro p hp; rcases hp with hp | hp
        · simp only [places, Set.mem_insert_iff, Set.mem_singleton_iff] at hp; push_cast; omega
        · have := iv p hp; push_cast; omega
  exact left i
/-- **7.** Lying in it, said by middles and widths: (twice the change of the middle)^2 - (change of the width)^2 is not above 0. -/
theorem spread_cone (a b c d : ℤ) (h : b - a ≤ d - c) : (c ≤ a ∧ b ≤ d) ↔ ((a + b) - (c + d)) ^ 2 - ((d - c) - (b - a)) ^ 2 ≤ 0 := by
  constructor
  · rintro ⟨h1, h2⟩; nlinarith [mul_nonneg (sub_nonneg.2 h1) (sub_nonneg.2 h2)]
  · intro q
    have := abs_le_of_sq_le_sq' (show ((a + b) - (c + d)) ^ 2 ≤ ((d - c) - (b - a)) ^ 2 by linarith) (by linarith)
    constructor <;> linarith [this.1, this.2]
end PartAndWhole
#print axioms PartAndWhole.cone_by_size
#print axioms PartAndWhole.cone
#print axioms PartAndWhole.all_by_size
#print axioms PartAndWhole.clock
#print axioms PartAndWhole.all_of_it
#print axioms PartAndWhole.with_a_minus
#print axioms PartAndWhole.inside
#print axioms PartAndWhole.nested_is_enough
#print axioms PartAndWhole.spread_cone
