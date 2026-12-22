import RefFeet

/-! The two setpoint displacements are linear projections. On a full grid they have the same image and different kernels. No permutation invariance or linearity assumption is used. -/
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
def foldTo (j : Key) (n v : Fin 4) := if v = 0 ∨ v = n then 0 else axis j

def Projections (L R : Path → Path) (j : Key) :=
  ∃ s t : Fin 4, ¬onLine j s ∧ ¬onLine j t ∧ s ≠ t ∧
    ∀ w, visibleAt (L w) = foldTo j s (visibleAt w) ∧
      visibleAt (R w) = foldTo j t (visibleAt w)

theorem range_line (h : FeetAt P L R) (B : Band P j b) (w : Path) :
    onLine j (visibleAt (L w)) ∧ onLine j (visibleAt (R w)) := by
  have line (u : Path) (t : Diagonal P u) : onLine j (visibleAt u) := by
    rcases (B u).mp t with a|a
    · exact .inl a.1
    · exact .inr a.1
  exact ⟨line _ (depths h w).1,line _ (depths h w).2.2.1⟩

theorem outside (D : Data P k) (h : FeetAt P L R) (B : Band P j b)
    (a : ¬onLine j (visibleAt u)) (n : visibleAt u = visibleAt v) :
    visibleAt (L u) ≠ visibleAt (R v) := by
  intro f
  exact a ((cross D h n f) ▸ (range_line h B u).1)

theorem grid_rank (D : Data P k) (h : FeetAt P L R) (B : Band P j b)
    (rect : Rectangle P) : Projections L R j := by
  have zero : Diagonal P [] := (B []).mpr (.inl ⟨rfl,rfl⟩)
  obtain ⟨w,g,v⟩ := (band_axis B j).mpr rfl
  have dw := (together _ _).mp g
  have atZero := at_point D h zero
  have atW := at_point D h dw
  obtain ⟨x,a,c⟩ := rect [] w
  obtain ⟨y,d,e⟩ := rect w []
  have lx : visibleAt (L x) = 0 :=
    congrArg Context.visible (((same_foot D h x []).1 a).trans atZero.1)
  have rx : visibleAt (R x) = axis j :=
    (congrArg Context.visible (((same_foot D h x w).2 c).trans atW.2)).trans v
  have ly : visibleAt (L y) = axis j :=
    (congrArg Context.visible (((same_foot D h y w).1 d).trans atW.1)).trans v
  have ry : visibleAt (R y) = 0 :=
    congrArg Context.visible (((same_foot D h y []).2 e).trans atZero.2)
  have ne : axis j ≠ 0 := (by decide : ∀ i, axis i ≠ 0) _
  have nx : ¬onLine j (visibleAt x) := by
    intro z
    obtain ⟨l,r⟩ := fixed_line D h B z
    exact ne (rx.symm.trans (r.trans (l.symm.trans lx)))
  have ny : ¬onLine j (visibleAt y) := by
    intro z
    obtain ⟨l,r⟩ := fixed_line D h B z
    exact ne (ly.symm.trans (l.trans (r.symm.trans ry)))
  have diff : visibleAt x ≠ visibleAt y := fun t => outside D h B nx t (lx.trans ry.symm)
  refine ⟨_,_,nx,ny,diff,fun u => ?_⟩
  have cases4 : ∀ j s t v, ¬onLine j s → ¬onLine j t → s ≠ t →
      onLine j v ∨ v = s ∨ v = t := by unfold onLine; decide +kernel
  obtain ⟨l,r⟩ := range_line h B u
  rcases cases4 _ _ _ (visibleAt u) nx ny diff with z|z|z
  · rw [(fixed_line D h B z).1,(fixed_line D h B z).2]
    exact (by unfold onLine; decide +kernel : ∀ j s t v, ¬onLine j s → ¬onLine j t →
      onLine j v → v = foldTo j s v ∧ v = foldTo j t v) _ _ _ _ nx ny z
  · have n := outside D h B nx z.symm
    have m := outside D h B (show ¬onLine j (visibleAt u) by rwa [z]) z
    rw [lx] at n
    rw [rx] at m
    rw [z]
    unfold foldTo onLine at *
    grind
  · have n := outside D h B ny z.symm
    have m := outside D h B (show ¬onLine j (visibleAt u) by rwa [z]) z
    rw [ly] at n
    rw [ry] at m
    rw [z]
    unfold foldTo onLine at *
    grind

theorem linear_fold : ∀ j s, ¬onLine j s →
    (∀ u v, foldTo j s (Circuit.xor u v) = Circuit.xor (foldTo j s u) (foldTo j s v)) ∧
    (∀ u, foldTo j s (foldTo j s u) = foldTo j s u) ∧
    (∀ v, (∃ u, foldTo j s u = v) ↔ onLine j v) := by unfold onLine; decide +kernel

#print axioms range_line
#print axioms outside
#print axioms grid_rank
#print axioms linear_fold
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
