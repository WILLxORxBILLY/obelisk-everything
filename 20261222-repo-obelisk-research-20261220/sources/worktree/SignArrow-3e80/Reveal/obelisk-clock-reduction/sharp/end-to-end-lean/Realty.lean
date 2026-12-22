import Leg
open Module LinearMap Filter Topology ConfinementClock Motion
open scoped InnerProductSpace ComplexConjugate
namespace ConfinementClock.Device.Pair
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
variable (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
set_option maxHeartbeats 1200000
def leg : Leg (M.pitch b D) (M.pitch b S) H where
  A := f.feed g
  C := f.echo g
  law := f.law g
  cont := by
    intro z w h
    have l : Lim (fun n => (f.loop (w n)).toLinearMap) (f.loop z).toLinearMap := by
      change Lim (fun n => f.line (w n)) (f.line z)
      simp only [line,Lim,map_sub,map_smul]
      exact tendsto_const_nhds.sub (h.smul tendsto_const_nhds)
    exact (((Lim.inv (a := fun n => f.loop (w n)) (u := f.loop z) l).pre g.entry).post
      S.subtype).post (M.cycleOp (!b))
include f in
lemma flip : M.Pair (step (step i b) b) b S D := by rw [back];exact f
lemma dark (z : Phase) (x : M.pitch b D) :
    f.echo g z x = 0 ↔ M.cycleOp (!b) (x:H) = 0 := by
  constructor
  · intro h
    have e := f.equation g z x
    change M.cycleOp (!b) (f.wave g z x) = 0 at h
    rw [h,smul_zero,add_zero] at e
    rwa [← e]
  · intro h
    have a := f.equation g z x
    have r : f.wave g z x - (x:H) ∈ S := sub_mem (f.insideWave g z x) (g.receive x.property)
    have t := f.noLoop r z.property (by rw [map_sub,h,sub_zero];exact sub_eq_iff_eq_add'.mpr a)
    change M.cycleOp (!b) (f.wave g z x) = 0
    rwa [sub_eq_zero.mp t]
#print axioms leg
#print axioms dark
