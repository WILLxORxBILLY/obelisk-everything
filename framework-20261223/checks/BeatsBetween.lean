import Mathlib.Data.Nat.Log
import Mathlib.Tactic
/-! # How many beats lie between two places. Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 178)
The start is any net: places, and items that join two of them. `dist` counts links. A thing made of u and v has the places of both; u and v can be other only if they share a place. All that is ready goes at
each beat, so a thing comes at its depth. A way goes from a thing to one of its makers, or to something made of it, as often as one likes; it costs the beats between the two.
1. `wide`: no two places of a thing are more than 2^depth links apart.
2. `no_short_way`: a way between two start items that goes up s beats goes down s beats, and no two places of the two items are more than 2^s links apart. So no way, however it winds, is shorter than up and down
   once to the first thing that has both.
3. `there_is_a_way`: on a row, places d links apart, d at most 2^s: there is such a way with at most s beats up.
4. `nearly_a_tree`: of three places the greatest number of beats is at most one more than the greater of the other two. 5. `one_more_beat`: twice as far is one beat more. -/
namespace BeatsBetween
inductive T (P : Type*) | item (a b : P) | made (u v : T P)
open T
variable {P : Type*}
def places : T P → Set P | item a b => {a, b} | made u v => places u ∪ places v
def depth : T P → ℕ | item _ _ => 0 | made u v => max (depth u) (depth v) + 1
variable (dist : P → P → ℕ)
/-- an item joins places one link apart; the two makers share a place -/
def Ok : T P → Prop | item a b => dist a b ≤ 1 | made u v => Ok u ∧ Ok v ∧ ∃ p, p ∈ places u ∧ p ∈ places v
variable {dist} (self : ∀ p, dist p p = 0) (symm : ∀ p q, dist p q = dist q p) (tri : ∀ p q r, dist p r ≤ dist p q + dist q r)
include self symm tri
/-- **1.** -/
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
/-- `Way u w s e`: from u to w, s beats up and e beats down in all -/
inductive Way (dist : P → P → ℕ) (u : T P) : T P → ℕ → ℕ → Prop
  | here : Way dist u u 0 0
  | upL {w v s e} : Way dist u w s e → Ok dist (made w v) → Way dist u (made w v) (s + (depth (made w v) - depth w)) e
  | upR {w v s e} : Way dist u w s e → Ok dist (made v w) → Way dist u (made v w) (s + (depth (made v w) - depth w)) e
  | downL {w v s e} : Way dist u (made w v) s e → Way dist u w s (e + (depth (made w v) - depth w))
  | downR {w v s e} : Way dist u (made v w) s e → Way dist u w s (e + (depth (made v w) - depth w))
theorem gL (w v : T P) : depth w + 1 ≤ depth (made w v) := Nat.succ_le_succ (le_max_left _ _)
theorem gR (w v : T P) : depth w + 1 ≤ depth (made v w) := Nat.succ_le_succ (le_max_right _ _)
include self symm tri
theorem along {a b : P} (h0 : Ok dist (item a b)) {w : T P} {s e : ℕ} (h : Way dist (item a b) w s e) :
    Ok dist w ∧ s = depth w + e ∧ (e = 0 → a ∈ places w) ∧ ∀ q ∈ places w, dist a q ≤ 2 ^ s := by
  -- one step up, to a thing z that has all places of w
  have up : ∀ {w z : T P} {s e : ℕ}, (Ok dist w ∧ s = depth w + e ∧ (e = 0 → a ∈ places w) ∧ ∀ q ∈ places w, dist a q ≤ 2 ^ s) → Ok dist z → places w ⊆ places z → (∃ r, r ∈ places w) → depth w + 1 ≤ depth z →
      (Ok dist z ∧ s + (depth z - depth w) = depth z + e ∧ (e = 0 → a ∈ places z) ∧ ∀ q ∈ places z, dist a q ≤ 2 ^ (s + (depth z - depth w))) := by
    rintro w z s e ⟨_, hs, ha, hq⟩ hz sub ⟨r, hr⟩ dp
    refine ⟨hz, by omega, fun he => sub (ha he), fun q hqz => ?_⟩
    rcases Nat.eq_zero_or_pos e with he | he
    · have := wide self symm tri hz (sub (ha he)) hqz
      rwa [show s + (depth z - depth w) = depth z by omega]
    · have x := hq r hr; have y := wide self symm tri hz (sub hr) hqz; have t := tri a r q
      have p1 : 2 ^ s ≤ 2 ^ (s + (depth z - depth w) - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
      have p2 : 2 ^ depth z ≤ 2 ^ (s + (depth z - depth w) - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
      have p3 : 2 ^ (s + (depth z - depth w)) = 2 ^ (s + (depth z - depth w) - 1) + 2 ^ (s + (depth z - depth w) - 1) := by
        conv_lhs => rw [show s + (depth z - depth w) = (s + (depth z - depth w) - 1) + 1 by omega]
        ring
      omega
  have some : ∀ w : T P, ∃ r, r ∈ places w := fun w => by
    induction w with
    | item a b => exact ⟨a, Or.inl rfl⟩
    | made u v hu _ => obtain ⟨r, hr⟩ := hu; exact ⟨r, Or.inl hr⟩
  induction h with
  | here => exact ⟨h0, rfl, fun _ => Or.inl rfl, fun q hq => by have := wide self symm tri h0 (Or.inl rfl : a ∈ places (item a b)) hq; exact this⟩
  | upL _ ok ih => exact up ih ok (fun _ => Or.inl) (some _) (gL _ _)
  | upR _ ok ih => exact up ih ok (fun _ => Or.inr) (some _) (gR _ _)
  | @downL w v s e _ ih => obtain ⟨o, hs, _, hq⟩ := ih; have := gL w v; exact ⟨o.1, by omega, fun he => by omega, fun q h => hq q (Or.inl h)⟩
  | @downR w v s e _ ih => obtain ⟨o, hs, _, hq⟩ := ih; have := gR w v; exact ⟨o.2.1, by omega, fun he => by omega, fun q h => hq q (Or.inr h)⟩
/-- **2. No way is shorter.** -/
theorem no_short_way {a b c d : P} (h0 : Ok dist (item a b)) {s e : ℕ} (h : Way dist (item a b) (item c d) s e) : s = e ∧ dist a c ≤ 2 ^ s ∧ dist a d ≤ 2 ^ s := by
  obtain ⟨_, hs, _, hq⟩ := along self symm tri h0 h
  exact ⟨by simpa [depth] using hs, hq c (Or.inl rfl), hq d (Or.inr rfl)⟩
omit self symm tri
/-! ## On a row there is a way -/
def rd (p q : ℤ) : ℕ := (p - q).natAbs
/-- things of the row: an item joins x and x + 1; two makers share just one end -/
inductive Row : T ℤ → ℤ → ℤ → Prop
  | item (x : ℤ) : Row (item x (x + 1)) x (x + 1)
  | made {u v p r q} : Row u p r → Row v r q → p ≠ q → Row (made u v) p q
theorem Row.has {u p q} (h : Row u p q) : p ∈ places u ∧ q ∈ places u := by
  induction h with
  | item x => exact ⟨Or.inl rfl, Or.inr rfl⟩
  | made _ _ _ i j => exact ⟨Or.inl i.1, Or.inr j.2⟩
theorem Row.ok {u p q} (h : Row u p q) : Ok rd u := by
  induction h with
  | item x => show (x - (x + 1)).natAbs ≤ 1; omega
  | made a b _ i j => exact ⟨i, j, _, a.has.2, b.has.1⟩
theorem Way.trans {dist : P → P → ℕ} {u v w : T P} {s e s' e' : ℕ} (h : Way dist u v s e) (k : Way dist v w s' e') : Way dist u w (s + s') (e + e') := by
  induction k with
  | here => exact h
  | upL _ o i => rw [← add_assoc]; exact i.upL o
  | upR _ o i => rw [← add_assoc]; exact i.upR o
  | downL _ i => rw [← add_assoc]; exact i.downL
  | downR _ i => rw [← add_assoc]; exact i.downR
/-- the thing from x to x + d, by halves; its first and its last item are d − 1 links apart -/
theorem halves : ∀ (s d : ℕ) (x : ℤ), 1 ≤ d → d ≤ 2 ^ s → ∃ u, Row u x (x + d) ∧ depth u ≤ s ∧ Way rd (item x (x + 1)) u (depth u) 0 ∧ Way rd u (item (x + d - 1) (x + d)) 0 (depth u)
  | 0, d, x, h1, h2 => by
    obtain rfl : d = 1 := by simp at h2; omega
    refine ⟨item x (x + 1), by exact_mod_cast Row.item x, le_rfl, Way.here, ?_⟩
    have : (item (x + (1 : ℕ) - 1) (x + (1 : ℕ)) : T ℤ) = item x (x + 1) := by push_cast; ring_nf
    rw [this]; exact Way.here
  | s + 1, d, x, h1, h2 => by
    rcases Nat.lt_or_ge d 2 with c | c
    · obtain ⟨u, a, b, e, f⟩ := halves s d x h1 (by have : 1 ≤ 2 ^ s := Nat.one_le_two_pow; omega)
      exact ⟨u, a, by omega, e, f⟩
    · have q : 2 ^ (s + 1) = 2 * 2 ^ s := by ring
      obtain ⟨u, a, b, e, _⟩ := halves s (d - d / 2) x (by omega) (by omega)
      obtain ⟨v, a', b', _, f'⟩ := halves s (d / 2) (x + (d - d / 2 : ℕ)) (by omega) (by omega)
      have ends : x + (d - d / 2 : ℕ) + (d / 2 : ℕ) = x + d := by push_cast [Nat.cast_sub (Nat.div_le_self d 2)]; ring
      rw [ends] at a' f'
      have r : Row (made u v) x (x + d) := a.made a' (by omega)
      refine ⟨made u v, r, Nat.succ_le_succ (max_le b b'), ?_, ?_⟩
      · have := e.upL r.ok (v := v); have g := gL u v; rwa [show depth u + (depth (made u v) - depth u) = depth (made u v) by omega] at this
      · have := (Way.here (dist := rd) (u := made u v)).downR.trans f'; have g := gR v u; rwa [show 0 + (depth (made u v) - depth v) + depth v = depth (made u v) by omega] at this
/-- **3.** Up and down once, at most s beats each, when the two items together span d links and d is at most 2^s. -/
theorem there_is_a_way (s d : ℕ) (x : ℤ) (h1 : 1 ≤ d) (h2 : d ≤ 2 ^ s) : ∃ t ≤ s, Way rd (item x (x + 1)) (item (x + d - 1) (x + d)) t t := by
  obtain ⟨u, _, b, e, f⟩ := halves s d x h1 h2
  exact ⟨depth u, b, by simpa using e.trans f⟩
/-! ## The shape. `Nat.clog 2 d` is the least s with d ≤ 2^s: the first beat at which something can have two places d links apart -/
/-- **4. Nearly a tree.** -/
theorem nearly_a_tree {a b c : ℕ} (h : c ≤ a + b) : Nat.clog 2 c ≤ max (Nat.clog 2 a) (Nat.clog 2 b) + 1 := by
  have p := (Nat.le_pow_clog (by norm_num : 1 < 2) a).trans (Nat.pow_le_pow_right (by norm_num : 0 < 2) (le_max_left (Nat.clog 2 a) (Nat.clog 2 b)))
  have q := (Nat.le_pow_clog (by norm_num : 1 < 2) b).trans (Nat.pow_le_pow_right (by norm_num : 0 < 2) (le_max_right (Nat.clog 2 a) (Nat.clog 2 b)))
  have r : c ≤ 2 ^ (max (Nat.clog 2 a) (Nat.clog 2 b) + 1) := by rw [pow_succ]; omega
  calc Nat.clog 2 c ≤ Nat.clog 2 (2 ^ (max (Nat.clog 2 a) (Nat.clog 2 b) + 1)) := Nat.clog_mono_right 2 r
    _ = _ := Nat.clog_pow 2 _ (by norm_num)
/-- **5. Twice as far is one beat more.** -/
theorem one_more_beat {d : ℕ} (h : 1 ≤ d) : Nat.clog 2 (2 * d) = Nat.clog 2 d + 1 := by
  rw [Nat.clog_of_two_le (by norm_num) (by omega)]; congr 2; omega
end BeatsBetween
#print axioms BeatsBetween.wide
#print axioms BeatsBetween.no_short_way
#print axioms BeatsBetween.there_is_a_way
#print axioms BeatsBetween.nearly_a_tree
#print axioms BeatsBetween.one_more_beat
