/-
AuditClock.lean -- audit of Clock.lean. Lean 4.15.0, core only. No `sorry`. Imports Clock, Own.
1. `no_clock_from_meaning`  no clock hangs only on what things mean: [[x, y], y] means what x means. So "what they mean only" is given up with every clock.
2. `one_run_two_clocks`     a run does not tell by which clock it goes. Each run in step, in which all of it is made, goes by depth AND by when each thing came, and some class of the second is no class of the first. So with the order settled, it is still open at which moments one looks.
3. `no_past_is_a_class`     what one thing has behind it is never a class of a clock that treats [u, v] and [v, u] alike (depth, size). So no thing that reads only its own past reads such a class.
4. `shape_is_a_clock`       the level of step 302 and 314, 1 + i(i+1)/2 + j for makers of levels i and j (i not less than j), is a clock too. It is a third one, read off the things, without names.
5. `by_size_swings`         going by size, in every net in which each thing is other to some start item, and for every finite start: for even n at least half of all things of size at most n are of even size, for odd n at most half, and from each n to the next the share of even sizes moves by a quarter at least. So it never settles. `last_half`: the last size is at least half of all. `near_start`: the demand on the net holds where comparing adds up and each start item is other to some start item.
   `bare_size_tells`        in the bare frame a thing means x + y just when its size is even. So there this is the share of x + y.
-/
import Clock
import Own
namespace AuditClock
open Audit44 Th Happen Clock
variable {S K : Type}
/-! ## 1. Meanings -/
/-- **No clock from meanings.** -/
theorem no_clock_from_meaning (N : Net S K) (back : ∀ a b, N.other a b = true → N.plus (N.plus a b) b = a) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (o : N.other (N.k x) (N.k y) = true) :
    ¬ ∃ g : K → Nat, ∀ u v, Right N (two u v) → g (kind N u) < g (kind N (two u v)) ∧ g (kind N v) < g (kind N (two u v)) := fun ⟨g, c⟩ => by
  have a := (c (st x) (st y) ⟨trivial, trivial, o⟩).1
  have b := (c (two (st x) (st y)) (st y) ⟨⟨trivial, trivial, o⟩, trivial, new _ _ o⟩).1
  have e : kind N (two (two (st x) (st y)) (st y)) = N.k x := back _ _ o
  rw [e] at b; exact absurd (Nat.lt_trans a b) (Nat.lt_irrefl _)
/-! ## 2. One run, two clocks -/
/-- the clock of `every_run_has_a_clock`, by name: when each thing came -/
theorem goes_by_came (N : Net S K) {W : World (List (Act S))} (i : W.shows []) (one : One W) (l : Always (Lawful N) W) (a : All N W) : Always (By N (came N W)) W := fun h s => by
  induction h with
  | nil => trivial
  | cons e h ih =>
    have sh : W.shows h := W.down (show Rec.le h (e :: h) from List.suffix_cons _ _) s
    refine ⟨ih sh, fun p q r lt => ?_⟩
    have up : came N W (made e) ≤ h.length + 1 := (came_is N i a _ (lawful_right N (l _ s) (made e) (List.mem_cons_self _ _))).2 _ s (List.mem_cons_self _ _)
    obtain ⟨⟨g, sg, len, t⟩, _⟩ := came_is N i a _ r
    rcases one g h sg sh with z | z
    · exact z.subset t
    · have : g = h := (z.eq_of_length_le (by omega)).symm
      rw [this] at t; exact t
/-- **One run, two clocks, other classes.** -/
theorem one_run_two_clocks (N : Net S K) {W : World (List (Act S))} (i : W.shows []) (one : One W) (l : Always (Lawful N) W) (s : Always (InStep N) W) (a : All N W) {x y : S} (o : N.other (N.k x) (N.k y) = true) :
    Always (By N depth) W ∧ Always (By N (came N W)) W ∧ ∃ n, ∀ m, ¬ ∀ u v, Right N (two u v) → (came N W (two u v) ≤ n ↔ depth (two u v) ≤ m) := by
  refine ⟨fun h sh => (by_depth_is_in_step N h).2 (s h sh), goes_by_came N i one l a, 1, fun m all => ?_⟩
  -- some record has one act
  obtain ⟨h, sh, t⟩ := a (two (st x) (st y)) ⟨trivial, trivial, o⟩
  have : ∃ e, W.shows [e] := by
    clear t
    induction h with
    | nil => obtain ⟨h, sh, t⟩ := a (two (st x) (st y)) ⟨trivial, trivial, o⟩
             obtain ⟨k, g, q⟩ := List.append_of_mem (show (st x, st y) ∈ h from t)
             cases e : h.reverse with
             | nil => rw [List.reverse_eq_nil_iff.1 e] at t; exact nomatch (show (st x, st y) ∈ ([] : List (Act S)) from t)
             | cons b r =>
               have : h = r.reverse ++ [b] := by have := congrArg List.reverse e; rw [List.reverse_reverse, List.reverse_cons] at this; exact this
               exact ⟨b, W.down (show Rec.le [b] h from ⟨r.reverse, this.symm⟩) sh⟩
    | cons e h ih => exact ih (W.down (show Rec.le h (e :: h) from List.suffix_cons _ _) sh)
  obtain ⟨e, se⟩ := this
  have re := lawful_right N (l _ se) (made e) (List.mem_cons_self _ _)
  have ce : came N W (made e) ≤ 1 := (came_is N i a _ re).2 _ se (List.mem_cons_self _ _)
  have de := (all e.1 e.2 re).1 ce
  -- its twin is as deep, and has not come yet
  have rt : Right N (two e.2 e.1) := ⟨re.2.1, re.1, by rw [N.back]; exact re.2.2⟩
  have dt : depth (two e.2 e.1) ≤ m := by show max (depth e.2) (depth e.1) + 1 ≤ m; rw [Nat.max_comm]; exact de
  have ct := (all e.2 e.1 rt).2 dt
  obtain ⟨⟨g, sg, len, tg⟩, _⟩ := came_is N i a _ rt
  rw [← len] at ct
  have sub : g <:+ [e] := (one g [e] sg se).elim id fun z => by rw [z.eq_of_length_le ct]; exact List.suffix_refl _
  have m1 : (e.2, e.1) ∈ [e] := sub.subset tg
  have q : e.2 = e.1 := congrArg Prod.fst (List.mem_singleton.1 m1)
  have := re.2.2; rw [q, N.self] at this; exact nomatch this
/-! ## 3. A past is no class -/
theorem no_past_is_a_class (N : Net S K) (f : Th S → Nat) (turn : ∀ u v, f (two u v) = f (two v u)) {u v : Th S} (r : Right N (two u v)) (n : Nat) : ¬ ∀ p q, Right N (two p q) → (f (two p q) ≤ n ↔ (p, q) ∈ into (two u v)) := fun h => by
  have a := (h u v r).2 (List.mem_cons_self _ _)
  have b := (h v u ⟨r.2.1, r.1, by rw [N.back]; exact r.2.2⟩).1 (by rw [← turn]; exact a)
  have ne : u ≠ v := fun e => by have := r.2.2; rw [e, N.self] at this; exact nomatch this
  rcases List.mem_cons.1 b with c | c
  · exact ne (congrArg Prod.fst c).symm
  · rcases List.mem_append.1 c with c | c
    · exact absurd (Own.less_deep u _ c) (Nat.not_lt.2 (show depth u ≤ max (depth v) (depth u) from Nat.le_max_right _ _))
    · exact absurd (Own.less_deep v _ c) (Nat.not_lt.2 (show depth v ≤ max (depth v) (depth u) from Nat.le_max_left _ _))
/-! ## 4. The level of step 302 -/
def tri : Nat → Nat | 0 => 0 | n + 1 => tri n + (n + 1)
theorem le_tri : ∀ n, n ≤ tri n | 0 => Nat.le_refl _ | n + 1 => Nat.le_add_left _ _
/-- a start item has level 0; what makers of levels i and j make, i not less than j, has level 1 + i(i+1)/2 + j -/
def shape : Th S → Nat | st _ => 0 | two u v => 1 + tri (max (shape u) (shape v)) + min (shape u) (shape v)
theorem shape_is_a_clock : IsClock (S := S) shape := fun u v => by
  have h := le_tri (max (shape u) (shape v)); have a := Nat.le_max_left (shape u) (shape v); have b := Nat.le_max_right (shape u) (shape v)
  show shape u < 1 + tri (max (shape u) (shape v)) + min (shape u) (shape v) ∧ shape v < 1 + tri (max (shape u) (shape v)) + min (shape u) (shape v)
  constructor <;> omega
/-! ## 5. Going by size -/
theorem below_size : ∀ a : Th S, depth a < size a
  | st _ => Nat.one_pos
  | two u v => by have a := below_size u; have b := below_size v; show max (depth u) (depth v) + 1 < size u + size v; omega
theorem once_each {α : Type} : ∀ l : List α, ∃ k : List α, k.Nodup ∧ ∀ a, a ∈ k ↔ a ∈ l
  | [] => ⟨[], List.nodup_nil, fun _ => Iff.rfl⟩
  | a :: l => by
    obtain ⟨k, n, m⟩ := once_each l
    rcases Classical.em (a ∈ k) with h | h
    · exact ⟨k, n, fun b => ⟨fun c => List.mem_cons_of_mem _ ((m b).1 c), fun c => (List.mem_cons.1 c).elim (fun e => by rw [e]; exact h) fun c => (m b).2 c⟩⟩
    · exact ⟨a :: k, List.nodup_cons.2 ⟨h, n⟩, fun b => ⟨fun c => (List.mem_cons.1 c).elim (fun e => by rw [e]; exact List.mem_cons_self _ _) fun c => List.mem_cons_of_mem _ ((m b).1 c), fun c => (List.mem_cons.1 c).elim (fun e => by rw [e]; exact List.mem_cons_self _ _) fun c => List.mem_cons_of_mem _ ((m b).2 c)⟩⟩
theorem sized (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (n : Nat) : ∃ k : List (Th S), k.Nodup ∧ ∀ a, a ∈ k ↔ Right N a ∧ size a = n := by
  obtain ⟨k, nd, m⟩ := once_each ((level N all n).filter fun a => decide (size a = n))
  refine ⟨k, nd, fun a => ?_⟩
  rw [m, List.mem_filter, level_is N all every, decide_eq_true_iff]
  exact ⟨fun h => ⟨h.1.1, h.2⟩, fun h => ⟨⟨h.1, by have := below_size a; omega⟩, h.2⟩⟩
/-- in a net where comparing adds up, and each start item is other to some start item, each thing is other to some start item -/
theorem near_start (N : Net S K) (adds : Audit46.Adds N) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) (st0 : ∀ s, ∃ r, N.other (N.k s) (N.k r) = true) : ∀ a, Right N a → ∃ s, N.other (kind N a) (N.k s) = true := by
  have reach : ∀ a, Right N a → ∀ k, N.other k (kind N a) = true → ∃ s, N.other k (N.k s) = true := fun a => by
    induction a with
    | st s => exact fun _ k h => ⟨s, h⟩
    | two u v iu iv =>
      intro r k h
      have x : N.other k (N.plus (kind N u) (kind N v)) = true := h
      rw [adds _ _ k r.2.2] at x
      cases p : N.other k (kind N u) with
      | true => exact iu r.1 k p
      | false => rw [p] at x; exact iv r.2.1 k (by cases q : N.other k (kind N v) with | true => rfl | false => rw [q] at x; exact nomatch x)
  intro a r; cases a with
  | st s => exact st0 s
  | two u v => exact reach v r.2.1 _ (new _ _ r.2.2)
/-- how many things there are of size just n -/
noncomputable def c (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (n : Nat) : Nat := (Classical.choose (sized N all every n)).length
/-- of size at most n; and of even size at most n -/
noncomputable def T (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) : Nat → Nat | 0 => 0 | n + 1 => T N all every n + c N all every (n + 1)
noncomputable def E (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) : Nat → Nat | 0 => 0 | n + 1 => E N all every n + if (n + 1) % 2 = 0 then c N all every (n + 1) else 0
theorem nodup_map {α β : Type} {f : α → β} (inj : ∀ a b, f a = f b → a = b) : ∀ {l : List α}, l.Nodup → (l.map f).Nodup
  | [], _ => List.nodup_nil
  | a :: l, h => List.nodup_cons.2 ⟨fun m => by obtain ⟨b, mb, e⟩ := List.mem_map.1 m; exact (List.nodup_cons.1 h).1 (inj _ _ e ▸ mb), nodup_map inj (List.nodup_cons.1 h).2⟩
variable (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (near : ∀ a, Right N a → ∃ s, N.other (kind N a) (N.k s) = true)
open Classical in
include near in
theorem one_more (n : Nat) : c N all every n ≤ c N all every (n + 1) ∧ (2 ≤ n → 2 * c N all every n ≤ c N all every (n + 1)) := by
  obtain ⟨nd, m⟩ := Classical.choose_spec (sized N all every n)
  obtain ⟨_, m'⟩ := Classical.choose_spec (sized N all every (n + 1))
  let s : Th S → Th S := fun a => if h : ∃ s, N.other (kind N a) (N.k s) = true then st (Classical.choose h) else a
  have is : ∀ a, Right N a → Right N (two a (s a)) ∧ Right N (two (s a) a) ∧ size (s a) = 1 := fun a r => by
    have e : s a = st (Classical.choose (near a r)) := dif_pos (near a r)
    have o := Classical.choose_spec (near a r)
    rw [e]; exact ⟨⟨r, trivial, o⟩, ⟨trivial, r, by rw [N.back]; exact o⟩, rfl⟩
  have i1 : ∀ a b, two a (s a) = two b (s b) → a = b := fun a b e => by injection e
  have i2 : ∀ a b, two (s a) a = two (s b) b → a = b := fun a b e => by injection e
  have in1 : ∀ x, x ∈ (Classical.choose (sized N all every n)).map (fun a => two a (s a)) → x ∈ Classical.choose (sized N all every (n + 1)) := fun x mx => by
    obtain ⟨a, ma, e⟩ := List.mem_map.1 mx; have h := (m a).1 ma; have j := is a h.1
    rw [← e]; exact (m' _).2 ⟨j.1, by show size a + size (s a) = _; rw [h.2, j.2.2]⟩
  have in2 : ∀ x, x ∈ (Classical.choose (sized N all every n)).map (fun a => two (s a) a) → x ∈ Classical.choose (sized N all every (n + 1)) := fun x mx => by
    obtain ⟨a, ma, e⟩ := List.mem_map.1 mx; have h := (m a).1 ma; have j := is a h.1
    rw [← e]; exact (m' _).2 ⟨j.2.1, by show size (s a) + size a = _; rw [h.2, j.2.2, Nat.add_comm]⟩
  constructor
  · have := short (nodup_map i1 nd) in1; rw [List.length_map] at this; exact this
  · intro big
    have := short (l := (Classical.choose (sized N all every n)).map (fun a => two a (s a)) ++ (Classical.choose (sized N all every n)).map (fun a => two (s a) a)) (k := Classical.choose (sized N all every (n + 1)))
      (List.pairwise_append.2 ⟨nodup_map i1 nd, nodup_map i2 nd, fun x a y b xy => by
        subst xy
        obtain ⟨p, mp, e⟩ := List.mem_map.1 a; obtain ⟨q, mq, e'⟩ := List.mem_map.1 b
        have h := (m p).1 mp; have h' := (m q).1 mq
        have z := e.trans e'.symm; injection z with z1 _
        have := (is q h'.1).2.2; rw [← z1, h.2] at this; omega⟩) fun x mx => (List.mem_append.1 mx).elim (in1 x) (in2 x)
    rw [List.length_append, List.length_map, List.length_map] at this; unfold c; omega
include near in
/-- **The last size is at least half of all.** -/
theorem last_half : ∀ n, 2 ≤ n → T N all every n ≤ 2 * c N all every n
  | 0, h => absurd h (by decide)
  | 1, h => absurd h (by decide)
  | 2, _ => by have : c N all every 1 ≤ c N all every 2 := (one_more N all every near 1).1; show 0 + c N all every 1 + c N all every 2 ≤ _; omega
  | n + 3, _ => by have a := last_half (n + 2) (by omega); have b : 2 * c N all every (n + 2) ≤ c N all every (n + 3) := (one_more N all every near (n + 2)).2 (by omega); show T N all every (n + 2) + c N all every (n + 3) ≤ _; omega
theorem E_le : ∀ n, E N all every n ≤ T N all every n
  | 0 => Nat.le_refl _
  | n + 1 => by have := E_le n; show E N all every n + (if _ then _ else _) ≤ T N all every n + _; split <;> omega
include near in
theorem half (n : Nat) (h : 2 ≤ n) : (n % 2 = 0 → T N all every n ≤ 2 * E N all every n) ∧ (n % 2 = 1 → 2 * E N all every n ≤ T N all every n) := by
  have l := last_half N all every near n h
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have e := E_le N all every n
  have t : T N all every (n + 1) = T N all every n + c N all every (n + 1) := rfl
  constructor
  · intro p; have : E N all every (n + 1) = E N all every n + c N all every (n + 1) := by show _ + (if _ then _ else _) = _; rw [if_pos p]
    omega
  · intro p; have : E N all every (n + 1) = E N all every n + 0 := by show _ + (if _ then _ else _) = _; rw [if_neg (by omega)]
    omega
include near in
/-- **It swings for ever.** E n / T n is the share of even sizes up to n. It is at least 1/2 for even n and at most 1/2 for odd n, and each step moves it by 1/4 or more. -/
theorem by_size_swings (n : Nat) (h : 2 ≤ n) :
    (n % 2 = 0 → T N all every n ≤ 2 * E N all every n) ∧ (n % 2 = 1 → 2 * E N all every n ≤ T N all every n)
    ∧ (n % 2 = 1 → 4 * (E N all every n * T N all every (n + 1)) + T N all every n * T N all every (n + 1) ≤ 4 * (E N all every (n + 1) * T N all every n))
    ∧ (n % 2 = 0 → 4 * (E N all every (n + 1) * T N all every n) + T N all every n * T N all every (n + 1) ≤ 4 * (E N all every n * T N all every (n + 1))) := by
  have hn := half N all every near n h
  have l := last_half N all every near (n + 1) (by omega)
  have t : T N all every (n + 1) = T N all every n + c N all every (n + 1) := rfl
  have el := E_le N all every n
  refine ⟨hn.1, hn.2, fun p => ?_, fun p => ?_⟩
  · have e : E N all every (n + 1) = E N all every n + c N all every (n + 1) := by show _ + (if _ then _ else _) = _; rw [if_pos (by omega)]
    obtain ⟨O, q⟩ : ∃ O, T N all every n = E N all every n + O := ⟨T N all every n - E N all every n, by omega⟩
    have o := hn.2 p
    have a : T N all every n * T N all every (n + 1) ≤ 2 * O * (2 * c N all every (n + 1)) := Nat.mul_le_mul (by omega) l
    have r : 2 * O * (2 * c N all every (n + 1)) = 4 * (O * c N all every (n + 1)) := by rw [Nat.mul_mul_mul_comm]
    have x : E N all every (n + 1) * T N all every n = E N all every n * T N all every (n + 1) + O * c N all every (n + 1) := by
      have k1 := Nat.mul_comm (c N all every (n + 1)) (E N all every n); have k2 := Nat.mul_comm (c N all every (n + 1)) O
      rw [e, t, q]; simp only [Nat.add_mul, Nat.mul_add]; omega
    omega
  · have e : E N all every (n + 1) = E N all every n := by show _ + (if _ then _ else _) = _; rw [if_neg (by omega)]; rfl
    have o := hn.1 p
    have a : T N all every n * T N all every (n + 1) ≤ 2 * E N all every n * (2 * c N all every (n + 1)) := Nat.mul_le_mul o l
    have r : 2 * E N all every n * (2 * c N all every (n + 1)) = 4 * (E N all every n * c N all every (n + 1)) := by rw [Nat.mul_mul_mul_comm]
    have x : E N all every n * T N all every (n + 1) = E N all every n * T N all every n + E N all every n * c N all every (n + 1) := by rw [t, Nat.mul_add]
    rw [e]; omega
/-- in the bare frame the size tells the meaning: x + y just when it is even -/
theorem bare_size_tells : ∀ a : Th Bool, Right bn a → (kind bn a = 3 ↔ size a % 2 = 0) ∧ kind bn a ≠ 0 := fun a => by
  induction a with
  | st s => intro _; cases s <;> exact ⟨by decide, by decide⟩
  | two u v iu iv =>
    intro r; have a := iu r.1; have b := iv r.2.1; have o := r.2.2; clear iu iv r
    have su : size u % 2 = 0 ∨ size u % 2 = 1 := by omega
    have sv : size v % 2 = 0 ∨ size v % 2 = 1 := by omega
    have e : size (two u v) % 2 = (size u % 2 + size v % 2) % 2 := Nat.add_mod _ _ _
    rw [e]; show (bn.plus (kind bn u) (kind bn v) = 3 ↔ _) ∧ bn.plus (kind bn u) (kind bn v) ≠ 0
    generalize kind bn u = p at *; generalize kind bn v = q at *
    generalize size u % 2 = m at *; generalize size v % 2 = n at *
    rcases su with rfl | rfl <;> rcases sv with rfl | rfl <;> revert p q <;> decide
theorem bare_near : ∀ a, Right bn a → ∃ s, bn.other (kind bn a) (bn.k s) = true := fun a r => by
  have h := (bare_size_tells a r).2; generalize kind bn a = p at *; revert p; decide
end AuditClock
#print axioms AuditClock.no_clock_from_meaning
#print axioms AuditClock.one_run_two_clocks
#print axioms AuditClock.no_past_is_a_class
#print axioms AuditClock.shape_is_a_clock
#print axioms AuditClock.near_start
#print axioms AuditClock.last_half
#print axioms AuditClock.by_size_swings
#print axioms AuditClock.bare_size_tells
#print axioms AuditClock.bare_near
