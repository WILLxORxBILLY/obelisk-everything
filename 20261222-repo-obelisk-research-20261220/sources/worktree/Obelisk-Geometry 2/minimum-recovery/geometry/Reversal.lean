import Clocks

/-! Reversal, in a left-trivialized tangent frame. No metric in the
uniqueness argument. The curvature witness uses the Pauli bracket. -/
namespace CellGeometry
open Focus Forcing
noncomputable section

section Group
variable {G : Type} [Group G]

def reflect (x y : G) := x * y⁻¹ * x

theorem fix (x : G) : reflect x x = x := by simp [reflect]
theorem twice (x y : G) : reflect x (reflect x y) = y := by
  unfold reflect
  group
theorem symmetry (x y z : G) :
    reflect x (reflect y z) = reflect (reflect x y) (reflect x z) := by
  unfold reflect
  group
end Group

/-- For a parallel vector with body velocity -A(u,v), inversion takes
its velocity to A(u,v)-[u,v], by differentiating -U v U⁻¹. -/
def reverses (A : V → V → V) :=
  ∀ u v, sub (A u v) (B e0 u v) = sm (-1) (A (sm (-1) u) (sm (-1) v))

theorem unique (A : V → V → V) (both : ∀ u v, A (sm (-1) u) (sm (-1) v) = A u v) :
    reverses A ↔ A = D e0 := by
  constructor
  · intro h
    funext u v
    have e := h u v
    rw [both] at e
    unfold D
    generalize A u v = s, B e0 u v = t at *
    cases s
    cases t
    simp only [sub,sm,add,V.mk.injEq] at e ⊢
    obtain ⟨et,ex,ey,ez⟩ := e
    exact ⟨by linarith,by linarith,by linarith,by linarith⟩
  · intro h u v
    rw [both,h]
    simp only [D,sub,sm,add,V.mk.injEq]
    repeat' first | constructor | ring1

def curv (A : V → V → V) (u v w : V) :=
  sub (sub (A u (A v w)) (A v (A u w))) (A (B e0 u v) w)

theorem forced (A : V → V → V) (both : ∀ u v, A (sm (-1) u) (sm (-1) v) = A u v)
    (rev : reverses A) (u v w : V) :
    curv A u v w = sm (-1/4) (B e0 (B e0 u v) w) := by
  rw [(unique A both).mp rev]
  exact curvature e0 u v w

/-- Continuous family preserving the bracket, metric and geodesic spray. -/
def family (c : ℝ) (u v : V) := sm c (B e0 u v)

theorem metric (c : ℝ) (u v w : V) :
    g (family c u v) w + g v (family c u w) = 0 := by
  simp only [family,B,e0,sm,g]
  ring

theorem spray (c : ℝ) (u : V) : family c u u = o := by
  simp only [family,sm,B,e0,o,V.mk.injEq]
  repeat' first | constructor | ring1

def tidal (A : V → V → V) := g (curv A e1 kZ kZ) e1

theorem tidal_value (c : ℝ) : tidal (family c) = c*(1-c) := by
  simp [tidal,curv,sub,add,sm,family,B,g,e0,e1,kZ]
  ring

/-- Retain every acceleration, the shared algebra, metric and readout. -/
def record (A : V → V → V) := (fun v => A v v, B e0, g, Reverse.read)

theorem ambiguity : ¬ Recovers record tidal := by
  apply (split_iff _ _).mp
  apply split_of_witness
  refine ⟨family 0,family (1/2),?_,?_⟩
  · simp [record,spray]
  · norm_num [tidal_value]

end
end CellGeometry
#print axioms CellGeometry.symmetry
#print axioms CellGeometry.unique
#print axioms CellGeometry.forced
#print axioms CellGeometry.metric
#print axioms CellGeometry.spray
#print axioms CellGeometry.tidal_value
#print axioms CellGeometry.ambiguity
