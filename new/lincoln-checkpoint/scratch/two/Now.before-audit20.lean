/-
Now.lean -- if whether two things get compared depends on those two only, nothing is selected: all act, and nothing is left out.
Lean 4.15.0 core only. No `sorry`. Imports OnlyThoseTwo (step 93).
Here a law is read as a rule of DOING: `D R u v` says that in the record R, u with v is done now.
-/
import OnlyThoseTwo
namespace Now
open OnlyThoseTwo Thing
variable {M : Type} (F : Frame M)
/-! ## 1. What is done now looks at the two only: then all act, and never one alone -/
/-- **All act.** Step 93, read as doing. -/
theorem all_act {D : Law M} (two : OnlyTwo D) (mg : ByMeaning F D) (nn : NoNames F D) (act : Acts F D) : ∀ R u v, F.B (mean F u) (mean F v) = true → D R u v :=
  every_other F two mg nn act
/-- **Never one alone.** Where two others are, at least two different acts are done: u with v, and v with u. -/
theorem never_one_alone {D : Law M} (two : OnlyTwo D) (mg : ByMeaning F D) (nn : NoNames F D) (act : Acts F D) {R : Rec M} {u v : Thing M} (b : F.B (mean F u) (mean F v) = true) :
    D R u v ∧ D R v u ∧ (u, v) ≠ (v, u) :=
  ⟨all_act F two mg nn act R u v b, all_act F two mg nn act R v u (by rw [F.symm]; exact b), fun e => by
    have e : u = v := congrArg Prod.fst e
    subst e; rw [F.self] at b; exact absurd b (by decide)⟩
/-! ## 2. One at a time. No premise on names or on meanings, any law -/
/-- the rule may also see whether this very comparison has been made. It looks at nothing else. -/
def TwoAndMade (D : Law M) : Prop := ∀ R T u v, made u v ∉ R → made u v ∉ T → D R u v → D T u v
theorem two_is_less {D : Law M} (h : OnlyTwo D) : TwoAndMade D := fun R T u v _ _ => h R T u v
/-- a run: each new thing was made of two that were there, by an act that was done -/
def Run (D : Law M) (R : Nat → Rec M) : Prop := ∀ n c, c ∈ R (n+1) → c ∈ R n ∨ ∃ u v, c = made u v ∧ u ∈ R n ∧ v ∈ R n ∧ D (R n) u v
/-- **Passed over once is passed over for ever.** -/
theorem passed_over {D : Law M} (h : TwoAndMade D) {R : Nat → Rec M} (run : Run D R) {u v : Thing M} (k : Nat) (new : made u v ∉ R k) (no : ¬ D (R k) u v) : ∀ n, made u v ∉ R (k+n) := by
  intro n; induction n with
  | zero => exact new
  | succ n ih =>
    intro c; rcases run (k+n) _ c with c | ⟨a, b, e, _, _, d⟩
    · exact ih c
    · cases e; exact no (h _ _ _ _ ih new d)
/-- at most one act is done in the record R -/
def OneIn (D : Law M) (R : Rec M) : Prop := ∀ u v u' v', D R u v → D R u' v' → u = u' ∧ v = v'
/-- **One at a time leaves something out.** Take any rule that looks at the two only (and at whether they have been compared). If one act is done at the first step, then [x, y] or [y, x] is never made. -/
theorem one_at_a_time_leaves_out {D : Law M} (h : TwoAndMade D) {R : Nat → Rec M} (run : Run D R) (one : OneIn D (R 0)) {x y : Thing M} (ne : x ≠ y) (n1 : made x y ∉ R 0) (n2 : made y x ∉ R 0) :
    (∀ n, made x y ∉ R n) ∨ (∀ n, made y x ∉ R n) := by
  by_cases c : D (R 0) x y
  · exact .inr fun n => by have := passed_over h run 0 n2 (fun c' => ne (one _ _ _ _ c c').1) n; rwa [Nat.zero_add] at this
  · exact .inl fun n => by have := passed_over h run 0 n1 c n; rwa [Nat.zero_add] at this
/-- So a rule that does one act first and leaves nothing out looks at something else. -/
theorem then_it_looks_further {D : Law M} {R : Nat → Rec M} (run : Run D R) (one : OneIn D (R 0)) {x y : Thing M} (ne : x ≠ y) (n1 : made x y ∉ R 0) (n2 : made y x ∉ R 0)
    (all : (∃ n, made x y ∈ R n) ∧ ∃ n, made y x ∈ R n) : ¬ TwoAndMade D := fun h => by
  obtain ⟨⟨n, a⟩, ⟨m, b⟩⟩ := all
  rcases one_at_a_time_leaves_out h run one ne n1 n2 with k | k
  · exact k n a
  · exact k m b
/-- If it may not see whether they have been compared, the first act is the only act, for ever. -/
theorem first_act_for_ever {D : Law M} (two : OnlyTwo D) (one : ∀ R, OneIn D R) {R T : Rec M} {u v u' v' : Thing M} (a : D R u v) (b : D T u' v') : u' = u ∧ v' = v :=
  one T _ _ _ _ b (two R T u v a)
/-! ## 3. The weaker reading: not "now" but "ever" -/
/-- what can be made of the things in S -/
inductive From (S : Rec M) : Thing M → Prop
  | there {c : Thing M} : c ∈ S → From S c
  | made {u v : Thing M} : From S u → From S v → F.B (mean F u) (mean F v) = true → From S (made u v)
/-- **Whether two things are EVER compared depends on those two only: then nothing is left out**, whatever the order, one at a time or not. E says which two get compared if both are there. It reads what they mean and names nothing, and some two others get compared. -/
theorem ever_all {E : Thing M → Thing M → Prop} (mg : ∀ u v u' v', mean F u = mean F u' → mean F v = mean F v' → E u v → E u' v')
    (nn : ∀ a u v, E u v → E (turnT F a u) (turnT F a v)) (act : ∃ u v, F.B (mean F u) (mean F v) = true ∧ E u v)
    {R : Nat → Rec M} (does : ∀ u v, E u v → F.B (mean F u) (mean F v) = true → (∃ n, u ∈ R n) → (∃ n, v ∈ R n) → ∃ n, made u v ∈ R n) :
    ∀ c, From F (R 0) c → ∃ n, c ∈ R n := by
  intro c h; induction h with
  | there h => exact ⟨0, h⟩
  | @made u v _ _ b iu iv =>
    have e : E u v := every_other F (L := fun _ => E) (fun _ _ _ _ h => h) (fun _ => mg) (fun a _ => nn a) (by obtain ⟨u, v, b, e⟩ := act; exact ⟨[], u, v, b, e⟩) [] u v b
    exact does u v e b iu iv
/-! ## 4. The run in which all act: it makes everything, and WHEN a thing is made depends on its two makers only -/
/-- one beat: every two others that are there act -/
def beat (R : Rec M) : Rec M := R ++ R.flatMap fun u => (R.filter fun v => F.B (mean F u) (mean F v)).map fun v => made u v
def beats (S : Rec M) : Nat → Rec M | 0 => S | n+1 => beat F (beats S n)
theorem mem_beat {R : Rec M} {c : Thing M} : c ∈ beat F R ↔ c ∈ R ∨ ∃ u v, c = made u v ∧ u ∈ R ∧ v ∈ R ∧ F.B (mean F u) (mean F v) = true := by
  unfold beat; rw [List.mem_append]; refine or_congr Iff.rfl ⟨fun h => ?_, fun h => ?_⟩
  · obtain ⟨u, hu, h⟩ := List.mem_flatMap.1 h; obtain ⟨v, hv, e⟩ := List.mem_map.1 h; obtain ⟨hv, b⟩ := List.mem_filter.1 hv
    exact ⟨u, v, e.symm, hu, hv, b⟩
  · obtain ⟨u, v, e, hu, hv, b⟩ := h; exact List.mem_flatMap.2 ⟨u, hu, List.mem_map.2 ⟨v, List.mem_filter.2 ⟨hv, b⟩, e.symm⟩⟩
/-- how deep a thing is: one more than the deeper of its two makers -/
def depth : Thing M → Nat | start _ _ => 0 | made u v => max (depth u) (depth v) + 1
/-- **After n beats there are exactly the things at most n deep, and nothing else.** So a thing comes one beat after the later of its two makers: when it is made depends on those two only. -/
theorem when_is_depth {S : Rec M} (st : ∀ c ∈ S, ∃ m i, c = start m i) : ∀ n c, c ∈ beats F S n ↔ From F S c ∧ depth c ≤ n := by
  intro n; induction n with
  | zero =>
    intro c; constructor
    · intro h; obtain ⟨m, i, e⟩ := st c h; exact ⟨.there h, by rw [e]; exact Nat.le_refl 0⟩
    · rintro ⟨h, d⟩; cases h with
      | there h => exact h
      | made _ _ _ => exact absurd d (Nat.not_succ_le_zero _)
  | succ n ih =>
    intro c; show c ∈ beat F (beats F S n) ↔ _; rw [mem_beat]; constructor
    · rintro (h | ⟨u, v, e, hu, hv, b⟩)
      · obtain ⟨a, d⟩ := (ih c).1 h; exact ⟨a, Nat.le_succ_of_le d⟩
      · obtain ⟨a, d⟩ := (ih u).1 hu; obtain ⟨a', d'⟩ := (ih v).1 hv; subst e
        exact ⟨.made a a' b, Nat.succ_le_succ (Nat.max_le.2 ⟨d, d'⟩)⟩
    · rintro ⟨h, d⟩; cases h with
      | there h => exact .inl ((ih c).2 ⟨.there h, by obtain ⟨m, i, e⟩ := st c h; rw [e]; exact Nat.zero_le _⟩)
      | @made u v a a' b =>
        have d := Nat.max_le.1 (Nat.le_of_succ_le_succ d)
        exact .inr ⟨u, v, rfl, (ih u).2 ⟨a, d.1⟩, (ih v).2 ⟨a', d.2⟩, b⟩
/-- nothing is left out -/
theorem beats_make_all {S : Rec M} (st : ∀ c ∈ S, ∃ m i, c = start m i) (c : Thing M) : From F S c ↔ ∃ n, c ∈ beats F S n :=
  ⟨fun h => ⟨depth c, (when_is_depth F st _ _).2 ⟨h, Nat.le_refl _⟩⟩, fun ⟨n, h⟩ => ((when_is_depth F st n c).1 h).1⟩
/-- **Company makes no difference.** Put any other start items T beside S: each thing made of S comes at the same beat as without them. -/
theorem company_unseen {S T : Rec M} (st : ∀ c ∈ S, ∃ m i, c = start m i) (tt : ∀ c ∈ T, ∃ m i, c = start m i) {c : Thing M} (h : From F S c) (n : Nat) :
    c ∈ beats F (S ++ T) n ↔ c ∈ beats F S n := by
  have more : ∀ {c}, From F S c → From F (S ++ T) c := fun h => by
    induction h with
    | there h => exact .there (List.mem_append.2 (.inl h))
    | made _ _ b iu iv => exact .made iu iv b
  rw [when_is_depth F st, when_is_depth F (S := S ++ T) (fun c h => (List.mem_append.1 h).elim (st c) (tt c))]
  exact ⟨fun ⟨_, d⟩ => ⟨h, d⟩, fun ⟨_, d⟩ => ⟨more h, d⟩⟩
/-- **One start, one history.** Take any rule of doing that meets the four premises. If at each beat just what is done gets made, then at every beat there is exactly what `beats` has. Nothing is left to choose. -/
theorem one_history {D : Law M} (two : OnlyTwo D) (mg : ByMeaning F D) (nn : NoNames F D) (act : Acts F D) {R : Nat → Rec M}
    (just : ∀ n c, c ∈ R (n+1) ↔ c ∈ R n ∨ ∃ u v, c = made u v ∧ u ∈ R n ∧ v ∈ R n ∧ F.B (mean F u) (mean F v) = true ∧ D (R n) u v) : ∀ n c, c ∈ R n ↔ c ∈ beats F (R 0) n := by
  intro n; induction n with
  | zero => exact fun _ => Iff.rfl
  | succ n ih =>
    intro c; rw [just]; show _ ↔ c ∈ beat F (beats F (R 0) n); rw [mem_beat]
    refine or_congr (ih c) ⟨fun ⟨u, v, e, hu, hv, b, _⟩ => ⟨u, v, e, (ih u).1 hu, (ih v).1 hv, b⟩, fun ⟨u, v, e, hu, hv, b⟩ => ⟨u, v, e, (ih u).2 hu, (ih v).2 hv, b, all_act F two mg nn act _ _ _ b⟩⟩
/-- the rule of the beat meets all that is asked: it looks at the two only, reads what they mean, names nothing, and something is done -/
theorem beat_rule {u v : Thing M} (b : F.B (mean F u) (mean F v) = true) :
    OnlyTwo (fun (_ : Rec M) u v => F.B (mean F u) (mean F v) = true) ∧ ByMeaning F (fun _ u v => F.B (mean F u) (mean F v) = true) ∧
    NoNames F (fun _ u v => F.B (mean F u) (mean F v) = true) ∧ Acts F (fun _ u v => F.B (mean F u) (mean F v) = true) := by
  refine ⟨fun _ _ _ _ h => h, fun _ u v u' v' e e' h => by show F.B (mean F u') (mean F v') = true; rw [← e, ← e']; exact h, fun a _ u v h => ?_, ⟨[], u, v, b, b⟩⟩
  have h : F.B (mean F u) (mean F v) = true := h
  show F.B (mean F (turnT F a u)) (mean F (turnT F a v)) = true
  rw [mean_turnT, mean_turnT]; generalize mean F u = m at h; generalize mean F v = n at h
  cases p : F.B a m <;> cases q : F.B a n
  · rw [turn_zero F p, turn_zero F q]; exact h
  · rw [turn_zero F p, turn_one F q, F.B_add, h, F.symm, p]; rfl
  · rw [turn_one F p, turn_zero F q, B_add', h, q]; rfl
  · rw [turn_one F p, turn_one F q, F.B_add, B_add', B_add', h, q, F.symm m a, p, F.self]; rfl
#print axioms all_act
#print axioms never_one_alone
#print axioms passed_over
#print axioms one_at_a_time_leaves_out
#print axioms then_it_looks_further
#print axioms first_act_for_ever
#print axioms ever_all
#print axioms when_is_depth
#print axioms beats_make_all
#print axioms company_unseen
#print axioms one_history
#print axioms beat_rule
end Now
