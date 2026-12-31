/-
OneStart.lean -- what a start supplies. Lean 4.15.0 core only. No `sorry`. Imports OnlyThoseTwo and Now (From, depth).
Agent-written, Dec 30, 2026 (Maldacena session). Step 180. The order of comparisons is settled (step 176). So a start fixes everything that can be made of it: its world, `From F S`. What of the start goes into its world?
Let f give each start item of S a thing of another world (`put` carries it through everything made), so that f of two items are other just when the two are (`Alike`).
1. `alike_all`      then any two things of the world of S are other just when what f makes of them are. Otherness among the start items fixes all otherness.
2. `put_from`, `all_put`, `put_inj`: the world of S goes into the world made of the f's, onto it, and, if no f of a start item is itself built from the others (`Free`), no two things fall together.
3. `same_graph_same_world`: so two starts with the same otherness among their items have the same world, in whatever frames they stand. The names of the meanings do not matter, nor anything else.
4. `start_seen`     and the world shows its start: the start items are the things that were not made.
   `holds_a_copy`   a world holds a copy of another if the other's start items can be given distinct things of it, all of one depth, with the same otherness.
5. `every_pair_starts_it_all`: take any two others u and v in any world. What is made of them is a copy of the world of one x and one y. So that world is in every world in which anything is made, and it is in itself, once for
   each ordered pair of others.
6. `can_not_grow`   on one pair, being silent carries over (among things that are other to something). So no world from one x and one y holds a copy of a start in which a is silent to b, b to c, and a other to c.
7. `as_many`        a kind that is other to another kind there has as many things as one likes at every depth from some depth on.
   `holds_if_it_fits`, `fits_if_it_holds`: so a world holds a copy of the world of S just when the items of S can be given kinds of it with the same otherness (each item of S being other to some item).
8. `row_of_four`    if silence breaks somewhere among kinds that hang together, there are four kinds in a row, each other to the next only. So the row of four is the least start beyond one pair, as one x and one y is the least of all.
-/
import Now
namespace OneStart
open OnlyThoseTwo Thing Now
variable {M N : Type} (F : Frame M) (G : Frame N)
/-- f on the start items, carried through -/
def put (f : Thing M → Thing N) : Thing M → Thing N | start m i => f (start m i) | made u v => made (put f u) (put f v)
/-- S holds start items only -/
def Start (S : Rec M) : Prop := ∀ c ∈ S, ∃ m i, c = start m i
def Alike (S : Rec M) (f : Thing M → Thing N) : Prop := ∀ s ∈ S, ∀ t ∈ S, G.B (mean G (f s)) (mean G (f t)) = F.B (mean F s) (mean F t)
theorem put_start {S : Rec M} (st : Start S) {f : Thing M → Thing N} {s : Thing M} (h : s ∈ S) : put f s = f s := by obtain ⟨m, i, e⟩ := st s h; rw [e]; rfl
/-- **Otherness among the start items fixes all otherness.** -/
theorem alike_all {S : Rec M} (st : Start S) {f : Thing M → Thing N} (al : Alike F G S f) {u v : Thing M} (hu : From F S u) (hv : From F S v) : G.B (mean G (put f u)) (mean G (put f v)) = F.B (mean F u) (mean F v) := by
  have one : ∀ {u}, From F S u → ∀ t ∈ S, G.B (mean G (put f u)) (mean G (put f t)) = F.B (mean F u) (mean F t) := fun h => by
    induction h with
    | there h => intro t ht; rw [put_start st h, put_start st ht]; exact al _ h t ht
    | made _ _ _ ia ib => intro t ht; simp only [put, mean]; rw [B_add', B_add', ia t ht, ib t ht]
  induction hv with
  | there h => exact one hu _ h
  | made _ _ _ ia ib => simp only [put, mean]; rw [G.B_add, F.B_add, ia, ib]
theorem put_from {S : Rec M} (st : Start S) {f : Thing M → Thing N} (al : Alike F G S f) {c : Thing M} (h : From F S c) : From G (S.map f) (put f c) := by
  induction h with
  | there h => rw [put_start st h]; exact .there (List.mem_map_of_mem _ h)
  | made hu hv b iu iv => exact .made iu iv (by rw [alike_all F G st al hu hv]; exact b)
/-- everything made of the f's is met -/
theorem all_put {S : Rec M} (st : Start S) {f : Thing M → Thing N} (al : Alike F G S f) {d : Thing N} (h : From G (S.map f) d) : ∃ c, From F S c ∧ put f c = d := by
  induction h with
  | there h => obtain ⟨s, hs, e⟩ := List.mem_map.1 h; exact ⟨s, .there hs, by rw [put_start st hs]; exact e⟩
  | made _ _ b iu iv =>
    obtain ⟨u, hu, eu⟩ := iu; obtain ⟨v, hv, ev⟩ := iv
    exact ⟨.made u v, .made hu hv (by rw [← alike_all F G st al hu hv, eu, ev]; exact b), by show Thing.made _ _ = _; rw [eu, ev]⟩
/-- no f of a start item is built from the others, and f takes no two together -/
def Free (S : Rec M) (f : Thing M → Thing N) : Prop := (∀ s ∈ S, ∀ t ∈ S, f s = f t → s = t) ∧ ∀ s ∈ S, ∀ u v, From F S (made u v) → put f (made u v) ≠ f s
theorem put_inj {S : Rec M} (st : Start S) {f : Thing M → Thing N} (fr : Free F S f) {c d : Thing M} (hc : From F S c) (hd : From F S d) (e : put f c = put f d) : c = d := by
  induction hc generalizing d with
  | there h =>
    cases hd with
    | there k => rw [put_start st h, put_start st k] at e; exact fr.1 _ h _ k e
    | made hu hv b => rw [put_start st h] at e; exact absurd e.symm (fr.2 _ h _ _ (.made hu hv b))
  | @made u v hu hv b iu iv =>
    cases hd with
    | there k => rw [put_start st k] at e; exact absurd e (fr.2 _ k _ _ (.made hu hv b))
    | made hp hq _ => simp only [put] at e; injection e with e1 e2; rw [iu hp e1, iv hq e2]
/-- things of one and the same depth are never built from each other -/
theorem free_if_level {S : Rec M} {f : Thing M → Thing N} {n : Nat} (inj : ∀ s ∈ S, ∀ t ∈ S, f s = f t → s = t) (lev : ∀ s ∈ S, depth (f s) = n) (st : Start S) : Free F S f := by
  have deep : ∀ {c}, From F S c → n ≤ depth (put f c) := fun h => by
    induction h with
    | there h => rw [put_start st h, lev _ h]; exact Nat.le_refl _
    | made _ _ _ iu _ => exact Nat.le_succ_of_le (Nat.le_trans iu (Nat.le_max_left _ _))
  refine ⟨inj, fun s hs u v h e => ?_⟩
  cases h with
  | there h => obtain ⟨m, i, e⟩ := st _ h; injection e
  | made hu _ _ =>
    have a : depth (put f (made u v)) = n := by rw [e]; exact lev s hs
    have b : n + 1 ≤ depth (put f (made u v)) := Nat.succ_le_succ (Nat.le_trans (deep hu) (Nat.le_max_left _ _))
    rw [a] at b; exact absurd b (Nat.not_succ_le_self n)
/-- **Same otherness among the start items, same world.** -/
theorem same_graph_same_world {S : Rec M} (st : Start S) {f : Thing M → Thing N} (st' : Start (S.map f)) (al : Alike F G S f) (inj : ∀ s ∈ S, ∀ t ∈ S, f s = f t → s = t) :
    (∀ c, From F S c → From G (S.map f) (put f c)) ∧ (∀ d, From G (S.map f) d → ∃ c, From F S c ∧ put f c = d) ∧ (∀ c d, From F S c → From F S d → put f c = put f d → c = d) ∧
    ∀ u v, From F S u → From F S v → G.B (mean G (put f u)) (mean G (put f v)) = F.B (mean F u) (mean F v) :=
  ⟨fun _ => put_from F G st al, fun _ => all_put F G st al, fun _ _ hc hd => put_inj F st (free_if_level F (n := 0) inj (fun s hs => by obtain ⟨m, i, e⟩ := st' _ (List.mem_map_of_mem f hs); rw [e]; rfl) st) hc hd,
    fun _ _ => alike_all F G st al⟩
/-- **The world shows its start.** -/
theorem start_seen {S : Rec M} (st : Start S) {c : Thing M} (h : From F S c) : c ∈ S ↔ ¬ ∃ u v, c = made u v := by
  constructor
  · rintro hc ⟨u, v, e⟩; obtain ⟨m, i, e'⟩ := st c hc; rw [e] at e'; injection e'
  · intro no; cases h with
    | there h => exact h
    | made _ _ _ => exact absurd ⟨_, _, rfl⟩ no
/-- what is made of things of a world is in that world -/
theorem from_there {S T : Rec N} (h : ∀ d ∈ T, From G S d) {d : Thing N} (k : From G T d) : From G S d := by
  induction k with
  | there k => exact h _ k
  | made _ _ b iu iv => exact .made iu iv b
/-- **A copy of one world in another.** Give the start items of S distinct things of the world of T, all of one depth, with the same otherness. Then the world of S has a copy in the world of T. -/
theorem holds_a_copy {S : Rec M} {T : Rec N} (st : Start S) {f : Thing M → Thing N} {n : Nat} (there : ∀ s ∈ S, From G T (f s)) (al : Alike F G S f) (inj : ∀ s ∈ S, ∀ t ∈ S, f s = f t → s = t) (lev : ∀ s ∈ S, depth (f s) = n) :
    (∀ c, From F S c → From G T (put f c)) ∧ (∀ c d, From F S c → From F S d → put f c = put f d → c = d) ∧ ∀ u v, From F S u → From F S v → G.B (mean G (put f u)) (mean G (put f v)) = F.B (mean F u) (mean F v) :=
  ⟨fun _ h => from_there G (fun d hd => by obtain ⟨s, hs, e⟩ := List.mem_map.1 hd; rw [← e]; exact there s hs) (put_from F G st al h), fun _ _ hc hd => put_inj F st (free_if_level F inj lev st) hc hd, fun _ _ => alike_all F G st al⟩
/-- how many start items went in -/
def size : Thing M → Nat | start _ _ => 1 | made u v => size u + size v
theorem size_pos : ∀ c : Thing M, 0 < size c | start _ _ => Nat.one_pos | made u _ => Nat.lt_of_lt_of_le (size_pos u) (Nat.le_add_right _ _)
/-- x goes to u, y to v -/
def to (u v : Thing N) : Thing (Fin 4) → Thing N := fun c => match c with | start 1 _ => u | _ => v
/-- **Any two others start it all.** -/
theorem every_pair_starts_it_all {S : Rec N} {u v : Thing N} (hu : From G S u) (hv : From G S v) (b : G.B (mean G u) (mean G v) = true) :
    let p := put (to u v)
    (∀ c, From one [x, y] c → From G S (p c)) ∧ (∀ c d, From one [x, y] c → From one [x, y] d → p c = p d → c = d) ∧
    ∀ c d, From one [x, y] c → From one [x, y] d → G.B (mean G (p c)) (mean G (p d)) = one.B (mean one c) (mean one d) := by
  have st : Start [x, y] := fun c h => by
    rcases List.mem_cons.1 h with h | h
    · exact ⟨_, _, h⟩
    · exact ⟨_, _, List.mem_singleton.1 h⟩
  have two : ∀ c ∈ [x, y], c = x ∨ c = y := fun c h => (List.mem_cons.1 h).imp id List.mem_singleton.1
  have al : Alike one G [x, y] (to u v) := fun s hs t ht => by
    rcases two s hs with rfl | rfl <;> rcases two t ht with rfl | rfl
    · exact G.self _
    · exact b
    · show G.B (mean G v) (mean G u) = _; rw [G.symm]; exact b
    · exact G.self _
  have ne : u ≠ v := fun e => by rw [e, G.self] at b; exact absurd b (by decide)
  -- whatever is made of them is at least as large as both together
  have big : ∀ {c}, From one [x, y] c → c = x ∨ c = y ∨ size u + size v ≤ size (put (to u v) c) := fun h => by
    induction h with
    | there h => exact (two _ h).imp id .inl
    | @made p q _ _ o ip iq =>
      refine .inr (.inr ?_); show _ ≤ size (put (to u v) p) + size (put (to u v) q)
      rcases ip with rfl | rfl | ip
      · rcases iq with rfl | rfl | iq
        · exact absurd o (by decide)
        · exact Nat.le_refl _
        · exact Nat.le_trans iq (Nat.le_add_left _ _)
      · rcases iq with rfl | rfl | iq
        · exact Nat.le_of_eq (Nat.add_comm _ _)
        · exact absurd o (by decide)
        · exact Nat.le_trans iq (Nat.le_add_left _ _)
      · exact Nat.le_trans ip (Nat.le_add_right _ _)
  have fr : Free one [x, y] (to u v) := by
    refine ⟨fun s hs t ht e => ?_, fun s hs p q h e => ?_⟩
    · rcases two s hs with rfl | rfl <;> rcases two t ht with rfl | rfl
      · rfl
      · exact absurd e ne
      · exact absurd e.symm ne
      · rfl
    · have l := ((big h).resolve_left (fun k => by injection k)).resolve_left (fun k => by injection k)
      rw [e] at l
      rcases two s hs with rfl | rfl
      · exact absurd l (Nat.not_le_of_lt (Nat.lt_add_of_pos_right (size_pos v)))
      · exact absurd l (Nat.not_le_of_lt (Nat.lt_add_of_pos_left (size_pos u)))
  refine ⟨fun c h => from_there G (fun d hd => ?_) (put_from one G st al h), fun c d hc hd => put_inj one st fr hc hd, fun c d => alike_all one G st al⟩
  obtain ⟨s, hs, e⟩ := List.mem_map.1 hd
  rcases two s hs with rfl | rfl
  · rw [← e]; exact hu
  · rw [← e]; exact hv
/-- **One pair stays one pair.** On it, among things that are other to something, being silent carries over. -/
theorem can_not_grow {S : Rec M} {f : Thing M → Thing (Fin 4)} (al : Alike F one S f) {a b c : Thing M} (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ S) (d : ∃ e ∈ S, F.B (mean F b) (mean F e) = true)
    (ab : F.B (mean F a) (mean F b) = false) (bc : F.B (mean F b) (mean F c) = false) : F.B (mean F a) (mean F c) = false := by
  obtain ⟨e, he, be⟩ := d
  rw [← al a ha b hb] at ab; rw [← al b hb c hc] at bc; rw [← al b hb e he] at be; rw [← al a ha c hc]
  revert ab bc be; generalize mean one (f a) = p; generalize mean one (f b) = q; generalize mean one (f c) = r; generalize mean one (f e) = s
  revert p q r s; decide
/-! ## Every kind at every late depth -/
/-- N distinct things of kind m, all just d deep, in the world of T -/
def Many (T : Rec N) (m : N) (d k : Nat) : Prop := ∃ l : List (Thing N), l.Nodup ∧ k ≤ l.length ∧ ∀ c ∈ l, From G T c ∧ mean G c = m ∧ depth c = d
/-- m is a kind of the world of T -/
def Kind (T : Rec N) (m : N) : Prop := ∃ c, From G T c ∧ mean G c = m
theorem deeper {c p : Thing N} (h : depth p ≤ depth c) : depth (made c p) = depth c + 1 ∧ depth (made p c) = depth c + 1 :=
  ⟨by show max _ _ + 1 = _; rw [Nat.max_eq_left h], by show max _ _ + 1 = _; rw [Nat.max_eq_right h]⟩
/-- one more beat, twice as many: each of them with p, and p with each of them -/
theorem twice {T : Rec N} {m n : N} {p : Thing N} (hp : From G T p) (e : mean G p = n) (o : G.B m n = true) {d k : Nat} (dp : depth p ≤ d) (h : Many G T m d k) : Many G T (G.add m n) (d+1) (2 * k) := by
  obtain ⟨l, nd, len, all⟩ := h
  have ne : ∀ c ∈ l, c ≠ p := fun c hc q => by have := (all c hc).2.1; rw [q, e] at this; rw [this, G.self] at o; exact absurd o (by decide)
  refine ⟨l.map (fun c => made c p) ++ l.map (fun c => made p c), ?_, ?_, fun c hc => ?_⟩
  · refine List.pairwise_append.2 ⟨?_, ?_, ?_⟩
    · exact List.Pairwise.map _ (fun a b h q => h (by injection q)) nd
    · exact List.Pairwise.map _ (fun a b h q => h (by injection q)) nd
    · intro c h1 c' h2 same
      obtain ⟨a, ha, q⟩ := List.mem_map.1 h1; obtain ⟨b, _, q'⟩ := List.mem_map.1 h2
      rw [← q, ← q'] at same; injection same with q1 q2; exact ne a ha q1
  · rw [List.length_append, List.length_map, List.length_map, ← Nat.two_mul]; exact Nat.mul_le_mul_left 2 len
  · rcases List.mem_append.1 hc with h | h
    · obtain ⟨a, ha, q⟩ := List.mem_map.1 h; obtain ⟨f, k, dd⟩ := all a ha; rw [← q]
      exact ⟨.made f hp (by rw [k, e]; exact o), by show G.add _ _ = _; rw [k, e], by rw [(deeper (by rw [dd]; exact dp)).1, dd]⟩
    · obtain ⟨a, ha, q⟩ := List.mem_map.1 h; obtain ⟨f, k, dd⟩ := all a ha; rw [← q]
      exact ⟨.made hp f (by rw [k, e, G.symm]; exact o), by show G.add _ _ = _; rw [k, e, G.comm], by rw [(deeper (by rw [dd]; exact dp)).2, dd]⟩
theorem fewer {T : Rec N} {m : N} {d k j : Nat} (h : Many G T m d k) (l : j ≤ k) : Many G T m d j := by obtain ⟨a, b, c, e⟩ := h; exact ⟨a, b, Nat.le_trans l c, e⟩
/-- **As many as one likes, at every depth from some depth on.** For a kind that is other to another kind there. -/
theorem as_many {T : Rec N} {m n : N} (hm : Kind G T m) (hn : Kind G T n) (o : G.B m n = true) : ∀ k, ∃ D, ∀ d, D ≤ d → Many G T m d (2 ^ k) := by
  obtain ⟨p, fp, ep⟩ := hm; obtain ⟨q, fq, eq⟩ := hn
  -- the three kinds go round: r is made of p and q
  have fr : From G T (made p q) := .made fp fq (by rw [ep, eq]; exact o)
  have er : mean G (made p q) = G.add m n := by show G.add _ _ = _; rw [ep, eq]
  have o1 : G.B m (G.add m n) = true := by rw [G.B_add, G.self, o]; rfl
  have o2 : G.B n (G.add m n) = true := by rw [G.B_add, G.self, G.symm, o]; rfl
  have nm : G.add n (G.add m n) = m := by rw [G.comm n]; exact G.back m n
  have mm : G.add m (G.add m n) = n := by rw [G.comm m n, G.comm m]; exact G.back n m
  have rm : G.add (G.add m n) m = n := by rw [G.comm]; exact mm
  have rn : G.add (G.add m n) n = m := G.back m n
  let D := depth (made p q)
  have dp : depth p ≤ D := Nat.le_succ_of_le (Nat.le_max_left _ _)
  have dq : depth q ≤ D := Nat.le_succ_of_le (Nat.le_max_right _ _)
  -- all three at one depth: all three at the next, twice as many
  have all_next : ∀ d k, D ≤ d → Many G T m d k ∧ Many G T n d k ∧ Many G T (G.add m n) d k → Many G T m (d+1) (2*k) ∧ Many G T n (d+1) (2*k) ∧ Many G T (G.add m n) (d+1) (2*k) := by
    rintro d k h ⟨a, b, _⟩
    refine ⟨?_, ?_, twice G fq eq o (Nat.le_trans dq h) a⟩
    · have := twice G fr er o2 h b; rwa [nm] at this
    · have := twice G fr er o1 h a; rwa [mm] at this
  have base : Many G T m (D+2) 1 ∧ Many G T n (D+2) 1 ∧ Many G T (G.add m n) (D+2) 1 := by
    have r0 : Many G T (G.add m n) D 1 := ⟨[made p q], List.nodup_cons.2 ⟨List.not_mem_nil _, List.nodup_nil⟩, Nat.le_refl _, fun c h => by rw [List.mem_singleton.1 h]; exact ⟨fr, er, rfl⟩⟩
    have m1 : Many G T m (D+1) 2 := by have := twice G fq eq (by rw [G.symm]; exact o2) dq r0; rwa [rn] at this
    have n1 : Many G T n (D+1) 2 := by have := twice G fp ep (by rw [G.symm]; exact o1) dp r0; rwa [rm] at this
    have l : ∀ {x : Nat}, x ≤ D → x ≤ D + 1 := Nat.le_succ_of_le
    refine ⟨?_, ?_, fewer G (twice G fq eq o (l dq) m1) (by decide)⟩
    · have := twice G fr er o2 (l (Nat.le_refl D)) n1; rw [nm] at this; exact fewer G this (by decide)
    · have := twice G fr er o1 (l (Nat.le_refl D)) m1; rw [mm] at this; exact fewer G this (by decide)
  have three : ∀ k d, D + 2 + k ≤ d → Many G T m d (2^k) ∧ Many G T n d (2^k) ∧ Many G T (G.add m n) d (2^k) := by
    intro k; induction k with
    | zero =>
      intro d h
      obtain ⟨j, e⟩ := Nat.le.dest h
      rw [← e]; clear e h; induction j with
      | zero => exact base
      | succ j ih => have ⟨a, b, c⟩ := all_next _ _ (by omega) ih; exact ⟨fewer G a (by decide), fewer G b (by decide), fewer G c (by decide)⟩
    | succ k ih =>
      intro d h
      cases d with
      | zero => omega
      | succ d => have := all_next d _ (by omega) (ih d (by omega)); rw [Nat.pow_succ, Nat.mul_comm]; exact this
  exact fun k => ⟨D + 2 + k, fun d h => (three k d h).1⟩
theorem small : ∀ n : Nat, n < 2 ^ n | 0 => by decide | n + 1 => by have := small n; rw [Nat.pow_succ]; omega
theorem no_longer {α : Type} : ∀ {l l' : List α}, l.Nodup → (∀ c ∈ l, c ∈ l') → l.length ≤ l'.length
  | [], _, _, _ => Nat.zero_le _
  | a :: l, l', nd, h => by
    obtain ⟨s, t, e⟩ := List.append_of_mem (h a (.head _))
    have nd := List.nodup_cons.1 nd
    have := no_longer (l' := s ++ t) nd.2 fun c hc => by
      have := h c (.tail _ hc); rw [e] at this
      rcases List.mem_append.1 this with k | k
      · exact List.mem_append.2 (.inl k)
      · rcases List.mem_cons.1 k with k | k
        · exact absurd (k ▸ hc) nd.1
        · exact List.mem_append.2 (.inr k)
    rw [e]; simp only [List.length_append, List.length_cons] at this ⊢; omega
/-- **Which world holds a copy of which.** Let each start item of S have another that is other to it. If the items can be given kinds of the world of T with the same otherness, the world of T holds a copy of the world of S. (The other way is plain: a copy gives such kinds.) -/
theorem holds_if_it_fits {S : Rec M} {T : Rec N} (st : Start S) (link : ∀ s ∈ S, ∃ t ∈ S, F.B (mean F s) (mean F t) = true) (g : Thing M → N) (kind : ∀ s ∈ S, Kind G T (g s))
    (fits : ∀ s ∈ S, ∀ t ∈ S, G.B (g s) (g t) = F.B (mean F s) (mean F t)) :
    ∃ p : Thing M → Thing N, (∀ c, From F S c → From G T (p c)) ∧ (∀ c d, From F S c → From F S d → p c = p d → c = d) ∧ (∀ u v, From F S u → From F S v → G.B (mean G (p u)) (mean G (p v)) = F.B (mean F u) (mean F v)) ∧
      ∀ u v, p (made u v) = made (p u) (p v) := by
  classical
  -- one depth for all items of a part of S
  have level : ∀ k, ∀ S' : Rec M, (∀ s ∈ S', s ∈ S) → ∃ D, ∀ s ∈ S', ∀ d, D ≤ d → Many G T (g s) d (2^k) := by
    intro k S'; induction S' with
    | nil => exact fun _ => ⟨0, fun _ h => absurd h (List.not_mem_nil _)⟩
    | cons a S' ih =>
      intro sub
      obtain ⟨D, hD⟩ := ih fun s h => sub s (.tail _ h)
      obtain ⟨t, ht, o⟩ := link a (sub a (.head _))
      obtain ⟨E, hE⟩ := as_many G (kind a (sub a (.head _))) (kind t ht) (by rw [fits a (sub a (.head _)) t ht]; exact o) k
      refine ⟨D + E, fun s h d l => ?_⟩
      rcases List.mem_cons.1 h with h | h
      · rw [h]; exact hE d (by omega)
      · exact hD s h d (by omega)
  obtain ⟨D, hD⟩ := level S.length S fun _ h => h
  -- choose, one after the other, things not chosen before
  have pick : ∀ S' : Rec M, (∀ s ∈ S', s ∈ S) → S'.length ≤ S.length → ∃ f : Thing M → Thing N, (∀ s ∈ S', From G T (f s) ∧ mean G (f s) = g s ∧ depth (f s) = D) ∧ ∀ s ∈ S', ∀ t ∈ S', f s = f t → s = t := by
    intro S'; induction S' with
    | nil => exact fun _ _ => ⟨fun s => .start (g s) 0, fun _ h => absurd h (List.not_mem_nil _), fun _ h => absurd h (List.not_mem_nil _)⟩
    | cons a S' ih =>
      intro sub len
      obtain ⟨f, hf, inj⟩ := ih (fun s h => sub s (.tail _ h)) (Nat.le_of_succ_le len)
      rcases Classical.em (a ∈ S') with h | h
      · have all : ∀ s ∈ a :: S', s ∈ S' := fun s k => (List.mem_cons.1 k).elim (fun e => e ▸ h) id
        exact ⟨f, fun s k => hf s (all s k), fun s k t k' => inj s (all s k) t (all t k')⟩
      · obtain ⟨l, nd, ll, hl⟩ := hD a (sub a (.head _)) D (Nat.le_refl D)
        have : ∃ c ∈ l, c ∉ S'.map f := Classical.byContradiction fun no => by
          have := no_longer (l' := S'.map f) nd fun c hc => Classical.byContradiction fun k => no ⟨c, hc, k⟩
          rw [List.length_map] at this
          have a1 : S.length < 2 ^ S.length := small _
          have a2 : S'.length + 1 ≤ S.length := len
          omega
        obtain ⟨c, hc, new⟩ := this
        have ne : ∀ s ∈ S', s ≠ a := fun s k e => h (e ▸ k)
        let f' : Thing M → Thing N := fun s => if s = a then c else f s
        have fa : f' a = c := if_pos rfl
        have fs : ∀ s ∈ S', f' s = f s := fun s k => if_neg (ne s k)
        have old : ∀ s ∈ S', f s ≠ c := fun s k e => new (List.mem_map.2 ⟨s, k, e⟩)
        refine ⟨f', fun s k => ?_, fun s k t k' e => ?_⟩
        · rcases List.mem_cons.1 k with k | k
          · rw [k, fa]; exact hl c hc
          · rw [fs s k]; exact hf s k
        · rcases List.mem_cons.1 k with k | k <;> rcases List.mem_cons.1 k' with k' | k'
          · rw [k, k']
          · rw [k, fa, fs t k'] at e; exact absurd e.symm (old t k')
          · rw [k', fa, fs s k] at e; exact absurd e (old s k)
          · rw [fs s k, fs t k'] at e; exact inj s k t k' e
  obtain ⟨f, hf, inj⟩ := pick S (fun _ h => h) (Nat.le_refl _)
  have al : Alike F G S f := fun s hs t ht => by rw [(hf s hs).2.1, (hf t ht).2.1]; exact fits s hs t ht
  obtain ⟨a, b, c⟩ := holds_a_copy F G st (fun s hs => (hf s hs).1) al inj (fun s hs => (hf s hs).2.2)
  exact ⟨put f, a, b, c, fun _ _ => rfl⟩
/-- and a copy gives such kinds -/
theorem fits_if_it_holds {S : Rec M} {T : Rec N} {p : Thing M → Thing N} (inside : ∀ c, From F S c → From G T (p c)) (same : ∀ u v, From F S u → From F S v → G.B (mean G (p u)) (mean G (p v)) = F.B (mean F u) (mean F v)) :
    (∀ s ∈ S, Kind G T (mean G (p s))) ∧ ∀ s ∈ S, ∀ t ∈ S, G.B (mean G (p s)) (mean G (p t)) = F.B (mean F s) (mean F t) :=
  ⟨fun s hs => ⟨p s, inside s (.there hs), rfl⟩, fun s hs t ht => same s t (.there hs) (.there ht)⟩
/-! ## Beyond one pair -/
theorem Kind.add {T : Rec N} {m n : N} (hm : Kind G T m) (hn : Kind G T n) (o : G.B m n = true) : Kind G T (G.add m n) := by
  obtain ⟨p, fp, ep⟩ := hm; obtain ⟨q, fq, eq⟩ := hn
  exact ⟨made p q, .made fp fq (by rw [ep, eq]; exact o), by show G.add _ _ = _; rw [ep, eq]⟩
/-- the kinds of the world of T hang together: any two are joined by a chain of others -/
inductive Chain (T : Rec N) (m : N) : N → Prop
  | here : Chain T m m
  | on {k n : N} : Chain T m k → Kind G T k → Kind G T n → G.B k n = true → Chain T m n
/-- silence breaks: a silent to b, b to c, a other to c -/
def Breaks (T : Rec N) : Prop := ∃ a b c, Kind G T a ∧ Kind G T b ∧ Kind G T c ∧ G.B a b = false ∧ G.B b c = false ∧ G.B a c = true
/-- then it breaks among the others of one kind -/
theorem breaks_at {T : Rec N} (hang : ∀ m n, Kind G T m → Kind G T n → Chain G T m n) (br : Breaks G T) :
    ∃ h a b c, Kind G T h ∧ Kind G T a ∧ Kind G T b ∧ Kind G T c ∧ G.B a h = true ∧ G.B b h = true ∧ G.B c h = true ∧ G.B a b = false ∧ G.B b c = false ∧ G.B a c = true := by
  obtain ⟨a, b, c, ka, kb, kc, ab, bc, ac⟩ := br
  apply Classical.byContradiction; intro no
  have no' : ∀ h w, Kind G T h → Kind G T w → G.B a h = true → G.B w h = true → G.B c h = true → G.B a w = false → G.B w c = false → False := fun h w kh kw x y z u v => no ⟨h, a, w, c, kh, ka, kw, kc, x, y, z, u, v, ac⟩
  -- whatever is joined to a is other to a or to c
  have near : ∀ m, Chain G T a m → G.B a m = true ∨ G.B m c = true := fun m ch => by
    induction ch with
    | here => exact .inr ac
    | @on k n _ kk kn o ih =>
      apply Classical.byContradiction; intro q
      have an : G.B a n = false := by cases h : G.B a n; rfl; exact absurd (.inl h) q
      have nc : G.B n c = false := by cases h : G.B n c; rfl; exact absurd (.inr h) q
      cases ak : G.B a k with
      | true =>
        cases kc' : G.B k c with
        | true => exact no' k n kk kn ak (by rw [G.symm]; exact o) (by rw [G.symm]; exact kc') an nc
        | false => exact no' (G.add k a) n (Kind.add G kk ka (by rw [G.symm]; exact ak)) kn (by rw [G.B_add, ak, G.self]; rfl) (by rw [G.B_add, G.symm n k, o, G.symm n a, an]; rfl) (by rw [G.B_add, G.symm c k, kc', G.symm c a, ac]; rfl) an nc
      | false =>
        have kc' : G.B k c = true := ih.resolve_left (by rw [ak]; decide)
        exact no' (G.add k c) n (Kind.add G kk kc kc') kn (by rw [G.B_add, ak, ac]; rfl) (by rw [G.B_add, G.symm n k, o, nc]; rfl) (by rw [G.B_add, G.symm c k, kc', G.self]; rfl) an nc
  rcases near b (hang a b ka kb) with h | h
  · rw [ab] at h; exact absurd h (by decide)
  · rw [bc] at h; exact absurd h (by decide)
/-- **The least start beyond one pair is a row of four.** If silence breaks somewhere, there are four kinds p, q, r, s, each other to the next and silent to the rest. With `holds_if_it_fits`: such a world holds a copy of the world of a row of four. -/
theorem row_of_four {T : Rec N} (hang : ∀ m n, Kind G T m → Kind G T n → Chain G T m n) (br : Breaks G T) :
    ∃ p q r s, Kind G T p ∧ Kind G T q ∧ Kind G T r ∧ Kind G T s ∧ G.B p q = true ∧ G.B q r = true ∧ G.B r s = true ∧ G.B p r = false ∧ G.B q s = false ∧ G.B p s = false := by
  obtain ⟨h, a, b, c, kh, ka, kb, kc, ah, bh, ch, ab, bc, ac⟩ := breaks_at G hang br
  refine ⟨b, G.add h a, a, c, kb, Kind.add G kh ka (by rw [G.symm]; exact ah), ka, kc, ?_, ?_, ac, by rw [G.symm]; exact ab, ?_, bc⟩
  · rw [G.B_add, bh, G.symm b a, ab]; rfl
  · rw [B_add', G.symm h a, ah, G.self]; rfl
  · rw [B_add', G.symm h c, ch, ac]; rfl
#print axioms alike_all
#print axioms same_graph_same_world
#print axioms start_seen
#print axioms holds_a_copy
#print axioms every_pair_starts_it_all
#print axioms can_not_grow
#print axioms as_many
#print axioms holds_if_it_fits
#print axioms fits_if_it_holds
#print axioms row_of_four
end OneStart
