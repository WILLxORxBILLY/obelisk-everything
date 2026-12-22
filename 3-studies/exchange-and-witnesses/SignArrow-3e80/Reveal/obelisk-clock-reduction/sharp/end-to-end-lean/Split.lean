import March
open Module LinearMap Submodule Motion
open scoped InnerProductSpace
namespace ConfinementClock.Device.Pair
noncomputable section
open Duo Sharp
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} {M : Device H d} {i : V} {b : Bool} {S D : Space H}
variable (f : M.Pair i b S D) (g : M.Pair (ConfinementClock.step i b) b D S)
set_option maxHeartbeats 2400000
lemma divide {x : M.pitch b D} (h : (x:H) ∈ M.ready b (2*finrank ℂ (M.pitch b D))) :
    ∃ (z w : Phase) (u v : M.pitch b D), x = u+v ∧
      (∀ l : List (Duo M b S D (f.feed g z) (g.feed f.flip w)), hit left l → prod act l u = 0) ∧
      (∀ l : List (Duo M b S D (f.feed g z) (g.feed f.flip w)), hit right l → prod act l v = 0) := by
  let a := f.leg g
  let c := g.leg f.flip
  obtain ⟨z,w,p,q⟩ := best a c
  let A := f.feed g z
  let B := g.feed f.flip w
  let e := Shot.empty (M := M) (b := b) (S := S) (D := D) A
  let j := Shot.empty (M := M) (b := b) (S := D) (D := S) B
  let t := Shot.tag A (f.gradPass g z)
  let s := Shot.tag B (g.gradPass f.flip w)
  refine ⟨z,w,?_⟩
  apply TP.Uni.splitPorts (ι := Duo M b S D A B) act left right
    (round a c z w) (gram (a.C z)) (far a c z w) p q (gramPos _) (gramPos _)
    (le_refl _) (e,j) (t,j) (e,s) (t,s) rfl rfl
    (LinearMap.ext (transport a c z w))
    (LinearMap.ext (fun y => transport a c z w (gram (a.C z) y))) trivial trivial trivial trivial
  · intro m l r
    rw [act,m.1.base l,m.2.base r];rfl
  · intro m l y hy
    have k := (gramZero _ _).mp hy
    have v := m.1.kills l y ((f.dark g z y).mp k)
    rw [act,comp_apply,v,map_zero]
  · intro m r l y hy
    have k := (gramZero ((c.C w).comp (a.A z)) y).mp hy
    have v := m.2.kills r (A y) ((g.dark f.flip w (A y)).mp k)
    rw [act,comp_apply,m.1.base l];exact v
  · exact f.mixed g h
#print axioms divide
