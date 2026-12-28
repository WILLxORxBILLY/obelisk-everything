import Mathlib
/-! # What is left of a route. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
V = the profiles, B = the comparison, J e = the charge of the edge e, Q v = the place v. A route = the list of the edges it goes along.
A step along the edge e = the turn by J e (F18). The edges are separate charge planes, so their charges are silent to each other (F8). -/
open Finset
namespace Route
variable {E P V : Type*} [Fintype E] [DecidableEq E] [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (J : E → V)
/-- walk the route: one turn after another -/
def walk (l : List E) (w : V) : V := l.foldl (fun w e => w + B (J e) w • J e) w
/-- how often the route uses e, by twos -/
def uses (l : List E) (e : E) : ZMod 2 := (l.count e : ZMod 2)
/-- **1. Only the uses by twos are left.** -/
theorem walk_is_uses (silent : ∀ e f, B (J e) (J f) = 0) (l : List E) (w : V) : walk B J l w = w + ∑ e, (uses l e * B (J e) w) • J e := by
  induction l generalizing w with
  | nil => simp [walk, uses]
  | cons a t ih =>
    have s : ∀ e, B (J e) (w + B (J a) w • J a) = B (J e) w := fun e => by simp [silent]
    have c : ∀ e, uses (a :: t) e = uses t e + if a = e then 1 else 0 := fun e => by
      simp only [uses, List.count_cons, beq_iff_eq]; split <;> simp
    show walk B J t (w + B (J a) w • J a) = _
    rw [ih]
    simp only [s, c, add_mul, add_smul, sum_add_distrib, ite_mul, one_mul, zero_mul, ite_smul, zero_smul, sum_ite_eq, mem_univ, if_true]
    abel
/-- **2. The order of a route is forgotten, and so is the count except by twos.** Two routes with the same uses by twos do the same to everything. -/
theorem order_and_count_forgotten (silent : ∀ e f, B (J e) (J f) = 0) (l l' : List E) (h : ∀ e, uses l e = uses l' e) (w : V) : walk B J l w = walk B J l' w := by
  rw [walk_is_uses B J silent, walk_is_uses B J silent]; simp only [h]
/-- **3. Nothing more is forgotten.** If each edge is at some place, and the edges are independent, the places alone tell the uses by twos. -/
theorem places_see_twos (silent : ∀ e f, B (J e) (J f) = 0) (Q : P → V) (inc : P → E → ZMod 2) (jq : ∀ v e, B (J e) (Q v) = inc v e)
    (at_some : ∀ e, ∃ v, inc v e = 1) (free : ∀ c : E → ZMod 2, ∑ e, c e • J e = 0 → ∀ e, c e = 0) (l l' : List E)
    (same : ∀ v, walk B J l (Q v) = walk B J l' (Q v)) (e : E) : uses l e = uses l' e := by
  obtain ⟨v, hv⟩ := at_some e
  have h := same v
  rw [walk_is_uses B J silent, walk_is_uses B J silent, add_right_inj, ← sub_eq_zero, ← sum_sub_distrib] at h
  have := free (fun e => uses l e * inc v e - uses l' e * inc v e) (by simpa only [jq, ← sub_smul] using h) e
  simp only [hv, mul_one] at this
  exact sub_eq_zero.1 this
omit [DecidableEq E] in
/-- **4. The order sign does not help the places.** On words a turn done twice flips the sign of each item that is other to it (step 26c).
Let a closed route use each edge an even number of times, n e = 2 (m e), forward less back. s v e = 1, -1 or 0 says which end of e is at v; a closed route
comes in to v as often as it goes out. Then the flips at each place cancel. -/
theorem sign_sees_no_more (s : P → E → ℤ) (n m : E → ℤ) (even : ∀ e, n e = 2 * m e) (closed : ∀ v, ∑ e, s v e * n e = 0) (v : P) :
    ∑ e, ((s v e : ℤ) : ZMod 2) * ((m e : ℤ) : ZMod 2) = 0 := by
  have h : ∑ e, s v e * m e = 0 := by
    have := closed v
    have k : ∑ e, s v e * n e = 2 * ∑ e, s v e * m e := by rw [mul_sum]; exact sum_congr rfl fun e _ => by rw [even]; ring
    rw [k] at this; omega
  have := congrArg (Int.cast : ℤ → ZMod 2) h
  simpa using this
end Route
#print axioms Route.walk_is_uses
#print axioms Route.order_and_count_forgotten
#print axioms Route.places_see_twos
#print axioms Route.sign_sees_no_more
