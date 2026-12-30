/-
When.lean -- how long two things wait. Lean 4.15.0 core only. No `sorry`. Imports Now (Lincoln session) and OnlyThoseTwo.
Agent-written, Dec 30, 2026 (Maldacena session). Step 172. Billy, Dec 30, on everything that can be compared getting compared sooner or later: "Yes, all of it", and,
told that a chance below 1 allows runs in which something waits for ever: "Always". So: in every run.
Billy has NOT been asked whether how long two things wait looks at those two only. This file says what follows if it does, and that something else can follow if it does not.
1. `one_wait`: a wait that looks at the two only, reads meanings and names nothing is one and the same for any two others, in every record.
2. `only_rounds`: so, if no wait is for ever, there is one number k, and each thing comes at (k + 1) times its depth. Those are rounds, on a clock that may be slower.
3. `none_may_wait`: the same with choice or chance. Let "u and v may be put off now" look at the two only, read meanings and name nothing. If no run leaves anything out, then nothing may be
   put off at all. It is enough to ask it of runs that put off one comparison at a time. `then_rounds`: so every run is the run of rounds, beat by beat.
4. `a_sweep_comes`: with chance and even odds, but how many go left free: from every record some run comes to a point where all that is ready goes at once.
5. `without_two`: without "looks at the two only" there is more. A rule that puts off a comparison while its first maker is the only one of its kind, and the second is not, reads meanings,
   names nothing and leaves nothing out in any run from one x and one y. It is not rounds.
-/
import Now
namespace When
open OnlyThoseTwo Thing Now
variable {M : Type} (F : Frame M)
/-! ## 1. A wait -/
/-- how many beats u and v wait once both are there; `none` is for ever. It may be told the record. -/
abbrev Wait (M : Type) := Rec M → Thing M → Thing M → Option Nat
def TwoOnly (w : Wait M) : Prop := ∀ R T u v, w R u v = w T u v
def Means (w : Wait M) : Prop := ∀ R u v u' v', mean F u = mean F u' → mean F v = mean F v' → w R u v = w R u' v'
def Nameless (w : Wait M) : Prop := ∀ a R u v, w (R.map (turnT F a)) (turnT F a u) (turnT F a v) = w R u v
/-- **One wait for any two others.** -/
theorem one_wait {w : Wait M} (two : TwoOnly w) (mg : Means F w) (nn : Nameless F w) {R R' : Rec M} {u v u' v' : Thing M}
    (b : F.B (mean F u) (mean F v) = true) (b' : F.B (mean F u') (mean F v') = true) : w R' u' v' = w R u v :=
  every_other F (L := fun T p q => w T p q = w R u v) (fun T T' p q h => (two T' T p q).trans h) (fun T p q p' q' e e' h => (mg T p q p' q' e e').symm.trans h)
    (fun a T p q h => (nn a T p q).trans h) ⟨R, u, v, b, rfl⟩ R' u' v' b'
/-- t says at which beat a thing comes: the start at 0; what u and v make, one beat after both are there, and the wait -/
def Comes (S : Rec M) (w : Wait M) (t : Thing M → Nat) : Prop :=
  (∀ c ∈ S, t c = 0) ∧ ∀ u v, From F S u → From F S v → F.B (mean F u) (mean F v) = true → ∃ R k, w R u v = some k ∧ t (made u v) = max (t u) (t v) + 1 + k
/-- **Only rounds.** No wait is for ever (`Comes` has a number for each). Then there is one k, and each thing comes at (k + 1) times its depth: just the things of n rounds are there at beat (k + 1) n. -/
theorem only_rounds {S : Rec M} (st : ∀ c ∈ S, ∃ m i, c = start m i) {w : Wait M} (two : TwoOnly w) (mg : Means F w) (nn : Nameless F w) {t : Thing M → Nat} (cm : Comes F S w t) :
    ∃ k, (∀ c, From F S c → t c = (k + 1) * depth c) ∧ ∀ n c, From F S c → (t c ≤ (k + 1) * n ↔ c ∈ beats F S n) := by
  have key : ∃ k, ∀ c, From F S c → t c = (k + 1) * depth c := by
    by_cases o : ∃ u v, From F S u ∧ From F S v ∧ F.B (mean F u) (mean F v) = true
    · obtain ⟨u, v, hu, hv, b⟩ := o
      obtain ⟨R, k, e, _⟩ := cm.2 u v hu hv b
      refine ⟨k, fun c h => ?_⟩
      induction h with
      | there h => obtain ⟨m, i, e⟩ := st _ h; rw [cm.1 _ h, e]; rfl
      | @made p q hp hq b' ip iq =>
        obtain ⟨R', k', e', tm⟩ := cm.2 p q hp hq b'
        have : k' = k := by have := one_wait F two mg nn (R := R) (R' := R') b b'; rw [e, e'] at this; exact Option.some.inj this
        rw [tm, ip, iq, this, Nat.mul_max_mul_left]; show _ = (k + 1) * (max (depth p) (depth q) + 1); rw [Nat.mul_add, Nat.mul_one, Nat.add_assoc, Nat.add_comm 1 k]
    · refine ⟨0, fun c h => ?_⟩
      cases h with
      | there h => obtain ⟨m, i, e⟩ := st _ h; rw [cm.1 _ h, e]; rfl
      | @made p q hp hq b' => exact absurd ⟨p, q, hp, hq, b'⟩ o
  obtain ⟨k, hk⟩ := key
  refine ⟨k, hk, fun n c h => ?_⟩
  rw [hk c h, when_is_depth F st n c]
  exact ⟨fun l => ⟨h, Nat.le_of_mul_le_mul_left l (Nat.succ_pos k)⟩, fun ⟨_, l⟩ => Nat.mul_le_mul_left _ l⟩
/-! ## 2. Being put off, by choice or by chance -/
/-- One beat. What is there stays; some of what is ready is done; what is not done may be put off (W). -/
structure Step (W : Law M) (R R' : Rec M) : Prop where
  stay : ∀ c ∈ R, c ∈ R'
  new : ∀ c ∈ R', c ∈ R ∨ ∃ u v, c = made u v ∧ Ready F R u v
  off : ∀ u v, Ready F R u v → made u v ∈ R' ∨ W R u v
/-- at most one ready comparison is put off -/
def Busy (R R' : Rec M) : Prop := ∀ u v u' v', Ready F R u v → Ready F R u' v' → made u v ∉ R' → made u' v' ∉ R' → u = u' ∧ v = v'
/-- **Always:** in every run from S, whatever is ready at some time is done at some time. Asked only of runs that put off at most one at each beat. -/
def Always (W : Law M) (S : Rec M) : Prop :=
  ∀ R : Nat → Rec M, R 0 = S → (∀ n, Step F W (R n) (R (n+1)) ∧ Busy F (R n) (R (n+1))) → ∀ n u v, Ready F (R n) u v → ∃ m, made u v ∈ R m
/-- all that is ready goes, but for p with q -/
noncomputable def skip (p q : Thing M) (R : Rec M) : Rec M := (beat F R).filter fun c => @decide (c ∈ R ∨ c ≠ made p q) (Classical.propDecidable _)
theorem mem_skip {p q : Thing M} {R : Rec M} {c : Thing M} : c ∈ skip F p q R ↔ c ∈ R ∨ ((∃ u v, c = made u v ∧ u ∈ R ∧ v ∈ R ∧ F.B (mean F u) (mean F v) = true) ∧ c ≠ made p q) := by
  unfold skip; rw [List.mem_filter, mem_beat, @decide_eq_true_iff _ (Classical.propDecidable _)]
  constructor
  · rintro ⟨a | a, b | b⟩
    · exact .inl a
    · exact .inl a
    · exact .inl b
    · exact .inr ⟨a, b⟩
  · rintro (a | ⟨a, b⟩)
    · exact ⟨.inl a, .inl a⟩
    · exact ⟨.inr a, .inr b⟩
/-- **Nothing may be put off.** -/
theorem none_may_wait {W : Law M} (two : OnlyTwo W) (mg : ByMeaning F W) (nn : NoNames F W) {S : Rec M} {x y : Thing M} (r : Ready F S x y) (al : Always F W S) :
    ∀ R u v, F.B (mean F u) (mean F v) = true → ¬ W R u v := by
  intro R u v b h
  have may := every_other F two mg nn ⟨R, u, v, b, h⟩
  let run : Nat → Rec M := fun n => Nat.rec S (fun _ T => skip F x y T) n
  have never : ∀ n, made x y ∉ run n := by
    intro n; induction n with
    | zero => exact r.2.2.2
    | succ n ih => intro h; rcases (mem_skip F).1 h with h | h
                   · exact ih h
                   · exact h.2 rfl
  have goes : ∀ n u v, Ready F (run n) u v → made u v ∉ run (n+1) → made u v = made x y := by
    intro n u v rd h
    exact Classical.byContradiction fun ne => h ((mem_skip F).2 (.inr ⟨⟨u, v, rfl, rd.1, rd.2.1, rd.2.2.1⟩, ne⟩))
  have steps : ∀ n, Step F W (run n) (run (n+1)) ∧ Busy F (run n) (run (n+1)) := by
    intro n
    refine ⟨⟨fun c h => (mem_skip F).2 (.inl h), fun c h => ?_, fun u v rd => .inr (may _ u v rd.2.2.1)⟩, fun u v u' v' a a' b b' => ?_⟩
    · rcases (mem_skip F).1 h with h | ⟨⟨u, v, e, hu, hv, b⟩, _⟩
      · exact .inl h
      · rcases Classical.em (c ∈ run n) with k | k
        · exact .inl k
        · exact .inr ⟨u, v, e, hu, hv, b, by rw [← e]; exact k⟩
    · have e := (goes n u v a b).trans (goes n u' v' a' b').symm
      injection e with e1 e2; exact ⟨e1, e2⟩
  obtain ⟨m, hm⟩ := al run rfl steps 0 x y r
  exact never m hm
/-- **Then every run is the run of rounds,** beat by beat. -/
theorem then_rounds {W : Law M} {S : Rec M} (no : ∀ R u v, F.B (mean F u) (mean F v) = true → ¬ W R u v) {R : Nat → Rec M} (r0 : R 0 = S) (run : ∀ n, Step F W (R n) (R (n+1))) :
    ∀ n c, c ∈ R n ↔ c ∈ beats F S n := by
  intro n; induction n with
  | zero => intro c; rw [r0]; exact Iff.rfl
  | succ n ih =>
    intro c; show _ ↔ c ∈ beat F (beats F S n); rw [mem_beat]; constructor
    · intro h; rcases (run n).new c h with h | ⟨u, v, e, hu, hv, b, _⟩
      · exact .inl ((ih c).1 h)
      · exact .inr ⟨u, v, e, (ih u).1 hu, (ih v).1 hv, b⟩
    · rintro (h | ⟨u, v, e, hu, hv, b⟩)
      · exact (run n).stay c ((ih c).2 h)
      · by_cases k : made u v ∈ R n
        · rw [e]; exact (run n).stay _ k
        · rw [e]; exact ((run n).off u v ⟨(ih u).2 hu, (ih v).2 hv, b, k⟩).resolve_right (no _ u v b)
/-- **With chance and even odds, a sweep comes.** Even odds: if one ready comparison may be put off now, each may. How many go may depend on anything. If no run from S leaves
anything out, some run comes to a record where nothing may be put off: there all that is ready goes at once. (S may be any record, so it comes again and again.) -/
theorem a_sweep_comes {W : Law M} (even : ∀ R u v u' v', Ready F R u v → Ready F R u' v' → W R u v → W R u' v') {S : Rec M} {x y : Thing M} (r : Ready F S x y) (al : Always F W S) :
    ∃ R : Nat → Rec M, R 0 = S ∧ (∀ n, Step F W (R n) (R (n+1))) ∧ ∃ n, ∀ u v, Ready F (R n) u v → ¬ W (R n) u v := by
  let next : Rec M → Rec M := fun T => @ite _ (W T x y) (Classical.propDecidable _) (skip F x y T) (beat F T)
  let run : Nat → Rec M := fun n => Nat.rec S (fun _ T => next T) n
  have one : ∀ T, W T x y → next T = skip F x y T := fun T h => @if_pos _ (Classical.propDecidable _) h _ _ _
  have two : ∀ T, ¬ W T x y → next T = beat F T := fun T h => @if_neg _ (Classical.propDecidable _) h _ _ _
  have stay : ∀ T c, c ∈ T → c ∈ next T := fun T c h => by
    rcases Classical.em (W T x y) with w | w
    · rw [one T w]; exact (mem_skip F).2 (.inl h)
    · rw [two T w]; exact (mem_beat F).2 (.inl h)
  have made_in : ∀ T c, c ∈ next T → c ∈ T ∨ ∃ u v, c = made u v ∧ u ∈ T ∧ v ∈ T ∧ F.B (mean F u) (mean F v) = true := fun T c h => by
    rcases Classical.em (W T x y) with w | w
    · rw [one T w] at h; exact ((mem_skip F).1 h).imp id And.left
    · rw [two T w] at h; exact (mem_beat F).1 h
  have goes : ∀ T u v, Ready F T u v → made u v ∉ next T → made u v = made x y ∧ W T x y := fun T u v rd h => by
    rcases Classical.em (W T x y) with w | w
    · rw [one T w] at h
      exact ⟨Classical.byContradiction fun ne => h ((mem_skip F).2 (.inr ⟨⟨u, v, rfl, rd.1, rd.2.1, rd.2.2.1⟩, ne⟩)), w⟩
    · rw [two T w] at h; exact absurd ((mem_beat F).2 (.inr ⟨u, v, rfl, rd.1, rd.2.1, rd.2.2.1⟩)) h
  have steps : ∀ n, Step F W (run n) (run (n+1)) ∧ Busy F (run n) (run (n+1)) := by
    intro n
    refine ⟨⟨stay (run n), fun c h => ?_, fun u v rd => ?_⟩, fun u v u' v' a a' b b' => ?_⟩
    · rcases made_in _ c h with h | ⟨u, v, e, hu, hv, b⟩
      · exact .inl h
      · rcases Classical.em (c ∈ run n) with k | k
        · exact .inl k
        · exact .inr ⟨u, v, e, hu, hv, b, by rw [← e]; exact k⟩
    · rcases Classical.em (made u v ∈ run (n+1)) with k | k
      · exact .inl k
      · obtain ⟨e, w⟩ := goes _ u v rd k; injection e with e1 e2; subst e1; subst e2; exact .inr w
    · have e := (goes _ u v a b).1.trans (goes _ u' v' a' b').1.symm
      injection e with e1 e2; exact ⟨e1, e2⟩
  refine ⟨run, rfl, fun n => (steps n).1, Classical.byContradiction fun no => ?_⟩
  have always_ready : ∀ n, Ready F (run n) x y := by
    intro n; induction n with
    | zero => exact r
    | succ n ih =>
      refine ⟨stay _ _ ih.1, stay _ _ ih.2.1, ih.2.2.1, fun h => ?_⟩
      have w : W (run n) x y := Classical.byContradiction fun w => no ⟨n, fun u v rd h => w (even _ u v x y rd ih h)⟩
      have h : made x y ∈ next (run n) := h
      rw [one _ w] at h; exact ((mem_skip F).1 h).elim ih.2.2.2 fun h => h.2 rfl
  obtain ⟨m, hm⟩ := al run rfl steps 0 x y r
  exact (always_ready m).2.2.2 hm
/-! ## 3. Without "looks at the two only" -/
/-- u is the only thing of its kind there -/
def Sole (R : Rec M) (u : Thing M) : Prop := ∀ c ∈ R, ∀ c' ∈ R, mean F c = mean F u → mean F c' = mean F u → c = c'
/-- put off while the first maker is the only one of its kind and the second is not -/
def shy : Law M := fun R u v => Sole F R u ∧ ¬ Sole F R v
theorem turn_turn (a m : M) : turn F a (turn F a m) = m := by
  cases h : F.B a m
  · rw [turn_zero F h, turn_zero F h]
  · rw [turn_one F h, turn_one F (by rw [F.B_add, F.self, h]; rfl), F.back]
theorem turnT_turnT (a : M) : ∀ c, turnT F a (turnT F a c) = c
  | start m i => by simp only [turnT, turn_turn]
  | made u v => by simp only [turnT, turnT_turnT a u, turnT_turnT a v]
theorem sole_turn (a : M) (R : Rec M) (u : Thing M) : Sole F (R.map (turnT F a)) (turnT F a u) ↔ Sole F R u := by
  have inj : ∀ {m n}, turn F a m = turn F a n → m = n := fun {m n} h => by rw [← turn_turn F a m, h, turn_turn]
  constructor
  · intro h c hc c' hc' e e'
    have := h _ (List.mem_map_of_mem _ hc) _ (List.mem_map_of_mem _ hc') (by rw [mean_turnT, mean_turnT, e]) (by rw [mean_turnT, mean_turnT, e'])
    rw [← turnT_turnT F a c, this, turnT_turnT]
  · intro h c hc c' hc' e e'
    obtain ⟨d, hd, rfl⟩ := List.mem_map.1 hc; obtain ⟨d', hd', rfl⟩ := List.mem_map.1 hc'
    rw [mean_turnT, mean_turnT] at e e'; rw [h d hd d' hd' (inj e) (inj e')]
theorem shy_means : ByMeaning F (shy F) ∧ NoNames F (shy F) := by
  refine ⟨fun R u v u' v' e e' h => ?_, fun a R u v h => ⟨(sole_turn F a R u).2 h.1, fun k => h.2 ((sole_turn F a R v).1 k)⟩⟩
  unfold shy Sole at *; rw [← e, ← e']; exact h
/-- kinds with two things or more there -/
def Two (R : Rec M) (m : M) : Prop := ∃ c ∈ R, ∃ c' ∈ R, mean F c = m ∧ mean F c' = m ∧ c ≠ c'
theorem two_not_sole {R : Rec M} {u : Thing M} (h : Two F R (mean F u)) : ¬ Sole F R u := fun s => by
  obtain ⟨c, hc, c', hc', e, e', n⟩ := h; exact n (s c hc c' hc' e e')
/-- z and z' are what x and y make, in the two orders -/
abbrev z : Thing (Fin 4) := made x y
abbrev z' : Thing (Fin 4) := made y x
/-- the second beat of the shy rule: x with z, z' and y with z, z' are put off -/
def second : Rec (Fin 4) := [x, y, z, z', made z x, made z' x, made z y, made z' y]
/-- **Something else can follow.** The shy rule reads meanings and names nothing. No run of it from one x and one y leaves anything out. And [x, [x, y]] comes later than in rounds. -/
theorem without_two : ByMeaning one (shy one) ∧ NoNames one (shy one) ∧
    (∀ R : Nat → Rec (Fin 4), R 0 = [x, y] → (∀ n, Step one (shy one) (R n) (R (n+1))) → ∀ n u v, Ready one (R n) u v → ∃ m, made u v ∈ R m) ∧
    Step one (shy one) [x, y] [x, y, z, z'] ∧ Step one (shy one) [x, y, z, z'] second ∧ made x z ∉ second ∧ made x z ∈ beats one [x, y] 2 := by
  refine ⟨(shy_means one).1, (shy_means one).2, fun R r0 run n u v rd => ?_, ?_, ?_, ?_, ?_⟩
  · have up : ∀ {i j : Nat}, i ≤ j → ∀ c ∈ R i, c ∈ R j := fun {i j} h => by
      induction h with
      | refl => exact fun _ h => h
      | step _ ih => exact fun c h => (run _).stay c (ih c h)
    have go : ∀ i u v, u ∈ R i → v ∈ R i → one.B (mean one u) (mean one v) = true → ¬ shy one (R i) u v → made u v ∈ R (i+1) := fun i u v hu hv b w => by
      by_cases k : made u v ∈ R i
      · exact (run i).stay _ k
      · exact ((run i).off u v ⟨hu, hv, b, k⟩).resolve_right w
    have x0 : x ∈ R 0 := by rw [r0]; exact .head _
    have y0 : y ∈ R 0 := by rw [r0]; exact .tail _ (.head _)
    have none0 : ∀ u v, v ∈ R 0 → ¬ shy one (R 0) u v := fun u v hv w => w.2 fun c hc c' hc' e e' => by
      rw [r0] at hc hc' hv
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hc hc' hv
      rcases hc with rfl | rfl <;> rcases hc' with rfl | rfl <;> rcases hv with rfl | rfl <;> first | rfl | exact absurd e (by decide) | exact absurd e' (by decide)
    have z1 : z ∈ R 1 := go 0 x y x0 y0 rfl (none0 _ _ y0)
    have z1' : z' ∈ R 1 := go 0 y x y0 x0 rfl (none0 _ _ x0)
    have zz : z ≠ z' := fun h => by injection h with h _; injection h with h _; exact absurd h (by decide)
    have x1 := up (Nat.zero_le 1) _ x0; have y1 := up (Nat.zero_le 1) _ y0
    have q1 : ∀ v, ¬ shy one (R 1) z v := fun v w => zz (w.1 z z1 z' z1' rfl rfl)
    have a2 : made z x ∈ R 2 := go 1 z x z1 x1 rfl (q1 _)
    have b2 : made z y ∈ R 2 := go 1 z y z1 y1 rfl (q1 _)
    let N := max n 2
    have n2 : 2 ≤ N := Nat.le_max_right _ _
    have tx : Two one (R N) 1 := ⟨x, up (Nat.zero_le _) _ x0, _, up n2 _ b2, rfl, rfl, fun h => by injection h⟩
    have ty : Two one (R N) 2 := ⟨y, up (Nat.zero_le _) _ y0, _, up n2 _ a2, rfl, rfl, fun h => by injection h⟩
    have tz : Two one (R N) 3 := ⟨z, up (Nat.le_trans (by decide) n2) _ z1, z', up (Nat.le_trans (by decide) n2) _ z1', rfl, rfl, zz⟩
    have all : ∀ m m' : Fin 4, one.B m m' = true → m = 1 ∨ m = 2 ∨ m = 3 := by decide
    refine ⟨N+1, go N u v (up (Nat.le_max_left _ _) _ rd.1) (up (Nat.le_max_left _ _) _ rd.2.1) rd.2.2.1 fun w => two_not_sole one ?_ w.1⟩
    rcases all _ _ rd.2.2.1 with e | e | e <;> rw [e] <;> assumption
  · refine ⟨fun c h => ?_, fun c h => ?_, fun u v rd => .inl ?_⟩
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at h ⊢; rcases h with rfl | rfl <;> simp
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at h
      rcases h with rfl | rfl | rfl | rfl
      · exact .inl (by simp)
      · exact .inl (by simp)
      · exact .inr ⟨x, y, rfl, by simp, by simp, rfl, by simp [x, y]⟩
      · exact .inr ⟨y, x, rfl, by simp, by simp, rfl, by simp [x, y]⟩
    · obtain ⟨hu, hv, b, _⟩ := rd
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hu hv
      rcases hu with rfl | rfl <;> rcases hv with rfl | rfl <;> first | exact absurd b (by decide) | simp
  · refine ⟨fun c h => ?_, fun c h => ?_, fun u v rd => ?_⟩
    · simp only [second, List.mem_cons, List.not_mem_nil, or_false] at h ⊢; rcases h with rfl | rfl | rfl | rfl <;> simp
    · simp only [second, List.mem_cons, List.not_mem_nil, or_false] at h
      rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact .inl (by simp)
      · exact .inl (by simp)
      · exact .inl (by simp)
      · exact .inl (by simp)
      · exact .inr ⟨z, x, rfl, by simp, by simp, rfl, by simp [x, y]⟩
      · exact .inr ⟨z', x, rfl, by simp, by simp, rfl, by simp [x, y]⟩
      · exact .inr ⟨z, y, rfl, by simp, by simp, rfl, by simp [x, y]⟩
      · exact .inr ⟨z', y, rfl, by simp, by simp, rfl, by simp [x, y]⟩
    · obtain ⟨hu, hv, b, nm⟩ := rd
      have sx : ∀ u, (u = x ∨ u = y) → Sole one [x, y, z, z'] u := fun u hu c hc c' hc' e e' => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hc hc'
        rcases hu with rfl | rfl <;> rcases hc with rfl | rfl | rfl | rfl <;> rcases hc' with rfl | rfl | rfl | rfl <;> first | rfl | exact absurd e (by decide) | exact absurd e' (by decide)
      have sz : ∀ v, (v = z ∨ v = z') → ¬ Sole one [x, y, z, z'] v := fun v hv s => by
        have : z = z' := s z (by simp) z' (by simp) (by rcases hv with rfl | rfl <;> rfl) (by rcases hv with rfl | rfl <;> rfl)
        injection this with h _; injection h with h _; exact absurd h (by decide)
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hu hv
      rcases hu with rfl | rfl | rfl | rfl <;> rcases hv with rfl | rfl | rfl | rfl <;>
        first | (exact absurd b (by decide)) | (refine absurd ?_ nm; simp; done) | (refine .inl ?_; simp [second]; done) | (refine .inr ⟨sx _ ?_, sz _ ?_⟩ <;> simp; done)
  · simp [second, x, y]
  · exact (mem_beat one).2 (.inr ⟨x, z, rfl, (mem_beat one).2 (.inl (by simp [beats])), (mem_beat one).2 (.inr ⟨x, y, rfl, by simp [beats], by simp [beats], rfl⟩), rfl⟩)
#print axioms one_wait
#print axioms only_rounds
#print axioms none_may_wait
#print axioms then_rounds
#print axioms a_sweep_comes
#print axioms without_two
end When
