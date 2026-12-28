import Std

/-!
Deterministic actions, one chosen observation, and all finite continuation
tests. A word lists its actions in execution order. The empty word tests
the current observation. No size bound or rule for choosing an action
is assumed.

The record below is the whole observational class. Decoders are functions
on that record. Existence does not say how many experiments are needed to
read a class or whether a decoder can be performed by a word of actions.
-/

set_option autoImplicit false

namespace Future

universe u v w z r
variable {X : Type u} {A : Type v} {O : Type w} {Y : Type z} {B : Type r}
variable (step : A → X → X) (obs : X → O)

def run (p : List A) (x : X) : X := p.foldl (fun s a => step a s) x

theorem run_append (p q : List A) (x : X) :
    run step (p ++ q) x = run step q (run step p x) := List.foldl_append

def row (x : X) (p : List A) : O := obs (run step p x)

def Same (x y : X) : Prop := ∀ p, row step obs x p = row step obs y p

def Apart (x y : X) : Prop := ∃ p, row step obs x p ≠ row step obs y p

def relation : Setoid X where
  r := Same step obs
  iseqv := ⟨fun _ _ => rfl,fun h p => (h p).symm,fun h k p => (h p).trans (k p)⟩

abbrev State := Quotient (relation step obs)
def record (x : X) : State step obs := Quotient.mk _ x

theorem record_eq (x y : X) : record step obs x = record step obs y ↔ Same step obs x y :=
  ⟨Quotient.exact,fun h => Quotient.sound (s := relation step obs) h⟩

theorem apart_iff (x y : X) :
    Apart step obs x y ↔ record step obs x ≠ record step obs y := by
  rw [Ne,record_eq]
  exact Classical.not_forall.symm

/-- Forward coherence holds for every deterministic system of this form. -/
theorem same_after (p : List A) (x y : X) (h : Same step obs x y) :
    Same step obs (run step p x) (run step p y) := by
  intro q
  simpa only [row,run_append] using h (p ++ q)

/-- The action induced by a word on the observational quotient. -/
def shift (p : List A) : State step obs → State step obs :=
  Quotient.lift (fun x => record step obs (run step p x))
    (fun x y h => Quotient.sound (same_after step obs p x y h))

theorem shift_record (p : List A) (x : X) :
    shift step obs p (record step obs x) = record step obs (run step p x) := rfl

/-- A distinguishing continuation must still exist. Its word may change. -/
def Keeps (p : List A) : Prop :=
  ∀ x y, Apart step obs x y → Apart step obs (run step p x) (run step p y)

theorem keeps_iff_injective (p : List A) :
    Keeps step obs p ↔ Function.Injective (shift step obs p) := by
  constructor
  · intro keeps a b
    refine Quotient.inductionOn₂ a b ?_
    intro x y e
    apply Classical.byContradiction
    intro ne
    exact (apart_iff step obs _ _).mp (keeps x y ((apart_iff step obs x y).mpr ne)) e
  · intro inj x y h
    exact (apart_iff step obs _ _).mpr (fun eq => (apart_iff step obs x y).mp h (inj eq))

theorem actors_iff_words :
    (∀ a, Keeps step obs [a]) ↔ ∀ p, Keeps step obs p := by
  constructor
  · intro actors p
    induction p with
    | nil => exact fun _ _ h => h
    | cons a p ih => exact fun x y h => ih _ _ (actors a x y h)
  · exact fun words a => words [a]

/-- An old question counts as observable if equal future rows agree on it. -/
def Observable (q : X → Y) : Prop := ∀ x y, Same step obs x y → q x = q y

theorem observable_iff (q : X → Y) :
    Observable step obs q ↔ ∃ d : State step obs → Y, ∀ x, d (record step obs x) = q x := by
  constructor
  · exact fun h => ⟨Quotient.lift q h,fun _ => rfl⟩
  · rintro ⟨d,dec⟩ x y h
    rw [← dec x,← dec y,(record_eq step obs x y).mpr h]

/-!
A set of possible prefixes and a label of the prefix available to the
decoder. The label may be the whole word, a length, or a constant.
-/

def Recovers (allow : List A → Prop) (label : List A → B) (q : X → Y) : Prop :=
  ∃ d : B → State step obs → Y,
    ∀ p, allow p → ∀ x, d (label p) (record step obs (run step p x)) = q x

/-- Exact collision test, including when the empty prefix is excluded.
Off the attained inputs a decoder can use any representative of its record. -/
theorem recovers_iff (allow : List A → Prop) (label : List A → B) (q : X → Y) :
    Recovers step obs allow label q ↔
      ∀ p s, allow p → allow s → label p = label s → ∀ x y,
        Same step obs (run step p x) (run step s y) → q x = q y := by
  constructor
  · rintro ⟨d,dec⟩ p s hp hs e x y h
    rw [← dec p hp x,← dec s hs y,e,(record_eq step obs _ _).mpr h]
  · intro ok
    classical
    let source (b : B) (a : State step obs) (x : X) : Prop :=
      ∃ p, allow p ∧ label p = b ∧ record step obs (run step p x) = a
    let pick (b : B) (a : State step obs) : X :=
      if h : ∃ x, source b a x then Classical.choose h
      else Classical.choose (Quotient.exists_rep a)
    refine ⟨fun b a => q (pick b a),?_⟩
    intro p hp x
    let a := record step obs (run step p x)
    have exists_source : ∃ y, source (label p) a y := ⟨x,p,hp,rfl,rfl⟩
    have found : source (label p) a (pick (label p) a) := by
      unfold pick
      rw [dite_eq_left exists_source]
      exact Classical.choose_spec exists_source
    obtain ⟨s,hs,e,h⟩ := found
    exact ok s p hs hp e _ x ((record_eq step obs _ _).mp h)

/-- Recovering the whole old observational class suffices for every
observable question, in any answer type. -/
theorem recover_question {allow : List A → Prop} {label : List A → B}
    (old : Recovers step obs allow label (record step obs))
    (q : X → Y) (hq : Observable step obs q) : Recovers step obs allow label q := by
  obtain ⟨read,dec⟩ := (observable_iff step obs q).mp hq
  obtain ⟨undo,back⟩ := old
  exact ⟨fun b a => read (undo b a),fun p hp x => (congrArg read (back p hp x)).trans (dec x)⟩

/-- Only prefixes with the same disclosed label must be compared. Their
images may overlap precisely where the possible old classes agree. -/
theorem overlap_iff (allow : List A → Prop) (label : List A → B) :
    Recovers step obs allow label (record step obs) ↔
    ∀ p s, allow p → allow s → label p = label s → ∀ a b,
      shift step obs p a = shift step obs s b → a = b := by
  rw [recovers_iff]
  constructor
  · intro ok p s hp hs e a b
    refine Quotient.inductionOn₂ a b ?_
    intro x y h
    exact ok p s hp hs e x y ((record_eq step obs _ _).mp h)
  · intro ok p s hp hs e x y h
    exact ok p s hp hs e _ _ ((record_eq step obs _ _).mpr h)

/-- Even just the old Boolean questions suffice to test complete recovery. -/
theorem bits_iff (allow : List A → Prop) (label : List A → B) :
    (∀ q : X → Bool, Observable step obs q → Recovers step obs allow label q) ↔
      Recovers step obs allow label (record step obs) := by
  constructor
  · intro all
    classical
    apply (recovers_iff step obs _ _ _).mpr
    intro p s hp hs e x y h
    let q := fun z => decide (record step obs z = record step obs x)
    have hq : Observable step obs q := by
      intro u v eq
      unfold q
      rw [(record_eq step obs u v).mpr eq]
    have same := (recovers_iff step obs _ _ q).mp (all q hq) p s hp hs e x y h
    simpa [q,eq_comm] using same
  · exact fun old => recover_question step obs old

/-- With the word known, the recovery test compares only two copies of
the same action. The decoder is one function of word and final class. -/
theorem known_iff (allow : List A → Prop) :
    (∀ p, allow p → Keeps step obs p) ↔
      ∀ {T : Type u} (q : X → T), Observable step obs q → Recovers step obs allow id q := by
  constructor
  · intro keep T q hq
    apply recover_question step obs _ q hq
    apply (overlap_iff step obs allow id).mpr
    intro p s hp _ e
    change p = s at e
    subst s
    exact fun _ _ eq => (keeps_iff_injective step obs p).mp (keep p hp) eq
  · intro all p hp
    have old := all (record step obs) (fun _ _ => (record_eq step obs _ _).mpr)
    have ok := (overlap_iff step obs allow id).mp old
    exact (keeps_iff_injective step obs p).mpr (fun {a b} => ok p p hp hp rfl a b)

theorem actors_iff_recovery :
    (∀ a, Keeps step obs [a]) ↔
      ∀ {T : Type u} (q : X → T), Observable step obs q →
        ∃ d : List A → State step obs → T,
          ∀ p x, d p (record step obs (run step p x)) = q x := by
  rw [actors_iff_words]
  have eq := known_iff step obs (fun _ => True)
  simpa [Recovers] using eq

/-- One decoder with no prefix label, for all words including empty.
This specializes the pooled-path test to the future record. -/
theorem pooled_iff (q : X → Y) :
    (∃ d : State step obs → Y, ∀ p x, d (record step obs (run step p x)) = q x) ↔
      Observable step obs q ∧ ∀ a x, q (step a x) = q x := by
  constructor
  · rintro ⟨d,dec⟩
    refine ⟨(observable_iff step obs q).mpr ⟨d,dec []⟩,?_⟩
    intro a x
    exact (dec [] (step a x)).symm.trans (dec [a] x)
  · rintro ⟨hq,fixed⟩
    obtain ⟨d,dec⟩ := (observable_iff step obs q).mp hq
    refine ⟨d,?_⟩
    intro p x
    induction p generalizing x with
    | nil => exact dec x
    | cons a p ih => exact (ih (step a x)).trans (fixed a x)

theorem pooled_record_iff :
    (∃ d : State step obs → State step obs,
      ∀ p x, d (record step obs (run step p x)) = record step obs x) ↔
      ∀ a c, shift step obs [a] c = c := by
  rw [pooled_iff]
  constructor
  · intro ok a c
    exact Quotient.inductionOn c (fun x => ok.2 a x)
  · exact fun fixed => ⟨fun _ _ => (record_eq step obs _ _).mpr,
      fun a x => fixed a (record step obs x)⟩

#print axioms same_after
#print axioms keeps_iff_injective
#print axioms actors_iff_words
#print axioms observable_iff
#print axioms recovers_iff
#print axioms recover_question
#print axioms overlap_iff
#print axioms bits_iff
#print axioms known_iff
#print axioms actors_iff_recovery
#print axioms pooled_iff
#print axioms pooled_record_iff
end Future
