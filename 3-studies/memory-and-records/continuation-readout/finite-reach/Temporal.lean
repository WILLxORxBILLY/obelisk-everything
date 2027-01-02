/- Standalone temporal lemma. No cardinality assumption on the state space.
   A readout of a pair merging on the next step has independent delays. -/
namespace Temporal

variable {X : Type} (T : X → X)
def run (x : X) : Nat → X
  | 0 => x
  | n+1 => T (run x n)

def Past (u : Nat → X) : Prop := ∀ i, T (u (i+1)) = u i

theorem rewind {u : Nat → X} (h : Past T u) (k j : Nat) :
    run T (u (k+j)) j = u k := by
  induction j generalizing k with
  | zero => rfl
  | succ j ih =>
    rw [show k + (j+1) = k+1+j by omega, run, ih, h k]

theorem diagonal {Y : Type} {u v : Nat → X} (hu : Past T u) (hv : Past T v)
    (q : X → Y) (visible : q (u 0) ≠ q (v 0)) (i : Nat) :
    q (run T (u i) i) ≠ q (run T (v i) i) := by
  have a := rewind T hu 0 i
  have b := rewind T hv 0 i
  rw [Nat.zero_add] at a b
  rwa [a, b]

theorem tail_eq {x y : X} {i : Nat} (h : run T x i = run T y i)
    (j : Nat) (le : i ≤ j) : run T x j = run T y j := by
  induction j with
  | zero =>
    obtain rfl : i = 0 := by omega
    exact h
  | succ j ih =>
    by_cases e : i = j+1
    · exact e ▸ h
    · rw [run, run, ih (by omega)]

theorem above {u v : Nat → X} (hu : Past T u) (hv : Past T v)
    (merge : T (u 0) = T (v 0)) {i j : Nat} (lt : i < j) :
    run T (u i) j = run T (v i) j := by
  apply tail_eq T (i := i+1) _ j lt
  have a := rewind T hu 0 i
  have b := rewind T hv 0 i
  rw [Nat.zero_add] at a b
  rwa [run, run, a, b]

/-- Any rule using strictly later readings fails on one member of the pair.
    The list of available readings can even be infinite. -/
theorem no_later_formula {Y : Type} {u v : Nat → X} (hu : Past T u) (hv : Past T v)
    (merge : T (u 0) = T (v 0)) (q : X → Y) (visible : q (u 0) ≠ q (v 0))
    (i : Nat) (f : (Nat → Y) → Y) :
    ¬ ∀ x, q (run T x i) = f (fun j => q (run T x (i+1+j))) := by
  intro prediction
  apply diagonal T hu hv q visible i
  rw [prediction (u i), prediction (v i)]
  apply congrArg f
  funext j
  rw [above T hu hv merge (show i < i+1+j by omega)]

/-- Different pairs can use different delays and different predictors. -/
theorem reversible_of_later_formula {Y : Type}
    (sep : ∀ x y : X, x ≠ y → ∃ q : X → Y, q x ≠ q y ∧
      ∃ (i : Nat) (f : (Nat → Y) → Y), ∀ z,
        q (run T z i) = f (fun j => q (run T z (i+1+j))))
    {u v : Nat → X} (hu : Past T u) (hv : Past T v)
    (merge : T (u 0) = T (v 0)) : u 0 = v 0 := by
  apply Classical.byContradiction
  intro h
  obtain ⟨q, visible, i, f, eq⟩ := sep _ _ h
  exact no_later_formula T hu hv merge q visible i f eq

#print axioms reversible_of_later_formula

theorem reversible_of_repeat
    (sep : ∀ x y : X, x ≠ y → ∃ q : X → Bool, q x ≠ q y ∧
      ∃ i j : Nat, i < j ∧ ∀ z, q (run T z i) = q (run T z j))
    {u v : Nat → X} (hu : Past T u) (hv : Past T v)
    (merge : T (u 0) = T (v 0)) : u 0 = v 0 := by
  apply Classical.byContradiction
  intro h
  obtain ⟨q, visible, i, j, lt, eq⟩ := sep _ _ h
  apply diagonal T hu hv q visible i
  rw [eq, eq (v i), above T hu hv merge lt]

#print axioms rewind
#print axioms diagonal
#print axioms tail_eq
#print axioms above
#print axioms no_later_formula
#print axioms reversible_of_repeat
end Temporal

namespace FiniteSnapshots

/-- Outermost cell first. -/
def step : List Bool → List Bool
  | [] => []
  | _ :: w => w

def stage (bits : Nat → Bool) : Nat → List Bool
  | 0 => []
  | n+1 => bits n :: stage bits n

theorem length_stage (b : Nat → Bool) (n : Nat) : (stage b n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [stage, ih]

theorem all_pasts (b : Nat → Bool) : Temporal.Past step (stage b) :=
  fun _ => rfl

theorem shared_future (b : Nat → Bool) (n : Nat) :
    Temporal.run step (stage b 0) n = [] := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Temporal.run, ih]; rfl

def tip : List Bool → Bool
  | [] => false
  | b :: _ => b

theorem recover_at_delay (b : Nat → Bool) (i j : Nat) :
    tip (Temporal.run step (stage b (i+1+j)) j) = b i := by
  rw [Temporal.rewind step (all_pasts b)]
  rfl

theorem independent_block (n : Nat) (p : Fin n → Bool) :
    ∃ b : Nat → Bool, ∀ i : Fin n,
      tip (Temporal.run step (stage b n) (n - (i.val + 1))) = p i := by
  let b := fun j => if h : j < n then p ⟨j,h⟩ else false
  refine ⟨b, ?_⟩
  intro i
  have h := recover_at_delay b i.val (n - (i.val + 1))
  rw [show i.val+1+(n-(i.val+1)) = n by omega] at h
  simpa [b, i.isLt] using h

theorem distinct_histories (a b : Nat → Bool) (eq : ∀ n, stage a n = stage b n) :
    a = b := by
  funext n
  exact congrArg tip (eq (n+1))

theorem unbounded_past (b : Nat → Bool) (bound : Nat) :
    ∃ n, bound < (stage b n).length := by
  exact ⟨bound+1, by rw [length_stage]; omega⟩

#print axioms length_stage
#print axioms all_pasts
#print axioms shared_future
#print axioms recover_at_delay
#print axioms independent_block
#print axioms distinct_histories
#print axioms unbounded_past
end FiniteSnapshots
