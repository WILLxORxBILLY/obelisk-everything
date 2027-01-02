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
#print axioms alike_all
#print axioms same_graph_same_world
#print axioms start_seen
#print axioms holds_a_copy
#print axioms every_pair_starts_it_all
#print axioms can_not_grow
end OneStart
