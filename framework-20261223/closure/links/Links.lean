import Speed
/-! # Is a link of lengths a link of the start? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027. Ellis session, run 78.
`Speed` is checks/EllisSpeed.lean (run 15): D = the makings, Made, From, acts, by_acts. S = the things that act, m = their meanings, B = the comparison. d s t = how many links of lengths lie between s and t. -/
open Finset Speed
namespace Links
section near
variable {S V : Type*} [DecidableEq S] [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V)
theorem self_act (u v : D S) : D.fire u v ∈ acts (D.fire u v) := by simp [acts]
theorem size_lt : ∀ w a : D S, a ∈ acts w → sizeOf a ≤ sizeOf w := by
  intro w; induction w with
  | item s => intro a h; simp [acts] at h
  | fire u v iu iv =>
    intro a h
    simp only [acts, mem_insert, mem_union] at h
    rcases h with rfl | h | h
    · exact le_refl _
    · have := iu a h; simp only [D.fire.sizeOf_spec]; omega
    · have := iv a h; simp only [D.fire.sizeOf_spec]; omega
/-- a making with at most one act is one thing, or two things and their one act -/
theorem one_act_only (w : D S) (h : (acts w).card ≤ 1) : (∃ s, w = .item s) ∨ ∃ s t, w = .fire (.item s) (.item t) := by
  cases w with
  | item s => exact Or.inl ⟨s, rfl⟩
  | fire u v =>
    right
    have only : ∀ a ∈ acts (D.fire u v), a = .fire u v := fun a ha => card_le_one.1 h a ha _ (self_act u v)
    have hu : ∃ s, u = .item s := by
      cases u with
      | item s => exact ⟨s, rfl⟩
      | fire a b =>
        have := only (.fire a b) (by simp [acts]); have e := congrArg sizeOf this; simp only [D.fire.sizeOf_spec] at e; omega
    have hv : ∃ s, v = .item s := by
      cases v with
      | item s => exact ⟨s, rfl⟩
      | fire a b =>
        have := only (.fire a b) (by simp [acts]); have e := congrArg sizeOf this; simp only [D.fire.sizeOf_spec] at e; omega
    obtain ⟨s, rfl⟩ := hu; obtain ⟨t, rfl⟩ := hv
    exact ⟨s, t, rfl⟩
/-- **1. What nearness for acts means.** One act is near in lengths, with the reach r, just when no two that are other lie more than r links of lengths apart. So it asks that each comparing link is short in lengths. It does not ask that a link of lengths is a comparing link. -/
theorem near_iff_short (d : S → S → ℕ) (r : ℕ) (self : ∀ s, d s s = 0) (symm : ∀ s t, d s t = d t s) :
    (∀ w : D S, Made B m w → (acts w).card ≤ 1 → ∀ s t, From s w → From t w → d s t ≤ r) ↔ ∀ s t, B (m s) (m t) = 1 → d s t ≤ r := by
  constructor
  · intro h s t b
    refine h (.fire (.item s) (.item t)) ⟨trivial, trivial, b⟩ ?_ s t (Or.inl rfl) (Or.inr rfl)
    simp [acts]
  · intro h w hw hc s t hs ht
    rcases one_act_only w hc with ⟨a, rfl⟩ | ⟨a, b, rfl⟩
    · rw [show s = a from hs, show t = a from ht, self]; exact Nat.zero_le _
    · have k := h a b hw.2.2
      rcases hs with hs | hs <;> rcases ht with ht | ht <;> rw [hs, ht]
      · rw [self]; exact Nat.zero_le _
      · exact k
      · rw [symm]; exact k
      · rw [self]; exact Nat.zero_le _
/-- **2. Short links give near acts.** If each comparing link is at most r links of lengths long, then k acts reach less than r (k + 1) links of lengths. -/
theorem short_gives_near (d : S → S → ℕ) (r : ℕ) (pos : 0 < r) (self : ∀ s, d s s = 0) (symm : ∀ s t, d s t = d t s) (tri : ∀ s t u, d s u ≤ d s t + d t u) (short : ∀ s t, B (m s) (m t) = 1 → d s t ≤ r)
    (w : D S) (h : Made B m w) (s t : S) (hs : From s w) (ht : From t w) : d t s < r * ((acts w).card + 1) := by
  have c : Counts B m fun x => d t x / r := by
    intro a b hab
    have k := short a b hab
    have e1 := tri t b a; have e2 := tri t a b; rw [symm b a] at e1
    constructor
    · calc d t a / r ≤ (d t b + r) / r := Nat.div_le_div_right (by omega)
        _ = d t b / r + 1 := Nat.add_div_right _ pos
    · calc d t b / r ≤ (d t a + r) / r := Nat.div_le_div_right (by omega)
        _ = d t a / r + 1 := Nat.add_div_right _ pos
  have k := by_acts _ c w h s t hs ht
  simp only [self, Nat.zero_div, zero_add] at k
  have := Nat.lt_mul_of_div_lt (Nat.lt_succ_of_le k) pos
  rw [Nat.mul_comm]; exact this
/-- **3. One link for one act.** If those that act are other only along links of lengths, then k acts reach at most k links of lengths. -/
theorem link_for_act (d : S → S → ℕ) (self : ∀ s, d s s = 0) (symm : ∀ s t, d s t = d t s) (tri : ∀ s t u, d s u ≤ d s t + d t u) (along : ∀ s t, B (m s) (m t) = 1 → d s t ≤ 1)
    (w : D S) (h : Made B m w) (s t : S) (hs : From s w) (ht : From t w) : d t s ≤ (acts w).card := by
  have c : Counts B m (d t) := by
    intro a b hab; have k := along a b hab; have e1 := tri t b a; have e2 := tri t a b; rw [symm b a] at e1; constructor <;> omega
  have k := by_acts _ c w h s t hs ht
  rw [self] at k; omega
end near
section counter
/-- all next to all: two different things are always other -/
def allNext (n : ℕ) : (Fin (n+1) → ZMod 2) →ₗ[ZMod 2] (Fin (n+1) → ZMod 2) →ₗ[ZMod 2] ZMod 2 :=
  LinearMap.mk₂ (ZMod 2) (fun x y => (∑ i, x i) * (∑ i, y i) + ∑ i, x i * y i)
    (fun x x' y => by simp only [Pi.add_apply, sum_add_distrib, add_mul]; ring)
    (fun c x y => by simp only [Pi.smul_apply, smul_eq_mul, mul_assoc, ← mul_sum, mul_add])
    (fun x y y' => by simp only [Pi.add_apply, sum_add_distrib, mul_add]; ring)
    (fun c x y => by simp only [Pi.smul_apply, smul_eq_mul, mul_left_comm _ c, ← mul_sum, mul_add])
theorem allNext_is (n : ℕ) (i j : Fin (n+1)) : allNext n (Pi.single i 1) (Pi.single j 1) = if i = j then 0 else 1 := by
  have h : ∑ x, (Pi.single i 1 : Fin (n+1) → ZMod 2) x * (Pi.single j 1 : Fin (n+1) → ZMod 2) x = if i = j then 1 else 0 := by
    simp only [Pi.single_apply, ite_mul, one_mul, zero_mul, sum_ite_eq', mem_univ, if_true]
  simp only [allNext, LinearMap.mk₂_apply, sum_pi_single', mem_univ, if_true, h]
  split_ifs <;> decide
/-- **4. The countermodel, at every length.** Put the lengths as a row: 0, 1, .., n. Here each link of lengths IS a comparing link of the start, and `by_acts` holds as it does for every start. Yet one act joins the two ends. So "a link of lengths is a link of the start" does not give nearness. -/
theorem premise_not_enough (n : ℕ) (hn : 0 < n) :
    (∀ i j : Fin (n+1), (j : ℕ) = i + 1 → allNext n (Pi.single i 1) (Pi.single j 1) = 1) ∧
    ∃ w : D (Fin (n+1)), Made (allNext n) (fun i => Pi.single i 1) w ∧ (acts w).card = 1 ∧ From 0 w ∧ From (Fin.last n) w := by
  constructor
  · intro i j h; rw [allNext_is, if_neg]; rintro rfl; omega
  · refine ⟨.fire (.item 0) (.item (Fin.last n)), ⟨trivial, trivial, ?_⟩, by simp [acts], Or.inl rfl, Or.inr rfl⟩
    show allNext n (Pi.single 0 1) (Pi.single (Fin.last n) 1) = 1
    rw [allNext_is, if_neg]; intro h; have := congrArg Fin.val h; simp at this; omega
end counter
section cut
variable {P V : Type*} [Fintype P] [DecidableEq P] [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- what a link and its two new things are to each other: all next to all. new u v = the one that goes to u on the link of u and v. x u = the thing at the place u -/
structure Spare (next : P → P → Prop) [DecidableRel next] (x : P → V) (new : P → P → V) : Prop where
  symm : ∀ u v, next u v → next v u
  none : ∀ u, ¬ next u u
  old : ∀ u v, B (x u) (x v) = if next u v then 1 else 0
  xn : ∀ u v w, next v w → B (x u) (new v w) = if u = v ∨ u = w then 1 else 0
  nx : ∀ u v w, next v w → B (new v w) (x u) = if u = v ∨ u = w then 1 else 0
  nn : ∀ u v w z, next u v → next w z → B (new u v) (new w z) = if u = z ∧ v = w then 1 else 0
variable {B} {next : P → P → Prop} [DecidableRel next] {x : P → V} {new : P → P → V}
/-- each thing turned by its own new thing on each of its links -/
def turned (next : P → P → Prop) [DecidableRel next] (x : P → V) (new : P → P → V) (u : P) : V := x u + ∑ v ∈ univ.filter (next u), new u v
theorem two_z : ∀ a : ZMod 2, a + a = 0 := by decide
/-- **5. A cut in three is one turn for each end of each link, in any net.** After it no two old places are next to each other. Each is next to its own new place, and not to the other one; and the two new places of a link are next to each other. No end is singled out. -/
theorem thirds_by_turns (h : Spare B next x new) :
    (∀ u v, u ≠ v → B (turned next x new u) (turned next x new v) = 0) ∧
    (∀ u v w, next v w → B (turned next x new u) (new v w) = if u = v then 1 else 0) := by
  have own : ∀ u v w, next v w → B (∑ z ∈ univ.filter (next u), new u z) (new v w) = if u = w then 1 else 0 := by
    intro u v w hvw
    rw [map_sum, LinearMap.sum_apply]
    rw [sum_congr rfl fun z hz => h.nn u z v w (mem_filter.1 hz).2 hvw]
    by_cases e : u = w
    · subst e
      rw [if_pos rfl, sum_eq_single v]
      · simp
      · intro z _ hz; rw [if_neg]; rintro ⟨_, k⟩; exact hz k
      · intro k; exact absurd (mem_filter.2 ⟨mem_univ _, h.symm _ _ hvw⟩) k
    · rw [if_neg e]; exact sum_eq_zero fun z _ => by rw [if_neg]; rintro ⟨k, _⟩; exact e k
  have second : ∀ u v w, next v w → B (turned next x new u) (new v w) = if u = v then 1 else 0 := by
    intro u v w hvw
    have vw : v ≠ w := by rintro rfl; exact h.none _ hvw
    rw [turned, map_add, LinearMap.add_apply, h.xn u v w hvw, own u v w hvw]
    by_cases a : u = v
    · subst a; simp [vw]
    · by_cases b : u = w
      · subst b; rw [if_pos (Or.inr rfl), if_pos rfl, if_neg a]; decide
      · simp [a, b]
  refine ⟨fun u v uv => ?_, second⟩
  have e : B (turned next x new u) (turned next x new v) = B (turned next x new u) (x v) + ∑ z ∈ univ.filter (next v), B (turned next x new u) (new v z) := by
    conv_lhs => rw [show turned next x new v = x v + ∑ z ∈ univ.filter (next v), new v z from rfl, map_add, map_sum]
  rw [e, sum_congr rfl fun z hz => second u v z (mem_filter.1 hz).2]
  simp only [if_neg uv, sum_const_zero, add_zero]
  rw [turned, map_add, LinearMap.add_apply, h.old, map_sum, LinearMap.sum_apply, sum_congr rfl fun z hz => h.nx v u z (mem_filter.1 hz).2]
  by_cases k : next u v
  · rw [if_pos k, sum_eq_single v]
    · simp only [or_true, if_true]; decide
    · intro z _ hz; rw [if_neg]; rintro (a | a); exacts [uv a.symm, hz a.symm]
    · intro c; exact absurd (mem_filter.2 ⟨mem_univ _, k⟩) c
  · rw [if_neg k, zero_add]
    refine sum_eq_zero fun z hz => ?_
    rw [if_neg]; rintro (a | a)
    · exact uv a.symm
    · subst a; exact k (mem_filter.1 hz).2
end cut
section half
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- **6. With one new thing it does not go so.** Let a be next to both ends of a link. If both ends are turned by it, the link stays. If one end is, the link is cut, but then one end is singled out. -/
theorem halves_single_one_out (s t a : V) (alt : B a a = 0) (st : B s t = 1) (sa : B s a = 1) (at_ : B a t = 1) : B (s + a) (t + a) = 1 ∧ B (s + a) t = 0 ∧ B s (t + a) = 0 := by
  simp only [map_add, LinearMap.add_apply, st, sa, at_, alt]; decide
end half
section kept
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- **7. What stood there first is next to what stands there now, after any number of cuts.** s n = what stands at the end place after n cuts, a n = the new thing by which it is turned then. own: what stands there now is next to its newest own new thing and to none of the older ones. -/
theorem old_self (alt : ∀ x, B x x = 0) (s a : ℕ → V) (turn : ∀ k, s (k+1) = s k + a k) (own : ∀ n k, k < n → B (s n) (a k) = if k + 1 = n then 1 else 0) (n : ℕ) (hn : 0 < n) : B (s n) (s 0) = 1 := by
  have sum : ∀ n, s n = s 0 + ∑ k ∈ range n, a k := by
    intro n; induction n with
    | zero => simp
    | succ n ih => rw [turn, ih, sum_range_succ, add_assoc]
  have h0 := alt (s n)
  nth_rewrite 2 [sum n] at h0
  rw [map_add, map_sum, sum_congr rfl fun k hk => own n k (mem_range.1 hk), sum_eq_single (n-1)] at h0
  · rw [if_pos (by omega)] at h0
    generalize B (s n) (s 0) = z at h0 ⊢; revert z; decide
  · intro k _ hk; rw [if_neg (by omega)]
  · intro k; exact absurd (mem_range.2 (by omega)) k
/-- **8. Five links, whatever the number of cuts.** From the newest place by the one end to the newest place by the other: by what stands at the end, what stood there first, what stood first at the other end, and what stands there now. The newest net has 3 ^ (n + 1) links between the same two. -/
theorem five_links (alt : ∀ x, B x x = 0) (symm : ∀ x y, B x y = B y x) (s a t b : ℕ → V) (ts : ∀ k, s (k+1) = s k + a k) (tt : ∀ k, t (k+1) = t k + b k)
    (os : ∀ n k, k < n → B (s n) (a k) = if k + 1 = n then 1 else 0) (ot : ∀ n k, k < n → B (t n) (b k) = if k + 1 = n then 1 else 0) (first : B (s 0) (t 0) = 1)
    (n : ℕ) (hn : 0 < n) (sa : B (s n) (a n) = 1) (tb : B (t n) (b n) = 1) : B (a n) (s n) = 1 ∧ B (s n) (s 0) = 1 ∧ B (s 0) (t 0) = 1 ∧ B (t 0) (t n) = 1 ∧ B (t n) (b n) = 1 :=
  ⟨by rw [symm]; exact sa, old_self B alt s a ts os n hn, first, by rw [symm]; exact old_self B alt t b tt ot n hn, tb⟩
end kept
end Links
#print axioms Links.near_iff_short
#print axioms Links.short_gives_near
#print axioms Links.link_for_act
#print axioms Links.premise_not_enough
#print axioms Links.thirds_by_turns
#print axioms Links.halves_single_one_out
#print axioms Links.old_self
#print axioms Links.five_links
