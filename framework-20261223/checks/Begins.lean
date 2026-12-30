/-
Begins.lean -- every record begins with a difference that it does not explain. Lean 4.15.0 core only. No imports. No `sorry`.
Must anything be given, or could everything have been made? (After steps 176 and 180 the start is all that comes from outside.)
`Past`: each thing was given, or made of two things. `Full`: the rules. Nothing is other to itself; the same both ways; what u and v make is other to d when just one of them is; only two others make something.
No beginning is assumed: a past may go back without end. A record is finite (F20), and holds any finitely many things of such a world.
1. `every_record_begins`  let a record hold a thing and its two makers, and let nothing have gone into its own making. Then two things that went into it are in the record, other to each other, and the making of neither is in the record.
2. `one_is_not_enough`    so a record in which only one thing comes unexplained holds nothing with its makers.
3. `no_beginning`         and the rules ask for no more than that: there is a world in which NOTHING is given and all of them hold, "all of it" (each two others make a thing), one thing only for each two, and a clock that puts each thing after its makers.
                          (By the auditor, round 28.)
So "given" is said of a record: not made in it. Whether it was made before, the record does not say.
-/
namespace Begins
/-- each thing was given (`none`), or made of two things -/
abbrev Past (W : Type) := W → Option (W × W)
structure Full {W : Type} (p : Past W) (B : W → W → Bool) : Prop where
  self : ∀ a, B a a = false
  symm : ∀ a b, B a b = B b a
  adds : ∀ c u v, p c = some (u, v) → ∀ d, B c d = xor (B u d) (B v d)
  others : ∀ c u v, p c = some (u, v) → B u v = true
/-- a went into the making of c -/
inductive Into {W : Type} (p : Past W) : W → W → Prop
  | one {a c u v : W} : p c = some (u, v) → a = u ∨ a = v → Into p a c
  | more {a b c : W} : Into p a b → Into p b c → Into p a c
/-- the record P holds the making of c: c and both its makers -/
def Explains {W : Type} (p : Past W) (P : List W) (c : W) : Prop := ∃ u v, p c = some (u, v) ∧ u ∈ P ∧ v ∈ P
/-! ## 1. Every record begins -/
/-- in a finite list where each has one below it, something is below itself -/
theorem goes_round {A : Type} {R : A → A → Prop} (tr : ∀ {a b c}, R a b → R b c → R a c) : ∀ (n : Nat) (l : List A), l.length = n → l ≠ [] → (∀ a ∈ l, ∃ b ∈ l, R b a) → ∃ a, R a a := by
  intro n; induction n with
  | zero => intro l e ne; exact absurd (List.length_eq_zero.1 e) ne
  | succ n ih =>
    intro l e ne h
    cases l with
    | nil => exact absurd rfl ne
    | cons a l =>
      have e : l.length = n := Nat.succ.inj e
      obtain ⟨b, hb, rb⟩ := h a (.head _)
      rcases List.mem_cons.1 hb with hb | hb
      · exact ⟨a, hb ▸ rb⟩
      · refine ih l e (fun k => by rw [k] at hb; cases hb) fun c hc => ?_
        obtain ⟨d, hd, rd⟩ := h c (.tail _ hc)
        rcases List.mem_cons.1 hd with hd | hd
        · exact ⟨b, hb, tr rb (hd ▸ rd)⟩
        · exact ⟨d, hd, rd⟩
/-- what holds of a thing when it holds of all in the record that went into it, holds of all in the record -/
theorem climb {W : Type} {p : Past W} (nl : ∀ c, ¬ Into p c c) (P : List W) {Q : W → Prop} (up : ∀ c ∈ P, (∀ a ∈ P, Into p a c → Q a) → Q c) : ∀ c ∈ P, Q c := fun c hc =>
  Classical.byContradiction fun no => by
    let bad := P.filter fun a => @decide (¬ Q a) (Classical.propDecidable _)
    have mem : ∀ {a}, a ∈ bad ↔ a ∈ P ∧ ¬ Q a := fun {a} => by
      show a ∈ P.filter _ ↔ _; rw [List.mem_filter, @decide_eq_true_iff _ (Classical.propDecidable _)]
    obtain ⟨a, h⟩ := goes_round (R := Into p) .more bad.length bad rfl (fun e => by have := mem.2 ⟨hc, no⟩; rw [e] at this; cases this) fun a ha =>
      Classical.byContradiction fun none => (mem.1 ha).2 (up a (mem.1 ha).1 fun b hb i => Classical.byContradiction fun nb => none ⟨b, mem.2 ⟨hb, nb⟩, i⟩)
    exact nl a h
/-- **Every record begins with a difference that it does not explain.** -/
theorem every_record_begins {W : Type} {p : Past W} {B : W → W → Bool} (f : Full p B) (nl : ∀ c, ¬ Into p c c) (P : List W) {c : W} (ex : Explains p P c) :
    ∃ s ∈ P, ∃ t ∈ P, B s t = true ∧ Into p s c ∧ Into p t c ∧ ¬ Explains p P s ∧ ¬ Explains p P t := by
  have item : ∀ m, ∀ a ∈ P, B a m = true → ∃ s ∈ P, (s = a ∨ Into p s a) ∧ ¬ Explains p P s ∧ B s m = true := fun m =>
    climb nl P (Q := fun a => B a m = true → ∃ s ∈ P, (s = a ∨ Into p s a) ∧ ¬ Explains p P s ∧ B s m = true) fun a ha ih b => by
      by_cases e : Explains p P a
      · obtain ⟨u, v, e, hu, hv⟩ := e
        rw [f.adds a u v e] at b
        have go : ∀ w ∈ P, (w = u ∨ w = v) → B w m = true → ∃ s ∈ P, (s = a ∨ Into p s a) ∧ ¬ Explains p P s ∧ B s m = true := fun w hw o bw => by
          obtain ⟨s, hs, i, n, bs⟩ := ih w hw (.one e o) bw
          exact ⟨s, hs, .inr (i.elim (fun i => .one e (i ▸ o)) fun i => .more i (.one e o)), n, bs⟩
        cases hu' : B u m with
        | true => exact go u hu (.inl rfl) hu'
        | false => rw [hu'] at b; exact go v hv (.inr rfl) (by simpa using b)
      · exact ⟨a, ha, .inl rfl, e, b⟩
  obtain ⟨u, v, e, hu, hv⟩ := ex
  obtain ⟨s, hs, is, ns, bs⟩ := item v u hu (f.others c u v e)
  obtain ⟨t, ht, it, nt, bt⟩ := item s v hv ((f.symm v s).trans bs)
  exact ⟨s, hs, t, ht, (f.symm s t).trans bt, is.elim (fun i => .one e (.inl i)) fun i => .more i (.one e (.inl rfl)), it.elim (fun i => .one e (.inr i)) fun i => .more i (.one e (.inr rfl)), ns, nt⟩
/-- **One is not enough.** If all but one thing of a record is explained in it, nothing in it is. -/
theorem one_is_not_enough {W : Type} {p : Past W} {B : W → W → Bool} (f : Full p B) (nl : ∀ c, ¬ Into p c c) (P : List W) {s : W} (all : ∀ c ∈ P, c = s ∨ Explains p P c) : ∀ c, ¬ Explains p P c := fun c ex => by
  obtain ⟨a, ha, b, hb, o, _, _, na, nb⟩ := every_record_begins f nl P ex
  rw [(all a ha).resolve_right na, (all b hb).resolve_right nb, f.self] at o; cases o
/-! ## 2. A world with no beginning that obeys everything -/
/-- a ladder: at each time t three rungs a i t, each made of the other two of the time before. And written-out things over it. -/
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
  refine ⟨⟨fun c => by simp [other], fun c d => by simp only [other]; exact Bool.eq_iff_iff.2 (by simp [ne_comm]), fun c u v h d => ?_, fun c u v h => ?_⟩, fun u v h => ?_, fun c d h => ?_, fun c => ?_, ⟨⟨a 0 0, trivial⟩, ⟨a 1 0, trivial⟩, rfl⟩⟩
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
#print axioms goes_round
#print axioms every_record_begins
#print axioms one_is_not_enough
#print axioms no_beginning
end Begins
