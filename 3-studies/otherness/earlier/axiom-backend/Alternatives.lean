import Other
import ObeliskV6.Bridges.DistinctionGroup

/-!
Conditional reconstruction. First take a type with exactly two alternatives.
Then test a particular reading of positivity separately.
No operation, pairing or charge on the original carrier is given.
-/
namespace AxiomBackend.Alternatives
open ObeliskV6.Bridges.DistinctionGroup (Name onIs onBoth)

def Two (B : Type) : Prop := ∃ a b : B, a ≠ b ∧ ∀ x, x = a ∨ x = b

/-- The right side is the inhabited version of the front end's exchange law. -/
theorem unique_other (B : Type) :
    Two B ↔ ∃ s : B → B, OneLaw.Sentence s ∧
      (∀ t : B → B, OneLaw.Law t → t = s) := by
  classical
  constructor
  · rintro ⟨a, b, ab, all⟩
    let s := fun x => if x = a then b else a
    have law : ∀ x y, s x = y ↔ x ≠ y := by
      intro x y
      rcases all x with rfl | rfl <;> rcases all y with rfl | rfl <;>
        simp [s, ab, Ne.symm ab]
    exact ⟨s, (OneLaw.sentence_iff s).mpr ⟨⟨a⟩, law⟩,
      fun t ht => OneLaw.unique t ht s law⟩
  · rintro ⟨s, sentence, _⟩
    obtain ⟨⟨a⟩, law⟩ := (OneLaw.sentence_iff s).mp sentence
    exact ⟨a, s a, Ne.symm (OneLaw.moves s law a), OneLaw.exhaust s law a⟩

/-- One reading of positivity. Only ask if the selected subset has a member. -/
noncomputable def occupied {S : Type} (p : S → Prop) : Bool := by
  classical
  exact decide (∃ x, p x)

variable {S : Type}

theorem outcomes (S : Type) :
    Nonempty S ↔ ∀ b : Bool, ∃ p : S → Prop, occupied p = b := by
  constructor
  · rintro ⟨x⟩ b
    cases b
    · exact ⟨fun _ => False, by simp [occupied]⟩
    · exact ⟨fun _ => True, by simp [occupied, show Nonempty S from ⟨x⟩]⟩
  · intro h
    obtain ⟨p, hp⟩ := h true
    obtain ⟨x, _⟩ : ∃ x, p x := by simpa [occupied] using hp
    exact ⟨x⟩

/-- Use the existing v6 names to label the Boolean truth tables. -/
def table : Name → Bool → Bool
  | .neither => fun _ => false
  | .both => fun _ => true
  | .is => id
  | .isNot => Bool.not

theorem classify (g : Bool → Bool) :
    ∃ n, g = table n ∧ ∀ m, g = table m → m = n := by
  have eq : ∀ n m, table m false = table n false →
      table m true = table n true → m = n := by
    intro n m
    cases n <;> cases m <;> decide
  suffices ∃ n, g = table n by
    obtain ⟨n, hn⟩ := this
    exact ⟨n, hn, fun m hm => eq n m (congrFun (hm.symm.trans hn) false)
      (congrFun (hm.symm.trans hn) true)⟩
  cases h : g false <;> cases k : g true
  · exact ⟨.neither, by funext b; cases b <;> assumption⟩
  · exact ⟨.is, by funext b; cases b <;> assumption⟩
  · exact ⟨.isNot, by funext b; cases b <;> assumption⟩
  · exact ⟨.both, by funext b; cases b <;> assumption⟩

/-- A test may use only the answer to the occupancy question. -/
def Respects (f : (S → Prop) → Bool) : Prop :=
  ∀ p q, occupied p = occupied q → f p = f q

def Reads (f : (S → Prop) → Bool) (n : Name) : Prop :=
  ∀ p, f p = table n (occupied p)

theorem four_tests (S : Type) :
    Nonempty S ↔ ∀ f : (S → Prop) → Bool, Respects f →
      ∃ n, Reads f n ∧ ∀ m, Reads f m → m = n := by
  constructor
  · intro hs f hf
    have surj := (outcomes S).mp hs
    let rep := fun b => Classical.choose (surj b)
    have rep_ok : ∀ b, occupied (rep b) = b := fun b => Classical.choose_spec (surj b)
    obtain ⟨n, hn, unique⟩ := classify (fun b => f (rep b))
    refine ⟨n, fun p => ?_, fun m hm => unique m ?_⟩
    · exact (hf p (rep (occupied p)) (rep_ok _).symm).trans (congrFun hn _)
    · funext b
      exact (hm (rep b)).trans (congrArg (table m) (rep_ok b))
  · intro h
    by_cases hs : Nonempty S
    · exact hs
    obtain ⟨n, _, u⟩ := h (fun _ => false) (fun _ _ _ => rfl)
    have h1 := u .neither (fun _ => rfl)
    have h2 := u .is (by
      intro p
      have none : ¬ ∃ x, p x := fun ⟨x, _⟩ => hs ⟨x⟩
      simp [table, occupied, none])
    cases h1.trans h2.symm

/-- Flip input, or flip input and output. Both actions agree with v6
    pointwise. These are laws about transformations of tests. -/
theorem exchanges (n : Name) (b : Bool) :
    table (onIs n) b = table n (!b) ∧
    table (onBoth n) b = !(table n (!b)) ∧
    table (onIs (onBoth n)) b = !(table n b) := by
  cases n <;> cases b <;> decide

/-- A populated carrier need not itself have two alternatives. -/
theorem singleton_control : Nonempty Unit ∧ ¬ Two Unit := by
  refine ⟨⟨()⟩, ?_⟩
  rintro ⟨a, b, ne, _⟩
  exact ne (Subsingleton.elim _ _)

/-- Even on a populated type, the two existential statements can differ
    when no relation between their predicates has been specified. -/
theorem predicate_control :
    ∃ p q : Unit → Prop, (∃ x, p x) ∧ ¬ ∃ y, q y :=
  ⟨fun _ => True, fun _ => False, ⟨(), trivial⟩, fun ⟨_, h⟩ => h⟩

/-- Retain precisely the answers that occur. This type can be a singleton. -/
def Answers (S : Type) := { b : Bool // ∃ p : S → Prop, occupied p = b }

theorem two_answers (S : Type) : Nonempty S ↔ Two (Answers S) := by
  constructor
  · intro hs
    have all := (outcomes S).mp hs
    refine ⟨⟨false, all false⟩, ⟨true, all true⟩, ?_, ?_⟩
    · intro h
      have bad : false = true := congrArg Subtype.val h
      contradiction
    · rintro ⟨b, hb⟩
      cases b
      · exact Or.inl rfl
      · exact Or.inr rfl
  · rintro ⟨⟨b, hb⟩, ⟨c, hc⟩, ne, _⟩
    apply (outcomes S).mpr
    cases b <;> cases c
    · exact False.elim (ne rfl)
    · intro k; cases k <;> assumption
    · intro k; cases k <;> assumption
    · exact False.elim (ne rfl)

open OneLaw
open ObeliskV6.Forms.HarmonicQuadruple
open ObeliskV6.Bridges.FormBoundary

/-- Explicit composition with the front end's rational representation.
    Neither a chart on points nor a scalar field on S is required as input. -/
theorem to_front_end (hs : Nonempty S) :
    ∃ s : Answers S → Answers S, Sentence s ∧
      ∃ a, matrixOf s a (shift s) = toRat X ∧ matrixOf s a (grade a) = toRat Z ∧
        ∀ x z k, 4 * det (matrixOf s a (residual s a x z k)) =
          (1-k)*(1-k) - x*x - z*z := by
  obtain ⟨s, law, _⟩ := (unique_other _).mp ((two_answers S).mp hs)
  exact ⟨s, law, reduction s law⟩

#print axioms unique_other
#print axioms outcomes
#print axioms classify
#print axioms four_tests
#print axioms exchanges
#print axioms singleton_control
#print axioms predicate_control
#print axioms two_answers
#print axioms to_front_end
end AxiomBackend.Alternatives
