import Pair
namespace Paired
open Vacancy FirstVisit Relational BoundaryFoundation
open CommonOnly (idx I aa abab)
open EncounterOrigin (Reads)
set_option autoImplicit false
set_option maxHeartbeats 3900000
set_option maxRecDepth 18000

def unsigned (m : M) (w : W) := (point w,m w)
def test (m : M) (w : W) := m (w++B)
def unsignedRow (k : K) (i : I) := (loc i, lamp k i)
theorem projected (k : K) (w : W) :
    unsigned (latch k) w=unsignedRow k (idx w) :=
  Prod.ext (position w) rfl

theorem readsUnsigned (k : K) (a : k≠3) :
    Reads (unsigned (latch k)) (Future (latch k)) := by
  have t : ∀ j : K, j≠3 → ∀ i v : I, unsignedRow j i=unsignedRow j v →
      ∀ c : Bool, unsignedRow j (action i c)=unsignedRow j (action v c) := by decide +kernel
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro u v e
  rw [projected,projected] at e
  funext w
  have h : unsignedRow k (idx (u++w))=unsignedRow k (idx (v++w)) := by
    induction w using List.reverseRecOn with
    | nil => simpa using e
    | append_singleton w c ih =>
      rw [← List.append_assoc,← List.append_assoc,CommonOnly.splits (u++w) [c],
        CommonOnly.splits (v++w) [c]]
      exact t k a _ _ ih c
  exact congrArg Prod.snd h

-- A single B comparison is already a complete test of descent in this family.
theorem blindForcesTwo (m : M) (h : Admissible m) (f : Reads (unsigned m) (test m)) :
    ¬OneSource m := by
  intro o
  rw [(bySource h).mp o] at f
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at f
  exact (by decide +kernel : test expected []≠test expected baba)
    (f [] baba (by decide +kernel))

theorem dichotomy (m : M) (h : Admissible m) :
    (Reads (unsigned m) (test m) ↔ ¬OneSource m) ∧
    (Reads (unsigned m) (Future m) ↔ ¬OneSource m) ∧
    (¬OneSource m → ∃ v, TwoSources m v) := by
  have k : ¬OneSource m → chooseIndex m≠3 := by
    intro ne q
    exact ne ((bySource h).mpr ((classify h).trans ((congrArg latch q).trans late)))
  have s : ¬OneSource m → Reads (unsigned m) (Future m) := by
    intro n
    rw [classify h]
    exact readsUnsigned _ (k n)
  have j : Reads (unsigned m) (Future m) → Reads (unsigned m) (test m) := by
    simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
    exact fun g u v e => congrFun (g u v e) B
  refine ⟨⟨blindForcesTwo _ h,fun e => j (s e)⟩,
    ⟨fun g => blindForcesTwo _ h (j g),s⟩,fun n => ?_⟩
  rw [classify h]
  exact ⟨_,(Vacancy.two _ (k n)).1⟩

def sign (w : W) := decide (4 ≤ (C w).val)
theorem minimum :
    Reads (fun w => (unsigned expected w,sign w)) (Future expected) ∧
    ∀ {Y : Type} (g : W → Y),
      Reads (fun w => (unsigned expected w,g w)) (Future expected) → g []≠g baba := by
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v h
    obtain ⟨e,j⟩ := Prod.mk.inj h
    obtain ⟨a,b⟩ := Prod.mk.inj e
    rw [bridge,bridge] at a
    have k : ∀ q r : ObeliskV6.Bridges.QuaternionClass.Q,
        view q=view r → decide (4≤q.val)=decide (4≤r.val) → q=r := by decide +kernel
    have eq : State expected u=State expected v := Prod.ext (k _ _ a j) b
    rw [FirstVisit.point,FirstVisit.point] at eq
    exact congrArg (fun f : W → Receiver.Point => fun w => (f w).2)
      ((Receiver.predicts _ _ _).mpr eq)
  · intro Y g f
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at f
    intro e
    have d := congrFun (f [] baba (Prod.ext (by decide +kernel : unsigned expected []=
      unsigned expected baba) e)) B
    exact (by decide +kernel : test expected []≠test expected baba) d

abbrev original := flip 1
def record : M := seen original
theorem mechanical : record=latch 1 := by
  funext w
  exact classes original (pure.1 false) w
theorem exchange :
    ExactPair record A BAB ∧ Doubles record ∧ Admissible record ∧
    (∀ w : W, original (point w)=point (w++A)) ∧
    (∀ n, Turn4 record n ↔ n=0) ∧
    path record 4=[true,false,true,true] ∧
    record B=false ∧ record BA=false ∧ record BAB=true ∧
    ¬Break record := by
  refine ⟨twoSources original (pure.1 false),squares _ (pure.1 false),?_,
    fun w => (step w false).symm,?_,?_,?_,?_,?_,?_⟩
  · rw [mechanical];exact laws 1
  · intro n
    rw [mechanical,hits]
    change n+1=1 ↔ n=0
    omega
  · decide +kernel
  · rfl
  · rfl
  · rfl
  · intro e
    apply e
    funext t
    change record (abab++t)=record (baba++t)
    have a : Holds record := keeps original
    exact (a abab t (by decide +kernel)).trans (a baba t (by decide +kernel)).symm
end Paired
