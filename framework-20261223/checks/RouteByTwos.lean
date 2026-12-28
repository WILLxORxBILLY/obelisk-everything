import Mathlib
/-! # A route by edge charges keeps only how often each edge is used, by twos. Lean 4.15.0, Mathlib v4.15.0.
Agent-written (framework session), Dec 28, 2026. V = the profiles, B = the comparison, J e = the charge of edge e.
The edges are silent to each other (a net, `ELLIS-grounded.md`). A route is a list of edges; it acts by one turn for each (F18). -/
open Finset
namespace RouteByTwos
variable {E V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (J : E → V)
theorem two (v : V) : v + v = 0 := by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
/-- the route l acts on w: one turn for each edge, in order -/
def route (l : List E) (w : V) : V := l.foldl (fun w e => w + B (J e) w • J e) w
/-- **1. With the edges silent to each other, a route is one sum** (no turn changes what the next one reads) -/
theorem route_sum (silent : ∀ e f, B (J e) (J f) = 0) (l : List E) (w : V) :
    route B J l w = w + (l.map fun e => B (J e) w • J e).sum := by
  unfold route
  induction l generalizing w with
  | nil => simp
  | cons e t ih =>
    rw [List.foldl_cons, ih]
    have : ∀ k, B (J k) (w + B (J e) w • J e) = B (J k) w := fun k => by simp [silent]
    simp only [this, List.map_cons, List.sum_cons, add_assoc]
/-- **2. The order is forgotten:** two routes that use the same edges as often give the same result -/
theorem order_forgotten (silent : ∀ e f, B (J e) (J f) = 0) (l l' : List E) (p : l.Perm l') (w : V) :
    route B J l w = route B J l' w := by
  rw [route_sum B J silent, route_sum B J silent, (p.map _).sum_eq]
/-- **3. Only by twos:** an edge used twice more changes nothing (F18, T² = I) -/
theorem by_twos (silent : ∀ e f, B (J e) (J f) = 0) (l l' : List E) (e : E) (p : l.Perm (e :: e :: l')) (w : V) :
    route B J l w = route B J l' w := by
  rw [order_forgotten B J silent l _ p, route_sum B J silent, route_sum B J silent]
  simp only [List.map_cons, List.sum_cons, ← add_assoc]
  rw [add_assoc w, two, add_zero]
end RouteByTwos
#print axioms RouteByTwos.route_sum
#print axioms RouteByTwos.order_forgotten
#print axioms RouteByTwos.by_twos
