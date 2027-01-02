/-
Least.lean -- the least of all worlds, those with no beginning included. Lean 4.15.0 core only. No `sorry`. Imports Audit28 (and with it First, OneStart).
`Audit28.no_beginning` shows a world in which nothing is given and every rule is obeyed. So the rules alone do not ask for a start; the word "finite" does (D3, F11, F20). This file does not use that word.
A `World`: each thing is given or was made of two others; comparison adds up; each two others make a thing ("Yes, all of it"). Pasts may go back without end. `Into`: went into the making of.
1. `copies`             take any two others a and b in any world. What is made of them follows the world of one x and one y, step for step, with the same otherness.
2. `no_two_fall_together`   and if nothing went into its own making, it is a true copy: no two things fall together.
3. `never_stops`        where nothing is given, no past ever stops.
4. `no_way_back`        a world in which some past never stops has no copy in any world made from a start, not even one in which things fall together.
5. `least_of_all`       so the world of one x and one y is in every world in which two are other and nothing went into its own making; and no world with a past that never stops is in it.
-/
import Audit28
namespace Least
open OnlyThoseTwo Thing Now First
variable {W : Type} {p : Past W} {B : W → W → Bool}
structure World (p : Past W) (B : W → W → Bool) : Prop where
  full : Audit28.Full p B
  all : ∀ u v, B u v = true → ∃ c, p c = some (u, v)
/-- a went into the making of c -/
inductive Into (p : Past W) : W → W → Prop
  | one {a c : W} : Maker p a c → Into p a c
  | more {a b c : W} : Into p a b → Maker p b c → Into p a c
/-- x goes to a, y to b, and what is made to what is made there -/
noncomputable def go (p : Past W) (a b : W) : Thing (Fin 4) → W
  | start m _ => if m = 1 then a else b
  | made u v => @dite _ (∃ c, p c = some (go p a b u, go p a b v)) (Classical.propDecidable _) (fun h => Classical.choose h) (fun _ => a)
theorem go_made (w : World p B) {a b : W} {u v : Thing (Fin 4)} (o : B (go p a b u) (go p a b v) = true) : p (go p a b (made u v)) = some (go p a b u, go p a b v) := by
  have h := w.all _ _ o
  have e : go p a b (made u v) = Classical.choose h := by rw [go]; exact dif_pos h
  rw [e]; exact Classical.choose_spec h
theorem x_or_y {c : Thing (Fin 4)} (h : c ∈ [x, y]) : c = x ∨ c = y := (List.mem_cons.1 h).imp id List.mem_singleton.1
/-- **Step for step.** -/
theorem copies (w : World p B) {a b : W} (o : B a b = true) : ∀ n c d, OneStart.size c + OneStart.size d ≤ n → From one [x, y] c → From one [x, y] d → B (go p a b c) (go p a b d) = one.B (mean one c) (mean one d) := by
  have r := w.full.rules
  intro n; induction n with
  | zero => intro c d l; exact absurd (Nat.lt_of_lt_of_le (Nat.add_pos_left (OneStart.size_pos c) _) l) (Nat.lt_irrefl _)
  | succ n ih =>
    have left : ∀ u v d, OneStart.size (made u v) + OneStart.size d ≤ n + 1 → From one [x, y] (made u v) → From one [x, y] d → B (go p a b (made u v)) (go p a b d) = one.B (mean one (made u v)) (mean one d) := by
      intro u v d l h hd
      cases h with
      | there h => rcases x_or_y h with h | h <;> cases h
      | made hu hv b' =>
        have pu := OneStart.size_pos u; have pv := OneStart.size_pos v; have pd := OneStart.size_pos d
        have l : OneStart.size u + OneStart.size v + OneStart.size d ≤ n + 1 := l
        have uv := (ih u v (by omega) hu hv).trans b'
        rw [r.adds _ _ _ (go_made w uv), ih u d (by omega) hu hd, ih v d (by omega) hv hd]
        simp only [mean]; rw [one.symm (one.add _ _), one.B_add, one.symm (mean one d), one.symm (mean one d)]
    intro c d l hc hd
    cases c with
    | made u v => exact left u v d l hc hd
    | start m i => cases d with
      | made u v => rw [r.symm, one.symm]; exact left u v _ (by rw [Nat.add_comm]; exact l) hd hc
      | start m' i' =>
        have hc : (start m i : Thing (Fin 4)) = x ∨ start m i = y := by cases hc with | there h => exact x_or_y h
        have hd : (start m' i' : Thing (Fin 4)) = x ∨ start m' i' = y := by cases hd with | there h => exact x_or_y h
        rcases hc with e | e <;> rcases hd with e' | e' <;> rw [e, e']
        · exact r.self a
        · exact o
        · exact (r.symm b a).trans o
        · exact r.self b
theorem same (w : World p B) {a b : W} (o : B a b = true) {c d : Thing (Fin 4)} (hc : From one [x, y] c) (hd : From one [x, y] d) : B (go p a b c) (go p a b d) = one.B (mean one c) (mean one d) := copies w o _ c d (Nat.le_refl _) hc hd
theorem made_there (w : World p B) {a b : W} (o : B a b = true) {u v : Thing (Fin 4)} (h : From one [x, y] (made u v)) : From one [x, y] u ∧ From one [x, y] v ∧ one.B (mean one u) (mean one v) = true ∧ p (go p a b (made u v)) = some (go p a b u, go p a b v) := by
  cases h with
  | there h => rcases x_or_y h with h | h <;> cases h
  | made hu hv b' => exact ⟨hu, hv, b', go_made w ((same w o hu hv).trans b')⟩
theorem in_into (w : World p B) {a b : W} (o : B a b = true) {d c : Thing (Fin 4)} (i : Order.In d c) : From one [x, y] c → Into p (go p a b d) (go p a b c) := by
  induction i with
  | left => exact fun h => .one ⟨_, _, (made_there w o h).2.2.2, .inl rfl⟩
  | right => exact fun h => .one ⟨_, _, (made_there w o h).2.2.2, .inr rfl⟩
  | goL _ ih => exact fun h => .more (ih (made_there w o h).1) ⟨_, _, (made_there w o h).2.2.2, .inl rfl⟩
  | goR _ ih => exact fun h => .more (ih (made_there w o h).2.1) ⟨_, _, (made_there w o h).2.2.2, .inr rfl⟩
/-- both x and y went into everything made -/
theorem both_in {u v : Thing (Fin 4)} (hu : From one [x, y] u) (hv : From one [x, y] v) (b : one.B (mean one u) (mean one v) = true) : Order.In x (made u v) ∧ Order.In y (made u v) := by
  obtain ⟨s, hs, t, ht, is, it, o⟩ := two_given_others one hu hv b
  rcases x_or_y hs with rfl | rfl <;> rcases x_or_y ht with rfl | rfl
  · exact absurd o (by decide)
  · exact ⟨is, it⟩
  · exact ⟨it, is⟩
  · exact absurd o (by decide)
/-- **A true copy,** if nothing went into its own making. -/
theorem no_two_fall_together (w : World p B) {a b : W} (o : B a b = true) (nl : ∀ c, ¬ Into p c c) : ∀ c d, From one [x, y] c → From one [x, y] d → go p a b c = go p a b d → c = d := by
  have ends : ∀ s ∈ [x, y], ∀ u v, From one [x, y] (made u v) → go p a b s ≠ go p a b (made u v) := fun s hs u v h e => by
    obtain ⟨hu, hv, b', _⟩ := made_there w o h
    have i := both_in hu hv b'
    rcases x_or_y hs with rfl | rfl
    · have := in_into w o i.1 h; rw [← e] at this; exact nl _ this
    · have := in_into w o i.2 h; rw [← e] at this; exact nl _ this
  intro c; induction c with
  | start m i =>
    intro d hc hd e
    have hs : (start m i : Thing (Fin 4)) ∈ [x, y] := by cases hc with | there h => exact h
    cases d with
    | made u v => exact absurd e (ends _ hs u v hd)
    | start m' i' =>
      have ht : (start m' i' : Thing (Fin 4)) ∈ [x, y] := by cases hd with | there h => exact h
      have k := same w o hc hd; rw [e, w.full.rules.self] at k
      rcases x_or_y hs with h | h <;> rcases x_or_y ht with h' | h' <;> rw [h, h'] at k ⊢ <;> exact absurd k (by decide)
  | made u v iu iv =>
    intro d hc hd e
    cases d with
    | start m' i' => exact absurd e.symm (ends _ (by cases hd with | there h => exact h) u v hc)
    | made u' v' =>
      obtain ⟨hu, hv, _, h⟩ := made_there w o hc; obtain ⟨hu', hv', _, h'⟩ := made_there w o hd
      rw [e, h'] at h; injection h with h; injection h with h1 h2
      rw [iu _ hu hu' h1.symm, iv _ hv hv' h2.symm]
/-- **Where nothing is given, no past ever stops.** -/
theorem never_stops (all : ∀ c, p c ≠ none) : ∀ c, ¬ Acc (Maker p) c := fun c h => by
  induction h with
  | intro c _ ih => cases e : p c with
    | none => exact all c e
    | some m => exact ih _ ⟨_, _, e, .inl rfl⟩
/-- **No way back.** If the things of a world go to written-out things, each made thing to what its makers go to, every past stops. -/
theorem no_way_back {M : Type} {g : W → Thing M} (k : ∀ c u v, p c = some (u, v) → g c = made (g u) (g v)) : ∀ c, Acc (Maker p) c := by
  have : ∀ n c, depth (g c) < n → Acc (Maker p) c := fun n => by
    induction n with
    | zero => exact fun _ h => absurd h (Nat.not_lt_zero _)
    | succ n ih =>
      refine fun c h => ⟨c, fun a m => ih a ?_⟩
      obtain ⟨u, v, e, m⟩ := m
      rw [k c u v e] at h
      have l := Nat.le_of_lt_succ h
      rcases m with rfl | rfl
      · exact Nat.lt_of_lt_of_le (Nat.lt_succ_of_le (Nat.le_max_left _ _)) l
      · exact Nat.lt_of_lt_of_le (Nat.lt_succ_of_le (Nat.le_max_right _ _)) l
  exact fun c => this _ c (Nat.lt_succ_self _)
/-- **The least of all worlds.** Take any world, with or without a beginning, in which two are other and nothing went into its own making. It holds a copy of the world of one x and one y. And if some past in it never stops, it has no copy in that world. -/
theorem least_of_all (w : World p B) {a b : W} (o : B a b = true) (nl : ∀ c, ¬ Into p c c) :
    (∃ f : Thing (Fin 4) → W, (∀ u v, From one [x, y] (made u v) → p (f (made u v)) = some (f u, f v)) ∧ (∀ c d, From one [x, y] c → From one [x, y] d → f c = f d → c = d) ∧
      ∀ c d, From one [x, y] c → From one [x, y] d → B (f c) (f d) = one.B (mean one c) (mean one d)) ∧
    ((∃ c, ¬ Acc (Maker p) c) → ¬ ∃ g : W → Thing (Fin 4), ∀ c u v, p c = some (u, v) → g c = made (g u) (g v)) :=
  ⟨⟨go p a b, fun _ _ h => (made_there w o h).2.2.2, no_two_fall_together w o nl, fun _ _ => same w o⟩, fun ⟨c, h⟩ ⟨_, k⟩ => h (no_way_back k c)⟩
/-- it is not empty talk: the world with no beginning of `Audit28` is such a world -/
theorem there_is_one : World (fun c => some (Audit28.makers c)) Audit28.other ∧ (∀ c, ¬ Into (fun c => some (Audit28.makers c)) c c) ∧ ∀ c, ¬ Acc (Maker fun c => some (Audit28.makers c)) c := by
  obtain ⟨f, al, _, t, _⟩ := Audit28.no_beginning
  refine ⟨⟨f, fun u v h => ?_⟩, fun c h => ?_, never_stops fun c h => by cases h⟩
  · obtain ⟨c, e⟩ := al u v h; exact ⟨c, congrArg some e⟩
  · have one : ∀ {a c}, Maker (fun c => some (Audit28.makers c)) a c → Audit28.time a.1 < Audit28.time c.1 := fun {a c} ⟨u, v, e, m⟩ => by
      have e : Audit28.makers c = (u, v) := Option.some.inj e
      have := t c; rw [e] at this
      rcases m with rfl | rfl
      · exact this.1
      · exact this.2
    have lt : ∀ {a c}, Into (fun c => some (Audit28.makers c)) a c → Audit28.time a.1 < Audit28.time c.1 := fun h => by
      induction h with
      | one m => exact one m
      | more _ m ih => exact Int.lt_trans ih (one m)
    exact Int.lt_irrefl _ (lt h)
#print axioms copies
#print axioms no_two_fall_together
#print axioms never_stops
#print axioms no_way_back
#print axioms least_of_all
#print axioms there_is_one
end Least
