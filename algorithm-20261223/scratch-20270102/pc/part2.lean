section PanelCost2
open Classical
variable {I : Type} [DecidableEq I]
/-- Splitting off one coordinate of a parity sum. -/
theorem xs_split_at (l : List I) (hnd : l.Nodup) (i : I) (hi : i ∈ l) (F : I → Bool) :
    xs l F = xor (F i) (xs (l.filter (fun j => decide (j ≠ i))) F) := by
  have e : xs l F = xor (xs l (fun j => decide (j = i) && F j)) (xs l (fun j => decide (j ≠ i) && F j)) := by
    rw [← xs_xor]; apply xs_congr; intro j; by_cases h : j = i <;> simp [h]
  rw [e, show xs l (fun j => decide (j = i) && F j) = F i from dot_indicator l hnd i hi F, xs_filter]
theorem mem_allAssign_iff (l : List I) (u : I → Bool) : u ∈ allAssign l ↔ ∀ z, z ∉ l → u z = false :=
  ⟨fun h z hz => allAssign_off l u h z hz, fun h => allAssign_mem_of l u h⟩
theorem filter_ne_length (l : List I) (hnd : l.Nodup) (i : I) (hi : i ∈ l) :
    (l.filter (fun j => decide (j ≠ i))).length + 1 = l.length := by
  have h := filter_compl_len (fun j => decide (j ≠ i)) l
  have h1 : (l.filter (fun j => !decide (j ≠ i))).length = 1 := by
    apply Nat.le_antisymm
    · exact nodup_length_le _ [i] ((List.filter_sublist _).nodup hnd) (fun z hz => by
        have := (List.mem_filter.mp hz).2; simp at this; simp [this])
    · exact nodup_length_le [i] _ (nodup_single i) (fun z hz => by
        rw [List.mem_singleton] at hz; subst hz; exact List.mem_filter.mpr ⟨hi, by simp⟩)
  omega
/-- Substituting an affine function of the other coordinates for coordinate i keeps a wire affine. -/
theorem subst_aff (l : List I) (hnd : l.Nodup) (i : I) (hi : i ∈ l) (v h : (I → Bool) → Bool)
    (hv : IsAffOn l v) (hh : IsAffOn (l.filter (fun j => decide (j ≠ i))) h) :
    IsAffOn (l.filter (fun j => decide (j ≠ i))) (fun u => v (jupd u i (h u))) := by
  obtain ⟨cv, αv, ev⟩ := hv
  obtain ⟨ch, αh, eh⟩ := hh
  let l' := l.filter (fun j => decide (j ≠ i))
  refine ⟨xor cv (αv i && ch), fun j => xor (αv j) (αv i && αh j), fun u hu => ?_⟩
  have hz : jupd u i (h u) ∈ allAssign l := by
    rw [mem_allAssign_iff] at hu ⊢
    intro z hz
    have hzi : z ≠ i := fun e => hz (e ▸ hi)
    simp only [jupd, hzi, if_false]
    exact hu z (fun hm => hz (List.mem_filter.mp hm).1)
  show v (jupd u i (h u)) = _
  rw [ev _ hz, xs_split_at l hnd i hi]
  have e1 : jupd u i (h u) i = h u := by simp [jupd]
  have e2 : xs (l.filter (fun j => decide (j ≠ i))) (fun j => αv j && jupd u i (h u) j) =
      xs (l.filter (fun j => decide (j ≠ i))) (fun j => αv j && u j) := by
    apply xs_congr_mem; intro j hj
    have : j ≠ i := by have := (List.mem_filter.mp hj).2; simpa using this
    simp only [jupd, this, if_false]
  rw [e1, e2, eh u hu]
  have e3 : xs (l.filter (fun j => decide (j ≠ i))) (fun j => xor (αv j) (αv i && αh j) && u j) =
      xor (xs (l.filter (fun j => decide (j ≠ i))) (fun j => αv j && u j))
        (αv i && xs (l.filter (fun j => decide (j ≠ i))) (fun j => αh j && u j)) := by
    rw [← xs_and_const, ← xs_xor]; apply xs_congr; intro j
    cases αv j <;> cases αv i <;> cases αh j <;> cases u j <;> rfl
  show _ = xor (xor cv (αv i && ch)) (xs (l.filter (fun j => decide (j ≠ i))) (fun j => xor (αv j) (αv i && αh j) && u j))
  rw [e3]
  generalize xs (l.filter (fun j => decide (j ≠ i))) (fun j => αh j && u j) = A
  generalize xs (l.filter (fun j => decide (j ≠ i))) (fun j => αv j && u j) = B
  cases cv <;> cases αv i <;> cases ch <;> cases A <;> cases B <;> rfl
/-- All Bool lists of length w. -/
def allBL : Nat → List (List Bool)
  | 0 => [[]]
  | w + 1 => (allBL w).map (fun z => false :: z) ++ (allBL w).map (fun z => true :: z)
theorem allBL_len : ∀ w, (allBL w).length = 2 ^ w
  | 0 => rfl
  | w + 1 => by simp only [allBL, List.length_append, List.length_map, allBL_len w, Nat.pow_succ]; omega
theorem mem_allBL : ∀ (z : List Bool), z ∈ allBL z.length
  | [] => List.mem_singleton_self _
  | b :: z => by
    cases b
    · exact List.mem_append_left _ (List.mem_map.mpr ⟨z, mem_allBL z, rfl⟩)
    · exact List.mem_append_right _ (List.mem_map.mpr ⟨z, mem_allBL z, rfl⟩)
/-- Pigeonhole: fewer readings than coordinates repeat on two different cube points. -/
theorem cube_collision (l : List I) (hnd : l.Nodup) (T : List ((I → Bool) → Bool)) (hT : T.length < l.length) :
    ∃ u ∈ allAssign l, ∃ u' ∈ allAssign l, u ≠ u' ∧ T.map (fun t => t u) = T.map (fun t => t u') := by
  apply Classical.byContradiction; intro hno
  have inj : ∀ u ∈ allAssign l, ∀ u' ∈ allAssign l, T.map (fun t => t u) = T.map (fun t => t u') → u = u' :=
    fun u hu u' hu' e => Classical.byContradiction fun hne => hno ⟨u, hu, u', hu', hne, e⟩
  have hle := nodup_length_le _ (allBL T.length) (nodup_map_on (fun u => T.map (fun t => t u)) _ inj (allAssign_nodup l hnd))
    (fun z hz => by obtain ⟨u, _, rfl⟩ := List.mem_map.mp hz; have := mem_allBL (T.map (fun t => t u)); rwa [List.length_map] at this)
  rw [List.length_map, allAssign_len, allBL_len] at hle
  have := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hle
  omega
/-- With no products, w affine readings on a cube of more than w dimensions sum to zero under any decoder. -/
theorem cube_even_zero (l : List I) (hnd : l.Nodup) (T : List ((I → Bool) → Bool)) (hT : ∀ t ∈ T, IsAffOn l t)
    (hlen : T.length < l.length) (g : List Bool → Bool) :
    xs (allAssign l) (fun u => g (T.map (fun t => t u))) = false := by
  obtain ⟨u, hu, u', hu', hne, he⟩ := cube_collision l hnd T hlen
  obtain ⟨i, hi⟩ : ∃ i, u i ≠ u' i := Classical.byContradiction fun h => hne (funext fun i =>
    Classical.byContradiction fun h' => h ⟨i, h'⟩)
  let δ := fun z => xor (u z) (u' z)
  let σ := fun (v : I → Bool) => fun z => xor (v z) (δ z)
  have hσ : ∀ v ∈ allAssign l, σ v ∈ allAssign l := fun v hv => by
    rw [mem_allAssign_iff] at hv hu hu' ⊢
    intro z hz; simp only [σ, δ, hv z hz, hu z hz, hu' z hz]; rfl
  have hinv : ∀ v ∈ allAssign l, σ (σ v) = v := fun v _ => funext fun z => by
    simp only [σ]; cases v z <;> cases δ z <;> rfl
  have keep : ∀ v ∈ allAssign l, T.map (fun t => t (σ v)) = T.map (fun t => t v) := by
    intro v hv
    apply List.map_congr_left; intro t ht
    obtain ⟨c, α, e⟩ := hT t ht
    have tu := e u hu; have tu' := e u' hu'
    have same : t u = t u' := (List.map_inj_left.mp he) t ht
    rw [e _ (hσ v hv), e v hv]
    have : xs l (fun j => α j && σ v j) = xor (xs l (fun j => α j && v j)) (xor (xs l (fun j => α j && u j)) (xs l (fun j => α j && u' j))) := by
      rw [← xs_xor, ← xs_xor]; apply xs_congr; intro j; simp only [σ, δ]
      cases α j <;> cases v j <;> cases u j <;> cases u' j <;> rfl
    rw [this]
    rw [tu, tu'] at same
    revert same
    generalize xs l (fun j => α j && u j) = A
    generalize xs l (fun j => α j && u' j) = B
    generalize xs l (fun j => α j && v j) = C
    cases c <;> cases A <;> cases B <;> cases C <;> decide
  apply xs_pair_zero (allAssign l) (allAssign_nodup l hnd) σ hσ hinv _ (fun v => v i)
  · intro v hv; show g (T.map (fun t => t (σ v))) = g (T.map (fun t => t v)); rw [keep v hv]
  · intro v _; show xor (v i) (xor (u i) (u' i)) = !v i
    cases hui : u i <;> cases hu'i : u' i <;> simp_all
end PanelCost2
