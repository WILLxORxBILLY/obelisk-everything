/-
Which.lean -- "present state": which meanings are present, or how many of each? Lean 4.15.0 core only. No `sorry`. Imports Past.
A world is what has been made so far from one x and one y; every two others may act; each thing is there once.
F22: a state must carry over: what is read now, with the next act, fixes what is read after it.
-/
import Past
namespace Which
open Finite (Item)
open Past (mean2 B2 add2 oth)
def put (S : List Item) (w : Item) : List Item := if w ∈ S then S else S ++ [w]
/-- the worlds that can come about -/
inductive World : List Item → Prop where
  | start : World [Finite.X, Finite.Y]
  | act {S} (u v : Item) : World S → u ∈ S → v ∈ S → oth u v = true → World (put S (.made u v))
/-- **F22's demand on a reading:** if two worlds read the same, they still read the same after the same act. (Asked only for acts that both worlds allow.) -/
def IsState {R : Type} (r : List Item → R) : Prop := ∀ S S', World S → World S' → r S = r S' → ∀ u v, u ∈ S → v ∈ S → u ∈ S' → v ∈ S' → oth u v = true → r (put S (.made u v)) = r (put S' (.made u v))
/-- which meanings are present -/
def which (S : List Item) (m : Bool × Bool) : Prop := ∃ w, w ∈ S ∧ mean2 w = m
/-- how many things of each meaning are present -/
def count (S : List Item) (m : Bool × Bool) : Nat := S.countP (fun w => mean2 w == m)
def odd (S : List Item) : Bool := S.length % 2 == 1
theorem mem_put (S : List Item) (w x : Item) : x ∈ put S w ↔ x ∈ S ∨ x = w := by
  unfold put; split
  · next h => exact ⟨.inl, fun k => k.elim id (fun e => e ▸ h)⟩
  · rw [List.mem_append, List.mem_singleton]
/-! ## 1. "Which" is a state, and it is read off the meanings alone -/
theorem which_after (S : List Item) (u v : Item) : which (put S (.made u v)) = fun m => which S m ∨ add2 (mean2 u) (mean2 v) = m := by
  funext m; apply propext; constructor
  · rintro ⟨w, h, e⟩; rcases (mem_put _ _ _).mp h with h | h
    · exact .inl ⟨w, h, e⟩
    · subst h; exact .inr e
  · rintro (⟨w, h, e⟩ | e)
    · exact ⟨w, (mem_put _ _ _).mpr (.inl h), e⟩
    · exact ⟨_, (mem_put _ _ _).mpr (.inr rfl), e⟩
theorem which_is_state : IsState which := fun S S' _ _ h u v _ _ _ _ _ => by rw [which_after, which_after, h]
/-- it also carries over when two parts are joined -/
theorem which_joins (S T : List Item) : which (S ++ T) = fun m => which S m ∨ which T m := by
  funext m; apply propext; constructor
  · rintro ⟨w, h, e⟩; exact (List.mem_append.mp h).imp (fun h => ⟨w, h, e⟩) (fun h => ⟨w, h, e⟩)
  · rintro (⟨w, h, e⟩ | ⟨w, h, e⟩)
    · exact ⟨w, List.mem_append.mpr (.inl h), e⟩
    · exact ⟨w, List.mem_append.mpr (.inr h), e⟩
/-! ## 2. "How many" is not a state -/
def xy : Item := .made Finite.X Finite.Y
def yx : Item := .made Finite.Y Finite.X
/-- **The collision.** Two worlds with the same count of every meaning; the same act; different counts after it. The one difference is which of [x, y] and [y, x] was made: a derivation. -/
theorem count_collides : World [Finite.X, Finite.Y, xy] ∧ World [Finite.X, Finite.Y, yx] ∧ count [Finite.X, Finite.Y, xy] = count [Finite.X, Finite.Y, yx] ∧
    count (put [Finite.X, Finite.Y, xy] xy) (true, true) = 1 ∧ count (put [Finite.X, Finite.Y, yx] xy) (true, true) = 2 :=
  ⟨.act Finite.X Finite.Y .start (by decide) (by decide) rfl, .act Finite.Y Finite.X .start (by decide) (by decide) rfl,
   by funext m; obtain ⟨a, b⟩ := m; cases a <;> cases b <;> decide, by decide, by decide⟩
theorem count_no_state : ¬ IsState count := fun h => by
  obtain ⟨a, b, e, c1, c2⟩ := count_collides
  have := congrFun (h _ _ a b e Finite.X Finite.Y (by decide) (by decide) (by decide) (by decide) rfl) (true, true)
  rw [show Item.made Finite.X Finite.Y = xy from rfl, c1, c2] at this; cases this
/-- joining: the same two parts by count, and different counts for the whole -/
theorem count_does_not_join : count (put (put [Finite.X, Finite.Y] xy) xy) (true, true) = 1 ∧ count (put (put [Finite.X, Finite.Y] xy) yx) (true, true) = 2 := by decide
/-! ## 3. A state that knows even "odd or even" knows every derivation -/
theorem has_start {S : List Item} (h : World S) : ∀ i, i < 2 → Item.start i ∈ S := by
  induction h with
  | start => intro i h; rcases (by omega : i = 0 ∨ i = 1) with e | e <;> subst e <;> decide
  | act u v _ _ _ _ ih => exact fun i h => (mem_put _ _ _).mpr (.inl (ih i h))
theorem only_two {S : List Item} (h : World S) : ∀ i, Item.start i ∈ S → i < 2 := by
  induction h with
  | start => intro i h; have h : Item.start i = Finite.X ∨ Item.start i = Finite.Y := by simpa using h
             rcases h with e | e <;> cases e <;> decide
  | act u v _ _ _ _ ih => exact fun i h => ((mem_put _ _ _).mp h).elim (ih i) (fun e => by cases e)
theorem makers {S : List Item} (h : World S) : ∀ u v, Item.made u v ∈ S → u ∈ S ∧ v ∈ S ∧ oth u v = true := by
  induction h with
  | start => intro u v h; have h : Item.made u v = Finite.X ∨ Item.made u v = Finite.Y := by simpa using h
             rcases h with e | e <;> cases e
  | act a b _ ha hb o ih =>
    intro u v h; rcases (mem_put _ _ _).mp h with h | h
    · obtain ⟨p, q, r⟩ := ih u v h; exact ⟨(mem_put _ _ _).mpr (.inl p), (mem_put _ _ _).mpr (.inl q), r⟩
    · cases h; exact ⟨(mem_put _ _ _).mpr (.inl ha), (mem_put _ _ _).mpr (.inl hb), o⟩
/-- what is used: a reading from which one can tell whether an act added something -/
def SeesNew {R : Type} (r : List Item → R) : Prop := ∀ S S', World S → World S' → r S = r S' → ∀ u v, u ∈ S → v ∈ S → u ∈ S' → v ∈ S' → oth u v = true → (Item.made u v ∈ S ↔ Item.made u v ∈ S')
theorem new_knows_all {R : Type} (r : List Item → R) (n : SeesNew r) {S S' : List Item} (h : World S) (h' : World S') (e : r S = r S') : ∀ w, w ∈ S ↔ w ∈ S' := by
  have go : ∀ {S S' : List Item}, World S → World S' → r S = r S' → ∀ w, w ∈ S → w ∈ S' := by
    intro S S' h h' e w; induction w with
    | start i => exact fun k => has_start h' i (only_two h i k)
    | made u v iu iv => intro k; obtain ⟨a, b, o⟩ := makers h u v k; exact (n S S' h h' e u v a b (iu a) (iv b) o).mp k
  exact fun w => ⟨go h h' e w, go h' h e.symm w⟩
/-- **If a reading is a state and shows whether the number of things is odd or even, then two worlds that read the same hold exactly the same things, made in the same way.** So such a reading knows every derivation. -/
theorem odd_knows_all {R : Type} (r : List Item → R) (st : IsState r) (f : R → Bool) (sees : ∀ S, World S → f (r S) = odd S) {S S' : List Item} (h : World S) (h' : World S') (e : r S = r S') : ∀ w, w ∈ S ↔ w ∈ S' := by
  have flip : ∀ (S : List Item) (w : Item), w ∉ S → odd (put S w) = !odd S := by
    intro S w n; unfold put odd; rw [if_neg n, List.length_append]
    rcases Nat.mod_two_eq_zero_or_one S.length with q | q
    · rw [q, show (S.length + [w].length) % 2 = 1 by simp; omega]; rfl
    · rw [q, show (S.length + [w].length) % 2 = 0 by simp; omega]; rfl
  have same : ∀ (S : List Item) (w : Item), w ∈ S → odd (put S w) = odd S := fun S w k => by unfold put; rw [if_pos k]
  refine new_knows_all r (fun S S' h h' e u v a b a' b' o => ?_) h h' e
  have q := congrArg f (st S S' h h' e u v a b a' b' o)
  rw [sees _ (.act u v h a b o), sees _ (.act u v h' a' b' o)] at q
  have q0 : odd S = odd S' := by rw [← sees S h, ← sees S' h', e]
  constructor
  · intro k; apply Classical.byContradiction; intro n; rw [same _ _ k, flip _ _ n, q0] at q; cases c : odd S' <;> rw [c] at q <;> cases q
  · intro k; apply Classical.byContradiction; intro n; rw [same _ _ k, flip _ _ n, q0] at q; cases c : odd S' <;> rw [c] at q <;> cases q
/-- the same for "how many of each meaning" -/
theorem count_knows_all {R : Type} (r : List Item → R) (st : IsState r) (f : R → (Bool × Bool) → Nat) (sees : ∀ S, World S → f (r S) = count S) {S S' : List Item} (h : World S) (h' : World S') (e : r S = r S') : ∀ w, w ∈ S ↔ w ∈ S' := by
  have total : ∀ S : List Item, count S (true, false) + count S (false, true) + count S (true, true) + count S (false, false) = S.length := by
    intro S; induction S with
    | nil => rfl
    | cons a S ih => simp only [count, List.countP_cons, List.length_cons] at ih ⊢; generalize mean2 a = p; obtain ⟨a, b⟩ := p; cases a <;> cases b <;> simp <;> omega
  exact odd_knows_all r st (fun c => (f c (true, false) + f c (false, true) + f c (true, true) + f c (false, false)) % 2 == 1) (fun S hS => by simp only [sees S hS]; rw [total]; rfl) h h' e
/-- the demand can be met: the whole record is a state, and it shows the counts. So the theorem is not empty; it says that this is the only way. -/
theorem record_is_state : IsState (fun S (w : Item) => w ∈ S) := fun S S' _ _ h u v _ _ _ _ _ => by
  funext w; apply propext
  have := fun w => iff_of_eq (congrFun h w); exact ⟨fun k => (mem_put _ _ _).mpr (((mem_put _ _ _).mp k).imp (this w).mp id), fun k => (mem_put _ _ _).mpr (((mem_put _ _ _).mp k).imp (this w).mpr id)⟩
/-! ## 4. The other sense of "how many": how often it was done -/
/-- If every act is counted again, the counts do carry over. But then they count acts: do x with y twice, and the things are the same while the count is not. That is read off the trace, not off what is present. -/
theorem events_carry_over (S S' : List Item) (h : count S = count S') (u v : Item) : count (S ++ [.made u v]) = count (S' ++ [.made u v]) := by
  funext m; have := congrFun h m; unfold count at *; rw [List.countP_append, List.countP_append, this]
theorem events_read_the_trace : (∀ w, w ∈ [Finite.X, Finite.Y, xy] ↔ w ∈ [Finite.X, Finite.Y, xy, xy]) ∧ count [Finite.X, Finite.Y, xy] (true, true) ≠ count [Finite.X, Finite.Y, xy, xy] (true, true) := by
  refine ⟨fun w => ?_, by decide⟩; simp
#print axioms which_is_state
#print axioms count_collides
#print axioms count_no_state
#print axioms odd_knows_all
#print axioms count_knows_all
#print axioms record_is_state
#print axioms new_knows_all
#print axioms events_read_the_trace
end Which
