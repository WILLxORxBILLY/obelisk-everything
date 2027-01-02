/-
First.lean -- must anything be given, or could everything have been made? Lean 4.15.0 core only. No `sorry`. Imports OneStart, Settled, Order.
Steps 176 and 180 leave one thing that comes from outside: the start. Is it needed, and how much of it?
ANY PAST AT ALL (`Past`: each thing is given, or was made of two things; no first act is assumed, and a thing may even go round into itself).
1. `silence_fits`             the table in which nothing is other to anything obeys the rules of comparison (F2's first two lines, and "adds up"). So F2's third line does not follow from them.
                              (Not every rule of the chain: that only two OTHERS make something is left out of `Rules`. With it silence fits only where nothing was made: `Audit28.silence_needs_nothing_made`.)
2. `the_difference_is_given`  if what is given and the making settle who is other to whom, and any two at all are other, then two GIVEN things are other.
   `an_end_settles`           if going back from maker to maker always stops (D3, F11, F20: finite), they do settle it.  `so_two_are_given`: so then two given things are other.
3. `only_one_thing`           if nothing is given, and things that were made alike all the way back are one, then there is one thing only, and it is other to nothing. (No decision says that premise.)
4. `ladder`                   the limit of this: a past with no beginning, in which all was made of two others, does obey the rules. By the rules of comparison alone it could be silent too (`ladder_silent`); with "only others make" its making tells the whole table (`Audit28.ladder_tells`).
RUNS, one act after another from a record S (F20).
5. `from_nothing`             from the empty record nothing is ever made.  `silent_stays`: nor from a record in which no two are other. So one given thing is not enough.
6. `two_given_others`         in every made thing there are two start items, other to each other, that went into it.
7. `they_start_it_all`        and what is made of these two is a copy of the whole world of one x and one y.
8. `swap`                     x and y can change places: that keeps the world, its making and its otherness. So neither is marked. What is given is one difference with two ends.
9. `other_to_itself`          each premise removed: could a thing be other to itself, one given thing would be enough.
-/
import OneStart
import Settled
import Order
namespace First
open OnlyThoseTwo Thing Now OneStart
/-! ## Any past at all -/
/-- each thing was given (`none`), or made of two things -/
abbrev Past (W : Type) := W → Option (W × W)
/-- the rules of comparison: nothing is other to itself; the same both ways; what u and v make is other to d when just one of the two is -/
structure Rules {W : Type} (p : Past W) (B : W → W → Bool) : Prop where
  self : ∀ a, B a a = false
  symm : ∀ a b, B a b = B b a
  adds : ∀ c u v, p c = some (u, v) → ∀ d, B c d = xor (B u d) (B v d)
/-- **Silence fits.** -/
theorem silence_fits {W : Type} (p : Past W) : Rules p (fun _ _ => false) := ⟨fun _ => rfl, fun _ _ => rfl, fun _ _ _ _ _ => rfl⟩
/-- the given things, the making and the rules settle the table -/
def Settle {W : Type} (p : Past W) (B : W → W → Bool) : Prop := ∀ B', Rules p B' → (∀ s t, p s = none → p t = none → B' s t = B s t) → ∀ c d, B' c d = B c d
/-- **The difference is given.** -/
theorem the_difference_is_given {W : Type} {p : Past W} {B : W → W → Bool} (se : Settle p B) {c d : W} (o : B c d = true) : ∃ s t, p s = none ∧ p t = none ∧ B s t = true :=
  Classical.byContradiction fun no => by
    have := se _ (silence_fits p) (fun s t hs ht => (Bool.eq_false_iff.2 fun h => no ⟨s, t, hs, ht, h⟩).symm) c d
    rw [o] at this; exact absurd this (by decide)
/-- one was a maker of the other -/
def Maker {W : Type} (p : Past W) (a c : W) : Prop := ∃ u v, p c = some (u, v) ∧ (a = u ∨ a = v)
/-- **A past that comes to an end settles the table.** If going back from maker to maker always stops, the given things and the making settle who is other to whom. -/
theorem an_end_settles {W : Type} {p : Past W} (wf : ∀ c, Acc (Maker p) c) {B : W → W → Bool} (r : Rules p B) : Settle p B := by
  intro B' r' g
  have one : ∀ s, p s = none → ∀ c, B' c s = B c s := fun s hs c => by
    induction wf c with
    | intro c _ ih => cases h : p c with
      | none => exact g c s h hs
      | some m => rw [r'.adds c m.1 m.2 h, r.adds c m.1 m.2 h, ih _ ⟨_, _, h, .inl rfl⟩, ih _ ⟨_, _, h, .inr rfl⟩]
  intro c d
  induction wf d with
  | intro d _ ih => cases h : p d with
    | none => exact one d h c
    | some m =>
      rw [r'.symm c d, r.symm c d, r'.adds d m.1 m.2 h, r.adds d m.1 m.2 h, r'.symm m.1, r'.symm m.2, r.symm m.1, r.symm m.2, ih _ ⟨_, _, h, .inl rfl⟩, ih _ ⟨_, _, h, .inr rfl⟩]
/-- so: if going back always stops, and any two at all are other, then two given things are -/
theorem so_two_are_given {W : Type} {p : Past W} (wf : ∀ c, Acc (Maker p) c) {B : W → W → Bool} (r : Rules p B) {c d : W} (o : B c d = true) : ∃ s t, p s = none ∧ p t = none ∧ B s t = true :=
  the_difference_is_given (an_end_settles wf r) o
/-- R matches things that were made alike: given ones only with themselves, made ones when their makers match -/
def Match {W : Type} (p : Past W) (R : W → W → Prop) : Prop :=
  ∀ a b, R a b → (p a = none ∧ a = b) ∨ ∃ u v u' v', p a = some (u, v) ∧ p b = some (u', v') ∧ R u u' ∧ R v v'
/-- **One thing only.** Premise, said by no decision: things made alike all the way back are one. If nothing is given, all things are one, and nothing is other. -/
theorem only_one_thing {W : Type} {p : Past W} (one : ∀ R, Match p R → ∀ a b, R a b → a = b) (all : ∀ c, p c ≠ none) : (∀ a b : W, a = b) ∧ ∀ B, Rules p B → ∀ a b, B a b = false := by
  have eq : ∀ a b : W, a = b := fun a b => one (fun _ _ => True) (fun a b _ => by
    cases ha : p a with
    | none => exact absurd ha (all a)
    | some m => cases hb : p b with
      | none => exact absurd hb (all b)
      | some n => exact .inr ⟨m.1, m.2, n.1, n.2, rfl, rfl, trivial, trivial⟩) a b trivial
  exact ⟨eq, fun B r a b => by rw [eq a b]; exact r.self b⟩
/-- three things at each time, each made of the other two of the time before; no first time -/
def ladder : Past (Fin 3 × Int) := fun c => some ((c.1 + 1, c.2 - 1), (c.1 + 2, c.2 - 1))
def apart : Fin 3 × Int → Fin 3 × Int → Bool := fun c d => c.1 != d.1
/-- **A past with no beginning obeys the rules:** all was made, always of two others, each earlier than what they make. -/
theorem ladder_fits : Rules ladder apart ∧ (∀ c, ladder c ≠ none) ∧ (∀ c u v, ladder c = some (u, v) → apart u v = true ∧ u.2 < c.2 ∧ v.2 < c.2) ∧ apart (0, 0) (1, 0) = true := by
  refine ⟨⟨fun a => by simp [apart], fun a b => by simp only [apart]; exact Bool.eq_iff_iff.2 (by simp [ne_comm]), fun c u v h d => ?_⟩, fun c h => (by cases h), fun c u v h => ?_, rfl⟩
  · injection h with h; injection h with h1 h2; subst h1; subst h2
    have : ∀ a b : Fin 3, (a != b) = xor (a + 1 != b) (a + 2 != b) := by decide
    exact this c.1 d.1
  · injection h with h; injection h with h1 h2; subst h1; subst h2
    have : ∀ a : Fin 3, (a + 1 != a + 2) = true := by decide
    exact ⟨this c.1, Int.sub_lt_self _ (by decide), Int.sub_lt_self _ (by decide)⟩
/-- by the rules of comparison alone the same past could be silent too -/
theorem ladder_silent : Rules ladder (fun _ _ => false) ∧ ¬ Settle ladder apart :=
  ⟨silence_fits _, fun se => by have := se _ (silence_fits _) (fun s _ h => by cases h) (0, 0) (1, 0); exact absurd this (by decide)⟩
/-! ## Runs -/
variable {M : Type} (F : Frame M)
/-- **Silent stays.** From a record in which no two are other, nothing is ever made. -/
theorem silent_stays {S T : Rec M} (q : ∀ s ∈ S, ∀ t ∈ S, F.B (mean F s) (mean F t) = false) (r : Settled.Reach F S T) : T = S := by
  induction r with
  | here => rfl
  | act _ hu hv b ih => rw [ih] at hu hv; rw [q _ hu _ hv] at b; exact absurd b (by decide)
theorem from_nothing {T : Rec M} (r : Settled.Reach F [] T) : T = [] := silent_stays F (fun _ h => by cases h) r
theorem one_is_not_enough {s : Thing M} {T : Rec M} (r : Settled.Reach F [s] T) : T = [s] :=
  silent_stays F (fun a ha b hb => by rw [List.mem_singleton.1 ha, List.mem_singleton.1 hb]; exact F.self _) r
/-- d is c or went into it -/
def InOr (d c : Thing M) : Prop := d = c ∨ Order.In d c
/-- if something is other to c, some start item in c is -/
theorem some_item {S : Rec M} {c : Thing M} (h : From F S c) (m : M) : F.B (mean F c) m = true → ∃ s ∈ S, InOr s c ∧ F.B (mean F s) m = true := by
  induction h with
  | @there c h => exact fun b => ⟨c, h, .inl rfl, b⟩
  | @made u v _ _ _ iu iv =>
    intro b
    have e : F.B (mean F (made u v)) m = xor (F.B (mean F u) m) (F.B (mean F v) m) := by simp only [mean]; rw [F.symm, F.B_add, F.symm m, F.symm m]
    cases hu : F.B (mean F u) m with
    | true => obtain ⟨s, hs, i, bs⟩ := iu hu
              exact ⟨s, hs, .inr (i.elim (fun e => e ▸ .left) .goL), bs⟩
    | false =>
      rw [e, hu] at b
      obtain ⟨s, hs, i, bs⟩ := iv (by simpa using b)
      exact ⟨s, hs, .inr (i.elim (fun e => e ▸ .right) .goR), bs⟩
/-- **Two given others.** In every made thing there are two start items, other to each other, that went into it. -/
theorem two_given_others {S : Rec M} {u v : Thing M} (hu : From F S u) (hv : From F S v) (b : F.B (mean F u) (mean F v) = true) :
    ∃ s ∈ S, ∃ t ∈ S, Order.In s (made u v) ∧ Order.In t (made u v) ∧ F.B (mean F s) (mean F t) = true := by
  obtain ⟨s, hs, is, bs⟩ := some_item F hu _ b
  obtain ⟨t, ht, it, bt⟩ := some_item F hv (mean F s) (by rw [F.symm]; exact bs)
  exact ⟨s, hs, t, ht, is.elim (fun e => e ▸ .left) .goL, it.elim (fun e => e ▸ .right) .goR, by rw [F.symm]; exact bt⟩
/-- **They start it all.** If anything was made, two given things are other, and what is made of them is a copy of the world of one x and one y. -/
theorem they_start_it_all {S : Rec M} {u v : Thing M} (hu : From F S u) (hv : From F S v) (b : F.B (mean F u) (mean F v) = true) :
    ∃ s ∈ S, ∃ t ∈ S, F.B (mean F s) (mean F t) = true ∧ (∀ c, From one [x, y] c → From F S (put (to s t) c)) ∧
      (∀ c d, From one [x, y] c → From one [x, y] d → put (to s t) c = put (to s t) d → c = d) ∧
      ∀ c d, From one [x, y] c → From one [x, y] d → F.B (mean F (put (to s t) c)) (mean F (put (to s t) d)) = one.B (mean one c) (mean one d) := by
  obtain ⟨s, hs, t, ht, _, _, o⟩ := two_given_others F hu hv b
  exact ⟨s, hs, t, ht, o, every_pair_starts_it_all F (.there hs) (.there ht) o⟩
/-- x and y change places, in everything -/
def turnover : Thing (Fin 4) → Thing (Fin 4) := put (to y x)
/-- **Neither end is marked.** -/
theorem swap : turnover x = y ∧ turnover y = x ∧ (∀ u v, turnover (made u v) = made (turnover u) (turnover v)) ∧ (∀ c, From one [x, y] c → From one [x, y] (turnover c) ∧ turnover (turnover c) = c) ∧
    ∀ c d, From one [x, y] c → From one [x, y] d → one.B (mean one (turnover c)) (mean one (turnover d)) = one.B (mean one c) (mean one d) := by
  have fx : From one [x, y] x := .there (.head _)
  have fy : From one [x, y] y := .there (.tail _ (.head _))
  have h := every_pair_starts_it_all one fy fx (by decide)
  refine ⟨rfl, rfl, fun _ _ => rfl, fun c hc => ⟨h.1 c hc, ?_⟩, h.2.2⟩
  induction hc with
  | there k => rcases List.mem_cons.1 k with k | k
               · rw [k]; rfl
               · rw [List.mem_singleton.1 k]; rfl
  | made _ _ _ iu iv => show made (turnover (turnover _)) (turnover (turnover _)) = _; rw [iu, iv]
/-- **Where the two comes from.** Drop "nothing is other to itself", and one given thing is enough: s other to s makes [s, s], which is other to nothing. -/
theorem other_to_itself : ∃ (p : Past Bool) (B : Bool → Bool → Bool), p true = none ∧ p false = some (true, true) ∧ B true true = true ∧ (∀ a b, B a b = B b a) ∧ (∀ c u v, p c = some (u, v) → ∀ d, B c d = xor (B u d) (B v d)) := by
  refine ⟨fun c => if c then none else some (true, true), fun a b => a && b, rfl, rfl, rfl, by decide, fun c u v h d => ?_⟩
  cases c with
  | true => cases h
  | false => injection h with h; injection h with h1 h2; subst h1; subst h2; cases d <;> rfl
#print axioms silence_fits
#print axioms the_difference_is_given
#print axioms an_end_settles
#print axioms so_two_are_given
#print axioms only_one_thing
#print axioms ladder_fits
#print axioms ladder_silent
#print axioms from_nothing
#print axioms one_is_not_enough
#print axioms two_given_others
#print axioms they_start_it_all
#print axioms swap
#print axioms other_to_itself
end First
