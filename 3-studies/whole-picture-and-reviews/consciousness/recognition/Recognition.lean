import Cone
set_option autoImplicit false
noncomputable section
namespace Recognition
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V}

def reach (B : LinearMap.BilinForm F V) (s u v t : V) :=
  B s u = 1 ∧ B (turn B u s) v = 1 ∧ turn B v (turn B u s) = t

theorem allOrigins (a : B.IsAlt) (nd : B.Nondegenerate) {s t : V}
    (hs : s ≠ 0) (ht : t ≠ 0) : ∃ u v, reach B s u v t := by
  obtain ⟨z,l,m⟩ := Separation.common a nd hs ht
  refine ⟨s+z,z+t,?_⟩
  unfold reach
  rw [Separation.swapEdge a l,Separation.swapEdge a m,map_add,a.self_eq_zero,zero_add,
    map_add,a.self_eq_zero,zero_add]
  exact ⟨l,m,rfl⟩

theorem noRead (a : B.IsAlt) (nd : B.Nondegenerate) {s t : V} (h : B s t = 1) :
    ¬ ∃ read : V → Prop, ∀ i u v, reach B i u v t → (read t ↔ i = t) := by
  obtain ⟨hs,ht,ne⟩ := edge_nonzero a h
  obtain ⟨u,v,h1⟩ := allOrigins a nd hs ht
  obtain ⟨p,q,h2⟩ := allOrigins a nd ht ht
  rintro ⟨read,spec⟩
  exact ne ((spec s u v h1).mp ((spec t p q h2).mpr rfl))

/-- The same present t, followed by two more hits. The decoder can
even inspect both future probes and the endpoint. -/
theorem separate (a : B.IsAlt) (nd : B.Nondegenerate) {t : V} (ht : t ≠ 0)
    {M : Type} (save : V → M) (read : M → V → V → V → Prop)
    (correct : ∀ i u v k, i ≠ 0 → reach B t u v k → (read (save i) u v k ↔ i = k))
    {s w : V} (hs : s ≠ 0) (hw : w ≠ 0) (eq : save s = save w) : s = w := by
  obtain ⟨u,v,h⟩ := allOrigins a nd ht hw
  apply (correct s u v w hs h).mp
  rw [eq]
  exact (correct w u v w hw h).mpr rfl

theorem traceStep (B : LinearMap.BilinForm F V) (s t q : V) :
    (s+t) + B t q • q = s + turn B q t := by
  rw [turn,add_assoc]

theorem traceRead (s t : V) : s+t = 0 ↔ s=t := sum_zero

#print axioms allOrigins
#print axioms noRead
#print axioms separate
#print axioms traceStep
#print axioms traceRead
end Recognition
