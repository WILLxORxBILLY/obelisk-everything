
/-! ## 39. Only two comparison laws on wires (replay 19). An alternating binary bilinear form on the span of the wires
    e_i + e_j (the even vectors) that is unchanged by renaming endpoints is silence or the parity of shared incidence,
    for every n ≥ 3. Renamings that fix endpoint 0 already force this. -/
section WireForms
def wire (i j : Nat) : Nat → Bool := fun k => xor (decide (k = i)) (decide (k = j))
def vplus (u v : Nat → Bool) : Nat → Bool := fun k => xor (u k) (v k)
def EvenIn (n : Nat) (u : Nat → Bool) : Prop := (∀ k, n ≤ k → u k = false) ∧ xs (List.range n) u = false
def swapv (a b : Nat) (u : Nat → Bool) : Nat → Bool := fun k => u (if k = a then b else if k = b then a else k)
def vsumL (L : List Nat) : Nat → Bool := L.foldr (fun i acc => vplus (wire 0 i) acc) (fun _ => false)
def nz (n : Nat) : List Nat := (List.range n).filter (fun j => decide (j ≠ 0))
theorem xs_ind : ∀ (L : List Nat) (k : Nat), L.Nodup → xs L (fun i => decide (i = k)) = decide (k ∈ L)
  | [], _, _ => rfl
  | a :: L, k, hnd => by
    rw [List.nodup_cons] at hnd
    show xor (decide (a = k)) (xs L _) = _
    rw [xs_ind L k hnd.2]
    by_cases h : a = k
    · subst h; simp [hnd.1]
    · simp [h, List.mem_cons, Ne.symm h]
theorem xs_ind' (L : List Nat) (k : Nat) (hnd : L.Nodup) : xs L (fun i => decide (k = i)) = decide (k ∈ L) := by
  rw [← xs_ind L k hnd]; apply xs_congr; intro i; by_cases h : i = k
  · simp [h]
  · simp [h, Ne.symm h]
theorem vsumL_at (L : List Nat) (k : Nat) : vsumL L k = xs L (fun i => wire 0 i k) := by
  induction L with
  | nil => rfl
  | cons i L ih => show xor (wire 0 i k) (vsumL L k) = xor (wire 0 i k) (xs L _); rw [ih]
theorem even_wire (n i j : Nat) (hi : i < n) (hj : j < n) : EvenIn n (wire i j) := by
  refine ⟨fun k hk => by simp [wire]; omega, ?_⟩
  show xs (List.range n) (fun k => xor (decide (k = i)) (decide (k = j))) = false
  rw [xs_xor, xs_ind _ _ (List.nodup_range n), xs_ind _ _ (List.nodup_range n)]
  simp [List.mem_range, hi, hj]
theorem even_plus (n : Nat) (u v : Nat → Bool) (hu : EvenIn n u) (hv : EvenIn n v) : EvenIn n (vplus u v) :=
  ⟨fun k hk => by simp [vplus, hu.1 k hk, hv.1 k hk], by
    show xs (List.range n) (fun k => xor (u k) (v k)) = false; rw [xs_xor, hu.2, hv.2]; rfl⟩
theorem even_zero (n : Nat) : EvenIn n (fun _ => false) :=
  ⟨fun _ _ => rfl, xs_zero _ _ (fun _ _ => rfl)⟩
theorem even_vsumL (n : Nat) (hn : 1 ≤ n) : ∀ L : List Nat, (∀ i ∈ L, i < n) → EvenIn n (vsumL L)
  | [], _ => even_zero n
  | i :: L, h => even_plus n _ _ (even_wire n 0 i hn (h i (List.mem_cons_self i L)))
      (even_vsumL n hn L (fun j hj => h j (List.mem_cons_of_mem i hj)))
theorem nz_mem (n j : Nat) : j ∈ nz n ↔ j < n ∧ j ≠ 0 := by simp [nz, List.mem_filter, List.mem_range]
theorem nz_nodup (n : Nat) : (nz n).Nodup := (List.filter_sublist _).nodup (List.nodup_range n)
/-- Every even vector is the sum of the wires e_0 + e_i over the nonzero positions i where it is 1. -/
theorem decomp (n : Nat) (hn : 1 ≤ n) (u : Nat → Bool) (hu : EvenIn n u) : u = vsumL ((nz n).filter u) := by
  have hnd : ((nz n).filter u).Nodup := (List.filter_sublist _).nodup (nz_nodup n)
  funext k
  rw [vsumL_at]
  by_cases hk : k = 0
  · subst hk
    have h0 : xs ((nz n).filter u) (fun i => wire 0 i 0) = xs ((nz n).filter u) (fun _ => true) := by
      apply xs_congr_mem; intro i hi
      have := (nz_mem n i).mp (List.mem_filter.mp hi).1
      simp [wire, Ne.symm this.2]
    rw [h0, ← xs_filter u (fun _ => true) (nz n)]
    have hs := xs_split_at (List.range n) (List.nodup_range n) 0 (List.mem_range.mpr (by omega)) u
    rw [hu.2] at hs
    have : xs (nz n) (fun a => u a && true) = xs (nz n) u := by apply xs_congr; intro a; simp
    rw [this]; unfold nz
    cases h : u 0 <;> cases h' : xs ((List.range n).filter (fun j => decide (j ≠ 0))) u <;> simp_all
  · have e : xs ((nz n).filter u) (fun i => wire 0 i k) = xs ((nz n).filter u) (fun i => decide (k = i)) := by
      apply xs_congr; intro i; simp [wire, hk]
    rw [e, xs_ind' _ k hnd]
    by_cases hkn : k < n
    · by_cases hu' : u k = true
      · simp [List.mem_filter, nz_mem, hkn, hk, hu']
      · have : u k = false := by cases h : u k; rfl; exact absurd h hu'
        simp [List.mem_filter, nz_mem, this]
    · rw [hu.1 k (by omega)]; simp [List.mem_filter, nz_mem]; omega
end WireForms
