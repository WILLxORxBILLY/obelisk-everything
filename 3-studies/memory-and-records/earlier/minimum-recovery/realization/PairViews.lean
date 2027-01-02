import Family
import Perp

/-! Full pair tables, with their shared row identifiers removed. The two
models have identical tables but differ on joint use of two reports. -/
namespace Occurrence
open StaticComposition
open ObeliskV6.Cocycles.Z2xZ2

abbrev Table := Rule → Rule → Rule → Nat
abbrev Matrix4 := Rule → Rule → Nat

def total (f : Rule → Nat) :=
  f (false,false) + f (false,true) + f (true,false) + f (true,true)

def views (T : Table) : Matrix4 × Matrix4 × Matrix4 :=
  (fun a b => total (T a b),
   fun b c => total (fun a => T a b c),
   fun a c => total (fun b => T a b c))

def support (T : Table) : Family := fun a b c => 0 < T a b c

def first : Table := fun a b c =>
  if a = b ∧ b = c then 6 else if a = b ∨ b = c ∨ a = c then 2 else 0

def second : Table := fun a b c =>
  if a = b ∧ b = c then 9 else 1

def common : Matrix4 := fun x y => if x = y then 12 else 4

theorem first_support : support first = small := by
  funext a b c
  apply propext
  unfold support first small
  revert a b c
  simp only [Rule,Prod.forall]
  decide +kernel

theorem second_support : support second = full := by
  funext a b c
  apply propext
  unfold support second full
  split <;> decide

theorem pair_tables : views first = (common,common,common) ∧
    views second = (common,common,common) := by
  constructor <;> apply Prod.ext
  · funext a b
    revert a b
    simp only [Rule,Prod.forall]
    decide +kernel
  · apply Prod.ext <;> funext a b <;> revert a b <;>
      simp only [Rule,Prod.forall] <;> decide +kernel
  · funext a b
    revert a b
    simp only [Rule,Prod.forall]
    decide +kernel
  · apply Prod.ext <;> funext a b <;> revert a b <;>
      simp only [Rule,Prod.forall] <;> decide +kernel

theorem same_data : views first = views second := pair_tables.1.trans pair_tables.2.symm

theorem size (T : Table) (h : views T = (common,common,common)) :
    total (fun a => total ((views T).1 a)) = 96 := by
  rw [h]
  decide

theorem forest_test :
    Otherness.FreeOnForests (slots (support first)) ∧
    Otherness.FreeOnForests (slots (support second)) := by
  rw [first_support,second_support]
  exact ⟨forests (fun _ _ _ s => s),forests (fun _ _ _ _ => trivial)⟩

theorem opposite (p q : G) (h : ¬ elementary p q) :
    ¬present (support first) p q ∧ present (support second) p q := by
  rw [first_support,second_support,small_present]
  exact ⟨h,full_present p q⟩

/-- Every possible Boolean question about the three projected pair tables. -/
def pairQuestions : Set (Perp.Question Table) :=
  {b | ∃ f : (Matrix4 × Matrix4 × Matrix4) → Bool, b = f ∘ views}

open Classical in
noncomputable def happens (p q : G) : Perp.Question Table :=
  fun T => decide (present (support T) p q)

theorem missing (p q : G) (h : ¬elementary p q) :
    happens p q ∉ Perp.close pairQuestions := by
  classical
  have twin : (first,second) ∈ Perp.hidden pairQuestions := by
    rintro _ ⟨f,rfl⟩
    exact congrArg f same_data
  intro answer
  have e : happens p q first = happens p q second := answer _ twin
  simp [happens,(opposite p q h).1,(opposite p q h).2] at e

theorem no_recovery (p q : G) (h : ¬elementary p q) :
    ¬Forcing.Recovers (Perp.answers pairQuestions) (happens p q) :=
  fun e => missing p q h ((Perp.double_perp _ _).mp e)

theorem ambiguity (p q : G) (h : ¬elementary p q) :
    Function.Surjective (Forcing.differs (r := Perp.answers pairQuestions) (happens p q)) :=
  (Perp.cohen _ _).mp (missing p q h)

/-- The joint question is still invisible if we keep arbitrary attributes
of the common pair record. The two supports already pass the stronger tests. -/
theorem no_static_decoder {Y : Type} (read : (Matrix4 × Matrix4 × Matrix4) → Y)
    (p q : G) (h : ¬elementary p q) :
    ¬∃ d : Y → Prop, ∀ T : Table, covers (support T) → neutral (support T) →
      (d (read (views T)) ↔ present (support T) p q) := by
  rintro ⟨d,hd⟩
  have a : covers (support first) ∧ neutral (support first) := by
    rw [first_support]
    exact ⟨fun _ _ _ e => e,small_neutral⟩
  have b : covers (support second) ∧ neutral (support second) := by
    rw [second_support]
    exact ⟨fun _ _ _ _ => trivial, fun _ _ _ _ _ => trivial⟩
  have e := (hd second b.1 b.2).mpr (opposite p q h).2
  rw [←same_data] at e
  exact (opposite p q h).1 ((hd first a.1 a.2).mp e)

end Occurrence
#print axioms Occurrence.first_support
#print axioms Occurrence.second_support
#print axioms Occurrence.pair_tables
#print axioms Occurrence.size
#print axioms Occurrence.forest_test
#print axioms Occurrence.opposite
#print axioms Occurrence.missing
#print axioms Occurrence.no_recovery
#print axioms Occurrence.ambiguity
#print axioms Occurrence.no_static_decoder
