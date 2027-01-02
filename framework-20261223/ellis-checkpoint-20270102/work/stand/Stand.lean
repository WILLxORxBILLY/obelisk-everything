import Mathlib
/-! # What stands when a comparison counts. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 29, 2026.
M = the counts (any group of whole-number counts, for any net, any number of start items). w u v = the counted comparison, a whole number, with w u u = 0. N = the meanings, r = reading by twos. Yes-or-no: two meanings are other when the count is odd. -/
namespace Stand
variable {M N : Type*} [AddCommGroup M] [AddCommGroup N]
/-- the turn of v by u, in counts (F18 with a counted comparison) -/
def turn (w : M →+ M →+ ℤ) (u v : M) : M := v + w u v • u
/-- if the law counts: every two with a count that is not 0 fire, round after round -/
def C (w : M →+ M →+ ℤ) (S : Set M) : ℕ → Set M
  | 0 => S
  | n + 1 => C w S n ∪ {t | ∃ u ∈ C w S n, ∃ v ∈ C w S n, w u v ≠ 0 ∧ t = turn w u v}
/-- the register's law: every two that are other fire -/
def Y (o : N → N → Prop) (S : Set N) : ℕ → Set N
  | 0 => S
  | n + 1 => Y o S n ∪ {t | ∃ a ∈ Y o S n, ∃ b ∈ Y o S n, o a b ∧ t = b + a}
/-- **1. By twos nothing changes.** Even if the law counted, the same meanings would be made, and at the same depth, for every net. -/
theorem same_meanings_same_depth (w : M →+ M →+ ℤ) (r : M →+ N) (two : ∀ x : N, x + x = 0) (o : N → N → Prop) (odd : ∀ u v, o (r u) (r v) ↔ Odd (w u v)) (S : Set M) :
    ∀ n, r '' C w S n = Y o (r '' S) n := by
  have even_turn : ∀ (k : ℤ) (u : M), Even k → r (k • u) = 0 := by
    rintro _ u ⟨m, rfl⟩; rw [add_smul, map_add]; exact two _
  have odd_turn : ∀ (k : ℤ) (u : M), Odd k → r (k • u) = r u := by
    rintro _ u ⟨m, rfl⟩; rw [add_smul, one_smul, map_add, even_turn (2 * m) u (even_two_mul m), zero_add]
  intro n; induction n with
  | zero => rfl
  | succ n ih =>
    ext t; constructor
    · rintro ⟨s, hs | ⟨u, hu, v, hv, _, rfl⟩, rfl⟩
      · exact Or.inl (ih ▸ ⟨s, hs, rfl⟩)
      · have ru : r u ∈ Y o (r '' S) n := ih ▸ ⟨u, hu, rfl⟩
        have rv : r v ∈ Y o (r '' S) n := ih ▸ ⟨v, hv, rfl⟩
        rcases Int.even_or_odd (w u v) with e | e
        · left; rw [turn, map_add, even_turn _ _ e, add_zero]; exact rv
        · right; exact ⟨r u, ru, r v, rv, (odd u v).mpr e, by rw [turn, map_add, odd_turn _ _ e]⟩
    · rintro (h | ⟨a, ha, b, hb, h, rfl⟩)
      · rw [← ih] at h; obtain ⟨s, hs, rfl⟩ := h; exact ⟨s, Or.inl hs, rfl⟩
      · rw [← ih] at ha hb; obtain ⟨u, hu, rfl⟩ := ha; obtain ⟨v, hv, rfl⟩ := hb
        have e := (odd u v).mp h
        refine ⟨turn w u v, Or.inr ⟨u, hu, v, hv, ?_, rfl⟩, by rw [turn, map_add, odd_turn _ _ e]⟩
        intro z; rw [z] at e; exact absurd e (by decide)
/-- **2. What is not linked is never joined,** also if the law counted. -/
theorem unlinked_stays (w : M →+ M →+ ℤ) (P Q : AddSubgroup M) (h : ∀ p ∈ P, ∀ q ∈ Q, w p q = 0 ∧ w q p = 0) (S : Set M) (hS : S ⊆ (P : Set M) ∪ Q) : ∀ n, C w S n ⊆ (P : Set M) ∪ Q := by
  intro n; induction n with
  | zero => exact hS
  | succ n ih =>
    rintro t (ht | ⟨u, hu, v, hv, ne, rfl⟩)
    · exact ih ht
    · rcases ih hu with pu | qu <;> rcases ih hv with pv | qv
      · exact Or.inl (P.add_mem pv (P.zsmul_mem pu _))
      · exact absurd (h u pu v qv).1 ne
      · exact absurd (h v pv u qu).2 ne
      · exact Or.inr (Q.add_mem qv (Q.zsmul_mem qu _))
/-- **3. The turn keeps every counted comparison** (F18, second law), and the crossing holds (F19). -/
theorem keeps (w : M →+ M →+ ℤ) (skew : ∀ a b, w a b = - w b a) (u a b : M) : w (turn w u a) (turn w u b) = w a b := by
  have s : w u u = 0 := by have := skew u u; omega
  simp only [turn, map_add, AddMonoidHom.add_apply, map_zsmul, AddMonoidHom.coe_smul, Pi.smul_apply, smul_eq_mul, s]
  rw [skew a u]; ring
/-- **4. But the same turn twice does not lead back** (F18, first law). By twos it does. -/
theorem twice (w : M →+ M →+ ℤ) (skew : ∀ a b, w a b = - w b a) (u v : M) : turn w u (turn w u v) = v + (2 * w u v) • u := by
  have s : w u u = 0 := by have := skew u u; omega
  simp only [turn, map_add, map_zsmul, smul_eq_mul, s, mul_zero, add_zero]; rw [two_mul, add_smul, add_assoc]
theorem never_back (w : M →+ M →+ ℤ) (u v : M) (free : ∀ k : ℤ, k • u = 0 → k = 0) (linked : w u v ≠ 0) (n : ℕ) (hn : n ≠ 0) : v + ((n : ℤ) * w u v) • u ≠ v := by
  intro e; have := free _ (add_right_eq_self.mp e)
  rcases mul_eq_zero.mp this with h | h
  · exact hn (by exact_mod_cast h)
  · exact linked h
end Stand
#print axioms Stand.same_meanings_same_depth
#print axioms Stand.unlinked_stays
#print axioms Stand.keeps
#print axioms Stand.twice
#print axioms Stand.never_back
