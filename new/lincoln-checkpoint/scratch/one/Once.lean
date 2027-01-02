import One
namespace One
open Finite (Item Allowed lf)
open Past (mean2 B2 add2 XY)
/-! ## 10. The price: things are made again -/
/-- made of a start thing, of a thing in one of m hands, or of the thing at the mark -/
def Has (m : Nat) (r : Nat → Item) (g : Item) (u : Item) : Prop := (∃ i, u = .start i) ∨ (∃ j, j < m ∧ u = r j) ∨ u = g
theorem lf_fact (i : Nat) : (XY (lf 0 i) ∧ Allowed mean2 B2 (lf 0 i) ∧ mean2 (lf 0 i) = xx) ∧ (XY (lf 1 i) ∧ Allowed mean2 B2 (lf 1 i) ∧ mean2 (lf 1 i) = yy) := by
  have a := fun m (h : m < 3) => Finite.allowed add2 B2 mean2 (fun _ _ => rfl) (true, false) (false, true) rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl 0 m i h
  exact ⟨⟨(Past.T_facts 0 0 i).2.1, (a 0 (by decide)).1, (a 0 (by decide)).2⟩, ⟨(Past.T_facts 0 1 i).2.1, (a 1 (by decide)).1, (a 1 (by decide)).2⟩⟩
theorem lf_made' (m i : Nat) : ∀ k, lf m i ≠ .start k := fun k e => by have := Finite.combed_made _ (Finite.lf_combed m i); rw [e] at this; cases this
theorem nodup_map {A B : Type} {f : A → B} (inj : ∀ a b, a ≠ b → f a ≠ f b) : ∀ {l : List A}, l.Nodup → (l.map f).Nodup
  | [], _ => List.nodup_nil
  | a :: l, h => by
      have h := List.nodup_cons.mp h
      exact List.nodup_cons.mpr ⟨fun k => by obtain ⟨b, hb, e⟩ := List.mem_map.mp k; exact inj b a (fun q => h.1 (q ▸ hb)) e, nodup_map inj h.2⟩
/-- **If nothing is made twice, one mark that only goes forward is not enough, with any number of hands and whatever steers it.** At moment n the thing `s n` is made; the mark stands at place `g n` and never goes back; `r n` is what the m hands hold. -/
theorem once_each_misses (m : Nat) (s : Nat → Item) (g : Nat → Nat) (r : Nat → Nat → Item) (fwd : ∀ n, g n ≤ g (n+1))
    (act : ∀ n, (∃ i, s n = .start i) ∨ ∃ u v, Has m (r n) (s (g n)) u ∧ Has m (r n) (s (g n)) v ∧ s n = .made u v)
    (fill : ∀ n j, j < m → r (n+1) j = s n ∨ Has m (r n) (s (g n)) (r (n+1) j))
    (once : ∀ a b, s a = s b → (∀ i, s a ≠ .start i) → a = b) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, s n ≠ x := by
  apply Classical.byContradiction; intro no
  have all : ∀ x, XY x → Allowed mean2 B2 x → ∃ n, s n = x := fun x a b => Classical.byContradiction (fun c => no ⟨x, a, b, fun n e => c ⟨n, e⟩⟩)
  have mono : ∀ a k, g a ≤ g (a + k) := by intro a k; induction k with | zero => exact Nat.le_refl _ | succ k ih => exact Nat.le_trans ih (fwd _)
  -- all places but one are left behind, or never reached
  have away : ∃ c, ∀ p, p ≠ c → ∃ T, ∀ n, T ≤ n → g n ≠ p := by
    have alt : ∀ p, (∃ T, ∀ n, T ≤ n → g n ≠ p) ∨ ∃ T, ∀ n, T ≤ n → g n = p := by
      intro p; by_cases h : ∃ n, p < g n
      · obtain ⟨a, h⟩ := h; refine .inl ⟨a, fun n hn => ?_⟩; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn; have := mono a k; omega
      · have h : ∀ n, g n ≤ p := fun n => Nat.le_of_not_lt (fun c => h ⟨n, c⟩)
        by_cases q : ∃ n, g n = p
        · obtain ⟨a, q⟩ := q; refine .inr ⟨a, fun n hn => ?_⟩; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn; have := mono a k; have := h (a + k); omega
        · exact .inl ⟨0, fun n _ e => q ⟨n, e⟩⟩
    by_cases h : ∃ c T, ∀ n, T ≤ n → g n = c
    · obtain ⟨c, T, h⟩ := h
      refine ⟨c, fun p hp => (alt p).elim id (fun ⟨T', h'⟩ => absurd ((h' (max T T') (Nat.le_max_right _ _)).symm.trans (h _ (Nat.le_max_left _ _))) hp)⟩
    · exact ⟨0, fun p _ => (alt p).elim id (fun ⟨T, h'⟩ => absurd ⟨p, T, h'⟩ h)⟩
  obtain ⟨c, away⟩ := away
  let u : Nat → Item := lf 0
  have ex : ∀ j, ∃ p, s p = u j := fun j => all _ (lf_fact j).1.1 (lf_fact j).1.2.1
  -- a moment T after which none of m + 2 chosen things comes back to the mark (but for the one at place c) or is made again
  have late : ∀ k, ∃ T, ∀ j, j < k → ∀ p, s p = u j → p ≠ c → ∀ n, T ≤ n → g n ≠ p ∧ p < n := by
    intro k; induction k with
    | zero => exact ⟨0, fun j h => absurd h (Nat.not_lt_zero _)⟩
    | succ k ih =>
      obtain ⟨T, h⟩ := ih; obtain ⟨p, hp⟩ := ex k
      by_cases q : p = c
      · refine ⟨T, fun j hj p' hp' hc => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with l | l
        · exact h j l p' hp' hc
        · subst l; exact absurd ((once p' p (hp'.trans hp.symm) (fun i e => lf_made' 0 j i (hp'.symm.trans e))).trans q) hc
      · obtain ⟨T', h'⟩ := away p q
        refine ⟨max T (max T' (p+1)), fun j hj p' hp' hc n hn => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with l | l
        · exact h j l p' hp' hc n (by omega)
        · subst l; have e := once p' p (hp'.trans hp.symm) (fun i e => lf_made' 0 j i (hp'.symm.trans e)); subst e; exact ⟨h' n (by omega), by omega⟩
  obtain ⟨T, late⟩ := late (m+2)
  have inj : ∀ a i j, lf a i = lf a j → i = j := fun a i j e => by rw [← Finite.num_lf a i, e, Finite.num_lf]
  -- one of them is in no hand at T
  have lost : ∃ j, j < m+2 ∧ u j ≠ s c ∧ ∀ i, i < m → r T i ≠ u j := by
    apply Classical.byContradiction; intro no
    have := Finite.fits ((List.range (m+2)).map u) (s c :: (List.range m).map (r T)) (nodup_map (fun a b h e => h (inj 0 a b e)) (List.nodup_range _)) (fun x hx => by
      obtain ⟨j, hj, e⟩ := List.mem_map.mp hx; subst e
      apply Classical.byContradiction; intro q
      exact no ⟨j, List.mem_range.mp hj, fun e => q (e ▸ List.mem_cons_self _ _), fun i hi e => q (List.mem_cons_of_mem _ (List.mem_map.mpr ⟨i, List.mem_range.mpr hi, e⟩))⟩)
    simp at this
  obtain ⟨j, hj, hc, hr⟩ := lost
  obtain ⟨p, hp⟩ := ex j
  have pc : p ≠ c := fun e => hc (by rw [← hp, e])
  have ns : ∀ i, u j ≠ .start i := lf_made' 0 j
  have uniq : ∀ q, s q = u j → q = p := fun q e => once q p (e.trans hp.symm) (fun i h => ns i (e.symm.trans h))
  -- so it is never at hand again
  have gone : ∀ k, ∀ i, i < m → r (T+k) i ≠ u j := by
    intro k; induction k with
    | zero => exact hr
    | succ k ih =>
      intro i hi e
      have lt := late j hj p hp pc (T+k) (by omega)
      rcases fill (T+k) i hi with h | ⟨a, h⟩ | ⟨a, ha, h⟩ | h
      · have := uniq _ (h.symm.trans e); omega
      · exact ns a (e.symm.trans h)
      · exact ih a ha (h.symm.trans e)
      · exact lt.1 (uniq _ (h.symm.trans e))
  have never : ∀ n, T ≤ n → ∀ v, s n ≠ .made (u j) v := by
    intro n hn v e; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
    have lt := late j hj p hp pc (T+k) (by omega)
    rcases act (T+k) with ⟨i, h⟩ | ⟨a, b, ha, _, h⟩
    · rw [e] at h; cases h
    · rw [e] at h; injection h with h1 _
      rcases ha with ⟨i, q⟩ | ⟨i, hi, q⟩ | q
      · exact ns i (h1.trans q)
      · exact gone k i hi (q.symm.trans h1.symm)
      · exact lt.1 (uniq _ (q.symm.trans h1.symm))
  -- but it has more partners than moments before T
  have tm : ∀ i, ∃ n, s n = .made (u j) (lf 1 i) := fun i => all _ ⟨(lf_fact j).1.1, (lf_fact i).2.1⟩ ⟨(lf_fact j).1.2.1, (lf_fact i).2.2.1, by show B2 (mean2 (lf 0 j)) (mean2 (lf 1 i)) = true; rw [(lf_fact j).1.2.2, (lf_fact i).2.2.2]; rfl⟩
  let τ : Nat → Nat := fun i => Classical.choose (tm i)
  have hτ : ∀ i, s (τ i) = .made (u j) (lf 1 i) := fun i => Classical.choose_spec (tm i)
  have := Finite.fits ((List.range (T+1)).map τ) (List.range T) (nodup_map (fun a b h e => h (by have q := hτ a; rw [e, hτ b] at q; injection q with _ q; exact (inj 1 b a q).symm)) (List.nodup_range _)) (fun x hx => by
    obtain ⟨i, _, e⟩ := List.mem_map.mp hx; subst e
    exact List.mem_range.mpr (Nat.lt_of_not_le (fun h => never _ h _ (hτ i))))
  simp at this; omega
#print axioms once_each_misses
end One
