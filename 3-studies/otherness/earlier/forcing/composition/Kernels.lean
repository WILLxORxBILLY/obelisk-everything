import Names
import Mathlib.Tactic.Abel

/-!
OR-pooled tests on the prior integer signed records. Their impossible sets
are exactly the empty set and the H-stable subgroups containing the label
for which cancellation of doubling holds. Odd cancellation can fail.
-/
namespace Obelisk.Composition.Kernels
open Obelisk.Duplication.Names

structure Closed (z : Bag) (N : Bag → Prop) : Prop where
  label : N z
  add : ∀ {a b}, N a → N b → N (a+b)
  sub : ∀ {a b}, N a → N b → N (a-b)
  lift : ∀ {a}, N a → N (H a)
  cancel : ∀ {a}, N (a+a) → N a

variable {z : Bag} {N Q : Bag → Prop}

theorem twice (a : Bag) : H (H a) = -(a+a) := by
  funext j
  fin_cases j <;> simp [H] <;> omega

theorem Closed.zero (k : Closed z N) : N 0 := by
  simpa using k.sub k.label k.label

theorem Closed.shift (k : Closed z N) (a : Bag) : N (z+H a) ↔ N a := by
  constructor
  · intro s
    have h : N (H a) := by simpa using k.sub s k.label
    have neg := k.lift h
    rw [twice] at neg
    exact k.cancel (by simpa using k.sub k.zero neg)
  · exact fun h => k.add k.label (k.lift h)

theorem Closed.pair (k : Closed z N) (a b : Bag) :
    N (a+b) ∧ N (a-b) ↔ N a ∧ N b := by
  constructor
  · rintro ⟨p,q⟩
    have m := k.add p q
    have d := k.sub p q
    rw [show a+b+(a-b) = a+a by abel] at m
    rw [show a+b-(a-b) = b+b by abel] at d
    exact ⟨k.cancel m,k.cancel d⟩
  · rintro ⟨p,q⟩
    exact ⟨k.add p q,k.sub p q⟩

theorem valid_iff : Valid z Q ↔ (∀ a, Q a) ∨ Closed z (fun v => ¬Q v) := by
  constructor
  · intro h
    by_cases top : Q z
    · exact .inl fun a => (one h a).mpr (.inr top)
    have pair (x y : Bag) : (¬ Q (x+y) ∧ ¬ Q (x-y)) ↔ (¬ Q x ∧ ¬ Q y) := by
      rw [← not_or,← not_or,join h]
    have nt : ¬Q 0 := by simpa using ((pair z z).mpr ⟨top,top⟩).2
    refine .inr ⟨top,?_,?_,?_,?_⟩
    · exact fun {a b} x y => ((pair a b).mpr ⟨x,y⟩).1
    · exact fun {a b} x y => ((pair a b).mpr ⟨x,y⟩).2
    · exact fun {a} x => mt (fill h a).mp x
    · exact fun {a} x => ((pair a a).mp ⟨x, by simpa using nt⟩).1
  · intro h a b
    rcases h with h | h
    · simp [h]
    apply not_iff_not.mp
    rw [not_or,not_or]
    exact (h.pair a b).trans (and_congr (h.shift a).symm (h.shift b).symm)

/-- A genuine admissible test detecting a residue at the named is label. -/
def residue (v : Bag) : Prop := v 1 % 3 ≠ 0 ∨ (v 3 - v 2) % 3 ≠ 0

theorem residue_valid : Valid isMark residue := by
  apply valid_iff.mpr
  right
  constructor
  · simp [residue,isMark]
  · intro a b x y
    simp only [residue, Pi.add_apply] at *
    omega
  · intro a b x y
    simp only [residue, Pi.sub_apply] at *
    omega
  · intro a x
    simp [residue,H] at *
    omega
  · intro a x
    simp only [residue, Pi.add_apply] at *
    omega

theorem odd_obstruction : residue isntMark ∧ ¬residue (isntMark + isntMark + isntMark) := by
  simp [residue,isntMark]

/-- Single-input equivalence at the fixed label, including the two
constant tests. -/
def Same (z a b : Bag) := ∀ Q, Valid z Q → (Q a ↔ Q b)

theorem same_neg (z a : Bag) : Same z a (-a) := by
  intro Q h
  rcases valid_iff.mp h with top | k
  · exact iff_of_true (top a) (top (-a))
  apply not_iff_not.mp
  constructor
  · intro x
    simpa using k.sub k.zero x
  · intro x
    simpa using k.sub k.zero x

/-- A translation preserving equivalence at one label fixes every
admissible answer at that label. -/
theorem add_fixes {w : Bag} (hw : Same z w 0) (a : Bag) : Same z (a+w) a := by
  intro Q h
  rcases valid_iff.mp h with top | k
  · exact iff_of_true (top _) (top _)
  have wn : ¬Q w := mt (hw Q h).mp k.zero
  apply not_iff_not.mp
  exact ⟨fun x => by simpa using k.sub x wn, fun x => k.add x wn⟩

theorem translation_iff (z w : Bag) :
    (∀ a b, Same z a b → Same z (a+w) (b+w)) ↔ Same z w 0 := by
  constructor
  · intro stable Q h
    have t := stable w (-w) (same_neg z w) Q h
    rw [neg_add_cancel] at t
    rcases valid_iff.mp h with top | k
    · exact iff_of_true (top _) (top _)
    exact iff_of_false (k.cancel (mt t.mp k.zero)) k.zero
  · intro hw a b ab Q h
    exact (add_fixes hw a Q h).trans ((ab Q h).trans (add_fixes hw b Q h).symm)

theorem zero_class (z w : Bag) :
    Same z w 0 ↔ ∀ N, Closed z N → N w := by
  constructor
  · intro e N k
    have q : Valid z (fun v => ¬N v) := by
      apply valid_iff.mpr
      right
      simpa only [not_not] using k
    exact by_contra (fun neg => ((e _ q).mp neg) k.zero)
  · intro hw Q h
    rcases valid_iff.mp h with top | k
    · exact iff_of_true (top _) (top _)
    exact iff_of_false (hw _ k) k.zero

/-- The earlier count at the named neither label specializes to this
formula. Its positive support is the single test used below. -/
def weight (v : Bag) : ℤ := (v 0 + v 1)^2 + 2*(v 2)^2
def event (v : Bag) : Prop := v 0 + v 1 ≠ 0 ∨ v 2 ≠ 0
def offset : Bag := neitherMark - isMark

theorem event_valid : Valid neitherMark event := by
  apply valid_iff.mpr
  right
  constructor
  · simp [event,neitherMark]
  · intro a b x y
    simp only [event, Pi.add_apply] at *
    omega
  · intro a b x y
    simp only [event, Pi.sub_apply] at *
    omega
  · intro a x
    simp [event,H] at *
    omega
  · intro a x
    simp only [event, Pi.add_apply] at *
    omega

theorem four_names :
    (∀ z Q, Valid z Q → (Q isMark ∨ Q isntMark ↔ Q bothMark ∨ Q neitherMark)) ∧
    ¬(event (isMark + offset) ∨ event (isntMark + offset)) ∧
    event (bothMark + offset) ∧ event (neitherMark + offset) := by
  refine ⟨fun _ _ h => balance h,?_⟩
  simp [event,offset,isMark,isntMark,bothMark,neitherMark]

theorem four_counts :
    (weight isMark,weight isntMark,weight bothMark,weight neitherMark) = (1,1,2,0) ∧
    (weight (isMark+offset),weight (isntMark+offset),weight (bothMark+offset),
      weight (neitherMark+offset)) = (0,0,3,1) := by decide

theorem none_empty (v : Bag) (hv : v = isMark ∨ v = isntMark ∨ v = bothMark ∨ v = neitherMark) :
    v+offset ≠ 0 := by
  intro hit
  have t := congrFun hit 3
  rcases hv with rfl|rfl|rfl|rfl <;> norm_num [offset,isMark,isntMark,bothMark,neitherMark] at t

end Obelisk.Composition.Kernels
#print axioms Obelisk.Composition.Kernels.valid_iff
#print axioms Obelisk.Composition.Kernels.residue_valid
#print axioms Obelisk.Composition.Kernels.odd_obstruction
#print axioms Obelisk.Composition.Kernels.same_neg
#print axioms Obelisk.Composition.Kernels.add_fixes
#print axioms Obelisk.Composition.Kernels.translation_iff
#print axioms Obelisk.Composition.Kernels.zero_class
#print axioms Obelisk.Composition.Kernels.event_valid
#print axioms Obelisk.Composition.Kernels.four_names
#print axioms Obelisk.Composition.Kernels.four_counts
#print axioms Obelisk.Composition.Kernels.none_empty
