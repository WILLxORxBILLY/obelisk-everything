import PClosure
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Card
import Mathlib.Data.List.Count
/-! # How many hits it takes until the order can leave a sign. All sizes. Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027 (chain step 286).
PClosure is primitive-closure/Closure.lean (step 282): signed things, `adj` (other to each other), `Hits` (each act is a hit), `thing` (what the acts make), `turned`.
The law was stated by the joint frontier lane (ODD-GIRTH-NATIVE-RETURN-20270101.md, 87e2079c0), with a proof on single hits. Here it is proved on the residents themselves, which gives a little more.
1. `ring_needed`   the same hits in two orders, each act a hit both times, opposite signs: then there is a closed odd walk among the residents that act, no longer than the number of DIFFERENT residents.
   `length_law`    so at least g different residents act, g the shortest odd closed walk. `two_never`: two residents never do it (the Lincoln session's law for two acts, and more: however often each acts).
2. `loop_needed`   each resident hits an even number of times: if the sign is not that of the same hits undone in pairs, there are at least 2 g hits.
3. `ring_gives`    a ring of m with no joins across, m odd: one way round and the other are both hits at each act, and the signs are opposite. So g is reached.
   `twice_round`   twice round: 2 m hits, all readings back, the sign changed for m odd. So 2 g is reached too.
   `start_is_there` the start it needs is always there: every second resident of the ring, added up.
No grade has to be independent of the others, and no square has to be +1. -/
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
open Finset PrimitiveClosure
namespace OddRing

/-! ## Walks -/
inductive Wk (E : ℕ → ℕ → Prop) : ℕ → ℕ → ℕ → Prop
  | here (i : ℕ) : Wk E 0 i i
  | step {n i j k : ℕ} : Wk E n i j → E j k → Wk E (n + 1) i k
variable {E : ℕ → ℕ → Prop}
theorem Wk.trans {n m i j k : ℕ} (a : Wk E n i j) (b : Wk E m j k) : Wk E (n + m) i k := by
  induction b with
  | here => exact a
  | step _ e ih => exact (ih a).step e
theorem Wk.one {i j : ℕ} (e : E i j) : Wk E 1 i j := (Wk.here i).step e
theorem Wk.back (sym : ∀ i j, E i j → E j i) {n i j : ℕ} (a : Wk E n i j) : Wk E n j i := by
  induction a with
  | here => exact .here _
  | @step n i j k _ e ih => rw [Nat.add_comm]; exact (Wk.one (sym _ _ e)).trans ih
theorem Wk.mono {F : ℕ → ℕ → Prop} (h : ∀ i j, E i j → F i j) {n i j : ℕ} (a : Wk E n i j) : Wk F n i j := by
  induction a with
  | here => exact .here _
  | step _ e ih => exact ih.step (h _ _ e)
theorem Wk.path {n i j : ℕ} (a : Wk E n i j) : ∃ f : ℕ → ℕ, f 0 = i ∧ f n = j ∧ ∀ t < n, E (f t) (f (t + 1)) := by
  induction a with
  | here i => exact ⟨fun _ => i, rfl, rfl, fun _ h => absurd h (Nat.not_lt_zero _)⟩
  | @step n i j k _ e ih =>
    obtain ⟨f, h0, hn, hf⟩ := ih
    refine ⟨Function.update f (n + 1) k, by rw [Function.update_of_ne (by omega), h0], Function.update_self _ _ _, fun t ht => ?_⟩
    rw [Function.update_of_ne (by omega : t ≠ n + 1)]
    by_cases c : t = n
    · subst c; rw [Function.update_self, hn]; exact e
    · rw [Function.update_of_ne (by omega)]; exact hf t (by omega)
theorem part {f : ℕ → ℕ} {n : ℕ} (hf : ∀ t < n, E (f t) (f (t + 1))) (i d : ℕ) (h : i + d ≤ n) : Wk E d (f i) (f (i + d)) := by
  induction d with
  | zero => exact .here _
  | succ d ih => exact (ih (by omega)).step (hf (i + d) (by omega))
/-- an odd closed walk in a finite set can be had no longer than the set -/
theorem shorten (A : Finset ℕ) (inA : ∀ i j, E i j → i ∈ A) {n v : ℕ} (o : Odd n) (w : Wk E n v v) : ∃ m, Odd m ∧ m ≤ A.card ∧ ∃ u, Wk E m u u := by
  induction n using Nat.strong_induction_on generalizing v with
  | _ n ih =>
    by_cases c : n ≤ A.card
    · exact ⟨n, o, c, v, w⟩
    obtain ⟨f, h0, hn, hf⟩ := w.path
    obtain ⟨i, hi, j, hj, ne, e⟩ := exists_ne_map_eq_of_card_lt_of_maps_to (s := range n) (t := A) (by rw [card_range]; omega) (fun t ht => inA _ _ (hf t (mem_range.1 ht)))
    rw [mem_range] at hi hj
    wlog lt : i < j generalizing i j
    · exact this j hj i hi ne.symm e.symm (by omega)
    have w1 := part hf i (j - i) (by omega); rw [show i + (j - i) = j by omega, ← e] at w1
    have a := part hf 0 i (by omega); rw [Nat.zero_add, h0] at a
    have b := part hf j (n - j) (by omega); rw [show j + (n - j) = n by omega, hn, ← e] at b
    rcases Nat.even_or_odd (j - i) with ev | od
    · refine ih (i + (n - j)) (by omega) ?_ (a.trans b)
      rcases o with ⟨p, hp⟩; rcases ev with ⟨q, hq⟩; exact ⟨p - q, by omega⟩
    · exact ih (j - i) (by omega) od w1
/-- no odd closed walk: two colours are enough -/
theorem colours (sym : ∀ i j, E i j → E j i) (none : ∀ n v, Odd n → ¬Wk E n v v) : ∃ c : ℕ → Prop, ∀ i j, E i j → ¬(c i ↔ c j) := by
  let R : Setoid ℕ := ⟨fun i j => ∃ n, Wk E n i j, fun i => ⟨0, .here i⟩, fun ⟨n, a⟩ => ⟨n, a.back sym⟩, fun ⟨n, a⟩ ⟨m, b⟩ => ⟨n + m, a.trans b⟩⟩
  let rt : ℕ → ℕ := fun i => (Quotient.mk R i).out
  have rootTo : ∀ i, ∃ n, Wk E n (rt i) i := fun i => Quotient.exact (Quotient.out_eq (Quotient.mk R i))
  refine ⟨fun i => ∃ n, Even n ∧ Wk E n (rt i) i, fun i j e h => ?_⟩
  have rr : rt i = rt j := congrArg Quotient.out (Quotient.sound (show R.r i j from ⟨1, Wk.one e⟩))
  obtain ⟨n, a⟩ := rootTo i; obtain ⟨m, b⟩ := rootTo j
  have close : ∀ n m, Wk E n (rt i) i → Wk E m (rt j) j → ¬Odd (n + 1 + m) := fun n m a b o =>
    none _ _ o ((a.step e).trans ((rr ▸ b).back sym))
  by_cases c : ∃ n, Even n ∧ Wk E n (rt i) i
  · obtain ⟨p, hp, a'⟩ := c; obtain ⟨q, hq, b'⟩ := h.1 ⟨p, hp, a'⟩
    exact close p q a' b' (by rcases hp with ⟨x, hx⟩; rcases hq with ⟨y, hy⟩; exact ⟨x + y, by omega⟩)
  · have c' := fun x => c (h.2 x)
    have o1 : Odd n := Nat.not_even_iff_odd.1 fun ev => c ⟨n, ev, a⟩
    have o2 : Odd m := Nat.not_even_iff_odd.1 fun ev => c' ⟨m, ev, b⟩
    exact close n m a b (by rcases o1 with ⟨x, hx⟩; rcases o2 with ⟨y, hy⟩; exact ⟨x + y + 1, by omega⟩)

/-! ## The core: even at every resident, and two colours, then even in all -/
theorem even_in_all (A : Finset ℕ) (f : ℕ → ℕ → ZMod 2) (sym : ∀ i j, f i j = f j i) (self : ∀ i, f i i = 0) (rows : ∀ i, ∑ j ∈ A, f i j = 0) (c : ℕ → Prop) (two : ∀ i j, f i j ≠ 0 → ¬(c i ↔ c j)) :
    ∑ i ∈ A, ∑ j ∈ A, (if j < i then f i j else 0) = 0 := by
  classical
  have split : ∀ i j, (if j < i then f i j else 0) = (if c i then (if j < i then f i j else 0) else 0) + (if c j then (if j < i then f j i else 0) else 0) := fun i j => by
    by_cases z : f i j = 0
    · have z' : f j i = 0 := by rw [← sym, z]
      simp [z, z']
    · have t := two i j z
      by_cases a : c i <;> by_cases b : c j <;> simp_all [sym j i]
  have e1 : ∑ i ∈ A, ∑ j ∈ A, (if j < i then f i j else 0) = ∑ i ∈ A, ∑ j ∈ A, (if c i then (if j < i then f i j else 0) else 0) + ∑ i ∈ A, ∑ j ∈ A, (if c j then (if j < i then f j i else 0) else 0) := by
    rw [← sum_add_distrib]; refine sum_congr rfl fun i _ => ?_; rw [← sum_add_distrib]; exact sum_congr rfl fun j _ => split i j
  rw [e1, sum_comm (f := fun i j => if c j then (if j < i then f j i else 0) else 0), ← sum_add_distrib]
  refine sum_eq_zero fun i _ => ?_
  rw [← sum_add_distrib]
  have : ∀ j ∈ A, ((if c i then (if j < i then f i j else 0) else 0) + if c i then (if i < j then f i j else 0) else 0) = if c i then f i j else 0 := fun j _ => by
    by_cases a : c i
    · rcases lt_trichotomy i j with h | h | h
      · simp [a, h, not_lt.2 h.le]
      · subst h; simp [self]
      · simp [a, h, not_lt.2 h.le]
    · simp [a]
  rw [sum_congr rfl this]
  by_cases a : c i
  · simp only [a, if_true]; exact rows i
  · simp [a]
theorem core (A : Finset ℕ) (ad : ℕ → ℕ → Bool) (D : ℕ → ℕ → ZMod 2) (out : ∀ i j, D i j ≠ 0 → i ∈ A) (sym : ∀ i j, ad i j = ad j i) (self : ∀ i, ad i i = false) (ds : ∀ i j, i ≠ j → D i j = D j i)
    (rows : ∀ i, ∑ j ∈ A, (if ad i j then D i j else 0) = 0) (odd : ∑ i ∈ A, ∑ j ∈ A, (if j < i then (if ad i j then D i j else 0) else 0) ≠ 0) :
    ∃ n, Odd n ∧ n ≤ A.card ∧ ∃ v, Wk (fun i j => ad i j = true) n v v := by
  let f : ℕ → ℕ → ZMod 2 := fun i j => if ad i j then D i j else 0
  have fs : ∀ i j, f i j = f j i := fun i j => by
    show (if ad i j then D i j else 0) = if ad j i then D j i else 0
    by_cases e : i = j
    · rw [e]
    · rw [sym i j, ds i j e]
  have f0 : ∀ i, f i i = 0 := fun i => by show (if ad i i then D i i else 0) = 0; rw [self]; rfl
  by_contra no
  obtain ⟨c, hc⟩ := colours (E := fun i j => f i j ≠ 0) (fun i j h => by show f j i ≠ 0; rw [fs]; exact h) (fun n v o w => by
    obtain ⟨m, om, hm, u, w'⟩ := shorten A (fun i j h => out i j fun z => h (by show (if ad i j then D i j else 0) = 0; rw [z]; simp)) o w
    exact no ⟨m, om, hm, u, w'.mono fun i j h => by
      by_contra q; exact h (by show (if ad i j then D i j else 0) = 0; rw [if_neg q])⟩)
  exact odd (even_in_all A f fs f0 rows c hc)

/-! ## Counting who comes after whom -/
/-- pairs of a hit by i and an earlier hit by j. The newest hit stands first -/
def newer (i j : ℕ) : List ℕ → ℕ | [] => 0 | x :: l => (if x = i then l.count j else 0) + newer i j l
theorem newer_both (i j : ℕ) (ne : i ≠ j) : ∀ l : List ℕ, newer i j l + newer j i l = l.count i * l.count j
  | [] => by simp [newer]
  | x :: l => by
    have ih := newer_both i j ne l
    by_cases a : x = i
    · subst a; simp only [newer, if_true, if_neg ne, List.count_cons_self, List.count_cons_of_ne ne.symm]; nlinarith
    · by_cases b : x = j
      · subst b; simp only [newer, if_true, if_neg a, List.count_cons_self, List.count_cons_of_ne (Ne.symm a)]; nlinarith
      · simp only [newer, if_neg a, if_neg b, List.count_cons_of_ne (Ne.symm a), List.count_cons_of_ne (Ne.symm b)]; omega
theorem countP_sum (p : ℕ → Bool) (A : Finset ℕ) : ∀ l : List ℕ, (∀ x ∈ l, x ∈ A) → l.countP p = ∑ j ∈ A, if p j then l.count j else 0
  | [], _ => by simp
  | x :: l, h => by
    have ih := countP_sum p A l fun y hy => h y (List.mem_cons_of_mem _ hy)
    have e : ∀ j ∈ A, (if p j then (x :: l).count j else 0) = (if p j then l.count j else 0) + if j = x then (if p x then 1 else 0) else 0 := fun j _ => by
      by_cases c : j = x
      · subst c; by_cases q : p j = true <;> simp [q]
      · simp [c, List.count_cons_of_ne c]
    rw [sum_congr rfl e, sum_add_distrib, ← ih, sum_ite_eq' A x, if_pos (h x (List.mem_cons_self _ _)), List.countP_cons]
section Main
variable {G V : Type*} [Group G] (S : Signed G V) (val : ℕ → G)
theorem rows_of_hits (r : ℕ → ℕ) (A : Finset ℕ) (i : ℕ) : ∀ l : List ℕ, (∀ x ∈ l, x ∈ A) → Hits S val r l → ((l.count i * r i + ∑ j ∈ A, (if adj S val i j then newer i j l else 0) : ℕ) : ZMod 2) = (l.count i : ℕ)
  | [], _, _ => by simp [newer]
  | x :: l, h, hh => by
    have ih := rows_of_hits r A i l (fun y hy => h y (List.mem_cons_of_mem _ hy)) hh.1
    by_cases c : x = i
    · subst c
      have odd : ((r x + l.countP (adj S val x) : ℕ) : ZMod 2) = 1 := by rw [← ZMod.natCast_mod, hh.2]; rfl
      rw [countP_sum _ A l fun y hy => h y (List.mem_cons_of_mem _ hy)] at odd
      have e : ∑ j ∈ A, (if adj S val x j then newer x j (x :: l) else 0) = ∑ j ∈ A, (if adj S val x j then l.count j else 0) + ∑ j ∈ A, if adj S val x j then newer x j l else 0 := by
        rw [← sum_add_distrib]; refine sum_congr rfl fun j _ => ?_; by_cases q : adj S val x j = true <;> simp [q, newer]
      rw [e, List.count_cons_self]; push_cast at ih odd ⊢
      linear_combination ih + odd
    · have e : ∑ j ∈ A, (if adj S val i j then newer i j (x :: l) else 0) = ∑ j ∈ A, if adj S val i j then newer i j l else 0 := sum_congr rfl fun j _ => by simp [newer, c]
      rw [e, List.count_cons_of_ne (Ne.symm c)]; exact ih
theorem turned_sum (A : Finset ℕ) : ∀ l : List ℕ, (∀ x ∈ l, x ∈ A) → turned S val l = ∑ i ∈ A, ∑ j ∈ A, if j < i then (if adj S val i j then newer i j l else 0) else 0
  | [], _ => by simp [turned, newer]
  | x :: l, h => by
    have ih := turned_sum A l fun y hy => h y (List.mem_cons_of_mem _ hy)
    have p : past S val x l = ∑ j ∈ A, if j < x then (if adj S val x j then l.count j else 0) else 0 := by
      unfold past; rw [countP_sum _ A l fun y hy => h y (List.mem_cons_of_mem _ hy)]
      refine sum_congr rfl fun j _ => ?_
      by_cases a : j < x <;> simp [a, adj]
    have e : ∀ i ∈ A, (∑ j ∈ A, if j < i then (if adj S val i j then newer i j (x :: l) else 0) else 0) = (if i = x then (∑ j ∈ A, if j < x then (if adj S val x j then l.count j else 0) else 0) else 0) + ∑ j ∈ A, if j < i then (if adj S val i j then newer i j l else 0) else 0 := fun i _ => by
      by_cases c : i = x
      · subst c; rw [if_pos rfl, ← sum_add_distrib]; refine sum_congr rfl fun j _ => ?_
        by_cases a : j < i <;> by_cases b : adj S val i j = true <;> simp [a, b, newer]
      · rw [if_neg c, zero_add]; refine sum_congr rfl fun j _ => ?_; simp [newer, Ne.symm c]
    rw [turned, p, ih, sum_congr rfl e, sum_add_distrib, sum_ite_eq' A x, if_pos (h x (List.mem_cons_self _ _))]
theorem adj_comm (ne : S.z ≠ 1) (i j : ℕ) : adj S val i j = adj S val j i := by
  cases h : adj S val i j
  · cases k : adj S val j i
    · rfl
    · rw [both_ways S val ne _ _ k] at h; cases h
  · rw [both_ways S val ne _ _ h]
theorem z_pow (n : ℕ) (h : (n : ZMod 2) = 0) : S.z ^ n = 1 := by
  have := pow_parity S (n := n) (k := 0) (by have := (ZMod.natCast_zmod_eq_zero_iff_dvd n 2).1 h; omega); simpa using this
/-- **Opposite signs need an odd ring among the residents that act.** Any number of hits, each as often as one likes -/
theorem ring_needed (ne : S.z ≠ 1) (r : ℕ → ℕ) {l k : List ℕ} (p : l.Perm k) (hl : Hits S val r l) (hk : Hits S val r k) (opposite : thing val l ≠ thing val k) :
    ∃ n, Odd n ∧ n ≤ l.toFinset.card ∧ ∃ v, Wk (fun i j => adj S val i j = true) n v v := by
  have il : ∀ x ∈ l, x ∈ l.toFinset := fun x h => List.mem_toFinset.2 h
  have ik : ∀ x ∈ k, x ∈ l.toFinset := fun x h => List.mem_toFinset.2 (p.mem_iff.2 h)
  have zero : ∀ i j (m : List ℕ), m.count i = 0 → newer i j m = 0 := fun i j m => by
    induction m with
    | nil => intro _; rfl
    | cons x m ih =>
      intro h
      have c : x ≠ i := fun e => by subst e; rw [List.count_cons_self] at h; omega
      rw [List.count_cons_of_ne (Ne.symm c)] at h; simp [newer, c, ih h]
  refine core l.toFinset (adj S val) (fun i j => (newer i j l : ZMod 2) + newer i j k) (fun i j h => ?_) (adj_comm S val ne) (not_self S val ne) (fun i j n => ?_) (fun i => ?_) ?_
  · by_contra c
    have c0 : l.count i = 0 := List.count_eq_zero.2 fun m => c (List.mem_toFinset.2 m)
    exact h (by show (newer i j l : ZMod 2) + newer i j k = 0; rw [zero i j l c0, zero i j k (by rw [← p.count_eq, c0])]; simp)
  · have a := congrArg (Nat.cast : ℕ → ZMod 2) (newer_both i j n l); have b := congrArg (Nat.cast : ℕ → ZMod 2) (newer_both i j n k)
    rw [← p.count_eq, ← p.count_eq] at b; push_cast at a b
    have two : ∀ x : ZMod 2, x + x = 0 := by decide
    have h1 := two (newer j i l : ZMod 2); have h2 := two (newer j i k : ZMod 2); have h3 := two ((l.count i : ZMod 2) * l.count j)
    linear_combination a + b - h1 - h2 + h3
  · have a := rows_of_hits S val r l.toFinset i l il hl; have b := rows_of_hits S val r l.toFinset i k ik hk
    rw [← p.count_eq] at b; push_cast at a b
    have two : ∀ x : ZMod 2, x + x = 0 := by decide
    have e : ∑ j ∈ l.toFinset, (if adj S val i j then ((newer i j l : ZMod 2) + newer i j k) else 0) = ∑ j ∈ l.toFinset, (if adj S val i j then (newer i j l : ZMod 2) else 0) + ∑ j ∈ l.toFinset, if adj S val i j then (newer i j k : ZMod 2) else 0 := by
      rw [← sum_add_distrib]; refine sum_congr rfl fun j _ => ?_; by_cases q : adj S val i j = true <;> simp [q]
    have h1 := two ((l.count i : ZMod 2) * r i); have h2 := two (l.count i : ZMod 2)
    rw [e]; linear_combination a + b - h1 + h2
  · intro z
    have a := congrArg (Nat.cast : ℕ → ZMod 2) (turned_sum S val l.toFinset l il); have b := congrArg (Nat.cast : ℕ → ZMod 2) (turned_sum S val l.toFinset k ik)
    push_cast at a b
    have e : ∑ i ∈ l.toFinset, ∑ j ∈ l.toFinset, (if j < i then (if adj S val i j then ((newer i j l : ZMod 2) + newer i j k) else 0) else 0) = (turned S val l : ZMod 2) + turned S val k := by
      rw [a, b, ← sum_add_distrib]; refine sum_congr rfl fun i _ => ?_; rw [← sum_add_distrib]; refine sum_congr rfl fun j _ => ?_
      by_cases q : j < i <;> by_cases q' : adj S val i j = true <;> simp [q, q']
    rw [e] at z
    exact opposite (by rw [order_bit S val p, z_pow S _ (by push_cast; rw [add_comm]; exact z), one_mul])
/-- **The length law.** g: no odd closed walk is shorter. Then at least g different residents act, and so there are at least g hits -/
theorem length_law (ne : S.z ≠ 1) (r : ℕ → ℕ) {l k : List ℕ} (p : l.Perm k) (hl : Hits S val r l) (hk : Hits S val r k) (opposite : thing val l ≠ thing val k) (g : ℕ) (least : ∀ n v, Odd n → Wk (fun i j => adj S val i j = true) n v v → g ≤ n) :
    g ≤ l.toFinset.card ∧ g ≤ l.length := by
  obtain ⟨n, o, h, v, w⟩ := ring_needed S val ne r p hl hk opposite
  have := least n v o w; exact ⟨this.trans h, (this.trans h).trans (List.toFinset_card_le l)⟩
/-- **Two residents never do it,** however often each of them hits. (For one hit each this is the Lincoln session's `two_orders_no_minus`.) -/
theorem two_never (ne : S.z ≠ 1) (r : ℕ → ℕ) {l k : List ℕ} (p : l.Perm k) (hl : Hits S val r l) (hk : Hits S val r k) (few : l.toFinset.card ≤ 2) : thing val l = thing val k := by
  by_contra c
  obtain ⟨n, ⟨m, hm⟩, h, v, w⟩ := ring_needed S val ne r p hl hk c
  have : n = 1 := by omega
  rw [this] at w
  cases w with
  | step a e => cases a; rw [not_self S val ne] at e; cases e
/-- **A loop takes twice as many.** Each resident hits an even number of times; the sign is not that of the same hits set side by side, resident by resident. Then there are at least 2 n hits for an odd closed walk of length n -/
theorem loop_needed (ne : S.z ≠ 1) (r : ℕ → ℕ) {l : List ℕ} (hl : Hits S val r l) (even : ∀ i, Even (l.count i)) (changed : thing val l ≠ thing val (l.insertionSort (· ≤ ·))) :
    ∃ n, Odd n ∧ 2 * n ≤ l.length ∧ ∃ v, Wk (fun i j => adj S val i j = true) n v v := by
  have il : ∀ x ∈ l, x ∈ l.toFinset := fun x h => List.mem_toFinset.2 h
  have ev : ∀ i, (l.count i : ZMod 2) = 0 := fun i => by obtain ⟨m, hm⟩ := even i; rw [hm]; push_cast; exact (by decide : ∀ x : ZMod 2, x + x = 0) _
  have zero : ∀ i j (m : List ℕ), m.count i = 0 → newer i j m = 0 := fun i j m => by
    induction m with
    | nil => intro _; rfl
    | cons x m ih =>
      intro h
      have c : x ≠ i := fun e => by subst e; rw [List.count_cons_self] at h; omega
      rw [List.count_cons_of_ne (Ne.symm c)] at h; simp [newer, c, ih h]
  obtain ⟨n, o, h, w⟩ := core l.toFinset (adj S val) (fun i j => (newer i j l : ZMod 2)) (fun i j h => by
      by_contra c; exact h (by show (newer i j l : ZMod 2) = 0; rw [zero i j l (List.count_eq_zero.2 fun m => c (List.mem_toFinset.2 m))]; simp)) (adj_comm S val ne) (not_self S val ne)
    (fun i j n => by
      have a := congrArg (Nat.cast : ℕ → ZMod 2) (newer_both i j n l); push_cast at a; rw [ev i, zero_mul] at a
      have h1 := (by decide : ∀ x : ZMod 2, x + x = 0) (newer j i l : ZMod 2); linear_combination a - h1)
    (fun i => by have a := rows_of_hits S val r l.toFinset i l il hl; push_cast at a; rw [ev i, zero_mul, zero_add] at a; exact a)
    (fun z => by
      have a := congrArg (Nat.cast : ℕ → ZMod 2) (turned_sum S val l.toFinset l il); push_cast at a; rw [z] at a
      exact changed (by rw [to_sorted S val l, z_pow S _ a, one_mul]))
  refine ⟨n, o, ?_, w⟩
  have len : ∑ i ∈ l.toFinset, l.count i = l.length := List.sum_toFinset_count_eq_length l
  have two : ∀ i ∈ l.toFinset, 2 ≤ l.count i := fun i hi => by
    have pos := List.count_pos_iff.2 (List.mem_toFinset.1 hi); obtain ⟨m, hm⟩ := even i; omega
  have := card_nsmul_le_sum l.toFinset _ 2 two
  rw [len, smul_eq_mul] at this; omega

/-! ## A ring reaches it -/
theorem count_one (a : ℕ) : ∀ l : List ℕ, l.Nodup → l.countP (fun j => decide (j = a)) = if a ∈ l then 1 else 0
  | [], _ => by simp
  | x :: l, h => by
    have ih := count_one a l h.of_cons; have x' := (List.nodup_cons.1 h).1
    by_cases c : x = a
    · subst c; rw [List.countP_cons_of_pos _ _ (by simp), ih, if_neg x']; simp
    · rw [List.countP_cons_of_neg _ _ (by simp [c]), ih]; simp [Ne.symm c]
theorem count_two (a b : ℕ) (ab : a ≠ b) : ∀ l : List ℕ, l.Nodup → l.countP (fun j => decide (j = a ∨ j = b)) = (if a ∈ l then 1 else 0) + if b ∈ l then 1 else 0
  | [], _ => by simp
  | x :: l, h => by
    have ih := count_two a b ab l h.of_cons; have x' := (List.nodup_cons.1 h).1
    by_cases c : x = a
    · subst c; rw [List.countP_cons_of_pos _ _ (by simp), ih, if_neg x']; simp [ab.symm]; ring
    · by_cases d : x = b
      · subst d; rw [List.countP_cons_of_pos _ _ (by simp), ih, if_neg x']; simp [ab]
      · rw [List.countP_cons_of_neg _ _ (by simp [c, d]), ih]; simp [Ne.symm c, Ne.symm d]
/-- residents 0, 1, ..., m - 1 in a ring: just the neighbours are other -/
def Ring (m : ℕ) : Prop := ∀ i j, i < m → j < m → (adj S val i j = true ↔ (i + 1 = j ∨ j + 1 = i ∨ (i = 0 ∧ j + 1 = m) ∨ (j = 0 ∧ i + 1 = m)))
/-- the start is other to the two ends and to none between -/
def ends (m i : ℕ) : ℕ := if i = 0 ∨ i + 1 = m then 1 else 0
theorem up (m : ℕ) (m3 : 3 ≤ m) (ring : Ring S val m) : ∀ n ≤ m, Hits S val (ends m) (List.range n).reverse ∧ turned S val (List.range n).reverse = if n = m then m else n - 1
  | 0, _ => ⟨trivial, by rw [if_neg (by omega)]; rfl⟩
  | n + 1, h => by
    have ih := up m m3 ring n (by omega)
    have nd : (List.range n).reverse.Nodup := List.nodup_reverse.2 (List.nodup_range n)
    have e : (List.range (n + 1)).reverse = n :: (List.range n).reverse := by rw [List.range_succ, List.reverse_append]; rfl
    have cn : (List.range n).reverse.countP (adj S val n) = (if 1 ≤ n then 1 else 0) + if n + 1 = m then 1 else 0 := by
      by_cases n0 : n = 0
      · subst n0; rw [if_neg (by omega), if_neg (by omega)]; rfl
      by_cases last : n + 1 = m
      · rw [List.countP_congr (q := fun j => decide (j = n - 1 ∨ j = 0)) fun j hj => ?_, count_two _ _ (by omega) _ nd]
        · rw [if_pos (by simp; omega), if_pos (by simp; omega), if_pos (by omega), if_pos last]
        · have hj' : j < n := by simpa using hj
          rw [ring n j (by omega) (by omega)]; simp only [decide_eq_true_eq]; omega
      · rw [List.countP_congr (q := fun j => decide (j = n - 1)) fun j hj => ?_, count_one _ _ nd]
        · rw [if_pos (by simp; omega), if_pos (by omega), if_neg last]
        · have hj' : j < n := by simpa using hj
          rw [ring n j (by omega) (by omega)]; simp only [decide_eq_true_eq]; omega
    have pn : past S val n (List.range n).reverse = (List.range n).reverse.countP (adj S val n) := by
      unfold past; refine List.countP_congr fun j hj => ?_
      have hj' : j < n := by simpa using hj
      simp [hj', adj]
    rw [e]
    refine ⟨⟨ih.1, ?_⟩, ?_⟩
    · rw [cn]; unfold ends; split_ifs <;> omega
    · rw [turned, pn, cn, ih.2]; split_ifs <;> omega
theorem down (m : ℕ) (m3 : 3 ≤ m) (ring : Ring S val m) : ∀ n s, s + n = m → Hits S val (ends m) (List.range' s n) ∧ turned S val (List.range' s n) = 0
  | 0, s, _ => by simp [Hits, turned]
  | n + 1, s, h => by
    have ih := down m m3 ring n (s + 1) (by omega)
    have nd : (List.range' (s + 1) n).Nodup := List.nodup_range' _ _
    have mem : ∀ j, j ∈ List.range' (s + 1) n ↔ s + 1 ≤ j ∧ j < m := fun j => by rw [List.mem_range'_1]; omega
    have cn : (List.range' (s + 1) n).countP (adj S val s) = (if s + 1 < m then 1 else 0) + if s = 0 then 1 else 0 := by
      by_cases s0 : s = 0
      · rw [List.countP_congr (q := fun j => decide (j = 1 ∨ j = m - 1)) fun j hj => ?_, count_two _ _ (by omega) _ nd]
        · rw [if_pos ((mem _).2 (by omega)), if_pos ((mem _).2 (by omega)), if_pos (by omega), if_pos s0]
        · have := (mem j).1 hj; rw [ring s j (by omega) (by omega)]; simp only [decide_eq_true_eq]; omega
      · rw [List.countP_congr (q := fun j => decide (j = s + 1)) fun j hj => ?_, count_one _ _ nd]
        · rw [if_neg s0]; by_cases q : s + 1 < m
          · rw [if_pos ((mem _).2 (by omega)), if_pos q]
          · rw [if_neg (fun z => q ((mem _).1 z).2), if_neg q]
        · have := (mem j).1 hj; rw [ring s j (by omega) (by omega)]; simp only [decide_eq_true_eq]; omega
    have pn : past S val s (List.range' (s + 1) n) = 0 := by
      unfold past; rw [List.countP_eq_zero]; intro j hj; have := (mem j).1 hj; simp; omega
    rw [List.range'_succ]
    refine ⟨⟨ih.1, ?_⟩, ?_⟩
    · rw [cn]; unfold ends; split_ifs <;> omega
    · rw [turned, pn, ih.2]
/-- **A ring of m reaches it.** One way round and the other: each act is a hit both times, and the signs differ by (-1)^m. So for m odd they are opposite, in m hits -/
theorem ring_gives (m : ℕ) (m3 : 3 ≤ m) (ring : Ring S val m) :
    Hits S val (ends m) (List.range m).reverse ∧ Hits S val (ends m) (List.range m) ∧ thing val (List.range m).reverse = S.z ^ m * thing val (List.range m) ∧ (Odd m → thing val (List.range m).reverse = S.z * thing val (List.range m)) := by
  have a := up S val m m3 ring m le_rfl; have b := down S val m m3 ring m 0 (by omega)
  rw [← List.range_eq_range'] at b
  have e : thing val (List.range m).reverse = S.z ^ m * thing val (List.range m) := by
    rw [order_bit S val (List.reverse_perm (List.range m)).symm, a.2, b.2, if_pos rfl, Nat.add_zero]
  refine ⟨a.1, b.1, e, fun o => ?_⟩
  rw [e, pow_parity S (k := 1) (by rcases o with ⟨t, ht⟩; omega), pow_one]
/-- **The start is always there:** it is what every second resident of the ring adds up to. What i reads off residents 1, 3, 5, ..., m - 2 together is odd just at the two ends. No grade need be independent, and nothing outside the ring is asked for -/
theorem start_is_there (m : ℕ) (m3 : 3 ≤ m) (o : Odd m) (ring : Ring S val m) (i : ℕ) (hi : i < m) : ((List.range m).filter fun j => decide (j % 2 = 1)).countP (adj S val i) % 2 = ends m i := by
  have nd : ((List.range m).filter fun j => decide (j % 2 = 1)).Nodup := (List.nodup_range m).filter _
  have mem : ∀ j, j ∈ ((List.range m).filter fun j => decide (j % 2 = 1)) ↔ j < m ∧ j % 2 = 1 := fun j => by simp
  obtain ⟨t, ht⟩ := o
  by_cases i0 : i = 0
  · rw [List.countP_congr (q := fun j => decide (j = 1 ∨ j = m - 1)) fun j hj => ?_, count_two _ _ (by omega) _ nd]
    · rw [if_pos ((mem _).2 (by omega)), if_neg (fun z => by have := (mem _).1 z; omega)]; simp [ends, i0]
    · have := (mem j).1 hj; rw [ring i j hi (by omega)]; simp only [decide_eq_true_eq]; omega
  by_cases il : i + 1 = m
  · rw [List.countP_congr (q := fun j => decide (j = i - 1 ∨ j = 0)) fun j hj => ?_, count_two _ _ (by omega) _ nd]
    · rw [if_pos ((mem _).2 (by omega)), if_neg (fun z => by have := (mem _).1 z; omega)]; simp [ends, il]
    · have := (mem j).1 hj; rw [ring i j hi (by omega)]; simp only [decide_eq_true_eq]; omega
  · rw [List.countP_congr (q := fun j => decide (j = i - 1 ∨ j = i + 1)) fun j hj => ?_, count_two _ _ (by omega) _ nd]
    · have q : ends m i = 0 := by simp [ends, i0, il]
      rw [q]; by_cases even : i % 2 = 0
      · rw [if_pos ((mem _).2 (by omega)), if_pos ((mem _).2 (by omega))]
      · rw [if_neg (fun z => by have := (mem _).1 z; omega), if_neg (fun z => by have := (mem _).1 z; omega)]
    · have := (mem j).1 hj; rw [ring i j hi (by omega)]; simp only [decide_eq_true_eq]; omega
/-! ## Twice round -/
theorem hits_append (r : ℕ → ℕ) (k : List ℕ) (hk : Hits S val r k) : ∀ l : List ℕ, Hits S val r l → (∀ i ∈ l, k.countP (adj S val i) % 2 = 0) → Hits S val r (l ++ k)
  | [], _, _ => hk
  | a :: l, h, e => by
    refine ⟨hits_append r k hk l h.1 fun i hi => e i (List.mem_cons_of_mem _ hi), ?_⟩
    have h1 := h.2; have h2 := e a (List.mem_cons_self _ _); show (r a + (l ++ k).countP (adj S val a)) % 2 = 1; rw [List.countP_append]; omega
theorem turned_append (k : List ℕ) : ∀ l : List ℕ, turned S val (l ++ k) = turned S val l + turned S val k + (l.map fun a => past S val a k).sum
  | [] => by simp [turned]
  | a :: l => by
    have p : past S val a (l ++ k) = past S val a l + past S val a k := by unfold past; exact List.countP_append _ _ _
    rw [List.cons_append, turned, turned_append k l, p, turned, List.map_cons, List.sum_cons]; omega
/-- **Twice round in 2 m hits.** Each act is a hit, each resident has acted twice, so every reading is back; the sign beside the same hits set side by side is (-1)^m. So for m odd the bound of `loop_needed` is reached -/
theorem twice_round (m : ℕ) (m3 : 3 ≤ m) (ring : Ring S val m) :
    Hits S val (ends m) ((List.range m).reverse ++ (List.range m).reverse) ∧ (∀ i < m, ((List.range m).reverse ++ (List.range m).reverse).count i = 2) ∧
      thing val ((List.range m).reverse ++ (List.range m).reverse) = S.z ^ m * thing val (((List.range m).reverse ++ (List.range m).reverse).insertionSort (· ≤ ·)) := by
  have a := up S val m m3 ring m le_rfl
  have nd : (List.range m).reverse.Nodup := List.nodup_reverse.2 (List.nodup_range m)
  have mem : ∀ j, j ∈ (List.range m).reverse ↔ j < m := fun j => by simp
  have full : ∀ i < m, (List.range m).reverse.countP (adj S val i) % 2 = 0 := fun i hi => by
    by_cases i0 : i = 0
    · rw [List.countP_congr (q := fun j => decide (j = 1 ∨ j = m - 1)) fun j hj => ?_, count_two _ _ (by omega) _ nd, if_pos ((mem _).2 (by omega)), if_pos ((mem _).2 (by omega))]
      have := (mem j).1 hj; rw [ring i j hi (by omega)]; simp only [decide_eq_true_eq]; omega
    by_cases il : i + 1 = m
    · rw [List.countP_congr (q := fun j => decide (j = i - 1 ∨ j = 0)) fun j hj => ?_, count_two _ _ (by omega) _ nd, if_pos ((mem _).2 (by omega)), if_pos ((mem _).2 (by omega))]
      have := (mem j).1 hj; rw [ring i j hi (by omega)]; simp only [decide_eq_true_eq]; omega
    · rw [List.countP_congr (q := fun j => decide (j = i - 1 ∨ j = i + 1)) fun j hj => ?_, count_two _ _ (by omega) _ nd, if_pos ((mem _).2 (by omega)), if_pos ((mem _).2 (by omega))]
      have := (mem j).1 hj; rw [ring i j hi (by omega)]; simp only [decide_eq_true_eq]; omega
  have below : ∀ n < m, past S val n (List.range m).reverse = past S val n (List.range n).reverse := fun n hn => by
    have e : (List.range m).reverse = (List.range' n (m - n)).reverse ++ (List.range n).reverse := by
      rw [← List.reverse_append]; congr 1
      rw [List.range_eq_range', List.range_eq_range']; have := List.range'_append_1 0 n (m - n); rw [Nat.zero_add, show m - n + n = m by omega] at this; exact this.symm
    unfold past; rw [e, List.countP_append]
    have z : List.countP (fun b => decide (b < n) && S.B (S.m (val n)) (S.m (val b))) (List.range' n (m - n)).reverse = 0 := by
      rw [List.countP_eq_zero]; intro j hj; rw [List.mem_reverse, List.mem_range'_1] at hj; simp; omega
    rw [z, Nat.zero_add]
  have sums : ∀ n ≤ m, ((List.range n).reverse.map fun a => past S val a (List.range m).reverse).sum = turned S val (List.range n).reverse := fun n => by
    induction n with
    | zero => intro _; rfl
    | succ n ih =>
      intro h
      have e : (List.range (n + 1)).reverse = n :: (List.range n).reverse := by rw [List.range_succ, List.reverse_append]; rfl
      rw [e, List.map_cons, List.sum_cons, turned, ih (by omega), below n (by omega)]
  refine ⟨hits_append S val _ _ a.1 _ a.1 fun i hi => full i ((mem i).1 hi), fun i hi => ?_, ?_⟩
  · rw [List.count_append, List.count_eq_one_of_mem nd ((mem i).2 hi)]
  · rw [to_sorted S val ((List.range m).reverse ++ (List.range m).reverse), turned_append, sums m le_rfl, a.2, if_pos rfl]
    congr 1; exact pow_parity S (by omega)
end Main
end OddRing
open OddRing
#print axioms shorten
#print axioms colours
#print axioms core
#print axioms ring_needed
#print axioms length_law
#print axioms two_never
#print axioms loop_needed
#print axioms ring_gives
#print axioms start_is_there
#print axioms twice_round
