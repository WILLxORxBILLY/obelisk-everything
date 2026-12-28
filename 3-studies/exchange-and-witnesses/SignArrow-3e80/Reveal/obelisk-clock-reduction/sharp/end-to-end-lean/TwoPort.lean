import Arc
import Start
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace ConfinementClock.Device
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
set_option maxHeartbeats 1600000
theorem directedSharp : M.Directed (2*d+1) := by
  intro i b x l o h
  obtain ⟨S,D,m,f,g⟩ := M.fourSite l o h
  let r := finrank ℂ (M.pitch b S)
  let k := d-r
  let z : Phase := ⟨1,by simp⟩
  have c : r ≤ finrank ℂ (M.pitch b D) :=
    LinearMap.finrank_le_finrank_of_injective (g.faithfulFeed f.flip z)
  have a := f.budget g
  have t := g.budget f.flip
  have u : finrank ℂ (M.sideSpace b D) ≤ k := by unfold k r;omega
  have v : finrank ℂ (M.sideSpace b S) ≤ k := by unfold k;omega
  have live : M.Live (2*d+1) i x (fun _ => True) := by
    intro w hw ne
    obtain ⟨j,e⟩ := (M.test_iff _ _ _).mp h w hw ne
    exact ⟨rot 0 i j,trivial,by simpa only [rotSelf] using rotWalk 0 i j 0 w e⟩
  have first := M.nextLive live b
  have len : 2*d = 2*r + 2*k := by unfold k r;omega
  rw [len] at first
  have pass := g.start f.flip u v (f.across _ m) first
    (fun j e => by rw [back];exact e.2)
  let y : M.pitch b S := ⟨M.T b x,x,m,rfl⟩
  have ans := g.discharge f.flip (x := y) pass
  rw [back] at ans
  exact ans

/-- Two-Port Visibility. All dimensions, with only the Device axioms. -/
theorem twoPortVisibility : ker (M.effect (2*d+1) covered) = M.total :=
  (M.directedCriterion (2*d)).mpr M.directedSharp
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Sharp.bondSeparation
#print axioms TP.Uni.splitPorts
#print axioms directedSharp
#print axioms twoPortVisibility
#check @twoPortVisibility
