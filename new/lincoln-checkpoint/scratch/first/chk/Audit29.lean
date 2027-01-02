/-
Audit29.lean -- audit of FIRST.md and Least.lean (round 29). Lean 4.15.0, core only. No `sorry`. Imports Least.
1. `xy_is_one`            the world of one x and one y is itself a `World` with no loops, where every past stops. (Least.lean does not say so; "least of all" needs it.)
2. `if_given_stays_given` if a copy must send given to given, that world is in no world in which nothing is given.
3. `few_make_all`         if finitely many things of a world make all of it, and nothing went into its own making, then every past stops. So no finite supply gives a world with no beginning.
4. `row_is_a_world`       for every endless string f of yes and no: a world in which nothing is given. One thing c t for each whole number t, made of the two before it; f says in which order. And all that is made of those.
5. `tails_agree`          a world in which nothing is given goes truly into the world of f and also into the world of g only if f and g, from somewhere back, are the same up to a shift.
6. `no_list`              so no list holds them all; and `none_is_least`: no world in which nothing is given is in all of them. `mirror`: "always yes" and "always no" are two.
7. `all_from_two`         every finite part of the world of f lies in what is made of two things there, and that is a true copy of the world of one x and one y. So nothing finite tells the f's apart, nor from a world with a start.
8. `cut_stops`            any finite part of any loop-free world, taken alone, obeys the rules of making and has a beginning.
9. `three_leave_out`      three things in a loop leave a pair out: not a `World`, and the world of one x and one y does not go in, not even folded.
-/
import Least
namespace Audit29
open OnlyThoseTwo Thing Now First Least
/-! ## 1. The world of one x and one y is one of the worlds -/
theorem parts {u v : Thing (Fin 4)} (h : From one [x, y] (made u v)) : From one [x, y] u ∧ From one [x, y] v ∧ one.B (mean one u) (mean one v) = true := by
  cases h with
  | there h => rcases x_or_y h with h | h <;> cases h
  | made hu hv b => exact ⟨hu, hv, b⟩
abbrev XY := { c : Thing (Fin 4) // From one [x, y] c }
def xy : Past XY
  | ⟨start _ _, _⟩ => none
  | ⟨made u v, h⟩ => some (⟨u, (parts h).1⟩, ⟨v, (parts h).2.1⟩)
def xyB (c d : XY) : Bool := one.B (mean one c.1) (mean one d.1)
theorem xy_makers {c u v : XY} (h : xy c = some (u, v)) : c.1 = made u.1 v.1 := by
  obtain ⟨c, hc⟩ := c
  cases c with
  | start _ _ => cases h
  | made p q => injection h with h; injection h with h1 h2; rw [← h1, ← h2]
theorem xy_stops : ∀ c, Acc (Maker xy) c := no_way_back (g := fun c : XY => c.1) fun _ _ _ h => xy_makers h
theorem acc_no_loop {W : Type} {p : Past W} {c : W} (h : Acc (Maker p) c) : ¬ Into p c c := by
  have down : ∀ {a c}, Into p a c → ∃ b, Maker p b c ∧ (b = a ∨ Into p a b) := fun h => by
    cases h with
    | one m => exact ⟨_, m, .inl rfl⟩
    | more i m => exact ⟨_, m, .inr i⟩
  have up : ∀ {a b c}, Maker p a b → Into p b c → Into p a c := fun m i => by
    induction i with
    | one n => exact .more (.one m) n
    | more _ n ih => exact .more ih n
  induction h with
  | intro c _ ih =>
    intro i
    obtain ⟨b, m, e | i⟩ := down i
    · subst e; exact ih _ m i
    · exact ih b m (up m i)
theorem xy_is_one : World xy xyB ∧ (∀ c, Acc (Maker xy) c) ∧ (∀ c, ¬ Into xy c c) ∧ (∀ c d, xy c = xy d → xy c ≠ none → c = d) ∧ ∃ a b, xy a = none ∧ xy b = none ∧ xyB a b = true ∧ ∀ c, xy c = none → c = a ∨ c = b := by
  refine ⟨⟨⟨⟨fun a => one.self _, fun a b => one.symm _ _, fun c u v h d => ?_⟩, fun c u v h => ?_⟩, fun u v b => ⟨⟨made u.1 v.1, .made u.2 v.2 b⟩, rfl⟩⟩, xy_stops, fun c => acc_no_loop (xy_stops c), fun c d e n => ?_,
    ⟨x, .there (.head _)⟩, ⟨y, .there (.tail _ (.head _))⟩, rfl, rfl, by decide, fun c h => ?_⟩
  · simp only [xyB, xy_makers h, mean]; rw [B_add']
  · have := c.2; rw [xy_makers h] at this; exact (parts this).2.2
  · cases h : xy c with
    | none => exact absurd h n
    | some m => exact Subtype.ext ((xy_makers (u := m.1) (v := m.2) h).trans (xy_makers (u := m.1) (v := m.2) (e ▸ h)).symm)
  · obtain ⟨c, hc⟩ := c
    cases c with
    | made _ _ => cases h
    | start m i =>
      have k : (start m i : Thing (Fin 4)) = x ∨ start m i = y := by cases hc with | there k => exact x_or_y k
      exact k.imp Subtype.ext Subtype.ext
/-! ## 2. Given kept -/
theorem if_given_stays_given {W : Type} {p : Past W} (all : ∀ c, p c ≠ none) : ¬ ∃ f : XY → W, ∀ c, xy c = none → p (f c) = none :=
  fun ⟨_, h⟩ => all _ (h ⟨x, .there (.head _)⟩ rfl)
/-! ## 3. A finite supply -/
/-- all that can be made, there, of the things in S -/
inductive Of {W : Type} (p : Past W) (S : List W) : W → Prop
  | there {c : W} : c ∈ S → Of p S c
  | made {c u v : W} : p c = some (u, v) → Of p S u → Of p S v → Of p S c
/-- in a finite list where each has one below it, something is below itself -/
theorem goes_round {A : Type} {R : A → A → Prop} (tr : ∀ {a b c}, R a b → R b c → R a c) : ∀ l : List A, l ≠ [] → (∀ a ∈ l, ∃ b ∈ l, R b a) → ∃ a, R a a
  | [], n, _ => absurd rfl n
  | a :: l, _, h => by
    obtain ⟨b, hb, r⟩ := h a (.head _)
    rcases List.mem_cons.1 hb with e | bl
    · subst e; exact ⟨_, r⟩
    · refine goes_round tr l (fun e => by rw [e] at bl; cases bl) fun c hc => ?_
      obtain ⟨d, hd, s⟩ := h c (.tail _ hc)
      rcases List.mem_cons.1 hd with e | dl
      · rw [e] at s; exact ⟨b, bl, tr r s⟩
      · exact ⟨d, dl, s⟩
theorem into_trans {W : Type} {p : Past W} {a b c : W} (i : Into p a b) (j : Into p b c) : Into p a c := by
  induction j with
  | one m => exact .more i m
  | more _ m ih => exact .more ih m
/-- **Finitely many things that make it all: then every past stops.** -/
theorem few_make_all {W : Type} {p : Past W} (nl : ∀ c, ¬ Into p c c) {S : List W} (all : ∀ c, Of p S c) : ∀ c, Acc (Maker p) c := by
  -- a thing whose past never stops has in it, or is, one of S whose past never stops
  have low : ∀ c, Of p S c → ¬ Acc (Maker p) c → ∃ s ∈ S, ¬ Acc (Maker p) s ∧ (s = c ∨ Into p s c) := fun c h => by
    induction h with
    | there h => exact fun n => ⟨_, h, n, .inl rfl⟩
    | @made c u v e _ _ iu iv =>
      intro n
      have mu : Maker p u c := ⟨u, v, e, .inl rfl⟩
      have mv : Maker p v c := ⟨u, v, e, .inr rfl⟩
      refine Classical.byCases (p := Acc (Maker p) u) (fun au => ?_) fun nu => ?_
      · have nv : ¬ Acc (Maker p) v := fun av => n ⟨_, fun a ⟨u', v', e', m⟩ => by
          rw [e] at e'; injection e' with e'; injection e' with e1 e2
          rcases m with rfl | rfl
          · exact e1 ▸ au
          · exact e2 ▸ av⟩
        obtain ⟨s, hs, ns, i⟩ := iv nv
        exact ⟨s, hs, ns, .inr (i.elim (fun e => e ▸ .one mv) fun i => .more i mv)⟩
      · obtain ⟨s, hs, ns, i⟩ := iu nu
        exact ⟨s, hs, ns, .inr (i.elim (fun e => e ▸ .one mu) fun i => .more i mu)⟩
  intro c
  refine Classical.byContradiction fun n => ?_
  classical
  let l := S.filter fun s => decide (¬ Acc (Maker p) s)
  have inl : ∀ {s}, s ∈ l ↔ s ∈ S ∧ ¬ Acc (Maker p) s := fun {s} => by simp [l, List.mem_filter]
  obtain ⟨s, hs, ns, _⟩ := low c (all c) n
  obtain ⟨a, r⟩ := goes_round (R := Into p) into_trans l (fun e => by have := inl.2 ⟨hs, ns⟩; rw [e] at this; cases this) fun a ha => by
    have na := (inl.1 ha).2
    obtain ⟨m, hm, nm⟩ : ∃ m, Maker p m a ∧ ¬ Acc (Maker p) m := Classical.byContradiction fun no => na ⟨_, fun m hm => Classical.byContradiction fun nm => no ⟨m, hm, nm⟩⟩
    obtain ⟨b, hb, nb, i⟩ := low m (all m) nm
    exact ⟨b, inl.2 ⟨hb, nb⟩, i.elim (fun e => e ▸ .one hm) fun i => .more i hm⟩
  exact nl a r
/-! ## 4. Endless worlds, one for each endless string of yes and no -/
/-- a row a t, and what is made of two things -/
inductive T | a (t : Int) | mk (u v : T)
open T
def res (t : Int) : Fin 3 := ⟨(t % 3).toNat, by omega⟩
def kind : T → Fin 3 | a t => res t | mk u v => 0 - (kind u + kind v)
/-- the two makers of a t: the two before it, in the order f says -/
def pair (f : Int → Bool) (t : Int) : T × T := if f t = true then (a (t - 1), a (t - 2)) else (a (t - 2), a (t - 1))
theorem pair_or (f : Int → Bool) (t : Int) : pair f t = (a (t - 1), a (t - 2)) ∨ pair f t = (a (t - 2), a (t - 1)) := by unfold pair; split; exact .inl rfl; exact .inr rfl
def There (f : Int → Bool) : T → Prop | a _ => True | mk u v => There f u ∧ There f v ∧ kind u ≠ kind v ∧ ¬ ∃ t, pair f t = (u, v)
abbrev W (f : Int → Bool) := { c : T // There f c }
def raw (f : Int → Bool) : T → T × T | a t => pair f t | mk u v => (u, v)
theorem raw_there {f : Int → Bool} : ∀ {c}, There f c → There f (raw f c).1 ∧ There f (raw f c).2
  | a t, _ => by show There f (pair f t).1 ∧ There f (pair f t).2; rcases pair_or f t with e | e <;> rw [e] <;> exact ⟨trivial, trivial⟩
  | mk _ _, h => ⟨h.1, h.2.1⟩
def makers (f : Int → Bool) (c : W f) : W f × W f := (⟨(raw f c.1).1, (raw_there c.2).1⟩, ⟨(raw f c.1).2, (raw_there c.2).2⟩)
def past (f : Int → Bool) : Past (W f) := fun c => some (makers f c)
def other {f : Int → Bool} (c d : W f) : Bool := kind c.1 != kind d.1
def time : T → Int | a t => t | mk u v => max (time u) (time v) + 1
theorem res_eq {s t : Int} (h : s % 3 = t % 3) : res s = res t := by simp only [res, h]
theorem res_three (t : Int) : (∃ i : Fin 3, res t = i ∧ res (t - 1) = i + 2 ∧ res (t - 2) = i + 1) := by
  have h : t % 3 = 0 ∨ t % 3 = 1 ∨ t % 3 = 2 := by omega
  rcases h with h | h | h
  · exact ⟨0, res_eq (t := 0) (by omega), (res_eq (t := 2) (by omega)).trans (by decide), (res_eq (t := 1) (by omega)).trans (by decide)⟩
  · exact ⟨1, res_eq (t := 1) (by omega), (res_eq (t := 0) (by omega)).trans (by decide), (res_eq (t := 2) (by omega)).trans (by decide)⟩
  · exact ⟨2, res_eq (t := 2) (by omega), (res_eq (t := 1) (by omega)).trans (by decide), (res_eq (t := 0) (by omega)).trans (by decide)⟩
/-- the two makers of anything are other, and add up to it -/
theorem raw_kinds {f : Int → Bool} : ∀ {c}, There f c → kind (raw f c).1 ≠ kind (raw f c).2 ∧ kind c = 0 - (kind (raw f c).1 + kind (raw f c).2)
  | a t, _ => by
    obtain ⟨i, h0, h1, h2⟩ := res_three t
    have k : ∀ i : Fin 3, i + 2 ≠ i + 1 ∧ i + 1 ≠ i + 2 ∧ i = 0 - (i + 2 + (i + 1)) ∧ i = 0 - (i + 1 + (i + 2)) := by decide
    show kind (pair f t).1 ≠ kind (pair f t).2 ∧ res t = 0 - (kind (pair f t).1 + kind (pair f t).2)
    rcases pair_or f t with e | e <;> rw [e] <;> simp only [kind, h0, h1, h2]
    · exact ⟨(k i).1, (k i).2.2.1⟩
    · exact ⟨(k i).2.1, (k i).2.2.2⟩
  | mk _ _, h => ⟨h.2.2.1, rfl⟩
theorem pair_inj {f : Int → Bool} {s t : Int} (h : pair f s = pair f t) : s = t := by
  unfold pair at h
  split at h <;> split at h <;> (injection h with h1 h2; injection h1 with h1; injection h2 with h2; omega)
/-- **For every f a world in which nothing is given:** every rule, "all of it", one thing only for each two, a clock that puts each thing after its makers, no loops, no past that stops. -/
theorem row_is_a_world (f : Int → Bool) : World (past f) other ∧ (∀ c, past f c ≠ none) ∧ (∀ c d, past f c = past f d → c = d) ∧ (∀ c, ¬ Into (past f) c c) ∧ ∀ c, ¬ Acc (Maker (past f)) c := by
  have third : ∀ i j k : Fin 3, i ≠ j → (0 - (i + j) != k) = xor (i != k) (j != k) := by decide
  have clock : ∀ {b c}, Maker (past f) b c → time b.1 < time c.1 := fun {b c} ⟨u, v, e, m⟩ => by
    have e := Option.some.inj e
    have : time (raw f c.1).1 < time c.1 ∧ time (raw f c.1).2 < time c.1 := by
      obtain ⟨c, _⟩ := c
      cases c with
      | a t => show time (pair f t).1 < t ∧ time (pair f t).2 < t
               unfold pair; split <;> simp only [time] <;> omega
      | mk u v => show time u < max (time u) (time v) + 1 ∧ time v < max (time u) (time v) + 1; omega
    injection e with e1 e2
    rcases m with rfl | rfl
    · rw [← e1]; exact this.1
    · rw [← e2]; exact this.2
  refine ⟨⟨⟨⟨fun c => by simp [other], fun c d => by simp only [other]; exact Bool.eq_iff_iff.2 (by simp [ne_comm]), fun c u v h d => ?_⟩, fun c u v h => ?_⟩, fun u v h => ?_⟩, fun c h => (by cases h), fun c d h => ?_, fun c i => ?_, never_stops fun c h => by cases h⟩
  · have h := Option.some.inj h; injection h with h1 h2; subst h1; subst h2
    obtain ⟨n, e⟩ := raw_kinds c.2
    show (kind c.1 != kind d.1) = _; rw [e]; exact third _ _ _ n
  · have h := Option.some.inj h; injection h with h1 h2; subst h1; subst h2; exact bne_iff_ne.2 (raw_kinds c.2).1
  · have ne : kind u.1 ≠ kind v.1 := bne_iff_ne.1 h
    by_cases r : ∃ t, pair f t = (u.1, v.1)
    · obtain ⟨t, e⟩ := r
      refine ⟨⟨a t, trivial⟩, congrArg some ?_⟩
      exact Prod.ext (Subtype.ext (congrArg Prod.fst e)) (Subtype.ext (congrArg Prod.snd e))
    · exact ⟨⟨mk u.1 v.1, u.2, v.2, ne, r⟩, rfl⟩
  · have h := Option.some.inj h
    have h : raw f c.1 = raw f d.1 := by injection h with h1 h2; exact Prod.ext (congrArg Subtype.val h1) (congrArg Subtype.val h2)
    obtain ⟨c, hc⟩ := c; obtain ⟨d, hd⟩ := d
    cases c with
    | a t => cases d with
      | a s => have := pair_inj h; subst this; rfl
      | mk p q => exact absurd ⟨t, h⟩ hd.2.2.2
    | mk p q => cases d with
      | a s => exact absurd ⟨s, h.symm⟩ hc.2.2.2
      | mk p' q' => injection h with h1 h2; have h1 : p = p' := h1; have h2 : q = q' := h2; subst h1; subst h2; rfl
  · have lt : ∀ {b c}, Into (past f) b c → time b.1 < time c.1 := fun h => by
      induction h with
      | one m => exact clock m
      | more _ m ih => exact Int.lt_trans ih (clock m)
    exact Int.lt_irrefl _ (lt i)
/-! ## 5. What two of them have in common -/
def rank : T → Nat | a _ => 0 | mk u v => max (rank u) (rank v) + 1
theorem rank_left (f : Int → Bool) : ∀ c, rank (raw f c).1 ≤ rank c - 1
  | a t => by show rank (pair f t).1 ≤ 0; rcases pair_or f t with e | e <;> rw [e] <;> exact Nat.le_refl _
  | mk u v => Nat.le_max_left _ _
theorem rank_zero : ∀ {c}, rank c = 0 → ∃ t, c = a t
  | a t, _ => ⟨t, rfl⟩
/-- a true copy keeps the makers -/
def Keeps {V : Type} (q : Past V) (f : Int → Bool) (h : V → W f) : Prop := ∀ c u v, q c = some (u, v) → makers f (h c) = (h u, h v)
theorem Keeps.raw {V : Type} {q : Past V} {f : Int → Bool} {h : V → W f} (k : Keeps q f h) {c u v : V} (e : q c = some (u, v)) : Audit29.raw f (h c).1 = ((h u).1, (h v).1) := by
  have := k c u v e; injection this with e1 e2; exact Prod.ext (congrArg Subtype.val e1) (congrArg Subtype.val e2)
/-- **Tails agree.** -/
theorem tails_agree {V : Type} {q : Past V} (all : ∀ c, q c ≠ none) (c : V) {f g : Int → Bool} {h : V → W f} {k : V → W g} (kh : Keeps q f h) (kk : Keeps q g k) (inj : ∀ c d, h c = h d → c = d) :
    ∃ t s : Int, ∀ n : Nat, f (t - n) = g (s - n) := by
  have get : ∀ c, ∃ u v, q c = some (u, v) := fun c => by
    cases e : q c with
    | none => exact absurd e (all c)
    | some m => exact ⟨m.1, m.2, rfl⟩
  -- far enough back both are in the row
  have back : ∀ n c, rank (h c).1 + rank (k c).1 ≤ n → ∃ d t s, (h d).1 = a t ∧ (k d).1 = a s := fun n => by
    induction n with
    | zero => intro c l; obtain ⟨t, ht⟩ := rank_zero (c := (h c).1) (by omega); obtain ⟨s, hs⟩ := rank_zero (c := (k c).1) (by omega); exact ⟨c, t, s, ht, hs⟩
    | succ n ih =>
      intro c l
      by_cases z : rank (h c).1 + rank (k c).1 = 0
      · exact ih c (by omega)
      · obtain ⟨u, v, e⟩ := get c
        have a1 := rank_left f (h c).1; have a2 := rank_left g (k c).1
        rw [kh.raw e] at a1; rw [kk.raw e] at a2
        exact ih u (by simp only at a1 a2; omega)
  -- crossed over: impossible
  have crossed : ∀ (hi lo : V) (t s : Int), (h hi).1 = a (t - 1) → (h lo).1 = a (t - 2) → (k hi).1 = a (s - 2) → (k lo).1 = a (s - 1) → False := fun hi lo t s h1 h2 k1 k2 => by
    obtain ⟨u, v, e⟩ := get hi
    have e1 := kh.raw e; have e2 := kk.raw e
    rw [h1] at e1; rw [k1] at e2
    simp only [Audit29.raw, pair] at e1 e2
    have hit : ∀ w, (h w).1 = a (t - 1 - 1) → w = lo := fun w hw => inj _ _ (Subtype.ext (by rw [hw, h2]; congr 1; omega))
    split at e1 <;> split at e2 <;> (injection e1 with a1 a2; injection e2 with b1 b2) <;>
      first
      | (have := hit u a1.symm; subst this; rw [k2] at b1; injection b1 with b1; omega)
      | (have := hit v a2.symm; subst this; rw [k2] at b2; injection b2 with b2; omega)
  have step : ∀ d t s, (h d).1 = a t → (k d).1 = a s → f t = g s ∧ ∃ d', (h d').1 = a (t - 1) ∧ (k d').1 = a (s - 1) := fun d t s ht hs => by
    obtain ⟨u, v, e⟩ := get d
    have e1 := kh.raw e; have e2 := kk.raw e
    rw [ht] at e1; rw [hs] at e2
    simp only [Audit29.raw, pair] at e1 e2
    cases ft : f t <;> cases gs : g s <;> simp only [ft, gs, if_true, Bool.false_eq_true, if_false] at e1 e2 <;> (injection e1 with a1 a2; injection e2 with b1 b2)
    · exact ⟨rfl, v, a2.symm, b2.symm⟩
    · exact (crossed v u t s a2.symm a1.symm b2.symm b1.symm).elim
    · exact (crossed u v t s a1.symm a2.symm b1.symm b2.symm).elim
    · exact ⟨rfl, u, a1.symm, b1.symm⟩
  obtain ⟨d, t, s, ht, hs⟩ := back _ c (Nat.le_refl _)
  have go : ∀ n : Nat, ∃ d, (h d).1 = a (t - n) ∧ (k d).1 = a (s - n) := fun n => by
    induction n with
    | zero => exact ⟨d, by rw [ht]; congr 1; omega, by rw [hs]; congr 1; omega⟩
    | succ n ih =>
      obtain ⟨d, h1, h2⟩ := ih
      obtain ⟨_, d', h1, h2⟩ := step d _ _ h1 h2
      exact ⟨d', by rw [h1]; congr 1; omega, by rw [h2]; congr 1; omega⟩
  exact ⟨t, s, fun n => by obtain ⟨d, h1, h2⟩ := go n; exact (step d _ _ h1 h2).1⟩
/-! ## 6. No list holds them all -/
/-- walks through all pairs of numbers -/
def walk : Nat → Nat × Nat
  | 0 => (0, 0)
  | n + 1 => match walk n with | (0, b) => (b + 1, 0) | (i + 1, b) => (i, b + 1)
theorem walk_next (n : Nat) : walk (n + 1) = match walk n with | (0, b) => (b + 1, 0) | (i + 1, b) => (i, b + 1) := rfl
theorem walk_sum : ∀ n, (walk n).2 ≤ n ∧ (walk n).1 ≤ n ∧ (walk n).1 + (walk n).2 ≤ n
  | 0 => by decide
  | n + 1 => by
    have := walk_sum n
    rw [walk_next]; revert this
    match walk n with
    | (0, b) => intro this; simp only at this ⊢; omega
    | (i + 1, b) => intro this; simp only at this ⊢; omega
theorem walk_on : ∀ b n i c, walk n = (i + b, c) → walk (n + b) = (i, c + b)
  | 0, _, _, _, h => h
  | b + 1, n, i, c, h => by
    have : walk (n + 1) = (i + b, c + 1) := by rw [walk_next, h]; rfl
    have := walk_on b (n + 1) i (c + 1) this
    rw [show n + (b + 1) = n + 1 + b by omega, this, show c + 1 + b = c + (b + 1) by omega]
theorem walk_hits (i b : Nat) : ∃ n, walk n = (i, b) := by
  have row : ∀ s, ∃ n, walk n = (s, 0) := fun s => by
    induction s with
    | zero => exact ⟨0, rfl⟩
    | succ s ih =>
      obtain ⟨n, h⟩ := ih
      have := walk_on s n 0 0 (by rw [h, Nat.zero_add])
      exact ⟨n + s + 1, by rw [walk_next, this, Nat.zero_add]⟩
  obtain ⟨n, h⟩ := row (i + b)
  exact ⟨n + b, by rw [walk_on b n i 0 h, Nat.zero_add]⟩
def whole (c : Nat) : Int := if c % 2 = 0 then (c / 2 : Nat) else -((c / 2 : Nat) : Int) - 1
theorem whole_hits (d : Int) : ∃ c, whole c = d := by
  by_cases h : 0 ≤ d
  · exact ⟨2 * d.toNat, by unfold whole; rw [if_pos (by omega)]; omega⟩
  · exact ⟨2 * (-d - 1).toNat + 1, by unfold whole; rw [if_neg (by omega)]; omega⟩
/-- **No list.** Take any list of endless strings. There is a string whose world has no world without given things in common with any world on the list. -/
theorem no_list (e : Nat → Int → Bool) : ∃ f : Int → Bool, ∀ m, ¬ ∃ (V : Type) (q : Past V) (_ : ∀ c, q c ≠ none) (_ : V) (h : V → W f) (k : V → W (e m)), Keeps q f h ∧ Keeps q (e m) k ∧ ∀ c d, h c = h d → c = d := by
  refine ⟨fun r => let j := (walk (-r).toNat).1; !(e (walk j).1 (r + whole (walk j).2)), fun m ⟨V, q, all, c, h, k, kh, kk, inj⟩ => ?_⟩
  obtain ⟨t, s, ag⟩ := tails_agree all c kh kk inj
  obtain ⟨w, hw⟩ := whole_hits (s - t)
  obtain ⟨j, hj⟩ := walk_hits m w
  obtain ⟨n, hn⟩ := walk_hits j (-t).toNat
  have big := (walk_sum n).1; rw [hn] at big; simp only at big
  have := ag (t + n).toNat
  have r : t - ((t + n).toNat : Int) = -(n : Int) := by omega
  have r' : s - ((t + n).toNat : Int) = -(n : Int) + (s - t) := by omega
  have r'' : (- -(n : Int)).toNat = n := by omega
  rw [r, r'] at this
  simp only [r'', hn, hj, hw] at this
  revert this; cases e m (-(n : Int) + (s - t)) <;> decide
/-- so none is least among them: no world without given things is in all -/
theorem none_is_least {V : Type} (q : Past V) (all : ∀ c, q c ≠ none) (c : V) : ∃ f : Int → Bool, ¬ ∃ h : V → W f, Keeps q f h ∧ ∀ c d, h c = h d → c = d := by
  refine Classical.byContradiction fun no => ?_
  have : ∀ f, ∃ h : V → W f, Keeps q f h ∧ ∀ c d, h c = h d → c = d := fun f => Classical.byContradiction fun n => no ⟨f, n⟩
  obtain ⟨h, kh, inj⟩ := this fun _ => true
  obtain ⟨k, kk, _⟩ := this fun _ => false
  obtain ⟨t, s, ag⟩ := tails_agree all c kh kk inj
  exact absurd (ag 0) (by decide)
/-- even the two most even ones, "always yes" and "always no", are two -/
theorem mirror : ¬ ∃ h : W (fun _ => true) → W (fun _ => false), Keeps (past fun _ => true) (fun _ => false) h ∧ ∀ c d, h c = h d → c = d := fun ⟨h, kh, _⟩ => by
  obtain ⟨t, s, ag⟩ := tails_agree (q := past fun _ => true) (fun c e => by cases e) ⟨a 0, trivial⟩ (h := fun c => c) (fun c u v e => Option.some.inj e) kh (fun _ _ e => e)
  exact absurd (ag 0) (by decide)
/-! ## 7. Nothing finite tells -/
def r (f : Int → Bool) (t : Int) : W f := ⟨a t, trivial⟩
theorem next_other (f : Int → Bool) (t : Int) : other (r f t) (r f (t - 1)) = true := by
  obtain ⟨i, h0, h1, _⟩ := res_three t
  show (res t != res (t - 1)) = true; rw [h0, h1]; exact (by decide : ∀ i : Fin 3, (i != i + 2) = true) i
/-- **Every thing is made of any two neighbours far enough back.** -/
theorem all_from_two (f : Int → Bool) (c : W f) : ∃ t0, ∀ t, t ≤ t0 → ∃ c', From one [x, y] c' ∧ go (past f) (r f t) (r f (t - 1)) c' = c := by
  obtain ⟨w, _, uniq, _, _⟩ := row_is_a_world f
  have fx : From one [x, y] x := .there (.head _)
  have fy : From one [x, y] y := .there (.tail _ (.head _))
  -- what is made of two things reached is reached
  have mk' : ∀ t u' v' (d : W f), From one [x, y] u' → From one [x, y] v' → past f d = some (go (past f) (r f t) (r f (t - 1)) u', go (past f) (r f t) (r f (t - 1)) v') → From one [x, y] (made u' v') ∧ go (past f) (r f t) (r f (t - 1)) (made u' v') = d := fun t u' v' d hu hv e => by
    have o := w.full.others _ _ _ e
    exact ⟨.made hu hv ((same w (next_other f t) hu hv).symm.trans o), uniq _ _ ((go_made w o).trans e.symm)⟩
  have row : ∀ t (n : Nat), (∃ c', From one [x, y] c' ∧ go (past f) (r f t) (r f (t - 1)) c' = r f (t - 1 + n)) ∧ ∃ c', From one [x, y] c' ∧ go (past f) (r f t) (r f (t - 1)) c' = r f (t - 1 + n + 1) := fun t n => by
    induction n with
    | zero => exact ⟨⟨y, fy, by show r f _ = _; congr 1; omega⟩, ⟨x, fx, by show r f _ = _; congr 1; omega⟩⟩
    | succ n ih =>
      refine ⟨by have := ih.2; rw [show t - 1 + ((n + 1 : Nat) : Int) = t - 1 + n + 1 by omega]; exact this, ?_⟩
      obtain ⟨⟨lo, hl, el⟩, ⟨hi, hh, eh⟩⟩ := ih
      have e : past f (r f (t - 1 + ((n + 1 : Nat) : Int) + 1)) = some (if f (t - 1 + ((n + 1 : Nat) : Int) + 1) = true then (r f (t - 1 + n + 1), r f (t - 1 + n)) else (r f (t - 1 + n), r f (t - 1 + n + 1))) := by
        refine congrArg some ?_
        have h1 : t - 1 + ((n + 1 : Nat) : Int) + 1 - 1 = t - 1 + n + 1 := by omega
        have h2 : t - 1 + ((n + 1 : Nat) : Int) + 1 - 2 = t - 1 + n := by omega
        refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_) <;> simp only [makers, raw, pair, r, h1, h2] <;> split <;> rfl
      split at e
      · rw [← el, ← eh] at e; exact ⟨_, mk' t _ _ _ hh hl e⟩
      · rw [← el, ← eh] at e; exact ⟨_, mk' t _ _ _ hl hh e⟩
  obtain ⟨c, hc⟩ := c
  induction c with
  | a s =>
    refine ⟨s, fun t l => ?_⟩
    obtain ⟨c', h, e⟩ := (row t (s - t).toNat).2
    exact ⟨c', h, e.trans (by show r f _ = r f s; congr 1; omega)⟩
  | mk u v iu iv =>
    obtain ⟨t1, h1⟩ := iu hc.1; obtain ⟨t2, h2⟩ := iv hc.2.1
    refine ⟨min t1 t2, fun t l => ?_⟩
    obtain ⟨u', hu, eu⟩ := h1 t (by omega); obtain ⟨v', hv, ev⟩ := h2 t (by omega)
    exact ⟨_, mk' t u' v' _ hu hv (by rw [eu, ev]; rfl)⟩
/-- **Nothing finite tells.** Any finite part of the world of f lies in a true copy of the world of one x and one y in it. -/
theorem nothing_finite_tells (f : Int → Bool) (P : List (W f)) : ∃ g : Thing (Fin 4) → W f, (∀ c ∈ P, ∃ c', From one [x, y] c' ∧ g c' = c) ∧ (∀ u v, From one [x, y] (made u v) → past f (g (made u v)) = some (g u, g v)) ∧
    (∀ c d, From one [x, y] c → From one [x, y] d → g c = g d → c = d) ∧ ∀ c d, From one [x, y] c → From one [x, y] d → other (g c) (g d) = one.B (mean one c) (mean one d) := by
  have : ∃ t0, ∀ t, t ≤ t0 → ∀ c ∈ P, ∃ c', From one [x, y] c' ∧ go (past f) (r f t) (r f (t - 1)) c' = c := by
    induction P with
    | nil => exact ⟨0, fun _ _ _ h => by cases h⟩
    | cons b P ih =>
      obtain ⟨t1, h1⟩ := all_from_two f b; obtain ⟨t2, h2⟩ := ih
      exact ⟨min t1 t2, fun t l c hc => by rcases List.mem_cons.1 hc with e | hc
                                           · rw [e]; exact h1 t (by omega)
                                           · exact h2 t (by omega) c hc⟩
  obtain ⟨t, h⟩ := this
  obtain ⟨w, _, _, nl, _⟩ := row_is_a_world f
  exact ⟨_, h t (Int.le_refl _), fun _ _ k => (made_there w (next_other f t) k).2.2.2, no_two_fall_together w (next_other f t) nl, fun _ _ => same w (next_other f t)⟩
/-! ## 8. Any finite part, taken alone, has a beginning -/
open Classical in
/-- keep the making of c only if c and both its makers are in P -/
noncomputable def cut {W : Type} (p : Past W) (P : List W) : Past W := fun c => match p c with
  | none => none
  | some m => if c ∈ P ∧ m.1 ∈ P ∧ m.2 ∈ P then some m else none
theorem cut_some {W : Type} {p : Past W} {P : List W} {c u v : W} (h : cut p P c = some (u, v)) : p c = some (u, v) ∧ c ∈ P ∧ u ∈ P ∧ v ∈ P := by
  unfold cut at h
  cases e : p c with
  | none => rw [e] at h; cases h
  | some m => rw [e] at h; simp only at h; split at h
              · rename_i i; cases h; exact ⟨rfl, i⟩
              · cases h
theorem cut_stops {W : Type} {p : Past W} {B : W → W → Bool} (w : Audit28.Full p B) (nl : ∀ c, ¬ Into p c c) (P : List W) : Audit28.Full (cut p P) B ∧ ∀ c, Acc (Maker (cut p P)) c := by
  refine ⟨⟨⟨w.rules.self, w.rules.symm, fun c u v h => w.rules.adds c u v (cut_some h).1⟩, fun c u v h => w.others c u v (cut_some h).1⟩, ?_⟩
  have up : ∀ {a c}, Maker (cut p P) a c → Maker p a c ∧ a ∈ P := fun ⟨u, v, e, m⟩ => ⟨⟨u, v, (cut_some e).1, m⟩, m.elim (fun e' => e' ▸ (cut_some e).2.2.1) fun e' => e' ▸ (cut_some e).2.2.2⟩
  intro c
  refine Classical.byContradiction fun n => ?_
  classical
  let l := P.filter fun s => decide (¬ Acc (Maker (cut p P)) s)
  have inl : ∀ {s}, s ∈ l ↔ s ∈ P ∧ ¬ Acc (Maker (cut p P)) s := fun {s} => by simp [l, List.mem_filter]
  have down : ∀ a, ¬ Acc (Maker (cut p P)) a → ∃ m, Maker p m a ∧ m ∈ l := fun a na => by
    obtain ⟨m, hm, nm⟩ : ∃ m, Maker (cut p P) m a ∧ ¬ Acc (Maker (cut p P)) m := Classical.byContradiction fun no => na ⟨_, fun m hm => Classical.byContradiction fun nm => no ⟨m, hm, nm⟩⟩
    exact ⟨m, (up hm).1, inl.2 ⟨(up hm).2, nm⟩⟩
  obtain ⟨m, _, hm⟩ := down c n
  obtain ⟨b, i⟩ := goes_round (R := Into p) into_trans l (fun e => by rw [e] at hm; cases hm) fun b hb => by
    obtain ⟨m, k, hm⟩ := down b (inl.1 hb).2; exact ⟨m, hm, .one k⟩
  exact nl b i
/-! ## 9. Three in a loop -/
def loop : Past (Fin 3) := fun c => some (c + 1, c + 2)
theorem three_leave_out : ¬ World loop (fun c d => c != d) ∧ ¬ ∃ g : Thing (Fin 4) → Fin 3, ∀ u v, From one [x, y] (made u v) → loop (g (made u v)) = some (g u, g v) := by
  refine ⟨fun w => ?_, fun ⟨g, h⟩ => ?_⟩
  · obtain ⟨c, e⟩ := w.all 1 0 (by decide); revert c; decide
  · have fx : From one [x, y] x := .there (.head _)
    have fy : From one [x, y] y := .there (.tail _ (.head _))
    have h1 := h _ _ (.made fx fy (by decide)); have h2 := h _ _ (.made fy fx (by decide))
    revert h1 h2; generalize g (made x y) = c; generalize g (made y x) = d; generalize g x = i; generalize g y = j
    revert c d i j; decide
end Audit29
#print axioms Audit29.xy_is_one
#print axioms Audit29.if_given_stays_given
#print axioms Audit29.few_make_all
#print axioms Audit29.row_is_a_world
#print axioms Audit29.tails_agree
#print axioms Audit29.no_list
#print axioms Audit29.none_is_least
#print axioms Audit29.mirror
#print axioms Audit29.all_from_two
#print axioms Audit29.nothing_finite_tells
#print axioms Audit29.cut_stops
#print axioms Audit29.three_leave_out
