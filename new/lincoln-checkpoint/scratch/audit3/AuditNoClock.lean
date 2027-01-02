/- AuditNoClock.lean -- audit 3, part 2. Uses the author's NoClock.lean unchanged. Lean 4.15.0 core only. No `sorry`. -/
import NoClock
open NoClock
namespace AuditNoClock

/-! ## 1. N1. "Again and again" passes the author's own test. Items: a start item, or the k-th time that a acts on x.
No rounds are used: the (k+1)-th time only needs the k-th. The law never looks at the company, so more company never forbids. -/
inductive It | start (i : Nat) | time (k : Nat) (a x : It)
def isTrace : It → Bool | .start _ => false | .time _ _ _ => true
/-- acting on a different item: the first time. A trace paired with itself: the same act once more. -/
noncomputable def mk (i j : It) : It := by
  classical exact if i = j then (match i with | .time k a x => .time (k + 1) a x | s => s) else .time 0 i j
variable (Pos : It → It → Prop)
def again (_ : List It) (i j : It) : Prop := (i ≠ j ∧ Pos i j) ∨ (i = j ∧ isTrace i = true)
theorem again_never_forbidden : NeverForbidden (again Pos) := fun _ _ _ _ _ h => h
/-- every fair order of "again and again" makes the same items, so "no clock" does not exclude it -/
theorem again_is_order_free {start : List It} {Y Z : Nat → List It} (oy : Order mk (again Pos) start Y) (oz : Order mk (again Pos) start Z) :
    ∀ n k, k ∈ Y n → ∃ m, k ∈ Z m := same_items (again_never_forbidden Pos) oy oz
/-- and it really makes copies: once the k-th time is there, the next time comes -/
theorem copies {start : List It} {Y : Nat → List It} (o : Order mk (again Pos) start Y) (n k : Nat) (a x : It) (h : It.time k a x ∈ Y n) :
    ∃ m, It.time (k + 1) a x ∈ Y m := by
  have := o.fair n (.time k a x) (.time k a x) h h (fun _ _ => Or.inr ⟨rfl, rfl⟩)
  simpa [mk] using this

/-! ## 2. Fairness is a premise. Without it, doing nothing for ever is an order of every law. -/
theorem idle_is_allowed_without_fairness {I : Type} (mk : I → I → I) (L : List I → I → I → Prop) (start : List I) :
    let Y : Nat → List I := fun _ => start
    Y 0 = start ∧ (∀ n k, k ∈ Y n → k ∈ Y (n + 1)) ∧ (∀ n k, k ∈ Y (n + 1) → k ∈ Y n ∨ ∃ i j, i ∈ Y n ∧ j ∈ Y n ∧ L (Y n) i j ∧ k = mk i j) :=
  ⟨rfl, fun _ _ h => h, fun _ _ h => Or.inl h⟩

/-! ## 3. "More company never forbids" is the missing premise in other words. One pair. A law that speaks only of pairs that are present,
uses no names and lets {is, isn't} take a step: it never forbids with more company EXACTLY when it never reads the company at all. -/
theorem never_forbids_iff_never_reads (law : (Fin 4 → Nat) → Fin 4 → Fin 4 → Prop) (names : NoNames B1 law)
    (step : law (fun x => if x = 1 ∨ x = 2 then 1 else 0) 1 2)
    (about : ∀ c u v, law c u v → B1 u v = true ∧ 1 ≤ c u ∧ 1 ≤ c v) :
    MoreIsFine law ↔ ∀ c u v, law c u v ↔ (B1 u v = true ∧ 1 ≤ c u ∧ 1 ≤ c v) := by
  constructor
  · intro more c u v
    exact ⟨about c u v, fun h => one_pair law more names step u v h.1 c h.2.1 h.2.2⟩
  · intro all c c' le u v h
    have k := (all c u v).mp h
    exact (all c' u v).mpr ⟨k.1, Nat.le_trans k.2.1 (le u), Nat.le_trans k.2.2 (le v)⟩
/-- the hypotheses can be met: the law "every positive pair that is present" -/
theorem not_empty : let law : (Fin 4 → Nat) → Fin 4 → Fin 4 → Prop := fun c u v => B1 u v = true ∧ 1 ≤ c u ∧ 1 ≤ c v
    NoNames B1 law ∧ MoreIsFine law ∧ law (fun x => if x = 1 ∨ x = 2 then 1 else 0) 1 2 := by
  refine ⟨fun g keep c c' h u v k => ⟨by rw [keep]; exact k.1, by rw [h]; exact k.2.1, by rw [h]; exact k.2.2⟩,
    fun _ _ le _ _ k => ⟨k.1, Nat.le_trans k.2.1 (le _), Nat.le_trans k.2.2 (le _)⟩, by decide, by decide, by decide⟩

/-! ## 4. One pair, start {is, isn't, both, both}: more company never forbids, no names, a step happens, and it stops.
Law: a positive pair may act when the third meaning has at least two items. -/
def third (u v : Fin 4) : Fin 4 := add u v
def two (c : Fin 4 → Nat) (u v : Fin 4) : Prop := B1 u v = true ∧ 2 ≤ c (third u v)
theorem two_more : MoreIsFine two := fun _ _ le _ _ h => ⟨h.1, Nat.le_trans h.2 (le _)⟩
def c0 : Fin 4 → Nat := fun x => if x = 3 then 2 else if x = 0 then 0 else 1
def cAfter : Fin 4 → Nat := fun x => if x = 3 then 4 else if x = 0 then 0 else 1
/-- the first step is allowed; after both orders of is with isn't are done (1 is, 1 isn't, 4 both) no pair with "both" is allowed -/
theorem two_steps_then_stops : (two c0 1 2 ∧ two c0 2 1) ∧ (¬ two cAfter 1 3 ∧ ¬ two cAfter 3 1 ∧ ¬ two cAfter 2 3 ∧ ¬ two cAfter 3 2) := by
  simp only [two]; decide
/-- maps that keep the comparison carry "the third meaning" to "the third meaning" -/
def pk (a b c d : Fin 4) (x : Fin 4) : Fin 4 := if x = 0 then a else if x = 1 then b else if x = 2 then c else d
theorem pk_eq (g : Fin 4 → Fin 4) : ∀ x, pk (g 0) (g 1) (g 2) (g 3) x = g x
  | ⟨0, _⟩ => rfl | ⟨1, _⟩ => rfl | ⟨2, _⟩ => rfl | ⟨3, _⟩ => rfl
set_option maxRecDepth 100000 in
theorem third_moves : ∀ a b c d : Fin 4, (∀ x y, B1 (pk a b c d x) (pk a b c d y) = B1 x y) →
    ∀ u v, B1 u v = true → third (pk a b c d u) (pk a b c d v) = pk a b c d (third u v) := by decide
theorem two_names : NoNames B1 two := by
  intro g keep c c' h u v k
  have e := third_moves (g 0) (g 1) (g 2) (g 3) (fun x y => by rw [pk_eq, pk_eq]; exact keep x y) u v k.1
  rw [pk_eq, pk_eq, pk_eq] at e
  exact ⟨by rw [keep]; exact k.1, by rw [e, h]; exact k.2⟩
#print axioms again_is_order_free
#print axioms copies
#print axioms idle_is_allowed_without_fairness
#print axioms never_forbids_iff_never_reads
#print axioms not_empty
#print axioms two_more
#print axioms two_steps_then_stops
#print axioms two_names
end AuditNoClock
