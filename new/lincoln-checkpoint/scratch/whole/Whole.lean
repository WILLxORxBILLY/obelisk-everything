/-
Whole.lean -- one comparison with everything present, taken together, is news enough. Lean 4.15.0 core only. No `sorry`. Imports News.
-/
import News
namespace Whole
open Finite (Item Allowed)
open Past (mean2 B2 add2 XY oth)
open Apart (Ch Who Src Mind World stt thing get told put acts tick)
open News (pr mac ms both runS P Mv Fine)
/-- the meaning of everything on the list, taken together: the sum of the meanings -/
def whole (L : List Item) : Ch := L.foldl (fun c w => add2 c (mean2 w)) (false, false)
theorem whole_snoc (L : List Item) (w : Item) : whole (L ++ [w]) = add2 (whole L) (mean2 w) := by simp [whole]
/-- **The news: is x other to the whole?** One comparison. -/
def xw (L : List Item) : Bool := B2 (mean2 Finite.X) (whole L)
/-- the thing made to ask "have I had u in my hand?" is always other to x -/
theorem pr_other (u : Item) (h : Allowed mean2 B2 u) : B2 (mean2 Finite.X) (mean2 (pr u)) = true := by
  have nz := News.not_zero u h
  show B2 (true, false) (add2 (mean2 (stt (mean2 u == (true, false)))) (mean2 u)) = true
  generalize mean2 u = p at *; obtain ⟨a, b⟩ := p; revert nz; cases a <;> cases b <;> decide
theorem flips (L : List Item) (u : Item) (h : Allowed mean2 B2 u) : ¬ xw (L ++ [pr u]) = xw L := by
  unfold xw; rw [whole_snoc]; have o := pr_other u h; revert o
  generalize mean2 (pr u) = p; generalize whole L = q; show B2 (true, false) p = true → _
  obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := q; cases a <;> cases b <;> cases c <;> cases d <;> decide
/-- the machine of `News.odd_or_even`, told any yes or no σ about the list that changes when such a thing is new -/
theorem two_ticks (σ : List Item → Bool) (fl : ∀ L u, Allowed mean2 B2 u → ¬ σ (L ++ [pr u]) = σ L) (w : News.St) (g : ∀ u, w.L[w.p]? = some u → Allowed mean2 B2 u) :
    tick 1 (P (σ (tick 1 (P (σ w.L)) ⟨none, fun _ => w.H, w.L, w.p⟩).list)) (tick 1 (P (σ w.L)) ⟨none, fun _ => w.H, w.L, w.p⟩) = ⟨none, fun _ => (mac w).H, (mac w).L, (mac w).p⟩ := by
  cases hu : w.L[w.p]? with
  | none =>
    have t : ∀ b, tick 1 (P b) ⟨none, fun _ => w.H, w.L, w.p⟩ = ⟨none, fun _ => w.H, w.L, w.p⟩ := fun b => by unfold tick; rw [hu]
    rw [t, t]; unfold mac; rw [hu]
  | some u =>
    have o := News.pr_oth u (g u hu)
    have t : tick 1 (P (σ w.L)) ⟨none, fun _ => w.H, w.L, w.p⟩ = ⟨some (σ w.L), fun _ => w.H, if pr u ∈ w.L then w.L else w.L ++ [pr u], w.p⟩ := by
      unfold tick; rw [hu]; show World.mk _ _ (List.foldl put w.L _) _ = _; rw [← News.act_pr w.H u w.L o]; rfl
    rw [t]
    by_cases c : pr u ∈ w.L
    · have k : mac w = ⟨w.H, both w.H u w.L, w.p+1⟩ := by unfold mac; rw [hu]; exact if_pos c
      rw [if_pos c, k]; exact News.tick_at 1 (P (σ w.L)) (W := ⟨some (σ w.L), fun _ => w.H, w.L, w.p⟩) hu (News.P_same _ _ _)
    · have k : mac w = ⟨u, w.L ++ [pr u], 0⟩ := by unfold mac; rw [hu]; exact if_neg c
      rw [if_neg c, k]
      exact News.tick_at 1 (P (σ (w.L ++ [pr u]))) (W := ⟨some (σ w.L), fun _ => w.H, w.L ++ [pr u], w.p⟩) (News.app hu) (News.P_new (fl w.L u (g u hu)) _ _)
theorem sim (σ : List Item → Bool) (fl : ∀ L u, Allowed mean2 B2 u → ¬ σ (L ++ [pr u]) = σ L) (n : Nat) : runS 1 σ none P (2*n) = ⟨none, fun _ => (ms n).H, (ms n).L, (ms n).p⟩ := by
  induction n with
  | zero => rfl
  | succ n ih =>
    show tick 1 (P (σ (tick 1 (P (σ (runS 1 σ none P (2*n)).list)) (runS 1 σ none P (2*n))).list)) (tick 1 (P (σ (runS 1 σ none P (2*n)).list)) (runS 1 σ none P (2*n))) = _
    rw [ih]; exact two_ticks σ fl (ms n) (fun u h => ((News.ms_good n).2 u (List.mem_of_getElem? h)).2)
theorem enough (σ : List Item → Bool) (fl : ∀ L u, Allowed mean2 B2 u → ¬ σ (L ++ [pr u]) = σ L) :
    (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (runS 1 σ none P n).list) ∧ ∀ n, (runS 1 σ none P n).list.Nodup ∧ ∀ x, x ∈ (runS 1 σ none P n).list → XY x ∧ Allowed mean2 B2 x := by
  refine ⟨fun x xy a => ?_, fun n => ⟨(News.runS_grows 1 σ none P n).1, fun x hx => ?_⟩⟩
  · obtain ⟨n, h⟩ := News.ms_all x xy a; exact ⟨2*n, by rw [sim σ fl]; exact h⟩
  · have g : ∀ k, x ∈ (runS 1 σ none P (n+k)).list := by
      intro k; induction k with
      | zero => exact hx
      | succ k ih => obtain ⟨N, e⟩ := (News.runS_grows 1 σ none P (n+k)).2; rw [← Nat.add_assoc, e]; exact List.mem_append.mpr (.inl ih)
    have := g n; rw [← Nat.two_mul, sim σ fl] at this; exact (News.ms_good n).2 x this
/-- **One mark, one hand, three states of mind, plain moves, told the meanings at hand and one comparison: x with the whole. Nothing is left out; each thing is made once.** The mind is told meanings and nothing else. -/
theorem compare_with_the_whole : (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (runS 1 xw none P n).list) ∧ ∀ n, (runS 1 xw none P n).list.Nodup ∧ ∀ x, x ∈ (runS 1 xw none P n).list → XY x ∧ Allowed mean2 B2 x :=
  enough xw (fun L u h => flips L u h)
/-- **The meaning of the whole changes exactly when something new is made.** So "did that make something new?" is "is the meaning of the whole still the same?" -/
theorem whole_changes_iff_new (L : List Item) (w : Item) (h : Allowed mean2 B2 w) : whole (put L w) = whole L ↔ w ∈ L := by
  unfold put; split
  · next c => exact ⟨fun _ => c, fun _ => rfl⟩
  · next c =>
    refine ⟨fun e => ?_, fun k => absurd k c⟩
    exfalso; rw [whole_snoc] at e; have nz := News.not_zero w h; revert e nz
    generalize mean2 w = p; generalize whole L = q; obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := q; cases a <;> cases b <;> cases c <;> cases d <;> decide
/-- and one comparison of p with the whole is the odd-or-even of the things other to p: comparing adds up -/
theorem whole_is_parity (p : Item) : ∀ L : List Item, B2 (mean2 p) (whole L) = (L.countP (fun w => oth p w) % 2 == 1) := by
  have go : ∀ (L : List Item) (c : Ch), B2 (mean2 p) (L.foldl (fun c w => add2 c (mean2 w)) c) = xor (B2 (mean2 p) c) (L.countP (fun w => oth p w) % 2 == 1) := by
    intro L; induction L with
    | nil => intro c; cases h : B2 (mean2 p) c <;> simp [h]
    | cons a L ih =>
      intro c
      have add : B2 (mean2 p) (add2 c (mean2 a)) = xor (B2 (mean2 p) c) (oth p a) := by
        unfold oth; generalize mean2 p = r; generalize mean2 a = s; obtain ⟨a, b⟩ := r; obtain ⟨d, e⟩ := s; obtain ⟨f, g⟩ := c
        cases a <;> cases b <;> cases d <;> cases e <;> cases f <;> cases g <;> rfl
      rw [List.foldl_cons, ih, add, List.countP_cons]
      cases h : oth p a
      · simp
      · rcases Nat.mod_two_eq_zero_or_one (L.countP (fun w => oth p w)) with q | q
        · rw [q]; simp only [if_true]; rw [show (L.countP (fun w => oth p w) + 1) % 2 = 1 by omega]; cases B2 (mean2 p) c <;> rfl
        · rw [q]; simp only [if_true]; rw [show (L.countP (fun w => oth p w) + 1) % 2 = 0 by omega]; cases B2 (mean2 p) c <;> rfl
  intro L; have := go L (false, false); unfold whole; rw [this]
  have z : B2 (mean2 p) (false, false) = false := by generalize mean2 p = r; obtain ⟨a, b⟩ := r; cases a <;> cases b <;> rfl
  rw [z, Bool.false_xor]
#print axioms compare_with_the_whole
#print axioms whole_changes_iff_new
#print axioms whole_is_parity
end Whole
