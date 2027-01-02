/-
Audit44.lean -- audit of COUNT.md, Count.lean and Flight.lean (round 44). Lean 4.15.0, core only. No `sorry`. Imports Flight and Count.
Things of any start, with copies, on any net. All that is asked of the net: nothing is other to itself, "other" goes both ways, and [u, v] and [v, u] mean the same.
`forms a`: all that a turns into if any of its makings are turned round.
1. `how_many_forms`   a thing with k makings has 2^k forms, `each_once`: all of them different.
   `in_groups`        so things that all have k makings or more, taken in whole groups, are a multiple of 2^k.
   `any_way_of_counting`  two finite heaps of things, whole groups only, each with all things of fewer than k makings: how many there are, of any kinds, ends in the same k digits. This is COUNT.md's "on paper".
   `any_start`        so for any start and any net: after t levels the last t + 1 digits stay. For the things themselves.
   `rule`             and `Count.val` does count the things of any start, copies too, on any net (COUNT.md, last limit).
2. `one_at_a_time`    if groups need not be whole it fails: a count that goes up by one ends in every row of digits again and again.
3. `three_and_three`  three x and three y: at level t the number of all things is a multiple of 2^(t+1). So all digits of "all of it" are 0, as if there was nothing.
   `three_and_three_things`  the same for the things themselves.
   `total_does_not_tell`  x, x, y and x, y, y have the same total at every level.
4. `base_three`       one x and one y: the remainder by three goes 1, 1, 2, 0 without end.
   `other_bases`      but if every kind has a multiple of n in the start, the digits settle in base n too.
5. `honest`           Flight: every run in which each act is done once has a `Run` in which p is just the pairs made in one order only. `too_wide`: but `Run` also has others.
-/
import Flight
import Count
namespace Audit44
/-! ## 1. Any start, any net -/
inductive Th (S : Type) | st (s : S) | two (u v : Th S)
open Th
structure Net (S K : Type) where
  k : S → K
  plus : K → K → K
  other : K → K → Bool
  swap : ∀ a b, plus a b = plus b a
  back : ∀ a b, other a b = other b a
  self : ∀ a, other a a = false
variable {S K : Type}
def kind (N : Net S K) : Th S → K | st s => N.k s | two u v => N.plus (kind N u) (kind N v)
def Right (N : Net S K) : Th S → Prop | st _ => True | two u v => Right N u ∧ Right N v ∧ N.other (kind N u) (kind N v) = true
def makings : Th S → Nat | st _ => 0 | two u v => makings u + makings v + 1
def depth : Th S → Nat | st _ => 0 | two u v => max (depth u) (depth v) + 1
def cross : List (Th S) → List (Th S) → List (Th S) | [], _ => [] | a :: k, l => l.map (two a) ++ cross k l
def forms : Th S → List (Th S) | st s => [st s] | two u v => cross (forms u) (forms v) ++ cross (forms v) (forms u)
theorem mem_cross {w : Th S} {k l : List (Th S)} : w ∈ cross k l ↔ ∃ a b, a ∈ k ∧ b ∈ l ∧ w = two a b := by
  induction k with
  | nil => exact ⟨(fun h => nomatch h), fun ⟨_, _, h, _⟩ => nomatch h⟩
  | cons u k ih =>
    unfold cross; rw [List.mem_append, List.mem_map, ih]
    constructor
    · rintro (⟨b, m, e⟩ | ⟨a, b, m, n, e⟩)
      · exact ⟨u, b, List.mem_cons_self _ _, m, e.symm⟩
      · exact ⟨a, b, List.mem_cons_of_mem _ m, n, e⟩
    · rintro ⟨a, b, m, n, e⟩
      rcases List.mem_cons.1 m with h | h
      · exact .inl ⟨b, n, by rw [e, h]⟩
      · exact .inr ⟨a, b, h, n, e⟩
theorem length_cross (k l : List (Th S)) : (cross k l).length = k.length * l.length := by
  induction k with
  | nil => simp [cross]
  | cons u k ih => simp only [cross, List.length_append, List.length_map, List.length_cons, ih, Nat.add_mul]; omega
theorem mem_two {w u v : Th S} : w ∈ forms (two u v) ↔ ∃ a b, w = two a b ∧ ((a ∈ forms u ∧ b ∈ forms v) ∨ (a ∈ forms v ∧ b ∈ forms u)) := by
  show w ∈ cross _ _ ++ cross _ _ ↔ _; rw [List.mem_append, mem_cross, mem_cross]
  constructor
  · rintro (⟨a, b, m, n, e⟩ | ⟨a, b, m, n, e⟩)
    · exact ⟨a, b, e, .inl ⟨m, n⟩⟩
    · exact ⟨a, b, e, .inr ⟨m, n⟩⟩
  · rintro ⟨a, b, e, (⟨m, n⟩ | ⟨m, n⟩)⟩
    · exact .inl ⟨a, b, m, n, e⟩
    · exact .inr ⟨a, b, m, n, e⟩
/-- **2^k forms.** -/
theorem how_many_forms (a : Th S) : (forms a).length = 2 ^ makings a := by
  induction a with
  | st s => rfl
  | two u v iu iv =>
    show (cross _ _ ++ cross _ _).length = 2 ^ (makings u + makings v + 1)
    rw [List.length_append, length_cross, length_cross, iu, iv, Nat.pow_succ, Nat.pow_add, Nat.mul_comm (2 ^ makings v)]; omega
theorem refl (a : Th S) : a ∈ forms a := by
  induction a with
  | st s => exact List.mem_cons_self _ _
  | two u v iu iv => exact mem_two.2 ⟨u, v, rfl, .inl ⟨iu, iv⟩⟩
theorem symm {a : Th S} : ∀ {b}, b ∈ forms a → a ∈ forms b := by
  induction a with
  | st s => intro b h; rw [List.mem_singleton.1 h]; exact List.mem_cons_self _ _
  | two u v iu iv =>
    intro b h0; obtain ⟨p, q, e, h⟩ := mem_two.1 h0; clear h0; subst e
    rcases h with ⟨m, n⟩ | ⟨m, n⟩
    · exact mem_two.2 ⟨u, v, rfl, .inl ⟨iu m, iv n⟩⟩
    · exact mem_two.2 ⟨u, v, rfl, .inr ⟨iu n, iv m⟩⟩
theorem trans {a : Th S} : ∀ {b c}, b ∈ forms a → c ∈ forms b → c ∈ forms a := by
  induction a with
  | st s => intro b c h k; rw [List.mem_singleton.1 h] at k; exact k
  | two u v iu iv =>
    intro b c h0 k0; obtain ⟨p, q, e, h⟩ := mem_two.1 h0; clear h0; subst e
    obtain ⟨r, z, e, k⟩ := mem_two.1 k0; clear k0; subst e
    refine mem_two.2 ⟨r, z, rfl, ?_⟩
    rcases h with ⟨m, n⟩ | ⟨m, n⟩ <;> rcases k with ⟨m', n'⟩ | ⟨m', n'⟩
    · exact .inl ⟨iu m m', iv n n'⟩
    · exact .inr ⟨iv n m', iu m n'⟩
    · exact .inr ⟨iv m m', iu n n'⟩
    · exact .inl ⟨iu n m', iv m n'⟩
theorem keeps (N : Net S K) {a : Th S} : ∀ {b}, b ∈ forms a → kind N b = kind N a ∧ makings b = makings a ∧ depth b = depth a ∧ (Right N a → Right N b) := by
  induction a with
  | st s => intro b h; rw [List.mem_singleton.1 h]; exact ⟨rfl, rfl, rfl, id⟩
  | two u v iu iv =>
    intro b h0; obtain ⟨p, q, e, h⟩ := mem_two.1 h0; clear h0; subst e
    rcases h with ⟨m, n⟩ | ⟨m, n⟩
    · obtain ⟨a1, a2, a3, a4⟩ := iu m; obtain ⟨b1, b2, b3, b4⟩ := iv n
      exact ⟨by show N.plus _ _ = N.plus _ _; rw [a1, b1], by show _ + _ + 1 = _ + _ + 1; rw [a2, b2], by show max _ _ + 1 = max _ _ + 1; rw [a3, b3], fun r => ⟨a4 r.1, b4 r.2.1, by rw [a1, b1]; exact r.2.2⟩⟩
    · obtain ⟨a1, a2, a3, a4⟩ := iv m; obtain ⟨b1, b2, b3, b4⟩ := iu n
      exact ⟨by show N.plus _ _ = N.plus _ _; rw [a1, b1, N.swap], by show _ + _ + 1 = _ + _ + 1; rw [a2, b2, Nat.add_comm (makings v)], by show max _ _ + 1 = max _ _ + 1; rw [a3, b3, Nat.max_comm], fun r => ⟨a4 r.2.1, b4 r.1, by rw [a1, b1, N.back]; exact r.2.2⟩⟩
abbrev Once (l : List (Th S)) : Prop := l.Pairwise (· ≠ ·)
theorem once_cross {k l : List (Th S)} (hk : Once k) (hl : Once l) : Once (cross k l) := by
  induction k with
  | nil => exact .nil
  | cons u k ih =>
    obtain ⟨a, b⟩ := List.pairwise_cons.1 hk
    refine List.pairwise_append.2 ⟨List.pairwise_map.2 (hl.imp fun ne e => ne (by injection e)), ih b, fun p mp q mq e => ?_⟩
    obtain ⟨_, _, r⟩ := List.mem_map.1 mp; obtain ⟨w, _, mw, _, s⟩ := mem_cross.1 mq
    rw [← r, s] at e; injection e with e _; exact a w mw e
/-- **All different.** Only two others make a thing, so the two never turn into one another. -/
theorem each_once (N : Net S K) {a : Th S} (r : Right N a) : Once (forms a) := by
  induction a with
  | st s => exact List.pairwise_singleton _ _
  | two u v iu iv =>
    refine List.pairwise_append.2 ⟨once_cross (iu r.1) (iv r.2.1), once_cross (iv r.2.1) (iu r.1), fun p mp q mq e => ?_⟩
    obtain ⟨c, _, mc, _, h1⟩ := mem_cross.1 mp; obtain ⟨d, _, md, _, h2⟩ := mem_cross.1 mq
    rw [h1, h2] at e; injection e with e _; subst e
    have := (keeps N mc).1.symm.trans (keeps N md).1
    have o := r.2.2; rw [this, N.self] at o; cases o
theorem not_more {A : Type} {l : List A} : ∀ {l' : List A}, l.Pairwise (· ≠ ·) → (∀ a, a ∈ l → a ∈ l') → l.length ≤ l'.length := by
  induction l with
  | nil => intro _ _ _; exact Nat.zero_le _
  | cons a l ih =>
    intro l' h sub; obtain ⟨n, h⟩ := List.pairwise_cons.1 h
    obtain ⟨s, t, e⟩ := List.append_of_mem (sub a (List.mem_cons_self _ _)); subst e
    have := ih (l' := s ++ t) h fun b m => by
      have := sub b (List.mem_cons_of_mem _ m)
      rcases List.mem_append.1 this with g | g
      · exact List.mem_append_left _ g
      · rcases List.mem_cons.1 g with g | g
        · exact absurd g.symm (n b m)
        · exact List.mem_append_right _ g
    simp only [List.length_append, List.length_cons] at *; omega
theorem same_length {A : Type} {l l' : List A} (h : l.Pairwise (· ≠ ·)) (h' : l'.Pairwise (· ≠ ·)) (e : ∀ a, a ∈ l ↔ a ∈ l') : l.length = l'.length :=
  Nat.le_antisymm (not_more h fun a => (e a).1) (not_more h' fun a => (e a).2)
theorem parts {A : Type} (p : A → Bool) (l : List A) : (l.filter p).length + (l.filter fun a => !p a).length = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => cases h : p a <;> simp [List.filter_cons, h] <;> omega
/-- whole groups only -/
def Whole (F : List (Th S)) : Prop := ∀ a, a ∈ F → ∀ b, b ∈ forms a → b ∈ F
open Classical in
theorem groups_of (N : Net S K) (k : Nat) : ∀ n (F : List (Th S)), F.length ≤ n → Once F → (∀ a, a ∈ F → Right N a ∧ k ≤ makings a) → Whole F → 2 ^ k ∣ F.length := by
  intro n; induction n with
  | zero => intro F h _ _ _; rw [Nat.le_zero.1 h]; exact Nat.dvd_zero _
  | succ n ih =>
    intro F h o r w
    cases F with
    | nil => exact Nat.dvd_zero _
    | cons a F' =>
      have ma : a ∈ a :: F' := List.mem_cons_self _ _
      generalize a :: F' = F at *
      let p : Th S → Bool := fun b => decide (b ∈ forms a)
      have g : (F.filter p).length = (forms a).length := same_length (o.sublist (List.filter_sublist _)) (each_once N (r a ma).1) fun b => by
        rw [List.mem_filter]; exact ⟨fun h => of_decide_eq_true h.2, fun h => ⟨w a ma b h, decide_eq_true h⟩⟩
      have e := parts p F; rw [g, how_many_forms] at e
      have pos : 0 < 2 ^ makings a := Nat.pos_pow_of_pos _ (by decide)
      have i := ih (F.filter fun b => !p b) (by omega) (o.sublist (List.filter_sublist _)) (fun b m => r b (List.mem_filter.1 m).1) fun b m c mc => by
        obtain ⟨m, q⟩ := List.mem_filter.1 m
        refine List.mem_filter.2 ⟨w b m c mc, ?_⟩
        have q : ¬ b ∈ forms a := by simpa [p] using q
        have : ¬ c ∈ forms a := fun h => q (trans h (symm mc))
        simpa [p] using this
      rw [← e]; exact Nat.dvd_add (Nat.pow_dvd_pow 2 (r a ma).2) i
/-- **Whole groups with k makings or more are a multiple of 2^k.** -/
theorem in_groups (N : Net S K) (k : Nat) (F : List (Th S)) (o : Once F) (r : ∀ a, a ∈ F → Right N a ∧ k ≤ makings a) (w : Whole F) : 2 ^ k ∣ F.length := groups_of N k _ F (Nat.le_refl _) o r w
/-- how many of l have a kind that p picks (one kind, some, or all) -/
def many (N : Net S K) (p : K → Bool) (l : List (Th S)) : Nat := (l.filter fun a => p (kind N a)).length
theorem ends_as (N : Net S K) (p : K → Bool) (k : Nat) (F : List (Th S)) (o : Once F) (r : ∀ a, a ∈ F → Right N a) (w : Whole F) : many N p F % 2 ^ k = ((F.filter fun a => p (kind N a)).filter fun a => decide (makings a < k)).length % 2 ^ k := by
  have o1 : Once (F.filter fun a => p (kind N a)) := o.sublist (List.filter_sublist _)
  have d := in_groups N k ((F.filter fun a => p (kind N a)).filter fun a => !decide (makings a < k)) (o1.sublist (List.filter_sublist _))
    (fun a m => by obtain ⟨m, q⟩ := List.mem_filter.1 m; exact ⟨r a (List.mem_filter.1 m).1, by simpa using q⟩)
    (fun a m b mb => by
      obtain ⟨m, q⟩ := List.mem_filter.1 m; obtain ⟨m, q'⟩ := List.mem_filter.1 m
      obtain ⟨e1, e2, _, _⟩ := keeps N mb
      exact List.mem_filter.2 ⟨List.mem_filter.2 ⟨w a m b mb, by simpa only [e1] using q'⟩, by simpa only [e2] using q⟩)
  have e := parts (fun a => decide (makings a < k)) (F.filter fun a => p (kind N a))
  obtain ⟨j, d⟩ := d
  show (F.filter _).length % _ = _
  rw [← e, d, Nat.add_mul_mod_self_left]
/-- **It does not hang on how one counts, as long as groups are whole.** -/
theorem any_way_of_counting (N : Net S K) (p : K → Bool) (k : Nat) (F G : List (Th S)) (oF : Once F) (oG : Once G) (rF : ∀ a, a ∈ F → Right N a) (rG : ∀ a, a ∈ G → Right N a) (wF : Whole F) (wG : Whole G)
    (allF : ∀ a, Right N a → makings a < k → a ∈ F) (allG : ∀ a, Right N a → makings a < k → a ∈ G) : many N p F % 2 ^ k = many N p G % 2 ^ k := by
  rw [ends_as N p k F oF rF wF, ends_as N p k G oG rG wG]
  refine congrArg (· % 2 ^ k) (same_length ((oF.sublist (List.filter_sublist _)).sublist (List.filter_sublist _)) ((oG.sublist (List.filter_sublist _)).sublist (List.filter_sublist _)) fun a => ?_)
  rw [List.mem_filter, List.mem_filter, List.mem_filter, List.mem_filter]
  exact ⟨fun ⟨⟨m, q⟩, s⟩ => ⟨⟨allG a (rF a m) (of_decide_eq_true s), q⟩, s⟩, fun ⟨⟨m, q⟩, s⟩ => ⟨⟨allF a (rG a m) (of_decide_eq_true s), q⟩, s⟩⟩
def ok (N : Net S K) : Th S → Bool | st _ => false | two u v => N.other (kind N u) (kind N v)
/-- all: the start items, each once -/
def level (N : Net S K) (all : List S) : Nat → List (Th S) | 0 => all.map st | t + 1 => all.map st ++ (cross (level N all t) (level N all t)).filter (ok N)
theorem level_is (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (t : Nat) : ∀ a, a ∈ level N all t ↔ Right N a ∧ depth a ≤ t := by
  have start : ∀ s, st s ∈ all.map st := fun s => List.mem_map.2 ⟨s, every s, rfl⟩
  have no : ∀ u v : Th S, ¬ two u v ∈ all.map st := fun u v h => by obtain ⟨_, _, e⟩ := List.mem_map.1 h; cases e
  induction t with
  | zero =>
    intro a; cases a with
    | st s => exact ⟨fun _ => ⟨trivial, Nat.le_refl _⟩, fun _ => start s⟩
    | two u v => exact ⟨fun h => absurd h (no u v), fun h => absurd h.2 (by simp [depth])⟩
  | succ t ih =>
    intro a; cases a with
    | st s => exact ⟨fun _ => ⟨trivial, Nat.zero_le _⟩, fun _ => List.mem_append_left _ (start s)⟩
    | two u v =>
      show _ ∈ _ ++ _ ↔ _
      rw [List.mem_append, List.mem_filter, mem_cross]
      constructor
      · rintro (h | ⟨⟨p, q, mp, mq, h⟩, o⟩)
        · exact absurd h (no u v)
        · injection h with h1 h2; subst h1; subst h2
          have a := (ih _).1 mp; have b := (ih _).1 mq
          exact ⟨⟨a.1, b.1, o⟩, Nat.succ_le_succ (Nat.max_le.2 ⟨a.2, b.2⟩)⟩
      · rintro ⟨⟨a, b, o⟩, d⟩
        have d := Nat.max_le.1 (Nat.le_of_succ_le_succ d)
        exact .inr ⟨⟨u, v, (ih _).2 ⟨a, d.1⟩, (ih _).2 ⟨b, d.2⟩, rfl⟩, o⟩
theorem level_once (N : Net S K) (all : List S) (o : all.Pairwise (· ≠ ·)) (t : Nat) : Once (level N all t) := by
  have s : Once (all.map (st (S := S))) := List.pairwise_map.2 (o.imp fun ne e => ne (by injection e))
  induction t with
  | zero => exact s
  | succ t ih =>
    refine List.pairwise_append.2 ⟨s, (once_cross ih ih).sublist (List.filter_sublist _), fun p mp q mq e => ?_⟩
    obtain ⟨_, _, r⟩ := List.mem_map.1 mp; obtain ⟨_, _, _, _, s⟩ := mem_cross.1 (List.mem_filter.1 mq).1
    rw [← r, s] at e; cases e
theorem not_deeper (a : Th S) : depth a ≤ makings a := by
  induction a with
  | st s => exact Nat.le_refl _
  | two u v iu iv => show max _ _ + 1 ≤ _ + _ + 1; exact Nat.succ_le_succ (Nat.max_le.2 ⟨by omega, by omega⟩)
/-- **Any start, copies too, and any net: after t levels the last t + 1 digits stay.** p picks one kind, some, or all. -/
theorem any_start (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (o : all.Pairwise (· ≠ ·)) (p : K → Bool) (t j : Nat) : many N p (level N all (t + j)) % 2 ^ (t + 1) = many N p (level N all t) % 2 ^ (t + 1) := by
  have L := level_is N all every
  have w : ∀ t, Whole (level N all t) := fun t a m b mb => by
    obtain ⟨_, _, e3, e4⟩ := keeps N mb; have := (L t a).1 m; exact (L t b).2 ⟨e4 this.1, by rw [e3]; exact this.2⟩
  have full : ∀ i, t ≤ i → ∀ a, Right N a → makings a < t + 1 → a ∈ level N all i := fun i h a r m => (L i a).2 ⟨r, by have := not_deeper a; omega⟩
  exact any_way_of_counting N p (t + 1) _ _ (level_once N all o _) (level_once N all o _) (fun a m => ((L _ a).1 m).1) (fun a m => ((L _ a).1 m).1) (w _) (w _) (full _ (Nat.le_add_right _ _)) (full _ (Nat.le_refl _))
/-! ## 1b. The rule, for the things of any start on any net -/
section rule
variable [DecidableEq K]
abbrev num (N : Net S K) (c : K) (l : List (Th S)) : Nat := many N (fun k => decide (k = c)) l
theorem either {A : Type} (p q r : A → Bool) (h : ∀ a, p a = (q a || r a)) (no : ∀ a, q a = true → r a = true → False) (l : List A) : (l.filter p).length = (l.filter q).length + (l.filter r).length := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have := h a; have n := no a
    cases hq : q a <;> cases hr : r a <;> simp [hq, hr] at this n <;> simp [List.filter_cons, this, hq, hr, ih] <;> omega
/-- made of two whose kinds are on the list J -/
def on (N : Net S K) (J : List (K × K)) : Th S → Bool | st _ => false | two u v => decide ((kind N u, kind N v) ∈ J)
def is (N : Net S K) (e : K × K) : Th S → Bool | st _ => false | two u v => decide (kind N u = e.1 ∧ kind N v = e.2)
theorem box (N : Net S K) (e : K × K) (k l : List (Th S)) : ((cross k l).filter (is N e)).length = num N e.1 k * num N e.2 l := by
  have line : ∀ (u : Th S) (l : List (Th S)), ((l.map (two u)).filter (is N e)).length = if kind N u = e.1 then num N e.2 l else 0 := fun u l => by
    induction l with
    | nil => split <;> rfl
    | cons v l ih =>
      by_cases a : kind N u = e.1 <;> by_cases b : kind N v = e.2 <;> simp only [a, if_true, if_false] at ih <;> simp [List.filter_cons, is, a, b, ih, many]
  induction k with
  | nil => exact (Nat.zero_mul _).symm
  | cons u k ih =>
    show ((l.map (two u) ++ cross k l).filter _).length = _
    rw [List.filter_append, List.length_append, line, ih]
    by_cases a : kind N u = e.1 <;> simp [List.filter_cons, a, many, Nat.add_mul] <;> omega
def sum (f : K × K → Nat) (J : List (K × K)) : Nat := (J.map f).foldr (· + ·) 0
theorem boxes (N : Net S K) (k l : List (Th S)) (J : List (K × K)) (o : J.Pairwise (· ≠ ·)) : ((cross k l).filter (on N J)).length = sum (fun e => num N e.1 k * num N e.2 l) J := by
  induction J with
  | nil =>
    have : (cross k l).filter (on N []) = [] := List.filter_eq_nil_iff.2 fun a _ => by cases a <;> simp [on]
    rw [this]; rfl
  | cons e J ih =>
    obtain ⟨a, b⟩ := List.pairwise_cons.1 o
    rw [either (on N (e :: J)) (is N e) (on N J) (fun w => ?_) (fun w => ?_), box, ih b]; rfl
    · cases w with
      | st s => rfl
      | two u v => simp [on, is, Prod.ext_iff]
    · cases w with
      | st s => intro h; cases h
      | two u v => intro h h'; have h := of_decide_eq_true h; have h' := of_decide_eq_true h'; exact a _ h' (by rw [Prod.ext_iff]; exact ⟨h.1.symm, h.2.symm⟩)
omit [DecidableEq K] in
theorem sum_append (f : K × K → Nat) (J J' : List (K × K)) : sum f (J ++ J') = sum f J + sum f J' := by
  induction J with
  | nil => exact (Nat.zero_add _).symm
  | cons e J ih => show f e + sum f (J ++ J') = f e + sum f J + sum f J'; rw [ih, Nat.add_assoc]
def flip (e : K × K) : K × K := (e.2, e.1)
/-- **The rule of `Count.val` counts the things of any start, copies too, on any net.** I c: each two kinds that are other and make c, once. -/
theorem rule (N : Net S K) (all : List S) (I : K → List (K × K)) (o : ∀ c, (I c).Pairwise (· ≠ ·)) (one : ∀ c e, e ∈ I c → flip e ∉ I c) (right : ∀ c p q, ((p, q) ∈ I c ∨ (q, p) ∈ I c) ↔ N.other p q = true ∧ N.plus p q = c) (t : Nat) : ∀ c, num N c (level N all t) = Count.val (fun c => num N c (all.map st)) I t c := by
  induction t with
  | zero => intro c; rfl
  | succ t ih =>
    intro c
    show ((all.map st ++ (cross _ _).filter (ok N)).filter _).length = num N c (all.map st) + 2 * sum (fun e => Count.val _ I t e.1 * Count.val _ I t e.2) (I c)
    rw [List.filter_append, List.length_append, List.filter_filter]
    refine congrArg (num N c (all.map st) + ·) ?_
    have e : (cross (level N all t) (level N all t)).filter (fun a => decide (kind N a = c) && ok N a) = (cross (level N all t) (level N all t)).filter (on N (I c ++ (I c).map flip)) := by
      refine List.filter_congr fun w m => ?_
      obtain ⟨u, v, _, _, e⟩ := mem_cross.1 m; subst e
      show (decide (N.plus (kind N u) (kind N v) = c) && N.other (kind N u) (kind N v)) = decide (_ ∈ _)
      have r := right c (kind N u) (kind N v)
      have g : (kind N u, kind N v) ∈ I c ++ (I c).map flip ↔ N.other (kind N u) (kind N v) = true ∧ N.plus (kind N u) (kind N v) = c := by
        rw [← r, List.mem_append, List.mem_map]
        refine or_congr Iff.rfl ⟨fun ⟨a, ma, e⟩ => ?_, fun h => ⟨_, h, rfl⟩⟩
        obtain ⟨a1, a2⟩ := a; injection e with e1 e2; subst e1; subst e2; exact ma
      rw [Bool.eq_iff_iff, Bool.and_eq_true, decide_eq_true_iff, decide_eq_true_iff, g]; exact and_comm
    rw [e, boxes, sum_append]
    · have f : ∀ J : List (K × K), sum (fun e => num N e.1 (level N all t) * num N e.2 (level N all t)) (J.map flip) = sum (fun e => num N e.1 (level N all t) * num N e.2 (level N all t)) J := fun J => by
        induction J with
        | nil => rfl
        | cons e J ih => show _ * _ + sum _ (J.map flip) = _ * _ + sum _ J; rw [ih]; exact congrArg (· + _) (Nat.mul_comm _ _)
      rw [f]
      have g : (fun e : K × K => num N e.1 (level N all t) * num N e.2 (level N all t)) = fun e => Count.val (fun c => num N c (all.map st)) I t e.1 * Count.val (fun c => num N c (all.map st)) I t e.2 := funext fun e => by rw [ih, ih]
      rw [g]; omega
    · have ne : ∀ {a b : K × K}, a ≠ b → flip a ≠ flip b := fun {a b} ne e => ne (by obtain ⟨a1, a2⟩ := a; obtain ⟨b1, b2⟩ := b; injection e with e1 e2; subst e1; subst e2; rfl)
      refine List.pairwise_append.2 ⟨o c, List.pairwise_map.2 ((o c).imp ne), fun a ma b mb e => ?_⟩
      obtain ⟨d, md, e'⟩ := List.mem_map.1 mb; rw [e, ← e'] at ma; exact one c d md ma
end rule
/-! ## 2. One at a time -/
/-- **A count that goes up by one ends in every row of digits again and again.** -/
theorem one_at_a_time (k r now : Nat) (h : r < 2 ^ k) : ∃ later, now ≤ later ∧ later % 2 ^ k = r :=
  ⟨r + 2 ^ k * now, by have : 1 * now ≤ 2 ^ k * now := Nat.mul_le_mul_right _ (Nat.pos_pow_of_pos _ (by decide)); omega, by rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt h]⟩
/-! ## 3. What the total says -/
open Count (val makers)
def three (c : Fin 4) : Nat := if c = 1 then 3 else if c = 2 then 3 else 0
theorem step3 (t : Nat) : val three makers (t + 1) 1 = 3 + 2 * (val three makers t 2 * val three makers t 3) ∧ val three makers (t + 1) 2 = 3 + 2 * (val three makers t 1 * val three makers t 3) ∧ val three makers (t + 1) 3 = 2 * (val three makers t 1 * val three makers t 2) := by
  refine ⟨?_, ?_, ?_⟩
  · show _ = _; rfl
  · show _ = _; rfl
  · show 0 + 2 * (_ + 0) = _; rw [Nat.zero_add]; rfl
/-- **Kind x and kind y end in 1, 1, 1, ... for ever, kind "both" is 2, and the total is nothing but 0s.** -/
theorem three_and_three (t : Nat) : 2 ^ (t + 1) ∣ val three makers t 1 + 1 ∧ 2 ^ (t + 1) ∣ val three makers t 2 + 1 ∧ 2 ^ (t + 1) ∣ val three makers t 1 + val three makers t 2 + val three makers t 3 := by
  have key : ∀ t, ((2 ^ (t + 1) : Nat) : Int) ∣ (val three makers t 1 : Int) + 1 ∧ ((2 ^ (t + 1) : Nat) : Int) ∣ (val three makers t 2 : Int) + 1 ∧ ((2 ^ (t + 1) : Nat) : Int) ∣ (val three makers t 3 : Int) - 2 := fun t => by
    induction t with
    | zero => decide
    | succ t ih =>
      obtain ⟨e1, e2, e3⟩ := step3 t
      rw [e1, e2, e3]
      generalize val three makers t 1 = a at *; generalize val three makers t 2 = b at *; generalize val three makers t 3 = c at *
      obtain ⟨ha, hb, hc⟩ := ih
      have n : ((2 ^ (t + 1 + 1) : Nat) : Int) = 2 * ((2 ^ (t + 1) : Nat) : Int) := by rw [Nat.pow_succ, Nat.mul_comm]; exact Int.ofNat_mul _ _
      rw [n]
      have two : ∀ {p q : Int}, ((2 ^ (t + 1) : Nat) : Int) ∣ p → 2 * p = q → 2 * ((2 ^ (t + 1) : Nat) : Int) ∣ q := fun h e => by obtain ⟨j, h⟩ := h; exact ⟨j, by rw [← e, h, Int.mul_assoc]⟩
      have f : ∀ p q : Nat, ((p : Int) + 1) * q = ((p * q : Nat) : Int) + q := fun p q => by rw [Int.add_mul, Int.one_mul, Int.ofNat_mul]
      refine ⟨two (Int.dvd_sub (Int.dvd_trans hb (Int.dvd_mul_right _ (c : Int))) hc) ?_, two (Int.dvd_sub (Int.dvd_trans ha (Int.dvd_mul_right _ (c : Int))) hc) ?_, two (Int.dvd_sub (Int.dvd_trans ha (Int.dvd_mul_right _ (b : Int))) hb) ?_⟩ <;> rw [f]
      · generalize b * c = z; omega
      · generalize a * c = z; omega
      · generalize a * b = z; omega
  obtain ⟨a, b, c⟩ := key t
  refine ⟨Int.ofNat_dvd.1 (by simpa using a), Int.ofNat_dvd.1 (by simpa using b), Int.ofNat_dvd.1 ?_⟩
  have := Int.dvd_add (Int.dvd_add a b) c
  have e : (val three makers t 1 : Int) + 1 + ((val three makers t 2 : Int) + 1) + ((val three makers t 3 : Int) - 2) = ((val three makers t 1 + val three makers t 2 + val three makers t 3 : Nat) : Int) := by omega
  rwa [e] at this
/-- one pair of meanings -/
def pair (k : S → Fin 4) : Net S (Fin 4) := ⟨k, Count.plus, Count.other, by decide, by decide, by decide⟩
theorem pair_rule (k : S → Fin 4) (all : List S) (t : Nat) (c : Fin 4) : num (pair k) c (level (pair k) all t) = val (fun c => num (pair k) c (all.map st)) makers t c := rule (pair k) all makers (by decide) (by decide) (by show ∀ c p q, _ ↔ Count.other p q = true ∧ Count.plus p q = c; decide) t c
/-- **The same said of the things:** six start items, three that mean x and three that mean y. -/
theorem three_and_three_things (t : Nat) : 2 ^ (t + 1) ∣ num (pair fun i : Fin 6 => if i.1 < 3 then 1 else 2) 1 (level (pair fun i : Fin 6 => if i.1 < 3 then 1 else 2) [0, 1, 2, 3, 4, 5] t) + num (pair fun i : Fin 6 => if i.1 < 3 then 1 else 2) 2 (level (pair fun i : Fin 6 => if i.1 < 3 then 1 else 2) [0, 1, 2, 3, 4, 5] t) + num (pair fun i : Fin 6 => if i.1 < 3 then 1 else 2) 3 (level (pair fun i : Fin 6 => if i.1 < 3 then 1 else 2) [0, 1, 2, 3, 4, 5] t) := by
  have e : (fun c => num (pair fun i : Fin 6 => if i.1 < 3 then 1 else 2) c ([0, 1, 2, 3, 4, 5].map st)) = three := funext (by decide)
  rw [pair_rule, pair_rule, pair_rule, e]; exact (three_and_three t).2.2
def xxy (c : Fin 4) : Nat := if c = 1 then 2 else if c = 2 then 1 else 0
def xyy (c : Fin 4) : Nat := if c = 1 then 1 else if c = 2 then 2 else 0
theorem total_does_not_tell (t : Nat) : val xxy makers t 1 + val xxy makers t 2 + val xxy makers t 3 = val xyy makers t 1 + val xyy makers t 2 + val xyy makers t 3 := by
  have : val xxy makers t 1 = val xyy makers t 2 ∧ val xxy makers t 2 = val xyy makers t 1 ∧ val xxy makers t 3 = val xyy makers t 3 := by
    induction t with
    | zero => decide
    | succ t ih =>
      obtain ⟨a, b, c⟩ := ih
      refine ⟨?_, ?_, ?_⟩
      · show 2 + 2 * (val xxy makers t 2 * val xxy makers t 3 + 0) = 2 + 2 * (val xyy makers t 1 * val xyy makers t 3 + 0); rw [b, c]
      · show 1 + 2 * (val xxy makers t 1 * val xxy makers t 3 + 0) = 1 + 2 * (val xyy makers t 2 * val xyy makers t 3 + 0); rw [a, c]
      · show 0 + 2 * (val xxy makers t 1 * val xxy makers t 2 + 0) = 0 + 2 * (val xyy makers t 1 * val xyy makers t 2 + 0); rw [a, b, Nat.mul_comm (val xyy makers t 2)]
  omega
/-! ## 4. Other bases -/
theorem base_three (t : Nat) : Count.num 1 (Count.level (4 * t)) % 3 = 1 ∧ Count.num 1 (Count.level (4 * t + 1)) % 3 = 1 ∧ Count.num 1 (Count.level (4 * t + 2)) % 3 = 2 ∧ Count.num 1 (Count.level (4 * t + 3)) % 3 = 0 := by
  have go : ∀ t, Count.num 1 (Count.level (t + 1)) % 3 = (1 + 2 * (Count.num 1 (Count.level t) % 3 * (Count.num 3 (Count.level t) % 3))) % 3 ∧ Count.num 3 (Count.level (t + 1)) % 3 = (2 * (Count.num 1 (Count.level t) % 3 * (Count.num 1 (Count.level t) % 3))) % 3 := fun t => by
    obtain ⟨a, _, c⟩ := Count.more_than_twice t
    rw [a, c, ← Count.alike]
    have m : ∀ u v : Nat, (2 * (u * v)) % 3 = (2 * (u % 3 * (v % 3))) % 3 := fun u v => by have := Nat.mul_mod u v 3; generalize u * v = X at *; generalize u % 3 * (v % 3) = Y at *; omega
    exact ⟨by rw [Nat.add_mod, m, ← Nat.add_mod], m _ _⟩
  have all : ∀ t, Count.num 1 (Count.level (4 * t)) % 3 = 1 ∧ Count.num 3 (Count.level (4 * t)) % 3 = 0 := fun t => by
    induction t with
    | zero => decide
    | succ t ih =>
      have a := go (4 * t); rw [ih.1, ih.2] at a
      have b := go (4 * t + 1); rw [a.1, a.2] at b
      have c := go (4 * t + 2); rw [b.1, b.2] at c
      have d := go (4 * t + 3); rw [c.1, c.2] at d
      exact ⟨d.1, d.2⟩
  have a := go (4 * t); rw [(all t).1, (all t).2] at a
  have b := go (4 * t + 1); rw [a.1, a.2] at b
  have c := go (4 * t + 2); rw [b.1, b.2] at c
  exact ⟨(all t).1, a.1, b.1, c.1⟩
theorem both_ways {a b c d : Int} (h : a ∣ b) (k : c ∣ d) : a * c ∣ b * d := by
  obtain ⟨i, h⟩ := h; obtain ⟨j, k⟩ := k; exact ⟨i * j, by rw [h, k]; ac_rfl⟩
/-- **If every kind has a multiple of n in the start, all digits settle in base n.** Any net. -/
theorem other_bases {K : Type} (n : Nat) (s : K → Nat) (I : K → List (K × K)) (h : ∀ c, n ∣ s c) (t : Nat) : ∀ c, (n : Int) ∣ val s I t c ∧ ((n ^ (t + 1) : Nat) : Int) ∣ (val s I (t + 1) c : Int) - val s I t c := by
  have m : ∀ t c, (n : Int) ∣ val s I t c := fun t => by
    induction t with
    | zero => intro c; exact Int.ofNat_dvd.2 (h c)
    | succ t ih =>
      intro c; refine Int.ofNat_dvd.2 (Nat.dvd_add (h c) (Nat.dvd_trans ?_ (Nat.dvd_mul_left _ 2)))
      induction I c with
      | nil => exact Nat.dvd_zero _
      | cons e l il => exact Nat.dvd_add (Nat.dvd_trans (Int.ofNat_dvd.1 (ih e.1)) (Nat.dvd_mul_right _ _)) il
  have grow : ∀ t c, (∀ e, ((n ^ t : Nat) : Int) * n ∣ ((val s I (t + 1) e : Int)) - val s I t e) → ((n ^ (t + 1) : Nat) : Int) * n ∣ (val s I (t + 1 + 1) c : Int) - val s I (t + 1) c := fun t c ih => by
    have sums : ∀ l : List (K × K), ((n ^ (t + 1) : Nat) : Int) * n ∣ (((l.map fun e => val s I (t + 1) e.1 * val s I (t + 1) e.2).foldr (· + ·) 0 : Nat) : Int) - ((l.map fun e => val s I t e.1 * val s I t e.2).foldr (· + ·) 0 : Nat) := fun l => by
      induction l with
      | nil => exact ⟨0, by simp⟩
      | cons e l il =>
        show _ ∣ ((_ * _ + _ : Nat) : Int) - ((_ * _ + _ : Nat) : Int)
        have pw : ((n ^ (t + 1) : Nat) : Int) = ((n ^ t : Nat) : Int) * n := by rw [Nat.pow_succ]; exact Int.ofNat_mul _ _
        have p1 : ((n ^ (t + 1) : Nat) : Int) * n ∣ (val s I (t + 1) e.1 : Int) * ((val s I (t + 1) e.2 : Int) - val s I t e.2) := by
          rw [pw, Int.mul_comm (_ * _) (n : Int)]; exact both_ways (m _ _) (ih e.2)
        have p2 : ((n ^ (t + 1) : Nat) : Int) * n ∣ ((val s I (t + 1) e.1 : Int) - val s I t e.1) * (val s I t e.2 : Int) := by
          rw [pw]; exact both_ways (ih e.1) (m _ _)
        have q := Int.dvd_add (Int.dvd_add p1 p2) il
        rw [Int.mul_sub, Int.sub_mul] at q
        rw [Int.ofNat_add, Int.ofNat_add, Int.ofNat_mul, Int.ofNat_mul]
        generalize List.foldr _ _ (List.map (fun e => val s I (t + 1) e.1 * val s I (t + 1) e.2) l) = A at *
        generalize List.foldr _ _ (List.map (fun e => val s I t e.1 * val s I t e.2) l) = B at *
        generalize (val s I (t + 1) e.1 : Int) * (val s I (t + 1) e.2 : Int) = P at *
        generalize (val s I (t + 1) e.1 : Int) * (val s I t e.2 : Int) = Q at *
        generalize (val s I t e.1 : Int) * (val s I t e.2 : Int) = R at *
        have : P - Q + (Q - R) + ((A : Int) - B) = P + A - (R + B) := by omega
        rwa [this] at q
    obtain ⟨j, e⟩ := sums (I c)
    refine ⟨2 * j, ?_⟩
    show ((s c + 2 * _ : Nat) : Int) - ((s c + 2 * _ : Nat) : Int) = _
    rw [Int.mul_left_comm, ← e, Int.ofNat_add, Int.ofNat_add, Int.ofNat_mul, Int.ofNat_mul]
    generalize List.foldr _ _ _ = A; generalize List.foldr _ _ _ = B; omega
  have base : ∀ e, ((n ^ 0 : Nat) : Int) * n ∣ ((val s I (0 + 1) e : Int)) - val s I 0 e := fun e => by
    rw [Nat.pow_zero, show ((1 : Nat) : Int) * n = n from Int.one_mul _]; exact Int.dvd_sub (m _ _) (m _ _)
  have all : ∀ t e, ((n ^ t : Nat) : Int) * n ∣ ((val s I (t + 1) e : Int)) - val s I t e := fun t => by
    induction t with
    | zero => exact base
    | succ t ih => exact fun c => grow t c ih
  intro c; exact ⟨m t c, by have := all t c; rwa [Nat.pow_succ, show ((n ^ t * n : Nat) : Int) = ((n ^ t : Nat) : Int) * n from Int.ofNat_mul _ _]⟩
/-! ## 5. Flight -/
open Worlds
variable {U : Type} {D : U → U → Bool} {m : U → U → U}
/-- a run in which each act is between two others that are there, and is done once. A: the acts, l: what is there -/
inductive Acts (D : U → U → Bool) (m : U → U → U) (s : List U) : List (U × U) → List U → Prop
  | none : Acts D m s [] s
  | act {A : List (U × U)} {l : List U} {u v : U} : Acts D m s A l → u ∈ l → v ∈ l → D u v = true → (u, v) ∉ A → Acts D m s ((u, v) :: A) (m u v :: l)
/-- **Every such run has a `Run` in which p is just the pairs made in one order only.** -/
theorem honest (h : World D m) {s l : List U} {A : List (U × U)} (a : Acts D m s A l) : ∃ p, Flight.Run D m s l p ∧ p.Pairwise (· ≠ ·) ∧ ∀ u v, (u, v) ∈ p ↔ (u, v) ∈ A ∧ (v, u) ∉ A := by
  induction a with
  | none => exact ⟨[], .start, .nil, fun _ _ => ⟨(fun h => nomatch h), fun h => nomatch h.1⟩⟩
  | @act A l u v _ _ _ uv new ih =>
    obtain ⟨p, r, o, k⟩ := ih
    have ne : u ≠ v := fun e => by rw [e, h.self] at uv; cases uv
    rcases Classical.em ((v, u) ∈ A) with y | n
    · have mp : (v, u) ∈ p := (k v u).2 ⟨y, new⟩
      obtain ⟨p1, p2, e⟩ := List.append_of_mem mp; subst e
      obtain ⟨o1, o2, o3⟩ := List.pairwise_append.1 o; obtain ⟨o4, o5⟩ := List.pairwise_cons.1 o2
      refine ⟨p1 ++ p2, .second r ((h.two _ _).trans uv), List.pairwise_append.2 ⟨o1, o5, fun a ma b mb => o3 a ma b (List.mem_cons_of_mem _ mb)⟩, fun c d => ?_⟩
      have mem : (c, d) ∈ p1 ++ p2 ↔ (c, d) ∈ p1 ++ (v, u) :: p2 ∧ (c, d) ≠ (v, u) := by
        rw [List.mem_append, List.mem_append, List.mem_cons]
        constructor
        · rintro (q | q)
          · exact ⟨.inl q, o3 _ q _ (List.mem_cons_self _ _)⟩
          · exact ⟨.inr (.inr q), fun e => o4 _ q e.symm⟩
        · rintro ⟨(q | q | q), z⟩
          · exact .inl q
          · exact absurd q z
          · exact .inr q
      rw [mem, k, List.mem_cons, List.mem_cons]
      constructor
      · rintro ⟨⟨q, w⟩, z⟩
        exact ⟨.inr q, fun g => g.elim (fun e => z (by injection e with e1 e2; rw [e1, e2])) w⟩
      · rintro ⟨q, w⟩
        rcases q with q | q
        · injection q with e1 e2; subst e1; subst e2; exact absurd (.inr y) w
        · exact ⟨⟨q, fun g => w (.inr g)⟩, fun e => by injection e with e1 e2; subst e1; subst e2; exact w (.inl rfl)⟩
    · refine ⟨(u, v) :: p, .first r uv, List.pairwise_cons.2 ⟨fun b mb e => new (((k u v).1 (e ▸ mb)).1), o⟩, fun c d => ?_⟩
      rw [List.mem_cons, k, List.mem_cons, List.mem_cons]
      constructor
      · rintro (e | ⟨q, w⟩)
        · refine ⟨.inl e, fun g => ?_⟩
          injection e with e1 e2; subst e1; subst e2
          rcases g with g | g
          · injection g with g1 _; exact ne g1.symm
          · exact n g
        · refine ⟨.inr q, fun g => g.elim (fun e => ?_) w⟩
          injection e with e1 e2; subst e1; subst e2; exact n q
      · rintro ⟨q | q, w⟩
        · exact .inl q
        · exact .inr ⟨q, fun g => w (.inr g)⟩
/-- **But `Run` allows more:** both orders made, and both still "in flight". -/
theorem too_wide (h : World D m) {s : List U} {u v : U} (uv : D u v = true) : Flight.Run D m s (m v u :: m u v :: s) [(v, u), (u, v)] ∧ Flight.Run D m s (m v u :: m u v :: s) [] :=
  ⟨.first (.first .start uv) ((h.two _ _).trans uv), .second (p := []) (.first .start uv) uv⟩
/-- Two pairs in flight that make the same meaning: the whole answers as the start. So "one meaning for each pair" is a sum, and the whole does not tell whether any is in flight. -/
theorem two_cancel (h : World D m) {u v u' v' : U} (e : ∀ w, D (m u v) w = D (m u' v') w) (w : U) : together D w (Flight.made m [(u, v), (u', v')]) = false := by
  show xor (D w (m u v)) (xor (D w (m u' v')) false) = false
  rw [h.two w, h.two w (m u' v'), e]; cases D (m u' v') w <;> rfl
end Audit44
#print axioms Audit44.in_groups
#print axioms Audit44.any_way_of_counting
#print axioms Audit44.any_start
#print axioms Audit44.rule
#print axioms Audit44.three_and_three
#print axioms Audit44.three_and_three_things
#print axioms Audit44.total_does_not_tell
#print axioms Audit44.base_three
#print axioms Audit44.other_bases
#print axioms Audit44.honest
#print axioms Audit44.too_wide
#print axioms Audit44.two_cancel
