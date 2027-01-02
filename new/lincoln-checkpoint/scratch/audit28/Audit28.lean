/-
Audit28.lean -- audit of FIRST.md (round 28). Lean 4.15.0, core only. No `sorry`. Imports First.
`First.Rules` leaves out one rule of the chain: only two OTHERS make something. With it:
1. `silence_needs_nothing_made`  silence fits a past only if nothing in it was made.
2. `ladder_tells`                in the ladder nothing is given, and yet the table is settled: the making itself tells who is other to whom.
3. `no_beginning`                there is a world in which NOTHING is given and all the rules hold: each thing was made of two others, each two others make exactly one thing ("Yes, all of it"; decision 2), and a clock in whole numbers puts each thing after
                                 its makers, so nothing goes round into itself. What it breaks is only this: going back never stops.
4. `one_given`, `three_in_a_loop`  one given thing is enough if going back need not stop; none if things may go round.
5. `rule_without_fact`, `fact_without_rule`  "all of it" holds in silence, with nothing made; and two others may be there with nothing made. So the fact and the rule are two supplies.
-/
import First
namespace Audit28
open OnlyThoseTwo Thing Now First
/-- all the rules: those of comparison, and that only two others make something -/
structure Full {W : Type} (p : Past W) (B : W → W → Bool) : Prop where
  rules : Rules p B
  others : ∀ c u v, p c = some (u, v) → B u v = true
/-! ## 1. Silence -/
theorem silence_needs_nothing_made {W : Type} (p : Past W) : Full p (fun _ _ => false) ↔ ∀ c, p c = none :=
  ⟨fun f c => by
    cases h : p c with
    | none => rfl
    | some m => exact absurd (f.others c m.1 m.2 h) (by decide), fun h => ⟨silence_fits p, fun c u v e => by rw [h c] at e; cases e⟩⟩
/-! ## 2. The ladder tells -/
/-- **Nothing is given, and all is told.** Any table that obeys all the rules on the ladder is the one we put in. -/
theorem ladder_tells : Full ladder apart ∧ ∀ B, Full ladder B → ∀ c d, B c d = apart c d := by
  refine ⟨⟨ladder_fits.1, fun c u v h => (ladder_fits.2.2.1 c u v h).1⟩, fun B f => ?_⟩
  have pick : ∀ i j : Fin 3, xor (i + 1 != j) (i + 2 != j) = (i != j) := by decide
  have turn : ∀ i j : Fin 3, (j != i) = (i != j) := by decide
  have near : ∀ (t : Int) (i : Fin 3), B (i + 1, t) (i + 2, t) = true := fun t i => by
    have := f.others (i, t + 1) (i + 1, t) (i + 2, t) (by simp [ladder, Int.add_sub_cancel]); exact this
  have same : ∀ (t : Int) (i j : Fin 3), B (i, t) (j, t) = (i != j) := fun t i j => by
    have a := near t 0; have b := near t 1; have c := near t 2
    have a' := (f.rules.symm _ _).trans a; have b' := (f.rules.symm _ _).trans b; have c' := (f.rules.symm _ _).trans c
    match i, j with
    | 0, 0 => exact f.rules.self _
    | 1, 1 => exact f.rules.self _
    | 2, 2 => exact f.rules.self _
    | 0, 1 => exact c
    | 1, 0 => exact c'
    | 1, 2 => exact a
    | 2, 1 => exact a'
    | 2, 0 => exact b
    | 0, 2 => exact b'
  have up : ∀ (n : Nat) (t : Int) (i j : Fin 3), B (i, t + n) (j, t) = (i != j) := fun n => by
    induction n with
    | zero => intro t i j; rw [show t + ((0 : Nat) : Int) = t from Int.add_zero t]; exact same t i j
    | succ n ih =>
      intro t i j
      have e : t + ((n + 1 : Nat) : Int) - 1 = t + n := by omega
      have := f.rules.adds (i, t + ((n + 1 : Nat) : Int)) (i + 1, t + n) (i + 2, t + n) (by simp only [ladder, e]) (j, t)
      rw [this, ih, ih]; exact pick i j
  intro c d
  obtain ⟨i, s⟩ := c; obtain ⟨j, t⟩ := d
  rcases Int.le_total t s with h | h
  · have := up (s - t).toNat t i j; rw [show t + ((s - t).toNat : Int) = s by omega] at this; exact this
  · have := up (t - s).toNat s j i; rw [show s + ((t - s).toNat : Int) = t by omega] at this
    rw [f.rules.symm]; show B (j, t) (i, s) = _; rw [this]; exact turn i j
/-! ## 3. A world with no beginning that obeys everything -/
/-- written-out things over the ladder: its rungs a i t, and what is made of two things -/
inductive T | a (i : Fin 3) (t : Int) | mk (u v : T)
open T
/-- three kinds; two different ones make the third -/
def kind : T → Fin 3 | a i _ => i | mk u v => 0 - (kind u + kind v)
/-- the two makers of a rung, in their order -/
def Rung (u v : T) : Prop := ∃ i t, u = a (i + 1) t ∧ v = a (i + 2) t
/-- the things that are there: rungs, and made of two others; what the two makers of a rung make is the rung, and is not there a second time -/
def There : T → Prop | a _ _ => True | mk u v => There u ∧ There v ∧ kind u ≠ kind v ∧ ¬ Rung u v
def W := { c : T // There c }
def makers : W → W × W
  | ⟨a i t, _⟩ => (⟨a (i + 1) (t - 1), trivial⟩, ⟨a (i + 2) (t - 1), trivial⟩)
  | ⟨mk u v, h⟩ => (⟨u, h.1⟩, ⟨v, h.2.1⟩)
def other (c d : W) : Bool := kind c.1 != kind d.1
/-- a clock in whole numbers, with no first moment -/
def time : T → Int | a _ t => t | mk u v => max (time u) (time v) + 1
/-- **No beginning, and every rule obeyed.** Nothing is given. Each thing was made of two others. Each two others make a thing, and only one. A clock puts each thing after its two makers. -/
theorem no_beginning : Full (fun c => some (makers c)) other ∧ (∀ u v, other u v = true → ∃ c, makers c = (u, v)) ∧ (∀ c d, makers c = makers d → c = d) ∧
    (∀ c, time (makers c).1.1 < time c.1 ∧ time (makers c).2.1 < time c.1) ∧ ∃ c d, other c d = true := by
  have third : ∀ i j k : Fin 3, i ≠ j → (0 - (i + j) != k) = xor (i != k) (j != k) := by decide
  have step : ∀ i k : Fin 3, (i != k) = xor (i + 1 != k) (i + 2 != k) := by decide
  have two : ∀ i : Fin 3, (i + 1 != i + 2) = true := by decide
  refine ⟨⟨⟨fun c => by simp [other], fun c d => by simp only [other]; exact Bool.eq_iff_iff.2 (by simp [ne_comm]), fun c u v h d => ?_⟩, fun c u v h => ?_⟩, fun u v h => ?_, fun c d h => ?_, fun c => ?_, ⟨⟨a 0 0, trivial⟩, ⟨a 1 0, trivial⟩, rfl⟩⟩
  · have h : makers c = (u, v) := Option.some.inj h
    obtain ⟨c, hc⟩ := c
    cases c with
    | a i t => injection h with h1 h2; subst h1; subst h2; exact step i (kind d.1)
    | mk p q => injection h with h1 h2; subst h1; subst h2; exact third _ _ _ hc.2.2.1
  · have h : makers c = (u, v) := Option.some.inj h
    obtain ⟨c, hc⟩ := c
    cases c with
    | a i t => injection h with h1 h2; subst h1; subst h2; exact two i
    | mk p q => injection h with h1 h2; subst h1; subst h2; exact bne_iff_ne.2 hc.2.2.1
  · have ne : kind u.1 ≠ kind v.1 := bne_iff_ne.1 h
    by_cases r : Rung u.1 v.1
    · obtain ⟨i, t, e1, e2⟩ := r
      refine ⟨⟨a i (t + 1), trivial⟩, ?_⟩
      show ((⟨a (i + 1) (t + 1 - 1), trivial⟩, ⟨a (i + 2) (t + 1 - 1), trivial⟩) : W × W) = _
      rw [Prod.mk.injEq]
      exact ⟨Subtype.ext (by rw [e1]; show a _ (t + 1 - 1) = _; rw [Int.add_sub_cancel]), Subtype.ext (by rw [e2]; show a _ (t + 1 - 1) = _; rw [Int.add_sub_cancel])⟩
    · exact ⟨⟨mk u.1 v.1, u.2, v.2, ne, r⟩, rfl⟩
  · obtain ⟨c, hc⟩ := c; obtain ⟨d, hd⟩ := d
    cases c with
    | a i t => cases d with
      | a j s =>
        injection h with h1 _; have h1 := congrArg Subtype.val h1; injection h1 with e1 e2
        have ij : ∀ i j : Fin 3, i + 1 = j + 1 → i = j := by decide
        have e1 := ij _ _ e1; have e2 : t = s := by omega
        subst e1; subst e2; rfl
      | mk p q =>
        injection h with h1 h2; have h1 := congrArg Subtype.val h1; have h2 := congrArg Subtype.val h2
        exact absurd ⟨i, t - 1, h1.symm, h2.symm⟩ hd.2.2.2
    | mk p q => cases d with
      | a j s =>
        injection h with h1 h2; have h1 := congrArg Subtype.val h1; have h2 := congrArg Subtype.val h2
        exact absurd ⟨j, s - 1, h1, h2⟩ hc.2.2.2
      | mk p' q' =>
        injection h with h1 h2; have h1 := congrArg Subtype.val h1; have h2 := congrArg Subtype.val h2
        have h1 : p = p' := h1; have h2 : q = q' := h2
        subst h1; subst h2; rfl
  · obtain ⟨c, hc⟩ := c
    cases c with
    | a i t => exact ⟨Int.sub_lt_self _ (by decide), Int.sub_lt_self _ (by decide)⟩
    | mk p q => exact ⟨Int.lt_add_one_of_le (Int.le_max_left _ _), Int.lt_add_one_of_le (Int.le_max_right _ _)⟩
/-! ## 4. Fewer than two given -/
/-- s is given; each other thing was made of s and the one before it -/
def spiral : Past (Option Int) := fun c => match c with | none => none | some t => some (none, some (t - 1))
/-- three kinds: s; and by turns two others -/
def turnBy : Option Int → Fin 3 | none => 0 | some t => if t % 2 = 0 then 1 else 2
/-- **One given thing is enough,** if going back need not stop. No loop: each made thing is one later than its made maker. -/
theorem one_given : Full spiral (fun c d => turnBy c != turnBy d) ∧ (∀ c, spiral c = none ↔ c = none) ∧ (∀ c d, spiral c = spiral d → spiral c ≠ none → c = d) := by
  have third : ∀ k : Fin 3, ((1 : Fin 3) != k) = xor ((0 : Fin 3) != k) ((2 : Fin 3) != k) ∧ ((2 : Fin 3) != k) = xor ((0 : Fin 3) != k) ((1 : Fin 3) != k) := by decide
  refine ⟨⟨⟨fun c => by simp, fun c d => Bool.eq_iff_iff.2 (by simp [ne_comm]), fun c u v h d => ?_⟩, fun c u v h => ?_⟩, fun c => ?_, fun c d h ne => ?_⟩
  · cases c with
    | none => cases h
    | some t =>
      injection h with h; injection h with h1 h2; subst h1; subst h2
      show (turnBy (some t) != _) = xor ((0 : Fin 3) != _) (turnBy (some (t - 1)) != _)
      by_cases e : t % 2 = 0
      · have o : ¬ (t - 1) % 2 = 0 := by omega
        simp only [turnBy, e, o, if_true, if_false]; exact (third _).1
      · have o : (t - 1) % 2 = 0 := by omega
        simp only [turnBy, e, o, if_true, if_false]; exact (third _).2
  · cases c with
    | none => cases h
    | some t =>
      injection h with h; injection h with h1 h2; subst h1; subst h2
      have nz : ∀ t : Int, ((0 : Fin 3) != turnBy (some t)) = true := fun t => by
        by_cases e : t % 2 = 0
        · simp only [turnBy, e, if_true]; decide
        · simp only [turnBy, e, if_false]; decide
      exact nz _
  · cases c with
    | none => exact ⟨fun _ => rfl, fun _ => rfl⟩
    | some t => exact ⟨fun h => (by cases h), fun h => (by cases h)⟩
  · cases c with
    | none => exact absurd rfl ne
    | some t => cases d with
      | none => cases h
      | some s => injection h with h; injection h with _ h; injection h with h; exact congrArg some (by omega)
/-- **None given, three in a loop:** each is made of the two others. -/
theorem three_in_a_loop : Full (fun c : Fin 3 => some (c + 1, c + 2)) (fun c d => c != d) := by
  refine ⟨⟨by decide, by decide, fun c u v h d => ?_⟩, fun c u v h => ?_⟩
  · injection h with h; injection h with h1 h2; subst h1; subst h2; revert c d; decide
  · injection h with h; injection h with h1 h2; subst h1; subst h2; revert c; decide
/-! ## 5. The fact and the rule -/
variable {M : Type} (F : Frame M)
/-- "all of it" holds in silence, with nothing made: the rule does not hold the fact -/
theorem rule_without_fact {S : Rec M} (q : ∀ s ∈ S, ∀ t ∈ S, F.B (mean F s) (mean F t) = false) : Settled.Any F (fun _ => S) ∧ Settled.NothingLeftOut F (fun _ => S) :=
  ⟨⟨fun _ _ h => h, fun _ _ h => .inl h⟩, fun _ u v hu hv b => by rw [q u hu v hv] at b; cases b⟩
/-- two others are there, and nothing is ever made: the fact does not hold the rule -/
theorem fact_without_rule : let R : Nat → Rec (Fin 4) := fun _ => [x, y]
    Settled.Any one R ∧ one.B (mean one x) (mean one y) = true ∧ ¬ Settled.NothingLeftOut one R :=
  ⟨⟨fun _ _ h => h, fun _ _ h => .inl h⟩, by decide, fun no => by
    obtain ⟨m, h⟩ := no 0 x y (.head _) (.tail _ (.head _)) (by decide)
    rcases List.mem_cons.1 h with h | h
    · cases h
    · cases List.mem_singleton.1 h⟩
end Audit28
#print axioms Audit28.silence_needs_nothing_made
#print axioms Audit28.ladder_tells
#print axioms Audit28.no_beginning
#print axioms Audit28.one_given
#print axioms Audit28.three_in_a_loop
#print axioms Audit28.rule_without_fact
#print axioms Audit28.fact_without_rule
