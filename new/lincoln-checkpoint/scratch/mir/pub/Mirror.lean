/-
Mirror.lean -- who acts next: what the constructions can fix, and what must be put in. Lean 4.15.0, core only. No `sorry`, no imports.
A thing is how it was made: a start thing (x is `st false`, y is `st true`) or an act `two u v` that joins u and v.
`mir` swaps the two start things all through. Nothing in the primitives tells x from y: they are two things that are other.
A history is the list of acts made so far, the last first. A law picks the next act from the history; it is *written in the constructions only* if it does not use the names x and y: `mir` of the history gives `mir` of the act (`Shape`).
1. `no_own_mirror`      no thing is its own mirror.
2. `shape_fixed`        a law in the constructions only, at a history that is its own mirror, picks an act that is its own mirror.
   `first_act_needs_a_bit`  so at the start, and at every history that is its own mirror, no such law picks a single act at all.
3. `history_breaks`     a history with at least one act is never its own mirror.
   `one_bit_is_enough`  from any law that uses the names, and the one bit "was the first act's first start thing x?", a law in the constructions only is made (`lift`), and it agrees with the law wherever that bit is "yes".
4. `reading_blind`      a reading in the constructions only gives the same on a history and on its mirror. So no reading inside can tell which way the bit went.
5. `pair_is_fine`       an act and its mirror are two acts, and the swap turns one into the other.
6. `lone_is_forced`     where just one allowed act is kept by every symmetry, every law in the constructions that picks one act picks that one.
The general form of 2 is the Echo Theorem's "necessity" (participation-trace/selector, Dec 2026, source). Here it is proved for this making.
-/
namespace Mirror
inductive Th where
  | st : Bool → Th
  | two : Th → Th → Th
  deriving DecidableEq
open Th
def mir : Th → Th
  | st b => st (!b)
  | two u v => two (mir u) (mir v)
theorem mir_mir : ∀ t, mir (mir t) = t
  | st b => by simp [mir]
  | two u v => by simp [mir, mir_mir u, mir_mir v]
/-- **1. No thing is its own mirror.** -/
theorem no_own_mirror : ∀ t, mir t ≠ t
  | st b => by cases b <;> simp [mir]
  | two u _ => fun h => by injection h with h1 _; exact no_own_mirror u h1
def mirH (h : List Th) : List Th := h.map mir
theorem mirH_mirH (h : List Th) : mirH (mirH h) = h := by simp [mirH, List.map_map, Function.comp_def, mir_mir]
/-- a law written in the constructions only -/
def Shape (law : List Th → Th) : Prop := ∀ h, law (mirH h) = mir (law h)
/-- **2. Such a law, at a history that is its own mirror, picks an act that is its own mirror.** -/
theorem shape_fixed {law : List Th → Th} (s : Shape law) {h : List Th} (self : mirH h = h) : mir (law h) = law h := by
  rw [← s h, self]
theorem first_act_needs_a_bit {law : List Th → Th} (s : Shape law) {h : List Th} (self : mirH h = h) : False :=
  no_own_mirror _ (shape_fixed s self)
theorem start_is_own_mirror : mirH [] = [] := rfl
/-- **3. A history with an act is never its own mirror.** -/
theorem history_breaks (a : Th) (h : List Th) : mirH (a :: h) ≠ a :: h := fun e => by
  simp only [mirH, List.map_cons] at e; injection e with e1 _; exact no_own_mirror a e1
/-- the first start thing of a thing -/
def lead : Th → Bool
  | st b => b
  | two u _ => lead u
theorem lead_mir : ∀ t, lead (mir t) = !lead t
  | st b => rfl
  | two u _ => lead_mir u
/-- the bit: was the first act's first start thing y? (the first act is the last of the list) -/
def bit (h : List Th) : Bool := match h.getLast? with
  | some a => lead a
  | none => false
theorem bit_mir (h : List Th) (ne : h ≠ []) : bit (mirH h) = !bit h := by
  unfold bit mirH; rw [List.getLast?_map]
  cases e : h.getLast? with
  | none => exact absurd (List.getLast?_eq_none_iff.1 e) ne
  | some a => simp [lead_mir]
/-- from any law, and the bit, a law in the constructions only: read the history as if the first act began with x -/
def lift (law : List Th → Th) (pick : Th) (h : List Th) : Th :=
  if h = [] then pick else if bit h then mir (law (mirH h)) else law h
/-- **3. One bit is enough.** On the empty history the law is not used, since no act there can be picked without the bit. -/
theorem one_bit_is_enough (law : List Th → Th) (pick : Th) :
    (∀ h, h ≠ [] → lift law pick (mirH h) = mir (lift law pick h)) ∧ (∀ h, h ≠ [] → bit h = false → lift law pick h = law h) := by
  refine ⟨fun h ne => ?_, fun h ne b => by simp [lift, ne, b]⟩
  have ne' : mirH h ≠ [] := by simpa [mirH] using ne
  unfold lift; rw [if_neg ne', if_neg ne, bit_mir h ne]
  cases bit h <;> simp [mirH_mirH, mir_mir]
/-- **4. A reading in the constructions only cannot tell a history from its mirror.** -/
theorem reading_blind {α : Type} (read : List Th → α) (inv : ∀ h, read (mirH h) = read h) (h : List Th) : read (mirH h) = read h := inv h
/-- **5. An act and its mirror together: no bit.** A law that gives a pair (a, mir a) is fine at the start: the pair as a set is kept by the swap. -/
theorem pair_is_fine (a : Th) : (mir (mir a) = a) ∧ mir a ≠ a := ⟨mir_mir a, no_own_mirror a⟩
/-- **6. A lone kept act is forced**, for any symmetries and any acts. -/
theorem lone_is_forced {Sym Act : Type} (does : Sym → Act → Act) (may : Act → Prop) (law : Act)
    (allowed : may law) (kept : ∀ g, does g law = law) (lone : Act) (only : ∀ a, may a → (∀ g, does g a = a) → a = lone) : law = lone :=
  only law allowed kept
end Mirror
#print axioms Mirror.no_own_mirror
#print axioms Mirror.shape_fixed
#print axioms Mirror.first_act_needs_a_bit
#print axioms Mirror.history_breaks
#print axioms Mirror.one_bit_is_enough
#print axioms Mirror.reading_blind
#print axioms Mirror.lone_is_forced
