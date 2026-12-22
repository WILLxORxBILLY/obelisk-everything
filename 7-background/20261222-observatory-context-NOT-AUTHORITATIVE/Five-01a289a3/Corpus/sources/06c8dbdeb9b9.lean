import CarryCut

/-! Joining two legal steps at the same intermediate state derives the experiment from a current observation. No future readout, group law on records or determinism is required. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}

variable {B : Type} {a : Path → B} {R : Path → Y → Prop}
variable {m : Return.Machine} {x : Point}

/-- Writes may branch. Every present state admits every letter. An edge can be
joined to any preparation with its source. No readout occurs in these laws. -/
def runs (R : Path → Y → Prop) :=
  (∃ y, R [] y) ∧ ∃ step : Key → Y → Y → Prop,
    (∀ u y, R u y → ∀ i, ∃ z, step i y z) ∧
    ∀ u y, R u y → ∀ i z, step i y z → R (i::u) z

theorem runnable (s : runs R) : total R := by
  obtain ⟨e,_,p,d⟩ := s
  intro u
  induction u with
  | nil => exact e
  | cons i u ih =>
    obtain ⟨y,h⟩ := ih
    obtain ⟨z,k⟩ := p u y h i
    exact ⟨z,d u y h i z k⟩

theorem paste (s : runs R) {y : Y} (p : R u y) (q : R v y) (t : Path) :
    ∃ z, R (t++u) z ∧ R (t++v) z := by
  obtain ⟨_,_,a,b⟩ := s
  induction t with
  | nil => exact ⟨y,p,q⟩
  | cons i t ih =>
    obtain ⟨w,e,f⟩ := ih
    obtain ⟨z,h⟩ := a _ _ e i
    exact ⟨z,b _ _ e _ _ h,b _ _ f _ _ h⟩

theorem leads (s : runs R) (p : keeps R a) :
    ∀ t : Path, keeps R (fun w => a (t++w)) := by
  intro t
  apply decoder.mpr
  intro u v y e f
  obtain ⟨_,c,d⟩ := paste s e f t
  exact decoder.mp p _ _ _ c d

theorem passes (s : runs R) (p : keeps R a) : delivers R a := by
  refine factor.mpr ⟨runnable s,decoder.mpr ?_⟩
  intro u v y e d
  funext i
  exact decoder.mp (leads s p (trial i)) _ _ _ e d

theorem present_only (s : runs R) (h : Reads k f) (w : Path) :
    keeps R (hit f w) ↔ ∀ l r : Path, keeps R (fun u => f (l++u++r)) := by
  constructor
  · exact fun e => ((all_contexts h (attained h w)).mp (passes s e)).2
  · intro c
    apply decoder.mpr
    intro u v y e d
    have eq : f u = f v := by simpa using decoder.mp (c [] []) _ _ y e d
    unfold hit; rw [eq]

theorem executable {r : Path → Y} :
    runs (wire r) ↔ ∀ i : Key, Recovers r (fun u => r (i::u)) := by
  constructor
  · intro p i
    apply criterion.mpr
    intro u v e
    obtain ⟨_,g,d⟩ := paste p (u := u) (v := v) e rfl [i]
    exact Eq.trans g (Eq.symm d)
  · intro p
    refine ⟨⟨_,rfl⟩,fun i y z => ∃ w, r w = y ∧ r (i::w) = z,
      fun u _ e i => ⟨_,u,e,rfl⟩,?_⟩
    rintro u y e i z ⟨w,d,rfl⟩
    exact criterion.mp (p i) u w (Eq.trans e d.symm)

theorem actual_runs (m : Return.Machine) (x : Point) :
    runs (wire (Joint.actual m x)) := by
  apply executable.mpr
  intro i
  apply criterion.mpr
  intro u v e
  simp only [Joint.actual,e]

theorem wire_keeps {r : Path → Y} :
    keeps (wire r) a ↔ Recovers r a := by
  rw [decoder,criterion]
  exact ⟨fun p u v e => p u v _ e rfl,
    fun p u v _ e d => p u v (Eq.trans e (Eq.symm d))⟩

theorem raw (h : ∀ u v, Joint.actual m x u = Joint.actual m x v → f u = f v) :
    forecasts (Joint.actual m x) f := fun t =>
  wire_keeps.mp (leads (actual_runs m x) (wire_keeps.mpr (criterion.mpr h)) t)

theorem quotient_runs (k : Bool) : runs (wire (output k)) := by
  apply executable.mpr
  intro i
  apply criterion.mpr
  intro u v eq
  change output k ([i]++u) = output k ([i]++v)
  rw [multiply,multiply,eq]

#print axioms runnable
#print axioms paste
#print axioms leads
#print axioms passes
#print axioms present_only
#print axioms executable
#print axioms actual_runs
#print axioms wire_keeps
#print axioms raw
#print axioms quotient_runs
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
