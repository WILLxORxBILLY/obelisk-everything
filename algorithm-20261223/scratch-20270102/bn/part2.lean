section Envelope2
/-- Subsets of a list by size: C(|L|, j) of them have j elements. -/
theorem count_weight : ∀ (L : List Nat), L.Nodup → ∀ j,
    ((allAssign L).filter (fun u => decide ((L.filter u).length = j))).length = bnm L.length j
  | [], _, j => by cases j <;> rfl
  | f :: F, hnd, j => by
    rw [List.nodup_cons] at hnd
    have w : ∀ (b : Bool) (u : Nat → Bool), ((f :: F).filter (jupd u f b)).length = (if b then 1 else 0) + (F.filter u).length := by
      intro b u
      have hF : F.filter (jupd u f b) = F.filter u := List.filter_congr (fun z hz => by
        have : z ≠ f := fun e => hnd.1 (e ▸ hz)
        simp [jupd, this])
      rw [List.filter_cons]
      cases b <;> simp [jupd, hF] <;> omega
    show ((((allAssign F).map (fun a => jupd a f false)) ++ ((allAssign F).map (fun a => jupd a f true))).filter _).length = _
    rw [List.filter_append, List.length_append, List.filter_map, List.filter_map, List.length_map, List.length_map]
    have e0 : (allAssign F).filter ((fun u => decide (((f :: F).filter u).length = j)) ∘ fun a => jupd a f false) =
        (allAssign F).filter (fun u => decide ((F.filter u).length = j)) :=
      List.filter_congr (fun u _ => by simp only [Function.comp, w]; simp)
    have e1 : (allAssign F).filter ((fun u => decide (((f :: F).filter u).length = j)) ∘ fun a => jupd a f true) =
        (allAssign F).filter (fun u => decide ((F.filter u).length + 1 = j)) :=
      List.filter_congr (fun u _ => by simp only [Function.comp, w]; simp [Nat.add_comm])
    rw [e0, e1, count_weight F hnd.2 j, List.length_cons]
    cases j with
    | zero =>
      have : (allAssign F).filter (fun u => decide ((F.filter u).length + 1 = 0)) = [] := by
        rw [List.filter_eq_nil_iff]; intro u _; simp
      rw [this, bnm_zero_right, bnm_zero_right]; rfl
    | succ j =>
      have : (allAssign F).filter (fun u => decide ((F.filter u).length + 1 = j + 1)) =
          (allAssign F).filter (fun u => decide ((F.filter u).length = j)) := List.filter_congr (fun u _ => by simp)
      rw [this, count_weight F hnd.2 j, bnm_succ]; omega
theorem nz_succ (k : Nat) : nz (k + 1) = (List.range k).map Nat.succ := by
  unfold nz
  rw [List.range_succ_eq_map, List.filter_cons_of_neg (by simp)]
  apply List.filter_eq_self.mpr
  intro a ha; obtain ⟨b, _, rfl⟩ := List.mem_map.mp ha; simp
theorem weight_split (k : Nat) (T : Nat → Bool) :
    ((List.range (k + 1)).filter T).length = (if T 0 then 1 else 0) + ((nz (k + 1)).filter T).length := by
  rw [nz_succ, List.range_succ_eq_map, List.filter_cons]
  cases T 0 <;> simp <;> omega
/-- Counting through a renaming with an inverse on the list. -/
theorem count_rename (L : List Nat) (hnd : L.Nodup) (π ρ : Nat → Nat)
    (h : ∀ x ∈ L, π x ∈ L ∧ ρ x ∈ L ∧ ρ (π x) = x ∧ π (ρ x) = x) (T : Nat → Bool) :
    (L.filter (fun x => T (π x))).length = (L.filter T).length := by
  apply Nat.le_antisymm
  · have := nodup_length_le ((L.filter (fun x => T (π x))).map π) (L.filter T)
      (nodup_map_on π _ (fun a ha b hb e => by
        rw [← (h a (List.mem_filter.mp ha).1).2.2.1, ← (h b (List.mem_filter.mp hb).1).2.2.1, e])
        ((List.filter_sublist _).nodup hnd))
      (fun y hy => by
        obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
        obtain ⟨hxL, hxT⟩ := List.mem_filter.mp hx
        exact List.mem_filter.mpr ⟨(h x hxL).1, hxT⟩)
    rwa [List.length_map] at this
  · have := nodup_length_le ((L.filter T).map ρ) (L.filter (fun x => T (π x)))
      (nodup_map_on ρ _ (fun a ha b hb e => by
        rw [← (h a (List.mem_filter.mp ha).1).2.2.2, ← (h b (List.mem_filter.mp hb).1).2.2.2, e])
        ((List.filter_sublist _).nodup hnd))
      (fun y hy => by
        obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
        obtain ⟨hxL, hxT⟩ := List.mem_filter.mp hx
        refine List.mem_filter.mpr ⟨(h x hxL).2.1, ?_⟩
        simp only [(h x hxL).2.2.2]; simpa using hxT)
    rwa [List.length_map] at this
/-- Even subsets of the components 0..k, pairwise related by renamings that fix component 0, number at most
    C(k, ⌊k/2⌋). (In the Sharp Coherent Envelope Theorem, component 0 holds a visible comparison and is fixed by every
    loop; the block orders are N times such orbit sizes.) -/
theorem envelope_bound (k : Nat) (F : List (Nat → Bool)) (hnd : F.Nodup)
    (hsupp : ∀ T ∈ F, ∀ z, k + 1 ≤ z → T z = false)
    (heven : ∀ T ∈ F, ((List.range (k + 1)).filter T).length % 2 = 0)
    (hrel : ∀ T ∈ F, ∀ T' ∈ F, ∃ π ρ : Nat → Nat, π 0 = 0 ∧
      (∀ x ∈ List.range (k + 1), π x ∈ List.range (k + 1) ∧ ρ x ∈ List.range (k + 1) ∧ ρ (π x) = x ∧ π (ρ x) = x) ∧
      ∀ x ∈ List.range (k + 1), T' x = T (π x)) :
    F.length ≤ bnm k (k / 2) := by
  cases F with
  | nil => exact Nat.zero_le _
  | cons T0 rest =>
    let F := T0 :: rest
    let j := ((nz (k + 1)).filter T0).length
    have same : ∀ T ∈ F, ((nz (k + 1)).filter T).length = j := by
      intro T hT
      obtain ⟨π, ρ, h0, hb, ht⟩ := hrel T0 (List.mem_cons_self _ _) T hT
      have hnz : ∀ x ∈ nz (k + 1), π x ∈ nz (k + 1) ∧ ρ x ∈ nz (k + 1) ∧ ρ (π x) = x ∧ π (ρ x) = x := by
        intro x hx
        obtain ⟨hxr, hx0⟩ := (nz_mem (k + 1) x).mp hx
        have hxR : x ∈ List.range (k + 1) := List.mem_range.mpr hxr
        obtain ⟨p1, p2, p3, p4⟩ := hb x hxR
        have h0R : (0 : Nat) ∈ List.range (k + 1) := List.mem_range.mpr (by omega)
        refine ⟨(nz_mem _ _).mpr ⟨List.mem_range.mp p1, fun e => hx0 ?_⟩, (nz_mem _ _).mpr ⟨List.mem_range.mp p2, fun e => hx0 ?_⟩, p3, p4⟩
        · have r0 : ρ 0 = 0 := by have := (hb 0 h0R).2.2.1; rwa [h0] at this
          rw [← p3, e, r0]
        · rw [← p4, e, h0]
      rw [List.filter_congr (fun x hx => ht x (List.mem_range.mpr ((nz_mem _ _).mp hx).1))]
      exact count_rename (nz (k + 1)) (nz_nodup _) π ρ hnz T0
    let r := fun (T : Nat → Bool) (z : Nat) => if z = 0 then false else T z
    have rmem : ∀ T ∈ F, r T ∈ (allAssign (nz (k + 1))).filter (fun u => decide (((nz (k + 1)).filter u).length = j)) := by
      intro T hT
      refine List.mem_filter.mpr ⟨allAssign_mem_of _ _ (fun z hz => ?_), ?_⟩
      · by_cases h0 : z = 0
        · simp [r, h0]
        · have : ¬ z < k + 1 := fun h => hz ((nz_mem _ _).mpr ⟨h, h0⟩)
          simp [r, h0, hsupp T hT z (by omega)]
      · rw [← same T hT]
        have : (nz (k + 1)).filter (r T) = (nz (k + 1)).filter T :=
          List.filter_congr (fun z hz => by simp [r, ((nz_mem _ _).mp hz).2])
        simp [this]
    have rinj : ∀ T ∈ F, ∀ T' ∈ F, r T = r T' → T = T' := by
      intro T hT T' hT' e
      have z0 : T 0 = T' 0 := by
        have a := weight_split k T; have b := weight_split k T'
        have pa := heven T hT; have pb := heven T' hT'
        rw [same T hT] at a; rw [same T' hT'] at b
        cases h1 : T 0 <;> cases h2 : T' 0 <;> simp_all <;> omega
      funext z
      by_cases h : z = 0
      · rw [h, z0]
      · have := congrFun e z; simpa [r, h] using this
    have := nodup_length_le (F.map r) _ (nodup_map_on r F rinj hnd) (fun u hu => by
      obtain ⟨T, hT, rfl⟩ := List.mem_map.mp hu; exact rmem T hT)
    rw [List.length_map, count_weight _ (nz_nodup _), show (nz (k + 1)).length = k by rw [nz_succ]; simp] at this
    exact Nat.le_trans this (bnm_mid k j)
end Envelope2
