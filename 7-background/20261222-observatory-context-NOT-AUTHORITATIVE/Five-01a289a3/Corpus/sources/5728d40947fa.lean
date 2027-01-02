import RefForce

/-! Quantifier controls. An uncalibrated reference can certify either parity off zero. One calibration word cannot identify the correct predicate, even with both actual projections and all their representatives. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j l : Key} {b : Bool} {u v w r : Path} {f : Depth}
variable {L R : Path → Path}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
theorem free_reference (q : Quotients c e k) (w : Path) :
    (∃ r, parity r = false ∧ SharedEven c e r w) ↔
      visibleAt w ≠ 0 ∨ parity w = false := by
  have cases : (∃ i, Graph i (home w)) ↔ visibleAt w ≠ 0 ∨ parity w = false := by
    rw [visibleAt,parity_home]
    exact (by unfold Graph; decide +kernel : ∀ g, (∃ i, Graph i g) ↔
      Context.visible g ≠ 0 ∨ decide (aa g = 1) = false) _
  rw [← cases]
  constructor
  · rintro ⟨r,p,h⟩
    obtain ⟨i,e⟩ := ref_index q p
    exact ⟨i,(e w).mp h⟩
  · rintro ⟨i,h⟩
    obtain ⟨r,p,e⟩ := index_ref q i
    exact ⟨r,p,(e w).mpr h⟩

theorem not_every (reg : m.Regular) (q : Quotients c e k) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) :
    ¬∀ r, parity r = false → ∀ w, SharedEven c e r w → EqualFeet P w := by
  intro all
  have good (w : Path) (v : visibleAt w ≠ 0) : EqualFeet P w := by
    obtain ⟨r,b,a⟩ := (free_reference q w).mpr (.inl v)
    exact all r b w a
  have n := parity_unique reg q J p (good [0] (by decide)) (good [1,2] (by decide)) (by decide)
  exact (by decide : aa (home [0]) ≠ aa (home [1,2])) n

def SameSample (P Q : Chart) (w : Path) :=
  P w = Q w ∧ ∀ v,
    (P v = Obelisk.radialSetpoint (P w) ↔ Q v = Obelisk.radialSetpoint (Q w)) ∧
    (P v = Obelisk.verticalSetpoint (P w) ↔ Q v = Obelisk.verticalSetpoint (Q w))

theorem local_models {i t : Fin 4} (w : Path)
    (z : character i (visibleAt w) = character t (visibleAt w)) :
    SameSample (model i) (model t) w := by
  have eq (u) (a : visibleAt u = visibleAt w) : model i u = model t u := by
    have b : Graph i (home u) ↔ Graph t (home u) := by rw [as_character,as_character,a,z]
    have y : code i (home u) = code t (home u) := by
      unfold code; unfold Graph at b; simp only [b]
    unfold model point; simp only [y]
  have hit (i : Fin 4) (v) :
      model i v = Obelisk.radialSetpoint (model i w) ∨
      model i v = Obelisk.verticalSetpoint (model i w) → visibleAt v = visibleAt w := by
    rintro (a|a)
    · have b : left (model i) v = left (model i) w := by
        unfold left; rw [a]; simp only [Obelisk.pairX,Obelisk.radialSetpoint]
      exact vis_of_output (k := false) (((coord_model i).1 v w).mp b)
    · have b : right (model i) v = right (model i) w := by
        unfold right; rw [a]; rfl
      exact vis_of_output (k := true) (((coord_model i).2 v w).mp b)
  refine ⟨eq w rfl,fun v => ?_⟩
  by_cases a : visibleAt v = visibleAt w
  · rw [eq v a,eq w rfl]; exact ⟨Iff.rfl,Iff.rfl⟩
  · exact ⟨iff_of_false (fun h => a (hit i v (.inl h))) (fun h => a (hit t v (.inl h))),
      iff_of_false (fun h => a (hit i v (.inr h))) (fun h => a (hit t v (.inr h)))⟩

theorem one_insufficient (w : Path) :
    ∃ i t : Fin 4, SameSample (model i) (model t) w ∧
      ∃ j : Key, EqualFeet (model i) [j] ∧ ¬EqualFeet (model t) [j] := by
  obtain ⟨i,t,a,j,b,d⟩ := (by unfold Graph; decide +kernel : ∀ v, ∃ i t,
    character i v = character t v ∧
      ∃ j, Graph i (home [j]) ∧ ¬Graph t (home [j])) (visibleAt w)
  exact ⟨i,t,local_models _ a,j,(together _ _).mpr ((model_shape _ _).mpr b),
    fun f => d ((model_shape _ _).mp ((together _ _).mp f))⟩

#print axioms free_reference
#print axioms not_every
#print axioms local_models
#print axioms one_insufficient
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
