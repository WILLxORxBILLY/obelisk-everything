import Branch

/-! A rule on one remembered charge and the current charge. Only its
behavior on positively paired inputs is constrained. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Memory
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
  {G : V → V → V}

def Natural (B : LinearMap.BilinForm F V) (G : V → V → V) :=
  ∀ q x y, B x y = 1 → G (turn B q x) (turn B q y) = turn B q (G x y)

theorem linearTurn (B : LinearMap.BilinForm F V) (q x y : V) :
    turn B q (x+y) = turn B q x + turn B q y := by
  simp only [turn,map_add,LinearMap.add_apply,add_smul]
  abel

theorem realization (B : LinearMap.BilinForm F V) :
    Natural B (fun x y => x+y) ∧ Natural B (fun x _ => x) ∧
    Natural B (fun _ y => y) ∧ Natural B (fun _ _ => 0) :=
  ⟨fun _ _ _ _ => (linearTurn _ _ _ _).symm,fun _ _ _ _ => rfl,
    fun _ _ _ _ => rfl,fun q _ _ _ => (zero B q).symm⟩

variable (a : B.IsAlt) (nd : B.Nondegenerate) (cov : Natural B G)
include a nd cov

theorem confined {x y : V} (e : B x y = 1) :
    G x y = B (G x y) y • x + B (G x y) x • y := by
  let z := G x y
  have ey : B y x = 1 := (Otherness.Return.symm a y x).trans e
  have silent (q : V) (hx : B x q = 0) (hy : B y q = 0) : B z q = 0 := by
    apply (fixed _ _).mp
    have eq := cov q x y e
    rw [miss hx,miss hy] at eq
    exact eq.symm
  apply (reading nd _ _ _).mp
  intro t
  let q := t + B x t • y + B y t • x
  have hx : B x q = 0 := by
    simp [q,map_add,map_smul,e,a.self_eq_zero,double]
  have hy : B y q = 0 := by
    simp [q,map_add,map_smul,ey,a.self_eq_zero,double]
  have h := silent q hx hy
  simp only [q,map_add,map_smul,smul_eq_mul] at h
  rw [add_assoc] at h
  rw [map_smul,map_smul,LinearMap.smul_apply,LinearMap.smul_apply,smul_eq_mul,smul_eq_mul,
    mul_comm (B (G x y) y),mul_comm (B (G x y) x)]
  exact sum_zero.mp h

theorem fourChoices {x y : V} (e : B x y = 1) :
    G x y = 0 ∨ G x y = x ∨ G x y = y ∨ G x y = x+y := by
  have h := confined a nd cov e
  rcases binary (B (G x y) x) with h1|h1 <;> rcases binary (B (G x y) y) with h2|h2 <;>
    simp only [h1,h2,zero_smul,one_smul,zero_add,add_zero] at h <;> tauto

omit a nd in
theorem transport {x y : V} (e : B x y = 1) (law : G x y = x+y) (q : V) :
    G (turn B q x) (turn B q y) = turn B q x + turn B q y := by
  rw [cov _ _ _ e,law,linearTurn]

omit nd in
theorem pivot {x y v : V} (e : B x y = 1) (law : G x y = x+y) (p : B x v = 1) :
    G x v = x+v := by
  have finish (z : V) (l : G x z = x+z) (ez : B x z = 1) (h : B z v = 1) : G x v = x+v := by
    have t := transport cov ez l (z+v)
    rw [Separation.swapEdge a h,miss (show B x (z+v) = 0 by rw [map_add,ez,p]; decide)] at t
    exact t
  rcases binary (B y v) with h|h
  · apply finish (turn B x y)
    · have t := transport cov e law x
      rwa [self a] at t
    · rw [← self a x] at e ⊢
      simpa [self a] using (isometry a x x y).trans (show B x y = 1 by simpa [self a] using e)
    · rw [hit ((Otherness.Return.symm a y x).trans e),map_add,LinearMap.add_apply,h,p,zero_add]
  · exact finish y law e h

theorem oneWitness {s t : V} (edge : B s t = 1)
    (nz : G s t ≠ 0) (new : G s t ≠ s) (moves : G s t ≠ t)
    {x y : V} (e : B x y = 1) : G x y = x+y := by
  have law := (((fourChoices a nd cov edge).resolve_left nz).resolve_left new).resolve_left moves
  obtain ⟨p,q,h⟩ := Separation.transitive a nd (edge_nonzero a edge).1 (edge_nonzero a e).1
  have step := transport cov edge law p
  have ep := (isometry a p s t).trans edge
  have eq := (isometry a q _ _).trans ep
  have l := transport cov ep step q
  rw [h] at eq l
  exact pivot a cov eq l e

theorem cycle {s t : V} (edge : B s t = 1) (nz : G s t ≠ 0)
    (new : G s t ≠ s) (moves : G s t ≠ t) {x y : V} (e : B x y = 1) :
    G x y = x+y ∧ G y (x+y) = x ∧ G (x+y) x = y := by
  have law := fun u v => oneWitness a nd cov edge nz new moves (x:=u) (y:=v)
  have k := (Otherness.Return.symm a y x).trans e
  rw [law _ _ e,law y _ (by rw [map_add,k,a.self_eq_zero,add_zero]),
    law (x+y) x (by rw [map_add,LinearMap.add_apply,a.self_eq_zero,k,zero_add])]
  rw [add_comm y (x+y),add_assoc,double,add_zero,add_comm x y,add_assoc,double,add_zero]
  exact ⟨rfl,rfl,rfl⟩
end Otherness.Memory
