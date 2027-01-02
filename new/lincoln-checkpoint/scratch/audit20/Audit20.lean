/-
Audit20.lean -- audit of TWO.md / Now.lean (round 20). Lean 4.15.0, core only. No `sorry`. Imports Now and OnlyThoseTwo.
1. `one_in_is_one_ever`   the premise `OneIn` of Now.lean counts absent pairs, so it allows ONE comparison in all of time.
2. `fair_leaves_out`      the theorem holds with the fair premise: at most one READY act at the first step.
3. `comb`                 a rule that looks at the two only, with exactly one ready act at every step, and something new for ever.
4. `all_ready_act`        "all act" also for a rule that may see whether the comparison was made (then nothing is done twice).
5. `ever_needs_names`     "ever, by the two only" does NOT give that nothing is left out, if the rule may name.
6. `any_rule_one_history` one start, one history holds for EVERY rule of doing, so it says nothing for "all act".
7. `timetable`            one at a time, nothing left out, and WHETHER and WHEN u is compared with v depend on u and v only. Company unseen.
8. `few_are_hit`          equal chances, finite form: with K or more ready all along, any of m given things is made within L acts with chance at most m L / K.
9. `many_ready`           n made things among N, M meanings, k ready: n³ ≤ M³ (k + N)². Whatever the run was.
10. `late_ones_stay_out`  both together: in every finite frame, any m given things are made within the next L acts with chance at most m L / K, once M³ (K + N + L)² ≤ n³.
-/
import Now
namespace Audit20
open OnlyThoseTwo Thing Now
variable {M : Type} (F : Frame M)

/-! ## 1, 2. What "one at a time" asks -/
/-- `OneIn` at one record, with a rule that looks at the two (and at "made"), leaves one comparison for all records. -/
theorem one_in_is_one_ever {D : Law M} (h : TwoAndMade D) {R T T' : Rec M} (one : OneIn D R) {u v u' v' : Thing M}
    (n : made u v ∉ R) (n' : made u' v' ∉ R) (m : made u v ∉ T) (m' : made u' v' ∉ T') (d : D T u v) (d' : D T' u' v') : u = u' ∧ v = v' :=
  one _ _ _ _ (h _ _ _ _ m n d) (h _ _ _ _ m' n' d')
/-- u and v are there, are other, and [u, v] is not made -/
def Ready (R : Rec M) (u v : Thing M) : Prop := u ∈ R ∧ v ∈ R ∧ F.B (mean F u) (mean F v) = true ∧ made u v ∉ R
/-- the fair form: of what is ready, at most one is done -/
def OneReady (D : Law M) (R : Rec M) : Prop := ∀ u v u' v', Ready F R u v → Ready F R u' v' → D R u v → D R u' v' → u = u' ∧ v = v'
theorem fair_leaves_out {D : Law M} (h : TwoAndMade D) {R : Nat → Rec M} (run : Run D R) (one : OneReady F D (R 0)) {x y : Thing M}
    (r1 : Ready F (R 0) x y) (r2 : Ready F (R 0) y x) : (∀ n, made x y ∉ R n) ∨ (∀ n, made y x ∉ R n) := by
  have ne : x ≠ y := fun e => by have := r1.2.2.1; rw [e, F.self] at this; exact absurd this (by decide)
  by_cases c : D (R 0) x y
  · exact .inr fun n => by have := passed_over h run 0 r2.2.2.2 (fun c' => ne (one _ _ _ _ r1 r2 c c').1) n; rwa [Nat.zero_add] at this
  · exact .inl fun n => by have := passed_over h run 0 r1.2.2.2 c n; rwa [Nat.zero_add] at this

/-! ## 3. Only the two, one at a time, and something new for ever -/
def tooth : Nat → Thing (Fin 4) | 0 => y | n+1 => made x (tooth n)
def comb : Nat → Rec (Fin 4) | 0 => [x, y] | n+1 => tooth (n+1) :: comb n
theorem tooth_ne_x : ∀ n, tooth n ≠ x | 0 => by unfold tooth x y; intro h; injection h with h _; exact absurd h (by decide) | _+1 => by unfold tooth x; intro h; cases h
theorem tooth_inj : ∀ i j, tooth i = tooth j → i = j
  | 0, 0, _ => rfl
  | 0, _+1, h => by simp only [tooth, y] at h; cases h
  | _+1, 0, h => by simp only [tooth, y] at h; cases h
  | i+1, j+1, h => by simp only [tooth] at h; injection h with _ h; rw [tooth_inj i j h]
theorem mem_comb : ∀ n c, c ∈ comb n ↔ c = x ∨ ∃ i, i ≤ n ∧ c = tooth i
  | 0, c => by
    simp only [comb, List.mem_cons, List.mem_nil_iff, or_false]
    exact or_congr Iff.rfl ⟨fun h => ⟨0, Nat.le_refl _, h⟩, fun ⟨i, h, e⟩ => by rw [Nat.le_zero.1 h] at e; exact e⟩
  | n+1, c => by
    simp only [comb, List.mem_cons, mem_comb n]; constructor
    · rintro (h | h | ⟨i, h, e⟩)
      · exact .inr ⟨n+1, Nat.le_refl _, h⟩
      · exact .inl h
      · exact .inr ⟨i, Nat.le_succ_of_le h, e⟩
    · rintro (h | ⟨i, h, e⟩)
      · exact .inr (.inl h)
      · rcases Nat.lt_or_ge n i with k | k
        · rw [Nat.le_antisymm h k] at e; exact .inl e
        · exact .inr (.inr ⟨i, k, e⟩)
theorem tooth_other : ∀ n, one.B (mean one x) (mean one (tooth n)) = true
  | 0 => by decide
  | n+1 => by show one.B (mean one x) (one.add (mean one x) (mean one (tooth n))) = true; rw [one.B_add, one.self, tooth_other n]; rfl
/-- the rule: x with whatever is there. It looks at the two only. -/
def xFirst : Law (Fin 4) := fun _ u _ => u = x
/-- **Only the two, one ready act at every step, and each step makes something new, for ever.** [y, x] is left out. (It names x.) -/
theorem comb_runs : OnlyTwo xFirst ∧ Run xFirst comb ∧ (∀ n, OneReady one xFirst (comb n)) ∧ (∀ n, Ready one (comb n) x (tooth n) ∧ xFirst (comb n) x (tooth n)) ∧
    (∀ n, tooth (n+1) ∈ comb (n+1) ∧ tooth (n+1) ∉ comb n) ∧ ∀ n, made y x ∉ comb n := by
  have new : ∀ n, tooth (n+1) ∉ comb n := fun n h => by
    rcases (mem_comb n _).1 h with h | ⟨i, h, e⟩
    · exact tooth_ne_x _ h
    · have := tooth_inj _ _ e; omega
  have xin : ∀ n, x ∈ comb n := fun n => (mem_comb n _).2 (.inl rfl)
  have tin : ∀ n, tooth n ∈ comb n := fun n => (mem_comb n _).2 (.inr ⟨n, Nat.le_refl _, rfl⟩)
  refine ⟨fun _ _ _ _ h => h, fun n c h => ?_, fun n u v u' v' r r' d d' => ?_, fun n => ⟨⟨xin n, tin n, tooth_other n, new n⟩, rfl⟩, fun n => ⟨tin _, new n⟩, fun n h => ?_⟩
  · rcases List.mem_cons.1 h with h | h
    · exact .inr ⟨x, tooth n, h, xin n, tin n, rfl⟩
    · exact .inl h
  · -- x with v is ready only for the last tooth
    have last : ∀ v, Ready one (comb n) x v → v = tooth n := fun v r => by
      rcases (mem_comb n _).1 r.2.1 with h | ⟨i, h, e⟩
      · have := r.2.2.1; rw [h, one.self] at this; exact absurd this (by decide)
      · rcases Nat.lt_or_ge i n with k | k
        · exact absurd ((mem_comb n _).2 (.inr ⟨i+1, k, by rw [e]; rfl⟩)) r.2.2.2
        · rw [e, Nat.le_antisymm h k]
    cases (show u = x from d); cases (show u' = x from d')
    exact ⟨rfl, (last v r).trans (last v' r').symm⟩
  · rcases (mem_comb n _).1 h with h | ⟨i, _, e⟩
    · cases h
    · cases i with
      | zero => cases e
      | succ i => simp only [tooth] at e; injection e with e _; exact absurd e (tooth_ne_x 0)

/-! ## 4. All ready ones act, for a rule that may see whether the comparison was made -/
theorem all_ready_act {D : Law M} (two : TwoAndMade D)
    (mg : ∀ R u v u' v', made u v ∉ R → made u' v' ∉ R → mean F u = mean F u' → mean F v = mean F v' → D R u v → D R u' v') (nn : NoNames F D)
    (act : ∃ R u v, F.B (mean F u) (mean F v) = true ∧ made u v ∉ R ∧ D R u v) : ∀ R u v, F.B (mean F u) (mean F v) = true → made u v ∉ R → D R u v := by
  intro R u v b n
  have no : ∀ c : Thing M, c ∉ ([] : Rec M) := fun _ h => by cases h
  refine two [] R u v (no _) n (every_other F (L := fun _ => D []) (fun _ _ _ _ h => h) (fun _ u v u' v' e e' h => mg [] u v u' v' (no _) (no _) e e' h) (fun a _ u v h => nn a [] u v h) ?_ [] u v b)
  obtain ⟨R, u, v, b, n, d⟩ := act; exact ⟨[], u, v, b, two R [] u v n (no _) d⟩

/-! ## 5. "Ever, by the two only" is not enough: names are used -/
/-- E looks at the two only and reads what they mean; some two others are compared; whatever E asks for is done. Still [y, x] is never made. -/
theorem ever_needs_names : ∃ (E : Thing (Fin 4) → Thing (Fin 4) → Prop) (R : Nat → Rec (Fin 4)), R 0 = [x, y] ∧
    (∀ u v u' v', mean one u = mean one u' → mean one v = mean one v' → E u v → E u' v') ∧ (∃ u v, one.B (mean one u) (mean one v) = true ∧ E u v) ∧
    (∀ u v, E u v → one.B (mean one u) (mean one v) = true → (∃ n, u ∈ R n) → (∃ n, v ∈ R n) → ∃ n, made u v ∈ R n) ∧
    From one (R 0) (made y x) ∧ ∀ n, made y x ∉ R n := by
  let R : Nat → Rec (Fin 4) := fun n => match n with | 0 => [x, y] | _+1 => [made x y, x, y]
  have inR : ∀ n c, c ∈ R n → c = made x y ∨ c = x ∨ c = y := fun n c h => by
    cases n with
    | zero => rcases List.mem_cons.1 h with h | h
              · exact .inr (.inl h)
              · exact .inr (.inr (List.mem_singleton.1 h))
    | succ n => rcases List.mem_cons.1 h with h | h
                · exact .inl h
                · rcases List.mem_cons.1 h with h | h
                  · exact .inr (.inl h)
                  · exact .inr (.inr (List.mem_singleton.1 h))
  refine ⟨fun u v => mean one u = 1 ∧ mean one v = 2, R, rfl, fun u v u' v' e e' h => ⟨e ▸ h.1, e' ▸ h.2⟩, ⟨x, y, by decide, rfl, rfl⟩, ?_, ?_, ?_⟩
  · rintro u v ⟨h1, h2⟩ _ ⟨n, hu⟩ ⟨m, hv⟩
    have hu : u = x := by
      rcases inR n u hu with e | e | e
      · rw [e] at h1; exact absurd h1 (by decide)
      · exact e
      · rw [e] at h1; exact absurd h1 (by decide)
    have hv : v = y := by
      rcases inR m v hv with e | e | e
      · rw [e] at h2; exact absurd h2 (by decide)
      · rw [e] at h2; exact absurd h2 (by decide)
      · exact e
    exact ⟨1, by rw [hu, hv]; exact List.mem_cons_self _ _⟩
  · exact .made (.there (by simp [R])) (.there (by simp [R])) (by decide)
  · intro n h
    rcases inR n _ h with e | e | e
    · injection e with e _; exact absurd (congrArg (mean one) e) (by decide)
    · cases e
    · cases e

/-! ## 6. One start, one history: every rule has this -/
theorem any_rule_one_history {D : Law M} (set : ∀ R T, (∀ c, c ∈ R ↔ c ∈ T) → ∀ u v, D R u v ↔ D T u v) {R T : Nat → Rec M} (s : ∀ c, c ∈ R 0 ↔ c ∈ T 0)
    (jR : ∀ n c, c ∈ R (n+1) ↔ c ∈ R n ∨ ∃ u v, c = made u v ∧ u ∈ R n ∧ v ∈ R n ∧ F.B (mean F u) (mean F v) = true ∧ D (R n) u v)
    (jT : ∀ n c, c ∈ T (n+1) ↔ c ∈ T n ∨ ∃ u v, c = made u v ∧ u ∈ T n ∧ v ∈ T n ∧ F.B (mean F u) (mean F v) = true ∧ D (T n) u v) : ∀ n c, c ∈ R n ↔ c ∈ T n := by
  intro n; induction n with
  | zero => exact s
  | succ n ih => intro c; rw [jR, jT, ih c]; simp only [ih, set _ _ ih]

/-! ## 7. A timetable -/
def pair (a b : Nat) : Nat := 2 ^ a * (2 * b + 1)
theorem pair_inj : ∀ a b a' b', pair a b = pair a' b' → a = a' ∧ b = b' := by
  have s : ∀ a b, pair (a+1) b = 2 * pair a b := fun a b => by unfold pair; rw [Nat.pow_succ, Nat.mul_comm (2^a) 2, Nat.mul_assoc]
  have z : ∀ b, pair 0 b = 2 * b + 1 := fun b => by unfold pair; rw [Nat.pow_zero, Nat.one_mul]
  intro a; induction a with
  | zero => intro b a' b' h; cases a' with
    | zero => rw [z, z] at h; exact ⟨rfl, by omega⟩
    | succ a' => rw [z, s] at h; omega
  | succ a ih => intro b a' b' h; cases a' with
    | zero => rw [z, s] at h; omega
    | succ a' => rw [s, s] at h; obtain ⟨e, e'⟩ := ih b a' b' (by omega); exact ⟨by rw [e], e'⟩
theorem lt_pow2 : ∀ a : Nat, a < 2 ^ a | 0 => by decide | a+1 => by have := lt_pow2 a; rw [Nat.pow_succ]; omega
theorem pair_big (a b : Nat) : a < pair a b ∧ b < pair a b := by
  have h : a < 2 ^ a := lt_pow2 a
  have p : 2 ^ a * 1 ≤ pair a b := Nat.mul_le_mul_left _ (by omega)
  have q : 1 * (2 * b + 1) ≤ pair a b := Nat.mul_le_mul_right _ (by omega)
  omega
/-- a number for each thing, from a number for each meaning -/
def code (num : M → Nat) : Thing M → Nat | start m i => 2 * pair (num m) i | made u v => 2 * pair (code num u) (code num v) + 1
theorem code_inj {num : M → Nat} (inj : ∀ m n, num m = num n → m = n) : ∀ s t, code num s = code num t → s = t
  | start m i, start m' i', h => by simp only [code] at h; obtain ⟨e, e'⟩ := pair_inj _ _ _ _ (by omega : pair (num m) i = pair (num m') i'); rw [inj _ _ e, e']
  | start _ _, made _ _, h => by simp only [code] at h; omega
  | made _ _, start _ _, h => by simp only [code] at h; omega
  | made u v, made u' v', h => by
    simp only [code] at h; obtain ⟨e, e'⟩ := pair_inj _ _ _ _ (by omega : pair (code num u) (code num v) = pair (code num u') (code num v'))
    rw [code_inj inj u u' e, code_inj inj v v' e']
theorem makers_first (num : M → Nat) (u v : Thing M) : code num u < code num (made u v) ∧ code num v < code num (made u v) := by
  have := pair_big (code num u) (code num v); simp only [code]; omega
open Classical in
/-- at beat n: the comparison whose number is n, if it is ready. Nothing else is looked at. -/
noncomputable def tt (num : M → Nat) (S : Rec M) : Nat → Rec M
  | 0 => S
  | n+1 => if h : ∃ c : Thing M, (∃ u v, c = made u v ∧ Ready F (tt num S n) u v) ∧ code num c = n then Classical.choose h :: tt num S n else tt num S n
/-- at most one act at each beat -/
theorem tt_one (num : M → Nat) (S : Rec M) (n : Nat) : tt F num S (n+1) = tt F num S n ∨ ∃ u v, Ready F (tt F num S n) u v ∧ code num (made u v) = n ∧ tt F num S (n+1) = made u v :: tt F num S n := by
  by_cases h : ∃ c : Thing M, (∃ u v, c = made u v ∧ Ready F (tt F num S n) u v) ∧ code num c = n
  · right; have e : tt F num S (n+1) = Classical.choose h :: tt F num S n := dif_pos h
    obtain ⟨⟨u, v, e', r⟩, k⟩ := Classical.choose_spec h
    exact ⟨u, v, r, e' ▸ k, by rw [e, e']⟩
  · exact .inl (dif_neg h)
theorem tt_stays (num : M → Nat) (S : Rec M) (n : Nat) {c : Thing M} (h : c ∈ tt F num S n) : c ∈ tt F num S (n+1) := by
  rcases tt_one F num S n with e | ⟨u, v, _, _, e⟩
  · rw [e]; exact h
  · rw [e]; exact List.mem_cons_of_mem _ h
/-- **The timetable.** From start items S: a thing that can be made of S is there after n beats exactly when it is a start item or its number is below n. So whether u is compared with v, and when,
depends on u and v only; at most one act is done at a beat; and nothing is left out. -/
theorem timetable {num : M → Nat} (inj : ∀ m n, num m = num n → m = n) {S : Rec M} :
    ∀ n c, From F S c → (c ∈ tt F num S n ↔ c ∈ S ∨ code num c < n) := by
  intro n; induction n with
  | zero => intro c _; exact ⟨.inl, fun h => h.elim id fun h => absurd h (Nat.not_lt_zero _)⟩
  | succ n ih =>
    intro c hc; constructor
    · intro h
      rcases tt_one F num S n with e | ⟨u, v, _, k, e⟩
      · rw [e] at h; exact ((ih c hc).1 h).imp id fun h => Nat.lt_succ_of_lt h
      · rw [e] at h; rcases List.mem_cons.1 h with h | h
        · rw [h, k]; exact .inr (Nat.lt_succ_self _)
        · exact ((ih c hc).1 h).imp id fun h => Nat.lt_succ_of_lt h
    · rintro (h | h)
      · exact tt_stays F num S n ((ih c hc).2 (.inl h))
      · rcases Nat.lt_or_ge (code num c) n with k | k
        · exact tt_stays F num S n ((ih c hc).2 (.inr k))
        · have k : code num c = n := Nat.le_antisymm (Nat.le_of_lt_succ h) k
          cases hc with
          | there hS => exact tt_stays F num S n ((ih c (.there hS)).2 (.inl hS))
          | @made u v hu hv b =>
            have big := makers_first num u v
            by_cases old : made u v ∈ tt F num S n
            · exact tt_stays F num S n old
            · have r : Ready F (tt F num S n) u v := ⟨(ih u hu).2 (.inr (by omega)), (ih v hv).2 (.inr (by omega)), b, old⟩
              have h : ∃ c : Thing M, (∃ u v, c = made u v ∧ Ready F (tt F num S n) u v) ∧ code num c = n := ⟨_, ⟨u, v, rfl, r⟩, k⟩
              have e : tt F num S (n+1) = Classical.choose h :: tt F num S n := dif_pos h
              have e' : Classical.choose h = made u v := code_inj inj _ _ ((Classical.choose_spec h).2.trans k.symm)
              rw [e, e']; exact List.mem_cons_self _ _
/-- nothing is left out -/
theorem timetable_all {num : M → Nat} (inj : ∀ m n, num m = num n → m = n) {S : Rec M} {c : Thing M} (h : From F S c) : ∃ n, c ∈ tt F num S n :=
  ⟨code num c + 1, (timetable F inj _ c h).2 (.inr (Nat.lt_succ_self _))⟩
/-- company makes no difference, neither to whether nor to when -/
theorem timetable_company {num : M → Nat} (inj : ∀ m n, num m = num n → m = n) {S T : Rec M} (st : ∀ c ∈ S, ∃ m i, c = start m i) (tt' : ∀ c ∈ T, ∃ m i, c = start m i)
    {u v : Thing M} (hu : From F S u) (hv : From F S v) (b : F.B (mean F u) (mean F v) = true) (n : Nat) : made u v ∈ tt F num (S ++ T) n ↔ made u v ∈ tt F num S n := by
  have more : ∀ {c}, From F S c → From F (S ++ T) c := fun h => by
    induction h with
    | there h => exact .there (List.mem_append.2 (.inl h))
    | made _ _ b iu iv => exact .made iu iv b
  have no : ∀ {A : Rec M}, (∀ c ∈ A, ∃ m i, c = start m i) → made u v ∉ A := fun a h => by obtain ⟨m, i, e⟩ := a _ h; cases e
  have stt : ∀ c ∈ S ++ T, ∃ m i, c = start m i := fun c h => (List.mem_append.1 h).elim (st c) (tt' c)
  rw [timetable F inj n _ (.made (more hu) (more hv) b), timetable F inj n _ (.made hu hv b)]
  exact or_congr ⟨fun h => absurd h (no stt), fun h => absurd h (no st)⟩ Iff.rfl

/-! ## 8. Equal chances, finite form. Tickets in place of fractions. -/
def total (l : List (Thing M)) (f : Thing M → Nat) : Nat := l.foldr (fun c s => f c + s) 0
/-- `Share P rdy L R w h`: w tickets stand at the record R. At each of the next L acts the tickets of a record are shared out equally among the things that can be made next (`rdy`), g to each.
h is how many tickets go through the making of a thing in P. So h / w is the chance that a thing in P gets made within L acts. -/
inductive Share (P : Thing M → Bool) (rdy : Rec M → List (Thing M)) : Nat → Rec M → Nat → Nat → Prop
  | stop (R : Rec M) (w : Nat) : Share P rdy 0 R w 0
  | act {L : Nat} {R : Rec M} {g : Nat} (h : Thing M → Nat) (hit : ∀ c ∈ rdy R, P c = true → h c = g) (miss : ∀ c ∈ rdy R, P c = false → Share P rdy L (c :: R) g (h c)) :
      Share P rdy (L+1) R (g * (rdy R).length) (total (rdy R) h)
/-- **At most m L / K.** Q holds along the runs; where it holds, K or more are ready and at most m of them are in P. Then h / w ≤ m L / K, whatever else happens on the way. -/
theorem few_are_hit {P : Thing M → Bool} {rdy : Rec M → List (Thing M)} {K m T : Nat} {Q : Nat → Rec M → Prop} (keep : ∀ n R c, Q (n+1) R → c ∈ rdy R → Q n (c :: R))
    (many : ∀ n R, n < T → Q (n+1) R → K ≤ (rdy R).length) (few : ∀ n R, Q n R → (rdy R).countP P ≤ m) :
    ∀ {L R w h}, L ≤ T → Share P rdy L R w h → Q L R → h * K ≤ m * L * w := by
  intro L R w h lt s; induction s with
  | stop => intro _; simp
  | @act L R g h hit miss ih =>
    intro q
    have k := many L R lt q; have f := few _ R q
    -- each thing in P gives g, each other at most m L g / K
    have sum : ∀ l : List (Thing M), (∀ c ∈ l, c ∈ rdy R) → total l h * K ≤ l.countP P * (g * K) + l.length * (m * L * g) := by
      intro l; induction l with
      | nil => intro _; simp [total]
      | cons c l ihl =>
        intro sub
        have a := ihl fun c h => sub c (List.mem_cons_of_mem _ h)
        have cin := sub c (List.mem_cons_self _ _)
        show (h c + total l h) * K ≤ _
        rw [Nat.add_mul, List.length_cons, Nat.succ_mul]
        cases p : P c with
        | true => rw [List.countP_cons_of_pos _ _ p, hit c cin p, Nat.succ_mul]; omega
        | false =>
          have b := ih c cin p (Nat.le_of_succ_le lt) (keep _ _ _ q cin)
          rw [List.countP_cons_of_neg _ _ (by rw [p]; decide)]; omega
    have a := sum (rdy R) fun _ h => h
    have b : (rdy R).countP P * (g * K) ≤ m * (g * (rdy R).length) := Nat.mul_le_mul f (Nat.mul_le_mul_left _ k)
    have c : (rdy R).length * (m * L * g) = m * L * (g * (rdy R).length) := by ac_rfl
    rw [Nat.mul_succ, Nat.add_mul]; rw [c] at a; omega
/-- The tickets can always be given out: where something is always ready, there are such numbers w and h, with w above 0. -/
theorem total_mul (l : List (Thing M)) (f : Thing M → Nat) (t : Nat) : total l (fun c => t * f c) = t * total l f := by
  induction l with
  | nil => rfl
  | cons c l ih => show t * f c + total l _ = t * (f c + total l f); rw [ih, Nat.mul_add]
theorem Share.scale {P : Thing M → Bool} {rdy : Rec M → List (Thing M)} {L R w h} (s : Share P rdy L R w h) (t : Nat) : Share P rdy L R (t * w) (t * h) := by
  induction s with
  | stop R w => rw [Nat.mul_zero]; exact .stop _ _
  | @act L R g h hit _ ih => rw [← Nat.mul_assoc, ← total_mul]; exact .act _ (fun c hc p => by show t * h c = _; rw [hit c hc p]) fun c hc p => ih c hc p
theorem there_is_a_share {P : Thing M → Bool} {rdy : Rec M → List (Thing M)} {Q : Nat → Rec M → Prop} (keep : ∀ n R c, Q (n+1) R → c ∈ rdy R → Q n (c :: R)) (go : ∀ n R, Q (n+1) R → rdy R ≠ []) :
    ∀ L R, Q L R → ∃ w h, 0 < w ∧ Share P rdy L R w h
  | 0, R, _ => ⟨1, 0, Nat.one_pos, .stop _ _⟩
  | L+1, R, q => by
    have each : ∀ c ∈ rdy R, ∃ w h, 0 < w ∧ Share P rdy L (c :: R) w h := fun c hc => there_is_a_share keep go L _ (keep _ _ _ q hc)
    have one : ∀ l : List (Thing M), (∀ c ∈ l, c ∈ rdy R) → ∃ g, 0 < g ∧ ∀ c ∈ l, ∃ h, Share P rdy L (c :: R) g h := by
      intro l; induction l with
      | nil => exact fun _ => ⟨1, Nat.one_pos, fun _ h => by cases h⟩
      | cons c l ih =>
        intro sub
        obtain ⟨g, g0, a⟩ := ih fun c h => sub c (List.mem_cons_of_mem _ h)
        obtain ⟨w, h, w0, s⟩ := each c (sub c (List.mem_cons_self _ _))
        refine ⟨g * w, Nat.mul_pos g0 w0, fun d hd => ?_⟩
        rcases List.mem_cons.1 hd with e | hd
        · rw [e]; exact ⟨_, s.scale g⟩
        · obtain ⟨h', s'⟩ := a d hd; rw [Nat.mul_comm]; exact ⟨_, s'.scale w⟩
    obtain ⟨g, g0, a⟩ := one (rdy R) fun _ h => h
    have : ∀ c, ∃ h, (c ∈ rdy R → P c = true → h = g) ∧ (c ∈ rdy R → P c = false → Share P rdy L (c :: R) g h) := fun c => by
      cases p : P c with
      | true => exact ⟨g, fun _ _ => rfl, fun _ e => absurd e (by decide)⟩
      | false =>
        by_cases hc : c ∈ rdy R
        · obtain ⟨h, s⟩ := a c hc; exact ⟨h, fun _ e => absurd e (by decide), fun _ _ => s⟩
        · exact ⟨0, fun h => absurd h hc, fun h => absurd h hc⟩
    obtain ⟨h, hh⟩ := Classical.axiomOfChoice this
    exact ⟨_, _, Nat.mul_pos g0 (List.length_pos.2 (go _ _ q)), .act h (fun c hc p => (hh c).1 hc p) fun c hc p => (hh c).2 hc p⟩

/-! ## 9. Many are ready, whatever the run was. Whole numbers only. -/
open Classical in
/-- all that can be made next -/
noncomputable def rdyL (R : Rec M) : List (Thing M) := R.flatMap fun u => (R.filter fun v => decide (F.B (mean F u) (mean F v) = true ∧ made u v ∉ R)).map (made u)
theorem mem_rdyL {R : Rec M} {c : Thing M} : c ∈ rdyL F R ↔ ∃ u v, c = made u v ∧ Ready F R u v := by
  classical
  unfold rdyL; constructor
  · intro h; obtain ⟨u, hu, h⟩ := List.mem_flatMap.1 h; obtain ⟨v, hv, e⟩ := List.mem_map.1 h
    obtain ⟨hv, b⟩ := List.mem_filter.1 hv; have b := of_decide_eq_true b
    exact ⟨u, v, e.symm, hu, hv, b.1, b.2⟩
  · rintro ⟨u, v, e, hu, hv, b, n⟩
    exact List.mem_flatMap.2 ⟨u, hu, List.mem_map.2 ⟨v, List.mem_filter.2 ⟨hv, decide_eq_true ⟨b, n⟩⟩, e.symm⟩⟩
theorem nodup_grid {A : List (Thing M)} (f : Thing M → List (Thing M)) (nf : ∀ u, (f u).Nodup) : A.Nodup → (A.flatMap fun u => (f u).map (made u)).Nodup := by
  induction A with
  | nil => exact fun _ => List.Pairwise.nil
  | cons a A ih =>
    intro nA; obtain ⟨na, nA⟩ := List.nodup_cons.1 nA
    show ((f a).map (made a) ++ A.flatMap fun u => (f u).map (made u)).Pairwise (· ≠ ·)
    refine List.pairwise_append.2 ⟨(nf a).map _ fun u v h e => h (by injection e), ih nA, fun c hc d hd e => ?_⟩
    obtain ⟨v, _, e1⟩ := List.mem_map.1 hc; obtain ⟨u, hu, hd⟩ := List.mem_flatMap.1 hd; obtain ⟨w, _, e2⟩ := List.mem_map.1 hd
    rw [← e1, ← e2] at e; injection e with e _; exact na (e ▸ hu)
theorem grid_length (A P : List (Thing M)) : (A.flatMap fun u => P.map (made u)).length = A.length * P.length := by
  induction A with
  | nil => simp
  | cons a A ih => rw [List.flatMap_cons, List.length_append, List.length_map, ih, List.length_cons, Nat.succ_mul, Nat.add_comm]
open Classical in
theorem no_longer : ∀ {l l' : List (Thing M)}, l.Nodup → (∀ c ∈ l, c ∈ l') → l.length ≤ l'.length
  | [], _, _, _ => Nat.zero_le _
  | a :: l, l', nd, sub => by
    obtain ⟨na, nd⟩ := List.nodup_cons.1 nd
    have ha := sub a (List.mem_cons_self _ _)
    have := no_longer (l' := l'.erase a) nd fun c hc => (List.mem_erase_of_ne fun e => na (by rw [← e]; exact hc)).2 (sub c (List.mem_cons_of_mem _ hc))
    rw [List.length_erase_of_mem ha] at this
    have p : 0 < l'.length := List.length_pos.2 fun e => by rw [e] at ha; cases ha
    rw [List.length_cons]; omega
/-- each thing once, and each made thing is made of two others that are there -/
def Good (R : Rec M) : Prop := R.Nodup ∧ ∀ u v, made u v ∈ R → u ∈ R ∧ v ∈ R ∧ F.B (mean F u) (mean F v) = true
def isMade : Thing M → Bool | start _ _ => false | made _ _ => true
open Classical in
/-- some meaning holds at least the mean number -/
theorem common (f : Thing M → M) : ∀ (ms : List M) (S : List (Thing M)), (∀ c ∈ S, f c ∈ ms) → S ≠ [] → ∃ m ∈ ms, S.length ≤ ms.length * (S.filter fun c => decide (f c = m)).length := by
  intro ms S cov ne
  have top : ∀ ms : List M, ms ≠ [] → ∃ m ∈ ms, ∀ m' ∈ ms, (S.filter fun c => decide (f c = m')).length ≤ (S.filter fun c => decide (f c = m)).length := by
    intro ms; induction ms with
    | nil => intro h; exact absurd rfl h
    | cons m ms ih =>
      intro _; by_cases e : ms = []
      · exact ⟨m, List.mem_cons_self _ _, fun m' h => by rw [e] at h; rw [List.mem_singleton.1 h]; exact Nat.le_refl _⟩
      · obtain ⟨k, hk, t⟩ := ih e
        rcases Nat.le_total (S.filter fun c => decide (f c = m)).length (S.filter fun c => decide (f c = k)).length with q | q
        · exact ⟨k, List.mem_cons_of_mem _ hk, fun m' h => (List.mem_cons.1 h).elim (fun e => e ▸ q) (t m')⟩
        · exact ⟨m, List.mem_cons_self _ _, fun m' h => (List.mem_cons.1 h).elim (fun e => e ▸ Nat.le_refl _) fun h => Nat.le_trans (t m' h) q⟩
  have add : ∀ (ms : List M) (T : List (Thing M)) (k : Nat), (∀ c ∈ T, f c ∈ ms) → (∀ m ∈ ms, (T.filter fun c => decide (f c = m)).length ≤ k) → T.length ≤ ms.length * k := by
    intro ms; induction ms with
    | nil => intro T k cov _; cases T with
      | nil => simp
      | cons c T => have := cov c (List.mem_cons_self _ _); cases this
    | cons m ms ih =>
      intro T k cov le
      have a := ih (T.filter fun c => !decide (f c = m)) k (fun c hc => by
          obtain ⟨h, h'⟩ := List.mem_filter.1 hc
          rcases List.mem_cons.1 (cov c h) with e | e
          · rw [decide_eq_true e] at h'; cases h'
          · exact e) fun m' h => by
        refine Nat.le_trans ?_ (le m' (List.mem_cons_of_mem _ h))
        rw [List.filter_filter]; simp only [← List.countP_eq_length_filter]
        exact List.countP_mono_left fun c _ h => by simp only [Bool.and_eq_true] at h; first | exact h.1 | exact h.2
      have b := le m (List.mem_cons_self _ _)
      have c : T.length = (T.filter fun c => decide (f c = m)).length + (T.filter fun c => !decide (f c = m)).length := by
        clear a b ih cov le; induction T with
        | nil => rfl
        | cons d T ih => by_cases h : f d = m <;> simp [h, ih] <;> omega
      rw [List.length_cons, Nat.succ_mul]; omega
  have msne : ms ≠ [] := fun e => by
    cases S with
    | nil => exact ne rfl
    | cons c S => have := cov c (List.mem_cons_self _ _); rw [e] at this; cases this
  obtain ⟨m, hm, t⟩ := top ms msne
  exact ⟨m, hm, add ms S _ cov t⟩
open Classical in
/-- **Many are ready.** ms lists the meanings, M of them. With n made things among the N things of R, and k ready comparisons: n³ ≤ M³ (k + N)². So k grows at least like n√n / M√M, along every run,
from every start, also with copies and with parts that are silent to each other. -/
theorem many_ready (ms : List M) (cov : ∀ m, m ∈ ms) {R : Rec M} (g : Good F R) : (R.filter isMade).length ^ 3 ≤ ms.length ^ 3 * ((rdyL F R).length + R.length) ^ 2 := by
  by_cases ne : R.filter isMade = []
  · rw [ne]; simp
  obtain ⟨m, _, hm⟩ := common (mean F) ms (R.filter isMade) (fun _ _ => cov _) ne
  let A := (R.filter isMade).filter fun c => decide (mean F c = m)
  let P := R.filter fun c => F.B m (mean F c)
  have hm : (R.filter isMade).length ≤ ms.length * A.length := hm
  have nA : A.Nodup := (g.1.filter _).filter _
  have nP : P.Nodup := g.1.filter _
  have line : ∀ a b, F.B a b = true → F.B (F.add a b) a = true ∧ F.B (F.add a b) b = true := fun a b h =>
    ⟨by rw [B_add', F.self, F.symm, h]; rfl, by rw [B_add', F.self, h]; rfl⟩
  -- a kind can be common only if many are other to it
  have one : A.length ≤ P.length * P.length := by
    rw [← grid_length]; refine no_longer nA fun c hc => ?_
    obtain ⟨h1, h2⟩ := List.mem_filter.1 hc; obtain ⟨h1, h3⟩ := List.mem_filter.1 h1; have h2 := of_decide_eq_true h2
    cases c with
    | start => cases h3
    | made u v =>
      obtain ⟨hu, hv, b⟩ := g.2 u v h1; have l := line _ _ b
      have h2 : F.add (mean F u) (mean F v) = m := h2
      rw [h2] at l
      exact List.mem_flatMap.2 ⟨u, List.mem_filter.2 ⟨hu, l.1⟩, List.mem_map.2 ⟨v, List.mem_filter.2 ⟨hv, l.2⟩, rfl⟩⟩
  -- all pairs of others are ready or done
  have two : A.length * P.length ≤ (rdyL F R).length + R.length := by
    rw [← grid_length, ← List.length_append]; refine no_longer (nodup_grid (fun _ => P) (fun _ => nP) nA) fun c hc => ?_
    obtain ⟨u, hu, hc⟩ := List.mem_flatMap.1 hc; obtain ⟨v, hv, e⟩ := List.mem_map.1 hc
    obtain ⟨h1, h2⟩ := List.mem_filter.1 hu; have h2 := of_decide_eq_true h2; obtain ⟨hv, b⟩ := List.mem_filter.1 hv
    by_cases old : made u v ∈ R
    · exact List.mem_append.2 (.inr (e ▸ old))
    · exact List.mem_append.2 (.inl ((mem_rdyL F).2 ⟨u, v, e.symm, (List.mem_filter.1 h1).1, hv, by rw [h2]; exact b, old⟩))
  generalize (R.filter isMade).length = n at hm; generalize A.length = a at *; generalize P.length = p at *; generalize (rdyL F R).length + R.length = q at two
  calc n ^ 3 ≤ (ms.length * a) ^ 3 := Nat.pow_le_pow_left hm 3
    _ = ms.length ^ 3 * (a ^ 2 * a) := by rw [Nat.mul_pow, Nat.pow_succ a 2]
    _ ≤ ms.length ^ 3 * (a ^ 2 * (p * p)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ one)
    _ = ms.length ^ 3 * (a * p) ^ 2 := by rw [Nat.mul_pow, Nat.pow_two p]
    _ ≤ _ := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left two 2)

/-! ## 10. Together: what is ready late is hardly ever made -/
theorem Good.next {R : Rec M} (g : Good F R) {c : Thing M} (h : c ∈ rdyL F R) : Good F (c :: R) ∧ isMade c = true := by
  obtain ⟨u, v, e, r⟩ := (mem_rdyL F).1 h
  refine ⟨⟨List.nodup_cons.2 ⟨by rw [e]; exact r.2.2.2, g.1⟩, fun u' v' h' => ?_⟩, by rw [e]; rfl⟩
  rcases List.mem_cons.1 h' with h' | h'
  · rw [e] at h'; injection h' with e1 e2
    exact ⟨List.mem_cons_of_mem _ (e1 ▸ r.1), List.mem_cons_of_mem _ (e2 ▸ r.2.1), by rw [e1, e2]; exact r.2.2.1⟩
  · obtain ⟨a, b, d⟩ := g.2 u' v' h'; exact ⟨List.mem_cons_of_mem _ a, List.mem_cons_of_mem _ b, d⟩
open Classical in
/-- **Late comers are hardly ever made.** Every finite frame (ms lists its meanings), every record R that a run can reach, with n made things among N. One act at a time, all ready ones equally likely.
Take any list G of things. If M³ (K + N + L)² ≤ n³, then with chance at most |G| L / K something in G is made within the next L acts. -/
theorem late_ones_stay_out (ms : List M) (cov : ∀ m, m ∈ ms) {R : Rec M} (g : Good F R) (G : List (Thing M)) {K L w h : Nat} (M0 : 0 < ms.length)
    (big : ms.length ^ 3 * (K + R.length + L) ^ 2 ≤ (R.filter isMade).length ^ 3) (s : Share (fun c => decide (c ∈ G)) (rdyL F) L R w h) : h * K ≤ G.length * L * w := by
  let n := (R.filter isMade).length
  let Q : Nat → Rec M → Prop := fun l T => Good F T ∧ n ≤ (T.filter isMade).length ∧ T.length + l ≤ R.length + L
  refine few_are_hit (Q := Q) (T := L) (fun l T c q hc => ?_) (fun l T _ q => ?_) (fun l T q => ?_) (Nat.le_refl _) s ⟨g, Nat.le_refl _, Nat.le_refl _⟩
  · obtain ⟨g', i⟩ := Good.next F q.1 hc
    refine ⟨g', ?_, by have := q.2.2; rw [List.length_cons]; omega⟩
    rw [List.filter_cons_of_pos i, List.length_cons]; exact Nat.le_succ_of_le q.2.1
  · have a := many_ready F ms cov q.1
    have b : ms.length ^ 3 * (K + R.length + L) ^ 2 ≤ ms.length ^ 3 * ((rdyL F T).length + T.length) ^ 2 := Nat.le_trans big (Nat.le_trans (Nat.pow_le_pow_left q.2.1 3) a)
    have b := Nat.le_of_mul_le_mul_left b (Nat.pos_pow_of_pos 3 M0)
    have b : K + R.length + L ≤ (rdyL F T).length + T.length := Nat.le_of_not_lt fun lt => absurd b (Nat.not_le.2 (by rw [Nat.pow_two, Nat.pow_two]; exact Nat.mul_lt_mul_of_lt_of_lt lt lt))
    have := q.2.2; omega
  · rw [List.countP_eq_length_filter]
    have nd : (rdyL F T).Nodup := nodup_grid (fun u => T.filter fun v => decide (F.B (mean F u) (mean F v) = true ∧ made u v ∉ T)) (fun _ => q.1.1.filter _) q.1.1
    exact no_longer (nd.filter _) fun c hc => of_decide_eq_true (List.mem_filter.1 hc).2
/-- and such chances are there, for every L, from every record that holds two others -/
theorem chances_are_there (P : Thing M → Bool) {R : Rec M} (o : ∃ u ∈ R, ∃ v ∈ R, F.B (mean F u) (mean F v) = true) (L : Nat) : ∃ w h, 0 < w ∧ Share P (rdyL F) L R w h := by
  refine there_is_a_share (Q := fun _ R => ∃ u ∈ R, ∃ v ∈ R, F.B (mean F u) (mean F v) = true) (fun _ R c ⟨u, hu, v, hv, b⟩ _ => ⟨u, List.mem_cons_of_mem _ hu, v, List.mem_cons_of_mem _ hv, b⟩) (fun _ R o e => ?_) L R o
  obtain ⟨u, hu, v, hv, b⟩ := o
  obtain ⟨u', v', a⟩ := never_stops F (L := fun _ _ _ => True) (fun _ _ _ _ _ => trivial) (fun _ _ _ _ _ _ _ _ => trivial) (fun _ _ _ _ _ => trivial) ⟨[], u, v, b, trivial⟩ ⟨u, hu, v, hv, b⟩ Later.refl
  have := (mem_rdyL F).2 ⟨u', v', rfl, a.1, a.2.1, a.2.2.1, a.2.2.2.2⟩
  rw [e] at this; cases this
end Audit20
#print axioms Audit20.one_in_is_one_ever
#print axioms Audit20.fair_leaves_out
#print axioms Audit20.comb_runs
#print axioms Audit20.all_ready_act
#print axioms Audit20.ever_needs_names
#print axioms Audit20.any_rule_one_history
#print axioms Audit20.timetable
#print axioms Audit20.timetable_all
#print axioms Audit20.timetable_company
#print axioms Audit20.few_are_hit
#print axioms Audit20.there_is_a_share
#print axioms Audit20.many_ready
#print axioms Audit20.late_ones_stay_out
#print axioms Audit20.chances_are_there
