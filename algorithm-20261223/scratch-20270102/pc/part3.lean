section PanelCost3
open Classical
variable {I : Type} [DecidableEq I]
theorem isaff_congr (l : List I) (t1 t2 : (I → Bool) → Bool) (h : ∀ u ∈ allAssign l, t1 u = t2 u)
    (h1 : IsAffOn l t1) : IsAffOn l t2 := by
  obtain ⟨c, α, e⟩ := h1; exact ⟨c, α, fun u hu => by rw [← h u hu, e u hu]⟩
theorem jupd_mem (l : List I) (i : I) (hi : i ∈ l) (u : I → Bool) (b : Bool)
    (hu : ∀ z, z ∉ l → z ≠ i → u z = false) : jupd u i b ∈ allAssign l := by
  rw [mem_allAssign_iff]; intro z hz
  have hzi : z ≠ i := fun e => hz (e ▸ hi)
  simp only [jupd, hzi, if_false]; exact hu z hz hzi
/-- The Odd Cube Lemma: on a cube of d coordinates, wires built from affine inputs with k paid products and read by
    w outputs, k + w < d, give an even sum under every decoder. -/
theorem cube_even : ∀ (k : Nat) (l : List I) (V T : List ((I → Bool) → Bool)), l.Nodup → (∀ v ∈ V, IsAffOn l v) →
    Build k V T → T.length + k < l.length → ∀ g : List Bool → Bool,
    xs (allAssign l) (fun u => g (T.map (fun t => t u))) = false
  | 0, l, V, T, hnd, hV, hB, hlen, g =>
    cube_even_zero l hnd T (fun t ht => isaff_of_aff l V hV t (hB t ht)) (by omega) g
  | k + 1, l, V, T, hnd, hV, ⟨a, b, ha, hb, hB⟩, hlen, g => by
    have hbf := isaff_of_aff l V hV b hb
    obtain ⟨c, α, ea⟩ := isaff_of_aff l V hV a ha
    by_cases hα : ∃ i ∈ l, α i = true
    · obtain ⟨i, hi, hαi⟩ := hα
      have hl' := filter_ne_length l hnd i hi
      have hnd' : (l.filter (fun j => decide (j ≠ i))).Nodup := (List.filter_sublist _).nodup hnd
      let τ := fun (u : I → Bool) => jupd u i (a u)
      have offl : ∀ u ∈ allAssign l, ∀ z, z ∉ l → z ≠ i → u z = false := fun u hu z hz _ =>
        (mem_allAssign_iff l u).mp hu z hz
      have hτ : ∀ u ∈ allAssign l, τ u ∈ allAssign l := fun u hu => jupd_mem l i hi u _ (offl u hu)
      have ha_tau : ∀ u ∈ allAssign l, a (τ u) = u i := by
        intro u hu
        have s1 := ea u hu
        rw [ea _ (hτ u hu), xs_split_at l hnd i hi]
        rw [xs_split_at l hnd i hi] at s1
        have e2 : xs (l.filter (fun j => decide (j ≠ i))) (fun j => α j && τ u j) =
            xs (l.filter (fun j => decide (j ≠ i))) (fun j => α j && u j) := by
          apply xs_congr_mem; intro j hj
          have : j ≠ i := by have := (List.mem_filter.mp hj).2; simpa using this
          simp only [τ, jupd, this, if_false]
        have e1 : τ u i = a u := by simp [τ, jupd]
        rw [e2, e1, hαi, s1, hαi]
        generalize xs (l.filter (fun j => decide (j ≠ i))) (fun j => α j && u j) = S
        cases c <;> cases u i <;> cases S <;> rfl
      have hinv : ∀ u ∈ allAssign l, τ (τ u) = u := by
        intro u hu
        have := ha_tau u hu
        funext z
        show jupd (τ u) i (a (τ u)) z = u z
        rw [this]
        by_cases hz : z = i
        · subst hz; simp [jupd]
        · simp only [jupd, hz, if_false, τ]
      rw [← xs_invol (allAssign l) (allAssign_nodup l hnd) τ hτ hinv]
      have hmem : ∀ u, u ∈ allAssign l ↔ u ∈ allAssign (i :: l.filter (fun j => decide (j ≠ i))) := by
        intro u; rw [mem_allAssign_iff, mem_allAssign_iff]
        constructor
        · intro h z hz; apply h z; intro hzl
          by_cases e : z = i
          · exact hz (e ▸ List.mem_cons_self i _)
          · exact hz (List.mem_cons_of_mem i (List.mem_filter.mpr ⟨hzl, by simpa using e⟩))
        · intro h z hz; apply h z; intro hzl
          rcases List.mem_cons.mp hzl with e | e
          · exact hz (e ▸ hi)
          · exact hz (List.mem_filter.mp e).1
      have hnd2 : (i :: l.filter (fun j => decide (j ≠ i))).Nodup :=
        List.nodup_cons.mpr ⟨fun h => by have := (List.mem_filter.mp h).2; simp at this, hnd'⟩
      rw [xs_same_members (allAssign l) _ (allAssign_nodup l hnd) (allAssign_nodup _ hnd2) hmem]
      show xs ((allAssign (l.filter (fun j => decide (j ≠ i)))).map (fun a' => jupd a' i false) ++
        (allAssign (l.filter (fun j => decide (j ≠ i)))).map (fun a' => jupd a' i true)) _ = false
      rw [xs_append, xs_map, xs_map]
      have half : ∀ bb : Bool, xs (allAssign (l.filter (fun j => decide (j ≠ i))))
          (fun u' => g (T.map (fun t => t (τ (jupd u' i bb))))) = false := by
        intro bb
        let l' := l.filter (fun j => decide (j ≠ i))
        have hl2 : l'.length + 1 = l.length := hl'
        let ψ := fun (u' : I → Bool) => τ (jupd u' i bb)
        have cube' : ∀ u' ∈ allAssign l', jupd u' i bb ∈ allAssign l := fun u' hu' => jupd_mem l i hi u' bb
          (fun z hz hzi => (mem_allAssign_iff l' u').mp hu' z (fun hm => hz (List.mem_filter.mp hm).1))
        have hψ : ∀ u', ψ u' = jupd u' i (a (jupd u' i bb)) := fun u' => by
          funext z; simp only [ψ, τ, jupd]; split <;> rfl
        have hh : IsAffOn l' (fun u' => a (jupd u' i bb)) :=
          subst_aff l hnd i hi a (fun _ => bb) ⟨c, α, ea⟩ (isaff_const l' bb)
        have wire : ∀ v, IsAffOn l v → IsAffOn l' (fun u' => v (ψ u')) := fun v hv =>
          isaff_congr l' _ _ (fun u' _ => by rw [hψ u']) (subst_aff l hnd i hi v _ hv hh)
        have hV' : ∀ v ∈ (V ++ [fun x => a x && b x]).map (fun v => fun y => v (ψ y)), IsAffOn l' v := by
          intro v hv
          obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hv
          rcases List.mem_append.mp hw with hw | hw
          · exact wire w (hV w hw)
          · rw [List.mem_singleton] at hw; subst hw
            have e : ∀ u' ∈ allAssign l', (bb && b (ψ u')) = (a (ψ u') && b (ψ u')) := fun u' hu' => by
              rw [show a (ψ u') = bb from by
                show a (τ (jupd u' i bb)) = bb
                rw [ha_tau _ (cube' u' hu')]; simp [jupd]]
            apply isaff_congr l' _ _ e
            cases bb
            · exact isaff_congr l' (fun _ => false) _ (fun _ _ => rfl) (isaff_const l' false)
            · exact isaff_congr l' (fun u' => b (ψ u')) _ (fun _ _ => rfl) (wire b hbf)
        have := cube_even k l' _ _ hnd' hV' (build_comp ψ k _ T hB) (by rw [List.length_map]; omega) g
        rw [← this]; apply xs_congr; intro u'; simp only [List.map_map]; rfl
      rw [half false, half true]; rfl
    · have hconst : ∀ u ∈ allAssign l, a u = c := fun u hu => by
        rw [ea u hu, xs_zero (fun j => α j && u j) l (fun j hj => by
          have : α j ≠ true := fun h => hα ⟨j, hj, h⟩
          simp at this; simp [this])]; simp
      apply cube_even k l (V ++ [fun x => a x && b x]) T hnd _ hB (by omega) g
      intro v hv
      rcases List.mem_append.mp hv with hv | hv
      · exact hV v hv
      · rw [List.mem_singleton] at hv; subst hv
        cases c
        · exact isaff_congr l (fun _ => false) _ (fun u hu => by simp [hconst u hu]) (isaff_const l false)
        · exact isaff_congr l b _ (fun u hu => by simp [hconst u hu]) hbf
end PanelCost3
