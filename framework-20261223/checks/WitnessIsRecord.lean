/-! # Step 60: the witness of a step is a record, not a query (framework session, Dec 26)
Lean 4.15.0 core. Decision 1 needs "did a step happen" to be retained; the fired and frozen worlds
have the same comparison table. Could a query retain it? By F3 a query is a comparison D(W, −), and
by F8 the comparison is additive. Under decision 2 a trace is compared through its profile u + v.
* `no_query_witnesses` (every frame): no comparison reads 1 on a trace's profile u + v while reading 0
  on both u and v. So no query tells the trace from what it was made of.
* `query_misses_trace` (every frame): whatever a comparison reads on the trace, it already reads on
  the pair, so the frozen world (u, v) and the fired world (u, v, t) give one query the same answers
  wherever it is 0 on u and v.
Hence, with D1, F3, F8 and decision 2, the witness cannot be a query. The register supplies the other
kind of retained thing: F15's record R : X → Z is any function, and F20's trace is a sequence of
enacted interactions, not a query. So the witness is a record (F20), and the frame stays one pair
(steps 56, 59). A second pair needs a query that does read traces: F21's Q_h(t) = view(ht), with
`view` supplied by the formulation (F12), which is A1. -/
namespace WitnessIsRecord

theorem no_query_witnesses {V : Type} (add : V → V → V) (D : V → V → Bool)
    (hadd : ∀ w y z, D w (add y z) = xor (D w y) (D w z)) (w u v : V) :
    ¬ (D w (add u v) = true ∧ D w u = false ∧ D w v = false) := by
  intro ⟨h1, h2, h3⟩
  rw [hadd, h2, h3] at h1
  cases h1

theorem query_misses_trace {V : Type} (add : V → V → V) (D : V → V → Bool)
    (hadd : ∀ w y z, D w (add y z) = xor (D w y) (D w z)) (w u v : V)
    (hu : D w u = false) (hv : D w v = false) : D w (add u v) = false := by
  rw [hadd, hu, hv]; rfl
end WitnessIsRecord
#print axioms WitnessIsRecord.no_query_witnesses
#print axioms WitnessIsRecord.query_misses_trace
