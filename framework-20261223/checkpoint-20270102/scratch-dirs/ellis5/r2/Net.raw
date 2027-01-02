import Mathlib
/-! # Many places. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 26, 2026.
E = the lines, P = the places. A word has a step part j and a reading part x on each line (J = (1,0), X = (0,1)).
at' v e = 1 when line e meets place v. The joint fact of place v is X on every line that meets it. A path is a set of lines, taken as steps. -/
namespace Net
open Finset
variable {E P : Type*} [Fintype E] [Fintype P]
structure Word (E : Type*) where
  j : E → ZMod 2
  x : E → ZMod 2
def B (u v : Word E) : ZMod 2 := ∑ e, (u.j e * v.x e + u.x e * v.j e)
/-- the charge: J counts 1, X and Y count 0 -/
def q (u : Word E) : ZMod 2 := ∑ e, u.j e * (1 + u.x e)
def place (at' : P → E → ZMod 2) (v : P) : Word E := &lt;fun _ =&gt; 0, at' v&gt;
def path (c : E → ZMod 2) : Word E := &lt;c, fun _ =&gt; 0&gt;
/-- how many lines of the path meet the place, even or odd -/
def meets (at' : P → E → ZMod 2) (c : E → ZMod 2) (v : P) : ZMod 2 := ∑ e, at' v e * c e
/-- **1. All joint facts can be held together, whatever the net.** Each one reads. -/
theorem places_together (at' : P → E → ZMod 2) (v w : P) : B (place at' v) (place at' w) = 0 ∧ q (place at' v) = 0 := by
  simp [B, q, place]
/-- **2. A path undoes the joint fact of a place exactly when it meets the place an odd number of times:** at its ends -/
theorem path_undoes_its_ends (at' : P → E → ZMod 2) (c : E → ZMod 2) (v : P) : B (place at' v) (path c) = meets at' c v := by
  simp [B, place, path, meets]
/-- **3. A closed path, a loop, leaves every joint fact alone, and every other path.** So loops and places can be known together. -/
theorem loops_leave_places_alone (at' : P → E → ZMod 2) (c d : E → ZMod 2) (closed : ∀ v, meets at' c v = 0) :
    (∀ v, B (place at' v) (path c) = 0) ∧ B (path c) (path d) = 0 := by
  refine &lt;fun v =&gt; by rw [path_undoes_its_ends, closed], by simp [B, path]&gt;
/-- **4. A loop with an odd number of lines acts; with an even number it reads.** -/
theorem loop_charge (c : E → ZMod 2) : q (path c) = ∑ e, c e := by simp [q, path]
/-- **5. Every line has two ends, so all the joint facts together are nothing.** -/
theorem all_places_together (at' : P → E → ZMod 2) (two : ∀ e, ∑ v, at' v e = 0) : ∀ e, ∑ v, (place at' v).x e = 0 := two
/-- **the odd places come in twos:** in any record (additive on words), the values of all the joint facts add to 0 -/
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
/-- **6. Places say nothing about loops.** A joint reading and a set of steps are the same word only when both are nothing. -/
theorem places_and_loops_independent (x c : E → ZMod 2) (h : (&lt;fun _ =&gt; 0, x&gt; : Word E) = &lt;c, fun _ =&gt; 0&gt;) : x = 0 ∧ c = 0 := by
  injection h with h1 h2
  exact &lt;funext fun e =&gt; congrFun h2 e, funext fun e =&gt; (congrFun h1 e).symm&gt;
end Net
#print axioms Net.loops_leave_places_alone
#print axioms Net.loop_charge
#print axioms Net.odd_places_come_in_twos
#print axioms Net.a_path_has_even_ends
#print axioms Net.places_and_loops_independent
