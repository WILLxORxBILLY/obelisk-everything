import Lines
import Continuing
import Paired
open Preservation ObeliskUnified
namespace Policies
variable {X R Y : Type}
def graph (f : X → X) (i j : X) := j = f i
def Different (q : X → Y) := ∃ i j, q i ≠ q j

theorem invariant (f : X → X) (q : X → Y) (r : X → R) (hr : Covers r id) :
    Pool (graph f) r q ↔ ∀ i, q i = q (f i) := by
  rw [pool_iff]
  exact ⟨fun h i => h.2 i (f i) rfl,fun h =>
    ⟨fun i j e => congrArg q (hr i j e),fun i j e => (show j = f i from e).symm ▸ h i⟩⟩

-- Distinct second ends in a fixed first-end bank, with all successful
-- right compositions available. This describes candidates, not a mandate.
theorem candidates (bank : X → ObeliskDictionary.LineVal)
    (p : ∀ i j, (bank i).p = (bank j).p) (distinct : Covers bank id)
    (q : X → Y) (f : X → X) :
    ((∀ i, Lines.edge bank i (f i)) ∧ Pool (graph f) bank q) ↔
    ∀ i, i ≠ f i ∧ q i = q (f i) := by
  rw [invariant _ _ _ distinct]
  constructor
  · exact fun h i => ⟨fun e => ((Lines.move _ _).mp (h.1 i)).2
      (congrArg (fun j => (bank j).q) e), h.2 i⟩
  · exact fun h => ⟨fun i => (Lines.move _ _).mpr
      ⟨p _ _,fun e => (h i).1 (distinct _ _ (Lines.ext _ _ (p _ _) e))⟩, fun i => (h i).2⟩

def after (f : X → X) : Nat → X → X
  | 0 => id
  | n+1 => fun i => f (after f n i)
theorem fixed_count (f : X → X) (h : Covers f id) (n : Nat) :
    Covers (after f n) id := by
  induction n with
  | zero => exact fun _ _ e => e
  | succ n ih => exact fun i j e => ih i j (h (after f n i) (after f n j) e)

namespace Three
open Cert_Continuing
abbrev S := Fin 3
abbrev A := Fin 6
def step (f : S → A) (i : S) := mach_7.apply i (f i)
def live (f : S → A) := ∀ i, mach_7.enabled i (f i) = true
def fwd (i : S) : A := ([0,3,4] : List A).getD i.val 0
def rev (i : S) : A := ([1,2,5] : List A).getD i.val 0

theorem shape :
    (∀ i j, rec_7 i = rec_7 j → i = j) ∧
    (∀ i a, mach_7.enabled i a = true → i ≠ mach_7.apply i a) ∧
    (∀ i j, i ≠ j → ∃ a, mach_7.enabled i a = true ∧ mach_7.apply i a = j) ∧
    (∀ i, mach_7.enabled i (fwd i) = true ∧ mach_7.enabled i (rev i) = true ∧
      step fwd i ≠ step rev i ∧ step rev (step fwd i) = i ∧ step fwd (step rev i) = i ∧
      case_start[(step fwd i).val]? = case_forward[i.val]? ∧
      case_start[(step rev i).val]? = case_reverse[i.val]?) := by decide

theorem two_orders (n : Nat) :
    Covers (after (step fwd) n) id ∧ Covers (after (step rev) n) id := by
  have k := shape.2.2.2
  constructor
  · apply fixed_count
    intro x y e
    exact (k x).2.2.2.1.symm.trans ((congrArg (step rev) e).trans (k y).2.2.2.1)
  · apply fixed_count
    intro x y e
    exact (k x).2.2.2.2.1.symm.trans ((congrArg (step fwd) e).trans (k y).2.2.2.2.1)

theorem no_bit (f : S → A) (h : live f) (q : S → Y)
    (ok : Pool (graph (step f)) rec_7 q) : ¬ Different q := by
  have same := (invariant _ _ _ shape.1).mp ok
  have move : ∀ i, i ≠ step f i := fun i => shape.2.1 i (f i) (h i)
  have options : ∀ i : S, i = 0 ∨ i = 1 ∨ i = 2 := by decide
  rintro ⟨i,j,bad⟩
  have a := same 0
  have b := same 1
  have c := same 2
  have d := move 0
  have e := move 1
  have g := move 2
  have oa := options (step f 0)
  have ob := options (step f 1)
  have oc := options (step f 2)
  have oi := options i
  have oj := options j
  grind

#print axioms shape
#print axioms two_orders
#print axioms no_bit
end Three

namespace Four
open Cert_Paired
abbrev S := Fin 4
abbrev A := Fin 12
def step (f : S → A) (i : S) := mach_0.apply i (f i)
def live (f : S → A) := ∀ i, mach_0.enabled i (f i) = true
def paired (i : S) : A := ([0,3,8,11] : List A).getD i.val 0
def cycle (i : S) : A := ([0,4,8,9] : List A).getD i.val 0
def observed (f : S → A) := step f 0 = 1
theorem shape :
    (∀ i j, rec_0 i = rec_0 j → i = j) ∧
    (∀ i a, mach_0.enabled i a = true → i ≠ mach_0.apply i a) ∧
    (∀ i j, i ≠ j → ∃ a, mach_0.enabled i a = true ∧ mach_0.apply i a = j) ∧
    (∀ i a b, mach_0.enabled i a = true → mach_0.enabled i b = true →
       mach_0.apply i a = mach_0.apply i b → a = b) ∧
    (∀ i, mach_0.enabled i (paired i) = true ∧ mach_0.enabled i (cycle i) = true ∧
      case_start[(step paired i).val]? = case_paired[i.val]? ∧
      case_start[(step cycle i).val]? = case_cycle[i.val]?) := by decide

theorem pairs :
    (step paired 0 = 1 ∧ step paired 1 = 0 ∧ step paired 2 = 3 ∧ step paired 3 = 2) ∧
    (rec_2 0 = rec_2 1 ∧ rec_2 2 = rec_2 3 ∧ rec_2 0 ≠ rec_2 2) ∧
    step cycle 0 = 1 ∧ step cycle 1 ≠ step paired 1 ∧
    (∀ i j, step paired i = step paired j → i = j) ∧
    (∀ i j, step cycle i = step cycle j → i = j) := by decide

theorem common_count (n : Nat) :
    Covers (after (step paired) n) id ∧ Covers (after (step cycle) n) id :=
  ⟨fixed_count _ pairs.2.2.2.2.1 n, fixed_count _ pairs.2.2.2.2.2 n⟩

-- No partition or target bit is prescribed. The witness is B to C.
theorem forced (f : S → A) (h : live f) (seen : observed f) (q : S → Y) (non : Different q) :
    Pool (graph (step f)) rec_0 q ↔ f = paired ∧ q 0 = q 1 ∧ q 2 = q 3 := by
  rw [invariant _ _ _ shape.1]
  have opts : ∀ i : S, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by decide
  obtain ⟨x,y,bad⟩ := non
  obtain ⟨p0,p1,p2,p3⟩ := pairs.1
  change step f 0 = 1 at seen
  constructor
  · intro eq
    have move : ∀ i, i ≠ step f i := fun i => shape.2.1 i (f i) (h i)
    have a := eq 0
    have b := eq 1
    have c := eq 2
    have d := eq 3
    have ox := opts x
    have oy := opts y
    have ob := opts (step f 1)
    have oc := opts (step f 2)
    have od := opts (step f 3)
    have mb := move 1
    have mc := move 2
    have md := move 3
    have diff2 : q 0 ≠ q 2 := by grind
    have diff3 : q 0 ≠ q 3 := by grind
    have map : step f 1 = 0 ∧ step f 2 = 3 ∧ step f 3 = 2 := by grind
    refine ⟨?_, by grind, by grind⟩
    funext i
    apply shape.2.2.2.1 i _ _ (h i) (shape.2.2.2.2 i).1
    change step f i = step paired i
    have := opts i
    grind
  · rintro ⟨rfl,a,b⟩ i
    have := opts i
    grind

theorem existence (f : S → A) (h : live f) (seen : observed f) :
    (∃ q : S → Nat, Different q ∧ Pool (graph (step f)) rec_0 q) ↔ f = paired := by
  constructor
  · rintro ⟨q,d,k⟩
    exact ((forced f h seen q d).mp k).1
  · intro e
    have d : Different rec_2 := ⟨0,2,pairs.2.1.2.2⟩
    exact ⟨rec_2,d,(forced f h seen rec_2 d).mpr ⟨e,pairs.2.1.1,pairs.2.1.2.1⟩⟩

#print axioms shape
#print axioms pairs
#print axioms common_count
#print axioms forced
#print axioms existence
end Four
#print axioms invariant
#print axioms candidates
#print axioms fixed_count
end Policies
