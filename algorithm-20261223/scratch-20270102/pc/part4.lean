section PanelCost4
open Classical
/-- The Odd Cube Bound: if f has an odd sum on a cube on which the inputs read affinely, every panel that covers f
    satisfies d ≤ k + w (k paid products, w readings). -/
theorem odd_cube_bound {X I : Type} [DecidableEq I] (V Q : List (X → Bool)) (f : X → Bool) (φ : (I → Bool) → X)
    (l : List I) (hnd : l.Nodup) (hV : ∀ v ∈ V, IsAffOn l (fun u => v (φ u)))
    (hodd : xs (allAssign l) (fun u => f (φ u)) = true) (k : Nat) (hB : Build k V Q) (hc : PCovers Q f) :
    l.length ≤ k + Q.length := by
  apply Classical.byContradiction; intro hlt
  let g : List Bool → Bool := fun z => if h : ∃ x, Q.map (fun q => q x) = z then f h.choose else false
  have hg : ∀ x, f x = g (Q.map (fun q => q x)) := fun x => by
    have h : ∃ x', Q.map (fun q => q x') = Q.map (fun q => q x) := ⟨x, rfl⟩
    simp only [g, dif_pos h]
    exact hc x _ h.choose_spec.symm
  have hV' : ∀ v ∈ V.map (fun v => fun u => v (φ u)), IsAffOn l v := fun v hv => by
    obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hv; exact hV w hw
  have z := cube_even k l _ _ hnd hV' (build_comp φ k V Q hB) (by rw [List.length_map]; omega) g
  have e : xs (allAssign l) (fun u => f (φ u)) =
      xs (allAssign l) (fun u => g (List.map (fun t => t u) (List.map (fun t y => t (φ y)) Q))) := by
    apply xs_congr; intro u; rw [hg (φ u), List.map_map]; rfl
  rw [e, z] at hodd; cases hodd
theorem aff_mono {X : Type} (V W : List (X → Bool)) (h : ∀ v ∈ V, v ∈ W) (t : X → Bool) (ht : Aff V t) : Aff W t := by
  obtain ⟨c, U, hU, e⟩ := ht; exact ⟨c, U, fun v hv => h v (hU v hv), e⟩
theorem build_mono {X : Type} : ∀ (k : Nat) (V W T : List (X → Bool)), (∀ v ∈ V, v ∈ W) → Build k V T → Build k W T
  | 0, V, W, T, h, hB => fun t ht => aff_mono V W h t (hB t ht)
  | k + 1, V, W, T, h, hB0 => by
    obtain ⟨a, b, ha, hb, hB⟩ := hB0
    exact ⟨a, b, aff_mono V W h a ha, aff_mono V W h b hb, build_mono k _ _ T (fun v hv => by
      rcases List.mem_append.mp hv with hv | hv
      · exact List.mem_append_left _ (h v hv)
      · exact List.mem_append_right _ hv) hB⟩
theorem aff_xor {X : Type} (V : List (X → Bool)) (t1 t2 : X → Bool) (h1 : Aff V t1) (h2 : Aff V t2) :
    Aff V (fun x => xor (t1 x) (t2 x)) := by
  obtain ⟨c1, U1, hU1, e1⟩ := h1; obtain ⟨c2, U2, hU2, e2⟩ := h2
  refine ⟨xor c1 c2, U1 ++ U2, fun v hv => ?_, fun x => ?_⟩
  · rcases List.mem_append.mp hv with hv | hv
    · exact hU1 v hv
    · exact hU2 v hv
  · show xor (t1 x) (t2 x) = xor (xor c1 c2) (xs (U1 ++ U2) (fun v => v x))
    rw [e1, e2, xs_append]; unfold affv
    cases c1 <;> cases c2 <;> cases xs U1 (fun v => v x) <;> cases xs U2 (fun v => v x) <;> rfl
theorem aff_trans {X : Type} (V T1 : List (X → Bool)) (h1 : ∀ t ∈ T1, Aff V t) (t : X → Bool) (ht : Aff (V ++ T1) t) :
    Aff V t := by
  obtain ⟨c, U, hU, e⟩ := ht
  have key : ∀ U : List (X → Bool), (∀ v ∈ U, v ∈ V ++ T1) → ∀ c, Aff V (fun x => affv c U x) := by
    intro U; induction U with
    | nil => intro _ c; exact ⟨c, [], fun _ h => absurd h (List.not_mem_nil _), fun _ => rfl⟩
    | cons v U ih =>
      intro hU c
      have hv : Aff V v := by
        rcases List.mem_append.mp (hU v (List.mem_cons_self v U)) with h | h
        · exact ⟨false, [v], fun w hw => by rw [List.mem_singleton] at hw; rw [hw]; exact h,
            fun x => by show v x = xor false (xor (v x) false); cases v x <;> rfl⟩
        · exact h1 v h
      obtain ⟨c', U', hU', e'⟩ := aff_xor V _ _ (ih (fun w hw => hU w (List.mem_cons_of_mem v hw)) c) hv
      refine ⟨c', U', hU', fun x => ?_⟩
      rw [← e' x]
      show xor c (xor (v x) (xs U (fun w => w x))) = xor (xor c (xs U (fun w => w x))) (v x)
      cases c <;> cases v x <;> cases xs U (fun w => w x) <;> rfl
  obtain ⟨c', U', hU', e'⟩ := key U hU c
  exact ⟨c', U', hU', fun x => by rw [e x]; exact e' x⟩
/-- Retargeting: once T is built, anything affine in V ∪ T is built at the same cost. -/
theorem build_retarget {X : Type} : ∀ (k : Nat) (V T T' : List (X → Bool)), Build k V T →
    (∀ t ∈ T', Aff (V ++ T) t) → Build k V T'
  | 0, V, T, T', hB, h => fun t ht => aff_trans V T hB t (h t ht)
  | k + 1, V, T, T', hB0, h => by
    obtain ⟨a, b, ha, hb, hB⟩ := hB0
    exact ⟨a, b, ha, hb, build_retarget k _ T T' hB (fun t ht =>
      aff_mono _ _ (fun v hv => by
        rcases List.mem_append.mp hv with hv | hv
        · exact List.mem_append_left _ (List.mem_append_left _ hv)
        · exact List.mem_append_right _ hv) t (h t ht))⟩
theorem build_then {X : Type} : ∀ (k1 k2 : Nat) (V T1 T2 : List (X → Bool)), Build k1 V T1 →
    Build k2 (V ++ T1) T2 → Build (k1 + k2) V T2
  | 0, k2, V, T1, T2, h1, h2 => by
    rw [Nat.zero_add]
    -- every wire of T1 is affine in V, so the bank V already serves
    have key : ∀ (k : Nat) (W : List (X → Bool)), (∀ t ∈ T1, Aff W t) → Build k (W ++ T1) T2 → Build k W T2 := by
      intro k; induction k with
      | zero => exact fun W hW hb t ht => aff_trans W T1 hW t (hb t ht)
      | succ k ih =>
        intro W hW ⟨a, b, ha, hb, hB⟩
        refine ⟨a, b, aff_trans W T1 hW a ha, aff_trans W T1 hW b hb, ih _ (fun t ht => aff_mono W _
          (fun v hv => List.mem_append_left _ hv) t (hW t ht)) (build_mono k _ _ T2 (fun v hv => by
            rcases List.mem_append.mp hv with hv | hv
            · rcases List.mem_append.mp hv with hv | hv
              · exact List.mem_append_left _ (List.mem_append_left _ hv)
              · exact List.mem_append_right _ hv
            · exact List.mem_append_left _ (List.mem_append_right _ hv)) hB)⟩
    exact key k2 V h1 h2
  | k1 + 1, k2, V, T1, T2, h10, h2 => by
    obtain ⟨a, b, ha, hb, h1⟩ := h10
    rw [show k1 + 1 + k2 = (k1 + k2) + 1 by omega]
    exact ⟨a, b, ha, hb, build_then k1 k2 _ T1 T2 h1 (build_mono k2 _ _ T2 (fun v hv => by
      rcases List.mem_append.mp hv with hv | hv
      · exact List.mem_append_left _ (List.mem_append_left _ hv)
      · exact List.mem_append_right _ hv) h2)⟩
theorem build_join {X : Type} (k1 k2 : Nat) (V T1 T2 : List (X → Bool)) (h1 : Build k1 V T1) (h2 : Build k2 V T2) :
    Build (k1 + k2) V (T1 ++ T2) := by
  apply build_then k1 k2 V T1 _ h1
  apply build_retarget k2 _ T2 _ (build_mono k2 V _ T2 (fun v hv => List.mem_append_left _ hv) h2)
  intro t ht
  rcases List.mem_append.mp ht with ht | ht
  · exact ⟨false, [t], fun w hw => by rw [List.mem_singleton] at hw; rw [hw]; exact List.mem_append_left _ (List.mem_append_right _ ht),
      fun x => by show t x = xor false (xor (t x) false); cases t x <;> rfl⟩
  · exact ⟨false, [t], fun w hw => by rw [List.mem_singleton] at hw; rw [hw]; exact List.mem_append_right _ ht,
      fun x => by show t x = xor false (xor (t x) false); cases t x <;> rfl⟩
theorem build_succ {X : Type} (k : Nat) (V T : List (X → Bool)) (h : Build k V T) : Build (k + 1) V T :=
  ⟨fun _ => false, fun _ => false, ⟨false, [], fun _ h => absurd h (List.not_mem_nil _), fun _ => rfl⟩,
    ⟨false, [], fun _ h => absurd h (List.not_mem_nil _), fun _ => rfl⟩,
    build_mono k V _ T (fun _ hv => List.mem_append_left _ hv) h⟩
theorem build_le {X : Type} (k k' : Nat) (hk : k ≤ k') (V T : List (X → Bool)) (h : Build k V T) : Build k' V T := by
  induction hk with
  | refl => exact h
  | step _ ih => exact build_succ _ V T ih
/-- J_1 is the multiplicative complexity: one reading covering f costs exactly what computing f costs. -/
theorem panel_one {X : Type} (V : List (X → Bool)) (f : X → Bool) (k : Nat) :
    (∃ Q, Q.length ≤ 1 ∧ Build k V Q ∧ PCovers Q f) ↔ Build k V [f] := by
  constructor
  · rintro ⟨Q, hl, hB, hc⟩
    apply build_retarget k V Q [f] hB
    intro t ht; rw [List.mem_singleton] at ht; subst ht
    match Q, hl, hc with
    | [], _, hc =>
      refine ⟨if ex : ∃ _ : X, True then t ex.choose else false, [], fun _ h => absurd h (List.not_mem_nil _), fun x => ?_⟩
      have ex : ∃ _ : X, True := ⟨x, trivial⟩
      show t x = xor (if ex : ∃ _ : X, True then t ex.choose else false) false
      rw [dif_pos ex, hc x ex.choose rfl]; cases t ex.choose <;> rfl
    | [q], _, hc =>
      -- t is a function of q, and every function of one bit is affine in it
      have hq : ∀ x y, q x = q y → t x = t y := fun x y e => hc x y (by simp [e])
      let h : Bool → Bool := fun b => if ex : ∃ y, q y = b then t ex.choose else false
      have ht : ∀ x, t x = h (q x) := fun x => by
        have ex : ∃ y, q y = q x := ⟨x, rfl⟩
        simp only [h, dif_pos ex]; exact hq x _ ex.choose_spec.symm
      refine ⟨h false, if xor (h false) (h true) then [q] else [], fun w hw => ?_, fun x => ?_⟩
      · split at hw
        · rw [List.mem_singleton] at hw; rw [hw]; exact List.mem_append_right _ (List.mem_singleton_self _)
        · exact absurd hw (List.not_mem_nil _)
      · rw [ht x]
        cases hx : q x <;> cases h0 : h false <;> cases h1 : h true <;> simp [affv, xs, hx, h0, h1]
  · intro h; exact ⟨[f], Nat.le_refl 1, h, fun x y e => by simpa using e⟩
end PanelCost4
