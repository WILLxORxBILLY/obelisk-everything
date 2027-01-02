section WireForms2
theorem u0_parity (n : Nat) (hn : 1 ≤ n) (u : Nat → Bool) (hu : EvenIn n u) :
    u 0 = xs ((nz n).filter u) (fun _ => true) := by
  have h := congrFun (decomp n hn u hu) 0
  rw [vsumL_at] at h
  rw [h]; apply xs_congr_mem; intro i hi
  have := (nz_mem n i).mp (List.mem_filter.mp hi).1
  simp [wire, Ne.symm this.2]
theorem swap_wire_fix (a b i : Nat) (ha : a ≠ 0) (hb : b ≠ 0) (hia : i ≠ a) (hib : i ≠ b) :
    swapv a b (wire 0 i) = wire 0 i := by
  funext k; simp only [swapv, wire]
  split
  · congr 1 <;> exact decide_eq_decide.mpr (by omega)
  · split
    · congr 1 <;> exact decide_eq_decide.mpr (by omega)
    · rfl
theorem swap_wire_move (a b : Nat) (ha : a ≠ 0) (hb : b ≠ 0) (hab : a ≠ b) : swapv a b (wire 0 a) = wire 0 b := by
  funext k; simp only [swapv, wire]
  split
  · congr 1 <;> exact decide_eq_decide.mpr (by omega)
  · split
    · congr 1 <;> exact decide_eq_decide.mpr (by omega)
    · congr 1 <;> exact decide_eq_decide.mpr (by omega)
/-- Only two comparison laws: silence, or the parity of shared incidence (the dot product on even vectors). -/
theorem wire_forms (n : Nat) (hn : 3 ≤ n) (f : (Nat → Bool) → (Nat → Bool) → Bool)
    (hl : ∀ u v w, EvenIn n u → EvenIn n v → EvenIn n w → f (vplus u v) w = xor (f u w) (f v w))
    (hr : ∀ u v w, EvenIn n u → EvenIn n v → EvenIn n w → f w (vplus u v) = xor (f w u) (f w v))
    (ha : ∀ u, EvenIn n u → f u u = false)
    (hs : ∀ a b u v, a ≠ 0 → a < n → b ≠ 0 → b < n → EvenIn n u → EvenIn n v →
      f (swapv a b u) (swapv a b v) = f u v) :
    (∀ u v, EvenIn n u → EvenIn n v → f u v = false) ∨
    (∀ u v, EvenIn n u → EvenIn n v → f u v = xs (List.range n) (fun k => u k && v k)) := by
  have hn1 : 1 ≤ n := by omega
  have z0 : vplus (fun _ => false) (fun _ => false) = (fun _ : Nat => false) := funext fun _ => rfl
  have fz : ∀ v, EvenIn n v → f (fun _ => false) v = false := fun v hv => by
    have := hl _ _ v (even_zero n) (even_zero n) hv; rw [z0] at this
    revert this; cases f (fun _ => false) v <;> simp
  have fz' : ∀ v, EvenIn n v → f v (fun _ => false) = false := fun v hv => by
    have := hr _ _ v (even_zero n) (even_zero n) hv; rw [z0] at this
    revert this; cases f v (fun _ => false) <;> simp
  have linL : ∀ L : List Nat, (∀ i ∈ L, i < n) → ∀ v, EvenIn n v → f (vsumL L) v = xs L (fun i => f (wire 0 i) v) := by
    intro L; induction L with
    | nil => intro _ v hv; exact fz v hv
    | cons i L ih =>
      intro h v hv
      show f (vplus (wire 0 i) (vsumL L)) v = xor (f (wire 0 i) v) (xs L _)
      rw [hl _ _ v (even_wire n 0 i hn1 (h i (List.mem_cons_self i L)))
        (even_vsumL n hn1 L (fun j hj => h j (List.mem_cons_of_mem i hj))) hv,
        ih (fun j hj => h j (List.mem_cons_of_mem i hj)) v hv]
  have linR : ∀ L : List Nat, (∀ i ∈ L, i < n) → ∀ u, EvenIn n u → f u (vsumL L) = xs L (fun j => f u (wire 0 j)) := by
    intro L; induction L with
    | nil => intro _ u hu; exact fz' u hu
    | cons i L ih =>
      intro h u hu
      show f u (vplus (wire 0 i) (vsumL L)) = xor (f u (wire 0 i)) (xs L _)
      rw [hr _ _ u (even_wire n 0 i hn1 (h i (List.mem_cons_self i L)))
        (even_vsumL n hn1 L (fun j hj => h j (List.mem_cons_of_mem i hj))) hu,
        ih (fun j hj => h j (List.mem_cons_of_mem i hj)) u hu]
  let g := fun i j => f (wire 0 i) (wire 0 j)
  have ew : ∀ i, i < n → EvenIn n (wire 0 i) := fun i hi => even_wire n 0 i hn1 hi
  have gsym : ∀ i j, i < n → j < n → g i j = g j i := by
    intro i j hi hj
    have e := ha _ (even_plus n _ _ (ew i hi) (ew j hj))
    rw [hl _ _ _ (ew i hi) (ew j hj) (even_plus n _ _ (ew i hi) (ew j hj)), hr _ _ _ (ew i hi) (ew j hj) (ew i hi),
      hr _ _ _ (ew i hi) (ew j hj) (ew j hj), ha _ (ew i hi), ha _ (ew j hj)] at e
    show f (wire 0 i) (wire 0 j) = f (wire 0 j) (wire 0 i)
    revert e; cases f (wire 0 i) (wire 0 j) <;> cases f (wire 0 j) (wire 0 i) <;> simp
  have gA : ∀ i j j', i ≠ 0 → i < n → j ≠ 0 → j < n → j' ≠ 0 → j' < n → j ≠ i → j' ≠ i → g i j = g i j' := by
    intro i j j' hi0 hi hj0 hj hj0' hj' hji hji'
    by_cases e : j = j'
    · rw [e]
    · have := hs j j' (wire 0 i) (wire 0 j) hj0 hj hj0' hj' (ew i hi) (ew j hj)
      rw [swap_wire_fix j j' i hj0 hj0' (Ne.symm hji) (Ne.symm hji'), swap_wire_move j j' hj0 hj0' e] at this
      exact this.symm
  have goff : ∀ i j, i ≠ 0 → i < n → j ≠ 0 → j < n → i ≠ j → g i j = g 1 2 := by
    intro i j hi0 hi hj0 hj hij
    by_cases h1 : i = 1
    · subst h1; exact gA 1 j 2 (by omega) hi hj0 hj (by omega) (by omega) (Ne.symm hij) (by omega)
    · rw [gA i j 1 hi0 hi hj0 hj (by omega) (by omega) (Ne.symm hij) (fun h => h1 h.symm), gsym i 1 hi (by omega)]
      exact gA 1 i 2 (by omega) (by omega) hi0 hi (by omega) (by omega) h1 (by omega)
  have expand : ∀ u v, EvenIn n u → EvenIn n v → f u v =
      xs ((nz n).filter u) (fun i => xs ((nz n).filter v) (fun j => g i j)) := by
    intro u v hu hv
    have mu : ∀ i ∈ (nz n).filter u, i < n := fun i hi => ((nz_mem n i).mp (List.mem_filter.mp hi).1).1
    have mv : ∀ i ∈ (nz n).filter v, i < n := fun i hi => ((nz_mem n i).mp (List.mem_filter.mp hi).1).1
    conv => lhs; rw [decomp n hn1 u hu, decomp n hn1 v hv]
    rw [linL _ mu _ (even_vsumL n hn1 _ mv)]
    apply xs_congr_mem; intro i hi
    rw [linR _ mv _ (ew i (mu i hi))]
  -- with a = g 1 2: f u v = a ∧ (dot product)
  have formula : ∀ u v, EvenIn n u → EvenIn n v → f u v = (g 1 2 && xs (List.range n) (fun k => u k && v k)) := by
    intro u v hu hv
    rw [expand u v hu hv]
    let Su := (nz n).filter u; let Sv := (nz n).filter v
    have hSv : Sv.Nodup := (List.filter_sublist _).nodup (nz_nodup n)
    have inner : ∀ i ∈ Su, xs Sv (fun j => g i j) = (g 1 2 && xor (xs Sv (fun _ => true)) (decide (i ∈ Sv))) := by
      intro i hi
      have hi' := (nz_mem n i).mp (List.mem_filter.mp hi).1
      have e1 : xs Sv (fun j => g i j) = xs Sv (fun j => g 1 2 && xor true (decide (i = j))) := by
        apply xs_congr_mem; intro j hj
        have hj' := (nz_mem n j).mp (List.mem_filter.mp hj).1
        by_cases e : i = j
        · subst e; simp [g, ha _ (ew i hi'.1)]
        · rw [goff i j hi'.2 hi'.1 hj'.2 hj'.1 e]; simp [e]
      rw [e1, xs_and_const, xs_xor, xs_ind' _ _ hSv]
    rw [xs_congr_mem _ _ Su inner, xs_and_const, xs_xor, xs_const]
    -- the dot product, split at position 0
    rw [xs_split_at (List.range n) (List.nodup_range n) 0 (List.mem_range.mpr hn1)]
    have d1 : xs ((List.range n).filter (fun j => decide (j ≠ 0))) (fun k => u k && v k) =
        xs Su (fun i => decide (i ∈ Sv)) := by
      show xs (nz n) (fun k => u k && v k) = _
      rw [xs_filter u v (nz n)]
      apply xs_congr_mem; intro i hi
      have hi' := (List.mem_filter.mp hi).1
      cases hv' : v i <;> simp [Sv, List.mem_filter, hi', hv']
    rw [d1, u0_parity n hn1 u hu, u0_parity n hn1 v hv, xs_const, xs_const]
    generalize xs Su (fun i => decide (i ∈ Sv)) = X
    generalize decide (Su.length % 2 = 1) = U
    generalize decide (Sv.length % 2 = 1) = W
    cases g 1 2 <;> cases X <;> cases U <;> cases W <;> rfl
  cases ha12 : g 1 2
  · exact Or.inl fun u v hu hv => by rw [formula u v hu hv, ha12]; rfl
  · exact Or.inr fun u v hu hv => by rw [formula u v hu hv, ha12]; rfl
end WireForms2
