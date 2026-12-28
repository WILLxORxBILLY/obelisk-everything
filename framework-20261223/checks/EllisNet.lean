import Mathlib
/-! # A net of edges. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 26, 2026; explanations rewritten Dec 27.
E = the edges, P = the corners of the net. A profile has a j part and an x part on each edge (J = (1,0), X = (0,1); J is charged, X and Y are
not, as in EllisJoin.lean). at' v e = 1 when edge e meets corner v. The joint member of corner v is X on every edge that meets it.
A path is J on a set of edges. -/
namespace Net
open Finset
variable {E P : Type*} [Fintype E] [Fintype P]
structure Word (E : Type*) where
  j : E → ZMod 2
  x : E → ZMod 2
def B (u v : Word E) : ZMod 2 := ∑ e, (u.j e * v.x e + u.x e * v.j e)
/-- the charge: J counts 1, X and Y count 0 -/
def q (u : Word E) : ZMod 2 := ∑ e, u.j e * (1 + u.x e)
def place (at' : P → E → ZMod 2) (v : P) : Word E := ⟨fun _ => 0, at' v⟩
def path (c : E → ZMod 2) : Word E := ⟨c, fun _ => 0⟩
/-- how many edges of the path meet the place, even or odd -/
def meets (at' : P → E → ZMod 2) (c : E → ZMod 2) (v : P) : ZMod 2 := ∑ e, at' v e * c e
/-- **1. All joint members are uncharged and silent to each other, whatever the net.** -/
theorem places_together (at' : P → E → ZMod 2) (v w : P) : B (place at' v) (place at' w) = 0 ∧ q (place at' v) = 0 := by
  simp [B, q, place]
/-- **2. A path is other to the joint member of a corner exactly when it meets the corner an odd number of times:** at its ends -/
theorem path_undoes_its_ends (at' : P → E → ZMod 2) (c : E → ZMod 2) (v : P) : B (place at' v) (path c) = meets at' c v := by
  simp [B, place, path, meets]
/-- **3. A closed path, a loop, is silent to every joint member and to every other path.** So loops with an even number of edges and joint members
can be in one silent set. -/
theorem loops_leave_places_alone (at' : P → E → ZMod 2) (c d : E → ZMod 2) (closed : ∀ v, meets at' c v = 0) :
    (∀ v, B (place at' v) (path c) = 0) ∧ B (path c) (path d) = 0 := by
  refine ⟨fun v => by rw [path_undoes_its_ends, closed], by simp [B, path]⟩
/-- **4. A loop with an odd number of edges is charged; with an even number it is uncharged.** -/
theorem loop_charge (c : E → ZMod 2) : q (path c) = ∑ e, c e := by simp [q, path]
/-- **5. Every edge has two ends, so all the joint members add up to neither.** -/
theorem all_places_together (at' : P → E → ZMod 2) (two : ∀ e, ∑ v, at' v e = 0) : ∀ e, ∑ v, (place at' v).x e = 0 := two
/-- **the odd corners come in twos:** in any record that adds up, the signs of all the joint members add to 0 -/
theorem odd_places_come_in_twos (at' : P → E → ZMod 2) (two : ∀ e, ∑ v, at' v e = 0) (value : (E → ZMod 2) →+ ZMod 2) :
    ∑ v, value (at' v) = 0 := by
  rw [← map_sum]
  have : ∑ v, at' v = 0 := by ext e; rw [Finset.sum_apply]; exact two e
  rw [this, map_zero]
/-- a path changes the values at its two ends together, so the total never moves -/
theorem a_path_has_even_ends (at' : P → E → ZMod 2) (two : ∀ e, ∑ v, at' v e = 0) (c : E → ZMod 2) : ∑ v, meets at' c v = 0 := by
  simp only [meets]
  rw [Finset.sum_comm]
  simp only [← Finset.sum_mul, two, zero_mul, Finset.sum_const_zero]
/-- **6.** A profile with only x parts and a profile with only j parts are the same only when both are neither. -/
theorem places_and_loops_independent (x c : E → ZMod 2) (h : (⟨fun _ => 0, x⟩ : Word E) = ⟨c, fun _ => 0⟩) : x = 0 ∧ c = 0 := by
  injection h with h1 h2
  exact ⟨funext fun e => congrFun h2 e, funext fun e => (congrFun h1 e).symm⟩
end Net
#print axioms Net.loops_leave_places_alone
#print axioms Net.loop_charge
#print axioms Net.odd_places_come_in_twos
#print axioms Net.a_path_has_even_ends
#print axioms Net.places_and_loops_independent
