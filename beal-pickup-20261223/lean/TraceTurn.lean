import UpdateForm
import PairLaw
set_option autoImplicit false
/-!
Section 14v: the trace's profile derived, not assumed (closes audit items 2 and 5 of 14u as far
as Lean can).

Under reading I a performance adds a trace item; its profile is what the rule that produces
traces gives for the target.  If that rule, for a fixed actor, is
  * built in the grammar from the two leaves (target, actor) with coefficients that see only the
    comparison (the two-leaf form of 14f, as in `UpdateForm`),
  * one-to-one over targets (erase nothing, F15), and keeps neither (F6), and
  * records its witness: some positive target leaves a trace that differs from it (F2 read as
    witnessed: a distinction has been witnessed, so the trace shows it),
then the rule is the turn (`trace_is_turn`).  So a positive pair's trace has profile
target + actor, and a silent pair's trace keeps the target's profile.

`no_last_step_turn` and `endless_chain_of_new_steps_turn` then re-prove 14j with that trace rule
in place of the old `htrace` (which wrongly gave silent traces the sum profile).
-/
namespace TraceTurn
open PairLaw

theorem trace_is_turn {V : Type} (addA : V → V) (zero : V) (b : V → Bool) (alpha beta : Bool → Bool)
    (moves : ∀ z, addA z ≠ z) (silent : ∀ z, b (addA z) = b z) (bzero : b zero = false)
    (visible : ∃ z, b z = true)
    (inj : ∀ x y, UpdateForm.upd addA zero b alpha beta x = UpdateForm.upd addA zero b alpha beta y → x = y)
    (keep0 : UpdateForm.upd addA zero b alpha beta zero = zero)
    (witness : ∃ z, b z = true ∧ UpdateForm.upd addA zero b alpha beta z ≠ z) :
    ∀ x, UpdateForm.upd addA zero b alpha beta x = (if b x then addA x else x) := by
  rcases UpdateForm.identity_or_turn addA zero b alpha beta moves silent bzero visible inj keep0 with h | h
  · exfalso
    obtain ⟨z, _, hne⟩ := witness
    exact hne (h z)
  · exact h

/-- 14j with the trace rule of the turn: only positive pairs' traces are used, with profile
target + actor. -/
theorem no_last_step_turn {V I : Type} (D : V → V → Bool) (hs : Sym D) (hd : SilentDiag D)
    (add : V → V → V) (zero : V)
    (cancel : ∀ x y, add x y = zero → x = y)
    (nondeg : ∀ p, p ≠ zero → ∃ q, D q p = true)
    (prof : I → V) (base : V → I) (hbase : ∀ p, prof (base p) = p)
    (t : Law) (witnessed : ∃ u v, D u v = true ∧ eval D u v t = true)
    (trace : I → I → I)
    (hpos : ∀ i j, D (prof i) (prof j) = true → prof (trace i j) = add (prof j) (prof i)) :
    ∀ i j, eval D (prof i) (prof j) t = true →
      ∃ k, eval D (prof k) (prof (trace i j)) t = true := by
  intro i j hij
  obtain ⟨c, d, _, h⟩ := law_shape D hs hd t
  cases hD : D (prof i) (prof j)
  · refine ⟨trace i j, ?_⟩
    rw [h] at hij ⊢
    rw [hD] at hij
    rw [hd]
    exact hij
  · have ne : prof (trace i j) ≠ zero := by
      intro e
      rw [hpos i j hD] at e
      have same := cancel _ _ e
      rw [← same, hd] at hD
      exact Bool.noConfusion hD
    obtain ⟨q, hq⟩ := nondeg _ ne
    exact ⟨base q, by rw [hbase]; exact witnessed_performs_every_positive D hs hd t witnessed q _ hq⟩

theorem endless_chain_of_new_steps_turn {V I : Type} (D : V → V → Bool) (hs : Sym D) (hd : SilentDiag D)
    (add : V → V → V) (zero : V)
    (cancel : ∀ x y, add x y = zero → x = y)
    (nondeg : ∀ p, p ≠ zero → ∃ q, D q p = true)
    (prof : I → V) (base : V → I) (hbase : ∀ p, prof (base p) = p)
    (t : Law) (witnessed : ∃ u v, D u v = true ∧ eval D u v t = true)
    (trace : I → I → I)
    (hpos : ∀ i j, D (prof i) (prof j) = true → prof (trace i j) = add (prof j) (prof i))
    (depth : I → Nat) (hdepth : ∀ i j, depth j < depth (trace i j)) :
    ∃ seq : Nat → I × I,
      (∀ n, eval D (prof (seq n).1) (prof (seq n).2) t = true) ∧
      (∀ n, (seq (n + 1)).2 = trace (seq n).1 (seq n).2) ∧
      (∀ m n, m < n → (seq m).2 ≠ (seq n).2) := by
  have step := no_last_step_turn D hs hd add zero cancel nondeg prof base hbase t witnessed trace hpos
  have start : ∃ p : I × I, eval D (prof p.1) (prof p.2) t = true := by
    obtain ⟨u, v, _, he⟩ := witnessed
    exact ⟨(base u, base v), by simp only [hbase]; exact he⟩
  let P := {p : I × I // eval D (prof p.1) (prof p.2) t = true}
  let nxt : P → P := fun p =>
    ⟨(Classical.choose (step p.1.1 p.1.2 p.2), trace p.1.1 p.1.2),
     Classical.choose_spec (step p.1.1 p.1.2 p.2)⟩
  let p0 : P := ⟨Classical.choose start, Classical.choose_spec start⟩
  let f : Nat → P := fun n => Nat.rec p0 (fun _ q => nxt q) n
  have hnext : ∀ n, (f (n + 1)).1.2 = trace (f n).1.1 (f n).1.2 := fun n => rfl
  have up : ∀ n, depth (f n).1.2 < depth (f (n + 1)).1.2 := by
    intro n; rw [hnext n]; exact hdepth _ _
  have mono : ∀ m k, depth (f m).1.2 < depth (f (m + k + 1)).1.2 := by
    intro m k
    induction k with
    | zero => exact up m
    | succ k ih => exact Nat.lt_trans ih (up (m + k + 1))
  refine ⟨fun n => (f n).1, fun n => (f n).2, hnext, fun m n hmn e => ?_⟩
  obtain ⟨k, hk⟩ : ∃ k, n = m + k + 1 := ⟨n - m - 1, by omega⟩
  have := mono m k
  simp only at e
  rw [← hk, ← e] at this
  exact Nat.lt_irrefl _ this

/-- The join: if, for every actor, the rule producing traces meets the conditions of
`trace_is_turn`, then the traces of positive pairs have profile target + actor, which is all
`no_last_step_turn` needs. -/
theorem hpos_of_rules {V I : Type} (D : V → V → Bool) (add : V → V → V) (zero : V)
    (prof : I → V) (trace : I → I → I)
    (alpha beta : V → Bool → Bool)
    (rule : ∀ i j, prof (trace i j) =
      UpdateForm.upd (fun z => add z (prof i)) zero (D (prof i)) (alpha (prof i)) (beta (prof i)) (prof j))
    (isTurn : ∀ a : V, (∃ z, D a z = true) → ∀ x,
      UpdateForm.upd (fun z => add z a) zero (D a) (alpha a) (beta a) x = (if D a x then add x a else x)) :
    ∀ i j, D (prof i) (prof j) = true → prof (trace i j) = add (prof j) (prof i) := by
  intro i j hD
  rw [rule, isTurn (prof i) ⟨prof j, hD⟩, hD]
  rfl

/-- Per-actor conditions give the turn for every actor that compares positively with something. -/
theorem rules_are_turns {V : Type} (D : V → V → Bool) (add : V → V → V) (zero : V)
    (alpha beta : V → Bool → Bool)
    (cond : ∀ a : V, (∃ z, D a z = true) →
      (∀ z, add z a ≠ z) ∧ (∀ z, D a (add z a) = D a z) ∧ D a zero = false ∧
      (∀ x y, UpdateForm.upd (fun z => add z a) zero (D a) (alpha a) (beta a) x =
              UpdateForm.upd (fun z => add z a) zero (D a) (alpha a) (beta a) y → x = y) ∧
      UpdateForm.upd (fun z => add z a) zero (D a) (alpha a) (beta a) zero = zero ∧
      (∃ z, D a z = true ∧ UpdateForm.upd (fun z => add z a) zero (D a) (alpha a) (beta a) z ≠ z)) :
    ∀ a : V, (∃ z, D a z = true) → ∀ x,
      UpdateForm.upd (fun z => add z a) zero (D a) (alpha a) (beta a) x = (if D a x then add x a else x) := by
  intro a vis
  obtain ⟨m, s, bz, inj, k0, w⟩ := cond a vis
  exact trace_is_turn _ _ _ _ _ m s bz vis inj k0 w

end TraceTurn
#print axioms TraceTurn.trace_is_turn
#print axioms TraceTurn.no_last_step_turn
#print axioms TraceTurn.endless_chain_of_new_steps_turn
#print axioms TraceTurn.hpos_of_rules
#print axioms TraceTurn.rules_are_turns
