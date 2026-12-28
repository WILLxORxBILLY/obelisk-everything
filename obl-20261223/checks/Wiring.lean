/- Agent-written, 2026-12-28. The record's Markov claim for wiring (Dec 20, turn 7204, sections VIII and IX), checked.
An elementary expression is a list of answers, one per port, true at its two ports. beta (dot) is overlap parity; the F18 turn
T_a(x) = x + beta(a, x) a. The update of the comparison table under a turn, for any number of ports, and the record's star and
triangle. Exhaustive counts are in wiring_checks.py. -/
set_option autoImplicit false
namespace Wiring
def dot : List Bool → List Bool → Bool
  | a :: u, b :: v => xor (a && b) (dot u v)
  | _, _ => false
def vx : List Bool → List Bool → List Bool
  | a :: u, b :: v => xor a b :: vx u v
  | u, _ => u
def turn (a x : List Bool) : List Bool := if dot a x then vx x a else x
def meet (u v : List Bool) : Bool := (List.zipWith (· && ·) u v).any id
theorem dot_comm (u v : List Bool) : dot u v = dot v u := by
  induction u generalizing v with
  | nil => cases v <;> rfl
  | cons a u ih => cases v with
    | nil => rfl
    | cons b v => simp only [dot, ih v, Bool.and_comm]
/-- beta adds: the comparison of a sum is the sum of the comparisons -/
theorem dot_vx (u v w : List Bool) (h1 : u.length = v.length) (h2 : v.length = w.length) :
    dot (vx u v) w = xor (dot u w) (dot v w) := by
  induction u generalizing v w with
  | nil => cases v <;> cases w <;> simp_all [vx, dot]
  | cons a u ih => cases v with
    | nil => simp at h1
    | cons b v => cases w with
      | nil => simp at h2
      | cons c w =>
        simp only [vx, dot, List.length_cons, Nat.add_right_cancel_iff] at *
        rw [ih v w h1 h2]; cases a <;> cases b <;> cases c <;> simp
theorem vx_length (u v : List Bool) (h : u.length = v.length) : (vx u v).length = u.length := by
  induction u generalizing v with
  | nil => cases v <;> rfl
  | cons a u ih => cases v with
    | nil => simp at h
    | cons b v => simp only [vx, List.length_cons]; rw [ih v (by simpa using h)]
theorem vx_cancel (x a : List Bool) (h : x.length = a.length) : vx (vx x a) a = x := by
  induction x generalizing a with
  | nil => cases a <;> rfl
  | cons p x ih => cases a with
    | nil => simp at h
    | cons q a => simp only [vx]; rw [ih a (by simpa using h)]; cases p <;> cases q <;> rfl
/-- **The update law** (turn_updates_G): after the turn T_a(x), the comparison of x with any z is computed from the old table
alone: beta(T_a x, z) = beta(x, z) + beta(a, x) beta(a, z). This is G' = E^T G E, entry by entry, for any number of ports -/
theorem turn_updates_G (a x z : List Bool) (h1 : x.length = a.length) (h2 : a.length = z.length) :
    dot (turn a x) z = xor (dot x z) (dot a x && dot a z) := by
  unfold turn; cases h : dot a x
  · simp
  · simp only [ite_true]; rw [dot_vx x a z h1 h2]; simp
/-- **The turn undoes itself** (turn_twice), for an expression silent with itself (two ports: beta(a, a) = 0) -/
theorem turn_twice (a x : List Bool) (h : x.length = a.length) (ha : dot a a = false) : turn a (turn a x) = x := by
  unfold turn; cases hx : dot a x
  · simp [hx]
  · simp only [ite_true]
    have : dot a (vx x a) = true := by
      rw [dot_comm, dot_vx x a a h rfl, dot_comm, hx, ha]; rfl
    rw [this]; simp only [ite_true]; exact vx_cancel x a h
/-- The record's example, ports a b c d -/
def A : List Bool := [true, true, false, false]
def B : List Bool := [false, true, true, false]
def Cstar : List Bool := [false, true, false, true]
def Ctri : List Bool := [true, false, true, false]
/-- **Star and triangle: the same pairwise state** (same_pairwise): every pair meets and every comparison is 1, in both -/
theorem same_pairwise :
    (dot A B, dot A Cstar, dot B Cstar, meet A B, meet A Cstar, meet B Cstar) =
    (dot A B, dot A Ctri, dot B Ctri, meet A B, meet A Ctri, meet B Ctri) ∧ dot A B = true ∧ dot A Ctri = true ∧
    dot B Ctri = true ∧ meet A Ctri = true ∧ meet B Ctri = true := by decide
/-- **The same turn, then different readings** (not_markov): after T_A(B) in both, the new B and C have the same comparison,
but meet in the triangle and not in the star. A state of pairwise bits alone is not Markov once meetings can be read -/
theorem not_markov : dot (turn A B) Cstar = dot (turn A B) Ctri ∧ meet (turn A B) Cstar = false ∧ meet (turn A B) Ctri = true := by
  decide
/-- **K tells them apart** (kernel_differs): in the triangle A + B + C cancels at every port; in the star it does not -/
theorem kernel_differs : vx (vx A B) Ctri = [false, false, false, false] ∧ vx (vx A B) Cstar ≠ [false, false, false, false] := by
  decide
end Wiring
#print axioms Wiring.dot_vx
#print axioms Wiring.turn_updates_G
#print axioms Wiring.turn_twice
#print axioms Wiring.same_pairwise
#print axioms Wiring.not_markov
#print axioms Wiring.kernel_differs
