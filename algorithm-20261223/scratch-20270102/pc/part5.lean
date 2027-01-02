section PanelCost5
open Classical
/-- J_w(f) = J: some panel of width at most w built with J products covers f, and none with fewer. -/
def JwIs {X : Type} (V : List (X → Bool)) (w : Nat) (f : X → Bool) (J : Nat) : Prop :=
  (∃ Q, Q.length ≤ w ∧ Build J V Q ∧ PCovers Q f) ∧ ∀ k < J, ¬ ∃ Q, Q.length ≤ w ∧ Build k V Q ∧ PCovers Q f
/-- The threshold: every width-w panel with budget s fails exactly when s < J_w(f). -/
theorem panel_threshold {X : Type} (V : List (X → Bool)) (w : Nat) (f : X → Bool) (J : Nat) (hJ : JwIs V w f J)
    (s : Nat) : (¬ ∃ Q, Q.length ≤ w ∧ Build s V Q ∧ PCovers Q f) ↔ s < J := by
  constructor
  · intro h; apply Classical.byContradiction; intro hs
    obtain ⟨Q, hl, hB, hc⟩ := hJ.1
    exact h ⟨Q, hl, build_le J s (by omega) V Q hB, hc⟩
  · intro hs; exact hJ.2 s hs
/-- Subset incidence on 2D inputs: u_(2i) ≤ u_(2i+1) for every i < D. -/
def sinc (D : Nat) (u : Nat → Bool) : Bool := (List.range D).all (fun i => !u (2 * i) || u (2 * i + 1))
def cubeL : Nat → List Nat
  | 0 => []
  | D + 1 => (2 * D + 1) :: (2 * D) :: cubeL D
def rawV (D : Nat) : List ((Nat → Bool) → Bool) := (cubeL D).map (fun j => fun u => u j)
theorem cubeL_mem : ∀ D j, j ∈ cubeL D ↔ j < 2 * D
  | 0, j => by simp [cubeL]
  | D + 1, j => by simp only [cubeL, List.mem_cons, cubeL_mem D j]; omega
theorem cubeL_nodup : ∀ D, (cubeL D).Nodup
  | 0 => List.nodup_nil
  | D + 1 => by
    simp only [cubeL]
    refine List.nodup_cons.mpr ⟨?_, List.nodup_cons.mpr ⟨?_, cubeL_nodup D⟩⟩
    · rw [List.mem_cons, cubeL_mem]; omega
    · rw [cubeL_mem]; omega
theorem cubeL_len : ∀ D, (cubeL D).length = 2 * D
  | 0 => rfl
  | D + 1 => by simp only [cubeL, List.length_cons, cubeL_len D]; omega
theorem sinc_succ (D : Nat) (u : Nat → Bool) : sinc (D + 1) u = (sinc D u && (!u (2 * D) || u (2 * D + 1))) := by
  simp [sinc, List.range_succ, List.all_append]
theorem sinc_local : ∀ D (u u' : Nat → Bool), (∀ j, j < 2 * D → u j = u' j) → sinc D u = sinc D u'
  | 0, _, _, _ => rfl
  | D + 1, u, u', h => by
    rw [sinc_succ, sinc_succ, sinc_local D u u' (fun j hj => h j (by omega)), h (2 * D) (by omega), h (2 * D + 1) (by omega)]
theorem raw_aff (D : Nat) : ∀ v ∈ rawV D, IsAffOn (cubeL D) v := by
  intro v hv
  obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hv
  exact ⟨false, fun z => decide (z = j), fun u _ => by
    show u j = xor false (xs (cubeL D) (fun z => decide (z = j) && u z))
    rw [show xs (cubeL D) (fun z => decide (z = j) && u z) = u j from dot_indicator (cubeL D) (cubeL_nodup D) j hj u]
    cases u j <;> rfl⟩
/-- 3^D pairs (x, y) with x ⊆ y: an odd number, so the full cube sum is odd. -/
theorem sinc_odd : ∀ D, xs (allAssign (cubeL D)) (sinc D) = true
  | 0 => rfl
  | D + 1 => by
    have ih := sinc_odd D
    show xs ((allAssign ((2 * D) :: cubeL D)).map (fun a => jupd a (2 * D + 1) false) ++
      (allAssign ((2 * D) :: cubeL D)).map (fun a => jupd a (2 * D + 1) true)) (sinc (D + 1)) = true
    rw [xs_append, xs_map, xs_map]
    have quarter : ∀ a b : Bool, xs (allAssign (cubeL D)) (fun u => sinc (D + 1) (jupd (jupd u (2 * D) a) (2 * D + 1) b)) =
        ((!a || b) && xs (allAssign (cubeL D)) (sinc D)) := by
      intro a b
      rw [← xs_and_const]; apply xs_congr; intro u
      rw [sinc_succ, sinc_local D _ u (fun j hj => by simp only [jupd]; rw [if_neg (by omega), if_neg (by omega)])]
      simp only [jupd, if_pos rfl, if_neg (show 2 * D ≠ 2 * D + 1 by omega), if_true]
      cases sinc D u <;> cases a <;> cases b <;> rfl
    show xor (xs ((allAssign (cubeL D)).map (fun a => jupd a (2 * D) false) ++ (allAssign (cubeL D)).map (fun a => jupd a (2 * D) true)) _)
      (xs ((allAssign (cubeL D)).map (fun a => jupd a (2 * D) false) ++ (allAssign (cubeL D)).map (fun a => jupd a (2 * D) true)) _) = true
    rw [xs_append, xs_append, xs_map, xs_map, xs_map, xs_map, quarter, quarter, quarter, quarter, ih]
    rfl
/-- Lower bound: every panel covering subset incidence has 2D ≤ (paid products) + (width). -/
theorem sinc_lower (D k : Nat) (Q : List ((Nat → Bool) → Bool)) (hB : Build k (rawV D) Q) (hc : PCovers Q (sinc D)) :
    2 * D ≤ k + Q.length := by
  have := odd_cube_bound (rawV D) Q (sinc D) id (cubeL D) (cubeL_nodup D) (raw_aff D) (sinc_odd D) k hB hc
  rwa [cubeL_len] at this
theorem readings_split {X : Type} (A B : List (X → Bool)) (x y : X)
    (h : (A ++ B).map (fun q => q x) = (A ++ B).map (fun q => q y)) :
    A.map (fun q => q x) = A.map (fun q => q y) ∧ B.map (fun q => q x) = B.map (fun q => q y) := by
  rw [List.map_append, List.map_append] at h
  exact List.append_inj h (by simp)
theorem mem_aff {X : Type} (V : List (X → Bool)) (v : X → Bool) (h : v ∈ V) : Aff V v :=
  ⟨false, [v], fun w hw => by rw [List.mem_singleton] at hw; rw [hw]; exact h,
    fun x => by show v x = xor false (xor (v x) false); cases v x <;> rfl⟩
theorem raw_mono (D : Nat) : ∀ v ∈ rawV D, v ∈ rawV (D + 1) := by
  intro v hv; obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hv
  exact List.mem_map.mpr ⟨j, by rw [cubeL_mem] at hj ⊢; omega, rfl⟩
theorem raw_x (D : Nat) : (fun u : Nat → Bool => u (2 * D)) ∈ rawV (D + 1) :=
  List.mem_map.mpr ⟨2 * D, by rw [cubeL_mem]; omega, rfl⟩
theorem raw_y (D : Nat) : (fun u : Nat → Bool => u (2 * D + 1)) ∈ rawV (D + 1) :=
  List.mem_map.mpr ⟨2 * D + 1, by rw [cubeL_mem]; omega, rfl⟩
/-- One paid product gives the factor g_D = ¬x_D ∨ y_D = 1 ⊕ x_D ⊕ x_D y_D. -/
theorem build_factor (D : Nat) : Build 1 (rawV (D + 1)) [fun u => !u (2 * D) || u (2 * D + 1)] := by
  refine ⟨fun u => u (2 * D), fun u => u (2 * D + 1), mem_aff _ _ (raw_x D), mem_aff _ _ (raw_y D), ?_⟩
  intro t ht; rw [List.mem_singleton] at ht; subst ht
  refine ⟨true, [fun u => u (2 * D), fun u => u (2 * D) && u (2 * D + 1)], fun w hw => ?_, fun u => ?_⟩
  · rcases List.mem_cons.mp hw with h | h
    · rw [h]; exact List.mem_append_left _ (raw_x D)
    · rw [List.mem_singleton] at h; rw [h]; exact List.mem_append_right _ (List.mem_singleton_self _)
  · show (!u (2 * D) || u (2 * D + 1)) = xor true (xor (u (2 * D)) (xor (u (2 * D) && u (2 * D + 1)) false))
    cases u (2 * D) <;> cases u (2 * D + 1) <;> rfl
/-- The product chain: 2D + 1 products compute subset incidence on D + 1 pairs (multiplicative complexity bound). -/
theorem build_sinc : ∀ D, Build (2 * D + 1) (rawV (D + 1)) [sinc (D + 1)]
  | 0 => by
    apply build_retarget 1 _ _ _ (build_factor 0)
    intro t ht; rw [List.mem_singleton] at ht; subst ht
    refine ⟨false, [fun u => !u (2 * 0) || u (2 * 0 + 1)], fun w hw => ?_, fun u => ?_⟩
    · rw [List.mem_singleton] at hw; rw [hw]; exact List.mem_append_right _ (List.mem_singleton_self _)
    · show sinc 1 u = xor false (xor (!u (2 * 0) || u (2 * 0 + 1)) false)
      rw [sinc_succ]; simp [sinc]
  | D + 1 => by
    have h1 := build_mono _ _ _ _ (raw_mono (D + 1)) (build_sinc D)
    apply build_then (2 * D + 1) 2 _ _ _ h1
    -- m = x ∧ y, then sinc (D+1) ∧ (1 ⊕ x ⊕ m)
    let x := fun u : Nat → Bool => u (2 * (D + 1))
    let y := fun u : Nat → Bool => u (2 * (D + 1) + 1)
    let m := fun u : Nat → Bool => x u && y u
    let g := fun u : Nat → Bool => xor true (xor (x u) (xor (m u) false))
    refine ⟨x, y, mem_aff _ _ (List.mem_append_left _ (raw_x (D + 1))), mem_aff _ _ (List.mem_append_left _ (raw_y (D + 1))), ?_⟩
    refine ⟨sinc (D + 1), g, mem_aff _ _ (List.mem_append_left _ (List.mem_append_right _ (List.mem_singleton_self _))),
      ⟨true, [x, m], fun w hw => ?_, fun u => rfl⟩, ?_⟩
    · rcases List.mem_cons.mp hw with h | h
      · rw [h]; exact List.mem_append_left _ (List.mem_append_left _ (raw_x (D + 1)))
      · rw [List.mem_singleton] at h; rw [h]; exact List.mem_append_right _ (List.mem_singleton_self _)
    · intro t ht; rw [List.mem_singleton] at ht; subst ht
      refine ⟨false, [fun u => sinc (D + 1) u && g u], fun w hw => ?_, fun u => ?_⟩
      · rw [List.mem_singleton] at hw; rw [hw]; exact List.mem_append_right _ (List.mem_singleton_self _)
      · show sinc (D + 1 + 1) u = xor false (xor (sinc (D + 1) u && g u) false)
        rw [sinc_succ]; simp only [g, m, x, y]
        cases sinc (D + 1) u <;> cases u (2 * (D + 1)) <;> cases u (2 * (D + 1) + 1) <;> rfl
/-- Upper bound: for every width w ≥ 1 a panel of width at most w covers subset incidence with 2D - w products. -/
theorem sinc_upper : ∀ D w, 1 ≤ w → ∃ Q : List ((Nat → Bool) → Bool), Q.length ≤ w ∧ Build (2 * D - w) (rawV D) Q ∧
    PCovers Q (sinc D)
  | 0, w, _ => ⟨[], Nat.zero_le _, by rw [show 2 * 0 - w = 0 by omega]; exact fun _ h => absurd h (List.not_mem_nil _),
      fun _ _ _ => rfl⟩
  | D + 1, w, hw => by
    by_cases w1 : w = 1
    · subst w1
      refine ⟨[sinc (D + 1)], Nat.le_refl 1, by rw [show 2 * (D + 1) - 1 = 2 * D + 1 by omega]; exact build_sinc D,
        fun x y e => by simpa using e⟩
    by_cases w2 : w = 2 ∧ 1 ≤ D
    · obtain ⟨Q, hl, hB, hc⟩ := sinc_upper D 1 (Nat.le_refl 1)
      refine ⟨[fun u => !u (2 * D) || u (2 * D + 1)] ++ Q, by simp; omega, ?_, ?_⟩
      · have := build_join 1 (2 * D - 1) _ _ _ (build_factor D) (build_mono _ _ _ _ (raw_mono D) hB)
        rwa [show 1 + (2 * D - 1) = 2 * (D + 1) - w by omega] at this
      · intro x y e
        obtain ⟨e1, e2⟩ := readings_split _ _ x y e
        have eg : (!x (2 * D) || x (2 * D + 1)) = (!y (2 * D) || y (2 * D + 1)) := by simpa using e1
        rw [sinc_succ, sinc_succ, hc x y e2, eg]
    · -- forward x_D and y_D raw; the rest by the smaller case
      have raw2 : Build 0 (rawV (D + 1)) [fun u => u (2 * D), fun u => u (2 * D + 1)] := by
        intro t ht
        rcases List.mem_cons.mp ht with h | h
        · rw [h]; exact mem_aff _ _ (raw_x D)
        · rw [List.mem_singleton] at h; rw [h]; exact mem_aff _ _ (raw_y D)
      have cov2 : ∀ (Q : List ((Nat → Bool) → Bool)), PCovers Q (sinc D) →
          PCovers ([fun u => u (2 * D), fun u => u (2 * D + 1)] ++ Q) (sinc (D + 1)) := by
        intro Q hc x y e
        obtain ⟨e1, e2⟩ := readings_split _ _ x y e
        simp only [List.map_cons, List.map_nil, List.cons.injEq] at e1
        rw [sinc_succ, sinc_succ, hc x y e2, e1.1, e1.2.1]
      by_cases w3 : 3 ≤ w
      · obtain ⟨Q, hl, hB, hc⟩ := sinc_upper D (w - 2) (by omega)
        refine ⟨[fun u => u (2 * D), fun u => u (2 * D + 1)] ++ Q, by simp; omega, ?_, cov2 Q hc⟩
        have := build_join 0 (2 * D - (w - 2)) _ _ _ raw2 (build_mono _ _ _ _ (raw_mono D) hB)
        rwa [show 0 + (2 * D - (w - 2)) = 2 * (D + 1) - w by omega] at this
      · have hD : D = 0 := by omega
        have hw2 : w = 2 := by omega
        subst hD; subst hw2
        refine ⟨[fun u => u (2 * 0), fun u => u (2 * 0 + 1)] ++ [], by simp, by simpa using raw2,
          cov2 [] (fun _ _ _ => rfl)⟩
/-- The exact width curve for subset incidence: J_w = 2D - min(w, 2D) for every w ≥ 1. -/
theorem sinc_curve (D w : Nat) (hw : 1 ≤ w) : JwIs (rawV D) w (sinc D) (2 * D - w) := by
  refine ⟨sinc_upper D w hw, fun k hk => ?_⟩
  rintro ⟨Q, hl, hB, hc⟩
  have := sinc_lower D k Q hB hc
  omega
end PanelCost5
