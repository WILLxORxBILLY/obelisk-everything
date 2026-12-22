import SourceOrigin

/-! The observable command sequence has four phases. Its first two labels identify the phase. A single label already distinguishes the two lifts of every value of either individual transport. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 18000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

variable {r : Rule} {s : Key}

def stage (r : Rule) (g : G) : Fin 4 :=
  ⟨2 * (phase g).toNat + (r g).toNat, by
    cases phase g <;> cases r g <;> decide⟩
def two (r : Rule) (s : Key) (n : Nat) := (emits r s n,emits r s (n+1))
def later (r : Rule) (s : Key) (n : Nat) := fun j => emits r s (n+j)

theorem tables : ∀ (i : Fin 4) (d : Bool) (s : Key), i ≠ 0 →
    let f := gate (i,d)
    orbit f (seed s) 8 ≠ seed s →
    ∀ a b : Fin 16,
      (emits f s a.val = emits f s b.val →
        phase (point f s a.val) = phase (point f s b.val)) ∧
      (two f s a.val = two f s b.val ↔
        stage f (point f s a.val) = stage f (point f s b.val)) ∧
      (two f s a.val = two f s b.val → two f s (a.val+1) = two f s (b.val+1)) :=
  by decide +kernel

theorem laws (c : Covers r s) (h : Local r s) (a b : Nat) :
    (emits r s a = emits r s b → phase (point r s a) = phase (point r s b)) ∧
    (two r s a = two r s b ↔ stage r (point r s a) = stage r (point r s b)) ∧
    (two r s a = two r s b → two r s (a+1) = two r s (b+1)) := by
  obtain ⟨i,n,d,rfl⟩ := (classification r).mp ⟨s,c,h⟩
  let f := gate (i,d)
  have no : orbit f (seed s) 8 ≠ seed s := fun e =>
    (by decide : ¬16 ≤ 8) (lower c (by decide) e)
  obtain ⟨u,l,p⟩ := reduce f _ (by decide) (closes c h) a
  obtain ⟨v,k,q⟩ := reduce f _ (by decide) (closes c h) b
  have z := tables i d s n no ⟨u,l⟩ ⟨v,k⟩
  simp only [two,emits,point,orbit] at z ⊢
  unfold f gate at p q
  rw [p,q]
  exact z

theorem quotient (c : Covers r s) (h : Local r s) (a b : Nat) :
    (stage r (point r s a) = stage r (point r s b) ↔ later r s a = later r s b) ∧
    (later r s a = later r s b ↔ two r s a = two r s b) := by
  have t : later r s a = later r s b ↔ two r s a = two r s b := by
    constructor
    · intro e
      exact Prod.ext (congrFun e 0) (congrFun e 1)
    · intro e
      funext j
      have eq : two r s (a+j) = two r s (b+j) := by
        induction j with
        | zero => exact e
        | succ j ih => exact (laws c h _ _).2.2 ih
      exact congrArg Prod.fst eq
  exact ⟨(laws c h _ _).2.1.symm.trans t.symm,t⟩

theorem minimum (c : Covers r s) (h : Local r s) (n : Nat) :
    Handoff.FitsIn (later r s) n ↔ 4 ≤ n := by
  apply count (fun a => stage r (point r s a)) (fun a b => (quotient c h a b).1)
  obtain ⟨i,a,d,rfl⟩ := (classification r).mp ⟨s,c,h⟩
  intro j
  obtain ⟨g,e⟩ := (by decide +kernel : ∀ (i : Fin 4) d, i ≠ 0 →
    ∀ j, ∃ g, stage (gate (i,d)) g = j) i d a j
  obtain ⟨m,rfl⟩ := c g
  exact ⟨m,e⟩

theorem neither (c : Covers r s) (h : Local r s) (k : Bool) :
    ¬Recovers (fun n => project k (point r s n)) (emits r s) ∧
    ∀ a b, project k (point r s a) = project k (point r s b) →
      (emits r s a = emits r s b ↔ point r s a = point r s b) := by
  have sep (a b : Nat) (e : project k (point r s a) = project k (point r s b))
      (w : emits r s a = emits r s b) : point r s a = point r s b :=
    (by decide +kernel : ∀ k g t, project k g = project k t → phase g = phase t → g = t)
      _ _ _ e ((laws c h _ _).1 w)
  refine ⟨?_,fun a b e => ⟨sep a b e,criterion.mp h a b⟩⟩
  intro d
  obtain ⟨u,v,e,y⟩ := (by decide +kernel : ∀ k, ∃ u v, project k u = project k v ∧ u ≠ v) k
  obtain ⟨a,rfl⟩ := c u
  obtain ⟨b,rfl⟩ := c v
  exact y (sep a b e (criterion.mp d a b e))

#print axioms tables
#print axioms laws
#print axioms quotient
#print axioms minimum
#print axioms neither
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
