/-! # A copy is seen by no judgment, and its count is already in the trace. Lean 4.15.0, core only.
Agent-written (framework session), Dec 28, 2026. A case is (what is retained, what must stay determinable): (R x, q x).
F15: R ⊢ q iff R x = R y → q x = q y for all cases (`.obl`: `covers`). F16: R = r ⊩ q = y, with four outcomes (`.obl`: `force`). -/
namespace CopyUnseen
variable {α β : Type} [DecidableEq α] [DecidableEq β]
/-- F15 over a list of cases -/
def recovers (l : List (α × β)) : Bool := l.all fun a => l.all fun b => a.1 != b.1 || a.2 == b.2
inductive Force | infeasible | forcedFalse | forcedTrue | free deriving DecidableEq
/-- F16 over a list of cases, retained value r -/
def force (l : List (α × Bool)) (r : α) : Force :=
  if !(l.any fun a => a.1 == r) then .infeasible
  else if !(l.any fun a => a.1 == r && a.2) then .forcedFalse
  else if !(l.any fun a => a.1 == r && !a.2) then .forcedTrue
  else .free
theorem any_same {γ : Type} {l m : List γ} (h : ∀ a, a ∈ l ↔ a ∈ m) (p : γ → Bool) : l.any p = m.any p := by
  apply Bool.eq_iff_iff.mpr; simp only [List.any_eq_true]
  exact ⟨fun ⟨a, ha, k⟩ => ⟨a, (h a).1 ha, k⟩, fun ⟨a, ha, k⟩ => ⟨a, (h a).2 ha, k⟩⟩
theorem all_same {γ : Type} {l m : List γ} (h : ∀ a, a ∈ l ↔ a ∈ m) (p : γ → Bool) : l.all p = m.all p := by
  apply Bool.eq_iff_iff.mpr; simp only [List.all_eq_true]
  exact ⟨fun k a ha => k a ((h a).2 ha), fun k a ha => k a ((h a).1 ha)⟩
/-- **1. Two lists of cases with the same members give every judgment the same answer.** So a case listed twice changes no verdict. -/
theorem recovers_same {l m : List (α × β)} (h : ∀ a, a ∈ l ↔ a ∈ m) : recovers l = recovers m := by
  unfold recovers; rw [all_same h]; congr 1; funext a; exact all_same h _
theorem force_same {l m : List (α × Bool)} (h : ∀ a, a ∈ l ↔ a ∈ m) (r : α) : force l r = force m r := by
  unfold force; rw [any_same h, any_same h, any_same h]
theorem dup_members {γ : Type} {l : List γ} {x : γ} (hx : x ∈ l) : ∀ a, a ∈ x :: l ↔ a ∈ l := fun a =>
  ⟨fun k => (List.mem_cons.mp k).elim (fun e => e ▸ hx) id, List.mem_cons_of_mem _⟩
theorem copy_unseen_recovers (l : List (α × β)) (x : α × β) (hx : x ∈ l) : recovers (x :: l) = recovers l := recovers_same (dup_members hx)
theorem copy_unseen_force (l : List (α × Bool)) (x : α × Bool) (hx : x ∈ l) (r : α) : force (x :: l) r = force l r := force_same (dup_members hx) r
/-! ## 2. The count of copies is a count of the trace -/
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
deriving DecidableEq
/-- one entry per act, newest first (the reading in which every act is a new item) -/
def events (first : List Item) : List (Item × Item) → List Item
  | [] => first
  | p :: h => .made p.1 p.2 :: events first h
/-- **The number of entries that hold [u, v] is the start's number plus the number of times the trace performed (u, v).** So a record that keeps copies holds no information the trace (F20) does not. -/
theorem copies_are_trace (first : List Item) (u v : Item) : ∀ h, (events first h).count (.made u v) = first.count (.made u v) + h.count (u, v)
  | [] => by simp [events]
  | p :: h => by
    rw [events, List.count_cons, copies_are_trace first u v h, List.count_cons]
    by_cases e : p = (u, v)
    · subst e; simp; omega
    · have : (Item.made p.1 p.2 == Item.made u v) = false := by
        cases p; simp only [beq_eq_false_iff_ne, ne_eq, Item.made.injEq]; intro ⟨a, b⟩; exact e (by rw [a, b])
      have k : (p == (u, v)) = false := beq_eq_false_iff_ne.mpr e
      simp only [this, k]; omega
/-! ## 3. On one pair: x, y, and [x, y] made twice -/
def ex : List (Nat × Bool) := [(0, false), (1, true), (2, true)]
theorem example_pair : recovers ((2, true) :: ex) = recovers ex ∧ force ((2, true) :: ex) 2 = force ex 2 ∧ force ex 2 = .forcedTrue ∧
    (events [.start 0, .start 1] [(.start 0, .start 1), (.start 0, .start 1)]).count (.made (.start 0) (.start 1)) = 2 := by decide
end CopyUnseen
#print axioms CopyUnseen.recovers_same
#print axioms CopyUnseen.force_same
#print axioms CopyUnseen.copy_unseen_recovers
#print axioms CopyUnseen.copy_unseen_force
#print axioms CopyUnseen.copies_are_trace
#print axioms CopyUnseen.example_pair
