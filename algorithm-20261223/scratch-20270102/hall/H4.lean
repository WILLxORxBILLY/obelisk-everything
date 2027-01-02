namespace HallDef
/-- A maximizing independent set exists (δ is attained). -/
theorem deficit_exists (G : Nat → Nat → Bool) (n : Nat) : ∃ S0, Indep G n S0 ∧ cnt (nb G n S0) n ≤ cnt S0 n ∧
    ∀ S, Indep G n S → cnt S n + cnt (nb G n S0) n ≤ cnt S0 n + cnt (nb G n S) n := by
  let P : Nat → Prop := fun d => ∃ S, Indep G n S ∧ cnt (nb G n S) n + d ≤ cnt S n
  have p0 : P 0 := ⟨fun _ => false, fun _ _ _ _ h => absurd h (by simp), by
    rw [cnt_congr (nb G n fun _ => false) (fun _ => false) n (fun j _ => by
      cases h : nb G n (fun _ => false) j
      · rfl
      · obtain ⟨_, _, hf, _⟩ := (nb_iff _ _ _ _).mp h; exact absurd hf (by simp)), cnt_false]; simp⟩
  have bnd : ∀ d, P d → d ≤ n := fun d ⟨S, _, h⟩ => by have := cnt_le S n; omega
  have top : ∃ d, P d ∧ ¬ P (d + 1) := by
    apply Classical.byContradiction; intro hno
    have all : ∀ d, P d := by
      intro d; induction d with
      | zero => exact p0
      | succ d ih => exact Classical.byContradiction fun h => hno ⟨d, ih, h⟩
    have := bnd (n + 1) (all (n + 1)); omega
  obtain ⟨d, ⟨S0, i0, h0⟩, hnot⟩ := top
  refine ⟨S0, i0, by omega, fun S iS => ?_⟩
  have : cnt S n ≤ cnt (nb G n S) n + d := Classical.byContradiction fun h => hnot ⟨S, iS, by omega⟩
  omega
/-- **The Neighborhood Deficit Theorem's matching, for every graph.** With δ = |S0| − |N(S0)| for a maximizing
    independent set S0, the double cover has a matching of size n − δ, and none larger. -/
theorem neighborhood_deficit (G : Nat → Nat → Bool) (n : Nat) (symm : ∀ i j, G i j = G j i) :
    ∃ S0 mt f, Indep G n S0 ∧ (∀ S, Indep G n S → cnt S n + cnt (nb G n S0) n ≤ cnt S0 n + cnt (nb G n S) n) ∧
      PMatch G n n mt f ∧ cnt mt n + cnt S0 n = n + cnt (nb G n S0) n ∧
      ∀ mt' f', PMatch G n n mt' f' → cnt mt' n ≤ cnt mt n := by
  obtain ⟨S0, i0, pos, hmax⟩ := deficit_exists G n
  obtain ⟨mt, f, hM, hsize⟩ := deficit_attained G n (cnt S0 n - cnt (nb G n S0) n) symm (fun S iS => by
    have := hmax S iS; omega)
  have up := deficit_upper G n mt f hM S0
  refine ⟨S0, mt, f, i0, hmax, hM, by omega, fun mt' f' hM' => ?_⟩
  have := deficit_upper G n mt' f' hM' S0
  omega
end HallDef
