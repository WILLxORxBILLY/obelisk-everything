/-
Settled.lean -- when two things are compared, by logic from what is already decided. Lean 4.15.0 core only. No `sorry`. Imports Now (Lincoln session) and OnlyThoseTwo.
Agent-written, Dec 30, 2026 (Maldacena session). Step 176. Billy, Dec 30, asked whether only the two things should decide when they are compared: "figure it out by following pure math and logic".
"Performed" is the register's word: P1 and P2 are premises on "the law of what is performed". Decision 1: a comparison was actually performed.
FIRST ROAD, from the premises.
1. `performed_now`: let anything at all bear on whether u with v is performed now: the record, how long they have waited, a coin, a clock. Call it the situation, of any type. If the answer looks at the two only
   (so at no part of the situation), reads meanings, names nothing, and is yes somewhere, then it is yes for any two others in every situation.
2. `so_rounds`: so the run is the run of rounds, beat by beat.
SECOND ROAD, from the things. No premise on any rule.
3. `same_things`: any two runs that leave nothing out make the same things.
4. `before_is_part`: c is there in every record that holds d just when c is a start item or a part of d. So "first c, then d" is fixed by the things only where c is a part of d. Any other order is not in them.
5. `no_sooner`: whatever order is taken, after n beats there is nothing that rounds do not have by then. So any other order is rounds with waits put in.
6. `least_clock`: any count of beats that puts each thing after its makers gives it at least its depth, and depth is such a count.
-/
import Now
namespace Settled
open OnlyThoseTwo Thing Now
variable {M : Type} (F : Frame M)
/-! ## First road -/
/-- does u with v go now? X is the situation: anything that might bear on it -/
abbrev Goes (M X : Type) := X → Thing M → Thing M → Prop
/-- only those two: nothing in the situation makes a difference -/
def OnlyThey {X : Type} (G : Goes M X) : Prop := ∀ s s' u v, G s u v → G s' u v
def Meanings {X : Type} (G : Goes M X) : Prop := ∀ s u v u' v', mean F u = mean F u' → mean F v = mean F v' → G s u v → G s u' v'
def NoName {X : Type} (G : Goes M X) : Prop := ∀ a s u v, G s u v → G s (turnT F a u) (turnT F a v)
/-- decision 1: somewhere, two others were compared -/
def Performed {X : Type} (G : Goes M X) : Prop := ∃ s u v, F.B (mean F u) (mean F v) = true ∧ G s u v
theorem performed_now {X : Type} {G : Goes M X} (two : OnlyThey G) (mg : Meanings F G) (nn : NoName F G) (p : Performed F G) : ∀ s u v, F.B (mean F u) (mean F v) = true → G s u v := by
  obtain ⟨s0, u0, v0, b0, g0⟩ := p
  intro s u v b
  exact two s0 s u v (every_other F (L := fun _ => G s0) (fun _ _ _ _ h => h) (fun _ => mg s0) (fun a _ => nn a s0) ⟨[], u0, v0, b0, g0⟩ [] u v b)
/-- a run by the rule G: at beat n, in the situation s n, what goes is what G says -/
def RunBy {X : Type} (G : Goes M X) (s : Nat → X) (R : Nat → Rec M) : Prop :=
  ∀ n c, c ∈ R (n+1) ↔ c ∈ R n ∨ ∃ u v, c = made u v ∧ u ∈ R n ∧ v ∈ R n ∧ F.B (mean F u) (mean F v) = true ∧ G (s n) u v
theorem so_rounds {X : Type} {G : Goes M X} (two : OnlyThey G) (mg : Meanings F G) (nn : NoName F G) (p : Performed F G) {s : Nat → X} {R : Nat → Rec M} (run : RunBy F G s R) :
    ∀ n c, c ∈ R n ↔ c ∈ beats F (R 0) n := by
  intro n; induction n with
  | zero => exact fun _ => Iff.rfl
  | succ n ih =>
    intro c; rw [run]; show _ ↔ c ∈ beat F (beats F (R 0) n); rw [mem_beat]
    refine or_congr (ih c) ⟨fun ⟨u, v, e, hu, hv, b, _⟩ => ⟨u, v, e, (ih u).1 hu, (ih v).1 hv, b⟩, fun ⟨u, v, e, hu, hv, b⟩ => ⟨u, v, e, (ih u).2 hu, (ih v).2 hv, b, performed_now F two mg nn p _ u v b⟩⟩
/-! ## Second road -/
/-- any run at all: things stay, and what is new was made of two others that were there. How many go at a beat, and which, is free. -/
structure Any (R : Nat → Rec M) : Prop where
  stay : ∀ n c, c ∈ R n → c ∈ R (n+1)
  new : ∀ n c, c ∈ R (n+1) → c ∈ R n ∨ ∃ u v, c = made u v ∧ u ∈ R n ∧ v ∈ R n ∧ F.B (mean F u) (mean F v) = true
theorem Any.up {R : Nat → Rec M} (r : Any F R) {c : Thing M} {n : Nat} (h : c ∈ R n) : ∀ k, c ∈ R (n + k) := fun k => by
  induction k with
  | zero => exact h
  | succ k ih => exact r.stay _ _ ih
/-- everything that can be compared gets compared sooner or later -/
def NothingLeftOut (R : Nat → Rec M) : Prop := ∀ n u v, u ∈ R n → v ∈ R n → F.B (mean F u) (mean F v) = true → ∃ m, made u v ∈ R m
theorem comes {R : Nat → Rec M} (r : Any F R) (no : NothingLeftOut F R) (c : Thing M) : (∃ n, c ∈ R n) ↔ From F (R 0) c := by
  constructor
  · rintro ⟨n, h⟩; induction n generalizing c with
    | zero => exact .there h
    | succ n ih => rcases r.new n c h with h | ⟨u, v, e, hu, hv, b⟩
                   · exact ih c h
                   · rw [e]; exact .made (ih u hu) (ih v hv) b
  · intro h; induction h with
    | there h => exact ⟨0, h⟩
    | made _ _ b iu iv =>
      obtain ⟨n, hu⟩ := iu; obtain ⟨m, hv⟩ := iv
      exact no (n + m) _ _ (r.up F hu m) (by rw [Nat.add_comm]; exact r.up F hv n) b
/-- **The same things, whatever the order.** -/
theorem same_things {R T : Nat → Rec M} (r : Any F R) (t : Any F T) (nr : NothingLeftOut F R) (nt : NothingLeftOut F T) (e : R 0 = T 0) (c : Thing M) : (∃ n, c ∈ R n) ↔ ∃ n, c ∈ T n := by
  rw [comes F r nr, comes F t nt, e]
/-- c is d, or a part of one of its makers -/
def Part (c : Thing M) : Thing M → Prop | start m i => c = start m i | made u v => c = made u v ∨ Part c u ∨ Part c v
theorem Part.self : ∀ d : Thing M, Part d d | start _ _ => rfl | made _ _ => .inl rfl
/-- the records that can be reached from S, one act after another -/
inductive Reach (S : Rec M) : Rec M → Prop
  | here : Reach S S
  | act {T : Rec M} {u v : Thing M} : Reach S T → u ∈ T → v ∈ T → F.B (mean F u) (mean F v) = true → Reach S (made u v :: T)
/-- d can be made with nothing but its parts -/
theorem parts_only {S : Rec M} {d : Thing M} (h : From F S d) : ∀ {T}, Reach F S T → ∃ T', Reach F S T' ∧ d ∈ T' ∧ (∀ c ∈ T, c ∈ T') ∧ ∀ c ∈ T', c ∈ T ∨ Part c d := by
  induction h with
  | there h =>
    intro T t
    have : ∀ {T}, Reach F S T → _ ∈ T := fun t => by
      induction t with
      | here => exact h
      | act _ _ _ _ ih => exact List.mem_cons_of_mem _ ih
    exact ⟨T, t, this t, fun _ h => h, fun _ h => .inl h⟩
  | @made u v _ _ b iu iv =>
    intro T t
    obtain ⟨T1, t1, hu, s1, o1⟩ := iu t; obtain ⟨T2, t2, hv, s2, o2⟩ := iv t1
    refine ⟨made u v :: T2, .act t2 (s2 u hu) hv b, .head _, fun c h => .tail _ (s2 c (s1 c h)), fun c h => ?_⟩
    rcases List.mem_cons.1 h with h | h
    · exact .inr (.inl h)
    · rcases o2 c h with h | h
      · rcases o1 c h with h | h
        · exact .inl h
        · exact .inr (.inr (.inl h))
      · exact .inr (.inr (.inr h))
/-- **The only "before" in the things is "part of".** S holds start items only. -/
theorem before_is_part {S : Rec M} (st : ∀ c ∈ S, ∃ m i, c = start m i) {c d : Thing M} (h : From F S d) : (∀ T, Reach F S T → d ∈ T → c ∈ T) ↔ c ∈ S ∨ Part c d := by
  constructor
  · intro all; obtain ⟨T, t, hd, _, o⟩ := parts_only F h .here; exact o c (all T t hd)
  · intro hc T t hd
    have start_in : ∀ {T}, Reach F S T → ∀ c ∈ S, c ∈ T := fun t => by
      induction t with
      | here => exact fun _ h => h
      | act _ _ _ _ ih => exact fun c h => .tail _ (ih c h)
    have closed : ∀ {T}, Reach F S T → ∀ u v, made u v ∈ T → u ∈ T ∧ v ∈ T := fun t => by
      induction t with
      | here => intro u v h; obtain ⟨m, i, e⟩ := st _ h; exact absurd e (by intro e; injection e)
      | act _ hu hv _ ih =>
        intro p q h; rcases List.mem_cons.1 h with h | h
        · injection h with e1 e2; subst e1; subst e2; exact ⟨.tail _ hu, .tail _ hv⟩
        · exact ⟨.tail _ (ih p q h).1, .tail _ (ih p q h).2⟩
    rcases hc with hc | hc
    · exact start_in t c hc
    · clear h; induction d with
      | start m i => have : c = start m i := hc; rw [this]; exact hd
      | made u v iu iv =>
        have ⟨a, b⟩ := closed t u v hd
        rcases hc with e | hc | hc
        · rw [e]; exact hd
        · exact iu a hc
        · exact iv b hc
/-- **No order is sooner than rounds.** -/
theorem no_sooner {R : Nat → Rec M} (r : Any F R) : ∀ n c, c ∈ R n → c ∈ beats F (R 0) n := by
  intro n; induction n with
  | zero => exact fun _ h => h
  | succ n ih =>
    intro c h; refine (mem_beat F).2 ?_
    rcases r.new n c h with h | ⟨u, v, e, hu, hv, b⟩
    · exact .inl (ih c h)
    · exact .inr ⟨u, v, e, ih u hu, ih v hv, b⟩
/-- **Depth is the least clock.** -/
theorem least_clock : (∀ u v : Thing M, depth u < depth (made u v) ∧ depth v < depth (made u v)) ∧
    ∀ t : Thing M → Nat, (∀ u v, t u < t (made u v) ∧ t v < t (made u v)) → ∀ c, depth c ≤ t c := by
  refine ⟨fun u v => ⟨Nat.lt_succ_of_le (Nat.le_max_left _ _), Nat.lt_succ_of_le (Nat.le_max_right _ _)⟩, fun t h c => ?_⟩
  induction c with
  | start m i => exact Nat.zero_le _
  | made u v iu iv => exact Nat.succ_le_of_lt (by rcases Nat.le_total (depth u) (depth v) with l | l
                                                  · rw [Nat.max_eq_right l]; exact Nat.lt_of_le_of_lt iv (h u v).2
                                                  · rw [Nat.max_eq_left l]; exact Nat.lt_of_le_of_lt iu (h u v).1)
#print axioms performed_now
#print axioms so_rounds
#print axioms same_things
#print axioms before_is_part
#print axioms no_sooner
#print axioms least_clock
end Settled
