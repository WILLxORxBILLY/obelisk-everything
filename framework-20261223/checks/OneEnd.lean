/-! # With waiting the order of the acts does not matter. Core Lean 4.15.0, no imports. Agent-written, Dec 31, 2026. (CHAIN step 278)
I: the parts. adj i j: they touch. act i: what part i does to the state. Parts that do not touch may act in either order (`apart`). n i: how many acts part i has done. The waiting of step 238: a part is ready when no part it touches has done fewer acts than it, and where they have done as many, one of the two goes first (`first`). A run is a list of parts, the first to act first. -/
namespace OneEnd
set_option linter.unusedSectionVars false
variable {I S : Type} [DecidableEq I] (adj first : I → I → Prop) (act : I → S → S)
def one (n : I → Nat) (i : I) : I → Nat := fun k => if k = i then n k + 1 else n k
def Ready (n : I → Nat) (i : I) : Prop := ∀ j, adj i j → n i < n j ∨ (n i = n j ∧ first i j)
def Legal : (I → Nat) → List I → Prop
  | _, [] => True
  | n, i :: l => Ready adj first n i ∧ Legal (one n i) l
def run (s : S) : List I → S
  | [] => s
  | i :: l => run (act i s) l
theorem one_comm (n : I → Nat) (i j : I) : one (one n i) j = one (one n j) i := by
  funext k
  show (if k = j then (if k = i then n k + 1 else n k) + 1 else (if k = i then n k + 1 else n k)) = (if k = i then (if k = j then n k + 1 else n k) + 1 else (if k = j then n k + 1 else n k))
  split <;> split <;> rfl
theorem first_time (i : I) : ∀ k : List I, i ∈ k → ∃ k1 k2, k = k1 ++ i :: k2 ∧ i ∉ k1
  | [], m => absurd m (List.not_mem_nil _)
  | j :: k, m => by
    by_cases e : i = j
    · exact ⟨[], k, by rw [e]; rfl, List.not_mem_nil _⟩
    · obtain ⟨k1, k2, h, o⟩ := first_time i k ((List.mem_cons.1 m).resolve_left e)
      exact ⟨j :: k1, k2, by rw [h]; rfl, fun q => (List.mem_cons.1 q).elim e o⟩
variable {adj first act}
/-- two that touch are never ready at one time -/
theorem not_both (both : ∀ i j, adj i j → adj j i) (anti : ∀ i j, first i j → ¬first j i) {n : I → Nat} {i j : I} (h : Ready adj first n i) (t : adj i j) : ¬Ready adj first n j := fun g => by
  rcases h j t with a | ⟨a, b⟩ <;> rcases g i (both i j t) with c | ⟨c, d⟩
  · omega
  · omega
  · omega
  · exact anti i j b d
/-- a part that is ready stays so while others that do not touch it act -/
theorem stays {n : I → Nat} {i j : I} (h : Ready adj first n i) (ne : i ≠ j) (no : ¬adj i j) : Ready adj first (one n j) i := fun k t => by
  have kj : k ≠ j := fun e => no (e ▸ t)
  have := h k t
  simp only [one, if_neg ne, if_neg kj]; exact this
/-- a part that is ready can be brought to the front of the run -/
theorem to_front (both : ∀ i j, adj i j → adj j i) (anti : ∀ i j, first i j → ¬first j i) (apart : ∀ i j s, i ≠ j → ¬adj i j → act i (act j s) = act j (act i s))
    (i : I) (k2 : List I) : ∀ (k1 : List I) (n : I → Nat) (s : S), i ∉ k1 → Ready adj first n i → Legal adj first n (k1 ++ i :: k2) → Legal adj first (one n i) (k1 ++ k2) ∧ run act s (k1 ++ i :: k2) = run act (act i s) (k1 ++ k2)
  | [], _, _, _, _, l => ⟨l.2, rfl⟩
  | j :: k1, n, s, out, r, l => by
    have ij : i ≠ j := fun e => out (e ▸ List.mem_cons_self _ _)
    have no : ¬adj i j := fun t => not_both both anti r t l.1
    have no' : ¬adj j i := fun t => no (both j i t)
    have ih := to_front both anti apart i k2 k1 (one n j) (act j s) (fun m => out (List.mem_cons_of_mem _ m)) (stays r ij no) l.2
    refine ⟨⟨stays l.1 (Ne.symm ij) no', ?_⟩, ?_⟩
    · rw [one_comm]; exact ih.1
    · show run act (act j s) (k1 ++ i :: k2) = run act (act j (act i s)) (k1 ++ k2)
      rw [ih.2, apart i j s ij no]
/-- **One end.** Two runs that keep to the waiting and in which each part has done as many acts end in the same state, whatever their orders -/
theorem one_end (both : ∀ i j, adj i j → adj j i) (anti : ∀ i j, first i j → ¬first j i) (apart : ∀ i j s, i ≠ j → ¬adj i j → act i (act j s) = act j (act i s)) :
    ∀ (l k : List I) (n : I → Nat) (s : S), Legal adj first n l → Legal adj first n k → (∀ i, l.count i = k.count i) → run act s l = run act s k
  | [], k, _, _, _, _, c => by
    cases k with
    | nil => rfl
    | cons j k => have := c j; simp at this
  | i :: l, k, n, s, hl, hk, c => by
    have m : i ∈ k := List.count_pos_iff.1 (by rw [← c i]; simp)
    obtain ⟨k1, k2, e, out⟩ := first_time i k m
    subst e
    have f := to_front both anti apart i k2 k1 n s out hl.1 hk
    rw [f.2]
    refine one_end both anti apart l (k1 ++ k2) (one n i) (act i s) hl.2 f.1 fun j => ?_
    have := c j
    simp only [List.count_append, List.count_cons] at this ⊢
    omega
end OneEnd
#print axioms OneEnd.not_both
#print axioms OneEnd.one_end
